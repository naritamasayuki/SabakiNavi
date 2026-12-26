import AppTrackingTransparency
import Foundation
import UIKit

#if canImport(GoogleMobileAds)
import GoogleMobileAds
#endif

/// AdMob 広告ユニット ID の本番／テスト切り替え設定
enum AdConfig {
    /// Google 公式テスト広告ユニット ID（開発・デバッグ時は必ずこれを使用）
    static let testBannerUnitID = "ca-app-pub-3940256099942544/2934735716"
    static let testRewardedUnitID = "ca-app-pub-3940256099942544/1712485313"

    /// 本番用ユニット ID（App Store 申請前に AdMob コンソールで発行した ID を設定）
    static let productionBannerUnitID = "ca-app-pub-4261439423960578/5012797601"
    static let productionRewardedUnitID = "ca-app-pub-4261439423960578/2999365019"

    /// 現在のビルド設定に応じたバナー広告ユニット ID を返す
    static var bannerUnitID: String {
        #if DEBUG
        return testBannerUnitID
        #else
        return productionBannerUnitID.isEmpty ? testBannerUnitID : productionBannerUnitID
        #endif
    }

    /// 現在のビルド設定に応じたリワード広告ユニット ID を返す
    static var rewardedUnitID: String {
        #if DEBUG
        return testRewardedUnitID
        #else
        return productionRewardedUnitID.isEmpty ? testRewardedUnitID : productionRewardedUnitID
        #endif
    }
}

/// ATT（App Tracking Transparency）許可取得・AdMob SDK 初期化・リワード広告を管理するクラス
@MainActor
final class AdManager: NSObject, ObservableObject {
    @Published private(set) var isSDKInitialized: Bool = false
    @Published private(set) var isRewardedAdReady: Bool = false

    #if canImport(GoogleMobileAds)
    private var rewardedAd: RewardedAd?
    #endif

    /// ATT トラッキング許可を適切なタイミングでリクエストし、AdMob SDK を初期化する
    func requestATTAndStartSDK() async {
        guard !isSDKInitialized else { return }

        if ATTrackingManager.trackingAuthorizationStatus == .notDetermined {
            // UI 表示直後の競合を避けるため少し待機
            try? await Task.sleep(nanoseconds: 600_000_000)
            let status = await ATTrackingManager.requestTrackingAuthorization()
            AppLogger.store.info("ATT ステータス: \(status.rawValue)")
        }

        #if canImport(GoogleMobileAds)
        await MobileAds.shared.start()
        isSDKInitialized = true
        AppLogger.store.info("Google Mobile Ads SDK 初期化完了")
        await loadRewardedAd()
        #else
        isSDKInitialized = true
        #endif
    }

    /// リワード広告を事前読み込みする
    func loadRewardedAd() async {
        #if canImport(GoogleMobileAds)
        do {
            let ad = try await RewardedAd.load(with: AdConfig.rewardedUnitID, request: Request())
            rewardedAd = ad
            isRewardedAdReady = true
            AppLogger.store.info("リワード広告プリロード完了")
        } catch {
            rewardedAd = nil
            isRewardedAdReady = false
            AppLogger.store.warning("リワード広告の読み込み失敗: \(error.localizedDescription)")
        }
        #endif
    }

    /// リワード広告を表示し、視聴完了時に報酬コールバックを実行する
    func showRewardedAd(onRewardEarned: @escaping () -> Void) {
        #if canImport(GoogleMobileAds)
        guard let ad = rewardedAd, let rootVC = Self.topViewController() else {
            AppLogger.store.warning("リワード広告が未ロードのため再取得を試行")
            Task { await loadRewardedAd() }
            return
        }

        ad.present(from: rootVC) {
            onRewardEarned()
            AppLogger.store.info("リワード広告の報酬を付与しました")
        }
        rewardedAd = nil
        isRewardedAdReady = false
        Task { await loadRewardedAd() }
        #else
        onRewardEarned()
        #endif
    }

    private static func topViewController() -> UIViewController? {
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let root = scene.windows.first(where: { $0.isKeyWindow })?.rootViewController else {
            return nil
        }
        var current = root
        while let presented = current.presentedViewController {
            current = presented
        }
        return current
    }
}
