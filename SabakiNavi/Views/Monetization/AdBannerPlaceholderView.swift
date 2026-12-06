import SwiftUI
import UIKit

#if canImport(GoogleMobileAds)
import GoogleMobileAds
#endif

/// AdMob バナー広告ビュー（Pro プラン課金ユーザーには自動で完全非表示）
struct AdBannerPlaceholderView: View {
    @EnvironmentObject private var subscriptionManager: SubscriptionManager
    @EnvironmentObject private var adManager: AdManager
    var isDocked: Bool = false
    var onTapUpgrade: () -> Void

    @State private var adLoaded: Bool = false
    @State private var adFailed: Bool = false

    var body: some View {
        // 一時的にバナー広告表示をオフ（公開前・再開時に true へ戻す）
        let isAdBannerEnabled = false
        if isAdBannerEnabled && !subscriptionManager.isProUser {
            VStack(spacing: 0) {
                if isDocked {
                    Divider()
                }
                ZStack {
                    // SDK 初期化前・読み込み中・読み込み失敗時はフォールバック広告枠を表示
                    if !adLoaded || adFailed {
                        fallbackBanner
                    }

                    #if canImport(GoogleMobileAds)
                    if adManager.isSDKInitialized && !adFailed {
                        AdMobBannerRepresentable(
                            adUnitID: AdConfig.bannerUnitID,
                            onReceiveAd: {
                                adLoaded = true
                                adFailed = false
                            },
                            onFailToReceiveAd: {
                                adLoaded = false
                                adFailed = true
                            }
                        )
                        .frame(height: 50)
                        .frame(maxWidth: .infinity)
                        .opacity(adLoaded ? 1 : 0)
                    }
                    #endif
                }
                .padding(.horizontal)
                .padding(.vertical, 6)
            }
            .background {
                if isDocked {
                    Rectangle().fill(.bar)
                }
            }
        }
    }

    private var fallbackBanner: some View {
        Button(action: onTapUpgrade) {
            HStack(spacing: 8) {
                Image(systemName: "megaphone.fill")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(L10n.string("ads.banner_label"))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Spacer()
                Text(L10n.string("home.pro_badge"))
                    .font(.caption2.bold())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Color.accentColor.opacity(0.15))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 14)
            .frame(height: 50)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .buttonStyle(.plain)
    }
}

#if canImport(GoogleMobileAds)
/// Google Mobile Ads の BannerView を SwiftUI で表示するラッパー
private struct AdMobBannerRepresentable: UIViewRepresentable {
    let adUnitID: String
    var onReceiveAd: () -> Void
    var onFailToReceiveAd: () -> Void

    func makeCoordinator() -> Coordinator {
        Coordinator(onReceiveAd: onReceiveAd, onFailToReceiveAd: onFailToReceiveAd)
    }

    func makeUIView(context: Context) -> BannerView {
        let banner = BannerView(adSize: AdSizeBanner)
        banner.adUnitID = adUnitID
        banner.delegate = context.coordinator
        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let rootVC = scene.windows.first(where: { $0.isKeyWindow })?.rootViewController
            ?? scene.windows.first?.rootViewController {
            banner.rootViewController = rootVC
        }
        banner.load(Request())
        return banner
    }

    func updateUIView(_ uiView: BannerView, context: Context) {}

    final class Coordinator: NSObject, BannerViewDelegate {
        let onReceiveAd: () -> Void
        let onFailToReceiveAd: () -> Void

        init(onReceiveAd: @escaping () -> Void, onFailToReceiveAd: @escaping () -> Void) {
            self.onReceiveAd = onReceiveAd
            self.onFailToReceiveAd = onFailToReceiveAd
        }

        func bannerViewDidReceiveAd(_ bannerView: BannerView) {
            AppLogger.store.debug("AdMob バナー広告を受信しました")
            DispatchQueue.main.async {
                self.onReceiveAd()
            }
        }

        func bannerView(_ bannerView: BannerView, didFailToReceiveAdWithError error: Error) {
            AppLogger.store.warning("AdMob バナー広告の読み込み失敗: \(error.localizedDescription)")
            DispatchQueue.main.async {
                self.onFailToReceiveAd()
            }
        }
    }
}
#endif
