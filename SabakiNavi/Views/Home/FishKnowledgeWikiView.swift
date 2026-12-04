import SwiftUI

/// プロ直伝・魚の捌き方百科＆基本テクニック事典画面
struct FishKnowledgeWikiView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedArticle: KnowledgeArticle?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Text(L10n.string("wiki.subtitle"))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    ForEach(KnowledgeWikiData.allArticles) { article in
                        NavigationLink(destination: KnowledgeArticleDetailView(article: article)) {
                            HStack(spacing: 14) {
                                Image(systemName: article.iconName)
                                    .font(.title2)
                                    .foregroundStyle(Color.accentColor)
                                    .frame(width: 48, height: 48)
                                    .background(Color.accentColor.opacity(0.14))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(article.badge.text)
                                        .font(.caption2.bold())
                                        .foregroundStyle(Color.accentColor)
                                    Text(article.title.text)
                                        .font(.subheadline.bold())
                                        .foregroundStyle(.primary)
                                        .multilineTextAlignment(.leading)
                                    Text(article.summary.text)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                        .lineLimit(2)
                                        .multilineTextAlignment(.leading)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.caption)
                                    .foregroundStyle(.tertiary)
                            }
                            .padding()
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .navigationTitle(L10n.string("wiki.title"))
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L10n.string("common.close")) { dismiss() }
                }
            }
        }
    }
}

struct KnowledgeArticleDetailView: View {
    let article: KnowledgeArticle

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(article.badge.text)
                        .font(.caption.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color.accentColor.opacity(0.15))
                        .foregroundStyle(Color.accentColor)
                        .clipShape(Capsule())

                    Text(article.title.text)
                        .font(.title3.bold())

                    Text(article.summary.text)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                ForEach(article.sections) { section in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(section.heading.text)
                            .font(.headline)
                            .foregroundStyle(Color.accentColor)
                        Text(section.body.text)
                            .font(.body)
                            .lineSpacing(4)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
