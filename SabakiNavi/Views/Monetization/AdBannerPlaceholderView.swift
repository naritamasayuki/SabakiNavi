import SwiftUI

/// バナー広告枠（Proユーザーには自動非表示。AdMob SDK 統合時に差し替え可能）
struct AdBannerPlaceholderView: View {
    @EnvironmentObject private var subscriptionManager: SubscriptionManager
    var onTapUpgrade: () -> Void

    var body: some View {
        if !subscriptionManager.isProUser {
            Button(action: onTapUpgrade) {
                HStack(spacing: 8) {
                    Image(systemName: "megaphone.fill")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(L10n.string("ads.banner_label"))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text(L10n.string("home.pro_badge"))
                        .font(.caption2.bold())
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Color.accentColor.opacity(0.15))
                        .foregroundStyle(Color.accentColor)
                        .clipShape(Capsule())
                }
                .padding(.horizontal, 14)
                .frame(height: 44)
                .background(Color(.secondarySystemBackground))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color(.separator), lineWidth: 0.5)
                )
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .buttonStyle(.plain)
            .padding(.horizontal)
            .padding(.vertical, 4)
        }
    }
}
