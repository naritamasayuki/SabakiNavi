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
            videoId: "duVBIB-cGZs",
            startSeconds: 0,
            channelName: "ろいひークッキング",
            title: LocalizedText(
                ja: "三枚おろしから作るなめろう（下処理）",
                en: "Filleting & Skinning for Namero",
                zhHans: "竹荚鱼三片切与剥皮",
                zhHant: "竹莢魚三片切與剝皮"
            )
        ),
        "aji-namero-2": StepReferenceVideo(
            videoId: "5CaBUvRMwrg",
            startSeconds: 0,
            channelName: "自宅居酒屋 勇士（yuji）",
            title: LocalizedText(
                ja: "薬味・味噌と叩くなめろうの作り方",
                en: "Chopping Aji Namero with Miso & Herbs",
                zhHans: "竹荚鱼泥拌味噌佐料做法",
                zhHant: "竹莢魚泥拌味噌佐料做法"
            )
        ),
        // マイワシ（3工程）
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
            videoId: "Ftjp3vff0N8",
            startSeconds: 0,
            channelName: "榎本美沙の季節料理",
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
            startSeconds: 0,
            channelName: "N.D.Kitchen Basic",
            title: LocalizedText(
                ja: "サバの下処理（頭・内臓・血合い洗い）",
                en: "Mackerel Head, Guts & Cleaning",
                zhHans: "鲭鱼去头去内脏清洗",
                zhHant: "鯖魚去頭去內臟清洗"
            )
        ),
        "saba-2": StepReferenceVideo(
            videoId: "X4ZAwRrWROI",
            startSeconds: 0,
            channelName: "魚料理教室 Fresh Kitchen",
            title: LocalizedText(
                ja: "サバの三枚おろし",
                en: "3-Piece Mackerel Filleting",
                zhHans: "鲭鱼三片切教学",
                zhHant: "鯖魚三片切教學"
            )
        ),
        "saba-3": StepReferenceVideo(
            videoId: "d745Y7zrewI",
            startSeconds: 0,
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
            videoId: "bVet73x_AgE",
            startSeconds: 0,
            channelName: "macaroni | マカロニ",
            title: LocalizedText(
                ja: "サンマの下処理・内臓の取り方",
                en: "Pacific Saury Prep & Gut Removal",
                zhHans: "秋刀鱼去内脏处理",
                zhHant: "秋刀魚去內臟處理"
            )
        ),
        // マダイ（2工程）
        "madai-1": StepReferenceVideo(
            videoId: "eQigTOQeSeI",
            startSeconds: 0,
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
            videoId: "P_jnQFBhyYI",
            startSeconds: 0,
            channelName: "YouTube「さばけるチャンネル」",
            title: LocalizedText(
                ja: "カレイのヌメリ・ウロコ取りと内臓出し",
                en: "Flounder Scaling, Slime & Gut Cleaning",
                zhHans: "鲽鱼去黏液鱼鳞与内脏",
                zhHant: "鰈魚去黏液魚鱗與內臟"
            )
        ),
        "karei-2": StepReferenceVideo(
            videoId: "hxwNc-nj1zk",
            startSeconds: 0,
            channelName: "そるてぃぼんぼん",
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
            startSeconds: 0,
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
            startSeconds: 0,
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
            startSeconds: 0,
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
            startSeconds: 0,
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
            startSeconds: 0,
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
            startSeconds: 0,
            channelName: "かえで家キッチン",
            title: LocalizedText(
                ja: "イカそうめんの細切り",
                en: "Slicing Squid into Ika-Somen Strips",
                zhHans: "鱿鱼细切刺身（鱿鱼素面）",
                zhHant: "魷魚細切刺身（魷魚素麵）"
            )
        ),
        // サケ・サーモン（2工程）
        "salmon-1": StepReferenceVideo(
            videoId: "dgjXMDm8Mmo",
            startSeconds: 0,
            channelName: "サーモン博士",
            title: LocalizedText(
                ja: "サーモンの小骨（血合い骨）の抜き方",
                en: "Removing Salmon Pin Bones",
                zhHans: "三文鱼拔小刺技巧",
                zhHant: "鮭魚拔小刺技巧"
            )
        ),
        "salmon-2": StepReferenceVideo(
            videoId: "IISr46GMptE",
            startSeconds: 0,
            channelName: "セイゴ水産 Seigo Fisheries",
            title: LocalizedText(
                ja: "失敗しないサーモンの皮引き",
                en: "Skinning Salmon Fillet Cleanly",
                zhHans: "三文鱼剥皮教学",
                zhHant: "鮭魚剝皮教學"
            )
        ),
        // ブリ（3工程）
        "buri-1": StepReferenceVideo(
            videoId: "3zLZIFaCFDA",
            startSeconds: 0,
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
            startSeconds: 0,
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
            startSeconds: 15,
            channelName: "ろいひークッキング",
            title: LocalizedText(
                ja: "ブリの刺身の切り方（そぎ切り・引き切り）",
                en: "Slicing Yellowtail Sashimi",
                zhHans: "鰤鱼刺身切法",
                zhHant: "鰤魚刺身切法"
            )
        ),
        // カツオ（1工程）
        "katsuo-1": StepReferenceVideo(
            videoId: "Cz4a_hkrb0c",
            startSeconds: 61,
            channelName: "ろいひークッキング",
            title: LocalizedText(
                ja: "カツオのたたき（皮目を強火で焼く）",
                en: "Searing Bonito Skin (Katsuo Tataki)",
                zhHans: "炙烤鲣鱼皮（稻草烧风）",
                zhHant: "炙烤鰹魚皮（稻草燒風）"
            )
        ),
        // ホッケ（1工程）
        "hokke-1": StepReferenceVideo(
            videoId: "VQheQL0HHSA",
            startSeconds: 0,
            channelName: "こぶしの板さん",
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
            startSeconds: 0,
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
            videoId: "3BeEGSwe4Ag",
            startSeconds: 0,
            channelName: "YouTube「さばけるチャンネル」",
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
            startSeconds: 92,
            channelName: "今日ものんびり魚さばき",
            title: LocalizedText(
                ja: "タチウオの筒切り（ぶつ切り）",
                en: "Cutting Beltfish into Cylindrical Steaks",
                zhHans: "带鱼切段教学",
                zhHant: "白帶魚切段教學"
            )
        ),
        // カワハギ（1工程）
        "kawa-1": StepReferenceVideo(
            videoId: "-M_18sEdw0o",
            startSeconds: 0,
            channelName: "YouTube「さばけるチャンネル」",
            title: LocalizedText(
                ja: "カワハギの角切り・皮むき",
                en: "Peeling Filefish Skin Cleanly",
                zhHans: "剥皮鱼剥皮教学",
                zhHant: "剝皮魚剝皮教學"
            )
        ),
        // カサゴ（1工程）
        "kasago-1": StepReferenceVideo(
            videoId: "k1RL7XCf4qk",
            startSeconds: 0,
            channelName: "YouTube「さばけるチャンネル」",
            title: LocalizedText(
                ja: "カサゴのヒレ・トゲ処理とさばき方",
                en: "Trimming Rockfish Spines & Cleaning",
                zhHans: "笠子鱼剪刺处理教学",
                zhHant: "笠子魚剪刺處理教學"
            )
        ),
        // マダコ（1工程）
        "tako-1": StepReferenceVideo(
            videoId: "TBu1bLEmz5A",
            startSeconds: 0,
            channelName: "さかなサバケル",
            title: LocalizedText(
                ja: "タコの粗塩もみ洗い・目と口の処理",
                en: "Octopus Salt-Scrub & Beak Removal",
                zhHans: "章鱼粗盐揉洗与去眼嘴",
                zhHant: "章魚粗鹽揉洗與去眼嘴"
            )
        ),
        // エビ（2工程）
        "shrimp-1": StepReferenceVideo(
            videoId: "JN3uLg1vnFo",
            startSeconds: 39,
            channelName: "Eiji / 料理ノート",
            title: LocalizedText(
                ja: "エビの殻むきと背ワタ取り",
                en: "Peeling Shrimp & Deveining",
                zhHans: "虾去壳去虾线",
                zhHant: "蝦去殼去蝦腸"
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
            startSeconds: 0,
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
            startSeconds: 0,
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
            startSeconds: 0,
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
            startSeconds: 0,
            channelName: "外来魚食べ太郎",
            title: LocalizedText(
                ja: "ハゼの頭・内臓処理と背開き",
                en: "Goby Head/Guts & Butterfly Opening",
                zhHans: "虾虎鱼去头内脏与背开",
                zhHant: "蝦虎魚去頭內臟與背開"
            )
        ),
    ]
}

/// 料理別の捌き方ルート（例：アジ × 刺身（三枚おろし）、アジ × フライ（背開き））
struct FilletingRoute: Identifiable, Hashable, Codable, Sendable {
    let id: String
    let dishCategory: DishCategory
    let routeTitle: LocalizedText
    let estimatedMinutes: Int
    let steps: [FilletingStep]
}
