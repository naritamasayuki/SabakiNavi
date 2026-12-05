import SwiftUI

/// ホーム画面（今月の旬レコメンド・魚種一覧・検索・おすすめ調理器具）
struct HomeView: View {
    @EnvironmentObject private var journalStore: JournalStore
    @EnvironmentObject private var subscriptionManager: SubscriptionManager

    @AppStorage("familyChildNickname") private var childNickname: String = ""
    @State private var searchText: String = ""
    @State private var selectedSourceFilter: FishAcquisitionSource? = nil
    @State private var showSeasonCalendar: Bool = false
    @State private var showOfficialInfo: Bool = false
    @State private var showKnowledgeWiki: Bool = false
    @State private var showToxicFishGuide: Bool = false
    var onOpenPaywall: () -> Void

    private var displayChildName: String {
        let trimmed = childNickname.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? L10n.string("family.child_name.default") : trimmed
    }

    private var currentMonth: Int {
        Calendar.current.component(.month, from: Date())
    }

    private var seasonalFish: [FishSpecies] {
        FishCatalogData.seasonalFish(for: currentMonth)
    }

    private var filteredFish: [FishSpecies] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        return FishCatalogData.allFish.filter { fish in
            if let source = selectedSourceFilter,
               !fish.resolvedAcquisitionSources.contains(source) {
                return false
            }
            guard !query.isEmpty else { return true }
            if fish.name.text.lowercased().contains(query) || fish.subtitle.text.lowercased().contains(query) {
                return true
            }
            return fish.routes.contains { $0.routeTitle.text.lowercased().contains(query) }
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    // おやこヒーローバナー（お子さまニックネーム呼びかけ付き）
                    VStack(alignment: .leading, spacing: 10) {
                        Text(L10n.format("family.child_name.greeting", displayChildName))
                            .font(.headline.bold())
                            .foregroundStyle(.white)

                        Text(L10n.string("home.subtitle"))
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.92))

