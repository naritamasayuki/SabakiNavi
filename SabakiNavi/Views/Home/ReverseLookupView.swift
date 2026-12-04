import SwiftUI

/// 料理ジャンル × 魚種の逆引き検索画面
struct ReverseLookupView: View {
    @EnvironmentObject private var subscriptionManager: SubscriptionManager
    @State private var selectedCategory: DishCategory = .sashimi
    var onOpenPaywall: () -> Void

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text(L10n.string("lookup.subtitle"))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    // 料理カテゴリグリッド
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                        ForEach(DishCategory.allCases) { category in
                            let count = FishCatalogData.routes(for: category).count
                            Button {
                                selectedCategory = category
                            } label: {
                                VStack(alignment: .leading, spacing: 6) {
                                    HStack {
                                        Image(systemName: category.iconName)
                                            .font(.title3)
                                        Spacer()
                                        Text(L10n.format("lookup.dishes_count", count))
                                            .font(.caption2)
                                            .opacity(0.85)
                                    }
                                    Text(category.title.text)
                                        .font(.subheadline.bold())
                                        .lineLimit(2)
                                        .multilineTextAlignment(.leading)
                                }
                                .padding(12)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(selectedCategory == category ? Color.accentColor : Color(.secondarySystemBackground))
                                .foregroundStyle(selectedCategory == category ? .white : .primary)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    // 選択料理に対応する魚種×ルート一覧
                    let matches = FishCatalogData.routes(for: selectedCategory)
                    VStack(spacing: 12) {
                        ForEach(matches, id: \.route.id) { item in
                            let isLocked = item.fish.isProOnly && !subscriptionManager.isProUser
                            if isLocked {
                                Button(action: onOpenPaywall) {
                                    lookupRow(fish: item.fish, route: item.route, isLocked: true)
                                }
                                .buttonStyle(.plain)
                            } else {
                                NavigationLink(
                                    destination: FilletingGuideView(fish: item.fish, route: item.route)
                                ) {
                                    lookupRow(fish: item.fish, route: item.route, isLocked: false)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    AdBannerPlaceholderView(onTapUpgrade: onOpenPaywall)
                }
                .padding()
            }
            .navigationTitle(L10n.string("lookup.title"))
        }
    }

    private func lookupRow(fish: FishSpecies, route: FilletingRoute, isLocked: Bool) -> some View {
        HStack(spacing: 14) {
            Circle()
                .fill(fish.themeColor.opacity(0.18))
                .frame(width: 48, height: 48)
                .overlay {
                    Image(systemName: "fish.fill")
                        .foregroundStyle(fish.themeColor)
                }
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text(fish.name.text)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    if isLocked {
                        Text(L10n.string("home.pro_badge"))
                            .font(.caption2.bold())
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.orange.opacity(0.2))
                            .foregroundStyle(.orange)
                            .clipShape(Capsule())
                    }
                }
                Text(route.routeTitle.text)
                    .font(.subheadline)
                    .foregroundStyle(Color.accentColor)
                Text(L10n.format("route.meta_format", route.steps.count, route.estimatedMinutes))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: isLocked ? "lock.fill" : "play.circle.fill")
                .font(.title2)
                .foregroundStyle(isLocked ? .orange : Color.accentColor)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
