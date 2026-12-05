import Foundation

/// 公式情報ソース（厚生労働省・農林水産省・水産庁・FDA 等）のモデル
struct OfficialReferenceSource: Identifiable, Hashable, Codable, Sendable {
    let id: String
    let organization: LocalizedText
    let title: LocalizedText
    /// "safety" または "filleting"
    let category: String
    let url: String

    var validURL: URL? {
        guard let parsed = URL(string: url),
              let scheme = parsed.scheme?.lowercased(),
              scheme == "https" else {
            return nil
        }
        return parsed
    }
}

/// リモートから取得・更新する公式情報フィード
struct OfficialGuidanceFeed: Hashable, Codable, Sendable {
    let schemaVersion: Int
    let updatedAt: String
    let advisoryBanner: LocalizedText
    let sources: [OfficialReferenceSource]
}

/// 厚生労働省・農林水産省・水産庁等の公式情報を常に最新取得・キャッシュ管理するサービス
@MainActor
final class OfficialGuidanceService: ObservableObject {
    @Published private(set) var feed: OfficialGuidanceFeed
    @Published private(set) var lastSyncedAt: Date?
    @Published private(set) var isSyncing: Bool = false
    @Published private(set) var syncStatusMessage: String?

    private let session: URLSession
    private let cacheURL: URL
    /// リモート公式フィードのエンドポイント（環境に合わせて差し替え可能）
    private let remoteFeedURL: URL?

    init(
        remoteFeedURL: URL? = URL(string: "https://raw.githubusercontent.com/masayukinarita/sabaki-navi/main/docs/official_guidance.json"),
        session: URLSession = .shared,
        cacheDirectory: URL? = nil
    ) {
        self.remoteFeedURL = remoteFeedURL
        self.session = session
        let baseDir = cacheDirectory
            ?? FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first
            ?? FileManager.default.temporaryDirectory
        self.cacheURL = baseDir.appendingPathComponent("official_guidance_cache.json")
        self.feed = Self.loadCachedFeed(from: self.cacheURL) ?? Self.builtInOfficialFeed
    }

    /// 起動時または手動操作で公式情報フィードおよび公的ソースの最新状態を取得する
    func refreshOfficialGuidance() async {
        guard !isSyncing else { return }
        isSyncing = true
        defer { isSyncing = false }

        // 1. リモート公式JSONフィードの取得を試行
        if let remoteURL = remoteFeedURL {
            var request = URLRequest(url: remoteURL)
            request.timeoutInterval = 8
            request.cachePolicy = .reloadIgnoringLocalCacheData

            do {
                let (data, response) = try await session.data(for: request)
                if let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) {
                    let decoded = try Self.decodeFeed(from: data)
                    self.feed = decoded
                    self.saveCache(data: data)
                    self.lastSyncedAt = Date()
                    self.syncStatusMessage = L10n.string("official.sync.updated")
                    AppLogger.general.info("公式情報フィードを最新化しました: updatedAt=\(decoded.updatedAt)")
                    return
                }
            } catch {
                AppLogger.general.debug("リモート公式フィード取得スキップ（公的URL直接確認へフォールバック）: \(error.localizedDescription)")
            }
        }

        // 2. フォールバックとして公的機関（厚生労働省等）の最新到達確認（HEAD）を実施
        if let primaryURL = feed.sources.first?.validURL {
            var headRequest = URLRequest(url: primaryURL)
            headRequest.httpMethod = "HEAD"
            headRequest.timeoutInterval = 8

            do {
                let (_, response) = try await session.data(for: headRequest)
                if let http = response as? HTTPURLResponse, (200...399).contains(http.statusCode) {
                    self.lastSyncedAt = Date()
                    self.syncStatusMessage = L10n.string("official.sync.verified")
                    AppLogger.general.info("公的機関公式ページの最新到達を確認しました")
                    return
                }
            } catch {
                AppLogger.general.warning("公的ソース確認エラー（オフラインキャッシュを使用）: \(error.localizedDescription)")
            }
        }

