import Foundation
import SwiftUI

/// 多言語テキスト（ja / en / zh-Hans / zh-Hant）を保持し、端末ロケールに応じて適切な文字列を返す構造体
struct LocalizedText: Hashable, Codable, Sendable {
    let ja: String
    let en: String
    let zhHans: String
    let zhHant: String

    /// 現在の端末ロケール（または指定ロケール）に応じたテキストを返す。未対応言語は英語をフォールバックする。
    func localized(for locale: Locale = .current) -> String {
        let identifier = locale.identifier.lowercased()
        let languageCode = locale.language.languageCode?.identifier.lowercased() ?? ""

        if languageCode == "ja" || identifier.hasPrefix("ja") {
            return ja
        }
        if languageCode == "zh" || identifier.hasPrefix("zh") {
            if identifier.contains("hant") || identifier.contains("tw") || identifier.contains("hk") || identifier.contains("mo") {
                return zhHant
            }
            return zhHans
        }
        return en
    }

    var text: String {
        localized()
    }
}

/// 捌きやすさ（難易度）
enum DifficultyLevel: Int, Codable, CaseIterable, Sendable {
    case easy = 1
    case medium = 2
    case hard = 3

    var label: LocalizedText {
        switch self {
        case .easy:
            return LocalizedText(ja: "かんたん ★☆☆", en: "Easy ★☆☆", zhHans: "简单 ★☆☆", zhHant: "簡單 ★☆☆")
        case .medium:
            return LocalizedText(ja: "ふつう ★★☆", en: "Medium ★★☆", zhHans: "中等 ★★☆", zhHant: "中等 ★★☆")
        case .hard:
            return LocalizedText(ja: "じっくり ★★★", en: "Advanced ★★★", zhHans: "进阶 ★★★", zhHant: "進階 ★★★")
        }
    }

    var accentColor: Color {
        switch self {
        case .easy: return .green
        case .medium: return .orange
        case .hard: return .red
        }
    }
}

/// アニサキス等の寄生虫リスクレベル
enum AnisakisRisk: String, Codable, Sendable {
    case low
    case medium
    case high

    var label: LocalizedText {
        switch self {
        case .low:
            return LocalizedText(ja: "低（鮮度管理と目視確認）", en: "Low (Check freshness visually)", zhHans: "低（注意新鲜度与目视检查）", zhHant: "低（注意新鮮度與目視檢查）")
        case .medium:
            return LocalizedText(ja: "中（内臓を早めに除去・目視確認）", en: "Medium (Gut early & inspect)", zhHans: "中（尽早去内脏并目视检查）", zhHant: "中（儘早去內臟並目視檢查）")
        case .high:
            return LocalizedText(ja: "高（生食は冷凍処理または加熱推奨）", en: "High (Freeze or cook thoroughly)", zhHans: "高（生食需冷冻处理或充分加热）", zhHant: "高（生食需冷凍處理或充分加熱）")
        }
    }

    var badgeColor: Color {
        switch self {
        case .low: return .green
        case .medium: return .orange
        case .high: return .red
        }
    }
}

/// 魚種ごとの食中毒・寄生虫・鮮度安全ガイド
struct SafetyInfo: Hashable, Codable, Sendable {
    let anisakisRisk: AnisakisRisk
    let guttingUrgency: LocalizedText
    let rawEatingNote: LocalizedText
    let bloodlineHandling: LocalizedText
    let freshnessCheck: LocalizedText
}

/// 料理ジャンル（逆引き検索用）
enum DishCategory: String, Codable, CaseIterable, Identifiable, Sendable {
    case sashimi
    case fry
    case grilled
    case simmered
    case namero
    case meatballs

    var id: String { rawValue }

    var title: LocalizedText {
        switch self {
        case .sashimi:
            return LocalizedText(ja: "刺身（三枚おろし）", en: "Sashimi (3-Piece Fillet)", zhHans: "刺身（三片切）", zhHant: "生魚片（三片切）")
        case .fry:
            return LocalizedText(ja: "フライ・天ぷら（開き）", en: "Deep-Fry (Butterfly Open)", zhHans: "油炸鱼排（背开）", zhHant: "炸魚排（背開）")
        case .grilled:
            return LocalizedText(ja: "塩焼き（内臓・下処理）", en: "Salt-Grilled (Gut & Prep)", zhHans: "盐烤（去内脏预处理）", zhHant: "鹽烤（去內臟前處理）")
        case .simmered:
            return LocalizedText(ja: "煮付け・味噌煮", en: "Simmered / Miso Braised", zhHans: "红烧・味噌煮", zhHant: "紅燒・味噌煮")
        case .namero:
            return LocalizedText(ja: "なめろう・たたき", en: "Namero / Tartare", zhHans: "味噌剁鱼泥", zhHant: "味噌剁魚泥")
        case .meatballs:
            return LocalizedText(ja: "つみれ汁・蒲焼き（手開き）", en: "Fish Balls / Teriyaki", zhHans: "鱼丸汤・蒲烧", zhHant: "魚丸湯・蒲燒")
        }
    }

