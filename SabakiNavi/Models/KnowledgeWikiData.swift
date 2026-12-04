import Foundation

/// 魚の捌き方百科・プロ直伝テクニック事典の1記事モデル
struct KnowledgeArticle: Identifiable, Hashable, Sendable {
    let id: String
    let iconName: String
    let badge: LocalizedText
    let title: LocalizedText
    let summary: LocalizedText
    let sections: [KnowledgeSection]
}

struct KnowledgeSection: Identifiable, Hashable, Sendable {
    var id: String { heading.ja }
    let heading: LocalizedText
    let body: LocalizedText
}

/// 圧倒的情報量を支える「魚の捌き方 百科＆基本テクニック事典」マスターデータ
enum KnowledgeWikiData {
    static let allArticles: [KnowledgeArticle] = [
        cuttingMethods,
        odorRemovalScience,
        sashimiCutsGuide,
        foodSafetyComplete,
        kitchenCleanupAndKnives,
        supermarketBuyingGuide
    ]

    // 1. 基本のおろし方6種類
    static let cuttingMethods = KnowledgeArticle(
        id: "wiki-cutting-methods",
        iconName: "scissors",
        badge: LocalizedText(ja: "基本テクニック", en: "Core Technique", zhHans: "基础技法", zhHant: "基礎技法"),
        title: LocalizedText(ja: "三枚・五枚・大名・背開き・手開きの違いと使い分け", en: "6 Essential Filleting Methods Explained", zhHans: "三片切・五片切・背开・手开等6大切法详解", zhHant: "三片切・五片切・背開・手開等6大切法詳解"),
        summary: LocalizedText(ja: "魚の形と作りたい料理で、一番簡単で失敗しないおろし方が決まります。", en: "Choose the easiest, most foolproof cut based on fish shape and dish.", zhHans: "根据鱼的体型与菜式选择最简单不易失误的切法。", zhHant: "根據魚的體型與菜式選擇最簡單不易失誤的切法。"),
        sections: [
            KnowledgeSection(
                heading: LocalizedText(ja: "三枚おろし（アジ・サバ・タイ等）", en: "3-Piece Fillet (Sanmai-oroshi)", zhHans: "三片切（竹荚鱼・青花鱼・真鲷）", zhHant: "三片切（竹莢魚・鯖魚・真鯛）"),
                body: LocalizedText(ja: "「左身・中骨・右身」の3つに分ける最も基本のおろし方。刺身・照り焼き・ムニエル・味噌煮などあらゆる料理に使えます。", en: "Splits fish into left fillet, center spine, and right fillet. Ideal for sashimi, teriyaki, and simmering.", zhHans: "分为左柳、主骨、右柳三部分，最通用的基础切法。", zhHant: "分為左柳、主骨、右柳三部分，最通用的基礎切法。")
            ),
            KnowledgeSection(
                heading: LocalizedText(ja: "大名おろし（初心者・急ぐとき）", en: "Daimyo Fillet (Quick Beginner Cut)", zhHans: "大名切（新手快捷切法）", zhHant: "大名切（新手快捷切法）"),
                body: LocalizedText(ja: "背と腹に分けて切らず、頭側から尾に向かって中骨の上を一気に1回で切り進む方法。やや身が骨に残りますが圧倒的に簡単で時短！残った骨は骨せんべいやあら汁に。", en: "Slice straight from head to tail in one pass along the spine. Slightly less yield, much faster—use bones for soup!", zhHans: "从头向尾贴主骨一刀切到底，操作极简单快捷。", zhHant: "從頭向尾貼主骨一刀切到底，操作極簡單快捷。")
            ),
            KnowledgeSection(
                heading: LocalizedText(ja: "五枚おろし（カレイ・ヒラメ）", en: "5-Piece Fillet (Flatfish)", zhHans: "五片切（鲽鱼・比目鱼）", zhHant: "五片切（鰈魚・比目魚）"),
                body: LocalizedText(ja: "平たい魚は背中と腹の中央線から左右に開き、「表2枚・裏2枚・中骨1枚」の計5枚に分けます。", en: "Flatfish are filleted from the center line into 4 fillets + 1 spine = 5 pieces.", zhHans: "扁平鱼沿中线分切为正面2片、背面2片与主骨1片，共5片。", zhHant: "扁平魚沿中線分切為正面2片、背面2片與主骨1片，共5片。")
            ),
            KnowledgeSection(
                heading: LocalizedText(ja: "背開き・腹開き・手開き", en: "Back-Open, Belly-Open & Hand-Open", zhHans: "背开・腹开・手开", zhHant: "背開・腹開・手開"),
                body: LocalizedText(ja: "アジフライは腹皮を繋げた「背開き」、干物や蒲焼きは「腹開き」、イワシなど柔らかい小魚は包丁いらずの「手開き」が最適です。", en: "Back-open for Aji Fry; belly-open for dried/grilled fish; hand-open for delicate sardines with zero knife needed.", zhHans: "炸鱼排用背开、干货用腹开、沙丁鱼等小鱼直接徒手手开最轻松。", zhHant: "炸魚排用背開、乾貨用腹開、沙丁魚等小魚直接徒手手開最輕鬆。")
            )
        ]
    )

