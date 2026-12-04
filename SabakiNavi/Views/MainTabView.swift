import SwiftUI

/// アプリのルートタブ構成（ホーム / 料理から探す / 魚種カメラ / さばき図鑑）
struct MainTabView: View {
    @EnvironmentObject private var adManager: AdManager
    @AppStorage("hasAcceptedSafetyDisclaimer") private var hasAcceptedSafetyDisclaimer: Bool = false
    @State private var selectedTab: Int = 0
    @State private var showPaywall: Bool = false

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(onOpenPaywall: { showPaywall = true })
                .tabItem {
                    Label(L10n.string("tab.home"), systemImage: "fish.fill")
                }
                .tag(0)

            ReverseLookupView(onOpenPaywall: { showPaywall = true })
                .tabItem {
                    Label(L10n.string("tab.lookup"), systemImage: "fork.knife")
                }
                .tag(1)

            FishIdentifierView(onOpenPaywall: { showPaywall = true })
                .tabItem {
                    Label(L10n.string("tab.camera"), systemImage: "camera.viewfinder")
                }
                .tag(2)

            EncyclopediaView(onOpenPaywall: { showPaywall = true })
                .tabItem {
                    Label(L10n.string("tab.encyclopedia"), systemImage: "book.pages.fill")
                }
                .tag(3)
        }
        .sheet(isPresented: $showPaywall) {
            PaywallView()
        }
        .sheet(isPresented: Binding(
            get: { !hasAcceptedSafetyDisclaimer },
            set: { _ in }
        )) {
            OfficialInfoAndDisclaimerView(isFirstLaunchConsent: true) {
                hasAcceptedSafetyDisclaimer = true
                Task { await adManager.requestATTAndStartSDK() }
            }
            .interactiveDismissDisabled(true)
        }
        .task {
            if hasAcceptedSafetyDisclaimer {
                await adManager.requestATTAndStartSDK()
            }
        }
    }
}
