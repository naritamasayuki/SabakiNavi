import CoreImage
import CoreML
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

/// オンデバイス完結（CoreML + Vision + 色・体高比解析 + 特徴アシスト）の魚種判定エンジン
struct FishImageAnalyzer: FishIdentifying {
    private let catalog: [FishSpecies]
    private static let sharedVisionModel: VNCoreMLModel? = loadVisionModel()

    init(catalog: [FishSpecies] = FishCatalogData.allFish) {
        self.catalog = catalog
    }

    private static func loadVisionModel() -> VNCoreMLModel? {
        guard let modelURL = Bundle.main.url(forResource: "FishClassifier", withExtension: "mlmodelc") else {
            return nil
        }
        do {
            let config = MLModelConfiguration()
            config.computeUnits = .all
            let mlModel = try MLModel(contentsOf: modelURL, configuration: config)
            return try VNCoreMLModel(for: mlModel)
        } catch {
            return nil
        }
    }

    func identify(
        image: UIImage,
        hintColor: FishBodyColor? = nil,
        hintShape: FishBodyShape? = nil
    ) async -> [FishIdentificationCandidate] {
        // 高解像度カメラ画像のメモリ急増（OOM）防止と EXIF 回転の正規化
        let normalized = Self.normalizeAndDownsample(image: image, maxDimension: 512)
        let (subjectImage, aspectRatio) = extractSubjectCropAndAspectRatio(from: normalized)
        let averageRGB = extractSubjectAverageRGB(from: subjectImage)
        let coreMLScores = classifyWithCoreML(normalized: normalized, subjectCrop: subjectImage)

        let results = Self.scoreCandidates(
            catalog: catalog,
            averageRGB: averageRGB,
            aspectRatio: aspectRatio,
            hintColor: hintColor,
            hintShape: hintShape,
            coreMLScores: coreMLScores
        )
        // CoreML が利用可能な実画像判定において、最大確率も総合スコアも低い場合は収録外（魚以外・有毒魚含む）として断定を避ける
        if !coreMLScores.isEmpty {
            let bestML = coreMLScores.values.max() ?? 0.0
            let bestScore = results.first?.confidence ?? 0.0
            if bestML < 0.35 && bestScore < 0.48 {
                return []
            }
        }
        return results
    }

    /// バンドルされた CoreML 魚種分類モデルで推論し、全体画像とクロップ画像それぞれの最大信頼度を返す
    private func classifyWithCoreML(normalized: UIImage, subjectCrop: UIImage) -> [String: Double] {
        guard let visionModel = Self.sharedVisionModel else { return [:] }

        var aggregated: [String: Double] = [:]
        var targets: [CGImage] = []
        if let cropCG = subjectCrop.cgImage {
            targets.append(cropCG)
        }
        if let fullCG = normalized.cgImage,
           targets.first?.width != fullCG.width || targets.first?.height != fullCG.height {
            targets.append(fullCG)
        }

        for cgImage in targets {
            let request = VNCoreMLRequest(model: visionModel)
            request.imageCropAndScaleOption = .centerCrop
            let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
            do {
                try handler.perform([request])
                guard let observations = request.results as? [VNClassificationObservation] else { continue }
                for obs in observations {
                    let prob = Double(obs.confidence)
                    if let existing = aggregated[obs.identifier] {
                        aggregated[obs.identifier] = max(existing, prob)
                    } else {
                        aggregated[obs.identifier] = prob
                    }
                }
            } catch {
                continue
            }
        }
        return aggregated
    }

    private static func normalizeAndDownsample(image: UIImage, maxDimension: CGFloat) -> UIImage {
        let size = image.size
        guard size.width > 0, size.height > 0 else { return image }
        let maxSide = max(size.width, size.height)
        let scale = maxSide > maxDimension ? (maxDimension / maxSide) : 1.0
        let newSize = CGSize(width: max(1, size.width * scale), height: max(1, size.height * scale))
        let format = UIGraphicsImageRendererFormat.default()
        format.scale = 1.0
        let renderer = UIGraphicsImageRenderer(size: newSize, format: format)
        return renderer.image { _ in
            image.draw(in: CGRect(origin: .zero, size: newSize))
        }
    }

