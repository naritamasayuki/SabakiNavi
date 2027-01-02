import Foundation
import UIKit

/// 近接センサーを用いた非接触エアジェスチャー（手かざし）操作マネージャ
@MainActor
final class AirGestureManager: ObservableObject {
    @Published private(set) var isEnabled: Bool = false
    @Published private(set) var isHandDetected: Bool = false
    @Published private(set) var isUnsupported: Bool = false
    @Published private(set) var lastTriggeredAt: Date?

    /// 手をかざして離した（またはかざした）際に呼ばれるコールバック
    var onWaveNext: (() -> Void)?

    private var observer: NSObjectProtocol?
    private var lastTriggerTime: Date = .distantPast
    private let cooldownSeconds: TimeInterval = 1.5

    /// エアジェスチャー監視を開始する
    func start() {
        guard !isEnabled else { return }
        UIDevice.current.isProximityMonitoringEnabled = true
        guard UIDevice.current.isProximityMonitoringEnabled else {
            isUnsupported = true
            AppLogger.handsFree.info("この端末は近接センサー非対応のためエアジェスチャーを開始できません")
            return
        }
        isUnsupported = false
        isEnabled = true

        observer = NotificationCenter.default.addObserver(
            forName: UIDevice.proximityStateDidChangeNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor [weak self] in
                self?.handleProximityChange()
            }
        }
        AppLogger.handsFree.info("エアジェスチャー（近接センサー）監視開始")
    }

    /// エアジェスチャー監視を停止する
    func stop() {
        if let observer {
            NotificationCenter.default.removeObserver(observer)
            self.observer = nil
        }
        UIDevice.current.isProximityMonitoringEnabled = false
        isEnabled = false
        isHandDetected = false
        AppLogger.handsFree.info("エアジェスチャー監視停止")
    }

    private func handleProximityChange() {
        let isNear = UIDevice.current.proximityState
        isHandDetected = isNear

        // 手をかざして離れた瞬間（または近接検知時）にクールダウン付きで次へ進める
        if !isNear {
            triggerWaveIfAllowed()
        }
    }

    /// シミュレータや近接センサー非対応端末でも動作検証できるシミュレーション発火
    func simulateWave() {
        isHandDetected = true
        triggerWaveIfAllowed()
        Task { @MainActor [weak self] in
            try? await Task.sleep(nanoseconds: 350_000_000)
            self?.isHandDetected = false
        }
    }

    private func triggerWaveIfAllowed() {
        let now = Date()
        guard now.timeIntervalSince(lastTriggerTime) >= cooldownSeconds else { return }
        lastTriggerTime = now
        lastTriggeredAt = now
        AppLogger.handsFree.info("エアジェスチャー検知: 次の工程へ")
        onWaveNext?()
    }
}
