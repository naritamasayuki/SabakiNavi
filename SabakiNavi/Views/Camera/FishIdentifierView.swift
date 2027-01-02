import AVFoundation
import PhotosUI
import SwiftUI
import UIKit

/// カメラ撮影用 UIImagePickerController ラッパー
struct CameraCapturePicker: UIViewControllerRepresentable {
    @Binding var selectedImage: UIImage?
    @Environment(\.dismiss) private var dismiss

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: CameraCapturePicker
        init(_ parent: CameraCapturePicker) { self.parent = parent }

        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
            if let image = info[.originalImage] as? UIImage {
                parent.selectedImage = image
            }
            parent.dismiss()
        }

        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.dismiss()
        }
    }
}

/// 魚種判定カメラ画面（オンデバイス解析＋特徴アシスト＋捌き方ページ直行）
struct FishIdentifierView: View {
    @EnvironmentObject private var subscriptionManager: SubscriptionManager

    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var capturedImage: UIImage?
    @State private var showCameraSheet: Bool = false
    @State private var showCameraUnavailableAlert: Bool = false
    @State private var showCameraSettingsAlert: Bool = false
    @State private var showLimitReachedAlert: Bool = false
    @State private var hasUnrecognizedImage: Bool = false
    @State private var analysisTask: Task<Void, Never>?

    @State private var selectedColorHint: FishBodyColor?
    @State private var selectedShapeHint: FishBodyShape?
    @State private var isAnalyzing: Bool = false
    @State private var candidates: [FishIdentificationCandidate] = []

    var onOpenPaywall: () -> Void
    private let analyzer = FishImageAnalyzer()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text(L10n.string("camera.subtitle"))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text(L10n.string("disclaimer.camera_short_note"))
                        .font(.caption2)
                        .foregroundStyle(.red)