    /// 画像特徴とユーザーヒント（および CoreML 推論結果）から一致度スコアを算出する（単体テスト可能）
    static func scoreCandidates(
        catalog: [FishSpecies],
        averageRGB: [Double],
        aspectRatio: Double,
        hintColor: FishBodyColor?,
        hintShape: FishBodyShape?,
        coreMLScores: [String: Double] = [:]
    ) -> [FishIdentificationCandidate] {
        let hasCoreML = !coreMLScores.isEmpty

        let scored: [FishIdentificationCandidate] = catalog.map { fish in
            var score = 0.0

            // 0. CoreML 魚種分類モデルの推論確率（利用可能時は重み 0.55）
            if hasCoreML {
                let mlProb = coreMLScores[fish.id] ?? 0.0
                score += mlProb * 0.55
            }

            // 1. RGB ユークリッド距離による色一致度
            let colorWeight = hasCoreML ? 0.20 : 0.45
            let ref = fish.visualTraits.rgbReference
            if averageRGB.count == 3 && ref.count == 3 {
                let dr = averageRGB[0] - ref[0]
                let dg = averageRGB[1] - ref[1]
                let db = averageRGB[2] - ref[2]
                let dist = sqrt(dr * dr + dg * dg + db * db)
                let colorSimilarity = max(0.0, 1.0 - (dist / 1.4))
                score += colorSimilarity * colorWeight
            }

            // 2. 縦横比（体高比）の一致度
            let ratioWeight = hasCoreML ? 0.10 : 0.25
            let ratioDiff = abs(aspectRatio - fish.visualTraits.expectedAspectRatio)
            let ratioSimilarity = max(0.0, 1.0 - (ratioDiff / 3.5))
            score += ratioSimilarity * ratioWeight

            // 3. ユーザーが選択した色・シルエットヒントのブースト
            let hintColorHit = hasCoreML ? 0.10 : 0.20
            let hintColorNone = hasCoreML ? 0.05 : 0.10
            if let hintColor {
                score += (fish.visualTraits.primaryColor == hintColor) ? hintColorHit : 0.0
            } else {
                score += hintColorNone
            }

            let hintShapeHit = hasCoreML ? 0.10 : 0.15
            let hintShapeNone = hasCoreML ? 0.05 : 0.07
            if let hintShape {
                score += (fish.visualTraits.bodyShape == hintShape) ? hintShapeHit : 0.0
            } else {
                score += hintShapeNone
            }

            // 初心者定番魚にわずかな事前確率バイアスを付与
            if fish.isBeginnerRecommended {
                score += hasCoreML ? 0.02 : 0.03
            }

            return FishIdentificationCandidate(
                fish: fish,
                confidence: min(max(score, 0.08), 0.98)
            )
        }

        return Array(scored.sorted { $0.confidence > $1.confidence }.prefix(3))
    }

    /// 図鑑の白背景や周囲の枠・文字の影響を抑えるため、極端な白/黒ピクセルを除外して平均RGBを抽出する
    private func extractSubjectAverageRGB(from image: UIImage) -> [Double] {
        guard let cgImage = image.cgImage else { return [0.5, 0.55, 0.6] }
        let width = cgImage.width
        let height = cgImage.height
        guard width > 0, height > 0 else { return [0.5, 0.55, 0.6] }

        let bytesPerPixel = 4
        let bytesPerRow = bytesPerPixel * width
        var rawData = [UInt8](repeating: 0, count: height * bytesPerRow)
        guard let colorSpace = CGColorSpace(name: CGColorSpace.sRGB),
              let context = CGContext(
                data: &rawData,
                width: width,
                height: height,
                bitsPerComponent: 8,
                bytesPerRow: bytesPerRow,
                space: colorSpace,
                bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
              ) else {
            return extractFallbackAverageRGB(from: cgImage)
        }

        context.draw(cgImage, in: CGRect(x: 0, y: 0, width: width, height: height))

        var sumR = 0.0
        var sumG = 0.0
        var sumB = 0.0
        var count = 0.0
        let strideStep = max(1, (width * height) / 4096)

        for index in stride(from: 0, to: width * height, by: strideStep) {
            let offset = index * bytesPerPixel
            let r = Double(rawData[offset]) / 255.0
            let g = Double(rawData[offset + 1]) / 255.0
            let b = Double(rawData[offset + 2]) / 255.0

            // 図鑑ページの白い背景や暗い影を除外して魚本体の色を拾う
            let isNearWhite = (r > 0.88 && g > 0.88 && b > 0.88)
            let isNearBlack = (r < 0.06 && g < 0.06 && b < 0.06)
            if !isNearWhite && !isNearBlack {
                sumR += r
                sumG += g
                sumB += b
                count += 1.0
            }
        }

        if count >= 20 {
            return [sumR / count, sumG / count, sumB / count]
        }
        return extractFallbackAverageRGB(from: cgImage)
    }

    /// CoreImage の CIAreaAverage を使って画像全体の平均RGBを抽出する（フォールバック）
    private func extractFallbackAverageRGB(from cgImage: CGImage) -> [Double] {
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

    /// Vision の Saliency（注目領域）解析で被写体領域をクロップし、アスペクト比を推定する
    private func extractSubjectCropAndAspectRatio(from image: UIImage) -> (UIImage, Double) {
        let fallbackRatio = max(image.size.width, image.size.height) / max(1.0, min(image.size.width, image.size.height))
        guard let cgImage = image.cgImage else { return (image, Double(fallbackRatio)) }

        let request = VNGenerateObjectnessBasedSaliencyImageRequest()
        let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
        do {
            try handler.perform([request])
            if let observation = request.results?.first as? VNSaliencyImageObservation,
               let salientRect = observation.salientObjects?.first?.boundingBox,
               salientRect.height > 0.08, salientRect.width > 0.08 {
                let imgW = Double(cgImage.width)
                let imgH = Double(cgImage.height)
                let w = Double(salientRect.width) * imgW
                let h = Double(salientRect.height) * imgH
                let ratio = max(w, h) / max(1.0, min(w, h))

                // Vision の正規化座標（左下原点）を CGImage 座標（左上原点）へ変換して被写体をクロップ
                let cropRect = CGRect(
                    x: max(0, Double(salientRect.origin.x) * imgW),
                    y: max(0, (1.0 - Double(salientRect.origin.y + salientRect.height)) * imgH),
                    width: min(imgW, w),
                    height: min(imgH, h)
                ).integral
                if cropRect.width >= 16, cropRect.height >= 16,
                   let croppedCG = cgImage.cropping(to: cropRect) {
                    return (UIImage(cgImage: croppedCG), ratio)
                }
                return (image, ratio)
            }
        } catch {
            AppLogger.camera.debug("Vision Saliency 解析フォールバック: \(error.localizedDescription)")
        }
        return (image, Double(fallbackRatio))
    }
}