    // 2. 生臭さを99%消す科学
    static let odorRemovalScience = KnowledgeArticle(
        id: "wiki-odor-removal",
        iconName: "drop.fill",
        badge: LocalizedText(ja: "プロのコツ", en: "Pro Secret", zhHans: "去腥秘诀", zhHant: "去腥秘訣"),
        title: LocalizedText(ja: "生臭さを99%消す「振り塩・霜降り・血合い洗い」", en: "Eliminate 99% of Fishy Odor: Salt, Blanch & Bloodline", zhHans: "去除99%鱼腥味的科学三步法", zhHant: "去除99%魚腥味的科學三步法"),
        summary: LocalizedText(ja: "家庭の魚料理が臭くなる原因の9割は「血合い・ウロコ・ドリップ水分」の3つです。", en: "90% of fishy smell comes from bloodlines, residual scales, and surface moisture.", zhHans: "家庭鱼料理发腥90%源于血合、残留鱼鳞和表面渗水。", zhHant: "家庭魚料理發腥90%源於血合、殘留魚鱗和表面滲水。"),
        sections: [
            KnowledgeSection(
                heading: LocalizedText(ja: "1. 振り塩（浸透圧で臭み水を出す）", en: "1. Pre-Salting (Osmosis)", zhHans: "1. 撒盐静置（渗透压逼出腥水）", zhHant: "1. 撒鹽靜置（滲透壓逼出腥水）"),
                body: LocalizedText(ja: "調理の10〜15分前に両面へ軽く塩を振ると、浸透圧で臭み成分（トリメチルアミン）を含む水分が表面に出てきます。これを必ずキッチンペーパーで拭き取ってから調理します。", en: "Salt 10–15 min before cooking to pull out odor-carrying moisture, then ALWAYS blot completely dry with paper towels.", zhHans: "烹调前10-15分钟撒薄盐逼出含腥味水分，务必用厨房纸彻底吸干。", zhHant: "烹調前10-15分鐘撒薄鹽逼出含腥味水分，務必用廚房紙徹底吸乾。")
            ),
            KnowledgeSection(
                heading: LocalizedText(ja: "2. 霜降り（熱湯かけ→冷水洗い）", en: "2. Quick Hot-Water Blanching", zhHans: "2. 沸水霜降（快烫过冷水）", zhHant: "2. 沸水霜降（快燙過冷水）"),
                body: LocalizedText(ja: "煮付け・ぶり大根・あら汁の鉄則。ザルに並べて熱湯を回しかけ、表面が白くなったらすぐ冷水へ移してヌメリ・血の塊を洗い落とすと雑味がゼロになります。", en: "Essential for simmering & soups: pour boiling water over fish until white, plunge into cold water, and rinse away slime/clots.", zhHans: "红烧与煮汤必备：沸水快速淋烫至发白，立即过冷水洗净血沫。", zhHant: "紅燒與煮湯必備：沸水快速淋燙至發白，立即過冷水洗淨血沫。")
            ),
            KnowledgeSection(
                heading: LocalizedText(ja: "3. 血合いの徹底洗浄", en: "3. Spine Bloodline Scrubbing", zhHans: "3. 彻底清洗脊椎血合", zhHant: "3. 徹底清洗脊椎血合"),
                body: LocalizedText(ja: "背骨のすぐ下にある赤黒い筋（腎臓）が最大の生臭さ源。包丁の先で薄皮を裂き、冷水と使い古しの歯ブラシや指の腹で綺麗にかき出します。", en: "The dark kidney line under the spine is the main odor source—score the thin membrane and rinse out cleanly under cold water.", zhHans: "脊椎下的暗红血膜是最大腥源，划开薄膜在冷水下彻底刷净。", zhHant: "脊椎下的暗紅血膜是最大腥源，劃開薄膜在冷水下徹底刷淨。")
            )
        ]
    )

