import SwiftUI

/// 完全匿名の改善要望送信シート
struct AnonymousFeedbackView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var selectedCategory: FeedbackCategory = .fishOrStepRequest
    @State private var messageText: String = ""
    @State private var isSending: Bool = false
    @State private var showSuccessAlert: Bool = false
    @State private var errorMessage: String?

    private let maxCharacters = 1000
    private let service = AnonymousFeedbackService()

    private var canSubmit: Bool {
        !messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isSending
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    // 完全匿名・個人情報非収集の明記カード
                    VStack(alignment: .leading, spacing: 8) {
                        Label(L10n.string("feedback.privacy_title"), systemImage: "lock.shield.fill")
                            .font(.subheadline.bold())
                            .foregroundStyle(.green)

                        Text(L10n.string("feedback.privacy_body"))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.green.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.green.opacity(0.25), lineWidth: 1)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                    // カテゴリ選択
                    VStack(alignment: .leading, spacing: 8) {
                        Text(L10n.string("feedback.category_label"))
                            .font(.subheadline.bold())

                        Picker(L10n.string("feedback.category_label"), selection: $selectedCategory) {
                            ForEach(FeedbackCategory.allCases) { category in
                                Text(L10n.string(category.localizedTitleKey)).tag(category)
                            }
                        }
                        .pickerStyle(.menu)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    // 改善要望テキスト入力欄
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text(L10n.string("feedback.message_label"))
                                .font(.subheadline.bold())
                            Spacer()
                            Text("\(messageText.count)/\(maxCharacters)")
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }

                        ZStack(alignment: .topLeading) {
                            TextEditor(text: $messageText)
                                .frame(minHeight: 160)
                                .padding(8)
                                .scrollContentBackground(.hidden)
                                .background(Color(.secondarySystemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .onChange(of: messageText) { _, newValue in
                                    if newValue.count > maxCharacters {
                                        messageText = String(newValue.prefix(maxCharacters))
                                    }
                                }

                            if messageText.isEmpty {
                                Text(L10n.string("feedback.message_placeholder"))
                                    .font(.subheadline)
                                    .foregroundStyle(.tertiary)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 16)
                                    .allowsHitTesting(false)
                            }
                        }
                    }

                    // 送信ボタン
                    Button {
                        submitFeedback()
                    } label: {
                        HStack(spacing: 8) {
                            if isSending {
                                ProgressView()
                                    .tint(.white)
                            } else {
                                Image(systemName: "paperplane.fill")
                            }
                            Text(isSending ? L10n.string("feedback.sending") : L10n.string("feedback.submit"))
                                .font(.headline)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(canSubmit ? Color.accentColor : Color.gray.opacity(0.35))
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .disabled(!canSubmit)
                }
                .padding()
            }
            .scrollDismissesKeyboard(.interactively)
            .navigationTitle(L10n.string("feedback.nav_title"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(L10n.string("common.close")) {
                        dismiss()
                    }
                }
            }
            .alert(L10n.string("feedback.success_title"), isPresented: $showSuccessAlert) {
                Button(L10n.string("common.ok")) {
                    dismiss()
                }
            } message: {
                Text(L10n.string("feedback.success_body"))
            }
            .alert(L10n.string("common.error"), isPresented: Binding(
                get: { errorMessage != nil },
                set: { if !$0 { errorMessage = nil } }
            )) {
                Button(L10n.string("common.ok"), role: .cancel) {}
            } message: {
                Text(errorMessage ?? "")
            }
        }
    }

    @MainActor
    private func submitFeedback() {
        isSending = true
        Task {
            defer { isSending = false }
            do {
                try await service.submit(category: selectedCategory, message: messageText)
                showSuccessAlert = true
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
}
