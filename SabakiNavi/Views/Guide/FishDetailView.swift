import SwiftUI

/// 魚種詳細画面（アニサキス安全ガイド・料理別捌き方ルート・救済レシピ導線）
struct FishDetailView: View {
    let fish: FishSpecies
    @EnvironmentObject private var subscriptionManager: SubscriptionManager
    @EnvironmentObject private var journalStore: JournalStore

    private enum DetailTab: Int, CaseIterable, Identifiable {
        case guide
        case safety
        case quiz
        var id: Int { rawValue }
    }

    @State private var selectedTab: DetailTab = .guide
    @State private var showRecoverySheet: Bool = false
    @State private var showOfficialInfoSheet: Bool = false
    @State private var showPhotoZoomViewer: Bool = false
    @State private var selectedQuizChoice: Int? = nil
    var onOpenPaywall: () -> Void

    private var isLocked: Bool {
        fish.isProOnly && !subscriptionManager.isProUser
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // ヘッダーカード（詳しい画面では本物の鮮魚写真を大きく表示！）
                VStack(alignment: .leading, spacing: 0) {
                    let photoName = "FishPhoto_\(fish.id)"
                    if UIImage(named: photoName) != nil {
                        Button {
                            showPhotoZoomViewer = true
                        } label: {
                            ZStack(alignment: .bottomLeading) {
                                Color.clear
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 195)
                                    .overlay {
                                        Image(photoName)
                                            .resizable()
                                            .scaledToFill()
                                    }
                                    .clipped()

                                LinearGradient(
                                    colors: [.clear, .black.opacity(0.72)],
                                    startPoint: .center,
                                    endPoint: .bottom
                                )
                                .frame(height: 195)

                                HStack(alignment: .bottom) {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(fish.name.text)
                                            .font(.title2.bold())
                                            .foregroundStyle(.white)
                                        Text(fish.difficulty.label.text)
                                            .font(.caption.bold())
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 3)
                                            .background(.ultraThinMaterial)
                                            .foregroundStyle(.white)
                                            .clipShape(Capsule())
                                    }
                                    Spacer()
                                    if journalStore.isMastered(fishId: fish.id) {
                                        VStack(spacing: 2) {
                                            Image(systemName: "checkmark.seal.fill")
                                                .font(.title2)
                                                .foregroundStyle(.yellow)
                                            Text(L10n.string("encyclopedia.stamped"))
                                                .font(.caption2.bold())
                                                .foregroundStyle(.white)
                                        }
                                    }
                                }
                                .padding()
                            }
                            .overlay(alignment: .topTrailing) {
                                Label(L10n.string("zoom.header_hint"), systemImage: "plus.magnifyingglass")
                                    .font(.caption2.bold())
                                    .padding(.horizontal, 9)
                                    .padding(.vertical, 5)
                                    .background(.black.opacity(0.55))
                                    .foregroundStyle(.white)
                                    .clipShape(Capsule())
                                    .padding(10)
                            }
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel(L10n.format("zoom.open_accessibility", fish.name.text))
                        .accessibilityHint(L10n.string("zoom.open_hint"))
                        .fullScreenCover(isPresented: $showPhotoZoomViewer) {
                            FishZoomViewer(fish: fish, initialMode: .photo)
                        }
                    } else {
                        HStack {
                            ZoomableFishBadgeButton(fish: fish, size: 82)
                                .background(Circle().fill(.white.opacity(0.85)))
                            VStack(alignment: .leading, spacing: 4) {
                                Text(fish.name.text)
                                    .font(.title2.bold())
                                    .foregroundStyle(.white)
                                Text(fish.difficulty.label.text)
                                    .font(.caption.bold())
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 3)
                                    .background(.white.opacity(0.22))
                                    .foregroundStyle(.white)
                                    .clipShape(Capsule())
                            }
                            Spacer()
                            if journalStore.isMastered(fishId: fish.id) {
                                VStack(spacing: 2) {
                                    Image(systemName: "checkmark.seal.fill")
                                        .font(.title2)
                                        .foregroundStyle(.yellow)
                                    Text(L10n.string("encyclopedia.stamped"))
                                        .font(.caption2.bold())
                                        .foregroundStyle(.white)
                                }
                            }
                        }
                        .padding()
                        .background(fish.themeColor)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text(fish.resolvedKidsDescription.text)
                            .font(.body)
                            .lineSpacing(4)
                            .foregroundStyle(.primary)

