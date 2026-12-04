import SwiftUI

/// 旬の魚カレンダー画面（1月〜12月の旬バー表示＋月別フィルタ）
struct SeasonCalendarView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedMonth: Int = Calendar.current.component(.month, from: Date())
    var onOpenPaywall: () -> Void

    private let currentMonth = Calendar.current.component(.month, from: Date())

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text(L10n.string("calendar.subtitle"))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    // 12ヶ月セレクタ
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(1...12, id: \.self) { month in
                                Button {
                                    selectedMonth = month
                                } label: {
                                    VStack(spacing: 2) {
                                        Text(L10n.shortMonthName(month: month))
                                            .font(.subheadline.bold())
                                        if month == currentMonth {
                                            Circle()
                                                .fill(selectedMonth == month ? Color.white : Color.accentColor)
                                                .frame(width: 5, height: 5)
                                        }
                                    }
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(selectedMonth == month ? Color.accentColor : Color(.secondarySystemBackground))
                                    .foregroundStyle(selectedMonth == month ? .white : .primary)
                                    .clipShape(Capsule())
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    // 選択月の旬魚リスト
                    let matching = FishCatalogData.seasonalFish(for: selectedMonth)
                    VStack(spacing: 12) {
                        ForEach(matching) { fish in
                            NavigationLink(destination: FishDetailView(fish: fish, onOpenPaywall: onOpenPaywall)) {
                                VStack(alignment: .leading, spacing: 10) {
                                    HStack {
                                        Image(systemName: "fish.fill")
                                            .foregroundStyle(fish.themeColor)
                                        Text(fish.name.text)
                                            .font(.headline)
                                            .foregroundStyle(.primary)
                                        Spacer()
                                        Text(fish.difficulty.label.text)
                                            .font(.caption.bold())
                                            .foregroundStyle(fish.difficulty.accentColor)
                                    }
                                    Text(fish.subtitle.text)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)

                                    // 12ヶ月バー
                                    HStack(spacing: 3) {
                                        ForEach(1...12, id: \.self) { month in
                                            RoundedRectangle(cornerRadius: 3)
                                                .fill(fish.isInSeason(month: month) ? fish.themeColor : Color(.systemGray5))
                                                .frame(height: month == selectedMonth ? 10 : 6)
                                        }
                                    }
                                }
                                .padding()
                                .background(Color(.secondarySystemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle(L10n.string("calendar.title"))
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L10n.string("common.close")) { dismiss() }
                }
            }
        }
    }
}
