import PhotosUI
import SwiftUI

/// さばき記録（写真・メモ・星評価・使用道具）を追加するシート
struct AddRecordSheet: View {
    @EnvironmentObject private var journalStore: JournalStore
    @Environment(\.dismiss) private var dismiss

    @State private var selectedFishId: String
    @State private var dishTitle: String
    @State private var toolMode: ToolMode
    @State private var rating: Int = 4
    @State private var memo: String = ""
    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var selectedImage: UIImage?

    init(initialFishId: String, initialDishTitle: String, initialToolMode: ToolMode) {
        _selectedFishId = State(initialValue: initialFishId)
        _dishTitle = State(initialValue: initialDishTitle)
        _toolMode = State(initialValue: initialToolMode)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section(L10n.string("record.fish")) {
                    Picker(L10n.string("record.fish"), selection: $selectedFishId) {
                        ForEach(FishCatalogData.allFish) { fish in
                            Text(fish.name.text).tag(fish.id)
                        }
                    }

                    TextField(L10n.string("record.dish"), text: $dishTitle)

                    Picker(L10n.string("record.tool"), selection: $toolMode) {
                        ForEach(ToolMode.allCases) { mode in
                            Text(L10n.string(mode.localizedTitleKey)).tag(mode)
                        }
                    }
                }

                Section(L10n.string("record.rating")) {
                    HStack(spacing: 12) {
                        ForEach(1...5, id: \.self) { star in
                            Button {
                                rating = star
                            } label: {
                                Image(systemName: star <= rating ? "star.fill" : "star")
                                    .font(.title2)
                                    .foregroundStyle(.orange)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section(L10n.string("record.photo")) {
                    PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                        Label(L10n.string("camera.choose_photo"), systemImage: "photo.badge.plus")
                    }
                    if let selectedImage {
                        Color.clear
                            .frame(maxWidth: .infinity)
                            .frame(height: 160)
                            .overlay {
                                Image(uiImage: selectedImage)
                                    .resizable()
                                    .scaledToFill()
                            }
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }

                Section(L10n.string("record.memo")) {
                    TextEditor(text: $memo)
                        .frame(minHeight: 90)
                }
            }
            .navigationTitle(L10n.string("record.add.title"))
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L10n.string("record.cancel")) { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(L10n.string("record.save")) {
                        journalStore.addRecord(
                            fishId: selectedFishId,
                            dishTitle: dishTitle,
                            toolMode: toolMode,
                            rating: rating,
                            memo: memo,
                            photo: selectedImage
                        )
                        dismiss()
                    }
                    .bold()
                }
            }
            .onChange(of: selectedPhotoItem) { _, newItem in
                guard let newItem else { return }
                Task {
                    if let data = try? await newItem.loadTransferable(type: Data.self),
                       let uiImage = UIImage(data: data) {
                        selectedImage = uiImage
                    }
                }
            }
        }
    }
}
