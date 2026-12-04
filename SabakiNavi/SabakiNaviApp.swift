import SwiftUI

@main
struct SabakiNaviApp: App {
    @StateObject private var journalStore = JournalStore()
    @StateObject private var subscriptionManager = SubscriptionManager()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(journalStore)
                .environmentObject(subscriptionManager)
        }
    }
}
