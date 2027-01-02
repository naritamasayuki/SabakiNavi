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
                        featureRow(icon: "camera.viewfinder", text: L10n.string("paywall.feature.camera"))
                        featureRow(icon: "book.closed.fill", text: L10n.string("paywall.feature.journal"))
                        featureRow(icon: "heart.fill", text: L10n.string("paywall.feature.support"))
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
                        VStack(spacing: 12) {
                            if subscriptionManager.isLoading {
                                ProgressView()
                            } else {
                                Text(L10n.string("paywall.load_failed"))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center)
                                Button(L10n.string("common.retry")) {
                                    Task { await subscriptionManager.loadProducts() }
                                }
                                .buttonStyle(.borderedProminent)
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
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

                    // Guideline 3.1.2 必須：自動更新説明・利用規約・プライバシーポリシー
                    VStack(spacing: 6) {
                        Text(L10n.string("paywall.auto_renew_note"))
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                        HStack(spacing: 16) {
                            Link(
                                L10n.string("paywall.terms"),
                                destination: URL(string: "https://www.apple.com/legal/internet-services/itunes/dev/stdeula/")!
                            )
                            Link(
                                L10n.string("paywall.privacy"),
                                destination: URL(string: "https://naritamasayuki.github.io/SabakiNavi/privacy-policy.html")!
                            )
                        }
                        .font(.caption2)
                    }
                    .padding(.top, 6)
                }
                .padding()
            }
            .task {
                if subscriptionManager.products.isEmpty {
                    await subscriptionManager.loadProducts()
                }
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
}
