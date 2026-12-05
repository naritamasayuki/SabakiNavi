import SwiftUI
import UIKit

#if canImport(GoogleMobileAds)
import GoogleMobileAds
#endif

/// AdMob バナー広告ビュー（Pro プラン課金ユーザーには自動で完全非表示）
struct AdBannerPlaceholderView: View {
    @EnvironmentObject private var subscriptionManager: SubscriptionManager
    @EnvironmentObject private var adManager: AdManager
    var onTapUpgrade: () -> Void

    var body: some View {
        if !subscriptionManager.isProUser {
            VStack(spacing: 4) {
                #if canImport(GoogleMobileAds)
                if adManager.isSDKInitialized {
                    AdMobBannerRepresentable(adUnitID: AdConfig.bannerUnitID)
                        .frame(height: 50)
                        .frame(maxWidth: .infinity)
                } else {
                    fallbackBanner
                }
                #else
                fallbackBanner
                #endif

                Button(action: onTapUpgrade) {
                    Text(L10n.string("ads.banner_label"))
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal)
            .padding(.vertical, 4)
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

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIView(context: Context) -> BannerView {
        let banner = BannerView(adSize: AdSizeBanner)
        banner.adUnitID = adUnitID
        banner.delegate = context.coordinator
        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let rootVC = scene.windows.first(where: { $0.isKeyWindow })?.rootViewController {
            banner.rootViewController = rootVC
        }
        banner.load(Request())
        return banner
    }

    func updateUIView(_ uiView: BannerView, context: Context) {}

    final class Coordinator: NSObject, BannerViewDelegate {
        func bannerViewDidReceiveAd(_ bannerView: BannerView) {
            AppLogger.store.debug("AdMob バナー広告を受信しました")
        }

        func bannerView(_ bannerView: BannerView, didFailToReceiveAdWithError error: Error) {
            AppLogger.store.warning("AdMob バナー広告の読み込み失敗: \(error.localizedDescription)")
        }
    }
}
#endif