                        HStack(spacing: 8) {
                            Image(systemName: "face.smiling.inverse")
                                .foregroundStyle(.yellow)
                            TextField(L10n.string("family.child_name.placeholder"), text: $childNickname)
                                .textFieldStyle(.plain)
                                .font(.caption.bold())
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Color.white.opacity(0.92))
                                .foregroundStyle(.primary)
                                .clipShape(Capsule())
                        }

                        HStack(spacing: 12) {
                            Label(L10n.string("guide.handsfree.voice"), systemImage: "mic.fill")
                            Label(L10n.string("guide.handsfree.air_gesture"), systemImage: "hand.wave.fill")
                            Label(L10n.string("guide.tool.beginner"), systemImage: "scissors")
                        }
                        .font(.caption2.bold())
                        .foregroundStyle(.white)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        LinearGradient(
                            colors: [Color(hex: "#0E5B87"), Color(hex: "#1B8A6B")],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 18))

                    // 今月の旬・買いどきセクション
                    if searchText.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Label(
                                    "\(L10n.string("home.season.title")) (\(L10n.shortMonthName(month: currentMonth)))",
                                    systemImage: "calendar.badge.clock"
                                )
                                .font(.headline)
                                Spacer()
                                Button {
                                    showSeasonCalendar = true
                                } label: {
                                    Text(L10n.string("home.season.calendar_button"))
                                        .font(.caption.bold())
                                }
                            }

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(seasonalFish) { fish in
                                        NavigationLink(destination: FishDetailView(fish: fish, onOpenPaywall: onOpenPaywall)) {
                                            seasonalCard(for: fish)
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }
                        }
                    }

                    // プロ直伝・捌き方百科＆テクニック事典バナー
                    if searchText.isEmpty {
                        Button {
                            showKnowledgeWiki = true
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: "books.vertical.fill")
                                    .font(.title2)
                                    .foregroundStyle(Color.accentColor)
                                    .frame(width: 42, height: 42)
                                    .background(Color.accentColor.opacity(0.14))
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(L10n.string("wiki.title"))
                                        .font(.subheadline.bold())
                                        .foregroundStyle(.primary)
                                    Text(L10n.string("wiki.banner_button"))
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                        .lineLimit(1)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.caption)
                                    .foregroundStyle(.tertiary)
                            }
                            .padding(12)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .buttonStyle(.plain)

                        // 釣り場の「ぜったいさわらないで！」毒魚ガイド
                        Button {
                            showToxicFishGuide = true
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: "exclamationmark.octagon.fill")
                                    .font(.title2)
                                    .foregroundStyle(.red)
                                    .frame(width: 42, height: 42)
                                    .background(Color.red.opacity(0.12))
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                Text(L10n.string("family.toxic.button"))
                                    .font(.subheadline.bold())
                                    .foregroundStyle(.red)
                                    .multilineTextAlignment(.leading)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.caption)
                                    .foregroundStyle(.red.opacity(0.7))
                            }
                            .padding(12)
                            .background(Color.red.opacity(0.08))
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .buttonStyle(.plain)
                    }

                    // スーパー＆はじめての釣り魚一覧（入手シーン切替チップ付き）
                    VStack(alignment: .leading, spacing: 12) {
                        Text(L10n.string("home.fish_list.title"))
                            .font(.headline)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                sourceFilterChip(title: L10n.string("home.filter.all"), icon: "sparkles", source: nil)
                                sourceFilterChip(title: L10n.string("home.filter.market"), icon: "cart.fill", source: .fishMarket)
                                sourceFilterChip(title: L10n.string("home.filter.fishing"), icon: "figure.fishing", source: .beginnerFishing)
                            }
                        }

                        LazyVStack(spacing: 12) {
                            ForEach(filteredFish) { fish in
                                NavigationLink(destination: FishDetailView(fish: fish, onOpenPaywall: onOpenPaywall)) {
                                    fishRowCard(for: fish)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    // おすすめ調理器具（Amazon PR）
                    RecommendedGearSection()

                    // バナー広告枠
                    AdBannerPlaceholderView(onTapUpgrade: onOpenPaywall)
                }
                .padding()
            }
            .navigationTitle(L10n.string("home.title"))
            .searchable(text: $searchText, prompt: L10n.string("home.search.placeholder"))
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        showOfficialInfo = true
                    } label: {
                        Image(systemName: "checkmark.shield")
                    }
                    .accessibilityLabel(L10n.string("official.nav_title"))
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: onOpenPaywall) {
                        HStack(spacing: 4) {
                            Image(systemName: "crown.fill")
                                .foregroundStyle(.yellow)
                            Text(subscriptionManager.isProUser ? "PRO" : L10n.string("home.pro_badge"))
                                .font(.caption.bold())
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color.accentColor.opacity(0.14))
                        .clipShape(Capsule())
                    }
                }
            }
            .sheet(isPresented: $showSeasonCalendar) {
                SeasonCalendarView(onOpenPaywall: onOpenPaywall)
            }
            .sheet(isPresented: $showOfficialInfo) {
                OfficialInfoAndDisclaimerView()
            }
            .sheet(isPresented: $showKnowledgeWiki) {
                FishKnowledgeWikiView()
            }
            .sheet(isPresented: $showToxicFishGuide) {
                ToxicFishGuideView()
            }
        }
    }

    private func sourceFilterChip(title: String, icon: String, source: FishAcquisitionSource?) -> some View {
        let isSelected = selectedSourceFilter == source
        return Button {
            withAnimation { selectedSourceFilter = source }
        } label: {
            Label(title, systemImage: icon)
                .font(.caption.bold())
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(isSelected ? Color.accentColor : Color(.secondarySystemBackground))
                .foregroundStyle(isSelected ? .white : .primary)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }

    private func seasonalCard(for fish: FishSpecies) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                KawaiiFishBadgeView(fish: fish, size: 46)
                Spacer()
                if journalStore.isMastered(fishId: fish.id) {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(.green)
                }
            }
            Text(fish.name.text)
                .font(.subheadline.bold())
                .foregroundStyle(.primary)
                .lineLimit(1)
            Text(fish.difficulty.label.text)
                .font(.caption)
                .foregroundStyle(fish.difficulty.accentColor)
            if fish.isBeginnerRecommended {
                Text(L10n.string("home.beginner_badge"))
                    .font(.caption2.bold())
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(Color.green.opacity(0.15))
                    .foregroundStyle(.green)
                    .clipShape(Capsule())
            }
        }
        .padding(12)
        .frame(width: 158, alignment: .leading)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private func fishRowCard(for fish: FishSpecies) -> some View {
        HStack(spacing: 14) {
            KawaiiFishBadgeView(fish: fish, size: 58)

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text(fish.name.text)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    if fish.isProOnly && !subscriptionManager.isProUser {
                        Text(L10n.string("home.pro_badge"))
                            .font(.caption2.bold())
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.orange.opacity(0.2))
                            .foregroundStyle(.orange)
                            .clipShape(Capsule())
                    }
                    if journalStore.isMastered(fishId: fish.id) {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.caption)
                            .foregroundStyle(.green)
                    }
                }
                Text(fish.subtitle.text)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                HStack(spacing: 8) {
                    Text(fish.difficulty.label.text)
                        .font(.caption2.bold())
                        .foregroundStyle(fish.difficulty.accentColor)
                    if fish.isInSeason(month: currentMonth) {
                        Text(L10n.string("calendar.current_month"))
                            .font(.caption2.bold())
                            .padding(.horizontal, 6)
                            .padding(.vertical, 1)
                            .background(Color.accentColor.opacity(0.15))
                            .foregroundStyle(Color.accentColor)
                            .clipShape(Capsule())
                    }
                }
            }
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding(12)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
