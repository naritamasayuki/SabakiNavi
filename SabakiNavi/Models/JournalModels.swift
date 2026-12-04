import Foundation

/// さばき図鑑のユーザー記録モデル
struct FilletingRecord: Identifiable, Codable, Hashable, Sendable {
    let id: UUID
    let fishId: String
    let dishTitle: String
    let toolMode: ToolMode
    let rating: Int
    let memo: String
    let photoFileName: String?
    let createdAt: Date

    init(
        id: UUID = UUID(),
        fishId: String,
        dishTitle: String,
        toolMode: ToolMode,
        rating: Int,
        memo: String,
        photoFileName: String? = nil,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.fishId = fishId
        self.dishTitle = dishTitle
        self.toolMode = toolMode
        self.rating = min(max(rating, 1), 5)
        self.memo = memo
        self.photoFileName = photoFileName
        self.createdAt = createdAt
    }
}
