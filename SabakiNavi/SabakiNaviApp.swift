import SwiftUI

@main
struct SabakiNaviApp: App {
    @StateObject private var journalStore = JournalStore()
    @StateObject private var subscriptionManager = SubscriptionManager()
    @StateObject private var officialGuidanceService = OfficialGuidanceService()
    @StateObject private var adManager = AdManager()
    @State private var showSplash: Bool = true

    var body: some Scene {
        WindowGroup {
            ZStack {
                MainTabView()
                    .environmentObject(journalStore)
                    .environmentObject(subscriptionManager)
                    .environmentObject(officialGuidanceService)
                    .environmentObject(adManager)

                if showSplash {
                    SplashScreenView {
                        showSplash = false
                    }
                    .transition(.opacity)
                    .zIndex(1)
                }
            }
            .task {
                await officialGuidanceService.refreshOfficialGuidance()
            }
        }
    }
}
