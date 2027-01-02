import SafariServices
import SwiftUI
import UIKit
import WebKit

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
    @State private var activeVideoItem: EmbeddedVideoItem?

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
            if let refVideo = step.referenceVideo {
                Button {
                    activeVideoItem = EmbeddedVideoItem(video: refVideo)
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
            StepVideoPlayerSheet(video: item.video)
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

/// 工程動画をアプリ内で再生するシート
/// - YouTube 公式の埋め込みプレイヤー（プライバシー強化モード youtube-nocookie.com）を使用し、
///   字幕は自動で OFF・関連動画/アノテーションも非表示にする。
/// - 埋め込みが許可されていない動画などで再生エラーになった場合は、YouTube 公式ページ（Safari）へフォールバックする。
/// - ※ YouTube 側が配信する動画広告は YouTube の仕様上アプリから非表示にできない。
private struct EmbeddedVideoItem: Identifiable {
    let video: StepReferenceVideo
    var id: String { "\(video.videoId)-\(video.startSeconds)" }
}

private struct StepVideoPlayerSheet: View {
    let video: StepReferenceVideo
    @Environment(\.dismiss) private var dismiss
    @State private var embedFailed = false
    @State private var playerReady = false
    @State private var showSafariFallback = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                if embedFailed {
                    VStack(spacing: 12) {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.orange)
                        Text(L10n.string("guide.video_embed_failed"))
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .frame(maxWidth: .infinity, minHeight: 220)
                } else {
                    YouTubeEmbedView(
                        video: video,
                        onReady: { playerReady = true },
                        onError: { errorCode in
                            AppLogger.general.error("YouTube 埋め込み再生エラー: videoId=\(video.videoId, privacy: .public) code=\(errorCode, privacy: .public)")
                            embedFailed = true
                        }
                    )
                    .aspectRatio(16.0 / 9.0, contentMode: .fit)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .task {
                        try? await Task.sleep(for: .seconds(10))
                        if !playerReady {
                            embedFailed = true
                        }
                    }
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(video.title.text)
                        .font(.headline)
                    Text("\(L10n.string("guide.step_video_source")): \(video.channelName)（YouTube・\(video.formattedStartTime)〜）")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                if let url = video.watchURL {
                    Button {
                        showSafariFallback = true
                    } label: {
                        Label(L10n.string("guide.video_open_youtube"), systemImage: "safari")
                            .font(.subheadline.bold())
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .sheet(isPresented: $showSafariFallback) {
                        SafariVideoSheet(url: url)
                            .ignoresSafeArea()
                    }
                }

                Spacer()
            }
            .padding()
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L10n.string("common.close")) { dismiss() }
                }
            }
        }
    }
}

/// YouTube IFrame Player API を WKWebView で表示する埋め込みビュー（字幕 OFF）
private struct YouTubeEmbedView: UIViewRepresentable {
    let video: StepReferenceVideo
    let onReady: () -> Void
    let onError: (Int) -> Void

    func makeCoordinator() -> Coordinator {
        Coordinator(onReady: onReady, onError: onError)
    }

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []
        configuration.userContentController.add(context.coordinator, name: "playerReady")
        configuration.userContentController.add(context.coordinator, name: "playerError")
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.isOpaque = false
        webView.backgroundColor = .black
        webView.scrollView.isScrollEnabled = false
        webView.loadHTMLString(Self.html(for: video), baseURL: URL(string: "https://com.shirokumacamp.sabakinavi"))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    static func dismantleUIView(_ uiView: WKWebView, coordinator: Coordinator) {
        uiView.configuration.userContentController.removeScriptMessageHandler(forName: "playerReady")
        uiView.configuration.userContentController.removeScriptMessageHandler(forName: "playerError")
        uiView.stopLoading()
    }

    /// 字幕 OFF（cc_load_policy=0 + 字幕モジュールのアンロード）、関連動画・アノテーション非表示の埋め込み HTML
    static func html(for video: StepReferenceVideo) -> String {
        // videoId は英数字・ハイフン・アンダースコアのみ許可（HTML/JS インジェクション防止）
        let allowed = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_")
        let safeId = String(video.videoId.unicodeScalars.filter { allowed.contains($0) }.map(Character.init))
        let start = max(0, video.startSeconds)
        return """
        <!DOCTYPE html>
        <html><head>
        <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
        <style>html,body{margin:0;padding:0;background:#000;height:100%;overflow:hidden}#player{position:absolute;top:0;left:0;width:100%;height:100%}</style>
        </head><body>
        <div id="player"></div>
        <script src="https://www.youtube.com/iframe_api"></script>
        <script>
        var player;
        function disableCaptions(p){
          try { p.unloadModule('captions'); } catch(e) {}
          try { p.unloadModule('cc'); } catch(e) {}
          try { p.setOption('captions','track',{}); } catch(e) {}
        }
        function onYouTubeIframeAPIReady(){
          player = new YT.Player('player', {
            host: 'https://www.youtube-nocookie.com',
            videoId: '\(safeId)',
            playerVars: {
              start: \(start), playsinline: 1, rel: 0, iv_load_policy: 3,
              cc_load_policy: 0, modestbranding: 1, autoplay: 1, fs: 1,
              origin: 'https://com.shirokumacamp.sabakinavi'
            },
            events: {
              onReady: function(e){
                disableCaptions(e.target);
                window.webkit.messageHandlers.playerReady.postMessage(1);
              },
              onStateChange: function(e){ if (e.data === 1) { disableCaptions(e.target); } },
              onApiChange: function(e){ disableCaptions(e.target); },
              onError: function(e){ window.webkit.messageHandlers.playerError.postMessage(e.data); }
            }
          });
        }
        </script>
        </body></html>
        """
    }

    final class Coordinator: NSObject, WKScriptMessageHandler {
        let onReady: () -> Void
        let onError: (Int) -> Void

        init(onReady: @escaping () -> Void, onError: @escaping (Int) -> Void) {
            self.onReady = onReady
            self.onError = onError
        }

        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            if message.name == "playerReady" {
                DispatchQueue.main.async { [onReady] in
                    onReady()
                }
                return
            }
            let code = (message.body as? Int) ?? -1
            DispatchQueue.main.async { [onError] in
                onError(code)
            }
        }
    }
}

/// YouTube 公式ページをアプリ内で安全に表示する Safari シート（埋め込み不可時のフォールバック）
private struct SafariVideoSheet: UIViewControllerRepresentable {
    let url: URL

    func makeUIViewController(context: Context) -> SFSafariViewController {
        SFSafariViewController(url: url)
    }

    func updateUIViewController(_ uiViewController: SFSafariViewController, context: Context) {}
}
