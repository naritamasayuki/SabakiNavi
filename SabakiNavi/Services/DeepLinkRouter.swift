import Foundation
import SwiftUI
import UserNotifications

/// ディープリンク（sabakinavi://fish/<fishId>）および通知タップからの画面遷移ルーター
@MainActor
final class DeepLinkRouter: NSObject, ObservableObject, UNUserNotificationCenterDelegate {
    @Published var pendingFish: FishSpecies?

    override init() {
        super.init()
        UNUserNotificationCenter.current().delegate = self
    }

    /// URL（例: sabakinavi://fish/aji）を解析し、該当魚種の詳細画面を開く
    func handle(_ url: URL) {
        guard url.scheme?.lowercased() == "sabakinavi" else { return }
        if url.host?.lowercased() == "fish" {
            let fishId = url.pathComponents.dropFirst().first ?? ""
            if let fish = FishCatalogData.fish(byId: fishId) {
                pendingFish = fish
            }
        }
    }

    nonisolated func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse,
        withCompletionHandler completionHandler: @escaping () -> Void
    ) {
        if let urlString = response.notification.request.content.userInfo["url"] as? String,
           let url = URL(string: urlString) {
            Task { @MainActor [weak self] in
                self?.handle(url)
            }
        }
        completionHandler()
    }
}
