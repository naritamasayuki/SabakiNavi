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
    @State private var showFeedbackSheet: Bool = false
    @State private var showNicknameAlert: Bool = false
    @State private var draftNickname: String = ""
    @FocusState private var isSearchFocused: Bool
    var onOpenPaywall: () -> Void

    private var isSearching: Bool {
        !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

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
        FishCatalogData.search(query: searchText, sourceFilter: selectedSourceFilter)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    // 常時表示・即反応カスタム検索バー（入力と同時にすぐ下に結果を表示）
                    HStack(spacing: 8) {
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(.secondary)
                        TextField(L10n.string("home.search.placeholder"), text: $searchText)
                            .textFieldStyle(.plain)
                            .submitLabel(.search)
                            .focused($isSearchFocused)
                            .autocorrectionDisabled()
                        if !searchText.isEmpty {
                            Button {
                                searchText = ""
                                isSearchFocused = false
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundStyle(.secondary)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                    // おやこヒーローバナー（検索中は自動で隠れて結果がすぐ見える）
                    if !isSearching {
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Text(L10n.format("family.child_name.greeting", displayChildName))
                                    .font(.headline.bold())
                                    .foregroundStyle(.white)
                                Spacer()
                                Button {
                                    draftNickname = childNickname
                                    showNicknameAlert = true
                                } label: {
                                    Label(L10n.string("family.child_name.edit"), systemImage: "pencil")
                                        .font(.caption2.bold())
                                        .padding(.horizontal, 9)
                                        .padding(.vertical, 4)
                                        .background(Color.white.opacity(0.24))
                                        .foregroundStyle(.white)
                                        .clipShape(Capsule())
                                }
                                .buttonStyle(.plain)
                            }

                            Text(L10n.string("home.subtitle"))
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.92))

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
                    }

                    // 今月の旬・買いどきセクション
                    if !isSearching {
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

                    // スーパー＆はじめての釣り魚一覧（入手シーン切替チップ付き）
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text(
                                isSearching
                                    ? L10n.format("home.search.results_count", filteredFish.count)
                                    : L10n.string("home.fish_list.title")
                            )
                            .font(.headline)
                            Spacer()
                        }

                        if !isSearching {
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 8) {
                                    sourceFilterChip(title: L10n.string("home.filter.all"), icon: "sparkles", source: nil)
                                    sourceFilterChip(title: L10n.string("home.filter.market"), icon: "cart.fill", source: .fishMarket)
                                    sourceFilterChip(title: L10n.string("home.filter.fishing"), icon: "figure.fishing", source: .beginnerFishing)
                                }
                            }
                        }

                        if filteredFish.isEmpty {
                            VStack(spacing: 10) {
                                Text(L10n.string("home.search.empty"))
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                Button(L10n.string("home.search.clear")) {
                                    searchText = ""
                                    isSearchFocused = false
                                }
                                .font(.subheadline.bold())
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 28)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        } else {
                            LazyVStack(spacing: 12) {
                                ForEach(filteredFish) { fish in
                                    NavigationLink(destination: FishDetailView(fish: fish, onOpenPaywall: onOpenPaywall)) {
                                        fishRowCard(for: fish)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                    }

                    // プロ直伝・捌き方百科＆毒魚ガイド（画面下部へ配置）
                    if !isSearching {
                        HStack(spacing: 10) {
                            Button {
                                showKnowledgeWiki = true
                            } label: {
                                VStack(alignment: .leading, spacing: 6) {
                                    Image(systemName: "books.vertical.fill")
                                        .font(.title2)
                                        .foregroundStyle(Color.accentColor)
                                    Text(L10n.string("wiki.title"))
                                        .font(.subheadline.bold())
                                        .foregroundStyle(.primary)
                                        .lineLimit(2)
                                        .multilineTextAlignment(.leading)
                                }
                                .padding(14)
                                .frame(maxWidth: .infinity, minHeight: 88, alignment: .topLeading)
                                .background(Color(.systemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
                            }
                            .buttonStyle(.plain)

                            Button {
                                showToxicFishGuide = true
                            } label: {
                                VStack(alignment: .leading, spacing: 6) {
                                    Image(systemName: "exclamationmark.octagon.fill")
                                        .font(.title2)
                                        .foregroundStyle(.red)
                                    Text(L10n.string("family.toxic.title"))
                                        .font(.subheadline.bold())
                                        .foregroundStyle(.red)
                                        .lineLimit(2)
                                        .multilineTextAlignment(.leading)
                                }
                                .padding(14)
                                .frame(maxWidth: .infinity, minHeight: 88, alignment: .topLeading)
                                .background(Color.red.opacity(0.07))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.red.opacity(0.20), lineWidth: 1)
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    // おすすめ調理器具（Amazon PR）
                    RecommendedGearSection()

                    // 匿名改善要望・ご意見カード
                    Button {
                        showFeedbackSheet = true
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: "envelope.badge.shield.half.filled")
                                .font(.title2)
                                .foregroundStyle(Color.accentColor)
                            VStack(alignment: .leading, spacing: 3) {
                                Text(L10n.string("feedback.card_title"))
                                    .font(.subheadline.bold())
                                    .foregroundStyle(.primary)
                                Text(L10n.string("feedback.card_subtitle"))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.leading)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption.bold())
                                .foregroundStyle(.tertiary)
                        }
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
                    }
                    .buttonStyle(.plain)
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .scrollDismissesKeyboard(.interactively)
            .safeAreaInset(edge: .bottom, spacing: 0) {
                AdBannerPlaceholderView(isDocked: true, onTapUpgrade: onOpenPaywall)
            }
            .navigationTitle(L10n.string("home.title"))
            .alert(L10n.string("family.child_name.title"), isPresented: $showNicknameAlert) {
                TextField(L10n.string("family.child_name.placeholder"), text: $draftNickname)
                Button(L10n.string("common.ok")) {
                    childNickname = draftNickname
                }
                Button(L10n.string("record.cancel"), role: .cancel) {}
            }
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
                    Button {
                        showFeedbackSheet = true
                    } label: {
                        Image(systemName: "bubble.left.and.text.bubble.right")
                    }
                    .accessibilityLabel(L10n.string("feedback.nav_title"))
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
            .sheet(isPresented: $showFeedbackSheet) {
                AnonymousFeedbackView()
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
        .padding(14)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
    }
}