                        HStack(spacing: 6) {
                            Text(L10n.string("detail.season_months"))
                                .font(.caption.bold())
                                .foregroundStyle(Color.accentColor)
                            Text(fish.seasonMonths.map { L10n.shortMonthName(month: $0) }.joined(separator: "・"))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemBackground))
                }
                .clipShape(RoundedRectangle(cornerRadius: 18))
                .shadow(color: .black.opacity(0.06), radius: 6, y: 3)

                // 見やすい3タブ切替（さばき方 / あんぜん・保存 / クイズ・豆ちしき）
                Picker("", selection: $selectedTab) {
                    Text(L10n.string("detail.tab.guide")).tag(DetailTab.guide)
                    Text(L10n.string("detail.tab.safety")).tag(DetailTab.safety)
                    Text(L10n.string("detail.tab.quiz")).tag(DetailTab.quiz)
                }
                .pickerStyle(.segmented)

                switch selectedTab {
                case .guide:
                    // 料理別の捌き方ルート選択
                    VStack(alignment: .leading, spacing: 12) {
                        Text(L10n.string("detail.routes.title"))
                            .font(.headline)

                        ForEach(fish.routes) { route in
                            if isLocked {
                                Button(action: onOpenPaywall) {
                                    routeRow(route: route, locked: true)
                                }
                                .buttonStyle(.plain)
                            } else {
                                NavigationLink(destination: FilletingGuideView(fish: fish, route: route)) {
                                    routeRow(route: route, locked: false)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    // 救済レシピ導線
                    Button {
                        showRecoverySheet = true
                    } label: {
                        HStack {
                            Image(systemName: "lifepreserver.fill")
                                .font(.title3)
                                .foregroundStyle(.orange)
                            Text(L10n.string("detail.recovery_button"))
                                .font(.subheadline.bold())
                                .foregroundStyle(.primary)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding()
                        .background(Color.orange.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .buttonStyle(.plain)

                    // 初心者向け調理器具（PR）
                    RecommendedGearSection()

                case .safety:
                    // 食中毒・寄生虫（アニサキス）安全ガイド
                    safetyGuideCard

                    // 保存・部位活用・栄養・相性の良い薬味ガイド
                    knowledgeGuideCard

                case .quiz:
                    // 親子で楽しく学べる豆知識＆おさかなクイズ
                    familyFunQuizCard
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(fish.name.text)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showRecoverySheet) {
            RecoveryRecipesView(fish: fish)
        }
        .sheet(isPresented: $showOfficialInfoSheet) {
            OfficialInfoAndDisclaimerView()
        }
    }

    private func routeRow(route: FilletingRoute, locked: Bool) -> some View {
        HStack(spacing: 14) {
            Image(systemName: route.dishCategory.iconName)
                .font(.title3)
                .foregroundStyle(Color.accentColor)
                .frame(width: 44, height: 44)
                .background(Color.accentColor.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 4) {
                Text(route.routeTitle.text)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text(L10n.format("route.meta_format", route.steps.count, route.estimatedMinutes))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            if locked {
                Image(systemName: "lock.fill")
                    .foregroundStyle(.orange)
            } else {
                Text(L10n.string("detail.start_guide"))
                    .font(.caption.bold())
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.accentColor)
                    .foregroundStyle(.white)
                    .clipShape(Capsule())
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var safetyGuideCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label(L10n.string("detail.safety.title"), systemImage: "cross.case.fill")
                    .font(.headline)
                    .foregroundStyle(.red)
                Spacer()
                Text(fish.safetyInfo.anisakisRisk.label.text)
                    .font(.caption2.bold())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(fish.safetyInfo.anisakisRisk.badgeColor.opacity(0.18))
                    .foregroundStyle(fish.safetyInfo.anisakisRisk.badgeColor)
                    .clipShape(Capsule())
            }

            safetyItem(title: L10n.string("detail.safety.gutting_urgency"), bodyText: fish.safetyInfo.guttingUrgency.text)
            safetyItem(title: L10n.string("detail.safety.raw_eating"), bodyText: fish.safetyInfo.rawEatingNote.text)
            safetyItem(title: L10n.string("detail.safety.bloodline"), bodyText: fish.safetyInfo.bloodlineHandling.text)
            safetyItem(title: L10n.string("detail.safety.freshness"), bodyText: fish.safetyInfo.freshnessCheck.text)

            Divider()

            Button {
                showOfficialInfoSheet = true
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "checkmark.shield.fill")
                        .foregroundStyle(Color.accentColor)
                    Text(L10n.string("official.view_sources_button"))
                        .font(.caption.bold())
                        .foregroundStyle(Color.accentColor)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            .buttonStyle(.plain)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(fish.safetyInfo.anisakisRisk.badgeColor.opacity(0.4), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private func safetyItem(title: String, bodyText: String) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title)
                .font(.caption.bold())
                .foregroundStyle(.secondary)
            Text(bodyText)
                .font(.subheadline)
        }
    }

    private var familyFunQuizCard: some View {
        let quiz = FishTriviaAndQuizData.quiz(for: fish.id)
        return VStack(alignment: .leading, spacing: 12) {
            // 豆知識
            HStack(alignment: .top, spacing: 8) {
                Image(systemName: "face.smiling.inverse")
                    .font(.title3)
                    .foregroundStyle(.teal)
                VStack(alignment: .leading, spacing: 2) {
                    Text(L10n.string("family.fun_fact.title"))
                        .font(.caption.bold())
                        .foregroundStyle(.teal)
                    Text(fish.resolvedKidsFunFact.text)
                        .font(.subheadline)
                }
            }

            Divider()

            // 3択クイズ
            Label(L10n.string("family.quiz.title"), systemImage: "questionmark.bubble.fill")
                .font(.subheadline.bold())
                .foregroundStyle(.orange)

            Text(quiz.question.text)
                .font(.subheadline.bold())

            VStack(spacing: 8) {
                ForEach(Array(quiz.choices.enumerated()), id: \.offset) { idx, choice in
                    let isSelected = selectedQuizChoice == idx
                    let isCorrect = idx == quiz.correctIndex
                    Button {
                        withAnimation { selectedQuizChoice = idx }
                    } label: {
                        HStack {
                            Text(choice.text)
                                .font(.subheadline)
                                .foregroundStyle(.primary)
                            Spacer()
                            if isSelected {
                                Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                                    .foregroundStyle(isCorrect ? .green : .red)
                            }
                        }
                        .padding(10)
                        .background(
                            isSelected
                                ? (isCorrect ? Color.green.opacity(0.16) : Color.red.opacity(0.14))
                                : Color(.systemBackground)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    .buttonStyle(.plain)
                }
            }

            if let selected = selectedQuizChoice {
                if selected == quiz.correctIndex {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(L10n.string("family.quiz.correct"))
                            .font(.caption.bold())
                            .foregroundStyle(.green)
                        Text(quiz.explanation.text)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.green.opacity(0.10))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                } else {
                    Text(L10n.string("family.quiz.try_again"))
                        .font(.caption.bold())
                        .foregroundStyle(.orange)
                }
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var knowledgeGuideCard: some View {
        let info = fish.resolvedKnowledge
        return VStack(alignment: .leading, spacing: 12) {
            Label(L10n.string("knowledge.section_title"), systemImage: "book.closed.fill")
                .font(.headline)
                .foregroundStyle(Color.accentColor)

            safetyItem(title: L10n.string("knowledge.storage"), bodyText: info.storageGuide.text)
            safetyItem(title: L10n.string("knowledge.parts"), bodyText: info.partsUsage.text)
            safetyItem(title: L10n.string("knowledge.nutrition"), bodyText: info.nutritionNote.text)
            safetyItem(title: L10n.string("knowledge.seasonings"), bodyText: info.bestSeasonings.text)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
