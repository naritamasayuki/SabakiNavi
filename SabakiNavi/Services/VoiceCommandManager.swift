import AVFoundation
import Foundation
import Speech

/// 音声コマンドのアクション種別
enum VoiceAction: String, Equatable, Sendable {
    case next
    case previous
    case pause
    case play
    case repeatStep

    var displayLabel: LocalizedText {
        switch self {
        case .next:
            return LocalizedText(ja: "次へ", en: "Next", zhHans: "下一步", zhHant: "下一步")
        case .previous:
            return LocalizedText(ja: "戻って", en: "Back", zhHans: "返回", zhHant: "返回")
        case .pause:
            return LocalizedText(ja: "一時停止", en: "Pause", zhHans: "暂停", zhHant: "暫停")
        case .play:
            return LocalizedText(ja: "再生", en: "Play", zhHans: "播放", zhHant: "播放")
        case .repeatStep:
            return LocalizedText(ja: "もう一回", en: "Repeat", zhHans: "重播", zhHant: "重播")
        }
    }
}

/// 発話テキストから音声コマンドを判定するパーサ（単体テスト可能）
enum VoiceCommandParser {
    /// 日本語・英語・中国語に対応したコマンド解析
    static func parse(transcript: String) -> VoiceAction? {
        let normalized = transcript
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()
        guard !normalized.isEmpty else { return nil }

        // 末尾付近のフレーズを優先判定するため、直近の文字を対象に含める
        let recent = String(normalized.suffix(24))

        let nextKeywords = ["次へ", "つぎへ", "つぎ", "ネクスト", "next", "forward", "下一步", "下一个", "下一個"]
        let prevKeywords = ["戻って", "もどって", "戻る", "もどる", "前へ", "まえへ", "back", "previous", "上一步", "返回"]
        let pauseKeywords = ["一時停止", "いちじていし", "止めて", "とめて", "ストップ", "pause", "stop", "暂停", "暫停", "停止"]
        let playKeywords = ["再生", "さいせい", "再開", "さいかい", "スタート", "play", "resume", "start", "播放", "继续", "繼續"]
        let repeatKeywords = ["もう一回", "もういっかい", "もう一度", "もういちど", "リピート", "repeat", "again", "重播", "再来一次", "再來一次"]

        if repeatKeywords.contains(where: { recent.contains($0) }) { return .repeatStep }
        if pauseKeywords.contains(where: { recent.contains($0) }) { return .pause }
        if playKeywords.contains(where: { recent.contains($0) }) { return .play }
        if prevKeywords.contains(where: { recent.contains($0) }) { return .previous }
        if nextKeywords.contains(where: { recent.contains($0) }) { return .next }

        return nil
    }
}

/// Speech フレームワークによるハンズフリー音声コマンド認識マネージャ
@MainActor
final class VoiceCommandManager: ObservableObject {
    @Published private(set) var isListening: Bool = false
    @Published private(set) var lastRecognizedText: String = ""
    @Published var errorMessage: String?

    var onCommand: ((VoiceAction) -> Void)?

    private let audioEngine = AVAudioEngine()
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private var speechRecognizer: SFSpeechRecognizer?
    private var lastTriggerTime: Date = .distantPast
    private let debounceInterval: TimeInterval = 1.6
    private var shouldKeepListening: Bool = false
    private var restartTask: Task<Void, Never>?

    /// 権限確認のうえ音声認識を開始する
    func startListening() {
        guard !isListening else { return }
        shouldKeepListening = true
        errorMessage = nil

        SFSpeechRecognizer.requestAuthorization { [weak self] authStatus in
            Task { @MainActor [weak self] in
                guard let self else { return }
                guard authStatus == .authorized else {
                    self.errorMessage = L10n.string("error.speech_denied")
                    AppLogger.handsFree.warning("音声認識権限が未許可: \(String(describing: authStatus))")
                    return
                }
                self.requestMicrophoneAndBegin()
            }
        }
    }

    private func requestMicrophoneAndBegin() {
        AVAudioApplication.requestRecordPermission { [weak self] granted in
            Task { @MainActor [weak self] in
                guard let self else { return }
                guard granted else {
                    self.errorMessage = L10n.string("error.speech_denied")
                    AppLogger.handsFree.warning("マイク権限が未許可")
                    return
                }
                self.beginRecognitionSession()
            }
        }
    }

