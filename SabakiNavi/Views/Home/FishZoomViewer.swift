import SwiftUI
import UIKit

// MARK: - ピンチズーム対応の汎用コンテナ

/// ピンチで拡大縮小、拡大中はドラッグで移動、ダブルタップで拡大／等倍を切り替えられる汎用コンテナ
/// - 魚アイコン・鮮魚写真・手順図解など、小さくて見辛い画像を大きく確認するために使用する
struct ZoomableContainer<Content: View>: View {
    var minScale: CGFloat = 1.0
    var maxScale: CGFloat = 5.0
    var doubleTapScale: CGFloat = 2.5
    @ViewBuilder var content: () -> Content

    @State private var scale: CGFloat = 1.0
    @State private var lastScale: CGFloat = 1.0
    @State private var offset: CGSize = .zero
    @State private var lastOffset: CGSize = .zero

    var body: some View {
        GeometryReader { proxy in
            content()
                .frame(width: proxy.size.width, height: proxy.size.height)
                .scaleEffect(scale)
                .offset(offset)
                .contentShape(Rectangle())
                .gesture(magnifyGesture(in: proxy.size).simultaneously(with: dragGesture(in: proxy.size)))
                .onTapGesture(count: 2) {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) {
                        if scale > minScale + 0.01 {
                            resetZoom()
                        } else {
                            scale = Self.clamp(doubleTapScale, min: minScale, max: maxScale)
                            lastScale = scale
                        }
                    }
                }
                .accessibilityAddTraits(.allowsDirectInteraction)
                .accessibilityHint(L10n.string("zoom.gesture_hint"))
        }
        .clipped()
    }

    private func magnifyGesture(in size: CGSize) -> some Gesture {
        MagnifyGesture()
            .onChanged { value in
                scale = Self.clamp(lastScale * value.magnification, min: minScale, max: maxScale)
            }
            .onEnded { _ in
                lastScale = scale
                if scale <= minScale + 0.01 {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) { resetZoom() }
                } else {
                    offset = Self.clampOffset(offset, scale: scale, size: size)
                    lastOffset = offset
                }
            }
    }

    private func dragGesture(in size: CGSize) -> some Gesture {
        DragGesture(minimumDistance: 10)
            .onChanged { value in
                // 等倍時はドラッグで動かさない（シートのスワイプ操作と競合させない）
                guard scale > minScale + 0.01 else { return }
                let proposed = CGSize(
                    width: lastOffset.width + value.translation.width,
                    height: lastOffset.height + value.translation.height
                )
                offset = Self.clampOffset(proposed, scale: scale, size: size)
            }
            .onEnded { _ in
                lastOffset = offset
            }
    }

    private func resetZoom() {
        scale = minScale
        lastScale = minScale
        offset = .zero
        lastOffset = .zero
    }

    /// 倍率を指定範囲に収める（NaN・無限大の場合は最小倍率に戻す）
    static func clamp(_ value: CGFloat, min minValue: CGFloat, max maxValue: CGFloat) -> CGFloat {
        guard value.isFinite else { return minValue }
        return Swift.min(Swift.max(value, minValue), maxValue)
    }

    /// 拡大後のコンテンツが画面外へ飛び出し過ぎないよう移動量を制限する
    static func clampOffset(_ proposed: CGSize, scale: CGFloat, size: CGSize) -> CGSize {
        let maxX = Swift.max(0, (size.width * scale - size.width) / 2)
        let maxY = Swift.max(0, (size.height * scale - size.height) / 2)
        return CGSize(
            width: Swift.min(Swift.max(proposed.width, -maxX), maxX),
            height: Swift.min(Swift.max(proposed.height, -maxY), maxY)
        )
    }
}

// MARK: - 魚アイコン／鮮魚写真の全画面拡大ビューア

/// 魚のアイコン（可愛いイラスト）と鮮魚写真を全画面で大きく表示するビューア
/// - 写真アセット（FishPhoto_<id>）がある場合は「イラスト／写真」を切り替えて表示できる
struct FishZoomViewer: View {
    let fish: FishSpecies
    var initialMode: Mode = .illustration
    @Environment(\.dismiss) private var dismiss

    enum Mode: Hashable {
        case illustration
        case photo
    }

    @State private var mode: Mode = .illustration

    private var photoName: String { "FishPhoto_\(fish.id)" }
    private var hasPhoto: Bool { UIImage(named: photoName) != nil }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(spacing: 16) {
                    if hasPhoto {
                        Picker(L10n.string("zoom.mode_picker"), selection: $mode) {
                            Text(L10n.string("zoom.mode.illustration")).tag(Mode.illustration)
                            Text(L10n.string("zoom.mode.photo")).tag(Mode.photo)
                        }
                        .pickerStyle(.segmented)
                        .padding(.horizontal)
                    }

                    ZoomableContainer {
                        zoomContent
                    }
                    // 表示モード切替時にズーム状態をリセットする
                    .id(mode)

                    VStack(spacing: 4) {
                        Text(fish.name.text)
                            .font(.title2.bold())
                            .foregroundStyle(.white)
                        Text(L10n.string("zoom.gesture_hint"))
                            .font(.footnote)
                            .foregroundStyle(.white.opacity(0.75))
                            .multilineTextAlignment(.center)
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 8)
                }
                .padding(.top, 8)
            }
            .navigationTitle(L10n.string("zoom.title"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L10n.string("common.close")) { dismiss() }
                        .foregroundStyle(.white)
                }
            }
        }
        .onAppear {
            mode = (initialMode == .photo && hasPhoto) ? .photo : .illustration
        }
    }

    @ViewBuilder
    private var zoomContent: some View {
        if mode == .photo && hasPhoto {
            Image(photoName)
                .resizable()
                .scaledToFit()
                .accessibilityLabel(L10n.format("zoom.photo_accessibility", fish.name.text))
        } else {
            GeometryReader { proxy in
                // ベクター描画（Canvas）なので大きく表示しても輪郭がぼやけない
                let side = max(1, min(proxy.size.width, proxy.size.height) * 0.9)
                KawaiiFishBadgeView(fish: fish, size: side)
                    .frame(width: proxy.size.width, height: proxy.size.height)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel(L10n.format("zoom.icon_accessibility", fish.name.text))
            }
        }
    }
}

// MARK: - タップで拡大できる魚アイコンボタン

/// 一覧カード等に配置する「タップで全画面拡大」できる魚アイコン（右下に虫めがねマーク付き）
struct ZoomableFishBadgeButton: View {
    let fish: FishSpecies
    let size: CGFloat
    var isSilhouette: Bool = false

    @State private var showViewer = false

    var body: some View {
        Button {
            showViewer = true
        } label: {
            KawaiiFishBadgeView(fish: fish, size: size, isSilhouette: isSilhouette)
                .overlay(alignment: .bottomTrailing) {
                    Image(systemName: "plus.magnifyingglass")
                        .font(.system(size: max(10, size * 0.18), weight: .bold))
                        .padding(max(3, size * 0.06))
                        .background(Circle().fill(Color.black.opacity(0.55)))
                        .foregroundStyle(.white)
                        .accessibilityHidden(true)
                }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(L10n.format("zoom.open_accessibility", fish.name.text))
        .accessibilityHint(L10n.string("zoom.open_hint"))
        .fullScreenCover(isPresented: $showViewer) {
            FishZoomViewer(fish: fish)
        }
    }
}
