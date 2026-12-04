import SwiftUI

/// 身がボロボロになったときの救済（リカバリー）レシピ画面
struct RecoveryRecipesView: View {
    let fish: FishSpecies
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text(L10n.string("recovery.subtitle"))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    ForEach(fish.recoveryRecipes) { recipe in
                        VStack(alignment: .leading, spacing: 12) {
                            HStack(spacing: 10) {
                                Image(systemName: recipe.iconName)
                                    .font(.title3)
                                    .foregroundStyle(.orange)
                                    .frame(width: 38, height: 38)
                                    .background(Color.orange.opacity(0.16))
                                    .clipShape(Circle())
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(recipe.failureCase.text)
                                        .font(.caption.bold())
                                        .foregroundStyle(.orange)
                                    Text(recipe.title.text)
                                        .font(.headline)
                                }
                            }

                            Text(recipe.summary.text)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            Divider()

                            VStack(alignment: .leading, spacing: 4) {
                                Text(L10n.string("recovery.ingredients"))
                                    .font(.caption.bold())
                                    .foregroundStyle(.secondary)
                                Text(recipe.ingredients.text)
                                    .font(.subheadline)
                            }

                            VStack(alignment: .leading, spacing: 4) {
                                Text(L10n.string("recovery.steps"))
                                    .font(.caption.bold())
                                    .foregroundStyle(.secondary)
                                Text(recipe.steps.text)
                                    .font(.subheadline)
                            }
                        }
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                }
                .padding()
            }
            .navigationTitle(L10n.string("recovery.title"))
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L10n.string("common.close")) { dismiss() }
                }
            }
        }
    }
}