    var iconName: String {
        switch self {
        case .sashimi: return "sparkles"
        case .fry: return "flame.fill"
        case .grilled: return "stove.fill"
        case .simmered: return "bowl.fill"
        case .namero: return "leaf.fill"
        case .meatballs: return "drop.circle.fill"
        }
    }
}

/// 魚種判定カメラ用の視覚特徴
enum FishBodyColor: String, Codable, CaseIterable, Identifiable, Sendable {
    case silverBlue
    case darkBlueStripe
    case pinkRed
    case brownFlat
    case translucentWhite
    case silverOrangeFlesh

    var id: String { rawValue }

    var label: LocalizedText {
        switch self {
        case .silverBlue:
            return LocalizedText(ja: "銀色・青み", en: "Silver / Blue", zhHans: "银蓝光泽", zhHant: "銀藍光澤")
        case .darkBlueStripe:
            return LocalizedText(ja: "青緑・模様あり", en: "Blue-Green Striped", zhHans: "青绿条纹", zhHant: "青綠條紋")
        case .pinkRed:
            return LocalizedText(ja: "赤・ピンク", en: "Red / Pink", zhHans: "红粉色", zhHant: "紅粉色")
        case .brownFlat:
            return LocalizedText(ja: "茶色・平たい", en: "Brown / Flat", zhHans: "褐色扁平", zhHant: "褐色扁平")
        case .translucentWhite:
            return LocalizedText(ja: "白・半透明", en: "White / Translucent", zhHans: "白・半透明", zhHant: "白・半透明")
        case .silverOrangeFlesh:
            return LocalizedText(ja: "銀皮・オレンジ身", en: "Silver Skin / Orange Flesh", zhHans: "银皮橙肉", zhHant: "銀皮橙肉")
        }
    }
}

/// 魚種判定カメラ用のシルエット特徴
enum FishBodyShape: String, Codable, CaseIterable, Identifiable, Sendable {
    case standardOval
    case slenderLong
    case tallRound
    case flatDiamond
    case squidTube

    var id: String { rawValue }

    var label: LocalizedText {
        switch self {
        case .standardOval:
            return LocalizedText(ja: "標準的な紡錘形", en: "Standard Spindle", zhHans: "标准纺锤形", zhHant: "標準紡錘形")
        case .slenderLong:
            return LocalizedText(ja: "細長い", en: "Slender & Long", zhHans: "细长体型", zhHant: "細長體型")
        case .tallRound:
            return LocalizedText(ja: "体高があり丸い", en: "Tall & Broad", zhHans: "体高宽圆", zhHant: "體高寬圓")
        case .flatDiamond:
            return LocalizedText(ja: "平べったい", en: "Flat Body", zhHans: "扁平体型", zhHant: "扁平體型")
        case .squidTube:
            return LocalizedText(ja: "筒状・足あり", en: "Tube with Tentacles", zhHans: "筒状带触须", zhHant: "筒狀帶觸鬚")
        }
    }
}

/// 視覚特徴モデル（オンデバイス魚種判定のスコアリングに使用）
struct VisualTraits: Hashable, Codable, Sendable {
    let primaryColor: FishBodyColor
    let bodyShape: FishBodyShape
    /// 期待される縦横比（幅 / 高さ）
    let expectedAspectRatio: Double
    /// 特徴的な色合い（RGB 0.0...1.0）
    let rgbReference: [Double]
}

/// 失敗リカバリー（救済レシピ）
struct RecoveryRecipe: Identifiable, Hashable, Codable, Sendable {
    let id: String
    let title: LocalizedText
    let failureCase: LocalizedText
    let summary: LocalizedText
    let ingredients: LocalizedText
    let steps: LocalizedText
    let iconName: String
}

/// 魚種マスターモデル
struct FishSpecies: Identifiable, Hashable, Codable, Sendable {
    let id: String
    let name: LocalizedText
    let subtitle: LocalizedText
    let difficulty: DifficultyLevel
    let isBeginnerRecommended: Bool
    let isProOnly: Bool
    /// 旬の月（1〜12）
    let seasonMonths: [Int]
    let themeHexColor: String
    let safetyInfo: SafetyInfo
    let routes: [FilletingRoute]
    let recoveryRecipes: [RecoveryRecipe]
    let visualTraits: VisualTraits

    /// 指定月が旬かどうかを返す
    func isInSeason(month: Int) -> Bool {
        seasonMonths.contains(month)
    }

    var themeColor: Color {
        Color(hex: themeHexColor)
    }
}

extension Color {
    /// 16進数カラーコードから Color を生成するヘルパー
    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&int)
        let r, g, b: UInt64
        switch cleaned.count {
        case 6:
            (r, g, b) = ((int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (14, 91, 135)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255.0,
            green: Double(g) / 255.0,
            blue: Double(b) / 255.0,
            opacity: 1.0
        )
    }
}
