import Foundation

/// 初心者におすすめの調理器具モデル（PRリンク付き）
struct RecommendedGear: Identifiable, Hashable, Sendable {
    let id: String
    let title: LocalizedText
    let subtitle: LocalizedText
    let iconName: String
    let japaneseSearchKeyword: String
    let globalSearchKeyword: String
}

/// Amazon アソシエイト（共通ID: shirokumacamp-22）の安全な URL ビルダー
enum AffiliateLinkBuilder {
    /// 共通 Amazon アソシエイト ID（日本・Amazon.co.jp）
    static let japanAssociateTag = "shirokumacamp-22"

    /// ロケールに応じて日本（アソシエイトID付き）または海外 Amazon の検索URLを URLComponents で安全に生成する
    static func amazonSearchURL(
        japaneseKeyword: String,
        globalKeyword: String,
        locale: Locale = .current
    ) -> URL? {
        let isJapan = (locale.language.languageCode?.identifier.lowercased() == "ja")
            || (locale.region?.identifier.uppercased() == "JP")

        var components = URLComponents()
        components.scheme = "https"

        if isJapan {
            components.host = "www.amazon.co.jp"
            components.path = "/s"
            components.queryItems = [
                URLQueryItem(name: "k", value: japaneseKeyword),
                URLQueryItem(name: "tag", value: japanAssociateTag)
            ]
        } else {
            components.host = "www.amazon.com"
            components.path = "/s"
            components.queryItems = [
                URLQueryItem(name: "k", value: globalKeyword)
            ]
        }

        return components.url
    }

    /// 魚の捌き方初心者におすすめの調理器具リスト
    static let starterGears: [RecommendedGear] = [
        RecommendedGear(
            id: "kitchen-shears",
            title: LocalizedText(ja: "分解して洗えるキッチンバサミ", en: "Detachable Kitchen Shears", zhHans: "可拆卸清洗厨房剪", zhHant: "可拆卸清洗料理剪"),
            subtitle: LocalizedText(ja: "魚の腹開き・ヒレ切りに大活躍。丸洗いできて衛生的", en: "Perfect for opening bellies & snipping fins cleanly", zhHans: "剖腹剪鱼鳍超顺手，可拆卸清洗更卫生", zhHant: "剖腹剪魚鰭超順手，可拆卸清洗更衛生"),
            iconName: "scissors",
            japaneseSearchKeyword: "分解 洗える キッチンバサミ 魚",
            globalSearchKeyword: "detachable kitchen shears fish"
        ),
        RecommendedGear(
            id: "bone-tweezers",
            title: LocalizedText(ja: "魚用 骨抜き（ピンセット）", en: "Fish Pin Bone Tweezers", zhHans: "不锈钢鱼骨拔刺夹", zhHant: "不鏽鋼魚骨拔刺夾"),
            subtitle: LocalizedText(ja: "アジや鮭の小骨をスッと抜けて食べやすさUP", en: "Pluck pin bones effortlessly from salmon & mackerel", zhHans: "轻松拔除三文鱼与竹荚鱼小刺", zhHant: "輕鬆拔除鮭魚與竹莢魚小刺"),
            iconName: "pin.fill",
            japaneseSearchKeyword: "魚 骨抜き ステンレス 日本製",
            globalSearchKeyword: "fish bone tweezers stainless"
        ),
        RecommendedGear(
            id: "cutting-sheet",
            title: LocalizedText(ja: "使い捨て まな板シート", en: "Disposable Cutting Board Sheets", zhHans: "一次性防腥砧板垫纸", zhHant: "拋棄式防腥砧板墊紙"),
            subtitle: LocalizedText(ja: "まな板に魚の生臭さや色移りが残らず後片付けが楽！", en: "Zero fishy odor left on your cutting board", zhHans: "防止砧板残留鱼腥味，收拾超省事", zhHant: "防止砧板殘留魚腥味，收拾超省事"),
            iconName: "doc.on.doc.fill",
            japaneseSearchKeyword: "まな板シート 魚 使い捨て",
            globalSearchKeyword: "disposable cutting board sheets fish"
        ),
        RecommendedGear(
            id: "santoku-knife",
            title: LocalizedText(ja: "よく切れる三徳包丁", en: "Sharp Santoku Knife", zhHans: "锋利三德家用菜刀", zhHant: "鋒利三德家用菜刀"),
            subtitle: LocalizedText(ja: "切れ味が良いと身がボロボロになりにくくなります", en: "A sharp blade prevents tearing delicate fish flesh", zhHans: "锋利刀刃让鱼肉切面平整不易散碎", zhHant: "鋒利刀刃讓魚肉切面平整不易散碎"),
            iconName: "sparkles",
            japaneseSearchKeyword: "三徳包丁 初心者 ステンレス",
            globalSearchKeyword: "japanese santoku knife stainless"
        ),
        RecommendedGear(
            id: "anisakis-light",
            title: LocalizedText(ja: "アニサキスライト（UVブラックライト）", en: "Anisakis UV Inspection Light", zhHans: "异尖线虫紫外线检测灯", zhHant: "海獸胃線蟲紫外線檢測燈"),
            subtitle: LocalizedText(ja: "暗い場所で魚に当てるとアニサキスが青白く光って目視チェックできます", en: "Shine in dim light to spot parasites glowing pale blue", zhHans: "暗处照射鱼肉即可让寄生虫发出蓝白荧光便于检查", zhHant: "暗處照射魚肉即可讓寄生蟲發出藍白螢光便於檢查"),
            iconName: "flashlight.on.fill",
            japaneseSearchKeyword: "アニサキスライト ブラックライト 365nm",
            globalSearchKeyword: "uv flashlight 365nm fish inspection"
        )
    ]
}
