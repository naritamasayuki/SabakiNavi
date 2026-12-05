import CoreImage
import Foundation
import UIKit
import Vision

/// 魚種判定の結果候補
struct FishIdentificationCandidate: Identifiable, Hashable, Sendable {
    var id: String { fish.id }
    let fish: FishSpecies
    /// 0.0 〜 1.0 の信頼度スコア
    let confidence: Double
}

/// 将来 CoreML や Gemini Vision API へ差し替え可能な魚種判定プロトコル
protocol FishIdentifying: Sendable {
    func identify(
        image: UIImage,
        hintColor: FishBodyColor?,
        hintShape: FishBodyShape?
    ) async -> [FishIdentificationCandidate]
}

/// オンデバイス完結（Vision + 色・体高比解析 + 特徴アシスト）の魚種判定エンジン
struct FishImageAnalyzer: FishIdentifying {
    private let catalog: [FishSpecies]

    init(catalog: [FishSpecies] = FishCatalogData.allFish) {
        self.catalog = catalog
    }

    func identify(
        image: UIImage,
        hintColor: FishBodyColor? = nil,
        hintShape: FishBodyShape? = nil
    ) async -> [FishIdentificationCandidate] {
        // 高解像度カメラ画像のメモリ急増（OOM）を防ぐため解析前に安全にダウンサンプリング
        let resized = Self.downsample(image: image, maxDimension: 512)
        let averageRGB = extractAverageRGB(from: resized)
        let aspectRatio = extractSubjectAspectRatio(from: resized)

        return Self.scoreCandidates(
            catalog: catalog,
            averageRGB: averageRGB,
            aspectRatio: aspectRatio,
            hintColor: hintColor,
            hintShape: hintShape
        )
    }

    private static func downsample(image: UIImage, maxDimension: CGFloat) -> UIImage {
        let size = image.size
        let maxSide = max(size.width, size.height)
        guard maxSide > maxDimension, maxSide > 0 else { return image }
        let scale = maxDimension / maxSide
        let newSize = CGSize(width: size.width * scale, height: size.height * scale)
        let renderer = UIGraphicsImageRenderer(size: newSize)
        return renderer.image { _ in
            image.draw(in: CGRect(origin: .zero, size: newSize))
        }
    }

    /// 画像特徴とユーザーヒントから一致度スコアを算出する（単体テスト可能）
    static func scoreCandidates(
        catalog: [FishSpecies],
        averageRGB: [Double],
        aspectRatio: Double,
        hintColor: FishBodyColor?,
        hintShape: FishBodyShape?
    ) -> [FishIdentificationCandidate] {
        let scored: [FishIdentificationCandidate] = catalog.map { fish in
            var score = 0.0

            // 1. RGB ユークリッド距離による色一致度（重み 0.45）
            let ref = fish.visualTraits.rgbReference
            if averageRGB.count == 3 && ref.count == 3 {
                let dr = averageRGB[0] - ref[0]
                let dg = averageRGB[1] - ref[1]
                let db = averageRGB[2] - ref[2]
                let dist = sqrt(dr * dr + dg * dg + db * db)
                let colorSimilarity = max(0.0, 1.0 - (dist / 1.4))
                score += colorSimilarity * 0.45
            }

            // 2. 縦横比（体高比）の一致度（重み 0.25）
            let ratioDiff = abs(aspectRatio - fish.visualTraits.expectedAspectRatio)
            let ratioSimilarity = max(0.0, 1.0 - (ratioDiff / 3.5))
            score += ratioSimilarity * 0.25

            // 3. ユーザーが選択した色・シルエットヒントのブースト（重み 0.30）
            if let hintColor {
                score += (fish.visualTraits.primaryColor == hintColor) ? 0.20 : 0.0
            } else {
                score += 0.10
            }

            if let hintShape {
                score += (fish.visualTraits.bodyShape == hintShape) ? 0.15 : 0.0
            } else {
                score += 0.07
            }

            // 初心者定番魚にわずかな事前確率バイアスを付与
            if fish.isBeginnerRecommended {
                score += 0.03
            }

            return FishIdentificationCandidate(
                fish: fish,
                confidence: min(max(score, 0.08), 0.98)
            )
        }

        return Array(scored.sorted { $0.confidence > $1.confidence }.prefix(3))
    }

    /// CoreImage の CIAreaAverage を使って画像の平均RGBを抽出する
    private func extractAverageRGB(from image: UIImage) -> [Double] {
        guard let cgImage = image.cgImage else { return [0.5, 0.55, 0.6] }
        let ciImage = CIImage(cgImage: cgImage)
        let extent = ciImage.extent
        guard let filter = CIFilter(name: "CIAreaAverage", parameters: [
            kCIInputImageKey: ciImage,
            kCIInputExtentKey: CIVector(cgRect: extent)
        ]),
        let outputImage = filter.outputImage else {
            return [0.5, 0.55, 0.6]
        }

        var bitmap = [UInt8](repeating: 0, count: 4)
        let context = CIContext(options: [.workingColorSpace: kCFNull as Any])
        context.render(
            outputImage,
            toBitmap: &bitmap,
            rowBytes: 4,
            bounds: CGRect(x: 0, y: 0, width: 1, height: 1),
            format: .RGBA8,
            colorSpace: nil
        )
        return [
            Double(bitmap[0]) / 255.0,
            Double(bitmap[1]) / 255.0,
            Double(bitmap[2]) / 255.0
        ]
    }

    /// Vision の Saliency（注目領域）解析で被写体のアスペクト比を推定する
    private func extractSubjectAspectRatio(from image: UIImage) -> Double {
        let fallbackRatio = max(image.size.width, image.size.height) / max(1.0, min(image.size.width, image.size.height))
        guard let cgImage = image.cgImage else { return Double(fallbackRatio) }

        let request = VNGenerateObjectnessBasedSaliencyImageRequest()
        let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
        do {
            try handler.perform([request])
            if let observation = request.results?.first as? VNSaliencyImageObservation,
               let salientRect = observation.salientObjects?.first?.boundingBox,
               salientRect.height > 0.01, salientRect.width > 0.01 {
                let w = Double(salientRect.width) * Double(cgImage.width)
                let h = Double(salientRect.height) * Double(cgImage.height)
                return max(w, h) / max(1.0, min(w, h))
            }
        } catch {
            AppLogger.camera.debug("Vision Saliency 解析フォールバック: \(error.localizedDescription)")
        }
        return Double(fallbackRatio)
    }
}
