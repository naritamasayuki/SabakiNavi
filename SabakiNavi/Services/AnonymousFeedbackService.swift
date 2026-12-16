import Foundation

/// 匿名改善要望のカテゴリ
enum FeedbackCategory: String, CaseIterable, Identifiable {
    case fishOrStepRequest
    case videoOrIllustration
    case bugReport
    case other

    var id: String { rawValue }

    var localizedTitleKey: String {
        switch self {
        case .fishOrStepRequest: return "feedback.category.fish_step"
        case .videoOrIllustration: return "feedback.category.video_illustration"
        case .bugReport: return "feedback.category.bug"
        case .other: return "feedback.category.other"
        }
    }
}

/// 送信エラー定義
enum AnonymousFeedbackError: LocalizedError {
    case emptyMessage
    case serverError(statusCode: Int)
    case networkError(Error)

    var errorDescription: String? {
        switch self {
        case .emptyMessage:
            return L10n.string("feedback.error.empty")
        case .serverError:
            return L10n.string("feedback.error.server")
        case .networkError:
            return L10n.string("feedback.error.network")
        }
    }
}

/// 送信ペイロード（個人を特定できる情報は一切含めない）
struct AnonymousFeedbackPayload: Encodable {
    let category: String
    let message: String
    let appVersion: String
    let _subject: String
    let _captcha: String
    let _template: String
}

/// 完全匿名で開発者宛てに改善要望をメール送信するサービス
final class AnonymousFeedbackService {
    static let endpointURL = URL(string: "https://formsubmit.co/ajax/doronko.narunaru@gmail.com")!

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    /// 個人情報を含まないリクエストを構築する
    func buildRequest(category: FeedbackCategory, message: String, appVersion: String = AnonymousFeedbackService.currentAppVersion) throws -> URLRequest {
        let trimmed = message.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            throw AnonymousFeedbackError.emptyMessage
        }

        let payload = AnonymousFeedbackPayload(
            category: L10n.string(category.localizedTitleKey),
            message: trimmed,
            appVersion: appVersion,
            _subject: "【さばきナビ】匿名改善要望（\(L10n.string(category.localizedTitleKey))）",
            _captcha: "false",
            _template: "table"
        )

        var request = URLRequest(url: Self.endpointURL)
        request.httpMethod = "POST"
        request.timeoutInterval = 40
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("https://sabakinavi.app/", forHTTPHeaderField: "Referer")
        request.setValue("https://sabakinavi.app", forHTTPHeaderField: "Origin")
        request.httpBody = try JSONEncoder().encode(payload)
        return request
    }

    /// バックグラウンドで改善要望を匿名送信する（UIを待たせない）
    func submitInBackground(category: FeedbackCategory, message: String) throws {
        let request = try buildRequest(category: category, message: message)
        let session = self.session
        Task.detached(priority: .utility) {
            do {
                let (data, response) = try await session.data(for: request)
                if let http = response as? HTTPURLResponse {
                    let body = String(data: data, encoding: .utf8) ?? ""
                    AppLogger.store.info("匿名改善要望バックグラウンド送信完了 status=\(http.statusCode) body=\(body)")
                }
            } catch {
                AppLogger.store.error("匿名改善要望バックグラウンド送信エラー: \(error.localizedDescription)")
            }
        }
    }

    /// 改善要望を匿名送信する
    func submit(category: FeedbackCategory, message: String) async throws {
        let request = try buildRequest(category: category, message: message)

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: request)
        } catch {
            AppLogger.store.error("匿名改善要望の通信エラー: \(error.localizedDescription)")
            throw AnonymousFeedbackError.networkError(error)
        }

        guard let http = response as? HTTPURLResponse else {
            throw AnonymousFeedbackError.serverError(statusCode: -1)
        }

        guard (200...299).contains(http.statusCode) else {
            let body = String(data: data, encoding: .utf8) ?? ""
            AppLogger.store.error("匿名改善要望のサーバーエラー status=\(http.statusCode) body=\(body)")
            throw AnonymousFeedbackError.serverError(statusCode: http.statusCode)
        }

        // FormSubmit は未有効化や拒否時でも HTTP 200 で {"success":"false","message":"..."} を返す場合がある
        if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] {
            let isSuccessString = (json["success"] as? String)?.lowercased() == "true"
            let isSuccessBool = (json["success"] as? Bool) == true
            if json["success"] != nil && !isSuccessString && !isSuccessBool {
                let message = json["message"] as? String ?? "unknown"
                AppLogger.store.error("匿名改善要望の送信拒否: \(message)")
                throw AnonymousFeedbackError.serverError(statusCode: http.statusCode)
            }
        }

        AppLogger.store.info("匿名改善要望を送信しました（個人情報は未送信）")
    }

    static var currentAppVersion: String {
        let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
        return "\(version) (\(build))"
    }
}
