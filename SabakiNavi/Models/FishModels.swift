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
        if let bundleLang = Bundle.main.preferredLocalizations.first {
            return localized(for: Locale(identifier: bundleLang))
        }
        return localized()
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
    case hotpot
    case kanroniNanban

    var id: String { rawValue }

    var title: LocalizedText {
        switch self {
        case .sashimi:
            return LocalizedText(ja: "刺身", en: "Sashimi", zhHans: "刺身", zhHant: "生魚片")
        case .fry:
            return LocalizedText(ja: "フライ・天ぷら・唐揚げ・竜田揚げ", en: "Fried, Tempura & Karaage", zhHans: "油炸・天妇罗・炸鱼・龙田炸", zhHant: "油炸・天婦羅・炸魚・龍田炸")
        case .grilled:
            return LocalizedText(ja: "塩焼き・照り焼き・ムニエル", en: "Grilled, Teriyaki & Meunière", zhHans: "盐烤・照烧・香煎", zhHant: "鹽烤・照燒・香煎")
        case .simmered:
            return LocalizedText(ja: "煮付け・味噌煮", en: "Simmered & Miso Braised", zhHans: "红烧・味噌煮", zhHant: "紅燒・味噌煮")
        case .namero:
            return LocalizedText(ja: "なめろう・たたき", en: "Namero & Seared Tataki", zhHans: "味噌剁鱼泥・炙烤", zhHant: "味噌剁魚泥・炙燒")
        case .meatballs:
            return LocalizedText(ja: "つみれ汁・蒲焼き", en: "Fish Balls & Kabayaki", zhHans: "鱼丸汤・蒲烧", zhHant: "魚丸湯・蒲燒")
        case .hotpot:
            return LocalizedText(ja: "鍋・あら汁・ぶつ切り", en: "Hot Pot & Soup Cuts", zhHans: "火锅・鲜鱼汤", zhHant: "火鍋・鮮魚湯")
        case .kanroniNanban:
            return LocalizedText(ja: "甘露煮・南蛮漬け", en: "Sweet Glazed & Nanbanzuke", zhHans: "甘露煮・南蛮渍", zhHant: "甘露煮・南蠻漬")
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
        case .hotpot: return "mug.fill"
        case .kanroniNanban: return "fish.fill"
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

/// 魚の入手シーン（お魚屋・スーパーで買った / 釣り初心者が釣った）
enum FishAcquisitionSource: String, Codable, CaseIterable, Identifiable, Sendable {
    case fishMarket
    case beginnerFishing

    var id: String { rawValue }

    var label: LocalizedText {
        switch self {
        case .fishMarket:
            return LocalizedText(ja: "お魚屋・スーパー", en: "Fish Market / Store", zhHans: "鱼店・超市", zhHant: "魚店・超市")
        case .beginnerFishing:
            return LocalizedText(ja: "はじめての釣り", en: "Beginner Fishing", zhHans: "新手海钓", zhHant: "新手海釣")
        }
    }

    var iconName: String {
        switch self {
        case .fishMarket: return "cart.fill"
        case .beginnerFishing: return "figure.fishing"
        }
    }
}

/// 親子で楽しむおさかなクイズ
struct KidsFishQuiz: Hashable, Codable, Sendable {
    let question: LocalizedText
    let choices: [LocalizedText]
    let correctIndex: Int
    let explanation: LocalizedText
}

/// 魚種ごとの深掘り実用知識（保存方法・部位活用・栄養・相性の良い薬味）
struct FishKnowledgeGuide: Hashable, Codable, Sendable {
    let storageGuide: LocalizedText
    let partsUsage: LocalizedText
    let nutritionNote: LocalizedText
    let bestSeasonings: LocalizedText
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
    let knowledgeGuide: FishKnowledgeGuide?
    /// 入手シーン（お魚屋・スーパー / 釣り初心者）
    let acquisitionSources: [FishAcquisitionSource]
    /// 子どもが楽しく学べるひらがな中心のひとこと豆知識
    let kidsFunFact: LocalizedText?
    /// 親子でチャレンジできる3択クイズ
    let kidsQuiz: KidsFishQuiz?

    init(
        id: String,
        name: LocalizedText,
        subtitle: LocalizedText,
        difficulty: DifficultyLevel,
        isBeginnerRecommended: Bool,
        isProOnly: Bool,
        seasonMonths: [Int],
        themeHexColor: String,
        safetyInfo: SafetyInfo,
        routes: [FilletingRoute],
        recoveryRecipes: [RecoveryRecipe],
        visualTraits: VisualTraits,
        knowledgeGuide: FishKnowledgeGuide? = nil,
        acquisitionSources: [FishAcquisitionSource] = [.fishMarket],
        kidsFunFact: LocalizedText? = nil,
        kidsQuiz: KidsFishQuiz? = nil
    ) {
        self.id = id
        self.name = name
        self.subtitle = subtitle
        self.difficulty = difficulty
        self.isBeginnerRecommended = isBeginnerRecommended
        self.isProOnly = isProOnly
        self.seasonMonths = seasonMonths
        self.themeHexColor = themeHexColor
        self.safetyInfo = safetyInfo
        self.routes = routes
        self.recoveryRecipes = recoveryRecipes
        self.visualTraits = visualTraits
        self.knowledgeGuide = knowledgeGuide
        self.acquisitionSources = acquisitionSources
        self.kidsFunFact = kidsFunFact
        self.kidsQuiz = kidsQuiz
    }

    /// 釣り初心者でも釣れる魚かどうか（サビキ・ちょい投げ・堤防の定番を自動判定）
    var resolvedAcquisitionSources: [FishAcquisitionSource] {
        let fishingIds: Set<String> = ["aji", "iwashi", "saba", "kasago", "kawahagi", "surumeika", "tachiuo", "shirogisu", "haze", "karei", "madako"]
        if acquisitionSources == [.fishMarket] && fishingIds.contains(id) {
            return [.fishMarket, .beginnerFishing]
        }
        return acquisitionSources
    }

    /// 写真の下に表示する、子どもにやさしく語りかける説明文（全20魚種対応）
    var resolvedKidsDescription: LocalizedText {
        FishTriviaAndQuizData.kidsDescriptions[id] ?? subtitle
    }

    /// 子ども向けひとこと豆知識（全20魚種それぞれ固有の豆知識を返す）
    var resolvedKidsFunFact: LocalizedText {
        if let custom = FishTriviaAndQuizData.funFacts[id] {
            return custom
        }
        return kidsFunFact ?? LocalizedText(
            ja: "おさかなの いのちを ありがとう！ていねいに さばいて、おいしく いただこうね。",
            en: "Let's thank the fish and prepare it gently together with your family!",
            zhHans: "感谢大海的馈赠！和爸爸妈妈一起用心处理，做出美味料理吧。",
            zhHant: "感謝大海的饋贈！和爸爸媽媽一起用心處理，做出美味料理吧。"
        )
    }

    /// 実用知識（個別指定がない場合でも共通の保存・活用ガイドをフォールバック提供）
    var resolvedKnowledge: FishKnowledgeGuide {
        knowledgeGuide ?? FishKnowledgeGuide(
            storageGuide: LocalizedText(
                ja: "【冷蔵】内臓と水気を拭き、キッチンペーパーとラップで密着包みチルド室で1〜2日。\n【冷凍】三枚おろしや下処理後に1切れずつラップ＋保存袋で2〜3週間。",
                en: "Fridge: Gut, pat dry, wrap tightly in paper towel & plastic wrap (1–2 days).\nFreezer: Wrap filleted portions airtight (2–3 weeks).",
                zhHans: "【冷藏】去内脏吸干水分后用厨房纸与保鲜膜包紧，冰温冷藏1-2天。\n【冷冻】处理分装密封冷冻可保存2-3周。",
                zhHant: "【冷藏】去內臟吸乾水分後用廚房紙與保鮮膜包緊，冰溫冷藏1-2天。\n【冷凍】處理分裝密封冷凍可保存2-3週。"
            ),
            partsUsage: LocalizedText(
                ja: "身は主菜に、頭と中骨（アラ）は塩を振って熱湯にくぐらせ「あら汁」にすると旨味を余さず楽しめます。",
                en: "Use fillets for mains; blanch head & spine bones to make rich seafood soup with zero waste.",
                zhHans: "鱼肉做主菜，鱼头和鱼骨用热水烫去血沫后可煮鲜美鱼骨汤。",
                zhHant: "魚肉做主菜，魚頭和魚骨用熱水燙去血沫後可煮鮮美魚骨湯。"
            ),
            nutritionNote: LocalizedText(
                ja: "良質なたんぱく質に加え、DHA・EPA・カルシウムなど成長や健康維持に役立つ栄養が豊富です。",
                en: "Rich in high-quality protein, omega-3 fatty acids (DHA/EPA), and essential minerals.",
                zhHans: "富含优质蛋白、DHA/EPA不饱和脂肪酸及多种矿物质。",
                zhHant: "富含優質蛋白、DHA/EPA不飽和脂肪酸及多種礦物質。"
            ),
            bestSeasonings: LocalizedText(
                ja: "おろし生姜、刻みネギ、大葉、ポン酢、醤油、酒・みりん・味噌",
                en: "Grated ginger, scallions, shiso, ponzu, soy sauce, sake, mirin, miso",
                zhHans: "姜末、葱花、紫苏、柑橘醋、酱油、料酒、味醂、味噌",
                zhHant: "薑末、蔥花、紫蘇、柑橘醋、醬油、米酒、味醂、味噌"
            )
        )
    }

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
