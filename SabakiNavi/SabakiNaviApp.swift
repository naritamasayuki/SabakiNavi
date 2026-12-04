import SwiftUI

@main
struct SabakiNaviApp: App {
    @StateObject private var journalStore = JournalStore()
    @StateObject private var subscriptionManager = SubscriptionManager()
    @StateObject private var officialGuidanceService = OfficialGuidanceService()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(journalStore)
                .environmentObject(subscriptionManager)
                .environmentObject(officialGuidanceService)
                .task {
                    await officialGuidanceService.refreshOfficialGuidance()
                }
        }
    }
}
