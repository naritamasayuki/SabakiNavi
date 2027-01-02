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

    /// 工程ごとの実写参考動画（YouTube 公式URL・開始秒数・出典元）
    var referenceVideo: StepReferenceVideo? {
        StepReferenceVideoCatalog.video(forStepId: id)
    }
}

/// 工程別の実写参考動画情報（YouTube公式視聴URL・出典明記）
struct StepReferenceVideo: Hashable, Codable, Sendable {
    let videoId: String
    let startSeconds: Int
    let channelName: String
    let title: LocalizedText

    var watchURL: URL? {
        URL(string: "https://www.youtube.com/watch?v=\(videoId)&t=\(startSeconds)s")
    }

    var formattedStartTime: String {
        let minutes = startSeconds / 60
        let seconds = startSeconds % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

/// 工程IDごとの参考動画カタログ
enum StepReferenceVideoCatalog {
    static func video(forStepId stepId: String) -> StepReferenceVideo? {
        videosByStepId[stepId]
    }

    private static let videosByStepId: [String: StepReferenceVideo] = [
        // マアジ × 刺身（5工程）
        "aji-sashimi-1": StepReferenceVideo(
            videoId: "NesptHKFbz8",
            startSeconds: 5,
            channelName: "kufura",
            title: LocalizedText(
                ja: "ウロコを落とす（あじの3枚おろし）",
                en: "Scaling Horse Mackerel (3-Piece Filleting)",
                zhHans: "去鱼鳞（竹荚鱼三片切）",
                zhHant: "去魚鱗（竹莢魚三片切）"
            )
        ),
        "aji-sashimi-2-zeigo": StepReferenceVideo(
            videoId: "NesptHKFbz8",
            startSeconds: 84,
            channelName: "kufura",
            title: LocalizedText(
                ja: "ゼイゴを取る（あじの3枚おろし）",
                en: "Removing Zeigo Scutes (Horse Mackerel)",
                zhHans: "去除硬棱鳞（竹荚鱼）",
                zhHant: "去除硬稜鱗（竹莢魚）"
            )
        ),
        "aji-sashimi-2": StepReferenceVideo(
            videoId: "NesptHKFbz8",
            startSeconds: 152,
            channelName: "kufura",
            title: LocalizedText(
                ja: "頭を落とし内臓を取る（あじの3枚おろし）",
                en: "Removing Head & Guts (Horse Mackerel)",
                zhHans: "去头去内脏（竹荚鱼）",
                zhHant: "去頭去內臟（竹莢魚）"
            )
        ),
        "aji-sashimi-3": StepReferenceVideo(
            videoId: "NesptHKFbz8",
            startSeconds: 405,
            channelName: "kufura",
            title: LocalizedText(
                ja: "三枚におろす（あじの3枚おろし）",
                en: "3-Piece Filleting (Horse Mackerel)",
                zhHans: "三片切鱼肉（竹荚鱼）",
                zhHant: "三片切魚肉（竹莢魚）"
            )
        ),
        "aji-sashimi-4": StepReferenceVideo(
            videoId: "NesptHKFbz8",
            startSeconds: 687,
            channelName: "kufura",
            title: LocalizedText(
                ja: "骨抜き・皮むき・刺身にする（あじの3枚おろし）",
                en: "Pin Bones, Skinning & Sashimi (Horse Mackerel)",
                zhHans: "拔刺剥皮与切刺身（竹荚鱼）",
                zhHant: "拔刺剝皮與切刺身（竹莢魚）"
            )
        ),
        // マアジ × アジフライ（3工程）
        "aji-fry-1": StepReferenceVideo(
            videoId: "1wAh4Nbhtiw",
            startSeconds: 91,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(
                ja: "頭と内臓の取り方（アジの背開き）",
                en: "Head & Gut Removal (Butterflied Aji)",
                zhHans: "去头去内脏（竹荚鱼背开）",
                zhHant: "去頭去內臟（竹莢魚背開）"
            )
        ),
        "aji-fry-2": StepReferenceVideo(
            videoId: "1wAh4Nbhtiw",
            startSeconds: 120,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(
                ja: "アジの背開きのやり方",
                en: "Butterfly Open from the Back (Aji)",
                zhHans: "竹荚鱼背开做法",
                zhHant: "竹莢魚背開做法"
            )
        ),
        "aji-fry-3": StepReferenceVideo(
            videoId: "1wAh4Nbhtiw",
            startSeconds: 230,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(
                ja: "腹骨の取り方・下味準備（アジフライ）",
                en: "Belly Bone Removal & Prep (Aji Fry)",
                zhHans: "去除腹骨与腌制准备（炸竹荚鱼）",
                zhHant: "去除腹骨與醃製準備（炸竹莢魚）"
            )
        ),
        // マアジ × なめろう（2工程）
        "aji-namero-1": StepReferenceVideo(
            videoId: "Dgw0aQb5bIM",
            startSeconds: 152,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(
                ja: "なめろう用アジの三枚おろし",
                en: "3-Piece Filleting Aji for Namero",
                zhHans: "竹荚鱼三片切",
                zhHant: "竹莢魚三片切"
            )
        ),
        "aji-namero-2": StepReferenceVideo(
            videoId: "Dgw0aQb5bIM",
            startSeconds: 313,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(
                ja: "薬味・味噌と叩くなめろうの作り方",
                en: "Chopping Aji Namero with Miso & Herbs",
                zhHans: "竹荚鱼泥拌味噌佐料做法",
                zhHant: "竹莢魚泥拌味噌佐料做法"
            )
        ),
        // マイワシ（4工程・前置きスキップ）
        "iwashi-1": StepReferenceVideo(
            videoId: "ncgk5t5o5Pk",
            startSeconds: 67,
            channelName: "料理人設楽の料理道場",
            title: LocalizedText(
                ja: "イワシの下処理（水洗い・ウロコ取り）",
                en: "Sardine Scaling & Rinsing",
                zhHans: "沙丁鱼去鳞清洗",
                zhHant: "沙丁魚去鱗清洗"
            )
        ),
        "iwashi-2": StepReferenceVideo(
            videoId: "ncgk5t5o5Pk",
            startSeconds: 105,
            channelName: "料理人設楽の料理道場",
            title: LocalizedText(
                ja: "イワシの頭と内臓の処理",
                en: "Sardine Head & Gut Removal",
                zhHans: "沙丁鱼去头去内脏",
                zhHant: "沙丁魚去頭去內臟"
            )
        ),
        "iwashi-3": StepReferenceVideo(
            videoId: "ncgk5t5o5Pk",
            startSeconds: 510,
            channelName: "料理人設楽の料理道場",
            title: LocalizedText(
                ja: "イワシの手開きのやり方",
                en: "Hand-Opening Sardines",
                zhHans: "沙丁鱼手开教学",
                zhHant: "沙丁魚手開教學"
            )
        ),
        // サバ（3工程）
        "saba-1": StepReferenceVideo(
            videoId: "d745Y7zrewI",
            startSeconds: 45,
            channelName: "N.D.Kitchen Basic",
            title: LocalizedText(
                ja: "サバの下処理（頭・内臓・血合い洗い）",
                en: "Mackerel Head, Guts & Cleaning",
                zhHans: "鲭鱼去头去内脏清洗",
                zhHant: "鯖魚去頭去內臟清洗"
            )
        ),
        "saba-2": StepReferenceVideo(
            videoId: "d745Y7zrewI",
            startSeconds: 95,
            channelName: "N.D.Kitchen Basic",
            title: LocalizedText(
                ja: "サバの三枚おろし",
                en: "3-Piece Mackerel Filleting",
                zhHans: "鲭鱼三片切教学",
                zhHant: "鯖魚三片切教學"
            )
        ),
        "saba-3": StepReferenceVideo(
            videoId: "d745Y7zrewI",
            startSeconds: 155,
            channelName: "N.D.Kitchen Basic",
            title: LocalizedText(
                ja: "腹骨のすき取り・仕上げ",
                en: "Mackerel Belly Bone Trimming & Prep",
                zhHans: "鲭鱼腹骨修整",
                zhHant: "鯖魚腹骨修整"
            )
        ),
        // サンマ（1工程）
        "sanma-1": StepReferenceVideo(
            videoId: "MNLeDcTTAnM",
            startSeconds: 200,
            channelName: "ゆうみ丸yumimaru",
            title: LocalizedText(
                ja: "サンマの下処理・頭と内臓の取り方",
                en: "Pacific Saury Head & Gut Removal",
                zhHans: "秋刀鱼去头去内脏处理",
                zhHant: "秋刀魚去頭去內臟處理"
            )
        ),
        // マダイ（2工程）
        "madai-1": StepReferenceVideo(
            videoId: "eQigTOQeSeI",
            startSeconds: 25,
            channelName: "板さんの料理塾",
            title: LocalizedText(
                ja: "ウロコを飛ばさない！真鯛のウロコ取り",
                en: "Mess-Free Red Sea Bream Scaling",
                zhHans: "不飞溅的真鲷去鳞技巧",
                zhHant: "不飛濺的真鯛去鱗技巧"
            )
        ),
        "madai-2": StepReferenceVideo(
            videoId: "6MOOw4J3ysg",
            startSeconds: 204,
            channelName: "あばうとキッチン料理のヒント",
            title: LocalizedText(
                ja: "真鯛の三枚おろし",
                en: "Red Sea Bream 3-Piece Filleting",
                zhHans: "真鲷三片切教学",
                zhHant: "真鯛三片切教學"
            )
        ),
        // カレイ（2工程）
        "karei-1": StepReferenceVideo(
            videoId: "DwcE6FL_Mvg",
            startSeconds: 8,
            channelName: "お魚のある生活チャンネル【魚のおんちゃま公式】",
            title: LocalizedText(
                ja: "カレイのヌメリ・ウロコ取りと内臓出し",
                en: "Flounder Scaling, Slime & Gut Cleaning",
                zhHans: "鲽鱼去黏液鱼鳞与内脏",
                zhHant: "鰈魚去黏液魚鱗與內臟"
            )
        ),
        "karei-2": StepReferenceVideo(
            videoId: "DwcE6FL_Mvg",
            startSeconds: 74,
            channelName: "お魚のある生活チャンネル【魚のおんちゃま公式】",
            title: LocalizedText(
                ja: "カレイの飾り包丁・さばき方",
                en: "Flounder Decorative Scoring Cuts",
                zhHans: "鲽鱼花刀切法",
                zhHant: "鰈魚花刀切法"
            )
        ),
        // スルメイカ（輪切り2工程 + イカそうめん4工程）
        "ika-1": StepReferenceVideo(
            videoId: "S-rBztyRn4w",
            startSeconds: 30,
            channelName: "かえで家キッチン",
            title: LocalizedText(
                ja: "スルメイカの胴と足を引き抜く",
                en: "Pulling Squid Tentacles & Guts",
                zhHans: "抽拉鱿鱼内脏与软骨",
                zhHant: "抽拉魷魚內臟與軟骨"
            )
        ),
        "ika-2": StepReferenceVideo(
            videoId: "fo5UGg2R--0",
            startSeconds: 45,
            channelName: "きゃんTV",
            title: LocalizedText(
                ja: "スルメイカの目・くちばし除去と輪切り",
                en: "Squid Beak Removal & Ring Slicing",
                zhHans: "鱿鱼去嘴与切圈教学",
                zhHant: "魷魚去嘴與切圈教學"
            )
        ),
        "ika-sashimi-1": StepReferenceVideo(
            videoId: "S-rBztyRn4w",
            startSeconds: 30,
            channelName: "かえで家キッチン",
            title: LocalizedText(
                ja: "スルメイカの下処理（エンペラ・軟骨）",
                en: "Squid Fin & Cartilage Removal",
                zhHans: "鱿鱼去鳍与软骨",
                zhHant: "魷魚去鰭與軟骨"
            )
        ),
        "ika-sashimi-2": StepReferenceVideo(
            videoId: "S-rBztyRn4w",
            startSeconds: 140,
            channelName: "かえで家キッチン",
            title: LocalizedText(
                ja: "スルメイカの皮むき",
                en: "Peeling Squid Skin Cleanly",
                zhHans: "鱿鱼剥皮技巧",
                zhHant: "魷魚剝皮技巧"
            )
        ),
        "ika-sashimi-3": StepReferenceVideo(
            videoId: "S-rBztyRn4w",
            startSeconds: 240,
            channelName: "かえで家キッチン",
            title: LocalizedText(
                ja: "格子切れ目と安全チェック",
                en: "Squid Lattice Scoring & Check",
                zhHans: "鱿鱼表面网格划刀",
                zhHant: "魷魚表面網格劃刀"
            )
        ),
        "ika-sashimi-4": StepReferenceVideo(
            videoId: "S-rBztyRn4w",
            startSeconds: 290,
            channelName: "かえで家キッチン",
            title: LocalizedText(
                ja: "イカそうめんの細切り",
                en: "Slicing Squid into Ika-Somen Strips",
                zhHans: "鱿鱼细切刺身（鱿鱼素面）",
                zhHant: "魷魚細切刺身（魷魚素麵）"
            )
        ),
        // サケ・サーモン（全7工程：1匹丸ごと〜切り身応用）
        "salmon-scale": StepReferenceVideo(
            videoId: "TQ40NfhnbTY",
            startSeconds: 10,
            channelName: "YouTube「さばけるチャンネル」",
            title: LocalizedText(
                ja: "鮭のウロコ取り（包丁の背・刃先）",
                en: "Scaling Whole Salmon Cleanly",
                zhHans: "整条鲑鱼刮鳞教学",
                zhHant: "整條鮭魚刮鱗教學"
            )
        ),
        "salmon-headgut": StepReferenceVideo(
            videoId: "TQ40NfhnbTY",
            startSeconds: 53,
            channelName: "YouTube「さばけるチャンネル」",
            title: LocalizedText(
                ja: "鮭の頭落とし・内臓と血合い処理",
                en: "Removing Salmon Head, Guts & Bloodline",
                zhHans: "鲑鱼去头去内脏与血合",
                zhHant: "鮭魚去頭去內臟與血合"
            )
        ),
        "salmon-fillet": StepReferenceVideo(
            videoId: "TQ40NfhnbTY",
            startSeconds: 96,
            channelName: "YouTube「さばけるチャンネル」",
            title: LocalizedText(
                ja: "鮭の三枚おろし",
                en: "3-Piece Filleting Whole Salmon",
                zhHans: "鲑鱼三片切教学",
                zhHant: "鮭魚三片切教學"
            )
        ),
        "salmon-1": StepReferenceVideo(
            videoId: "TQ40NfhnbTY",
            startSeconds: 247,
            channelName: "YouTube「さばけるチャンネル」",
            title: LocalizedText(
                ja: "鮭の小骨（血合い骨）の抜き方",
                en: "Removing Salmon Pin Bones",
                zhHans: "三文鱼拔小刺技巧",
                zhHant: "鮭魚拔小刺技巧"
            )
        ),
        "salmon-2": StepReferenceVideo(
            videoId: "IISr46GMptE",
            startSeconds: 3,
            channelName: "セイゴ水産 Seigo Fisheries",
            title: LocalizedText(
                ja: "失敗しないサーモンの皮引き",
                en: "Skinning Salmon Fillet Cleanly",
                zhHans: "三文鱼剥皮教学",
                zhHant: "鮭魚剝皮教學"
            )
        ),
        // ブリ（全工程：1匹丸ごと〜霜降り・刺身）
        "buri-headgut": StepReferenceVideo(
            videoId: "gc4r0drDvVI",
            startSeconds: 46,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(
                ja: "ブリ・ハマチの頭・エラ・内臓処理",
                en: "Yellowtail Head, Gill & Gut Removal",
                zhHans: "鰤鱼去头去鳃去内脏",
                zhHant: "鰤魚去頭去鰓去內臟"
            )
        ),
        "buri-fillet": StepReferenceVideo(
            videoId: "gc4r0drDvVI",
            startSeconds: 210,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(
                ja: "ブリ・ハマチの三枚おろし",
                en: "3-Piece Filleting Yellowtail",
                zhHans: "鰤鱼三片切教学",
                zhHant: "鰤魚三片切教學"
            )
        ),
        "buri-bones": StepReferenceVideo(
            videoId: "gc4r0drDvVI",
            startSeconds: 410,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(
                ja: "ブリの腹骨すきと血合い骨抜き",
                en: "Trimming Yellowtail Ribs & Pin Bones",
                zhHans: "鰤鱼去腹骨与拔刺",
                zhHant: "鰤魚去腹骨與拔刺"
            )
        ),
        "buri-1": StepReferenceVideo(
            videoId: "3zLZIFaCFDA",
            startSeconds: 65,
            channelName: "パパの手料理",
            title: LocalizedText(
                ja: "ブリの塩振り・臭み取り",
                en: "Salting Yellowtail to Remove Odor",
                zhHans: "鰤鱼抹盐去腥",
                zhHant: "鰤魚抹鹽去腥"
            )
        ),
        "buri-2": StepReferenceVideo(
            videoId: "3zLZIFaCFDA",
            startSeconds: 115,
            channelName: "パパの手料理",
            title: LocalizedText(
                ja: "ブリの霜降り・冷水洗い",
                en: "Yellowtail Shimofuri Blanching",
                zhHans: "鰤鱼烫霜冰洗",
                zhHant: "鰤魚燙霜冰洗"
            )
        ),
        "buri-sashimi-1": StepReferenceVideo(
            videoId: "a9mSngDYwus",
            startSeconds: 32,
            channelName: "ろいひークッキング",
            title: LocalizedText(
                ja: "ブリの刺身の切り方（平造り・引き切り）",
                en: "Slicing Yellowtail Sashimi",
                zhHans: "鰤鱼刺身切法",
                zhHant: "鰤魚刺身切法"
            )
        ),
        // カツオ（1工程）
        "katsuo-1": StepReferenceVideo(
            videoId: "balk4r24dqQ",
            startSeconds: 400,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(
                ja: "カツオのたたき（皮目を強火で焼く）",
                en: "Searing Bonito Skin (Katsuo Tataki)",
                zhHans: "炙烤鲣鱼皮（稻草烧风）",
                zhHant: "炙烤鰹魚皮（稻草燒風）"
            )
        ),
        // ホッケ（1工程）
        "hokke-1": StepReferenceVideo(
            videoId: "Eorc5vmsVVk",
            startSeconds: 728,
            channelName: "Minoと釣り暮らし",
            title: LocalizedText(
                ja: "ホッケの背開き",
                en: "Butterflying Atka Mackerel from the Back",
                zhHans: "远东多线鱼背开教学",
                zhHant: "遠東多線魚背開教學"
            )
        ),
        // タラ（1工程）
        "tara-1": StepReferenceVideo(
            videoId: "gFDtkjREhlc",
            startSeconds: 78,
            channelName: "今日から俺が台所の主役!",
            title: LocalizedText(
                ja: "タラの切り身の振り塩・臭み抜き",
                en: "Salting Cod Fillets to Remove Moisture & Odor",
                zhHans: "鳕鱼抹盐去腥排水",
                zhHant: "鱈魚抹鹽去腥排水"
            )
        ),
        // キンメダイ（1工程）
        "kinme-1": StepReferenceVideo(
            videoId: "a6zVDQhjWgg",
            startSeconds: 60,
            channelName: "今日から俺が台所の主役!",
            title: LocalizedText(
                ja: "金目鯛のウロコ取り・内臓除去・飾り包丁",
                en: "Alfonsino Prep & Decorative Scoring",
                zhHans: "金目鲷去鳞内脏与花刀",
                zhHant: "金目鯛去鱗內臟與花刀"
            )
        ),
        // タチウオ（1工程）
        "tachi-1": StepReferenceVideo(
            videoId: "GcF-yPS60x4",
            startSeconds: 110,
            channelName: "今日ものんびり魚さばき",
            title: LocalizedText(
                ja: "タチウオの頭落とし・内臓取り",
                en: "Removing Beltfish Head & Guts",
                zhHans: "带鱼去头与去除内脏",
                zhHant: "白帶魚去頭與去除內臟"
            )
        ),
        // カワハギ（1工程）
        "kawa-1": StepReferenceVideo(
            videoId: "8rAJwPGfKec",
            startSeconds: 107,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(
                ja: "カワハギの皮むき（手むき）",
                en: "Peeling Filefish Skin Cleanly",
                zhHans: "剥皮鱼剥皮教学",
                zhHant: "剝皮魚剝皮教學"
            )
        ),
        // カサゴ（1工程）
        "kasago-1": StepReferenceVideo(
            videoId: "KBoEazvsMWk",
            startSeconds: 10,
            channelName: "釣具のイシグロ",
            title: LocalizedText(
                ja: "カサゴの危険な背ビレ・トゲ切り",
                en: "Trimming Sharp Rockfish Spines",
                zhHans: "剪除笠子鱼尖刺安全处理",
                zhHant: "剪除石狗公尖刺安全處理"
            )
        ),
        // マダコ（1工程）
        "tako-1": StepReferenceVideo(
            videoId: "nYvlzNdhXCA",
            startSeconds: 3,
            channelName: "タコの下処理教室",
            title: LocalizedText(
                ja: "マダコの粗塩もみ洗い（ヌメリ取り）",
                en: "Octopus Coarse Salt-Scrub",
                zhHans: "章鱼粗盐揉洗去黏液",
                zhHant: "章魚粗鹽揉洗去黏液"
            )
        ),
        // エビ（2工程）
        "shrimp-1": StepReferenceVideo(
            videoId: "JN3uLg1vnFo",
            startSeconds: 87,
            channelName: "Eiji / 料理ノート",
            title: LocalizedText(
                ja: "エビの背ワタ取り（包丁）と塩洗い",
                en: "Knife Deveining & Salt-Washing Shrimp",
                zhHans: "用刀挑虾线与盐洗",
                zhHant: "用刀挑蝦線與鹽洗"
            )
        ),
        "shrimp-2": StepReferenceVideo(
            videoId: "JN3uLg1vnFo",
            startSeconds: 162,
            channelName: "Eiji / 料理ノート",
            title: LocalizedText(
                ja: "エビの腹切り・まっすぐ伸ばす方法",
                en: "Scoring Shrimp Belly to Straighten",
                zhHans: "虾腹划刀拉直技巧",
                zhHant: "蝦腹劃刀拉直技巧"
            )
        ),
        // シロギス（2工程）
        "kisu-1": StepReferenceVideo(
            videoId: "GzjOxxOjmNk",
            startSeconds: 20,
            channelName: "パール岡田たもつTV",
            title: LocalizedText(
                ja: "キスのウロコ取り",
                en: "Whiting Scaling",
                zhHans: "沙梭鱼去鳞",
                zhHant: "沙鮻魚去鱗"
            )
        ),
        "kisu-2": StepReferenceVideo(
            videoId: "Dvrv_F4YTQU",
            startSeconds: 45,
            channelName: "自宅居酒屋 勇士（yuji）",
            title: LocalizedText(
                ja: "キスの天ぷら用・背開き",
                en: "Whiting Back-Opening for Tempura",
                zhHans: "沙梭鱼天妇罗背开",
                zhHant: "沙鮻魚天婦羅背開"
            )
        ),
        // ハゼ（2工程）
        "haze-1": StepReferenceVideo(
            videoId: "qWBsxCy1dns",
            startSeconds: 30,
            channelName: "恵比寿「元吉」の天ぷら教室",
            title: LocalizedText(
                ja: "ハゼの塩洗い・ウロコとヌメリ取り",
                en: "Goby Salt Wash & Scaling",
                zhHans: "虾虎鱼盐洗去黏液鱼鳞",
                zhHant: "蝦虎魚鹽洗去黏液魚鱗"
            )
        ),
        "haze-2": StepReferenceVideo(
            videoId: "Y1hEDgXIMDs",
            startSeconds: 45,
            channelName: "外来魚食べ太郎",
            title: LocalizedText(
                ja: "ハゼの頭・内臓処理と背開き",
                en: "Goby Head/Guts & Butterfly Opening",
                zhHans: "虾虎鱼去头内脏与背开",
                zhHant: "蝦虎魚去頭內臟與背開"
            )
        ),
        // アジフライ追加工程（6工程対応）
        "aji-fry-scale": StepReferenceVideo(
            videoId: "1wAh4Nbhtiw",
            startSeconds: 10,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "アジのウロコ取り（包丁の背）", en: "Horse Mackerel Scaling", zhHans: "竹荚鱼刮鳞", zhHant: "竹筴魚刮鱗")
        ),
        "aji-fry-zeigo": StepReferenceVideo(
            videoId: "1wAh4Nbhtiw",
            startSeconds: 35,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "アジのゼイゴ（硬いトゲ）削ぎ", en: "Trimming Horse Mackerel Zeigo", zhHans: "削去竹荚鱼棱鳞", zhHant: "削去竹筴魚稜鱗")
        ),
        "aji-fry-backbone": StepReferenceVideo(
            videoId: "1wAh4Nbhtiw",
            startSeconds: 180,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "背開きの反対側・中骨外し", en: "Removing Spine in Butterfly Cut", zhHans: "背开去除主骨", zhHant: "背開去除主骨")
        ),
        // アジなめろう追加工程（6工程対応）
        "aji-namero-scale": StepReferenceVideo(
            videoId: "Dgw0aQb5bIM",
            startSeconds: 49,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "なめろう用アジのウロコ取り", en: "Scaling Aji for Namero", zhHans: "生鱼泥竹荚鱼刮鳞", zhHant: "生魚泥竹筴魚刮鱗")
        ),
        "aji-namero-zeigo": StepReferenceVideo(
            videoId: "Dgw0aQb5bIM",
            startSeconds: 75,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "なめろう用アジのゼイゴ削ぎ", en: "Trimming Zeigo for Namero", zhHans: "生鱼泥竹荚鱼去棱鳞", zhHant: "生魚泥竹筴魚去稜鱗")
        ),
        "aji-namero-headgut": StepReferenceVideo(
            videoId: "Dgw0aQb5bIM",
            startSeconds: 105,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "頭と内臓の除去・水洗い", en: "Head & Gut Removal for Namero", zhHans: "去头去内脏洗净", zhHant: "去頭去內臟洗淨")
        ),
        "aji-namero-skin": StepReferenceVideo(
            videoId: "Dgw0aQb5bIM",
            startSeconds: 233,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "アジの皮むきと小骨取り", en: "Skinning & Pin-Bone Removal", zhHans: "剥皮与拔除小刺", zhHant: "剝皮與拔除小刺")
        ),
        // イワシ追加工程
        "iwashi-4": StepReferenceVideo(
            videoId: "ncgk5t5o5Pk",
            startSeconds: 595,
            channelName: "料理人設楽の料理道場",
            title: LocalizedText(ja: "イワシ手開き・腹骨と仕上げ", en: "Trimming Belly Ribs & Finishing Sardine", zhHans: "修剪沙丁鱼腹骨与收尾", zhHant: "修剪沙丁魚腹骨與收尾")
        ),
        // サバ追加工程
        "saba-scale": StepReferenceVideo(
            videoId: "d745Y7zrewI",
            startSeconds: 15,
            channelName: "N.D.Kitchen Basic",
            title: LocalizedText(ja: "サバのヌメリと小ウロコ取り", en: "Mackerel Slime & Fine Scale Prep", zhHans: "青花鱼去黏液与细鳞", zhHant: "鯖魚去黏液與細鱗")
        ),
        "saba-bone": StepReferenceVideo(
            videoId: "X4ZAwRrWROI",
            startSeconds: 180,
            channelName: "魚料理教室 Fresh Kitchen",
            title: LocalizedText(ja: "サバの腹骨と血合い骨取り", en: "Mackerel Rib & Pin-Bone Removal", zhHans: "青花鱼去腹骨与拔刺", zhHant: "鯖魚去腹骨與拔刺")
        ),
        // サンマ追加工程
        "sanma-fillet": StepReferenceVideo(
            videoId: "MNLeDcTTAnM",
            startSeconds: 353,
            channelName: "ゆうみ丸yumimaru",
            title: LocalizedText(ja: "サンマの三枚おろし", en: "Pacific Saury 3-Piece Filleting", zhHans: "秋刀鱼三片切", zhHant: "秋刀魚三片切")
        ),
        "sanma-bone": StepReferenceVideo(
            videoId: "MNLeDcTTAnM",
            startSeconds: 664,
            channelName: "ゆうみ丸yumimaru",
            title: LocalizedText(ja: "サンマの腹骨・小骨抜き", en: "Pacific Saury Pin-Bone Removal", zhHans: "秋刀鱼去腹骨与小刺", zhHant: "秋刀魚去腹骨與小刺")
        ),
        "sanma-cut": StepReferenceVideo(
            videoId: "MNLeDcTTAnM",
            startSeconds: 899,
            channelName: "ゆうみ丸yumimaru",
            title: LocalizedText(ja: "サンマの飾り包丁と切り分け", en: "Scoring & Cutting Saury for Grilling", zhHans: "秋刀鱼划花刀与切段", zhHant: "秋刀魚劃花刀與切段")
        ),
        // マダイ追加工程
        "madai-head": StepReferenceVideo(
            videoId: "6MOOw4J3ysg",
            startSeconds: 19,
            channelName: "あばうとキッチン料理のヒント",
            title: LocalizedText(ja: "マダイの頭落とし（タスキ掛け）", en: "Removing Sea Bream Head", zhHans: "真鲷斜切去头", zhHant: "真鯛斜切去頭")
        ),
        "madai-bone": StepReferenceVideo(
            videoId: "y6pkwkXOmhI",
            startSeconds: 285,
            channelName: "板前キッチン / ITAMAE KITCHEN【料理 レシピ】",
            title: LocalizedText(ja: "マダイの腹骨すきと血合い骨抜き", en: "Trimming Sea Bream Ribs & Pin Bones", zhHans: "真鲷去腹骨与拔刺", zhHant: "真鯛去腹骨與拔刺")
        ),
        "madai-skin": StepReferenceVideo(
            videoId: "czaKfJAQnyg",
            startSeconds: 118,
            channelName: "あばうとキッチン料理のヒント",
            title: LocalizedText(ja: "マダイの皮引き・刺身用仕上げ", en: "Skinning Sea Bream Fillet", zhHans: "真鲷剥皮整修", zhHant: "真鯛剝皮整修")
        ),
        // カレイ追加工程
        "karei-cut": StepReferenceVideo(
            videoId: "Ka31MWaLtGw",
            startSeconds: 78,
            channelName: "おととチャンネル",
            title: LocalizedText(ja: "カレイの煮付け用 筒切り・切り分け", en: "Portioning Flounder for Simmering", zhHans: "鲽鱼红烧切段", zhHant: "鰈魚紅燒切段")
        ),
        "karei-blanch": StepReferenceVideo(
            videoId: "hxwNc-nj1zk",
            startSeconds: 120,
            channelName: "そるてぃぼんぼん",
            title: LocalizedText(ja: "カレイの熱湯霜降り下処理", en: "Blanching Flounder Before Simmering", zhHans: "鲽鱼红烧前沸水焯烫", zhHant: "鰈魚紅燒前沸水汆燙")
        ),
        "karei-karaage-clean": StepReferenceVideo(
            videoId: "eiUwXtxeugQ",
            startSeconds: 5,
            channelName: "coco fisherman's wife",
            title: LocalizedText(ja: "小ぶりカレイのヌメリ・内臓処理", en: "Cleaning Small Flounder for Karaage", zhHans: "炸小鲽鱼去黏液内脏", zhHant: "炸小鰈魚去黏液內臟")
        ),
        "karei-karaage-fins": StepReferenceVideo(
            videoId: "eiUwXtxeugQ",
            startSeconds: 63,
            channelName: "coco fisherman's wife",
            title: LocalizedText(ja: "カレイのエンガワ・ヒレ先と切れ目入れ", en: "Trimming Fins & Scoring Flounder", zhHans: "修剪鱼鳍并划花刀", zhHant: "修剪魚鰭並劃花刀")
        ),
        "karei-karaage-dry": StepReferenceVideo(
            videoId: "eiUwXtxeugQ",
            startSeconds: 78,
            channelName: "coco fisherman's wife",
            title: LocalizedText(ja: "カレイの水気拭きと片栗粉まぶし", en: "Patting Dry & Dusting Flounder with Starch", zhHans: "擦干水分并裹淀粉", zhHant: "擦乾水分並裹太白粉")
        ),
        "karei-5-clean": StepReferenceVideo(
            videoId: "a2B0eS3vZ7k",
            startSeconds: 12,
            channelName: "海釣天ノースケープ",
            title: LocalizedText(ja: "カレイのウロコ取り・頭と内臓除去", en: "Scaling & Gutting Flounder for 5-Piece Fillet", zhHans: "鲽鱼去鳞去头内脏", zhHant: "鰈魚去鱗去頭內臟")
        ),
        "karei-5-fillet": StepReferenceVideo(
            videoId: "a2B0eS3vZ7k",
            startSeconds: 94,
            channelName: "海釣天ノースケープ",
            title: LocalizedText(ja: "カレイの5枚おろし（表側2枚）", en: "5-Piece Filleting Flounder (Top Side)", zhHans: "鲽鱼五片切（正面2片）", zhHant: "鰈魚五片切（正面2片）")
        ),
        "karei-5-flip": StepReferenceVideo(
            videoId: "a2B0eS3vZ7k",
            startSeconds: 176,
            channelName: "海釣天ノースケープ",
            title: LocalizedText(ja: "カレイの裏面おろし（残り2枚）", en: "5-Piece Filleting Flounder (Back Side)", zhHans: "鲽鱼五片切（背面2片）", zhHant: "鰈魚五片切（背面2片）")
        ),
        "karei-5-skin": StepReferenceVideo(
            videoId: "fAMDfgR8gxA",
            startSeconds: 995,
            channelName: "銀座渡利",
            title: LocalizedText(ja: "カレイの皮引き（ムニエル仕上げ）", en: "Skinning Flounder Fillets for Meunière", zhHans: "鲽鱼去皮备好香煎", zhHant: "鰈魚去皮備好香煎")
        ),
        // スルメイカ追加工程
        "ika-rings-wash": StepReferenceVideo(
            videoId: "S-rBztyRn4w",
            startSeconds: 110,
            channelName: "かえで家キッチン",
            title: LocalizedText(ja: "イカ胴内の水洗いと水気拭き", en: "Rinsing & Drying Squid Mantle", zhHans: "清洗鱿鱼筒并擦干", zhHant: "清洗魷魚筒並擦乾")
        ),
        "ika-rings-cut": StepReferenceVideo(
            videoId: "fo5UGg2R--0",
            startSeconds: 180,
            channelName: "きゃんTV",
            title: LocalizedText(ja: "イカの輪切りとゲソ切り分け", en: "Slicing Squid Rings & Tentacles", zhHans: "鱿鱼切圈与触须切段", zhHant: "魷魚切圈與觸鬚切段")
        ),
        // サケ追加工程
        "salmon-salt": StepReferenceVideo(
            videoId: "dgjXMDm8Mmo",
            startSeconds: 15,
            channelName: "サーモン博士",
            title: LocalizedText(ja: "サケの切り分けと振り塩水抜き", en: "Portioning & Salting Salmon", zhHans: "鲑鱼切块与撒盐去水", zhHant: "鮭魚切塊與撒鹽去水")
        ),
        "salmon-ribs": StepReferenceVideo(
            videoId: "TQ40NfhnbTY",
            startSeconds: 189,
            channelName: "YouTube「さばけるチャンネル」",
            title: LocalizedText(ja: "サケの腹骨とヒレ元のすき取り", en: "Trimming Salmon Belly Ribs", zhHans: "鲑鱼薄片去腹骨", zhHant: "鮭魚薄片去腹骨")
        ),
        // ブリ追加工程
        "buri-scale": StepReferenceVideo(
            videoId: "gc4r0drDvVI",
            startSeconds: 13,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "ブリ・ハマチのウロコ取り", en: "Yellowtail Scaling", zhHans: "鰤鱼去鳞教学", zhHant: "鰤魚去鱗教學")
        ),
        "buri-saku": StepReferenceVideo(
            videoId: "Yrxv8D1kSFY",
            startSeconds: 103,
            channelName: "株式会社エブリイ 公式チャンネル",
            title: LocalizedText(ja: "ぶりを背と腹の柵に分け、切り身にする", en: "Splitting Yellowtail into Loins & Fillets", zhHans: "鰤鱼分背腹鱼柳并切块", zhHant: "鰤魚分背腹魚柳並切塊")
        ),
        "buri-cut": StepReferenceVideo(
            videoId: "3zLZIFaCFDA",
            startSeconds: 155,
            channelName: "パパの手料理",
            title: LocalizedText(ja: "ブリの切り分けとアラ割り", en: "Portioning Yellowtail Fillets & Bones", zhHans: "鰤鱼切块与鱼骨切分", zhHant: "鰤魚切塊與魚骨切分")
        ),
        "buri-sashimi-trim": StepReferenceVideo(
            videoId: "gc4r0drDvVI",
            startSeconds: 410,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "ブリ柵の血合い・小骨トリミング", en: "Trimming Yellowtail Loin Bloodline", zhHans: "鰤鱼柳修去血合与小刺", zhHant: "鰤魚柳修去血合與小刺")
        ),
        "buri-sashimi-plate": StepReferenceVideo(
            videoId: "a9mSngDYwus",
            startSeconds: 64,
            channelName: "ろいひークッキング",
            title: LocalizedText(ja: "ブリ刺身の美しい盛り付け", en: "Plating Yellowtail Sashimi", zhHans: "鰤鱼刺身摆盘", zhHant: "鰤魚生魚片擺盤")
        ),
        // カツオ追加工程
        "katsuo-headgut": StepReferenceVideo(
            videoId: "balk4r24dqQ",
            startSeconds: 30,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "カツオの頭落としと腹・内臓洗い", en: "Removing Bonito Head & Guts", zhHans: "鲣鱼去头与清洗内脏", zhHant: "鰹魚去頭與清洗內臟")
        ),
        "katsuo-fillet": StepReferenceVideo(
            videoId: "balk4r24dqQ",
            startSeconds: 130,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "カツオの三枚おろし", en: "Bonito 3-Piece Filleting", zhHans: "鲣鱼三片切", zhHant: "鰹魚三片切")
        ),
        "katsuo-loin": StepReferenceVideo(
            videoId: "balk4r24dqQ",
            startSeconds: 254,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "カツオの腹骨・血合い骨と柵取り", en: "Trimming Bonito Ribs & Quartering Loins", zhHans: "鲣鱼去腹骨与分切鱼柳", zhHant: "鰹魚去腹骨與分切魚柳")
        ),
        "katsuo-dry": StepReferenceVideo(
            videoId: "balk4r24dqQ",
            startSeconds: 359,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "カツオ柵の水気拭きと振り塩", en: "Drying & Salting Bonito Loin", zhHans: "鲣鱼柳吸干水分并撒盐", zhHant: "鰹魚柳吸乾水分並撒鹽")
        ),
        "katsuo-slice": StepReferenceVideo(
            videoId: "balk4r24dqQ",
            startSeconds: 437,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "カツオたたきの厚切り引き切り", en: "Thick-Slicing Seared Bonito", zhHans: "炙烤鲣鱼厚切拉刀", zhHant: "炙燒鰹魚厚切拉刀")
        ),
        "katsuo-finish": StepReferenceVideo(
            videoId: "kFM2RXvyU8Y",
            startSeconds: 187,
            channelName: "愛南ぎょレンジャーちゃんねる",
            title: LocalizedText(ja: "カツオたたき薬味乗せと馴染ませ", en: "Finishing Katsuo Tataki with Aromatics", zhHans: "鲣鱼铺佐料轻拍入味", zhHant: "鰹魚鋪佐料輕拍入味")
        ),
        // ホッケ追加工程
        "hokke-scale": StepReferenceVideo(
            videoId: "VQheQL0HHSA",
            startSeconds: 40,
            channelName: "こぶしの板さん",
            title: LocalizedText(ja: "ホッケの細かいウロコ取り", en: "Scraping Fine Scales on Hokke", zhHans: "花鱼刮除细密鱼鳞", zhHant: "花魚刮除細密魚鱗")
        ),
        "hokke-headgut": StepReferenceVideo(
            videoId: "Eorc5vmsVVk",
            startSeconds: 2555,
            channelName: "Minoと釣り暮らし",
            title: LocalizedText(ja: "ホッケの内臓・血合い洗い", en: "Gutting & Bloodline Cleaning for Hokke", zhHans: "花鱼清理内脏与血合", zhHant: "花魚清理內臟與血合")
        ),
        "hokke-salt": StepReferenceVideo(
            videoId: "VQheQL0HHSA",
            startSeconds: 900,
            channelName: "こぶしの板さん",
            title: LocalizedText(ja: "ホッケ開きの塩水・振り塩下味", en: "Salting & Drying Butterflied Hokke", zhHans: "背开花鱼撒盐静置擦干", zhHant: "背開花魚撒鹽靜置擦乾")
        ),
        "hokke-3-clean": StepReferenceVideo(
            videoId: "v9ibZL3oDJE",
            startSeconds: 24,
            channelName: "北海道ぎょれん",
            title: LocalizedText(ja: "ホッケのウロコ・頭・内臓下処理", en: "Scaling, Beheading & Gutting Hokke", zhHans: "花鱼去鳞去头内脏", zhHant: "花魚去鱗去頭內臟")
        ),
        "hokke-3-fillet": StepReferenceVideo(
            videoId: "v9ibZL3oDJE",
            startSeconds: 86,
            channelName: "北海道ぎょれん",
            title: LocalizedText(ja: "ホッケの三枚おろし", en: "Atka Mackerel 3-Piece Filleting", zhHans: "花鱼三片切", zhHant: "花魚三片切")
        ),
        "hokke-3-bones": StepReferenceVideo(
            videoId: "v9ibZL3oDJE",
            startSeconds: 126,
            channelName: "北海道ぎょれん",
            title: LocalizedText(ja: "ホッケの腹骨・小骨抜き", en: "Trimming Ribs & Pin Bones on Hokke", zhHans: "花鱼去腹骨与拔小刺", zhHant: "花魚去腹骨與拔小刺")
        ),
        "hokke-3-prep": StepReferenceVideo(
            videoId: "v9ibZL3oDJE",
            startSeconds: 148,
            channelName: "北海道ぎょれん",
            title: LocalizedText(ja: "ホッケ切り身の水気拭きと粉付け", en: "Drying & Dusting Hokke Fillets", zhHans: "花鱼柳擦干拍粉备煎", zhHant: "花魚柳擦乾拍粉備煎")
        ),
        // タラ追加工程
        "tara-scale": StepReferenceVideo(
            videoId: "bOf7813plWY",
            startSeconds: 15,
            channelName: "YouTube「さばけるチャンネル」",
            title: LocalizedText(ja: "マダラのウロコ・ヌメリ取り", en: "Scaling & Cleaning Fresh Cod", zhHans: "真鳕鱼刮鳞去黏液", zhHant: "真鱈魚刮鱗去黏液")
        ),
        "tara-headgut": StepReferenceVideo(
            videoId: "LQyVwc2ZQF8",
            startSeconds: 60,
            channelName: "さかなサバケル",
            title: LocalizedText(ja: "マダラの腹開き・白子取り分けと頭落とし", en: "Gutting Cod, Saving Milt & Beheading", zhHans: "真鳕鱼开腹取鱼白与去头", zhHant: "真鱈魚開腹取魚白與去頭")
        ),
        "tara-fillet": StepReferenceVideo(
            videoId: "bOf7813plWY",
            startSeconds: 135,
            channelName: "YouTube「さばけるチャンネル」",
            title: LocalizedText(ja: "マダラの三枚おろし", en: "Pacific Cod 3-Piece Filleting", zhHans: "真鳕鱼三片切", zhHant: "真鱈魚三片切")
        ),
        "tara-bone": StepReferenceVideo(
            videoId: "bOf7813plWY",
            startSeconds: 235,
            channelName: "YouTube「さばけるチャンネル」",
            title: LocalizedText(ja: "タラの腹骨と小骨抜き", en: "Removing Cod Ribs & Pin Bones", zhHans: "鳕鱼去腹骨与拔小刺", zhHant: "鱈魚去腹骨與拔小刺")
        ),
        "tara-cut": StepReferenceVideo(
            videoId: "oAxt-APVLKU",
            startSeconds: 368,
            channelName: "魚猫助チャンネル",
            title: LocalizedText(ja: "タラのそぎ切り・一口大カット", en: "Bias-Slicing Cod Into Portions", zhHans: "鳕鱼斜片切适口块", zhHant: "鱈魚斜片切適口塊")
        ),
        "tara-blanch": StepReferenceVideo(
            videoId: "gFDtkjREhlc",
            startSeconds: 198,
            channelName: "今日から俺が台所の主役!",
            title: LocalizedText(ja: "タラの熱湯霜降り・粉付け", en: "Blanching or Flouring Cod", zhHans: "鳕鱼焯水去腥或拍粉", zhHant: "鱈魚汆燙去腥或拍粉")
        ),
        // キンメダイ追加工程
        "kinme-gut": StepReferenceVideo(
            videoId: "a6zVDQhjWgg",
            startSeconds: 237,
            channelName: "今日から俺が台所の主役!",
            title: LocalizedText(ja: "キンメダイのエラと内臓取り", en: "Removing Kinmedai Gills & Guts", zhHans: "金目鲷去鳃去内脏", zhHant: "金目鯛去鰓去內臟")
        ),
        "kinme-score": StepReferenceVideo(
            videoId: "l1xPe4zNvHw",
            startSeconds: 175,
            channelName: "せり人ムタロー",
            title: LocalizedText(ja: "キンメダイの十字飾り包丁", en: "Scoring X-Cuts on Kinmedai", zhHans: "金目鲷划十字花刀", zhHant: "金目鯛劃十字花刀")
        ),
        "kinme-blanch": StepReferenceVideo(
            videoId: "ldHymWIX4wU",
            startSeconds: 40,
            channelName: "ろいひークッキング | 刺身と和食のコツ",
            title: LocalizedText(ja: "キンメダイの霜降り（熱湯→冷水洗い）", en: "Blanching & Cold-Rinsing Kinmedai", zhHans: "金目鲷烫霜与冷水洗净", zhHant: "金目鯛燙霜與冷水洗淨")
        ),
        // タチウオ追加工程（筒切り）
        "tachi-slime": StepReferenceVideo(
            videoId: "GcF-yPS60x4",
            startSeconds: 92,
            channelName: "今日ものんびり魚さばき",
            title: LocalizedText(ja: "タチウオの銀皮・ヌメリ取り洗い", en: "Washing Slime Off Hairtail", zhHans: "洗去带鱼表面黏液", zhHant: "洗去白帶魚表面黏液")
        ),
        "tachi-cut": StepReferenceVideo(
            videoId: "GcF-yPS60x4",
            startSeconds: 155,
            channelName: "今日ものんびり魚さばき",
            title: LocalizedText(ja: "タチウオの筒切りカット", en: "Cutting Hairtail Into Segments", zhHans: "带鱼切适口鱼段", zhHant: "白帶魚切適口魚段")
        ),
        "tachi-score": StepReferenceVideo(
            videoId: "GcF-yPS60x4",
            startSeconds: 175,
            channelName: "今日ものんびり魚さばき",
            title: LocalizedText(ja: "タチウオの飾り包丁", en: "Scoring Hairtail Segments", zhHans: "带鱼表面划花刀", zhHant: "白帶魚表面劃花刀")
        ),
        // タチウオ 刺身（三枚おろし）
        "tachi-sashimi-1": StepReferenceVideo(
            videoId: "CuzsZHOx5vY",
            startSeconds: 77,
            channelName: "今日ものんびり魚さばき",
            title: LocalizedText(ja: "タチウオの頭・内臓取り", en: "Removing Head & Guts", zhHans: "带鱼去头与内脏", zhHant: "白帶魚去頭與內臟")
        ),
        "tachi-sashimi-2": StepReferenceVideo(
            videoId: "CuzsZHOx5vY",
            startSeconds: 340,
            channelName: "今日ものんびり魚さばき",
            title: LocalizedText(ja: "タチウオの三枚おろし（刺身用）", en: "3-Piece Fillet for Sashimi", zhHans: "带鱼三片切（刺身用）", zhHant: "白帶魚三片切（生魚片用）")
        ),
        "tachi-sashimi-3": StepReferenceVideo(
            videoId: "CuzsZHOx5vY",
            startSeconds: 430,
            channelName: "今日ものんびり魚さばき",
            title: LocalizedText(ja: "タチウオの腹骨・皮引きと刺身切り", en: "Rib Trim, Skinning & Sashimi Slice", zhHans: "带鱼去腹骨剥皮与刺身切片", zhHant: "白帶魚去腹骨剝皮與生魚片切片")
        ),
        // イワシ 煮付け・なめろう
        "iwashi-simmer-1": StepReferenceVideo(
            videoId: "MirBAv3pblY",
            startSeconds: 39,
            channelName: "サバイバーばんちゃんねる",
            title: LocalizedText(ja: "イワシの頭落とし・内臓取り", en: "Removing Sardine Head & Guts", zhHans: "沙丁鱼去头去内脏", zhHant: "沙丁魚去頭去內臟")
        ),
        "iwashi-simmer-2": StepReferenceVideo(
            videoId: "MirBAv3pblY",
            startSeconds: 100,
            channelName: "サバイバーばんちゃんねる",
            title: LocalizedText(ja: "イワシの腹の中の水洗い", en: "Washing Sardine Belly Cavity", zhHans: "清洗沙丁鱼腹腔", zhHant: "清洗沙丁魚腹腔")
        ),
        "iwashi-namero-1": StepReferenceVideo(
            videoId: "DC8ycceruTU",
            startSeconds: 180,
            channelName: "まかないチャレンジ!",
            title: LocalizedText(ja: "イワシの手開きと皮むき", en: "Hand-Filleting & Peeling Sardine", zhHans: "沙丁鱼手开与剥皮", zhHant: "沙丁魚手開與剝皮")
        ),
        "iwashi-namero-2": StepReferenceVideo(
            videoId: "DC8ycceruTU",
            startSeconds: 580,
            channelName: "まかないチャレンジ!",
            title: LocalizedText(ja: "イワシのなめろう刻み・叩き", en: "Mincing Sardine Namero with Miso", zhHans: "沙丁鱼味噌剁泥", zhHant: "沙丁魚味噌剁泥")
        ),
        // 鮭（筋子・白子）
        "salmon-sujiko": StepReferenceVideo(
            videoId: "X3ViUNw8tIk",
            startSeconds: 120,
            channelName: "【公式】角上魚類チャンネル",
            title: LocalizedText(ja: "生筋子のほぐし方（いくら下処理）", en: "Separating Fresh Salmon Roe (Sujiko)", zhHans: "生筋子温水拆散鱼籽", zhHant: "生筋子溫水拆散魚卵")
        ),
        "salmon-shirako": StepReferenceVideo(
            videoId: "-2Abt4YaBa8",
            startSeconds: 120,
            channelName: "ぽちゃぽちゃチャッキー簡単cooking",
            title: LocalizedText(ja: "鮭白子の血合い・筋取りと湯通し", en: "Cleaning & Blanching Salmon Shirako", zhHans: "鲑鱼白子去血丝与焯水", zhHant: "鮭魚白子去血絲與汆燙")
        ),
        // カツオ（竜田揚げ・角煮）
        "katsuo-tatsuta-1": StepReferenceVideo(
            videoId: "INSi2vdrkj8",
            startSeconds: 8,
            channelName: "macaroni | マカロニ",
            title: LocalizedText(ja: "カツオの角切り・ぶつ切りカット", en: "Cubing Katsuo for Tatsuta-age / Simmer", zhHans: "鲣鱼切均匀见方鱼块", zhHant: "鰹魚切均勻見方魚塊")
        ),
        "katsuo-tatsuta-2": StepReferenceVideo(
            videoId: "INSi2vdrkj8",
            startSeconds: 25,
            channelName: "macaroni | マカロニ",
            title: LocalizedText(ja: "カツオの下味・衣付け準備", en: "Seasoning & Coating Katsuo Cubes", zhHans: "鲣鱼腌味与裹粉准备", zhHant: "鰹魚醃味與裹粉準備")
        ),
        // タラ（フライ・ムニエル・白子・真子・肝）
        "tara-fry-1": StepReferenceVideo(
            videoId: "bOf7813plWY",
            startSeconds: 235,
            channelName: "YouTube「さばけるチャンネル」",
            title: LocalizedText(ja: "タラの骨抜き・水抜き下処理", en: "Removing Cod Pin Bones & Draining", zhHans: "鳕鱼拔刺与去水处理", zhHant: "鱈魚拔刺與去水處理")
        ),
        "tara-fry-2": StepReferenceVideo(
            videoId: "oAxt-APVLKU",
            startSeconds: 368,
            channelName: "魚猫助チャンネル",
            title: LocalizedText(ja: "タラの切り分け・打ち粉準備", en: "Portioning & Flouring Cod", zhHans: "鳕鱼分块与拍粉准备", zhHant: "鱈魚分塊與拍粉準備")
        ),
        "tara-shirako": StepReferenceVideo(
            videoId: "H5pNUCxUsiU",
            startSeconds: 13,
            channelName: "Eiji / 料理ノート",
            title: LocalizedText(ja: "真鱈の白子（タチ）下処理・湯引き", en: "Cleaning & Blanching Cod Shirako", zhHans: "真鳕白子去筋洗净与焯水", zhHant: "真鱈白子去筋洗淨與汆燙")
        ),
        "tara-mako": StepReferenceVideo(
            videoId: "0qP54VckbHA",
            startSeconds: 30,
            channelName: "Gonta’s kitchen",
            title: LocalizedText(ja: "真鱈の真子（たらこ）カット・下処理", en: "Prepping & Slicing Cod Roe (Mako)", zhHans: "真鳕鱼籽切段与预处理", zhHant: "真鱈魚卵切段與前處理")
        ),
        "tara-kimo": StepReferenceVideo(
            videoId: "FlwcHu2jiXM",
            startSeconds: 90,
            channelName: "四季の味 悠膳〜料理人LIFE",
            title: LocalizedText(ja: "真鱈の肝の掃除と下処理", en: "Cleaning Cod Liver for Hot Pot", zhHans: "真鳕鱼肝清理与去腥", zhHant: "真鱈魚肝清理與去腥")
        ),
        // カワハギ追加工程
        "kawa-head": StepReferenceVideo(
            videoId: "8rAJwPGfKec",
            startSeconds: 10,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "カワハギの頭外しと肝取り出し", en: "Saving Filefish Liver Cleanly", zhHans: "剥皮鱼去头并取出鱼肝", zhHant: "剝皮魚去頭並取出魚肝")
        ),
        "kawa-gut": StepReferenceVideo(
            videoId: "8rAJwPGfKec",
            startSeconds: 77,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "カワハギの腹膜・血合い洗い", en: "Rinsing Filefish Belly Cavity", zhHans: "洗净剥皮鱼腹腔血合", zhHant: "洗淨剝皮魚腹腔血合")
        ),
        "kawa-cut": StepReferenceVideo(
            videoId: "8rAJwPGfKec",
            startSeconds: 140,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "カワハギのヒレ切りと切り分け・三枚おろし", en: "Trimming Fins & Portioning/Filleting Filefish", zhHans: "修剪鱼鳍并切段或三片切", zhHant: "修剪魚鰭並切段或三片切")
        ),
        // カサゴ追加工程
        "kasago-scale": StepReferenceVideo(
            videoId: "Ieu-1ndhPWw",
            startSeconds: 18,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "カサゴのウロコ取り", en: "Scaling Rockfish Carefully", zhHans: "仔细刮去石斑鱼鱼鳞", zhHant: "仔細刮去石狗公魚鱗")
        ),
        "kasago-gut": StepReferenceVideo(
            videoId: "Ieu-1ndhPWw",
            startSeconds: 34,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "カサゴのエラと内臓除去", en: "Removing Rockfish Gills & Guts", zhHans: "去除石斑鱼鳃与内脏", zhHant: "去除石狗公魚鰓與內臟")
        ),
        "kasago-score": StepReferenceVideo(
            videoId: "sgUw4Hnx-fg",
            startSeconds: 124,
            channelName: "寿司職人Yoshi",
            title: LocalizedText(ja: "カサゴの斜め飾り包丁", en: "Scoring Rockfish Before Cooking", zhHans: "石斑鱼划花刀", zhHant: "石狗公劃花刀")
        ),
        // マダコ追加工程
        "tako-gut": StepReferenceVideo(
            videoId: "ImeMEhlfxMo",
            startSeconds: 5,
            channelName: "さかなサバケル",
            title: LocalizedText(ja: "マダコの頭を裏返して内臓取り", en: "Inverting Octopus Mantle to Gut", zhHans: "翻转章鱼头取出内脏", zhHant: "翻轉章魚頭取出內臟")
        ),
        "tako-beak": StepReferenceVideo(
            videoId: "XMDxdZRDpJU",
            startSeconds: 15,
            channelName: "魚の捌き方図鑑",
            title: LocalizedText(ja: "マダコの目と口（カラストンビ）取り", en: "Removing Octopus Eyes & Hard Beak", zhHans: "去除章鱼双眼与硬嘴", zhHant: "去除章魚雙眼與硬嘴")
        ),
        "tako-boil-step": StepReferenceVideo(
            videoId: "XMDxdZRDpJU",
            startSeconds: 40,
            channelName: "魚の捌き方図鑑",
            title: LocalizedText(ja: "マダコの足先から3分茹で", en: "Boiling Octopus Legs for 3 Minutes", zhHans: "章鱼脚尖先入沸水煮3分钟", zhHant: "章魚腳尖先入沸水煮3分鐘")
        ),
        "tako-cut": StepReferenceVideo(
            videoId: "XMDxdZRDpJU",
            startSeconds: 55,
            channelName: "魚の捌き方図鑑",
            title: LocalizedText(ja: "茹でダコのそぎ切り（さざ波切り）", en: "Bias-Slicing Boiled Octopus", zhHans: "熟章鱼斜切薄片", zhHant: "熟章魚斜切薄片")
        ),
        // エビ追加工程
        "shrimp-head": StepReferenceVideo(
            videoId: "3n2ieehvDyk",
            startSeconds: 5,
            channelName: "クラシル",
            title: LocalizedText(ja: "有頭エビの頭外し", en: "Twisting Off Whole Shrimp Head", zhHans: "拧下带头虾虾头", zhHant: "擰下帶頭蝦蝦頭")
        ),
        "shrimp-peel": StepReferenceVideo(
            videoId: "JN3uLg1vnFo",
            startSeconds: 187,
            channelName: "Eiji / 料理ノート",
            title: LocalizedText(ja: "エビの尾先の剣先カットと水気しごき（包丁）", en: "Trimming Tail Spike & Scraping Water with Knife", zhHans: "用刀斜切尾尖并刮净水分", zhHant: "用刀斜切尾尖並刮淨水分")
        ),
        "shrimp-dry": StepReferenceVideo(
            videoId: "JN3uLg1vnFo",
            startSeconds: 111,
            channelName: "Eiji / 料理ノート",
            title: LocalizedText(ja: "エビの水気拭きと尾先仕上げ", en: "Drying Shrimp & Fanning Tail", zhHans: "擦干虾身水分并整修虾尾", zhHant: "擦乾蝦身水分並整修蝦尾")
        ),
        // シロギス追加工程
        "kisu-headgut": StepReferenceVideo(
            videoId: "GzjOxxOjmNk",
            startSeconds: 35,
            channelName: "パール岡田たもつTV",
            title: LocalizedText(ja: "シロギスの頭落としと内臓洗い", en: "Removing Whiting Head & Guts", zhHans: "沙梭鱼去头与洗净腹腔", zhHant: "沙鮻魚去頭與洗淨腹腔")
        ),
        "kisu-tail": StepReferenceVideo(
            videoId: "Dvrv_F4YTQU",
            startSeconds: 70,
            channelName: "自宅居酒屋 勇士（yuji）",
            title: LocalizedText(ja: "シロギスの水気拭きと尾先整え", en: "Drying Whiting & Trimming Tail", zhHans: "沙梭鱼擦干水分修剪鱼尾", zhHant: "沙鮻魚擦乾水分修剪魚尾")
        ),
        // ハゼ追加工程
        "haze-dry": StepReferenceVideo(
            videoId: "Y1hEDgXIMDs",
            startSeconds: 60,
            channelName: "外来魚食べ太郎",
            title: LocalizedText(ja: "ハゼの水気拭き（大きめは背開き）", en: "Drying Goby & Butterflying Large Ones", zhHans: "虾虎鱼擦干水分（大个头背开）", zhHant: "蝦虎魚擦乾水分（大個頭背開）")
        ),
        "haze-coat": StepReferenceVideo(
            videoId: "qWBsxCy1dns",
            startSeconds: 90,
            channelName: "恵比寿「元吉」の天ぷら教室",
            title: LocalizedText(ja: "ハゼの粉付けとカラッと揚げ", en: "Coating & Frying Crisp Goby", zhHans: "虾虎鱼裹粉酥炸", zhHant: "蝦虎魚裹粉酥炸")
        ),
        // メバル（煮付け・刺身）
        "mebaru-simmer-1": StepReferenceVideo(
            videoId: "KBoEazvsMWk",
            startSeconds: 10,
            channelName: "釣具のイシグロ",
            title: LocalizedText(ja: "根魚のトゲ先カットと安全処理", en: "Trimming Spines Safely on Rockfish", zhHans: "修剪海鱼硬刺与安全处理", zhHant: "修剪海魚硬刺與安全處理")
        ),
        "mebaru-simmer-2": StepReferenceVideo(
            videoId: "KBoEazvsMWk",
            startSeconds: 25,
            channelName: "釣具のイシグロ",
            title: LocalizedText(ja: "根魚のウロコ取り", en: "Scaling Rockfish Cleanly", zhHans: "刮净鱼鳞", zhHant: "刮淨魚鱗")
        ),
        "mebaru-simmer-3": StepReferenceVideo(
            videoId: "KBoEazvsMWk",
            startSeconds: 50,
            channelName: "釣具のイシグロ",
            title: LocalizedText(ja: "エラ・内臓のツボ抜きと水洗い", en: "Removing Gills/Guts & Rinsing", zhHans: "去鳃净膛与清洗", zhHant: "去鰓淨膛與清洗")
        ),
        "mebaru-sashimi-1": StepReferenceVideo(
            videoId: "eQigTOQeSeI",
            startSeconds: 25,
            channelName: "板さんの料理塾",
            title: LocalizedText(ja: "ウロコ取り・頭落とし・腹開き", en: "Scaling, Beheading & Gutting", zhHans: "刮鳞去头与清理内脏", zhHant: "刮鱗去頭與清理內臟")
        ),
        "mebaru-sashimi-2": StepReferenceVideo(
            videoId: "6MOOw4J3ysg",
            startSeconds: 204,
            channelName: "あばうとキッチン料理のヒント",
            title: LocalizedText(ja: "白身魚の三枚おろし", en: "3-Piece Filleting for White Fish", zhHans: "白肉鱼三片切法", zhHant: "白肉魚三片切法")
        ),
        "mebaru-sashimi-3": StepReferenceVideo(
            videoId: "6MOOw4J3ysg",
            startSeconds: 300,
            channelName: "あばうとキッチン料理のヒント",
            title: LocalizedText(ja: "腹骨すきと皮引き・薄造り", en: "Rib Trimming, Skinning & Slicing", zhHans: "去腹刺、去皮与切片", zhHant: "去腹刺、去皮與切片")
        ),
        // イサキ（塩焼き・刺身）
        "isaki-grill-1": StepReferenceVideo(
            videoId: "eQigTOQeSeI",
            startSeconds: 25,
            channelName: "板さんの料理塾",
            title: LocalizedText(ja: "硬いウロコの丁寧な落とし方", en: "Thorough Scaling Around Fins", zhHans: "彻底刮净鱼鳞", zhHant: "徹底刮淨魚鱗")
        ),
        "isaki-grill-2": StepReferenceVideo(
            videoId: "KBoEazvsMWk",
            startSeconds: 50,
            channelName: "釣具のイシグロ",
            title: LocalizedText(ja: "塩焼き用の腹開きと血合い洗い", en: "Gutting & Bloodline Wash for Grilling", zhHans: "盐烤用剖腹净膛与洗血合", zhHant: "鹽烤用剖腹淨膛與洗血合")
        ),
        "isaki-sashimi-1": StepReferenceVideo(
            videoId: "NesptHKFbz8",
            startSeconds: 5,
            channelName: "kufura",
            title: LocalizedText(ja: "ウロコ取りと頭・内臓処理", en: "Scaling, Beheading & Gutting", zhHans: "刮鳞去头与净膛", zhHant: "刮鱗去頭與淨膛")
        ),
        "isaki-sashimi-2": StepReferenceVideo(
            videoId: "NesptHKFbz8",
            startSeconds: 152,
            channelName: "kufura",
            title: LocalizedText(ja: "中骨に沿った三枚おろし", en: "3-Piece Fillet Along Spine", zhHans: "沿脊骨片成三片", zhHant: "沿脊骨片成三片")
        ),
        "isaki-sashimi-3": StepReferenceVideo(
            videoId: "NesptHKFbz8",
            startSeconds: 405,
            channelName: "kufura",
            title: LocalizedText(ja: "腹骨すきと血合い骨・皮引き", en: "Trimming Ribs, Pin Bones & Skin", zhHans: "去腹刺、拔小刺与去皮", zhHant: "去腹刺、拔小刺與去皮")
        ),
        // ヒラメ（五枚おろし）
        "hirame-1": StepReferenceVideo(
            videoId: "DwcE6FL_Mvg",
            startSeconds: 8,
            channelName: "お魚のある生活チャンネル【魚のおんちゃま公式】",
            title: LocalizedText(ja: "ヒラメ・カレイのヌメリとウロコ取り", en: "Scraping Slime & Fine Scales", zhHans: "刮净扁平鱼黏液与细鳞", zhHant: "刮淨扁平魚黏液與細鱗")
        ),
        "hirame-2": StepReferenceVideo(
            videoId: "DwcE6FL_Mvg",
            startSeconds: 40,
            channelName: "お魚のある生活チャンネル【魚のおんちゃま公式】",
            title: LocalizedText(ja: "頭落としと内臓処理", en: "Curved Beheading & Gutting", zhHans: "弧形去头与清理内脏", zhHant: "弧形去頭與清理內臟")
        ),
        "hirame-3": StepReferenceVideo(
            videoId: "DwcE6FL_Mvg",
            startSeconds: 74,
            channelName: "お魚のある生活チャンネル【魚のおんちゃま公式】",
            title: LocalizedText(ja: "五枚おろしとエンガワの取り方", en: "5-Piece Fillet & Engawa Cut", zhHans: "五片切法与裙边取肉", zhHant: "五片切法與裙邊取肉")
        ),
        "hirame-4": StepReferenceVideo(
            videoId: "DwcE6FL_Mvg",
            startSeconds: 180,
            channelName: "お魚のある生活チャンネル【魚のおんちゃま公式】",
            title: LocalizedText(ja: "皮引きと薄造り", en: "Skinning & Thin Sashimi Slicing", zhHans: "去皮与薄切刺身", zhHant: "去皮與薄切生魚片")
        ),
        // スズキ（三枚おろし）
        "suzuki-1": StepReferenceVideo(
            videoId: "eQigTOQeSeI",
            startSeconds: 25,
            channelName: "板さんの料理塾",
            title: LocalizedText(ja: "大物魚のウロコ取りと安全押さえ", en: "Scaling Large Fish Safely", zhHans: "大鱼安全按压刮鳞", zhHant: "大魚安全按壓刮鱗")
        ),
        "suzuki-2": StepReferenceVideo(
            videoId: "eQigTOQeSeI",
            startSeconds: 95,
            channelName: "板さんの料理塾",
            title: LocalizedText(ja: "頭落とし・内臓除去・水洗い", en: "Beheading, Gutting & Washing", zhHans: "去头、净膛与清洗", zhHant: "去頭、淨膛與清洗")
        ),
        "suzuki-3": StepReferenceVideo(
            videoId: "6MOOw4J3ysg",
            startSeconds: 204,
            channelName: "あばうとキッチン料理のヒント",
            title: LocalizedText(ja: "三枚おろし（大型白身魚）", en: "3-Piece Filleting for Large White Fish", zhHans: "大型白肉鱼三片切法", zhHant: "大型白肉魚三片切法")
        ),
        "suzuki-4": StepReferenceVideo(
            videoId: "6MOOw4J3ysg",
            startSeconds: 300,
            channelName: "あばうとキッチン料理のヒント",
            title: LocalizedText(ja: "腹骨・血合い骨と皮引き", en: "Ribs, Pin Bones & Skinning", zhHans: "去腹刺、小刺与剥皮", zhHant: "去腹刺、小刺與剝皮")
        ),
        // クロダイ（三枚おろし）
        "kurodai-1": StepReferenceVideo(
            videoId: "eQigTOQeSeI",
            startSeconds: 25,
            channelName: "板さんの料理塾",
            title: LocalizedText(ja: "硬いウロコ落とし", en: "Scaling Tough Sea Bream Scales", zhHans: "刮除坚硬鲷鱼鳞", zhHant: "刮除堅硬鯛魚鱗")
        ),
        "kurodai-2": StepReferenceVideo(
            videoId: "eQigTOQeSeI",
            startSeconds: 95,
            channelName: "板さんの料理塾",
            title: LocalizedText(ja: "頭・内臓と黒い腹膜の処理", en: "Beheading, Gutting & Cleaning Black Lining", zhHans: "去头净膛并刷除黑膜", zhHant: "去頭淨膛並刷除黑膜")
        ),
        "kurodai-3": StepReferenceVideo(
            videoId: "6MOOw4J3ysg",
            startSeconds: 204,
            channelName: "あばうとキッチン料理のヒント",
            title: LocalizedText(ja: "タイ類の三枚おろし", en: "3-Piece Fillet for Sea Bream", zhHans: "鲷鱼类三片切法", zhHant: "鯛魚類三片切法")
        ),
        "kurodai-4": StepReferenceVideo(
            videoId: "6MOOw4J3ysg",
            startSeconds: 300,
            channelName: "あばうとキッチン料理のヒント",
            title: LocalizedText(ja: "腹骨すき・皮引き仕上げ", en: "Rib Trimming & Skinning", zhHans: "去腹刺与剥皮完成", zhHant: "去腹刺與剝皮完成")
        ),
        // アオリイカ（刺身・ゲソ天）
        "aoriika-1": StepReferenceVideo(
            videoId: "S-rBztyRn4w",
            startSeconds: 30,
            channelName: "かえで家キッチン",
            title: LocalizedText(ja: "ワタ抜きと墨袋・軟骨外し", en: "Pulling Innards, Ink Sac & Quill", zhHans: "抽内脏、墨袋与软骨", zhHant: "抽內臟、墨袋與軟骨")
        ),
        "aoriika-2": StepReferenceVideo(
            videoId: "S-rBztyRn4w",
            startSeconds: 140,
            channelName: "かえで家キッチン",
            title: LocalizedText(ja: "エンペラ外しと薄皮むき", en: "Peeling Fins & Thin Membranes", zhHans: "撕耳鳍与剥除内外薄膜", zhHant: "撕耳鰭與剝除內外薄膜")
        ),
        "aoriika-3": StepReferenceVideo(
            videoId: "S-rBztyRn4w",
            startSeconds: 240,
            channelName: "かえで家キッチン",
            title: LocalizedText(ja: "隠し包丁と刺身カット", en: "Scoring & Sashimi Slicing", zhHans: "划细花刀与切片", zhHant: "劃細花刀與切片")
        ),
        // サヨリ（刺身・天ぷら）
        "sayori-1": StepReferenceVideo(
            videoId: "NesptHKFbz8",
            startSeconds: 5,
            channelName: "kufura",
            title: LocalizedText(ja: "頭落としと腹の黒膜処理", en: "Beheading & Cleaning Black Belly Lining", zhHans: "去头与清理腹内黑膜", zhHant: "去頭與清理腹內黑膜")
        ),
        "sayori-2": StepReferenceVideo(
            videoId: "NesptHKFbz8",
            startSeconds: 152,
            channelName: "kufura",
            title: LocalizedText(ja: "細身魚の大名・三枚おろし", en: "Slender Fish Filleting", zhHans: "细身鱼沿骨片肉", zhHant: "細身魚沿骨片肉")
        ),
        "sayori-3": StepReferenceVideo(
            videoId: "NesptHKFbz8",
            startSeconds: 405,
            channelName: "kufura",
            title: LocalizedText(ja: "薄皮の手むき仕上げ", en: "Hand-Peeling Thin Skin", zhHans: "徒手剥除薄皮", zhHant: "徒手剝除薄皮")
        ),
        // アイナメ（刺身・唐揚げ）
        "ainame-1": StepReferenceVideo(
            videoId: "KBoEazvsMWk",
            startSeconds: 10,
            channelName: "釣具のイシグロ",
            title: LocalizedText(ja: "塩もみでのヌメリ・ウロコ取り", en: "Salt-Scrubbing Slime & Tiny Scales", zhHans: "盐搓去黏液与细鳞", zhHant: "鹽搓去黏液與細鱗")
        ),
        "ainame-2": StepReferenceVideo(
            videoId: "KBoEazvsMWk",
            startSeconds: 50,
            channelName: "釣具のイシグロ",
            title: LocalizedText(ja: "頭落としと内臓・血合い洗い", en: "Beheading, Gutting & Washing", zhHans: "去头净膛与清洗血合", zhHant: "去頭淨膛與清洗血合")
        ),
        "ainame-3": StepReferenceVideo(
            videoId: "6MOOw4J3ysg",
            startSeconds: 204,
            channelName: "あばうとキッチン料理のヒント",
            title: LocalizedText(ja: "中骨に沿った三枚おろし", en: "3-Piece Fillet Along Spine", zhHans: "沿脊骨片成三片", zhHant: "沿脊骨片成三片")
        ),
        "ainame-4": StepReferenceVideo(
            videoId: "6MOOw4J3ysg",
            startSeconds: 300,
            channelName: "あばうとキッチン料理のヒント",
            title: LocalizedText(ja: "腹骨・血合い骨抜きと皮引き", en: "Ribs, Pin Bones & Skinning", zhHans: "去腹刺、拔小刺与去皮", zhHant: "去腹刺、拔小刺與去皮")
        ),
    ]
}

/// 料理別の捌き方ルート（例：アジ × 刺身（三枚おろし）、アジ × フライ（背開き））
struct FilletingRoute: Identifiable, Hashable, Codable, Sendable {
    let id: String
    let dishCategory: DishCategory
    let additionalDishCategories: [DishCategory]
    let routeTitle: LocalizedText
    let estimatedMinutes: Int
    let steps: [FilletingStep]

    init(
        id: String,
        dishCategory: DishCategory,
        additionalDishCategories: [DishCategory] = [],
        routeTitle: LocalizedText,
        estimatedMinutes: Int,
        steps: [FilletingStep]
    ) {
        self.id = id
        self.dishCategory = dishCategory
        self.additionalDishCategories = additionalDishCategories
        self.routeTitle = routeTitle
        self.estimatedMinutes = estimatedMinutes
        self.steps = steps
    }
}