    // 3. 刺身の切り方完全ガイド
    static let sashimiCutsGuide = KnowledgeArticle(
        id: "wiki-sashimi-cuts",
        iconName: "sparkles",
        badge: LocalizedText(ja: "刺身マスター", en: "Sashimi Guide", zhHans: "刺身切法", zhHant: "生魚片切法"),
        title: LocalizedText(ja: "プロ並みに仕上がる刺身の切り方（平造り・そぎ造り・糸造り）", en: "Sashimi Slicing Styles (Hira, Sogi & Ito)", zhHans: "专业级刺身切法指南（平切・斜片・细丝）", zhHant: "專業級生魚片切法指南（平切・斜片・細絲）"),
        summary: LocalizedText(ja: "三徳包丁でも「手前に1回で引き切る」だけで、角が立ったツヤツヤの刺身になります。", en: "Even with a regular Santoku knife, one smooth pulling stroke creates glossy, sharp-edged sashimi.", zhHans: "即使用普通家用菜刀，只要做到“一刀拉切”就能切出光亮顺滑的刺身。", zhHant: "即使用一般家用菜刀，只要做到「一刀拉切」就能切出光亮順滑的生魚片。"),
        sections: [
            KnowledgeSection(
                heading: LocalizedText(ja: "平造り（マグロ・ブリ・カツオ・サーモン）", en: "Hira-zukuri (Straight Thick Cut)", zhHans: "平切（金枪鱼・鰤鱼・鲣鱼・三文鱼）", zhHant: "平切（鮪魚・鰤魚・鰹魚・鮭魚）"),
                body: LocalizedText(ja: "身の厚い魚の基本。包丁を垂直に入れ、約1cm幅で刃元から刃先へ手前に一気に引き切ります。", en: "Vertical cut (~1 cm thick) in one smooth pull from heel to tip for thick-bodied fish.", zhHans: "垂直下刀切约1cm厚，从刀根向刀尖一气拉切。", zhHant: "垂直下刀切約1cm厚，從刀根向刀尖一氣拉切。")
            ),
            KnowledgeSection(
                heading: LocalizedText(ja: "そぎ造り（タイ・ヒラメ・アジ）", en: "Sogi-zukuri (Angled Thin Cut)", zhHans: "斜片切（真鲷・比目鱼・竹荚鱼）", zhHant: "斜片切（真鯛・比目魚・竹莢魚）"),
                body: LocalizedText(ja: "歯ごたえのある白身や薄い身に最適。包丁を30〜45°に寝かせて斜めに大きくそぎ切ることで、口当たりが滑らかになります。", en: "Angle blade 30–45° for firm white fish or thinner fillets to maximize tenderness.", zhHans: "刀身倾斜30-45°斜片，让紧实白肉口感更柔滑。", zhHant: "刀身傾斜30-45°斜片，讓緊實白肉口感更柔滑。")
            ),
            KnowledgeSection(
                heading: LocalizedText(ja: "糸造り・細切り（スルメイカ）", en: "Ito-zukuri (Fine Strips for Squid)", zhHans: "细丝切（鱿鱼专用）", zhHant: "細絲切（魷魚專用）"),
                body: LocalizedText(ja: "イカは繊維を断ち切る方向へ3〜5mm幅に細く切ることで甘みが増し、同時にアニサキス予防にも繋がります。", en: "Slice squid 3–5 mm thin across the grain for sweetness and added parasite safety.", zhHans: "逆纹理切3-5mm细丝，既增甜又助于防范寄生虫。", zhHant: "逆紋理切3-5mm細絲，既增甜又助於防範寄生蟲。")
            )
        ]
    )

