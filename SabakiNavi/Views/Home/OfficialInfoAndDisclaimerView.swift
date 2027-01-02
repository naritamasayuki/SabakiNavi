import SwiftUI

/// 公式情報ソース（厚生労働省・農林水産省・水産庁・FDA）の最新取得および免責事項画面
struct OfficialInfoAndDisclaimerView: View {
    @EnvironmentObject private var officialService: OfficialGuidanceService
    @Environment(\.openURL) private var openURL
    @Environment(\.dismiss) private var dismiss
    @AppStorage("familyChildNickname") private var childNickname: String = ""

    /// 初回起動時の同意モードかどうか
    var isFirstLaunchConsent: Bool = false
    var onAcceptConsent: (() -> Void)?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // 1. 公式最新ガイドライン・同期ステータス
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Label(L10n.string("official.section_title"), systemImage: "checkmark.shield.fill")
                                .font(.headline)
                                .foregroundStyle(Color.accentColor)
                            Spacer()
                            Button {
                                Task { await officialService.refreshOfficialGuidance() }
                            } label: {
                                if officialService.isSyncing {
                                    ProgressView()
                                        .controlSize(.small)
                                } else {
                                    Label(L10n.string("official.refresh"), systemImage: "arrow.clockwise")
                                        .font(.caption.bold())
                                }
                            }
                            .disabled(officialService.isSyncing)
                        }

                        Text(officialService.feed.advisoryBanner.text)
                            .font(.subheadline)
                            .padding(12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.accentColor.opacity(0.10))
                            .clipShape(RoundedRectangle(cornerRadius: 12))

                        if let status = officialService.syncStatusMessage {
                            HStack(spacing: 6) {
                                Image(systemName: "clock.arrow.circlepath")
                                    .font(.caption2)
                                Text(status)
                                    .font(.caption2)
                                if let syncedAt = officialService.lastSyncedAt {
                                    Text("(\(syncedAt.formatted(date: .abbreviated, time: .shortened)))")
                                        .font(.caption2)
                                }
                            }
                            .foregroundStyle(.secondary)
                        }

                        // 公的・公式ソース一覧（タップで最新の公式ページを直接閲覧）
                        VStack(spacing: 8) {
                            ForEach(officialService.feed.sources) { source in
                                Button {
                                    if let url = source.validURL {
                                        openURL(url)
                                    }
                                } label: {
                                    HStack(spacing: 10) {
                                        Image(systemName: source.category == "safety" ? "cross.case.fill" : "book.fill")
                                            .foregroundStyle(source.category == "safety" ? .red : Color.accentColor)
                                            .frame(width: 24)
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(source.organization.text)
                                                .font(.caption.bold())
                                                .foregroundStyle(.secondary)
                                            Text(source.title.text)
                                                .font(.subheadline.bold())
                                                .foregroundStyle(.primary)
                                                .multilineTextAlignment(.leading)
                                        }
                                        Spacer()
                                        Image(systemName: "arrow.up.right.square")
                                            .font(.subheadline)
                                            .foregroundStyle(Color.accentColor)
                                    }
                                    .padding(12)
                                    .background(Color(.systemBackground))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    // 2. 免責事項（食中毒・ケガ・魚種判定・毒魚・外部リンク）
                    VStack(alignment: .leading, spacing: 14) {
                        Label(L10n.string("disclaimer.title"), systemImage: "doc.text.fill")
                            .font(.headline)

                        disclaimerBlock(
                            icon: "exclamationmark.triangle.fill",
                            color: .red,
                            title: L10n.string("disclaimer.food_safety.title"),
                            bodyText: L10n.string("disclaimer.food_safety.body")
                        )

                        disclaimerBlock(
                            icon: "scissors",
                            color: .orange,
                            title: L10n.string("disclaimer.injury.title"),
                            bodyText: L10n.string("disclaimer.injury.body")
                        )

                        disclaimerBlock(
                            icon: "camera.viewfinder",
                            color: .purple,
                            title: L10n.string("disclaimer.camera.title"),
                            bodyText: L10n.string("disclaimer.camera.body")
                        )

                        disclaimerBlock(
                            icon: "link",
                            color: .blue,
                            title: L10n.string("disclaimer.links.title"),
                            bodyText: L10n.string("disclaimer.links.body")
                        )
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    if !isFirstLaunchConsent {
                        // 3. 賞状用のお名前設定（目立たない設定エリアへ配置）
                        VStack(alignment: .leading, spacing: 10) {
                            Label(L10n.string("family.child_name.title"), systemImage: "rosette")
                                .font(.headline)
                            TextField(L10n.string("family.child_name.placeholder"), text: $childNickname)
                                .textFieldStyle(.roundedBorder)
                        }
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 16))

                        // 4. 姉妹アプリのご案内（相互送客導線）
                        VStack(alignment: .leading, spacing: 10) {
                            Label(L10n.string("sister_app.section_title"), systemImage: "sparkles.rectangle.stack.fill")
                                .font(.headline)
                                .foregroundStyle(Color.accentColor)

                            Button {
                                if let url = URL(string: "https://apps.apple.com/app/id6840566899") {
                                    openURL(url)
                                }
                            } label: {
                                HStack(spacing: 12) {
                                    Image(systemName: "checklist.checked")
                                        .font(.title2)
                                        .foregroundStyle(.green)
                                        .frame(width: 36, height: 36)
                                        .background(Color.green.opacity(0.12))
                                        .clipShape(RoundedRectangle(cornerRadius: 10))
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(L10n.string("sister_app.additive.title"))
                                            .font(.subheadline.bold())
                                            .foregroundStyle(.primary)
                                        Text(L10n.string("sister_app.additive.subtitle"))
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                            .multilineTextAlignment(.leading)
                                    }
                                    Spacer()
                                    Image(systemName: "arrow.up.right.square")
                                        .font(.subheadline)
                                        .foregroundStyle(Color.accentColor)
                                }
                                .padding(12)
                                .background(Color(.systemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                            .buttonStyle(.plain)
                        }
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }

                }
                .padding()
            }
            .safeAreaInset(edge: .bottom) {
                if isFirstLaunchConsent {
                    Button {
                        onAcceptConsent?()
                        dismiss()
                    } label: {
                        Text(L10n.string("disclaimer.accept_button"))
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                            .background(Color.accentColor)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 10)
                    .background(.ultraThinMaterial)
                }
            }
            .navigationTitle(L10n.string("official.nav_title"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                if !isFirstLaunchConsent {
                    ToolbarItem(placement: .cancellationAction) {
                        Button(L10n.string("common.close")) { dismiss() }
                    }
                }
            }
            .task {
                if officialService.lastSyncedAt == nil {
                    await officialService.refreshOfficialGuidance()
                }
            }
        }
    }

    private func disclaimerBlock(icon: String, color: Color, title: String, bodyText: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: icon)
                .foregroundStyle(color)
                .frame(width: 22)
                .padding(.top, 2)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.bold())
                Text(bodyText)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}
