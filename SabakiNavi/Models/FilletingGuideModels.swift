import Foundation

/// 使用する道具モード（初心者向け三徳・キッチンバサミ vs 出刃包丁）
enum ToolMode: String, Codable, CaseIterable, Identifiable, Sendable {
    case beginnerSantokuShears
    case debaKnife

    var id: String { rawValue }

    var localizedTitleKey: String {
        switch self {
        case .beginnerSantokuShears: return "guide.tool.beginner"
        case .debaKnife: return "guide.tool.deba"
        }
    }

    var iconName: String {
        switch self {
        case .beginnerSantokuShears: return "scissors"
        case .debaKnife: return "wand.and.rays"
        }
    }
}

/// 図解ループアニメーションの種別（切り込みライン・動きに対応）
enum DiagramAnimationType: String, Codable, Hashable, Sendable {
    case scaling
    case zeigoRemoval
    case headCut
    case gutting
    case threePieceFillet
    case backOpen
    case handOpen
    case skinning
    case trimming
    case squidPull
}

/// ステップのメディアソース（現在はインタラクティブ図解、将来は実写MP4へ差し替え可能）
enum StepMediaSource: Hashable, Codable, Sendable {
    case interactiveDiagram(DiagramAnimationType)
    case localVideo(fileName: String)
}

/// 切り込みライン・包丁角度のガイド仕様
struct KnifeGuideSpec: Hashable, Codable, Sendable {
    let angleLabel: LocalizedText
    let cutInstruction: LocalizedText
    let allowsKitchenShears: Bool
}

/// 1工程（5秒ループ単位）のモデル
struct FilletingStep: Identifiable, Hashable, Codable, Sendable {
    let id: String
    let stepNumber: Int
    let title: LocalizedText
    /// 三徳包丁・キッチンバサミ向けの説明
    let beginnerInstruction: LocalizedText
    /// 出刃包丁向けの説明
    let debaInstruction: LocalizedText
    let tip: LocalizedText
    let durationSeconds: Double
    let mediaSource: StepMediaSource
    let knifeGuide: KnifeGuideSpec

    func instruction(for mode: ToolMode) -> LocalizedText {
        switch mode {
        case .beginnerSantokuShears: return beginnerInstruction
        case .debaKnife: return debaInstruction
        }
    }
}

/// 料理別の捌き方ルート（例：アジ × 刺身（三枚おろし）、アジ × フライ（背開き））
struct FilletingRoute: Identifiable, Hashable, Codable, Sendable {
    let id: String
    let dishCategory: DishCategory
    let routeTitle: LocalizedText
    let estimatedMinutes: Int
    let steps: [FilletingStep]
}
