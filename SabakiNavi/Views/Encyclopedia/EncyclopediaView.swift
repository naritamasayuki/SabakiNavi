import SwiftUI

/// さばき図鑑画面（スタンプコレクション・達成率・写真メモ記録・SNSシェア）
struct EncyclopediaView: View {
    @EnvironmentObject private var journalStore: JournalStore
    @EnvironmentObject private var subscriptionManager: SubscriptionManager

    @State private var showAddRecordSheet: Bool = false
    var onOpenPaywall: () -> Void

    private var masteredCount: Int {
        journalStore.masteredFishIds.count
    }

    private var totalCount: Int {
        FishCatalogData.allFish.count
    }

    private var canAddMoreRecords: Bool {
        subscriptionManager.isProUser || journalStore.records.count < JournalStore.freeRecordLimit
    }

    /// 達成魚種数に応じた親子さばきマスター認定ランク
    private var rankTitle: String {
        switch masteredCount {
        case 0: return L10n.string("family.rank.apprentice")
        case 1...2: return L10n.string("family.rank.grade3")
        case 3...5: return L10n.string("family.rank.grade2")
        case 6...9: return L10n.string("family.rank.grade1")
        default: return L10n.string("family.rank.master")
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // 達成率＆おやこ認定ランクカード
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            HStack(spacing: 6) {
                                Image(systemName: "rosette")
                                    .foregroundStyle(.orange)
                                Text("\(L10n.string("family.rank.title")): \(rankTitle)")
                                    .font(.subheadline.bold())
                                    .foregroundStyle(.orange)
                            }
                            Spacer()
                            ShareLink(
                                item: "\(rankTitle) — \(L10n.format("encyclopedia.share_text", masteredCount, totalCount))"
                            ) {
                                Image(systemName: "square.and.arrow.up")
                                    .font(.subheadline.bold())
                            }
                        }

                        Text(L10n.format("encyclopedia.collection_progress", masteredCount, totalCount))
                            .font(.headline)

                        ProgressView(value: Double(masteredCount), total: Double(max(1, totalCount)))
                            .tint(.green)
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    // スタンプ図鑑グリッド
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        ForEach(FishCatalogData.allFish) { fish in
                            let mastered = journalStore.isMastered(fishId: fish.id)
                            NavigationLink(destination: FishDetailView(fish: fish, onOpenPaywall: onOpenPaywall)) {
                                VStack(spacing: 8) {
                                    ZStack(alignment: .topTrailing) {
                                        ZoomableFishBadgeButton(fish: fish, size: 80, isSilhouette: !mastered)
                                        if mastered {
                                            Image(systemName: "checkmark.seal.fill")
                                                .foregroundStyle(.green)
                                                .offset(x: 4, y: -4)
                                        }
                                    }
                                    Text(fish.name.text)
                                        .font(.subheadline.bold())
                                        .foregroundStyle(.primary)
                                        .lineLimit(1)
                                    Text(mastered ? L10n.string("encyclopedia.stamped") : L10n.string("encyclopedia.unstamped"))
                                        .font(.caption2.bold())
                                        .foregroundStyle(mastered ? .green : .secondary)
                                }
                                .padding(12)
                                .frame(maxWidth: .infinity)
                                .background(Color(.secondarySystemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    // さばき記録一覧
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text(L10n.string("encyclopedia.records.title"))
                                .font(.headline)
                            Spacer()
                            Button {
                                if canAddMoreRecords {
                                    showAddRecordSheet = true
                                } else {
                                    onOpenPaywall()
                                }
                            } label: {
                                Label(L10n.string("encyclopedia.add_record"), systemImage: "plus.circle.fill")
                                    .font(.subheadline.bold())
                            }
                        }

                        if journalStore.loadFailed {
                            Label(L10n.string("encyclopedia.load_failed"), systemImage: "exclamationmark.triangle.fill")
                                .font(.caption)
                                .foregroundStyle(.orange)
                                .padding(10)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.orange.opacity(0.12))
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        }

                        if journalStore.records.isEmpty {
                            Text(L10n.string("encyclopedia.empty_records"))
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color(.secondarySystemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        } else {
                            ForEach(journalStore.records) { record in
                                recordCard(record)
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle(L10n.string("encyclopedia.title"))
            .sheet(isPresented: $showAddRecordSheet) {
                AddRecordSheet(
                    initialFishId: FishCatalogData.allFish.first?.id ?? "aji",
                    initialDishTitle: "",
                    initialToolMode: .beginnerSantokuShears
                )
            }
        }
    }

    private func recordCard(_ record: FilletingRecord) -> some View {
        let fishName = FishCatalogData.fish(byId: record.fishId)?.name.text ?? record.fishId
        return HStack(alignment: .top, spacing: 12) {
            if let image = journalStore.loadPhoto(fileName: record.photoFileName) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 68, height: 68)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            } else {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.accentColor.opacity(0.12))
                    .frame(width: 68, height: 68)
                    .overlay {
                        Image(systemName: "fish.fill")
                            .foregroundStyle(Color.accentColor)
                    }
            }

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(fishName)
                        .font(.headline)
                    Spacer()
                    Text(record.createdAt.formatted(date: .abbreviated, time: .omitted))
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }

                if !record.dishTitle.isEmpty {
                    Text(record.dishTitle)
                        .font(.subheadline)
                        .foregroundStyle(Color.accentColor)
                }

                HStack(spacing: 2) {
                    ForEach(1...5, id: \.self) { idx in
                        Image(systemName: idx <= record.rating ? "star.fill" : "star")
                            .font(.caption2)
                            .foregroundStyle(.orange)
                    }
                    Text("• \(L10n.string(record.toolMode.localizedTitleKey))")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .padding(.leading, 4)
                }

                if !record.memo.isEmpty {
                    Text(record.memo)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(3)
                }
            }
        }
        .padding(12)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .contextMenu {
            Button(role: .destructive) {
                journalStore.deleteRecord(record)
            } label: {
                Label(L10n.string("common.delete"), systemImage: "trash")
            }
        }
    }
}
