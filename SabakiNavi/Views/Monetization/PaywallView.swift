import StoreKit
import SwiftUI

/// Pro プラン（サブスクリプション・買い切り）案内画面
struct PaywallView: View {
    @EnvironmentObject private var subscriptionManager: SubscriptionManager
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 22) {
                    // ヘッダー
                    VStack(spacing: 10) {
                        Image(systemName: "crown.fill")
                            .font(.system(size: 48))
                            .foregroundStyle(.yellow)
                            .padding()
                            .background(Color.accentColor.opacity(0.15))
                            .clipShape(Circle())

                        Text(L10n.string("paywall.title"))
                            .font(.title.bold())

                        Text(L10n.string("paywall.subtitle"))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 8)

                    // 特典リスト
                    VStack(alignment: .leading, spacing: 14) {
                        featureRow(icon: "fish.fill", text: L10n.string("paywall.feature.all_fish"))
                        featureRow(icon: "camera.viewfinder", text: L10n.string("paywall.feature.camera"))
                        featureRow(icon: "book.closed.fill", text: L10n.string("paywall.feature.journal"))
                        featureRow(icon: "hand.raised.slash.fill", text: L10n.string("paywall.feature.no_ads"))
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    if subscriptionManager.isProUser {
                        Label(L10n.string("paywall.active"), systemImage: "checkmark.seal.fill")
                            .font(.headline)
                            .foregroundStyle(.green)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.green.opacity(0.12))
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    } else if !subscriptionManager.products.isEmpty {
                        VStack(spacing: 12) {
                            ForEach(subscriptionManager.products, id: \.id) { product in
                                Button {
                                    Task { await subscriptionManager.purchase(product) }
                                } label: {
                                    HStack {
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(product.displayName)
                                                .font(.headline)
                                            Text(product.description)
                                                .font(.caption)
                                                .opacity(0.85)
                                        }
                                        Spacer()
                                        Text(product.displayPrice)
                                            .font(.headline.bold())
                                    }
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(Color.accentColor)
                                    .foregroundStyle(.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 14))
                                }
                            }
                        }
                    } else {
                        // Sandbox/StoreKit未設定環境向けのプランプレビューカード（競合レビュー知見を反映し買い切りを最優先訴求）
                        VStack(spacing: 10) {
                            planPreviewCard(title: L10n.string("paywall.lifetime"), price: "¥1,000", highlight: true)
                            planPreviewCard(title: L10n.string("paywall.yearly"), price: "¥700 / yr")
                            planPreviewCard(title: L10n.string("paywall.monthly"), price: "¥200 / mo")
                        }
                    }

                    if let error = subscriptionManager.errorMessage {
                        Text(error)
                            .font(.caption)
                            .foregroundStyle(.red)
                    }

                    Button {
                        Task { await subscriptionManager.restorePurchases() }
                    } label: {
                        Text(L10n.string("paywall.restore"))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.top, 4)
                }
                .padding()
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L10n.string("paywall.close")) { dismiss() }
                }
            }
        }
    }

    private func featureRow(icon: String, text: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(Color.accentColor)
                .frame(width: 26)
            Text(text)
                .font(.subheadline)
        }
    }

    private func planPreviewCard(title: String, price: String, highlight: Bool = false) -> some View {
        HStack {
            Text(title)
                .font(.headline)
            Spacer()
            Text(price)
                .font(.headline.bold())
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(highlight ? Color.accentColor : Color(.secondarySystemBackground))
        .foregroundStyle(highlight ? .white : .primary)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
