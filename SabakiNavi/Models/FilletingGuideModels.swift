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

/// 親子クッキングにおける担当役割（子どもが挑戦できる工程 vs 大人が包丁を持つ工程）
enum StepParentChildRole: String, Codable, Sendable {
    case kidsCanTry
    case withAdult

    var badgeText: LocalizedText {
        switch self {
        case .kidsCanTry:
            return LocalizedText(
                ja: "こどもチャレンジOK！",
                en: "Kids Can Try!",
                zhHans: "小朋友可以试试！",
                zhHant: "小朋友可以試試！"
            )
        case .withAdult:
            return LocalizedText(
                ja: "おとなの ばんだよ（いっしょに見よう）",
                en: "Adult's Turn (Watch Together)",
                zhHans: "大人来切（一起观察）",
                zhHant: "大人來切（一起觀察）"
            )
        }
    }

    var helperMessage: LocalizedText {
        switch self {
        case .kidsCanTry:
            return LocalizedText(
                ja: "ほうちょうを つかわないか、あんぜんに できる こうていだよ！おうちの人と ちょうせんしてみよう。",
                en: "A fun, safe step for kids to try with a parent right beside them!",
                zhHans: "这一步很安全，可以在家长陪伴下让小朋友动手试试哦！",
                zhHant: "這一步很安全，可以在家長陪伴下讓小朋友動手試試喔！"
            )
        case .withAdult:
            return LocalizedText(
                ja: "ほうちょうを つかう だいじな ところだよ。おとなの人が 切るのを、よこから 応援しよう！",
                en: "Important knife step—let an adult handle the blade while kids cheer and count!",
                zhHans: "这一步需要使用菜刀，请由大人操作，小朋友在旁边加油观察哦！",
                zhHant: "這一步需要使用菜刀，請由大人操作，小朋友在旁邊加油觀察喔！"
            )
        }
    }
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

    /// 工程のアニメーション種別・道具仕様から親子役割（子どもチャレンジOK / 大人担当）を判定する
    var parentChildRole: StepParentChildRole {
        switch mediaSource {
        case .interactiveDiagram(let type):
            switch type {
            case .scaling, .handOpen, .squidPull:
                return .kidsCanTry
            case .gutting, .skinning:
                return knifeGuide.allowsKitchenShears ? .kidsCanTry : .withAdult
            default:
                return .withAdult
            }
        case .localVideo:
            return .withAdult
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