    private func beginRecognitionSession() {
        guard shouldKeepListening else { return }
        teardownSessionOnly()

        let localeID = L10n.speechLocaleIdentifier()
        speechRecognizer = SFSpeechRecognizer(locale: Locale(identifier: localeID)) ?? SFSpeechRecognizer(locale: Locale(identifier: "en-US"))
        guard let recognizer = speechRecognizer, recognizer.isAvailable else {
            errorMessage = L10n.string("error.speech_denied")
            AppLogger.handsFree.error("SFSpeechRecognizer が利用不可")
            return
        }

        do {
            let audioSession = AVAudioSession.sharedInstance()
            try audioSession.setCategory(.playAndRecord, mode: .measurement, options: [.duckOthers, .defaultToSpeaker, .mixWithOthers])
            try audioSession.setActive(true, options: .notifyOthersOnDeactivation)

            let request = SFSpeechAudioBufferRecognitionRequest()
            request.shouldReportPartialResults = true
            recognitionRequest = request

            let inputNode = audioEngine.inputNode
            let recordingFormat = inputNode.outputFormat(forBus: 0)
            guard recordingFormat.sampleRate > 0, recordingFormat.channelCount > 0 else {
                AppLogger.handsFree.error("無効なオーディオ入力フォーマット (sampleRate=\(recordingFormat.sampleRate), ch=\(recordingFormat.channelCount))")
                errorMessage = L10n.string("error.speech_denied")
                stopListening()
                return
            }
            inputNode.removeTap(onBus: 0)
            inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { buffer, _ in
                request.append(buffer)
            }

            audioEngine.prepare()
            try audioEngine.start()
            isListening = true
            AppLogger.handsFree.info("音声コマンド認識開始 (\(localeID))")

            recognitionTask = recognizer.recognitionTask(with: request) { [weak self] result, error in
                Task { @MainActor [weak self] in
                    guard let self else { return }
                    if let result {
                        let transcript = result.bestTranscription.formattedString
                        self.handleTranscript(transcript)
                    }
                    if let error {
                        AppLogger.handsFree.debug("音声認識セッション終了: \(error.localizedDescription)")
                        if self.shouldKeepListening {
                            self.restartSessionAfterDelay()
                        }
                    }
                }
            }
        } catch {
            AppLogger.handsFree.error("音声認識起動エラー: \(error.localizedDescription)")
            errorMessage = error.localizedDescription
            stopListening()
        }
    }

    private func handleTranscript(_ transcript: String) {
        let now = Date()
        guard now.timeIntervalSince(lastTriggerTime) >= debounceInterval else { return }
        if let action = VoiceCommandParser.parse(transcript: transcript) {
            lastTriggerTime = now
            lastRecognizedText = action.displayLabel.text
            AppLogger.handsFree.info("音声コマンド実行: \(action.rawValue)")
            onCommand?(action)
            // 同じ語句の再反応を避けるためセッションを軽くリフレッシュ
            restartSessionAfterDelay()
        }
    }

    private func restartSessionAfterDelay() {
        guard shouldKeepListening else { return }
        teardownSessionOnly()
        restartTask?.cancel()
        restartTask = Task { @MainActor [weak self] in
            try? await Task.sleep(nanoseconds: 450_000_000)
            guard !Task.isCancelled, let self, self.shouldKeepListening else { return }
            self.beginRecognitionSession()
        }
    }

    /// 音声認識を安全に完全停止する（待機中の自動再起動もキャンセル）
    func stopListening() {
        shouldKeepListening = false
        restartTask?.cancel()
        restartTask = nil
        teardownSessionOnly()
    }

    private func teardownSessionOnly() {
        if audioEngine.isRunning {
            audioEngine.stop()
            audioEngine.inputNode.removeTap(onBus: 0)
        }
        recognitionRequest?.endAudio()
        recognitionRequest = nil
        recognitionTask?.cancel()
        recognitionTask = nil
        isListening = false
    }
}
