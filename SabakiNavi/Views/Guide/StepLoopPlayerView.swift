import SafariServices
import SwiftUI
import UIKit

/// アプリ内完結で一目でわかる料理絵本レベルの手元アップ図解ビューア（タップで全画面拡大対応）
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

    @State private var pulseHighlight: Bool = false
    @State private var showFullScreenZoom: Bool = false
    @State private var activeVideoItem: SafariVideoItem?

    private var illustrationAssetName: String {
        // ステップ専用イラスト（StepGuide_<step.id>）があれば最優先で使用
        let stepSpecificName = "StepGuide_\(step.id)"
        if UIImage(named: stepSpecificName) != nil {
            return stepSpecificName
        }
        if fishId == "surumeika" {
            return "StepGuide_SquidPull"
        }
        if fishId == "shrimp" {
            return "StepGuide_ShrimpDevein"
        }
        if fishId == "madako" {
            return "StepGuide_SeafoodPrep"
        }
        if fishId == "iwashi" {
            switch step.mediaSource {
            case .interactiveDiagram(.scaling):
                return "StepGuide_Iwashi_Scaling"
            case .interactiveDiagram(.headCut), .interactiveDiagram(.gutting):
                return "StepGuide_Iwashi_HeadGut"
            case .interactiveDiagram(.handOpen), .interactiveDiagram(.backOpen):
                return "StepGuide_Iwashi_HandOpen"
            default:
                return "StepGuide_Iwashi_HandOpen"
            }
        }
        switch step.mediaSource {
        case .interactiveDiagram(let type):
            switch type {
            case .scaling:
                return "StepGuide_Scaling"
            case .zeigoRemoval:
                return "StepGuide_Zeigo"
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

    var body: some View {
        VStack(spacing: 8) {
            // メインの手元アップ絵本風図解イラスト（タップで全画面拡大）
            Button {
                showFullScreenZoom = true
            } label: {
                ZStack {
                    Color.clear
                        .frame(maxWidth: .infinity)
                        .frame(height: 245)
                        .overlay {
                            Image(illustrationAssetName)
                                .resizable()
                                .scaledToFill()
                                .scaleEffect(x: isLeftHanded ? -1 : 1, y: 1)
                        }
                        .clipped()

                    VStack {
                        HStack {
                            // 左上: 包丁角度・道具ガイド
                            Label(step.knifeGuide.angleLabel.text, systemImage: toolIconName)
                                .font(.caption.bold())
                                .lineLimit(2)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(Color.white.opacity(0.94))
                                .foregroundStyle(Color(hex: "#0E5B87"))
                                .clipShape(Capsule())
                                .shadow(color: .black.opacity(0.12), radius: 3, y: 1)

                            Spacer(minLength: 8)

                            if isLeftHanded {
                                Text(L10n.string("guide.handsfree.left_handed_badge"))
                                    .font(.caption2.bold())
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.orange.opacity(0.92))
                                    .foregroundStyle(.white)
                                    .clipShape(Capsule())
                            } else {
                                Image(systemName: "arrow.up.left.and.arrow.down.right")
                                    .font(.caption.bold())
                                    .padding(7)
                                    .background(Color.black.opacity(0.45))
                                    .foregroundStyle(.white)
                                    .clipShape(Circle())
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
                                .multilineTextAlignment(.leading)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 7)
                        .background(Color(hex: "#0D2B3E").opacity(0.86))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    .padding(12)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 245)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.accentColor.opacity(0.25), lineWidth: 1.5)
                )
                .shadow(color: .black.opacity(0.06), radius: 6, y: 3)
            }
            .buttonStyle(.plain)

            // アプリ内完結の拡大ヒント
            HStack(spacing: 4) {
                Image(systemName: "magnifyingglass.circle.fill")
                    .font(.caption)
                    .foregroundStyle(Color.accentColor)
                Text(L10n.string("guide.watch_real_video"))
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                Spacer()
            }

            // 工程別の実写参考動画（YouTube 公式URL・出典明記）
            if let refVideo = step.referenceVideo, let watchURL = refVideo.watchURL {
                Button {
                    activeVideoItem = SafariVideoItem(url: watchURL)
                } label: {
                    HStack(spacing: 10) {
                        Image(systemName: "play.rectangle.fill")
                            .font(.title3)
                            .foregroundStyle(.red)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(L10n.string("guide.step_video_button"))
                                .font(.subheadline.bold())
                                .foregroundStyle(.primary)
                            Text(refVideo.startSeconds > 0
                                 ? "\(L10n.string("guide.step_video_source")): \(refVideo.channelName)（YouTube・\(refVideo.formattedStartTime)〜）"
                                 : "\(L10n.string("guide.step_video_source")): \(refVideo.channelName)（YouTube）")
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.caption.bold())
                            .foregroundStyle(.secondary)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .buttonStyle(.plain)
            }
        }
        .sheet(item: $activeVideoItem) { item in
            SafariVideoSheet(url: item.url)
                .ignoresSafeArea()
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                pulseHighlight = true
            }
        }
        .onChange(of: replayToken) { _, _ in
            pulseHighlight = false
            withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) {
                pulseHighlight = true
            }
        }
        .sheet(isPresented: $showFullScreenZoom) {
            NavigationStack {
                ZStack {
                    Color.black.ignoresSafeArea()
                    VStack(spacing: 16) {
                        Image(illustrationAssetName)
                            .resizable()
                            .scaledToFit()
                            .scaleEffect(x: isLeftHanded ? -1 : 1, y: 1)
                            .padding()

                        Text(step.knifeGuide.cutInstruction.text)
                            .font(.headline)
                            .foregroundStyle(.white)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button(L10n.string("common.close")) {
                            showFullScreenZoom = false
                        }
                        .foregroundStyle(.white)
                    }
                }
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

private struct SafariVideoItem: Identifiable {
    let url: URL
    var id: String { url.absoluteString }
}

/// YouTube 公式ページをアプリ内で安全に表示する Safari シート
private struct SafariVideoSheet: UIViewControllerRepresentable {
    let url: URL

    func makeUIViewController(context: Context) -> SFSafariViewController {
        SFSafariViewController(url: url)
    }

    func updateUIViewController(_ uiViewController: SFSafariViewController, context: Context) {}
}