    // 4. 食中毒・寄生虫完全マニュアル
    static let foodSafetyComplete = KnowledgeArticle(
        id: "wiki-food-safety",
        iconName: "cross.case.fill",
        badge: LocalizedText(ja: "安全必須知識", en: "Essential Safety", zhHans: "食品安全必修", zhHant: "食品安全必修"),
        title: LocalizedText(ja: "食中毒・寄生虫完全マニュアル（アニサキス・ヒスタミン・腸炎ビブリオ）", en: "Complete Seafood Safety Manual (Anisakis, Histamine & Vibrio)", zhHans: "海鲜食安完全手册（异尖线虫・组胺・副溶血弧菌）", zhHant: "海鮮食安完全手冊（海獸胃線蟲・組織胺・腸炎弧菌）"),
        summary: LocalizedText(ja: "公的機関（厚生労働省・農林水産省）の基準に基づく、家庭で絶対に押さえるべき食中毒予防ルール。", en: "Key science-backed food safety rules based on MHLW, MAFF & FDA guidelines.", zhHans: "基于日本厚生劳动省与FDA官方标准的家庭防中毒铁则。", zhHant: "基於日本厚生勞動省與FDA官方標準的家庭防中毒鐵則。"),
        sections: [
            KnowledgeSection(
                heading: LocalizedText(ja: "アニサキス（サバ・アジ・イワシ・サンマ・イカ・天然サケ）", en: "Anisakis Parasites", zhHans: "异尖线虫（青花鱼・竹荚鱼・鱿鱼・野生鲑鱼）", zhHant: "海獸胃線蟲（鯖魚・竹莢魚・魷魚・野生鮭魚）"),
                body: LocalizedText(ja: "・加熱：中心部60℃で1分以上（70℃以上で瞬時死滅）\n・冷凍：-20℃で24時間以上\n・注意：酢・塩・わさび・醤油では死滅しません。生食時は必ず目視確認と鮮度管理を徹底。", en: "• Heat: 60°C+ for 1 min (instant at 70°C+)\n• Freeze: -20°C for 24h+\n• Note: Vinegar, salt, and wasabi do NOT kill Anisakis.", zhHans: "・加热：中心60℃以上1分钟\n・冷冻：-20℃以上24小时\n・注意：醋、盐、芥末均无法杀死异尖线虫。", zhHant: "・加熱：中心60℃以上1分鐘\n・冷凍：-20℃以上24小時\n・注意：醋、鹽、山葵均無法殺死海獸胃線蟲。")
            ),
            KnowledgeSection(
                heading: LocalizedText(ja: "ヒスタミン（カツオ・マグロ・サバ・イワシ等の赤身・青魚）", en: "Histamine Poisoning", zhHans: "组胺中毒（鲣鱼・金枪鱼・青花鱼等）", zhHant: "組織胺中毒（鰹魚・鮪魚・鯖魚等）"),
                body: LocalizedText(ja: "常温放置で増えるヒスタミンは加熱しても分解されません。スーパーから持ち帰る際は保冷剤を使い、すぐチルド室へ保存しましょう。", en: "Histamine forms at warm temps and is NOT destroyed by cooking. Keep fish cold from store to fridge.", zhHans: "常温放置产生的组胺加热也无法破坏，购买后请全程低温冷藏。", zhHant: "常溫放置產生的組織胺加熱也無法破壞，購買後請全程低溫冷藏。")
            ),
            KnowledgeSection(
                heading: LocalizedText(ja: "腸炎ビブリオ（夏場の生鮮魚介類）", en: "Vibrio Parahaemolyticus", zhHans: "副溶血性弧菌（夏季生鲜）", zhHant: "腸炎弧菌（夏季生鮮）"),
                body: LocalizedText(ja: "真水に弱い菌のため、調理前に水道水で表面と腹腔をしっかり洗うこと、調理後はすぐ冷蔵・食べる直前まで冷やすことが有効です。", en: "Rinsing thoroughly with fresh tap water and strict refrigeration effectively prevent Vibrio.", zhHans: "该菌怕淡水，烹调前用自来水彻底冲洗表面与腹腔，并严格冷藏。", zhHant: "該菌怕淡水，烹調前用自來水徹底沖洗表面與腹腔，並嚴格冷藏。")
            )
        ]
    )

