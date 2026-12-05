import SwiftUI

/// プロの料理絵本レベルの手元アップ図解イラスト＋実写お手本動画リンクを備えたわかりやすい手順ビューア
struct StepLoopPlayerView: View {
    let fishId: String
    let fishName: String
    let step: FilletingStep
    let toolMode: ToolMode
    let fishColor: Color
    let isLeftHanded: Bool
    @Binding var isPlaying: Bool
    /// 外部からのリプレイ指示トークン（音声「もう一回」等でインクリメント）
    let replayToken: Int

    @Environment(\.openURL) private var openURL
    @State private var pulseHighlight: Bool = false

    private var illustrationAssetName: String {
        if fishId == "shrimp" || fishId == "surumeika" || fishId == "madako" {
            return "StepGuide_SeafoodPrep"
        }
        switch step.mediaSource {
        case .interactiveDiagram(let type):
            switch type {
            case .scaling, .zeigoRemoval:
                return "StepGuide_Scaling"
            case .headCut, .gutting:
                return "StepGuide_HeadGut"
            case .threePieceFillet:
                return "StepGuide_ThreePiece"
            case .backOpen, .handOpen:
                return "StepGuide_BackHandOpen"
            case .skinning, .trimming:
                return "StepGuide_SkinTrim"
            case .squidPull:
                return "StepGuide_SeafoodPrep"
            }
        case .localVideo:
            return "StepGuide_ThreePiece"
        }
    }

    /// 該当魚種×工程の実写お手本動画検索URLを安全に生成する
    private var realVideoSearchURL: URL? {
        let isJapanese = Locale.current.language.languageCode?.identifier.lowercased() == "ja"
        let query = isJapanese
            ? "\(fishName) \(step.title.ja) さばき方 初心者"
            : "how to fillet \(fishName) \(step.title.en) beginner"
        var components = URLComponents()
        components.scheme = "https"
        components.host = "www.youtube.com"
        components.path = "/results"
        components.queryItems = [URLQueryItem(name: "search_query", value: query)]
        return components.url
    }

    var body: some View {
        VStack(spacing: 10) {
            // メインの手元アップ絵本風図解イラスト
            ZStack {
                Image(illustrationAssetName)
                    .resizable()
                    .scaledToFill()
                    .scaleEffect(x: isLeftHanded ? -1 : 1, y: 1)
                    .frame(maxWidth: .infinity)
                    .frame(height: 230)
                    .clipped()

                // 視認性を高める上下のやわらかいグラデーション＆バッジ
                VStack {
                    HStack {
                        // 左上: 包丁角度・道具ガイド
                        Label(step.knifeGuide.angleLabel.text, systemImage: toolIconName)
                            .font(.caption.bold())
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Color.white.opacity(0.94))
                            .foregroundStyle(Color(hex: "#0E5B87"))
                            .clipShape(Capsule())
                            .shadow(color: .black.opacity(0.12), radius: 3, y: 1)

                        Spacer()

                        if isLeftHanded {
                            Text(L10n.string("guide.handsfree.left_handed_badge"))
                                .font(.caption2.bold())
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.orange.opacity(0.92))
                                .foregroundStyle(.white)
                                .clipShape(Capsule())
                        }
                    }

                    Spacer()

                    // 下部: 一目でわかる切り込み・動かし方キャプション
                    HStack(spacing: 6) {
                        Image(systemName: "arrow.right.circle.fill")
                            .foregroundStyle(.yellow)
                            .scaleEffect(pulseHighlight ? 1.15 : 1.0)
                        Text(step.knifeGuide.cutInstruction.text)
                            .font(.caption.bold())
                            .foregroundStyle(.white)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 7)
                    .background(Color(hex: "#0D2B3E").opacity(0.86))
                    .clipShape(Capsule())
                }
                .padding(12)
            }
            .frame(height: 230)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.accentColor.opacity(0.25), lineWidth: 1.5)
            )
            .shadow(color: .black.opacity(0.06), radius: 6, y: 3)

            // 実写お手本動画への1タップ補助ボタン
            if let videoURL = realVideoSearchURL {
                Button {
                    openURL(videoURL)
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "play.rectangle.fill")
                            .foregroundStyle(.red)
                        Text(L10n.string("guide.watch_real_video"))
                            .font(.caption.bold())
                            .foregroundStyle(.primary)
                        Spacer()
                        Image(systemName: "arrow.up.right")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 9)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .buttonStyle(.plain)
            }
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                pulseHighlight = true
            }
        }
        .onChange(of: replayToken) { _, _ in
            // 音声「もう一回」時のビジュアルフィードバック
            pulseHighlight = false
            withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) {
                pulseHighlight = true
            }
        }
    }

    private var toolIconName: String {
        if toolMode == .beginnerSantokuShears && step.knifeGuide.allowsKitchenShears {
            return "scissors"
        }
        return "angle"
    }
}
