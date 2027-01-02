import Foundation
import UserNotifications

/// 毎月1日朝9時に「今月の旬の魚」を案内するローカル通知スケジューラ
enum SeasonalReminder {
    static func scheduleMonthly() async {
        let center = UNUserNotificationCenter.current()
        let settings = await center.notificationSettings()

        if settings.authorizationStatus == .notDetermined {
            guard (try? await center.requestAuthorization(options: [.alert, .sound])) == true else {
                return
            }
        } else if settings.authorizationStatus != .authorized && settings.authorizationStatus != .provisional {
            return
        }

        let identifiers = (1...12).map { "season-\($0)" }
        center.removePendingNotificationRequests(withIdentifiers: identifiers)

        for month in 1...12 {
            guard let top = FishCatalogData.seasonalFish(for: month).first else { continue }
            let content = UNMutableNotificationContent()
            content.title = L10n.format("notification.season.title", month)
            content.body = L10n.format("notification.season.body", top.name.text)
            content.sound = .default
            content.userInfo = ["url": "sabakinavi://fish/\(top.id)"]

            var dc = DateComponents()
            dc.month = month
            dc.day = 1
            dc.hour = 9
            dc.minute = 0

            let request = UNNotificationRequest(
                identifier: "season-\(month)",
                content: content,
                trigger: UNCalendarNotificationTrigger(dateMatching: dc, repeats: true)
            )
            do {
                try await center.add(request)
            } catch {
                AppLogger.general.error("旬の魚通知スケジュール失敗 (month=\(month)): \(error.localizedDescription)")
            }
        }
        AppLogger.general.info("毎月1日の旬の魚ローカル通知をスケジュールしました")
    }
}
