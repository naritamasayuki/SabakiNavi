import AVFoundation
import Foundation

/// 手順テキストを現在の端末ロケールで音声読み上げするクラス
@MainActor
final class SpeechNarrator: ObservableObject {
    @Published var isEnabled: Bool = false
    private let synthesizer = AVSpeechSynthesizer()

    /// 指定テキストを読み上げる（既存の読み上げは中断）
    func speak(_ text: String, locale: Locale = .current) {
        guard isEnabled, !text.isEmpty else { return }
        stop()

        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker, .mixWithOthers])
            try session.setActive(true, options: .notifyOthersOnDeactivation)
        } catch {
            AppLogger.handsFree.error("読み上げ用オーディオセッション設定失敗: \(error.localizedDescription)")
        }

        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: L10n.speechLocaleIdentifier(for: locale))
        utterance.rate = AVSpeechUtteranceDefaultSpeechRate * 0.96
        synthesizer.speak(utterance)
    }

    /// 読み上げを停止する
    func stop() {
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
    }
}
