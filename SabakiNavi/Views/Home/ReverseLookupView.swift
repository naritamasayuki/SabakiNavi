import SwiftUI

/// 料理ジャンル × 魚種の逆引き検索画面
struct ReverseLookupView: View {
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
                            NavigationLink(
                                destination: FilletingGuideView(fish: item.fish, route: item.route)
                            ) {
                                HStack(spacing: 14) {
                                    Circle()
                                        .fill(item.fish.themeColor.opacity(0.18))
                                        .frame(width: 48, height: 48)
                                        .overlay {
                                            Image(systemName: "fish.fill")
                                                .foregroundStyle(item.fish.themeColor)
                                        }
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(item.fish.name.text)
                                            .font(.headline)
                                            .foregroundStyle(.primary)
                                        Text(item.route.routeTitle.text)
                                            .font(.subheadline)
                                            .foregroundStyle(Color.accentColor)
                                        Text("\(item.route.steps.count) steps • ~\(item.route.estimatedMinutes) min")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    Spacer()
                                    Image(systemName: "play.circle.fill")
                                        .font(.title2)
                                        .foregroundStyle(Color.accentColor)
                                }
                                .padding()
                                .background(Color(.secondarySystemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    AdBannerPlaceholderView(onTapUpgrade: onOpenPaywall)
                }
                .padding()
            }
            .navigationTitle(L10n.string("lookup.title"))
        }
    }
}