                    // 撮影・画像プレビュー枠
                    ZStack {
                        RoundedRectangle(cornerRadius: 18)
                            .fill(Color(.secondarySystemBackground))
                            .frame(height: 220)

                        if let image = capturedImage {
                            Color.clear
                                .frame(maxWidth: .infinity)
                                .frame(height: 220)
                                .overlay {
                                    Image(uiImage: image)
                                        .resizable()
                                        .scaledToFill()
                                }
                                .clipShape(RoundedRectangle(cornerRadius: 18))
                        } else {
                            VStack(spacing: 10) {
                                Image(systemName: "camera.metering.center.weighted")
                                    .font(.system(size: 46))
                                    .foregroundStyle(Color.accentColor)
                                Text(L10n.string("camera.take_photo"))
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }

                        if isAnalyzing {
                            ProgressView(L10n.string("camera.analyzing"))
                                .padding()
                                .background(.ultraThinMaterial)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }

                    // 撮影・ライブラリ選択ボタン
                    HStack(spacing: 12) {
                        Button {
                            guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
                                showCameraUnavailableAlert = true
                                return
                            }
                            let authStatus = AVCaptureDevice.authorizationStatus(for: .video)
                            if authStatus == .denied || authStatus == .restricted {
                                showCameraSettingsAlert = true
                            } else {
                                showCameraSheet = true
                            }
                        } label: {
                            Label(L10n.string("camera.take_photo"), systemImage: "camera.fill")
                                .font(.subheadline.bold())
                                .frame(maxWidth: .infinity)
                                .frame(height: 48)
                                .background(Color.accentColor)
                                .foregroundStyle(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }

                        PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                            Label(L10n.string("camera.choose_photo"), systemImage: "photo.on.rectangle")
                                .font(.subheadline.bold())
                                .frame(maxWidth: .infinity)
                                .frame(height: 48)
                                .background(Color(.secondarySystemBackground))
                                .foregroundStyle(.primary)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }

                    // 特徴アシスト（色・シルエットで精度アップ）
                    VStack(alignment: .leading, spacing: 10) {
                        Text(L10n.string("camera.hint.title"))
                            .font(.subheadline.bold())

                        Text(L10n.string("camera.hint.color"))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                ForEach(FishBodyColor.allCases) { color in
                                    hintChip(
                                        title: color.label.text,
                                        selected: selectedColorHint == color
                                    ) {
                                        selectedColorHint = (selectedColorHint == color) ? nil : color
                                        rerunAnalysisIfImageExists()
                                    }
                                }
                            }
                        }

                        Text(L10n.string("camera.hint.shape"))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                ForEach(FishBodyShape.allCases) { shape in
                                    hintChip(
                                        title: shape.label.text,
                                        selected: selectedShapeHint == shape
                                    ) {
                                        selectedShapeHint = (selectedShapeHint == shape) ? nil : shape
                                        rerunAnalysisIfImageExists()
                                    }
                                }
                            }
                        }
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                    if hasUnrecognizedImage && !isAnalyzing {
                        HStack(alignment: .top, spacing: 10) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundStyle(.red)
                            Text(L10n.string("camera.unrecognized_warning"))
                                .font(.caption)
                                .foregroundStyle(.primary)
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.red.opacity(0.10))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }

                    // 判定候補リスト → 捌き方ページへ直行
                    if !candidates.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text(L10n.string("camera.results.title"))
                                .font(.headline)

                            ForEach(candidates) { candidate in
                                NavigationLink(destination: FishDetailView(fish: candidate.fish, onOpenPaywall: onOpenPaywall)) {
                                    HStack(spacing: 12) {
                                        ZoomableFishBadgeButton(fish: candidate.fish, size: 66)
                                        VStack(alignment: .leading, spacing: 3) {
                                            Text(candidate.fish.name.text)
                                                .font(.headline)
                                                .foregroundStyle(.primary)
                                            if capturedImage != nil {
                                                Text(L10n.format("camera.confidence", Int(candidate.confidence * 100)))
                                                    .font(.caption.bold())
                                                    .foregroundStyle(Color.accentColor)
                                            } else {
                                                Text(L10n.string("camera.hint_candidate"))
                                                    .font(.caption.bold())
                                                    .foregroundStyle(.secondary)
                                            }
                                        }
                                        Spacer()
                                        Text(L10n.string("camera.open_guide"))
                                            .font(.caption.bold())
                                            .padding(.horizontal, 10)
                                            .padding(.vertical, 6)
                                            .background(Color.accentColor)
                                            .foregroundStyle(.white)
                                            .clipShape(Capsule())
                                    }
                                    .padding()
                                    .background(Color(.secondarySystemBackground))
                                    .clipShape(RoundedRectangle(cornerRadius: 14))
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle(L10n.string("camera.title"))
            .sheet(isPresented: $showCameraSheet) {
                CameraCapturePicker(selectedImage: $capturedImage)
            }
            .onChange(of: capturedImage) { _, newImage in
                if let newImage {
                    analyzeImage(newImage, consumeQuota: true)
                }
            }
            .onChange(of: selectedPhotoItem) { _, newItem in
                guard let newItem else { return }
                Task {
                    if let data = try? await newItem.loadTransferable(type: Data.self),
                       let image = UIImage(data: data) {
                        capturedImage = image
                    }
                    selectedPhotoItem = nil
                }
            }
            .alert(L10n.string("common.error"), isPresented: $showCameraUnavailableAlert) {
                Button(L10n.string("common.ok"), role: .cancel) {}
            } message: {
                Text(L10n.string("error.camera_unavailable"))
            }
            .alert(L10n.string("camera.permission.title"), isPresented: $showCameraSettingsAlert) {
                Button(L10n.string("camera.permission.open_settings")) {
                    if let url = URL(string: UIApplication.openSettingsURLString) {
                        UIApplication.shared.open(url)
                    }
                }
                Button(L10n.string("common.cancel"), role: .cancel) {}
            } message: {
                Text(L10n.string("camera.permission.body"))
            }
            .alert(L10n.string("paywall.title"), isPresented: $showLimitReachedAlert) {
                Button(L10n.string("home.pro_badge"), action: onOpenPaywall)
                Button(L10n.string("common.close"), role: .cancel) {}
            } message: {
                Text(L10n.string("camera.limit_reached"))
            }
        }
    }

    private func hintChip(title: String, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.caption.bold())
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(selected ? Color.accentColor : Color(.systemBackground))
                .foregroundStyle(selected ? .white : .primary)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }

    private func rerunAnalysisIfImageExists() {
        if let image = capturedImage {
            analyzeImage(image, consumeQuota: false)
        } else {
            hasUnrecognizedImage = false
            // 画像未選択時でも特徴ヒントだけで候補を絞り込み表示（%は表示しない）
            candidates = FishImageAnalyzer.scoreCandidates(
                catalog: FishCatalogData.allFish,
                averageRGB: [0.55, 0.60, 0.65],
                aspectRatio: 2.6,
                hintColor: selectedColorHint,
                hintShape: selectedShapeHint
            )
        }
    }

    private func analyzeImage(_ image: UIImage, consumeQuota: Bool) {
        if consumeQuota && !subscriptionManager.consumeCameraScanIfAllowed() {
            showLimitReachedAlert = true
            return
        }
        analysisTask?.cancel()
        hasUnrecognizedImage = false
        isAnalyzing = true
        analysisTask = Task {
            let results = await analyzer.identify(
                image: image,
                hintColor: selectedColorHint,
                hintShape: selectedShapeHint
            )
            guard !Task.isCancelled else { return }
            candidates = results
            hasUnrecognizedImage = results.isEmpty
            isAnalyzing = false
        }
    }
}