    // 5. 後片付け・臭い消し＆包丁メンテ
    static let kitchenCleanupAndKnives = KnowledgeArticle(
        id: "wiki-cleanup",
        iconName: "bubbles.and.sparkles.fill",
        badge: LocalizedText(ja: "後片付け裏ワザ", en: "Cleanup Hacks", zhHans: "去味收拾技巧", zhHant: "去味收拾技巧"),
        title: LocalizedText(ja: "手・まな板・包丁の魚臭さを一瞬で消す洗い方", en: "Instant Tricks to Remove Fishy Odor from Hands & Boards", zhHans: "瞬间消除双手・砧板・菜刀鱼腥味的方法", zhHant: "瞬間消除雙手・砧板・菜刀魚腥味的方法"),
        summary: LocalizedText(ja: "お湯で洗うのはNG！たんぱく質が固まる前に「水洗い＋酸（お酢・レモン）」が正解です。", en: "Never wash with hot water first—cold water + acid (vinegar/lemon) eliminates smell fast.", zhHans: "切忌先用热水洗！先用冷水加醋或柠檬酸洗净才是正解。", zhHant: "切忌先用熱水洗！先用冷水加醋或檸檬酸洗淨才是正解。"),
        sections: [
            KnowledgeSection(
                heading: LocalizedText(ja: "まな板・包丁は「必ず水」で洗う", en: "Always Wash Boards & Knives with Cold Water First", zhHans: "砧板与菜刀务必先用冷水洗", zhHant: "砧板與菜刀務必先用冷水洗"),
                body: LocalizedText(ja: "お湯をかけると魚のたんぱく質が凝固して臭いが染み付きます。最初に水と中性洗剤で洗い、仕上げに薄めたお酢や塩素系漂白剤で除菌します。", en: "Hot water cooks fish proteins onto the board and locks in odor. Rinse with cold water + soap first, then sanitize.", zhHans: "热水会让鱼蛋白凝固锁住腥味，应先用冷水加洗洁精洗净再消毒。", zhHant: "熱水會讓魚蛋白凝固鎖住腥味，應先用冷水加洗碗精洗淨再消毒。")
            ),
            KnowledgeSection(
                heading: LocalizedText(ja: "手の生臭さにはステンレス＆レモン", en: "Stainless Steel & Citrus for Hands", zhHans: "不锈钢皂与柠檬去手腥", zhHant: "不鏽鋼皂與檸檬去手腥"),
                body: LocalizedText(ja: "石鹸で洗った後、ステンレス製の蛇口やスプーンを流水下で30秒こするか、お酢・レモン汁を数滴揉み込むとアルカリ性の臭い成分が中和されます。", en: "Rub a stainless steel spoon under cold running water for 30 sec or use a few drops of lemon juice/vinegar to neutralize odors.", zhHans: "肥皂洗手后在流水下搓不锈钢勺30秒，或滴几滴柠檬汁即可中和腥味。", zhHant: "肥皂洗手後在流水下搓不鏽鋼湯匙30秒，或滴幾滴檸檬汁即可中和腥味。")
            )
        ]
    )

    // 6. スーパー鮮魚コーナーの見分け方
    static let supermarketBuyingGuide = KnowledgeArticle(
        id: "wiki-supermarket-guide",
        iconName: "cart.fill",
        badge: LocalizedText(ja: "買い物ガイド", en: "Shopping Guide", zhHans: "超市选购指南", zhHant: "超市選購指南"),
        title: LocalizedText(ja: "スーパー鮮魚コーナー「丸魚・刺身用・加工サービス」活用術", en: "Smart Supermarket Fish Buying & Free Counter Services", zhHans: "超市生鲜区选购与免费代处理攻略", zhHant: "超市生鮮區選購與免費代處理攻略"),
        summary: LocalizedText(ja: "新鮮な丸魚の見極め方と、初心者が無理せず上達するための賢い買い方。", en: "How to spot the freshest whole fish and level up step by step.", zhHans: "如何挑选最鲜整鱼，让新手循序渐进掌握切鱼技能。", zhHant: "如何挑選最鮮整魚，讓新手循序漸進掌握切魚技能。"),
        sections: [
            KnowledgeSection(
                heading: LocalizedText(ja: "鮮度チェックの4原則", en: "4-Point Freshness Check", zhHans: "新鲜度4大检查法", zhHant: "新鮮度4大檢查法"),
                body: LocalizedText(ja: "1. 目：黒目が澄んでふっくらしている（濁り・充血はNG）\n2. エラ：鮮やかな赤色\n3. お腹：ハリがあり破れていない\n4. 体表：ツヤがありウロコが剥がれていない", en: "1. Eyes: Clear & plump\n2. Gills: Bright red\n3. Belly: Firm & unbroken\n4. Skin: Glossy with intact scales", zhHans: "1. 眼球清澈饱满\n2. 鱼鳃鲜红\n3. 鱼腹紧实未破\n4. 体表光亮鱼鳞完整", zhHant: "1. 眼球清澈飽滿\n2. 魚鰓鮮紅\n3. 魚腹緊實未破\n4. 體表光亮魚鱗完整")
            ),
            KnowledgeSection(
                heading: LocalizedText(ja: "「刺身用」と「加熱用」の決定的な違い", en: "Sashimi-Grade vs. Cooking-Grade", zhHans: "“刺身用”与“加热用”的本质区别", zhHant: "「生魚片用」與「加熱用」的本質區別"),
                body: LocalizedText(ja: "「刺身用」は流通段階から生食前提の温度管理・検査を経ています。どんなに見た目が綺麗でも「加熱用」表記の魚は生食せず、焼き・煮付け・フライで楽しみましょう。", en: "Sashimi-grade fish undergo strict cold-chain handling for raw eating. Always cook fish labeled for cooking.", zhHans: "刺身级经过严格生食冷链管理；标注加热用的鱼无论多新鲜都请熟食。", zhHant: "生魚片級經過嚴格生食冷鏈管理；標註加熱用的魚無論多新鮮都請熟食。")
            )
        ]
    )
}
