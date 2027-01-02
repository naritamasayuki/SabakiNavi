import Foundation
import UIKit

/// さばき図鑑の記録と写真をローカル永続化するストア
@MainActor
final class JournalStore: ObservableObject {
    @Published private(set) var records: [FilletingRecord] = []
    @Published private(set) var loadFailed: Bool = false

    private let recordsURL: URL
    private let photosDirectoryURL: URL

    /// 無料版で保存できる最大記録数
    static let freeRecordLimit = 5

    init(directoryURL: URL? = nil) {
        let baseDir = directoryURL
            ?? FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first
            ?? FileManager.default.temporaryDirectory
        self.recordsURL = baseDir.appendingPathComponent("sabaki_records.json")
        self.photosDirectoryURL = baseDir.appendingPathComponent("SabakiPhotos", isDirectory: true)
        load()
    }

    /// スタンプ獲得済み（1回以上捌いた）魚種IDの集合
    var masteredFishIds: Set<String> {
        Set(records.map(\.fishId))
    }

    /// 指定魚種がスタンプ獲得済みか
    func isMastered(fishId: String) -> Bool {
        masteredFishIds.contains(fishId)
    }

    /// 新しいさばき記録を追加し、必要に応じてJPEG写真を保存する
    func addRecord(
        fishId: String,
        dishTitle: String,
        toolMode: ToolMode,
        rating: Int,
        memo: String,
        photo: UIImage?
    ) {
        var savedPhotoName: String?
        if let photo {
            savedPhotoName = savePhoto(photo)
        }

        let record = FilletingRecord(
            fishId: fishId,
            dishTitle: dishTitle,
            toolMode: toolMode,
            rating: rating,
            memo: memo,
            photoFileName: savedPhotoName
        )
        records.insert(record, at: 0)
        persist()
        AppLogger.journal.info("さばき記録を保存: fishId=\(fishId)")
    }

    /// 指定記録を削除する
    func deleteRecord(_ record: FilletingRecord) {
        records.removeAll { $0.id == record.id }
        if let fileName = record.photoFileName {
            let fileURL = photosDirectoryURL.appendingPathComponent(fileName)
            try? FileManager.default.removeItem(at: fileURL)
        }
        persist()
    }

    /// 保存済み写真を読み込む
    func loadPhoto(fileName: String?) -> UIImage? {
        guard let fileName else { return nil }
        let fileURL = photosDirectoryURL.appendingPathComponent(fileName)
        guard let data = try? Data(contentsOf: fileURL) else { return nil }
        return UIImage(data: data)
    }

    private func savePhoto(_ image: UIImage) -> String? {
        do {
            try FileManager.default.createDirectory(at: photosDirectoryURL, withIntermediateDirectories: true)
            let fileName = "\(UUID().uuidString).jpg"
            let fileURL = photosDirectoryURL.appendingPathComponent(fileName)
            guard let data = image.jpegData(compressionQuality: 0.78) else { return nil }
            try data.write(to: fileURL, options: .atomic)
            return fileName
        } catch {
            AppLogger.journal.error("写真保存エラー: \(error.localizedDescription)")
            return nil
        }
    }

    private func load() {
        guard FileManager.default.fileExists(atPath: recordsURL.path) else {
            records = []
            loadFailed = false
            return
        }
        do {
            let data = try Data(contentsOf: recordsURL)
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            records = try decoder.decode([FilletingRecord].self, from: data)
            loadFailed = false
        } catch {
            AppLogger.journal.error("記録読み込みエラー: \(error.localizedDescription)")
            let backup = recordsURL.deletingPathExtension()
                .appendingPathExtension("corrupt-\(Int(Date().timeIntervalSince1970)).json")
            try? FileManager.default.moveItem(at: recordsURL, to: backup)
            records = []
            loadFailed = true
        }
    }

    private func persist() {
        do {
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            let data = try encoder.encode(records)
            try data.write(to: recordsURL, options: .atomic)
        } catch {
            AppLogger.journal.error("記録保存エラー: \(error.localizedDescription)")
        }
    }
}
