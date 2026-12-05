import AVKit
import SwiftUI

/// 工程ごとの超ショート（5秒）自動ループプレイヤー
/// 現在はインタラクティブ図解を再生し、将来的にローカルMP4（AVPlayerLooper）へそのまま差し替え可能
struct StepLoopPlayerView: View {
    let fishId: String
    let step: FilletingStep
    let toolMode: ToolMode
    let fishColor: Color
    let isLeftHanded: Bool
    @Binding var isPlaying: Bool
    /// 外部からのリプレイ指示トークン（音声「もう一回」等でインクリメント）
    let replayToken: Int

    @State private var playbackSpeed: Double = 1.0
    @State private var progress: Double = 0.0
    @State private var timerCancellable: Timer?

    var body: some View {
        VStack(spacing: 10) {
            ZStack(alignment: .topTrailing) {
                switch step.mediaSource {
                case .interactiveDiagram(let diagramType):
                    FishDiagramCanvas(
                        fishId: fishId,
                        animationType: diagramType,
                        toolMode: toolMode,
                        knifeGuide: step.knifeGuide,
                        fishColor: fishColor,
                        progress: progress,
                        isLeftHanded: isLeftHanded
                    )
                case .localVideo:
                    // 将来的に実写ショートMP4を配置した際の再生枠
                    FishDiagramCanvas(
                        fishId: fishId,
                        animationType: .threePieceFillet,
                        toolMode: toolMode,
                        knifeGuide: step.knifeGuide,
                        fishColor: fishColor,
                        progress: progress,
                        isLeftHanded: isLeftHanded
                    )
                }

                // 5秒ループバッジ
                Label(L10n.string("guide.loop_badge"), systemImage: "repeat")
                    .font(.caption2.bold())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(.ultraThinMaterial)
                    .clipShape(Capsule())
                    .padding(12)
            }
            .frame(height: 270)
            .clipShape(RoundedRectangle(cornerRadius: 16))

            // プログレスバー＆コントロール
            VStack(spacing: 8) {
                ProgressView(value: progress)
                    .tint(fishColor)

                HStack(spacing: 14) {
                    Button {
                        isPlaying.toggle()
                    } label: {
                        Label(
                            isPlaying ? VoiceAction.pause.displayLabel.text : VoiceAction.play.displayLabel.text,
                            systemImage: isPlaying ? "pause.fill" : "play.fill"
                        )
                        .font(.caption.bold())
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)

                    Button {
                        progress = 0
                        isPlaying = true
                    } label: {
                        Label(VoiceAction.repeatStep.displayLabel.text, systemImage: "gobackward")
                            .font(.caption.bold())
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)

                    Spacer()

                    Button {
                        playbackSpeed = (playbackSpeed == 1.0) ? 0.5 : 1.0
                    } label: {
                        Text(playbackSpeed == 1.0 ? "1.0x" : "0.5x")
                            .font(.caption.bold().monospacedDigit())
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(playbackSpeed == 0.5 ? Color.accentColor.opacity(0.2) : Color(.secondarySystemBackground))
                            .foregroundStyle(playbackSpeed == 0.5 ? Color.accentColor : .primary)
                            .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .onAppear { startLoopTimer() }
        .onDisappear { stopLoopTimer() }
        .onChange(of: step.id) { _, _ in
            progress = 0
        }
        .onChange(of: replayToken) { _, _ in
            progress = 0
            isPlaying = true
        }
    }

    private func startLoopTimer() {
        stopLoopTimer()
        let interval = 0.04
        timerCancellable = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { _ in
            guard isPlaying else { return }
            let duration = max(1.0, step.durationSeconds)
            let delta = (interval / duration) * playbackSpeed
            progress += delta
            if progress >= 1.0 {
                progress = 0.0
            }
        }
    }

    private func stopLoopTimer() {
        timerCancellable?.invalidate()
        timerCancellable = nil
    }
}
