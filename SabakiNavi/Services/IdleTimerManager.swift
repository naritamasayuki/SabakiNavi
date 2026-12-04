import Foundation
import UIKit

/// 調理中の画面スリープを防止するマネージャ
@MainActor
final class IdleTimerManager: ObservableObject {
    @Published private(set) var isKeepAwakeEnabled: Bool = false

    /// 常時点灯を切り替える
    func setKeepAwake(_ enabled: Bool) {
        isKeepAwakeEnabled = enabled
        UIApplication.shared.isIdleTimerDisabled = enabled
        AppLogger.handsFree.info("画面スリープ防止: \(enabled ? "ON" : "OFF")")
    }

    /// 画面離脱時に確実にスリープ防止を解除する
    func reset() {
        if isKeepAwakeEnabled {
            setKeepAwake(false)
        }
    }
}
