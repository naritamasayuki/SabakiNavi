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
    /// 工程途中で自動ハイライトする危険・安全ポイント（アニサキス、トゲ、墨袋など）
    let safetyAlert: LocalizedText?
    /// 塩締め・湯引き等の工程連動タイマー秒数（任意）
    let timerSeconds: Int?

    init(
        id: String,
        stepNumber: Int,
        title: LocalizedText,
        beginnerInstruction: LocalizedText,
        debaInstruction: LocalizedText,
        tip: LocalizedText,
        durationSeconds: Double,
        mediaSource: StepMediaSource,
        knifeGuide: KnifeGuideSpec,
        safetyAlert: LocalizedText? = nil,
        timerSeconds: Int? = nil
    ) {
        self.id = id
        self.stepNumber = stepNumber
        self.title = title
        self.beginnerInstruction = beginnerInstruction
        self.debaInstruction = debaInstruction
        self.tip = tip
        self.durationSeconds = durationSeconds
        self.mediaSource = mediaSource
        self.knifeGuide = knifeGuide
        self.safetyAlert = safetyAlert
        self.timerSeconds = timerSeconds
    }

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
