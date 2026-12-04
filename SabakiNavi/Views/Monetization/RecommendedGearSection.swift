import SwiftUI

/// 初心者におすすめの調理器具セクション（Amazonアソシエイト PR 明記）
struct RecommendedGearSection: View {
    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label(L10n.string("gear.section_title"), systemImage: "wrench.and.screwdriver.fill")
                    .font(.headline)
                Spacer()
                Text(L10n.string("gear.pr_badge"))
                    .font(.caption2.bold())
                    .padding(.horizontal, 7)
                    .padding(.vertical, 2)
                    .background(Color.orange.opacity(0.2))
                    .foregroundStyle(.orange)
                    .clipShape(Capsule())
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(AffiliateLinkBuilder.starterGears) { gear in
                        Button {
                            if let url = AffiliateLinkBuilder.amazonSearchURL(
                                japaneseKeyword: gear.japaneseSearchKeyword,
                                globalKeyword: gear.globalSearchKeyword
                            ) {
                                openURL(url)
                            }
                        } label: {
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Image(systemName: gear.iconName)
                                        .font(.title3)
                                        .foregroundStyle(Color.accentColor)
                                        .frame(width: 34, height: 34)
                                        .background(Color.accentColor.opacity(0.12))
                                        .clipShape(Circle())
                                    Spacer()
                                    Text(L10n.string("gear.pr_badge"))
                                        .font(.caption2.bold())
                                        .foregroundStyle(.orange)
                                }
                                Text(gear.title.text)
                                    .font(.subheadline.bold())
                                    .foregroundStyle(.primary)
                                    .lineLimit(2)
                                    .multilineTextAlignment(.leading)
                                Text(gear.subtitle.text)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(2)
                                    .multilineTextAlignment(.leading)
                                Spacer(minLength: 0)
                                HStack {
                                    Text(L10n.string("gear.open_amazon"))
                                        .font(.caption.bold())
                                    Image(systemName: "arrow.up.right")
                                        .font(.caption2)
                                }
                                .foregroundStyle(Color.accentColor)
                            }
                            .padding(12)
                            .frame(width: 195, height: 155, alignment: .topLeading)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            Text(L10n.string("gear.disclaimer"))
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}
