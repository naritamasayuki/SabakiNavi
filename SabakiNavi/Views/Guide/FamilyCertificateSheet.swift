import StoreKit
import SwiftUI
import UIKit

/// 親子で捌ききった達成感を形にする「おやこ おさかなさばき 認定証（表彰状）」シート
struct FamilyCertificateSheet: View {
    let fish: FishSpecies
    let routeTitle: String
    let childName: String
    var onOpenAddRecord: () -> Void

    @Environment(\.dismiss) private var dismiss
    @Environment(\.requestReview) private var requestReview
    /// 認定証（全工程完了）を表示した回数。レビュー依頼タイミングの判定に使う
    @AppStorage("sabakinavi_certificate_view_count") private var certificateViewCount = 0
    @State private var renderedImage: UIImage?
    @State private var hasCountedThisAppear = false

    private var displayChildName: String {
        let trimmed = childName.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? L10n.string("family.child_name.default") : trimmed
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    certificateCard
                        .shadow(color: .black.opacity(0.10), radius: 8, y: 4)

                    // シェア・保存ボタン
                    if let image = renderedImage {
                        let preview = SharePreview(
                            L10n.string("family.certificate.title"),
                            image: Image(uiImage: image)
                        )
                        ShareLink(item: Image(uiImage: image), preview: preview) {
                            Label(L10n.string("family.certificate.share"), systemImage: "square.and.arrow.up.fill")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .frame(height: 52)
                                .background(Color.orange)
                                .foregroundStyle(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                    }

                    // 図鑑に写真＆メモも残すボタン
                    Button {
                        dismiss()
                        onOpenAddRecord()
                    } label: {
                        Label(L10n.string("family.certificate.save_record"), systemImage: "book.pages.fill")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                            .background(Color.accentColor)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                }
                .padding()
            }
            .navigationTitle(L10n.string("family.certificate.title"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L10n.string("common.close")) { dismiss() }
                }
            }
            .onAppear {
                renderCertificateImage()
                requestReviewIfAppropriate()
            }
        }
    }

    /// 1 魚種を最後まで捌ききった達成の瞬間（1 回目・4 回目）にレビューを依頼する
    private func requestReviewIfAppropriate() {
        guard !hasCountedThisAppear else { return }
        hasCountedThisAppear = true
        certificateViewCount += 1
        if certificateViewCount == 1 {
            Task { await SeasonalReminder.scheduleMonthly() }
        }
        guard certificateViewCount == 1 || certificateViewCount == 4 else { return }
        Task { @MainActor in
            // 認定証のアニメーション・描画を見せてから表示する
            try? await Task.sleep(for: .seconds(2.0))
            requestReview()
        }
    }

    private var certificateCard: some View {
        VStack(spacing: 14) {
            HStack {
                Image(systemName: "sparkles")
                    .foregroundStyle(.orange)
                Text(L10n.string("family.certificate.title"))
                    .font(.headline.bold())
                    .foregroundStyle(Color(hex: "#0E5B87"))
                Image(systemName: "sparkles")
                    .foregroundStyle(.orange)
            }

            KawaiiFishBadgeView(fish: fish, size: 92)

            Text(L10n.format("family.certificate.recipient", displayChildName))
                .font(.title2.bold())
                .foregroundStyle(.primary)

            VStack(spacing: 4) {
                Text(fish.name.text)
                    .font(.headline)
                    .foregroundStyle(fish.themeColor)
                Text(routeTitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.85))
            .clipShape(RoundedRectangle(cornerRadius: 12))

            Text(L10n.string("family.certificate.subtitle"))
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            HStack {
                Text(Date().formatted(date: .long, time: .omitted))
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                Spacer()
                HStack(spacing: 3) {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(.red)
                    Text(L10n.string("home.title"))
                        .font(.caption.bold())
                        .foregroundStyle(.red)
                }
            }
            .padding(.top, 6)
        }
        .padding(22)
        .frame(maxWidth: .infinity)
        .background(
            LinearGradient(
                colors: [Color(hex: "#FFFDF5"), Color(hex: "#E6F7FF")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .strokeBorder(Color.orange.opacity(0.65), style: StrokeStyle(lineWidth: 4, dash: [8, 4]))
        )
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    @MainActor
    private func renderCertificateImage() {
        let renderer = ImageRenderer(content: certificateCard.frame(width: 340).padding())
        renderer.scale = 2.0
        renderedImage = renderer.uiImage
    }
}
