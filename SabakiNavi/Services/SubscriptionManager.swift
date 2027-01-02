import Foundation
import StoreKit

/// StoreKit 2 による Pro プラン課金および無料利用枠の管理クラス
@MainActor
final class SubscriptionManager: ObservableObject {
    static let monthlyProductID = "com.sabakinavi.pro.monthly"
    static let yearlyProductID = "com.sabakinavi.pro.yearly"
    static let lifetimeProductID = "com.sabakinavi.pro.lifetime"
    static let allProductIDs = [monthlyProductID, yearlyProductID, lifetimeProductID]

    /// 無料ユーザーの1日あたり魚種判定カメラ回数上限
    static let dailyFreeCameraLimit = 3

    @Published private(set) var isProUser: Bool = false
    @Published private(set) var products: [Product] = []
    @Published private(set) var isLoading: Bool = false
    @Published var errorMessage: String?

    private let defaults: UserDefaults
    private let cameraUsageCountKey = "sabaki_camera_usage_count"
    private let cameraUsageDateKey = "sabaki_camera_usage_date"
    private var updatesTask: Task<Void, Never>?

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        startTransactionListener()
        Task {
            await loadProducts()
            await refreshEntitlements()
        }
    }

    deinit {
        updatesTask?.cancel()
    }

    /// 本日の残り無料カメラ判定回数
    var remainingFreeCameraScans: Int {
        if isProUser { return Int.max }
        resetCameraCountIfNeeded()
        let used = defaults.integer(forKey: cameraUsageCountKey)
        return max(0, Self.dailyFreeCameraLimit - used)
    }

    /// カメラ判定を1回消費できるか判定し、可能なら消費する
    func consumeCameraScanIfAllowed() -> Bool {
        if isProUser { return true }
        resetCameraCountIfNeeded()
        let used = defaults.integer(forKey: cameraUsageCountKey)
        guard used < Self.dailyFreeCameraLimit else { return false }
        defaults.set(used + 1, forKey: cameraUsageCountKey)
        objectWillChange.send()
        return true
    }

    /// リワード広告視聴により本日の無料カメラ判定回数を追加付与する
    func grantBonusCameraScans(_ count: Int = 3) {
        guard count > 0 else { return }
        resetCameraCountIfNeeded()
        let used = defaults.integer(forKey: cameraUsageCountKey)
        defaults.set(used - count, forKey: cameraUsageCountKey)
        objectWillChange.send()
    }

    private func resetCameraCountIfNeeded() {
        let todayKey = Self.todayString()
        if defaults.string(forKey: cameraUsageDateKey) != todayKey {
            defaults.set(todayKey, forKey: cameraUsageDateKey)
            defaults.set(0, forKey: cameraUsageCountKey)
        }
    }

    private static func todayString() -> String {
        let formatter = DateFormatter()
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }

    /// App Store から商品情報（StoreKit 2）を読み込む
    func loadProducts() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            let loaded = try await Product.products(for: Self.allProductIDs)
            products = loaded.sorted { $0.price < $1.price }
        } catch {
            AppLogger.store.error("StoreKit 商品取得エラー: \(error.localizedDescription)")
            errorMessage = error.localizedDescription
        }
    }

    /// 商品を購入する
    func purchase(_ product: Product) async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            let result = try await product.purchase()
            switch result {
            case .success(let verification):
                let transaction = try checkVerified(verification)
                await transaction.finish()
                await refreshEntitlements()
                AppLogger.store.info("課金完了: \(product.id)")
            case .userCancelled, .pending:
                break
            @unknown default:
                break
            }
        } catch {
            AppLogger.store.error("購入処理エラー: \(error.localizedDescription)")
            errorMessage = error.localizedDescription
        }
    }

    /// 購入を復元する
    func restorePurchases() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            try await AppStore.sync()
            await refreshEntitlements()
        } catch {
            AppLogger.store.error("購入復元エラー: \(error.localizedDescription)")
            errorMessage = error.localizedDescription
        }
    }

    /// 現在の課金ステータスを更新する
    func refreshEntitlements() async {
        var active = false
        for await result in Transaction.currentEntitlements {
            if case .verified(let transaction) = result,
               Self.allProductIDs.contains(transaction.productID),
               transaction.revocationDate == nil {
                active = true
            }
        }
        isProUser = active
    }

    private func startTransactionListener() {
        updatesTask = Task.detached(priority: .background) { [weak self] in
            for await result in Transaction.updates {
                guard let self else { return }
                if case .verified(let transaction) = result {
                    await transaction.finish()
                    await self.refreshEntitlements()
                }
            }
        }
    }

    private func checkVerified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .verified(let safe):
            return safe
        case .unverified(_, let error):
            throw error
        }
    }
}