        // オフライン時もクラッシュせず内蔵の最新キャッシュを利用
        self.syncStatusMessage = L10n.string("official.sync.offline_cache")
    }

    /// JSONデータから安全にデコードする（単体テスト可能）
    nonisolated static func decodeFeed(from data: Data) throws -> OfficialGuidanceFeed {
        try JSONDecoder().decode(OfficialGuidanceFeed.self, from: data)
    }

    private func saveCache(data: Data) {
        do {
            try data.write(to: cacheURL, options: .atomic)
        } catch {
            AppLogger.general.error("公式情報キャッシュ保存失敗: \(error.localizedDescription)")
        }
    }

    private static func loadCachedFeed(from url: URL) -> OfficialGuidanceFeed? {
        guard let data = try? Data(contentsOf: url) else { return nil }
        return try? decodeFeed(from: data)
    }

    /// オフラインフォールバック用の内蔵公式ソース定義
    nonisolated static let builtInOfficialFeed = OfficialGuidanceFeed(
        schemaVersion: 1,
        updatedAt: "2026-12-05T00:00:00Z",
        advisoryBanner: LocalizedText(
            ja: "生食（刺身）の際は必ず販売店の「刺身用」表示と鮮度を確認し、厚生労働省の最新ガイドライン（-20℃で24時間以上の冷凍、または中心部60℃1分以上の加熱・目視確認）に従ってください。",
            en: "For raw seafood, always confirm sashimi-grade labeling and follow official food safety guidance (freeze at -20°C for 24h+ or cook thoroughly to 60°C+ for 1 min).",
            zhHans: "生食（刺身）时请务必确认“刺身级”标识与新鲜度，并遵循官方食品安全指南（-20℃冷冻24小时以上或充分加热至60℃以上1分钟）。",
            zhHant: "生食（生魚片）時請務必確認「生魚片級」標示與新鮮度，並遵循官方食品安全指南（-20℃冷凍24小時以上或充分加熱至60℃以上1分鐘）。"
        ),
        sources: [
            OfficialReferenceSource(
                id: "mhlw-anisakis",
                organization: LocalizedText(ja: "厚生労働省（公式）", en: "Ministry of Health, Labour and Welfare (Japan)", zhHans: "日本厚生劳动省（官方）", zhHant: "日本厚生勞動省（官方）"),
                title: LocalizedText(ja: "アニサキスによる食中毒を予防しましょう", en: "Preventing Anisakis Food Poisoning", zhHans: "预防异尖线虫食物中毒官方指南", zhHant: "預防海獸胃線蟲食物中毒官方指南"),
                category: "safety",
                url: "https://www.mhlw.go.jp/stf/seisakunitsuite/bunya/0000042953.html"
            ),
            OfficialReferenceSource(
                id: "maff-parasites",
                organization: LocalizedText(ja: "農林水産省（公式）", en: "Ministry of Agriculture, Forestry and Fisheries (Japan)", zhHans: "日本农林水产省（官方）", zhHant: "日本農林水產省（官方）"),
                title: LocalizedText(ja: "魚介類の寄生虫・食中毒予防ガイド", en: "Seafood Parasites & Food Safety Encyclopedia", zhHans: "水产品寄生虫与食品安全预防百科", zhHant: "水產品寄生蟲與食品安全預防百科"),
                category: "safety",
                url: "https://www.maff.go.jp/j/syouan/seisaku/foodpoisoning/f_encyclopedia/anisakis.html"
            ),
            OfficialReferenceSource(
                id: "jfa-filleting",
                organization: LocalizedText(ja: "水産庁（公式）", en: "Fisheries Agency of Japan", zhHans: "日本水产厅（官方）", zhHant: "日本水產廳（官方）"),
                title: LocalizedText(ja: "水産物の消費拡大・魚のさばき方公式情報", en: "Official Fish Preparation & Seafood Information", zhHans: "官方水产品处理与食用指导", zhHant: "官方水產品處理與食用指導"),
                category: "filleting",
                url: "https://www.jfa.maff.go.jp/j/kikaku/index.html"
            ),
            OfficialReferenceSource(
                id: "fda-seafood",
                organization: LocalizedText(ja: "米国食品医薬品局 FDA（海外公式）", en: "U.S. Food & Drug Administration (FDA)", zhHans: "美国食品药品监督管理局 FDA（官方）", zhHant: "美國食品藥物管理局 FDA（官方）"),
                title: LocalizedText(ja: "鮮魚・冷凍魚介類の安全な選び方と扱い方", en: "Selecting and Serving Fresh and Frozen Seafood Safely", zhHans: "生鲜与冷冻水产品安全选购与处理指南", zhHant: "生鮮與冷凍水產品安全選購與處理指南"),
                category: "safety",
                url: "https://www.fda.gov/food/buy-store-serve-safe-food/selecting-and-serving-fresh-and-frozen-seafood-safely"
            )
        ]
    )
}
