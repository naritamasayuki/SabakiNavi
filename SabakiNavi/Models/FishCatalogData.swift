import Foundation

/// スーパーで買える初心者向け定番魚のマスターカタログ
enum FishCatalogData {
    static let allFish: [FishSpecies] = [
        aji,
        iwashi,
        saba,
        sanma,
        madai,
        karei,
        surumeika,
        salmon
    ] + FishCatalogExtendedDataA.species + FishCatalogExtendedDataB.species + FishCatalogFamilyFishingData.species + FishCatalogAnglerData.species

    static func fish(byId id: String) -> FishSpecies? {
        allFish.first { $0.id == id }
    }

    /// 指定月に旬を迎える魚種一覧を返す（初心者おすすめ順）
    static func seasonalFish(for month: Int) -> [FishSpecies] {
        allFish
            .filter { $0.isInSeason(month: month) }
            .sorted { lhs, rhs in
                if lhs.isBeginnerRecommended != rhs.isBeginnerRecommended {
                    return lhs.isBeginnerRecommended
                }
                return lhs.difficulty.rawValue < rhs.difficulty.rawValue
            }
    }

    /// 料理カテゴリから対応する（魚種・ルート）の組み合わせを逆引きする
    static func routes(for category: DishCategory) -> [(fish: FishSpecies, route: FilletingRoute)] {
        allFish.flatMap { fish in
            fish.routes
                .filter { $0.dishCategory == category || $0.additionalDishCategories.contains(category) }
                .map { (fish: fish, route: $0) }
        }
    }

    /// ひらがな・カタカナ・全角半角・英語・料理名を横断して柔軟に検索する
    static func search(query rawQuery: String, sourceFilter: FishAcquisitionSource? = nil) -> [FishSpecies] {
        let trimmed = rawQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty {
            guard let sourceFilter else { return allFish }
            return allFish.filter { $0.resolvedAcquisitionSources.contains(sourceFilter) }
        }

        let normalizedQuery = normalizeForSearch(trimmed)
        // 検索語入力時は入手シーンフィルタを解除し、全20魚種から漏れなくヒットさせる
        return allFish.filter { fish in
            var haystacks: [String] = [
                fish.id,
                fish.name.ja,
                fish.name.en,
                fish.name.zhHans,
                fish.name.zhHant,
                fish.subtitle.ja,
                fish.subtitle.en,
                extraSearchAliases[fish.id] ?? ""
            ]
            haystacks.append(contentsOf: fish.routes.map { $0.routeTitle.ja })
            haystacks.append(contentsOf: fish.routes.map { $0.routeTitle.en })
            return haystacks.contains { normalizeForSearch($0).contains(normalizedQuery) }
        }
    }

    /// ひらがな→カタカナ変換・全角→半角・小文字化で揺れを吸収する
    private static func normalizeForSearch(_ text: String) -> String {
        let lower = text.lowercased()
        let katakana = lower.applyingTransform(.hiraganaToKatakana, reverse: false) ?? lower
        return katakana.applyingTransform(.fullwidthToHalfwidth, reverse: false) ?? katakana
    }

    /// 子どもや親がひらがな・別名で検索しやすい別名辞書
    private static let extraSearchAliases: [String: String] = [
        "aji": "あじ 鯵 さしみ ふらい なめろう なんばんづけ つみれ",
        "iwashi": "いわし 鰯 てびらき つみれ につけ なめろう うめに なんばんづけ かんろに",
        "saba": "さば 鯖 みそに しおやき なんばんづけ つみれ",
        "sanma": "さんま 秋刀魚 しおやき かんろに つみれ",
        "madai": "たい まだい 鯛 真鯛 たいめし さしみ",
        "karei": "かれい 鰈 につけ からあげ むにえる",
        "surumeika": "いか するめいか 烏賊 わぎり につけ さしみ",
        "salmon": "さけ しゃけ サーモン 鮭 むにえる ふらい あらじる すじこ いくら しらこ なんばんづけ",
        "buri": "ぶり はまち いなだ 鰤 てりやき ぶりだいこん さしみ",
        "katsuo": "かつお 鰹 たたき たつたあげ につけ さしみ",
        "hokke": "ほっけ ひらき むにえる ふらい なんばんづけ つみれ",
        "tara": "たら 鱈 なべ むにえる ふらい しらこ たち まこ きも なんばんづけ つみれ",
        "kinmedai": "きんめだい きんめ たい 金目鯛 につけ",
        "tachiuo": "たちうお 太刀魚 しおやき つつぎり たつたあげ てんぷら さしみ につけ",
        "kawahagi": "かわはぎ 皮剥 なべ につけ からあげ さしみ きも",
        "kasago": "かさご めばる 根魚 につけ からあげ かんろに なんばんづけ",
        "madako": "たこ まだこ 蛸 しおもみ ゆでだこ さしみ からあげ",
        "shrimp": "えび 海老 ぶらっくたいがー あかえび えびふらい てんぷら せわた さしみ からあげ",
        "shirogisu": "きす しろぎす てんぷら ちょいなげ なんばんづけ",
        "haze": "はぜ まはぜ からあげ てんぷら かんろに なんばんづけ"
    ]

    // MARK: - 1. マアジ（アジ）
    static let aji = FishSpecies(
        id: "aji",
        name: LocalizedText(ja: "マアジ（アジ）", en: "Japanese Horse Mackerel (Aji)", zhHans: "竹荚鱼（真鲹）", zhHant: "竹莢魚（真鰺）"),
        subtitle: LocalizedText(
            ja: "初めての三枚おろしに最適！スーパーで通年手に入る定番魚",
            en: "Best starter fish for 3-piece filleting, available year-round",
            zhHans: "最适合新手练习三片切的超市常备鱼",
            zhHant: "最適合新手練習三片切的超市常備魚"
        ),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [4, 5, 6, 7, 8],
        themeHexColor: "#0E6BA8",
        safetyInfo: SafetyInfo(
            anisakisRisk: .medium,
            guttingUrgency: LocalizedText(
                ja: "買ってきたらなるべく当日中に内臓を取り除くと鮮度と安全性を保てます。",
                en: "Gut on the day of purchase to maintain freshness and reduce parasite migration.",
                zhHans: "买回后建议当天去除内脏，以保持新鲜并降低寄生虫风险。",
                zhHant: "買回後建議當天去除內臟，以保持新鮮並降低寄生蟲風險。"
            ),
            rawEatingNote: LocalizedText(
                ja: "「刺身用」と表示された丸魚を使用してください。腹側の薄い身と表面を目視確認し、アニサキスがいないかチェックします。",
                en: "Use fish labeled 'sashimi-grade'. Visually inspect the belly meat and surface for parasites.",
                zhHans: "请选用标注“刺身用”的鲜鱼，并目视检查鱼腹肉与表面。",
                zhHant: "請選用標註「生魚片用」的鮮魚，並目視檢查魚腹肉與表面。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "背骨の下にある赤黒い血合いに包丁の先で切れ目を入れ、流水と歯ブラシ（または指の腹）で綺麗に洗い流すと生臭さが激減します。",
                en: "Score the dark bloodline along the spine and rinse cleanly under cold running water.",
                zhHans: "在脊椎下的暗红血合处划开，用冷水配合指腹或小刷子洗净即可大幅去腥。",
                zhHant: "在脊椎下的暗紅血合處劃開，用冷水配合指腹或小刷子洗淨即可大幅去腥。"
            ),
            freshnessCheck: LocalizedText(
                ja: "黒目が澄んでいて、お腹が銀色に張りがあり、エラが鮮やかな赤色のものを選びましょう。",
                en: "Choose fish with clear eyes, firm shiny silver bellies, and bright red gills.",
                zhHans: "挑选眼球清澈、鱼腹饱满有光泽、鱼鳃鲜红的鱼。",
                zhHant: "挑選眼球清澈、魚腹飽滿有光澤、魚鰓鮮紅的魚。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "aji-sashimi",
                dishCategory: .sashimi,
                routeTitle: LocalizedText(ja: "刺身（三枚おろし）", en: "Sashimi (3-Piece Fillet)", zhHans: "刺身（三片切）", zhHant: "生魚片（三片切）"),
                estimatedMinutes: 8,
                steps: [
                    FilletingStep(
                        id: "aji-sashimi-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ウロコを取る", en: "Remove Scales", zhHans: "刮去鱼鳞", zhHant: "刮去魚鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "【こどもチャレンジOK！】ペットボトルのキャップ（または三徳包丁の背）を使い、しっぽから頭に向かってウロコを優しくこすり落とします。ボウルに水を張って中で行うと飛び散りません。",
                            en: "KIDS CAN TRY! Scrape scales gently from tail to head using a plastic bottle cap (or back of a Santoku knife) inside a bowl of water.",
                            zhHans: "【小朋友可试试！】用塑料瓶盖（或菜刀背）从尾向头轻轻刮去鱼鳞，在水中操作不会飞溅。",
                            zhHant: "【小朋友可試試！】用塑膠瓶蓋（或菜刀背）從尾向頭輕輕刮去魚鱗，在水中操作不會飛濺。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "出刃包丁の刃先を使い、尾から頭へウロコを軽く引いて落とします。",
                            en: "Use the tip of a Deba knife to lightly scrape scales from tail to head.",
                            zhHans: "用出刃刀尖从尾向头轻刮去鱼鳞。",
                            zhHant: "用出刃刀尖從尾向頭輕刮去魚鱗。"
                        ),
                        tip: LocalizedText(
                            ja: "ヒレのまわりも忘れずに優しくこすりましょう。終わったら水でサッと洗い流します。",
                            en: "Don't forget around the fins, then rinse cleanly under cold water.",
                            zhHans: "鱼鳍周围也别忘了轻轻刮净，最后冷水冲洗。",
                            zhHant: "魚鰭周圍也別忘了輕輕刮淨，最後冷水沖洗。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "キャップでOK！安全", en: "Bottle Cap Safe!", zhHans: "瓶盖刮鳞超安全！", zhHant: "瓶蓋刮鱗超安全！"),
                            cutInstruction: LocalizedText(ja: "尾から頭へ優しくウロコをこする", en: "Rub scales gently from tail to head", zhHans: "从尾向头轻轻刮净鱼鳞", zhHant: "從尾向頭輕輕刮淨魚鱗"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "aji-sashimi-2-zeigo",
                        stepNumber: 2,
                        title: LocalizedText(ja: "ゼイゴ（尾のかたいトゲ）を削ぎ落とす", en: "Shave Off Zeigo (Hard Tail Scutes)", zhHans: "削去尾部硬棱鳞（Zeigo）", zhHant: "削去尾部硬稜鱗（Zeigo）"),
                        beginnerInstruction: LocalizedText(
                            ja: "アジのしっぽの付け根には「ゼイゴ」という硬くてギザギザしたトゲの列があります。頭を左・尾を右に置き、三徳包丁をまな板とほぼ平行に寝かせ、尾の付け根から体の真ん中（頭側）へ向かって小刻みにジグザグ動かして薄く削ぎ落とします（裏側も同様に）。",
                            en: "Near the tail, Aji has a hard jagged ridge called 'zeigo'. Place the head to the left and tail to the right, lay your Santoku knife almost flat (10°), and shave the strip thinly from the tail toward the midsection with gentle sawing motions on both sides.",
                            zhHans: "竹荚鱼尾部侧面有一排硬硬的锯齿状棱鳞。鱼头朝左、鱼尾朝右摆放，将菜刀几乎平贴鱼身（10°），从鱼尾根部朝鱼身中段轻轻锯切削去这层硬皮（两面都要去）。",
                            zhHant: "竹莢魚尾部側面有一排硬硬的鋸齒狀稜鱗。魚頭朝左、魚尾朝右擺放，將菜刀幾乎平貼魚身（10°），從魚尾根部朝魚身中段輕輕鋸切削去這層硬皮（兩面都要去）。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "頭を左・尾を右に置き、ゼイゴを尾の付け根から中ほどへ向かって刃を平行に当て、身に深く入れすぎないよう薄く削ぎ落とします。",
                            en: "Place the head to the left and tail to the right; keep the Deba blade flat and shave the zeigo scutes thinly from tail toward midsection.",
                            zhHans: "鱼头朝左、鱼尾朝右，刀刃平贴鱼身，从尾部向中段薄薄削去硬棱鳞。",
                            zhHant: "魚頭朝左、魚尾朝右，刀刃平貼魚身，從尾部向中段薄薄削去硬稜鱗。"
                        ),
                        tip: LocalizedText(
                            ja: "ゼイゴは尾に向かって生えているので「尾→体（頭側）」へ削ぐのが正解！頭を左・尾を右にすると包丁の刃が自然に向いて安全です。",
                            en: "Zeigo scutes point toward the tail, so always shave from tail to body! Placing head-left, tail-right aligns the blade safely.",
                            zhHans: "硬棱鳞朝向鱼尾生长，因此要「从尾向鱼身」削！鱼头朝左、鱼尾朝右摆放最顺手安全。",
                            zhHant: "硬稜鱗朝向魚尾生長，因此要「從尾向魚身」削！魚頭朝左、魚尾朝右擺放最順手安全。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.zeigoRemoval),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 10°（寝かせる）", en: "Angle 10° (Flat)", zhHans: "下刀角度 10°（平贴）", zhHant: "下刀角度 10°（平貼）"),
                            cutInstruction: LocalizedText(ja: "頭を左・尾を右に置き、尾→体へ薄く削ぐ", en: "Head left, tail right: shave tail → body", zhHans: "头左尾右，从尾向鱼身薄削", zhHant: "頭左尾右，從尾向魚身薄削"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "aji-sashimi-2",
                        stepNumber: 3,
                        title: LocalizedText(ja: "頭を落として内臓を取る", en: "Remove Head & Guts", zhHans: "去头去内脏", zhHant: "去頭去內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "胸ビレの後ろに斜めに切れ目を入れます。キッチンバサミで腹を肛門まで切り開き、内臓をかき出して冷水で血合いを洗い流します。",
                            en: "Cut diagonally behind the pectoral fin. Use kitchen shears to open the belly to the vent, scoop out guts, and rinse the bloodline thoroughly.",
                            zhHans: "在胸鳍后方斜切去头。用厨房剪从腹部剪开至肛门，掏净内脏并用冷水洗净血合。",
                            zhHant: "在胸鰭後方斜切去頭。用料理剪從腹部剪開至肛門，掏淨內臟並用冷水洗淨血合。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胸ビレの後ろから中骨に当たるまで切り込み、裏返して同様に切り頭を落とします。腹を切り開いて内臓を取り、血合いに切れ目を入れて流水で洗います。",
                            en: "Cut behind the pectoral fin to the spine on both sides to remove the head. Slit the belly, remove guts, and wash the bloodline.",
                            zhHans: "从胸鳍后方两面斜切去头，剖腹去内脏并划开血合冲洗。",
                            zhHant: "從胸鰭後方兩面斜切去頭，剖腹去內臟並劃開血合沖洗。"
                        ),
                        tip: LocalizedText(
                            ja: "洗った後はキッチンペーパーで水気を完全に拭き取ると、身が水っぽくなりません。",
                            en: "Pat dry completely with paper towels after rinsing to prevent soggy sashimi.",
                            zhHans: "洗净后务必用厨房纸彻底吸干水分，鱼肉才不易发腥。",
                            zhHant: "洗淨後務必用廚房紙徹底吸乾水分，魚肉才不易發腥。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.headCut),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "斜め 45° / ハサミOK", en: "45° Diagonal / Shears OK", zhHans: "斜切 45° / 可用剪刀", zhHant: "斜切 45° / 可用剪刀"),
                            cutInstruction: LocalizedText(ja: "胸ビレの後ろに沿って斜めカット", en: "Cut diagonally behind pectoral fin", zhHans: "沿胸鳍后方斜切", zhHant: "沿胸鰭後方斜切"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "aji-sashimi-3",
                        stepNumber: 4,
                        title: LocalizedText(ja: "中骨に沿って三枚におろす", en: "Fillet Along the Spine (3-Piece)", zhHans: "沿主骨三片切", zhHant: "沿主骨三片切"),
                        beginnerInstruction: LocalizedText(
                            ja: "まず腹側・背側の皮に浅くガイド線を入れてから、三徳包丁を中骨にコツコツ当てながら滑らせます。尾の付け根を切り離して片身を外し、反対側も同様に。",
                            en: "Score shallow guide lines along belly and back, then glide your Santoku knife directly over the spine bones. Repeat on the flip side.",
                            zhHans: "先沿鱼腹与鱼背浅划引导线，再让菜刀紧贴鱼骨滑切取下鱼柳，翻面重复。",
                            zhHant: "先沿魚腹與魚背淺劃引導線，再讓菜刀緊貼魚骨滑切取下魚柳，翻面重複。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹→背の順に中骨まで切り込み、尾側から刃を貫通させて中骨の上を滑らせます。反対側も背→腹の順に切り離します。",
                            en: "Cut belly then back to the spine, pierce through near the tail, and glide along the bone. Flip and repeat back then belly.",
                            zhHans: "按腹到背的顺序切至主骨，贴骨顺势推切分离鱼肉，翻面同法。",
                            zhHant: "按腹到背的順序切至主骨，貼骨順勢推切分離魚肉，翻面同法。"
                        ),
                        tip: LocalizedText(
                            ja: "包丁が「コツコツ」と骨に当たる音・感触を頼りにすると身が骨に残りにくくなります。",
                            en: "Feel the blade gently tapping the spine bones as your guide.",
                            zhHans: "感受刀刃轻轻贴着骨头滑动的触感，能减少鱼肉残留。",
                            zhHant: "感受刀刃輕輕貼著骨頭滑動的觸感，能減少魚肉殘留。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "中骨に平行 5°", en: "Parallel to Spine 5°", zhHans: "平行鱼骨 5°", zhHant: "平行魚骨 5°"),
                            cutInstruction: LocalizedText(ja: "背と腹から中骨に沿って滑らせる", en: "Glide from back & belly along spine", zhHans: "从背腹两侧贴紧主骨滑切", zhHant: "從背腹兩側貼緊主骨滑切"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "aji-sashimi-4",
                        stepNumber: 5,
                        title: LocalizedText(ja: "腹骨をすき取り、皮を手でむく", en: "Trim Rib Bones & Peel Skin", zhHans: "片去腹骨并手剥鱼皮", zhHant: "片去腹骨並手剝魚皮"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹骨は包丁を寝かせて薄く削ぎ落とします。アジの皮は頭側の端を指でつまみ、身を押さえながら尾に向かってゆっくり引くと包丁なしで綺麗にむけます！",
                            en: "Shave off the rib bones thinly. Pinch the skin at the head end and peel gently toward the tail by hand—no knife needed for Aji skin!",
                            zhHans: "平刀薄削去腹骨。竹荚鱼皮只需从头端捏住，用手向尾端轻拉即可完整剥下！",
                            zhHant: "平刀薄削去腹骨。竹莢魚皮只需從頭端捏住，用手向尾端輕拉即可完整剝下！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨を逆さ包丁ですき取り、中央の血合い骨は骨抜きで抜きます。皮は頭側から指で丁寧に引き剥がします。",
                            en: "Trim rib bones cleanly, pluck pin bones with tweezers, and peel the skin from head to tail.",
                            zhHans: "片去腹骨，用鱼骨夹拔除中间小刺，再从头端剥皮。",
                            zhHant: "片去腹骨，用魚骨夾拔除中間小刺，再從頭端剝皮。"
                        ),
                        tip: LocalizedText(
                            ja: "皮を引くときに身が割れそうなら、親指で身をしっかりまな板に押さえて少しずつ引きましょう。",
                            en: "Hold the fillet firmly against the board with your thumb while peeling.",
                            zhHans: "剥皮时用拇指按住鱼肉，分小段慢慢拉更不容易破损。",
                            zhHant: "剝皮時用拇指按住魚肉，分小段慢慢拉更不容易破損。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "指で皮むきOK / 15°", en: "Hand Peel OK / 15°", zhHans: "可手剥鱼皮 / 15°", zhHant: "可手剝魚皮 / 15°"),
                            cutInstruction: LocalizedText(ja: "頭側から尾側へゆっくり皮を引く", en: "Peel skin slowly from head to tail", zhHans: "从头向尾缓慢剥离鱼皮", zhHant: "從頭向尾緩慢剝離魚皮"),
                            allowsKitchenShears: false
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【アニサキス目視チェック】刺身にする前に、腹側の薄い身と表面を明るい光の下でじっくり目視確認してください。",
                            en: "ANISAKIS CHECK: Before serving raw, carefully inspect the belly flesh under bright light.",
                            zhHans: "【寄生虫目视检查】生食前请在明亮光线下仔细检查鱼腹肉与表面。",
                            zhHant: "【寄生蟲目視檢查】生食前請在明亮光線下仔細檢查魚腹肉與表面。"
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "aji-fry",
                dishCategory: .fry,
                additionalDishCategories: [.kanroniNanban],
                routeTitle: LocalizedText(ja: "アジフライ（背開き）", en: "Aji Fry (Back Butterfly)", zhHans: "炸竹荚鱼排（背开）", zhHant: "炸竹莢魚排（背開）"),
                estimatedMinutes: 9,
                steps: [
                    FilletingStep(
                        id: "aji-fry-scale",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ウロコを取る", en: "Remove Scales", zhHans: "刮除鱼鳞", zhHant: "刮除魚鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "三徳包丁の刃先を魚体に対して90°に立て、尾から頭に向かって優しくなでるように細かいウロコを落とします。",
                            en: "Hold your Santoku blade upright at 90° and gently scrape scales from tail to head on both sides.",
                            zhHans: "将菜刀立起90°，从鱼尾向鱼头方向轻轻刮除细鳞，两面都要处理。",
                            zhHant: "將菜刀立起90°，從魚尾向魚頭方向輕輕刮除細鱗，兩面都要處理。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "出刃包丁の刃先を使い、尾から頭に向かって細かいウロコを優しくこそぎ落とします。",
                            en: "Use the tip of your Deba knife to scrape fine scales gently from tail to head.",
                            zhHans: "用出刃刀尖从尾向头轻轻刮净细鳞。",
                            zhHant: "用出刃刀尖從尾向頭輕輕刮淨細鱗。"
                        ),
                        tip: LocalizedText(
                            ja: "背ビレや胸ビレの付け根にウロコが残りやすいので、軽く水をかけながら行うと飛び散りません。",
                            en: "Rinse lightly while scaling to keep scales from flying around.",
                            zhHans: "鱼鳍根部最容易残留鱼鳞，边冲细水边刮不会乱飞。",
                            zhHant: "魚鰭根部最容易殘留魚鱗，邊沖細水邊刮不會亂飛。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 90°（立てる）", en: "Blade Angle 90°", zhHans: "刀刃角度 90°（立起）", zhHant: "刀刃角度 90°（立起）"),
                            cutInstruction: LocalizedText(ja: "尾→頭へ優しくこそぐ", en: "Scrape tail → head", zhHans: "从尾向头轻轻刮", zhHant: "從尾向頭輕輕刮"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "aji-fry-zeigo",
                        stepNumber: 2,
                        title: LocalizedText(ja: "ゼイゴを取る", en: "Remove Zeigo (Hard Scutes)", zhHans: "去除硬棱鳞（Zeigo）", zhHant: "去除硬稜鱗（Zeigo）"),
                        beginnerInstruction: LocalizedText(
                            ja: "アジの頭を左・尾を右に置き、尾の付け根から包丁を寝かせて入れ、小刻みに動かしながら頭側へ薄く削ぎ取ります。裏面も同様に！",
                            en: "Place head left, tail right. Slide the blade flat under the spiny lateral ridge from tail toward body with gentle sawing motions on both sides.",
                            zhHans: "鱼头朝左鱼尾朝右，贴着尾部硬棱鳞平刀片入，小幅来回推进削至鱼身中段，翻面同法！",
                            zhHant: "魚頭朝左魚尾朝右，貼著尾部硬稜鱗平刀片入，小幅來回推進削至魚身中段，翻面同法！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "尾の付け根から包丁の刃元を当て、皮スレスレを平行に滑らせて両面の硬いゼイゴを削ぎ落とします。",
                            en: "Slice flat just beneath the hard lateral scutes from tail toward head on both sides.",
                            zhHans: "从尾端起刀贴皮平削，将两面硬棱鳞片干净。",
                            zhHant: "從尾端起刀貼皮平削，將兩面硬稜鱗片乾淨。"
                        ),
                        tip: LocalizedText(
                            ja: "フライにしたときも硬いゼイゴを取っておくと口当たりが格段に良くなります。",
                            en: "Removing zeigo makes fried Aji much nicer to bite into!",
                            zhHans: "炸鱼排前去掉硬棱鳞，吃起来口感会好很多。",
                            zhHant: "炸魚排前去掉硬稜鱗，吃起來口感會好很多。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.zeigoRemoval),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 10°（寝かせる）", en: "Angle 10° (Flat)", zhHans: "下刀角度 10°（平贴）", zhHant: "下刀角度 10°（平貼）"),
                            cutInstruction: LocalizedText(ja: "頭を左・尾を右に置き、尾→体へ薄く削ぐ", en: "Head left, tail right: shave tail → body", zhHans: "头左尾右，从尾向鱼身薄削", zhHant: "頭左尾右，從尾向魚身薄削"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "aji-fry-1",
                        stepNumber: 3,
                        title: LocalizedText(ja: "頭を落として内臓を洗う", en: "Remove Head & Clean Belly", zhHans: "去头洗净内脏", zhHant: "去頭洗淨內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "胸ビレの後ろから斜め45°に頭を落とし、キッチンバサミで腹を小さく開いて内臓をかき出します。血合いを洗い流し、尾ビレは残します。",
                            en: "Cut off the head at 45° behind the pectoral fin, open the belly slightly with shears to rinse out guts & bloodline, keeping the tail fin intact.",
                            zhHans: "沿胸鳍后方斜切45°去头，用厨房剪稍微剪开鱼腹洗净内脏与血合，保留尾鳍。",
                            zhHant: "沿胸鰭後方斜切45°去頭，用料理剪稍微剪開魚腹洗淨內臟與血合，保留尾鰭。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胸ビレの後ろから斜めに切り込んで頭を落とし、腹を最小限に開いて内臓と血合いを綺麗に洗い流します。",
                            en: "Remove head diagonally behind pectoral fin and clean guts & bloodline while preserving the belly seam.",
                            zhHans: "斜切去头后尽量少破腹，掏出内脏并冲洗血合。",
                            zhHant: "斜切去頭後盡量少破腹，掏出內臟並沖洗血合。"
                        ),
                        tip: LocalizedText(
                            ja: "腹の皮を繋げておくと、背開きにしたときに綺麗なハート型になります。",
                            en: "Keep the belly skin connected so it opens into a clean butterfly shape.",
                            zhHans: "保留腹部皮相连，背开后会呈现漂亮的蝴蝶形。",
                            zhHant: "保留腹部皮相連，背開後會呈現漂亮的蝴蝶形。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.headCut),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "斜め 45° / 尾は残す", en: "45° / Keep Tail", zhHans: "斜切 45° / 留尾", zhHant: "斜切 45° / 留尾"),
                            cutInstruction: LocalizedText(ja: "胸ビレ後ろを斜め切り・尾ビレは残す", en: "Cut behind fin, keep tail fin", zhHans: "胸鳍后斜切・保留尾鳍", zhHant: "胸鰭後斜切・保留尾鰭"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "aji-fry-2",
                        stepNumber: 4,
                        title: LocalizedText(ja: "背中から開く（背開き）", en: "Butterfly Open from the Back", zhHans: "从鱼背剖开", zhHant: "從魚背剖開"),
                        beginnerInstruction: LocalizedText(
                            ja: "背中側（背ビレの下）から包丁を水平（5°）に入れ、中骨に当てながら腹の皮1枚を残して本のようにパカッと開きます。反対側も中骨の下へ包丁を通します。",
                            en: "Slice horizontally (5°) from the back along the spine, leaving the belly skin intact like opening a book, then pass the blade beneath the spine.",
                            zhHans: "从鱼背水平（5°）沿主骨切入，留腹皮不切断像翻书一样展开，再将刀穿入主骨下方分离。",
                            zhHant: "從魚背水平（5°）沿主骨切入，留腹皮不切斷像翻書一樣展開，再將刀穿入主骨下方分離。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背から中骨に沿って水平に開き、中骨の下にも刃を入れて尾の付け根まで切り開きます。",
                            en: "Open horizontally from the back along the spine and separate the flesh beneath the spine up to the tail.",
                            zhHans: "从背沿主骨水平切开，并在主骨下方片至尾端。",
                            zhHant: "從背沿主骨水平切開，並在主骨下方片至尾端。"
                        ),
                        tip: LocalizedText(
                            ja: "腹側を貫通させないよう、指先で腹の厚みを確かめながら刃を止めると失敗しません。",
                            en: "Feel the belly edge with your fingers so you don't cut through the belly skin.",
                            zhHans: "用指尖感受腹部厚度停刀，就不会把腹皮切断。",
                            zhHant: "用指尖感受腹部厚度停刀，就不會把腹皮切斷。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.backOpen),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "背から水平 5°", en: "Back Horizontal 5°", zhHans: "背部水平 5°", zhHant: "背部水平 5°"),
                            cutInstruction: LocalizedText(ja: "腹皮を残して中骨に沿って開く", en: "Open along spine keeping belly skin", zhHans: "留腹皮沿主骨展开", zhHant: "留腹皮沿主骨展開"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "aji-fry-backbone",
                        stepNumber: 5,
                        title: LocalizedText(ja: "中骨を切り外す", en: "Remove the Center Spine", zhHans: "剪除中骨", zhHant: "剪除中骨"),
                        beginnerInstruction: LocalizedText(
                            ja: "開いた身の真ん中に浮いた中骨を軽く持ち上げ、尾ビレの付け根でキッチンバサミを使ってパチンと切り離して取り除きます。",
                            en: "Gently lift the separated center spine and snip it off cleanly at the base of the tail fin with kitchen shears.",
                            zhHans: "轻轻提起分离的中骨，在尾鳍根部用厨房剪剪断取出即可。",
                            zhHant: "輕輕提起分離的中骨，在尾鰭根部用料理剪剪斷取出即可。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "中骨の下を完全に切り離したら、尾の付け根に包丁の刃元を当てて中骨だけを断ち切ります。",
                            en: "Snap or cut the separated spine off cleanly right at the base of the tail fin.",
                            zhHans: "完全分离中骨后，在尾端处切断取出中骨。",
                            zhHant: "完全分離中骨後，在尾端處切斷取出中骨。"
                        ),
                        tip: LocalizedText(
                            ja: "キッチンバサミを使うと尾ビレを切り落とす失敗がなく、包丁も傷みません。",
                            en: "Using kitchen shears avoids accidentally cutting off the tail fin and saves your blade.",
                            zhHans: "用厨房剪不易误剪掉尾鳍，也能保护刀刃。",
                            zhHant: "用料理剪不易誤剪掉尾鰭，也能保護刀刃。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.backOpen),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "ハサミで根元カット", en: "Snip Tail Bone Base", zhHans: "剪刀剪断尾骨", zhHant: "剪刀剪斷尾骨"),
                            cutInstruction: LocalizedText(ja: "尾の付け根で中骨だけを切り外す", en: "Snip center spine at tail base", zhHans: "在尾端剪断中骨", zhHant: "在尾端剪斷中骨"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "aji-fry-3",
                        stepNumber: 6,
                        title: LocalizedText(ja: "腹骨を取って下味準備", en: "Trim Rib Bones & Season", zhHans: "去腹骨准备裹粉", zhHant: "去腹骨準備裹粉"),
                        beginnerInstruction: LocalizedText(
                            ja: "左右の腹骨を包丁を15°に寝かせて薄くすき取るか、キッチンバサミで切り落とします。水分をしっかり拭いて塩コショウすれば衣付けの準備完了！",
                            en: "Trim the rib bones thinly at 15° with a knife or shears, pat dry, and season with salt and pepper.",
                            zhHans: "斜15°薄片或用厨房剪去除两侧腹骨，吸干水分撒盐胡椒即可裹粉油炸。",
                            zhHant: "斜15°薄片或用料理剪去除兩側腹骨，吸乾水分撒鹽胡椒即可裹粉油炸。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "左右の腹骨を丁寧にすき取り、中央の太い小骨を骨抜きで抜いて水気を拭きます。",
                            en: "Shave both sets of rib bones and pull any thick pin bones, then pat dry.",
                            zhHans: "仔细片去两侧腹骨并拔除粗小刺，吸干水分。",
                            zhHant: "仔細片去兩側腹骨並拔除粗小刺，吸乾水分。"
                        ),
                        tip: LocalizedText(
                            ja: "フライにするので皮はむかなくてOK！皮付きの方が旨味が逃げません。",
                            en: "Keep the skin on for frying—it locks in juicy flavor!",
                            zhHans: "炸鱼排无需去皮，带皮更香更嫩！",
                            zhHant: "炸魚排無需去皮，帶皮更香更嫩！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 15° / ハサミOK", en: "Angle 15° / Shears OK", zhHans: "角度 15° / 可用剪刀", zhHant: "角度 15° / 可用剪刀"),
                            cutInstruction: LocalizedText(ja: "腹骨に沿って薄く削ぐ", en: "Shave thinly along rib bones", zhHans: "贴着腹骨薄削", zhHant: "貼著腹骨薄削"),
                            allowsKitchenShears: true
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "aji-namero",
                dishCategory: .namero,
                additionalDishCategories: [.meatballs],
                routeTitle: LocalizedText(ja: "なめろう・つみれ（三枚おろし＋たたき）", en: "Namero / Meatballs (Minced)", zhHans: "味噌剁竹荚鱼泥・鱼丸", zhHant: "味噌剁竹莢魚泥・魚丸"),
                estimatedMinutes: 11,
                steps: [
                    FilletingStep(
                        id: "aji-namero-scale",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ウロコを取る", en: "Remove Scales", zhHans: "刮除鱼鳞", zhHant: "刮除魚鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "三徳包丁の刃先を90°に立て、尾から頭に向かって細かいウロコを優しくこそぎ落とします。",
                            en: "Hold your Santoku blade upright at 90° and gently scrape fine scales from tail to head.",
                            zhHans: "将菜刀立起90°，从尾向头轻轻刮净细鳞。",
                            zhHant: "將菜刀立起90°，從尾向頭輕輕刮淨細鱗。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "出刃包丁の刃先を使い、尾から頭へ向かってウロコを落とします。",
                            en: "Scrape scales gently from tail to head with your Deba knife.",
                            zhHans: "用出刃刀尖从尾向头刮净鱼鳞。",
                            zhHant: "用出刃刀尖從尾向頭刮淨魚鱗。"
                        ),
                        tip: LocalizedText(
                            ja: "生食するなめろうは雑菌や臭みを防ぐため、最初にウロコとヌメリを綺麗に落とすのが大切です。",
                            en: "Since Namero is served raw, cleaning scales and slime first keeps it fresh and clean.",
                            zhHans: "生食鱼泥前先仔细去掉鱼鳞与黏液，口感更鲜美。",
                            zhHant: "生食魚泥前先仔細去掉魚鱗與黏液，口感更鮮美。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 90°（立てる）", en: "Blade Angle 90°", zhHans: "刀刃角度 90°（立起）", zhHant: "刀刃角度 90°（立起）"),
                            cutInstruction: LocalizedText(ja: "尾→頭へ優しくこそぐ", en: "Scrape tail → head", zhHans: "从尾向头轻轻刮", zhHant: "從尾向頭輕輕刮"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "aji-namero-zeigo",
                        stepNumber: 2,
                        title: LocalizedText(ja: "ゼイゴを取る", en: "Remove Zeigo (Hard Scutes)", zhHans: "去除硬棱鳞（Zeigo）", zhHant: "去除硬稜鱗（Zeigo）"),
                        beginnerInstruction: LocalizedText(
                            ja: "頭を左・尾を右に置き、尾の付け根から包丁を10°に寝かせて入れ、両面の硬いゼイゴを薄く削ぎ取ります。",
                            en: "Place head left, tail right. Slide the blade flat at 10° from tail toward body to shave off hard scutes on both sides.",
                            zhHans: "头左尾右，从尾端平刀（10°）片去两面硬棱鳞。",
                            zhHant: "頭左尾右，從尾端平刀（10°）片去兩面硬稜鱗。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "尾側から包丁を平行に入れ、両面のゼイゴを削ぎ落とします。",
                            en: "Shave off the hard lateral scutes cleanly on both sides.",
                            zhHans: "从尾端平削去除两面硬棱鳞。",
                            zhHant: "從尾端平削去除兩面硬稜鱗。"
                        ),
                        tip: LocalizedText(
                            ja: "ゼイゴを取っておくと後の皮むきで身が引っかからず綺麗に剥がれます。",
                            en: "Removing zeigo makes peeling the skin smooth in the later step.",
                            zhHans: "去净硬棱鳞后，后续剥鱼皮会更顺畅。",
                            zhHant: "去淨硬稜鱗後，後續剝魚皮會更順暢。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.zeigoRemoval),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 10°（寝かせる）", en: "Angle 10° (Flat)", zhHans: "下刀角度 10°（平贴）", zhHant: "下刀角度 10°（平貼）"),
                            cutInstruction: LocalizedText(ja: "尾→体へ薄く削ぐ", en: "Shave tail → body", zhHans: "从尾向鱼身薄削", zhHant: "從尾向魚身薄削"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "aji-namero-headgut",
                        stepNumber: 3,
                        title: LocalizedText(ja: "頭を落として内臓を取る", en: "Remove Head & Guts", zhHans: "去头去内脏", zhHant: "去頭去內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "胸ビレの後ろに斜め45°で包丁を入れて頭を落とし、腹を開いて内臓・血合いを洗い、水気を完全に拭き取ります。",
                            en: "Cut diagonally at 45° behind the pectoral fin to remove head, clean guts & bloodline, and pat completely dry.",
                            zhHans: "胸鳍后斜切45°去头，剖腹去内脏洗净血合并擦干水分。",
                            zhHant: "胸鰭後斜切45°去頭，剖腹去內臟洗淨血合併擦乾水分。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胸ビレの後ろから中骨を断って頭を落とし、腹の血合いを流水で洗って拭き取ります。",
                            en: "Remove head behind pectoral fin, rinse guts & bloodline thoroughly, and pat dry.",
                            zhHans: "切去鱼头，洗净腹内血合并擦干。",
                            zhHant: "切去魚頭，洗淨腹內血合併擦乾。"
                        ),
                        tip: LocalizedText(
                            ja: "水気が残ると味噌が水っぽくなるので、キッチンペーパーでしっかり押さえましょう。",
                            en: "Pat thoroughly dry so the miso doesn't get watery.",
                            zhHans: "擦干水分，味噌才不会变稀。",
                            zhHant: "擦乾水分，味噌才不會變稀。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.headCut),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "斜め 45° / ハサミOK", en: "45° Diagonal / Shears OK", zhHans: "斜切 45° / 可用剪刀", zhHant: "斜切 45° / 可用剪刀"),
                            cutInstruction: LocalizedText(ja: "胸ビレの後ろに沿って斜めカット", en: "Cut diagonally behind pectoral fin", zhHans: "沿胸鳍后方斜切", zhHant: "沿胸鰭後方斜切"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "aji-namero-1",
                        stepNumber: 4,
                        title: LocalizedText(ja: "中骨に沿って三枚におろす", en: "3-Piece Fillet Along Spine", zhHans: "沿主骨三片切", zhHant: "沿主骨三片切"),
                        beginnerInstruction: LocalizedText(
                            ja: "背と腹に浅く切れ目を入れ、包丁を中骨に平行（5°）に滑らせて三枚におろします。なめろうは細かく叩くので身が多少崩れてもOK！",
                            en: "Score along back & belly, then glide the blade parallel (5°) over the spine into 3 pieces. Torn flesh is totally fine for Namero!",
                            zhHans: "沿背腹浅划后，贴主骨平行（5°）片下两片鱼柳。反正要剁碎，切散也完全没关系！",
                            zhHant: "沿背腹淺劃後，貼主骨平行（5°）片下兩片魚柳。反正要剁碎，切散也完全沒關係！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹→背の順に中骨へ当てて三枚におろします。",
                            en: "Fillet along the spine into 3 pieces.",
                            zhHans: "沿主骨完成三片切。",
                            zhHant: "沿主骨完成三片切。"
                        ),
                        tip: LocalizedText(
                            ja: "中骨に付いた身もスプーンでこそぎ取れば無駄なく使えます。",
                            en: "Scrape any remaining flesh off the spine with a spoon—nothing goes to waste!",
                            zhHans: "骨头上残留的肉也可以用勺子刮下来一起剁。",
                            zhHant: "骨頭上殘留的肉也可以用湯匙刮下來一起剁。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "中骨に平行 5°", en: "Parallel 5°", zhHans: "平行鱼骨 5°", zhHant: "平行魚骨 5°"),
                            cutInstruction: LocalizedText(ja: "背と腹から中骨に沿って滑らせる", en: "Glide along spine", zhHans: "沿主骨滑切", zhHant: "沿主骨滑切"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "aji-namero-skin",
                        stepNumber: 5,
                        title: LocalizedText(ja: "腹骨をすき、皮を手でむく", en: "Trim Rib Bones & Peel Skin", zhHans: "去腹骨小刺并剥皮", zhHant: "去腹骨小刺並剝皮"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹骨を包丁で薄くすき取り、中央の小骨を骨抜きで抜きます。皮は頭側の端をつまんで尾に向かって手でゆっくり引き剥がします。",
                            en: "Shave off rib bones, pull pin bones, and peel the skin gently by hand from head end to tail.",
                            zhHans: "片去腹骨并拔除中间小刺，从头端捏住鱼皮向尾端慢慢撕下。",
                            zhHant: "片去腹骨並拔除中間小刺，從頭端捏住魚皮向尾端慢慢撕下。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨と血合い骨をすべて取り除き、頭側から尾側へ皮を引きます。",
                            en: "Remove all rib/pin bones and peel the skin from head to tail.",
                            zhHans: "去除全部腹骨小刺后从头向尾剥皮。",
                            zhHant: "去除全部腹骨小刺後從頭向尾剝皮。"
                        ),
                        tip: LocalizedText(
                            ja: "小骨が残らないよう指先でなぞって確認しましょう。",
                            en: "Run your fingertips over the fillet to make sure no pin bones remain.",
                            zhHans: "用指尖轻摸确认没有残留鱼刺。",
                            zhHant: "用指尖輕摸確認沒有殘留魚刺。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "指で皮むきOK / 15°", en: "Hand Peel OK / 15°", zhHans: "可手剥鱼皮 / 15°", zhHant: "可手剝魚皮 / 15°"),
                            cutInstruction: LocalizedText(ja: "頭側から尾側へ皮を引く", en: "Peel skin head → tail", zhHans: "从头向尾剥皮", zhHant: "從頭向尾剝皮"),
                            allowsKitchenShears: false
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【アニサキス目視チェック】叩く前に腹側と表面を明るい光の下で確認してください。",
                            en: "ANISAKIS CHECK: Inspect the fillet under bright light before mincing.",
                            zhHans: "【寄生虫目视检查】剁碎前请在明亮光线下检查鱼肉。",
                            zhHant: "【寄生蟲目視檢查】剁碎前請在明亮光線下檢查魚肉。"
                        )
                    ),
                    FilletingStep(
                        id: "aji-namero-2",
                        stepNumber: 6,
                        title: LocalizedText(ja: "薬味・味噌と一緒にトントン叩く", en: "Mince with Herbs & Miso", zhHans: "加葱姜味噌剁成泥", zhHant: "加蔥薑味噌剁成泥"),
                        beginnerInstruction: LocalizedText(
                            ja: "身を細切りにしてから、刻みネギ・生姜・大葉・味噌をのせ、三徳包丁を垂直（90°）に当てて粘りが出るまでリズミカルに叩きます。",
                            en: "Slice into strips, top with green onion, ginger, shiso, and miso, then chop vertically (90°) until sticky.",
                            zhHans: "鱼肉切条后放上葱花、姜末、紫苏和味噌，垂直（90°）剁至微微起粘。",
                            zhHant: "魚肉切條後放上蔥花、薑末、紫蘇和味噌，垂直（90°）剁至微微起黏。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "粗みじん切りにしてから味噌・薬味を加え、包丁の重みを活かして滑らかに叩き混ぜます。",
                            en: "Coarsely chop, add miso and aromatics, and mince smoothly until cohesive.",
                            zhHans: "切粗粒后加味噌和配料剁匀成泥。",
                            zhHant: "切粗粒後加味噌和配料剁勻成泥。"
                        ),
                        tip: LocalizedText(
                            ja: "叩きすぎず少し食感を残すとお酒にもご飯にも最高です。",
                            en: "Leave a little chunky texture for the best bite.",
                            zhHans: "稍微保留一点颗粒感口感更佳。",
                            zhHant: "稍微保留一點顆粒感口感更佳。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "垂直 90° でトントン", en: "90° Vertical Chop", zhHans: "垂直 90° 剁碎", zhHant: "垂直 90° 剁碎"),
                            cutInstruction: LocalizedText(ja: "粘りが出るまで薬味と混ぜ叩く", en: "Chop with miso until sticky", zhHans: "与味噌葱姜一起剁至微粘", zhHant: "與味噌蔥薑一起剁至微黏"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-aji-namero",
                title: LocalizedText(ja: "黄金のなめろう＆さんが焼き", en: "Golden Namero & Pan-Seared Patties", zhHans: "黄金味噌鱼泥 & 香煎鱼饼", zhHant: "黃金味噌魚泥 & 香煎魚餅"),
                failureCase: LocalizedText(ja: "三枚おろしで身がボロボロになった", en: "Fillet fell apart during slicing", zhHans: "三片切时鱼肉散碎", zhHant: "三片切時魚肉散碎"),
                summary: LocalizedText(ja: "ボロボロになった身ほど粘りが出やすく、絶品のなめろうに！焼けば「さんが焼き」に。", en: "Torn fillets mince even better into savory miso namero or seared patties.", zhHans: "越碎的鱼肉越容易剁出粘性，直接做鱼泥或煎成鱼饼都超美味！", zhHant: "越碎的魚肉越容易剁出黏性，直接做魚泥或煎成魚餅都超美味！"),
                ingredients: LocalizedText(ja: "アジの身、味噌大さじ1、刻みネギ、おろし生姜、大葉", en: "Aji meat, 1 tbsp miso, green onion, grated ginger, shiso", zhHans: "竹荚鱼肉、味噌1大勺、葱花、姜末、紫苏", zhHant: "竹莢魚肉、味噌1大匙、蔥花、薑末、紫蘇"),
                steps: LocalizedText(ja: "1. 小骨を取り除く\n2. 薬味と味噌をのせて包丁で叩く\n3. 生食が不安ならフライパンでごま油焼きにする", en: "1. Remove pin bones\n2. Chop with miso & herbs\n3. Pan-sear in sesame oil if preferred cooked", zhHans: "1. 挑净小刺\n2. 加配料与味噌剁匀\n3. 不生食可用香油煎熟", zhHant: "1. 挑淨小刺\n2. 加配料與味噌剁勻\n3. 不生食可用香油煎熟"),
                iconName: "leaf.fill"
            ),
            RecoveryRecipe(
                id: "rec-aji-tsumire",
                title: LocalizedText(ja: "ふわふわアジのつみれ汁", en: "Fluffy Aji Fish Ball Soup", zhHans: "嫩滑竹荚鱼丸汤", zhHant: "嫩滑竹莢魚丸湯"),
                failureCase: LocalizedText(ja: "身が崩れた・少し小骨が気になる", en: "Crumbled meat or small bones", zhHans: "鱼肉破碎或担心小刺", zhHant: "魚肉破碎或擔心小刺"),
                summary: LocalizedText(ja: "片栗粉と生姜を混ぜて丸めて出汁に落とすだけ。体の芯から温まる救済メニュー。", en: "Mix with starch and ginger, drop into dashi broth for comforting soup.", zhHans: "拌入淀粉与姜末搓丸煮汤，鲜美暖胃。", zhHant: "拌入太白粉與薑末搓丸煮湯，鮮美暖胃。"),
                ingredients: LocalizedText(ja: "アジの身、片栗粉大さじ1、生姜、味噌小さじ1、だし汁", en: "Aji meat, 1 tbsp starch, ginger, 1 tsp miso, dashi broth", zhHans: "鱼肉、淀粉1大勺、姜末、味噌1小勺、高汤", zhHant: "魚肉、太白粉1大匙、薑末、味噌1小匙、高湯"),
                steps: LocalizedText(ja: "1. 身を細かく叩いて調味料と混ぜる\n2. 沸騰しただし汁にスプーンで落とす\n3. 浮き上がって3分煮たら完成", en: "1. Mince meat and mix seasonings\n2. Spoon into simmering dashi\n3. Simmer 3 min until floating", zhHans: "1. 鱼肉剁细拌入调料\n2. 用勺舀入沸腾高汤\n3. 浮起后再煮3分钟即可", zhHant: "1. 魚肉剁細拌入調料\n2. 用湯匙舀入沸騰高湯\n3. 浮起後再煮3分鐘即可"),
                iconName: "bowl.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .silverBlue, bodyShape: .standardOval, expectedAspectRatio: 2.6, rgbReference: [0.58, 0.66, 0.72])
    )

    // MARK: - 2. マイワシ（イワシ）
    static let iwashi = FishSpecies(
        id: "iwashi",
        name: LocalizedText(ja: "マイワシ（イワシ）", en: "Japanese Sardine (Iwashi)", zhHans: "沙丁鱼（迈鰯）", zhHant: "沙丁魚（邁鰯）"),
        subtitle: LocalizedText(
            ja: "包丁いらずの「手開き」が可能！安くて栄養満点な初心者の味方",
            en: "Can be filleted by hand with zero knife skills! Budget-friendly & nutritious",
            zhHans: "不用刀也能“手开”处理！便宜营养的新手首选",
            zhHant: "不用刀也能「手開」處理！便宜營養的新手首選"
        ),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [6, 7, 8, 9, 10],
        themeHexColor: "#1B8A6B",
        safetyInfo: SafetyInfo(
            anisakisRisk: .medium,
            guttingUrgency: LocalizedText(
                ja: "傷みが非常に早い魚です。購入当日に内臓を取って調理または下処理しましょう。",
                en: "Perishes very quickly. Gut and cook on the day of purchase.",
                zhHans: "易腐败鱼类，建议买回当天去内脏处理。",
                zhHant: "易腐敗魚類，建議買回當天去內臟處理。"
            ),
            rawEatingNote: LocalizedText(
                ja: "生食は必ず「刺身用」の新鮮なものを選び、身が透き通っているか確認し、アニサキスを目視チェックしてください。",
                en: "Only eat raw if explicitly sashimi-grade and visually inspected.",
                zhHans: "生食必须选用刺身级鲜鱼，并仔细目视检查。",
                zhHant: "生食必須選用生魚片級鮮魚，並仔細目視檢查。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "手開きした後に流水で腹の内側を優しくなで洗いするだけで綺麗に取れます。",
                en: "Gently rinse the inside cavity under cold water after hand-opening.",
                zhHans: "手开后用流水轻柔洗去腹腔内血污即可。",
                zhHant: "手開後用流水輕柔洗去腹腔內血污即可。"
            ),
            freshnessCheck: LocalizedText(
                ja: "背中の青みが鮮やかで、側面の黒い斑点がくっきりしているものが新鮮です。",
                en: "Look for vivid blue backs and crisp dark spots along the sides.",
                zhHans: "背部湛蓝有光泽、侧面黑点清晰者为佳。",
                zhHant: "背部湛藍有光澤、側面黑點清晰者為佳。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "iwashi-handopen",
                dishCategory: .meatballs,
                additionalDishCategories: [.kanroniNanban],
                routeTitle: LocalizedText(ja: "手開き（蒲焼き・つみれ・フライ）", en: "Hand-Fillet (Teriyaki / Fish Balls)", zhHans: "手开去骨（蒲烧・鱼丸）", zhHant: "手開去骨（蒲燒・魚丸）"),
                estimatedMinutes: 5,
                steps: [
                    FilletingStep(
                        id: "iwashi-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ウロコを流水でこすり落とす", en: "Rub Off Scales Under Water", zhHans: "流水搓去鱼鳞", zhHant: "流水搓去魚鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "イワシのウロコはとても柔らかいので、水を流しながら指で尾から頭へ優しくこするだけで簡単に取れます。",
                            en: "Sardine scales are super soft—just rub gently from tail to head with your fingers under running water.",
                            zhHans: "沙丁鱼鳞非常软，在流水下用手指从尾向头轻搓即可脱落。",
                            zhHant: "沙丁魚鱗非常軟，在流水下用手指從尾向頭輕搓即可脫落。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "包丁の背または指先で流水をかけながらウロコを落とします。",
                            en: "Scrape lightly under running water.",
                            zhHans: "在流水下用刀背或手指轻刮鱼鳞。",
                            zhHant: "在流水下用刀背或手指輕刮魚鱗。"
                        ),
                        tip: LocalizedText(
                            ja: "ボウルに水を張ってその中でこするとウロコが飛び散りません。",
                            en: "Rub inside a bowl of water to prevent scales from splashing.",
                            zhHans: "在装满水的盆中搓鳞，不会弄脏厨房台面。",
                            zhHant: "在裝滿水的盆中搓鱗，不會弄髒廚房檯面。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁不要！指だけでOK", en: "No Knife Needed!", zhHans: "无需动刀！徒手即可", zhHant: "無需動刀！徒手即可"),
                            cutInstruction: LocalizedText(ja: "尾から頭へ指で優しくなでる", en: "Rub gently from tail to head", zhHans: "从尾向头轻搓", zhHant: "從尾向頭輕搓"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "iwashi-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭と内臓をキッチンバサミで取る", en: "Snip Head & Remove Guts", zhHans: "剪头去内脏", zhHant: "剪頭去內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "キッチンバサミ（または三徳包丁）で頭を落とし、腹を肛門まで斜めに切り落として内臓を出し、冷水で洗います。",
                            en: "Snip off the head with kitchen shears, trim the belly to the vent, scoop out guts, and rinse.",
                            zhHans: "用厨房剪剪去鱼头并斜剪鱼腹至肛门，掏净内脏冲洗干净。",
                            zhHant: "用料理剪剪去魚頭並斜剪魚腹至肛門，掏淨內臟沖洗乾淨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胸ビレの後ろから頭を切り落とし、腹を斜めに切り落として内臓をかき出します。",
                            en: "Slice off head behind pectoral fin, trim belly, and rinse.",
                            zhHans: "切去鱼头与腹缘，掏净内脏洗净。",
                            zhHant: "切去魚頭與腹緣，掏淨內臟洗淨。"
                        ),
                        tip: LocalizedText(
                            ja: "頭を手でちぎって取ることもできますが、ハサミだとより綺麗に仕上がります。",
                            en: "Kitchen shears give the cleanest cut without squishing the soft flesh.",
                            zhHans: "沙丁鱼肉软，用厨房剪最不容易压烂鱼身。",
                            zhHant: "沙丁魚肉軟，用料理剪最不容易壓爛魚身。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "キッチンバサミ推奨", en: "Kitchen Shears Ideal", zhHans: "推荐使用厨房剪", zhHant: "推薦使用料理剪"),
                            cutInstruction: LocalizedText(ja: "頭と腹を斜めにカット", en: "Snip head & belly diagonally", zhHans: "斜剪鱼头与鱼腹", zhHant: "斜剪魚頭與魚腹"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "iwashi-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "親指で中骨を外す（手開き）", en: "Slide Thumb Along Spine (Hand-Open)", zhHans: "用拇指顺骨手开", zhHant: "用拇指順骨手開"),
                        beginnerInstruction: LocalizedText(
                            ja: "頭側の断面から中骨の上に親指を当て、尾に向かってスーッと滑らせて開きます。反対側も親指で中骨を浮かせ、尾の付け根でポキッと折って骨を外します。",
                            en: "Place your thumb on top of the spine from the head end and glide toward the tail to open. Lift the spine off the other side and snap at the tail.",
                            zhHans: "从鱼头切口处将拇指贴在主骨上方，向尾部轻推展开。再将另一侧鱼骨轻轻剥离，在尾端折断。",
                            zhHant: "從魚頭切口處將拇指貼在主骨上方，向尾部輕推展開。再將另一側魚骨輕輕剝離，在尾端折斷。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "親指を中骨に当てて頭から尾へ一気に開き、中骨を尾の付け根から外します。",
                            en: "Glide thumb along spine from head to tail and detach spine at the tail.",
                            zhHans: "拇指沿主骨一气推开，在尾端取下主骨。",
                            zhHant: "拇指沿主骨一氣推開，在尾端取下主骨。"
                        ),
                        tip: LocalizedText(
                            ja: "冷たい水で手を冷やしながら行うと、脂が溶けず身が崩れにくくなります。",
                            en: "Keep your hands cool with cold water so the delicate fat stays firm.",
                            zhHans: "手沾冷水操作，鱼肉不易粘手破碎。",
                            zhHant: "手沾冷水操作，魚肉不易黏手破碎。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.handOpen),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "親指だけで開ける！", en: "Thumb Only!", zhHans: "仅用拇指推开！", zhHant: "僅用拇指推開！"),
                            cutInstruction: LocalizedText(ja: "中骨の上を頭から尾へ親指で滑らせる", en: "Glide thumb over spine head-to-tail", zhHans: "拇指贴主骨从头向尾滑动", zhHant: "拇指貼主骨從頭向尾滑動"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "iwashi-4",
                        stepNumber: 4,
                        title: LocalizedText(ja: "腹骨をすき取り水気を拭く", en: "Trim Belly Ribs & Pat Dry", zhHans: "片去腹骨并擦干水分", zhHant: "片去腹骨並擦乾水分"),
                        beginnerInstruction: LocalizedText(
                            ja: "開いた身の左右にある薄い腹骨を、包丁を15°に寝かせて薄く削ぎ落とします。キッチンペーパーで水気を押さえたら完成！",
                            en: "Angle your knife at 15° to thinly shave off the belly rib bones on both sides, then pat dry with paper towels.",
                            zhHans: "将菜刀平贴15°薄削去两侧腹骨，用厨房纸吸干水分即可！",
                            zhHant: "將菜刀平貼15°薄削去兩側腹骨，用廚房紙吸乾水分即可！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨を薄くすき取り、小骨が気になる場合は指先で撫でて抜き取ります。",
                            en: "Shave belly ribs thinly and check for any remaining small bones.",
                            zhHans: "薄片去腹骨，检查并清除多余小刺。",
                            zhHant: "薄片去腹骨，檢查並清除多餘小刺。"
                        ),
                        tip: LocalizedText(
                            ja: "つみれやフライにする場合は、このあと塩水でサッと洗って水気を拭くと臭みが消えます。",
                            en: "Rinsing briefly in lightly salted water removes any lingering odor.",
                            zhHans: "用于做鱼丸或油炸时，用淡盐水略洗再擦干毫无腥味。",
                            zhHant: "用於做魚丸或油炸時，用淡鹽水略洗再擦乾毫無腥味。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 15°（寝かせる）", en: "Angle 15° (Flat)", zhHans: "下刀角度 15°（平贴）", zhHant: "下刀角度 15°（平貼）"),
                            cutInstruction: LocalizedText(ja: "腹骨に沿って薄く削ぎ落とす", en: "Shave thinly along belly ribs", zhHans: "贴着腹骨薄削", zhHant: "貼著腹骨薄削"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "iwashi-simmered",
                dishCategory: .simmered,
                additionalDishCategories: [.kanroniNanban],
                routeTitle: LocalizedText(ja: "煮付け用・簡単下処理（頭と内臓取り）", en: "Simmered Prep (Simple Head & Gut Removal)", zhHans: "红烧・梅煮预处理（简单去头去内脏）", zhHant: "紅燒・梅煮前處理（簡單去頭去內臟）"),
                estimatedMinutes: 4,
                steps: [
                    FilletingStep(
                        id: "iwashi-simmer-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "頭を斜めに落とし、内臓をかき出す", en: "Slice Head Off Diagonally & Scoop Guts", zhHans: "斜切去头并掏出内脏", zhHant: "斜切去頭並掏出內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "包丁（またはキッチンバサミ）で胸ビレの後ろから頭を斜めに切り落とし、腹を少し切って包丁の先で内臓をかき出します。",
                            en: "Use a knife (or kitchen shears) to cut off the head diagonally behind the pectoral fin, slit the belly slightly, and scoop out the guts cleanly.",
                            zhHans: "用刀（或厨房剪）在胸鳍后斜切去头，轻划鱼腹用刀尖挑出内脏。",
                            zhHant: "用刀（或料理剪）在胸鰭後斜切去頭，輕劃魚腹用刀尖挑出內臟。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胸ビレの後ろを斜めに落とし、腹腔を傷つけすぎないよう内臓を取り出します。",
                            en: "Cut behind pectoral fin and draw out guts cleanly for whole simmering.",
                            zhHans: "斜切去头并完整掏出内脏。",
                            zhHant: "斜切去頭並完整掏出內臟。"
                        ),
                        tip: LocalizedText(
                            ja: "煮付けや梅煮・生姜煮は中骨を外さず丸ごと煮るのが一番ふっくら仕上がります！",
                            en: "Keeping the bone in makes simmered sardines extra tender and flavorful!",
                            zhHans: "红烧或梅子煮无需剔除中骨，保留鱼骨炖煮鱼肉更鲜嫩不碎！",
                            zhHant: "紅燒或梅子煮無需剔除中骨，保留魚骨燉煮魚肉更鮮嫩不碎！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "斜め落とし＋内臓除去", en: "Diagonal Cut + Gut", zhHans: "斜切去头＋去内脏", zhHant: "斜切去頭＋去內臟"),
                            cutInstruction: LocalizedText(ja: "頭を斜めに落とし内臓を出す", en: "Cut head diagonally & remove guts", zhHans: "斜切去头并掏出内脏", zhHant: "斜切去頭並掏出內臟"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "iwashi-simmer-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "腹の中を流水で洗い、水気を拭き取る", en: "Rinse Belly Cavity & Pat Dry", zhHans: "流水洗净腹腔并擦干", zhHant: "流水洗淨腹腔並擦乾"),
                        beginnerInstruction: LocalizedText(
                            ja: "ボウルや流水の中で、指先で腹の中の血合いと黒い膜を優しく洗い流し、キッチンペーパーで水気を拭き取ったらそのまま煮付けや甘露煮へ！",
                            en: "Gently wash away bloodline and dark membrane inside the belly under cold water, pat dry with paper towels, and it's ready for simmering!",
                            zhHans: "在冷水下用指腹轻柔洗净腹内黑膜与血污，用厨房纸吸干水分即可下锅炖煮！",
                            zhHant: "在冷水下用指腹輕柔洗淨腹內黑膜與血污，用廚房紙吸乾水分即可下鍋燉煮！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹腔の血合いとウロコを流水で落とし、水気を拭いて鍋に並べられる状態にします。",
                            en: "Rinse bloodline and remaining scales clean, blot dry, and ready for the pot.",
                            zhHans: "洗净血污残鳞并擦干备用。",
                            zhHant: "洗淨血污殘鱗並擦乾備用。"
                        ),
                        tip: LocalizedText(
                            ja: "生臭さを消すため、腹の中の血合いは指で優しくなでてしっかり落とすのがポイントです。",
                            en: "Gently rubbing away the bloodline inside prevents any fishy taste in the broth!",
                            zhHans: "洗净腹内血污能彻底去除腥味！",
                            zhHant: "洗淨腹內血污能徹底去除腥味！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "流水洗い＋水気拭き", en: "Rinse + Pat Dry", zhHans: "流水洗净＋擦干", zhHant: "流水洗淨＋擦乾"),
                            cutInstruction: LocalizedText(ja: "腹の中の血合いを洗い水気を拭く", en: "Wash belly cavity & blot dry", zhHans: "洗净腹腔血污并吸干", zhHant: "洗淨腹腔血污並吸乾"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "iwashi-namero",
                dishCategory: .namero,
                routeTitle: LocalizedText(ja: "なめろう（手開き＋皮むき・叩き）", en: "Namero (Hand-Open, Peel Skin & Mince)", zhHans: "味噌剁沙丁鱼泥（手开＋剥皮剁碎）", zhHant: "味噌剁沙丁魚泥（手開＋剝皮剁碎）"),
                estimatedMinutes: 8,
                steps: [
                    FilletingStep(
                        id: "iwashi-namero-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "手開きで骨を外し、頭側から皮をむく", en: "Hand-Fillet & Peel Thin Skin From Head", zhHans: "手开去骨并从头端撕去鱼皮", zhHant: "手開去骨並從頭端撕去魚皮"),
                        beginnerInstruction: LocalizedText(
                            ja: "ウロコ・頭・内臓を取って手開きで中骨を外したあと、頭の端から薄い皮を指でつまんで尾に向かってスーッとむき、腹骨も削ぎ取ります。",
                            en: "After scaling, gutting, and hand-opening to remove the spine, pinch the skin at the head end and peel gently toward the tail, then shave off belly ribs.",
                            zhHans: "去鳞去内脏手开剔骨后，从头端捏住鱼皮向尾部撕净，再薄片去腹骨。",
                            zhHant: "去鱗去內臟手開剔骨後，從頭端捏住魚皮向尾部撕淨，再薄片去腹骨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "手開き後、皮を頭から尾へ引き剥がし、腹骨と小骨を丁寧に取り除きます。",
                            en: "Peel skin head-to-tail after hand-filleting and trim belly ribs cleanly.",
                            zhHans: "手开后撕去鱼皮并清理腹骨与小刺。",
                            zhHant: "手開後撕去魚皮並清理腹骨與小刺。"
                        ),
                        tip: LocalizedText(
                            ja: "皮をむいておくと、なめろうにしたとき口当たりが驚くほど滑らかになります！",
                            en: "Peeling the thin skin makes namero extra silky and smooth on the palate!",
                            zhHans: "剥掉鱼皮后剁出的鱼泥口感格外细腻丝滑！",
                            zhHant: "剝掉魚皮後剁出的魚泥口感格外細膩絲滑！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "指で皮むきOK", en: "Finger Skin-Peel", zhHans: "徒手撕皮即可", zhHant: "徒手撕皮即可"),
                            cutInstruction: LocalizedText(ja: "頭側から尾へ薄い皮をむく", en: "Peel thin skin head to tail", zhHans: "从头向尾撕去鱼皮", zhHant: "從頭向尾撕去魚皮"),
                            allowsKitchenShears: false
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【生食注意】アニサキス対策として新鮮な真イワシを使用し、皮をむいた後に身の表面を目視確認してください。",
                            en: "RAW FISH SAFETY: Use sashimi-grade sardines and visually inspect the flesh after peeling.",
                            zhHans: "【生食注意】请选用新鲜生食级沙丁鱼，剥皮后目视检查鱼肉表面。",
                            zhHant: "【生食注意】請選用新鮮生食級沙丁魚，剝皮後目視檢查魚肉表面。"
                        )
                    ),
                    FilletingStep(
                        id: "iwashi-namero-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "薬味・味噌と一緒に細かく叩いて仕上げる", en: "Mince & Chop Together with Miso & Herbs", zhHans: "与葱姜味噌一同剁细成泥", zhHant: "與蔥薑味噌一同剁細成泥"),
                        beginnerInstruction: LocalizedText(
                            ja: "水気を拭いたイワシの身を細かく刻み、刻んだネギ・生姜・大葉・味噌をのせて包丁をトントン動かしながら粘りが出るまで叩き混ぜたら完成！",
                            en: "Finely chop the patted-dry sardine meat, top with minced green onion, ginger, shiso, and miso, and chop briskly together until sticky and blended!",
                            zhHans: "吸干水分切碎鱼肉，放上葱末、姜末、紫苏叶与味噌，用刀反复剁匀至起粘性即成！",
                            zhHant: "吸乾水分切碎魚肉，放上蔥末、薑末、紫蘇葉與味噌，用刀反覆剁勻至起黏性即成！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "小骨が残らないよう細かく刻んでから薬味・味噌と合わせ、軽く粘りが出るまで叩きます。",
                            en: "Mince finely to break down any tiny pin bones, then blend with miso and herbs.",
                            zhHans: "细剁后拌入佐料味噌剁至略带粘性。",
                            zhHant: "細剁後拌入佐料味噌剁至略帶黏性。"
                        ),
                        tip: LocalizedText(
                            ja: "叩きすぎず少し食感を残しても美味しいです。余ったらフライパンで焼けば「さんが焼き」になります！",
                            en: "Leave a bit of texture if you like—leftovers pan-fry into delicious Sangayaki patties!",
                            zhHans: "保留少许鱼肉颗粒也很美味，吃不完还能煎成山家烧鱼饼！",
                            zhHant: "保留少許魚肉顆粒也很美味，吃不完還能煎成山家燒魚餅！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "トントン叩き仕上げ", en: "Chop & Blend Miso", zhHans: "轻快剁匀成泥", zhHant: "輕快剁勻成泥"),
                            cutInstruction: LocalizedText(ja: "薬味と味噌を混ぜて叩く", en: "Chop with miso & herbs until sticky", zhHans: "与佐料味噌一同剁匀", zhHant: "與佐料味噌一同剁勻"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-iwashi-tsumire",
                title: LocalizedText(ja: "イワシの絶品つみれハンバーグ", en: "Savory Sardine Herb Patties", zhHans: "香煎沙丁鱼嫩肉饼", zhHant: "香煎沙丁魚嫩肉餅"),
                failureCase: LocalizedText(ja: "手開きで身が崩れた・ちぎれた", en: "Flesh crumbled during hand-opening", zhHans: "手开时鱼肉碎裂", zhHant: "手開時魚肉碎裂"),
                summary: LocalizedText(ja: "崩れたイワシの身はそのまま叩いて照り焼きハンバーグにすればお子様にも大人気！", en: "Turn crumbled sardines into juicy teriyaki patties!", zhHans: "碎掉的沙丁鱼肉剁匀做成照烧鱼饼，鲜嫩下饭！", zhHant: "碎掉的沙丁魚肉剁勻做成照燒魚餅，鮮嫩下飯！"),
                ingredients: LocalizedText(ja: "イワシの身、長ネギみじん切り、生姜、片栗粉大さじ1、醤油・みりん各大さじ1", en: "Sardine meat, minced green onion, ginger, 1 tbsp starch, 1 tbsp soy sauce & mirin", zhHans: "沙丁鱼肉、葱末、姜末、淀粉1大勺、酱油与味醂各1大勺", zhHant: "沙丁魚肉、蔥末、薑末、太白粉1大匙、醬油與味醂各1大匙"),
                steps: LocalizedText(ja: "1. 身を包丁で叩き、ネギ・生姜・片栗粉と混ぜる\n2. 小判型に丸めて両面焼く\n3. 醤油とみりんを絡めて完成", en: "1. Mince meat and mix with aromatics & starch\n2. Shape patties and pan-fry\n3. Glaze with soy sauce & mirin", zhHans: "1. 鱼肉剁细拌入葱姜淀粉\n2. 整形两面煎熟\n3. 淋入酱油味醂收汁", zhHant: "1. 魚肉剁細拌入蔥薑太白粉\n2. 整形兩面煎熟\n3. 淋入醬油味醂收汁"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .silverBlue, bodyShape: .slenderLong, expectedAspectRatio: 3.4, rgbReference: [0.46, 0.56, 0.68])
    )

    // MARK: - 3. マサバ（サバ）
    static let saba = FishSpecies(
        id: "saba",
        name: LocalizedText(ja: "マサバ（サバ）", en: "Chub Mackerel (Saba)", zhHans: "青花鱼（鲐鱼）", zhHant: "鯖魚（白腹鯖）"),
        subtitle: LocalizedText(
            ja: "味噌煮・塩焼きの大定番！アニサキス対策と三枚おろしをマスター",
            en: "Classic for miso-braised & salt-grilled dishes—learn safe prep & filleting",
            zhHans: "味噌煮与盐烤经典！掌握防寄生虫安全处理与三片切",
            zhHant: "味噌煮與鹽烤經典！掌握防寄生蟲安全處理與三片切"
        ),
        difficulty: .medium,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [10, 11, 12, 1, 2],
        themeHexColor: "#1D4E89",
        safetyInfo: SafetyInfo(
            anisakisRisk: .high,
            guttingUrgency: LocalizedText(
                ja: "【重要】サバは内臓の傷みが早く、死後に内臓から身へアニサキスが移動しやすいため、購入後すぐ内臓を取り除くのが鉄則です。",
                en: "IMPORTANT: Gut immediately after purchase—parasites migrate from guts to flesh quickly.",
                zhHans: "【重要】青花鱼内脏极易腐败且异尖线虫易向鱼肉迁移，买回后请立即去内脏。",
                zhHant: "【重要】鯖魚內臟極易腐敗且海獸胃線蟲易向魚肉遷移，買回後請立即去內臟。"
            ),
            rawEatingNote: LocalizedText(
                ja: "家庭での生食（しめ鯖含む）は食中毒リスクが高いため、中心部60℃1分以上の加熱調理（塩焼き・味噌煮・竜田揚げ）または-20℃で24時間以上の冷凍処理を強く推奨します。酢ではアニサキスは死滅しません。",
                en: "Home raw consumption carries high risk. Cook thoroughly (60°C+ for 1 min) or freeze at -20°C for 24h+. Vinegar does NOT kill Anisakis.",
                zhHans: "家庭生食（含醋腌）风险较高，强烈建议充分加热（60℃以上1分钟）或-20℃冷冻24小时以上。醋无法杀死异尖线虫。",
                zhHant: "家庭生食（含醋醃）風險較高，強烈建議充分加熱（60℃以上1分鐘）或-20℃冷凍24小時以上。醋無法殺死海獸胃線蟲。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "背骨沿いの太い血合いをしっかり洗い流し、調理前に塩を振って10分置き、出た水分を拭くと臭みが消えます。",
                en: "Wash the thick bloodline thoroughly, salt for 10 min, and pat away moisture to remove fishiness.",
                zhHans: "彻底洗净脊椎血合，撒盐静置10分钟后擦干析出水分即可去腥。",
                zhHant: "徹底洗淨脊椎血合，撒鹽靜置10分鐘後擦乾析出水分即可去腥。"
            ),
            freshnessCheck: LocalizedText(
                ja: "背中のサバ模様が鮮やかで、腹が割れずにパンと張っているものを選びましょう。",
                en: "Pick firm fish with vivid dorsal patterns and unbroken bellies.",
                zhHans: "挑选背部花纹清晰、鱼腹紧实未破裂的鱼。",
                zhHant: "挑選背部花紋清晰、魚腹緊實未破裂的魚。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "saba-simmered",
                dishCategory: .simmered,
                additionalDishCategories: [.grilled, .kanroniNanban, .meatballs],
                routeTitle: LocalizedText(ja: "味噌煮・塩焼き（三枚おろし）", en: "Miso Braised / Grilled (3-Piece)", zhHans: "味噌煮・盐烤（三片切）", zhHant: "味噌煮・鹽烤（三片切）"),
                estimatedMinutes: 10,
                steps: [
                    FilletingStep(
                        id: "saba-scale",
                        stepNumber: 1,
                        title: LocalizedText(ja: "細かいウロコとヌメリを取る", en: "Scrape Fine Scales & Slime", zhHans: "刮净细鳞与黏液", zhHant: "刮淨細鱗與黏液"),
                        beginnerInstruction: LocalizedText(
                            ja: "サバのウロコは目に見えにくいですが、包丁を90°に立てて尾から頭へ優しくなでるようにこすると表面のヌメリと細かいウロコが取れます。",
                            en: "Mackerel scales are tiny—hold your blade upright at 90° and gently scrape from tail to head to remove fine scales and slime.",
                            zhHans: "鲭鱼鳞非常细小，将刀立起90°从尾向头轻轻刮拭，即可去除细鳞与表面黏液。",
                            zhHant: "鯖魚鱗非常細小，將刀立起90°從尾向頭輕輕刮拭，即可去除細鱗與表面黏液。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "包丁の刃先を立て、尾から頭へ向かって表面のヌメリと細かいウロコをこすり落とします。",
                            en: "Scrape slime and fine scales gently from tail to head.",
                            zhHans: "立起刀刃从尾向头刮去黏液与细鳞。",
                            zhHant: "立起刀刃從尾向頭刮去黏液與細鱗。"
                        ),
                        tip: LocalizedText(
                            ja: "ヌメリを取るだけで生臭さがグッと減り、煮付けや焼き物の味が格段に良くなります。",
                            en: "Removing the surface slime drastically cuts fishy odor.",
                            zhHans: "去掉表面黏液能大幅减少鱼腥味。",
                            zhHant: "去掉表面黏液能大幅減少魚腥味。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 90°（立てる）", en: "Blade Angle 90°", zhHans: "刀刃角度 90°（立起）", zhHant: "刀刃角度 90°（立起）"),
                            cutInstruction: LocalizedText(ja: "尾→頭へ優しくこすり落とす", en: "Scrape gently tail → head", zhHans: "从尾向头轻轻刮拭", zhHant: "從尾向頭輕輕刮拭"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "saba-1",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭を落とし、すぐ内臓と血合いを洗う", en: "Remove Head, Guts & Bloodline", zhHans: "去头并立即洗净内脏血合", zhHant: "去頭並立即洗淨內臟血合"),
                        beginnerInstruction: LocalizedText(
                            ja: "胸ビレの後ろから斜め45°に包丁を入れて頭を落とし、キッチンバサミで腹を肛門まで切り開きます。内臓と背骨の血合いを冷水で徹底的に洗い、水気を拭きます。",
                            en: "Cut off head at 45° behind pectoral fin, open belly to vent with shears, wash guts & bloodline thoroughly under cold water, and pat dry.",
                            zhHans: "沿胸鳍后方斜切45°去头，用厨房剪剪开鱼腹至肛门，彻底洗净内脏与血合并擦干。",
                            zhHant: "沿胸鰭後方斜切45°去頭，用料理剪剪開魚腹至肛門，徹底洗淨內臟與血合併擦乾。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胸ビレの後ろから頭を落とし、腹を切り開いて内臓・血合いを素早く除去して流水洗浄します。",
                            en: "Remove head, slit belly, and rapidly clean guts and bloodline under cold water.",
                            zhHans: "切头剖腹，迅速去除内脏和血合并用流水洗净。",
                            zhHant: "切頭剖腹，迅速去除內臟和血合並用流水洗淨。"
                        ),
                        tip: LocalizedText(
                            ja: "腹の奥の血合い（赤い筋）を歯ブラシや指でかき出すと臭みが全く残りません。",
                            en: "Scrape out the dark bloodline along the spine so zero fishy odor remains.",
                            zhHans: "将脊椎旁的暗红色血合彻底洗净，鱼肉才不腥。",
                            zhHant: "將脊椎旁的暗紅色血合徹底洗淨，魚肉才不腥。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "斜め 45° / ハサミOK", en: "45° Diagonal / Shears OK", zhHans: "斜切 45° / 可用剪刀", zhHant: "斜切 45° / 可用剪刀"),
                            cutInstruction: LocalizedText(ja: "胸ビレ後ろを斜め切り・血合い洗浄", en: "Cut behind fin & wash bloodline", zhHans: "胸鳍后斜切并洗净血合", zhHant: "胸鰭後斜切並洗淨血合"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【重要・アニサキス対策】サバの内臓は傷みが早いため最優先で除去し、生食は避けて十分に加熱調理してください。",
                            en: "IMPORTANT: Gut mackerel immediately and cook thoroughly rather than eating raw.",
                            zhHans: "【重要・防寄生虫】青花鱼内脏易腐败，请最先去除并充分加热熟食。",
                            zhHant: "【重要・防寄生蟲】鯖魚內臟易腐敗，請最先去除並充分加熱熟食。"
                        ),
                        timerSeconds: 600
                    ),
                    FilletingStep(
                        id: "saba-2",
                        stepNumber: 3,
                        title: LocalizedText(ja: "中骨に沿って三枚におろす", en: "3-Piece Fillet Along Spine", zhHans: "沿主骨三片切", zhHant: "沿主骨三片切"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹側・背側の皮に浅く切れ目を入れ、包丁を中骨に平行（5°）に当てて前後に小さく動かしながら滑らせます。身が柔らかいので力を入れすぎないのがコツ！",
                            en: "Score belly & back lightly, then glide the blade parallel (5°) over the spine with light sawing motions—don't press hard on soft flesh!",
                            zhHans: "先沿腹背浅划皮层，再将刀平行（5°）贴紧主骨小幅锯切滑下。鱼肉软，切忌用力压！",
                            zhHant: "先沿腹背淺劃皮層，再將刀平行（5°）貼緊主骨小幅鋸切滑下。魚肉軟，切忌用力壓！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹→背の順に中骨まで入れ、骨の上を滑らせて切り離します。反対側も背→腹の順に。",
                            en: "Cut belly then back to spine, glide cleanly along the bone, flip and repeat back then belly.",
                            zhHans: "按腹到背切至主骨并贴骨滑切，翻面按背到腹切下。",
                            zhHant: "按腹到背切至主骨並貼骨滑切，翻面按背到腹切下。"
                        ),
                        tip: LocalizedText(
                            ja: "包丁を水で少し濡らしながら切ると身がくっつきにくくなります。",
                            en: "Slightly wet the blade to keep soft flesh from sticking.",
                            zhHans: "刀刃略微沾水更不容易粘肉。",
                            zhHant: "刀刃略微沾水更不容易黏肉。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "力まず平行 5°", en: "Gentle Parallel 5°", zhHans: "轻力平行 5°", zhHant: "輕力平行 5°"),
                            cutInstruction: LocalizedText(ja: "背と腹から中骨に沿って滑らせる", en: "Glide from back & belly along spine", zhHans: "从背腹沿主骨滑切", zhHant: "從背腹沿主骨滑切"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "saba-bone",
                        stepNumber: 4,
                        title: LocalizedText(ja: "腹骨をすき取り、小骨を抜く", en: "Trim Rib Bones & Pull Pin Bones", zhHans: "片去腹骨并拔除小刺", zhHant: "片去腹骨並拔除小刺"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹骨に沿わせて包丁を15°に寝かせて薄く削ぎ落とし、中央に並んだ血合い骨を骨抜きで頭側へ向かって引き抜きます。",
                            en: "Shave off rib bones thinly at 15°, then pull the center pin bones toward the head side with tweezers.",
                            zhHans: "菜刀斜15°薄削去腹骨，再用鱼骨夹向鱼头方向拔净中间小刺。",
                            zhHant: "菜刀斜15°薄削去腹骨，再用魚骨夾向魚頭方向拔淨中間小刺。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨を逆さ包丁ですき取り、血合い骨は骨抜きで抜くかV字に切り落とします。",
                            en: "Trim rib bones cleanly and pluck or V-cut the center pin bones.",
                            zhHans: "片去腹骨，拔除或V形切净中间小刺。",
                            zhHant: "片去腹骨，拔除或V形切淨中間小刺。"
                        ),
                        tip: LocalizedText(
                            ja: "指の腹で身をなぞると小骨の位置がすぐ分かります。",
                            en: "Run your fingertips along the center line to feel every pin bone.",
                            zhHans: "用指腹轻摸鱼肉中线就能准确找到小刺。",
                            zhHant: "用指腹輕摸魚肉中線就能準確找到小刺。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "腹骨 15° + 骨抜き", en: "Ribs 15° + Tweezers", zhHans: "腹骨 15° + 鱼骨夹", zhHant: "腹骨 15° + 魚骨夾"),
                            cutInstruction: LocalizedText(ja: "腹骨を削ぎ、中央の小骨を抜く", en: "Shave ribs & pull center pin bones", zhHans: "削去腹骨并拔除中线小刺", zhHant: "削去腹骨並拔除中線小刺"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "saba-3",
                        stepNumber: 5,
                        title: LocalizedText(ja: "切り分けて皮に飾り包丁", en: "Portion & Score the Skin", zhHans: "切块并在鱼皮划花刀", zhHant: "切塊並在魚皮劃花刀"),
                        beginnerInstruction: LocalizedText(
                            ja: "食べやすい大きさに切り分け、皮目を上にして中央に浅く（2mm程度）バッテン（×）の切り込みを入れます。煮崩れ防止＆味がよく染みます！",
                            en: "Cut into portions, place skin-side up, and score a shallow 2mm 'X' on the skin so flavor absorbs and skin won't burst.",
                            zhHans: "切成适口块状，皮朝上浅划约2mm的十字花刀，防破皮且更入味！",
                            zhHant: "切成適口塊狀，皮朝上淺劃約2mm的十字花刀，防破皮且更入味！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "食べやすい幅に切り分け、皮目に飾り包丁を入れて調理前準備完了です。",
                            en: "Portion cleanly and score the skin for braising or grilling.",
                            zhHans: "切块并在鱼皮划花刀即可下锅烹调。",
                            zhHant: "切塊並在魚皮劃花刀即可下鍋烹調。"
                        ),
                        tip: LocalizedText(
                            ja: "調理前に熱湯をサッと回しかける（霜降り）と味噌煮がプロの味になります。",
                            en: "Quickly blanch with hot water before simmering for restaurant-grade flavor.",
                            zhHans: "炖煮前用沸水快速淋烫鱼皮，成品毫无腥味。",
                            zhHant: "燉煮前用沸水快速淋燙魚皮，成品毫無腥味。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "皮に浅く 2mm", en: "Shallow 2mm Score", zhHans: "鱼皮浅划 2mm", zhHant: "魚皮淺劃 2mm"),
                            cutInstruction: LocalizedText(ja: "皮目に×印の切り込みを入れる", en: "Score an X on the skin", zhHans: "在鱼皮划十字花刀", zhHant: "在魚皮劃十字花刀"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-saba-flake",
                title: LocalizedText(ja: "ご飯泥棒！自家製サバフレーク", en: "Homemade Savory Mackerel Flakes", zhHans: "下饭神器！自制青花鱼松", zhHant: "下飯神器！自製鯖魚鬆"),
                failureCase: LocalizedText(ja: "身がボロボロに崩れた", en: "Flesh crumbled apart", zhHans: "鱼肉切碎散开", zhHant: "魚肉切碎散開"),
                summary: LocalizedText(ja: "崩れた身はほぐして甘辛く炒めるだけ！おにぎりやお弁当に大活躍します。", en: "Sauté crumbled mackerel with soy, ginger, and mirin for irresistible rice topping.", zhHans: "碎鱼肉加姜丝酱油炒成鱼松，拌饭做饭团超赞！", zhHant: "碎魚肉加薑絲醬油炒成魚鬆，拌飯做飯糰超讚！"),
                ingredients: LocalizedText(ja: "サバの身、生姜千切り、醤油・酒・みりん各大さじ1、白ごま", en: "Mackerel meat, ginger, 1 tbsp each soy/sake/mirin, sesame", zhHans: "青花鱼肉、姜丝、酱油/料酒/味醂各1大勺、白芝麻", zhHant: "鯖魚肉、薑絲、醬油/米酒/味醂各1大匙、白芝麻"),
                steps: LocalizedText(ja: "1. サバをフライパンで焼きながら菜箸で細かくほぐす\n2. 骨を取り除き調味料と生姜を加えて汁気が飛ぶまで炒る\n3. 白ごまを振って完成", en: "1. Pan-cook and flake with chopsticks\n2. Remove bones, add seasonings, cook until dry\n3. Top with sesame", zhHans: "1. 下锅炒散并挑去鱼刺\n2. 加姜丝和调料炒至收干\n3. 撒白芝麻出锅", zhHant: "1. 下鍋炒散並挑去魚刺\n2. 加薑絲和調料炒至收乾\n3. 撒白芝麻出鍋"),
                iconName: "sparkles"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .darkBlueStripe, bodyShape: .standardOval, expectedAspectRatio: 3.1, rgbReference: [0.30, 0.45, 0.56])
    )

    // MARK: - 4. サンマ（秋刀魚）
    static let sanma = FishSpecies(
        id: "sanma",
        name: LocalizedText(ja: "サンマ（秋刀魚）", en: "Pacific Saury (Sanma)", zhHans: "秋刀鱼", zhHant: "秋刀魚"),
        subtitle: LocalizedText(
            ja: "秋の王様！キッチンバサミで簡単に内臓処理・筒切りができます",
            en: "Autumn favorite—super easy gutting & cutting with kitchen shears",
            zhHans: "秋季美味！用厨房剪即可轻松去内脏和切段",
            zhHant: "秋季美味！用料理剪即可輕鬆去內臟和切段"
        ),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [9, 10, 11],
        themeHexColor: "#3D5A80",
        safetyInfo: SafetyInfo(
            anisakisRisk: .medium,
            guttingUrgency: LocalizedText(
                ja: "塩焼きでワタごと楽しむ場合は新鮮なうちに。苦味が苦手な方は購入当日に内臓を抜きましょう。",
                en: "Gut on purchase day unless grilling ultra-fresh with guts intact.",
                zhHans: "如不喜鱼内脏苦味，建议当天去内脏处理。",
                zhHant: "如不喜魚內臟苦味，建議當天去內臟處理。"
            ),
            rawEatingNote: LocalizedText(
                ja: "刺身にする場合は必ず「刺身用」表記のものを選び、内臓付近のアニサキスを目視確認してください。",
                en: "Use only sashimi-grade saury for raw dishes and inspect around the belly.",
                zhHans: "生食须选刺身级并目视检查腹部。",
                zhHant: "生食須選生魚片級並目視檢查腹部。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "お腹を洗う際、背骨の赤黒い部分を指の腹で軽くこすり流します。",
                en: "Lightly rub the dark line along the spine under cold water.",
                zhHans: "冷水下用指腹轻洗脊椎处血污。",
                zhHant: "冷水下用指腹輕洗脊椎處血污。"
            ),
            freshnessCheck: LocalizedText(
                ja: "下あごの先端が黄色く、背中が盛り上がって太っているものが脂が乗っています。",
                en: "Look for a yellow lower jaw tip and a plump, thick back.",
                zhHans: "下颌尖端发黄、鱼背厚实者油脂最丰富。",
                zhHant: "下顎尖端發黃、魚背厚實者油脂最豐富。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "sanma-grilled",
                dishCategory: .grilled,
                additionalDishCategories: [.kanroniNanban, .meatballs],
                routeTitle: LocalizedText(ja: "塩焼き（内臓取り・半身カット）", en: "Salt-Grilled (Gut & Halve)", zhHans: "盐烤（去内脏切半）", zhHant: "鹽烤（去內臟切半）"),
                estimatedMinutes: 4,
                steps: [
                    FilletingStep(
                        id: "sanma-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "首元を切り、内臓ごと引き抜いて血合いを洗う", en: "Remove Head, Guts & Bloodline", zhHans: "去头去内脏并洗净血合", zhHant: "去頭去內臟並洗淨血合"),
                        beginnerInstruction: LocalizedText(
                            ja: "表面を軽く水洗いし、頭を左にして置きます。包丁で首の付け根（胸ビレの後ろ）を中骨まで切ったら、頭を押さえて胴を横にスッと引き抜きます（ツボ抜き）。内臓が一緒に抜けるので、冷水で腹の中と血合いを洗い、水気を拭きます。",
                            en: "Rinse lightly and lay the fish head-left. With a knife, cut through the base of the neck (just behind the pectoral fin) down to the backbone, then hold the head and slide the body out sideways in one pull. The guts come away with it. Rinse the cavity and bloodline in cold water and pat dry.",
                            zhHans: "表面略冲洗，鱼头朝左放置。用菜刀在颈根部（胸鳍后方）切至中骨，按住鱼头将鱼身横向一拉抽出，内脏会一并带出。再用冷水洗净腹腔与血合并擦干。",
                            zhHant: "表面略沖洗，魚頭朝左放置。用菜刀在頸根部（胸鰭後方）切至中骨，按住魚頭將魚身橫向一拉抽出，內臟會一併帶出。再用冷水洗淨腹腔與血合並擦乾。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "首の付け根を包丁で切り、胴を引き抜いて内臓ごと取り、血合いを洗い流して水気を拭き取ります。",
                            en: "Remove the head behind the pectoral fin, slit the belly with the knife, rinse guts and bloodline, and pat dry.",
                            zhHans: "在胸鳍后切头，用刀剖腹，洗净内脏和血合并擦干。",
                            zhHant: "在胸鰭後切頭，用刀剖腹，洗淨內臟和血合並擦乾。"
                        ),
                        tip: LocalizedText(
                            ja: "塩焼きでワタを楽しみたい場合は、頭を落とさずお腹も切らずにそのまま焼いてもOKです！",
                            en: "For classic salt-grilled saury with savory innards, you can also grill whole without gutting.",
                            zhHans: "若盐烤想保留鱼肝风味，也可以不去内脏整条烤。",
                            zhHant: "若鹽烤想保留魚肝風味，也可以不去內臟整條烤。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁で首元を切って引き抜く", en: "Cut at Neck & Pull Out", zhHans: "刀切颈根并抽出", zhHant: "刀切頸根並抽出"),
                            cutInstruction: LocalizedText(ja: "首の付け根を切り、胴を引いて内臓を抜く", en: "Cut neck, pull body to remove guts", zhHans: "切颈根并抽出内脏", zhHant: "切頸根並抽出內臟"),
                            allowsKitchenShears: true
                        ),
                        timerSeconds: 900
                    ),
                    FilletingStep(
                        id: "sanma-fillet",
                        stepNumber: 2,
                        title: LocalizedText(ja: "中骨に沿って三枚におろす", en: "3-Piece Fillet Along Spine", zhHans: "沿主骨三片切", zhHant: "沿主骨三片切"),
                        beginnerInstruction: LocalizedText(
                            ja: "サンマは細長くて身が柔らかいので、包丁を中骨に平行（5°）に寝かせ、尾に向かって前後に小刻みに動かしながら一気に三枚におろします。",
                            en: "Saury is slender and soft—hold your blade flat at 5° parallel to the spine and glide smoothly toward the tail on both sides.",
                            zhHans: "秋刀鱼细长肉软，将刀平贴主骨（5°）向尾部轻锯滑切，两面片下鱼柳。",
                            zhHant: "秋刀魚細長肉軟，將刀平貼主骨（5°）向尾部輕鋸滑切，兩面片下魚柳。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背・腹に浅くガイドを入れてから、中骨に沿って一気に大名おろし（または三枚おろし）にします。",
                            en: "Score shallow lines and glide along the spine into 3 pieces.",
                            zhHans: "浅划引导线后贴主骨片下三片切。",
                            zhHant: "淺劃引導線後貼主骨片下三片切。"
                        ),
                        tip: LocalizedText(
                            ja: "塩焼き用なら三枚におろさず、そのまま筒切り・半身カットでOKです！",
                            en: "If grilling with salt, you can skip filleting and just halve the fish.",
                            zhHans: "如果是盐烤，可跳过三片切直接切半。",
                            zhHant: "如果是鹽烤，可跳過三片切直接切半。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "中骨に平行 5°", en: "Parallel 5°", zhHans: "平行主骨 5°", zhHant: "平行主骨 5°"),
                            cutInstruction: LocalizedText(ja: "力を抜いて中骨の上を滑らせる", en: "Glide lightly along the spine", zhHans: "轻力贴主骨滑动", zhHant: "輕力貼主骨滑動"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "sanma-bone",
                        stepNumber: 3,
                        title: LocalizedText(ja: "腹骨を斜めにすき取る", en: "Shave Off Belly Rib Bones", zhHans: "斜削去腹骨", zhHant: "斜削去腹骨"),
                        beginnerInstruction: LocalizedText(
                            ja: "おろした身のお腹側にある薄い腹骨に包丁を15°で当て、骨の下に刃を滑らせて薄く削ぎ落とします。",
                            en: "Place the blade at 15° under the thin rib bones on the belly side and shave them off thinly.",
                            zhHans: "刀刃斜15°贴着腹部薄骨下方，轻轻片去腹骨。",
                            zhHant: "刀刃斜15°貼著腹部薄骨下方，輕輕片去腹骨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "包丁を寝かせて腹骨を薄くすき取り、真ん中の小骨が気になる場合は軽く抜きます。",
                            en: "Trim rib bones flat and remove any bothersome pin bones.",
                            zhHans: "平刀片去腹骨并清理小刺。",
                            zhHant: "平刀片去腹骨並清理小刺。"
                        ),
                        tip: LocalizedText(
                            ja: "サンマの小骨は柔らかいので、蒲焼きや竜田揚げにするなら腹骨だけ取れば十分美味しく食べられます。",
                            en: "Saury pin bones are soft—for pan-frying or grilling, trimming just the belly ribs is plenty.",
                            zhHans: "秋刀鱼小刺较软，做蒲烧或炸鱼只需去掉腹骨即可。",
                            zhHant: "秋刀魚小刺較軟，做蒲燒或炸魚只需去掉腹骨即可。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 15°（寝かせる）", en: "Angle 15° (Flat)", zhHans: "角度 15°（平贴）", zhHant: "角度 15°（平貼）"),
                            cutInstruction: LocalizedText(ja: "腹骨に沿って薄く削ぎ落とす", en: "Shave thinly along belly ribs", zhHans: "贴着腹骨薄削", zhHant: "貼著腹骨薄削"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "sanma-cut",
                        stepNumber: 4,
                        title: LocalizedText(ja: "刺身・なめろう用に切り分ける（引き切り）", en: "Slice for Sashimi or Namero", zhHans: "切成刺身或鱼泥适口片", zhHant: "切成生魚片或魚泥適口片"),
                        beginnerInstruction: LocalizedText(
                            ja: "おろして腹骨を取った身を皮を下にして置き、包丁を少し寝かせて刃元から手前に一気に引き切り（そぎ切り）にします。刺身や漬け・なめろう用に食べやすく切り分けましょう。（※三枚おろしを塩焼きにする場合は切らずにそのまま焼いてもOK）",
                            en: "Lay the boned fillet skin-down and slice in a smooth pulling stroke from heel to tip at a slight angle for sashimi, marinating, or namero. (If grilling the fillets whole, you can skip cutting.)",
                            zhHans: "将去骨鱼片皮朝下放，刀身微斜，从刀根向自己一气拉切，切成适合刺身或腌渍的大小。（若整片直接煎烤也可不切）",
                            zhHant: "將去骨魚片皮朝下放，刀身微斜，從刀根向自己一氣拉切，切成適合生魚片或醃漬的大小。（若整片直接煎烤也可不切）"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "刃元から刃先を使って一気に引き切りにし、刺身や漬け用に切り分けます。",
                            en: "Pull smoothly from heel to tip to portion slices cleanly.",
                            zhHans: "从刀根顺滑拉切，分成适口刺身片。",
                            zhHant: "從刀根順滑拉切，分成適口生魚片。"
                        ),
                        tip: LocalizedText(
                            ja: "生食する場合はアニサキスライトや目視で身を確認し、鮮度の良いうちにお召し上がりください。",
                            en: "Inspect the fillet carefully (or with an anisakis light) if serving raw, and enjoy while fresh!",
                            zhHans: "若生食请仔仔细检查鱼肉并使用鲜度良好的秋刀鱼。",
                            zhHant: "若生食請仔細檢查魚肉並使用鮮度良好的秋刀魚。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "刃元から引き切り", en: "Heel-to-Tip Pull Slice", zhHans: "从刀根顺滑拉切", zhHant: "從刀根順滑拉切"),
                            cutInstruction: LocalizedText(ja: "おろした身を刺身サイズに引き切る", en: "Pull-slice fillet into serving pieces", zhHans: "将鱼片拉切成适口大小", zhHant: "將魚片拉切成適口大小"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-sanma-kabayaki",
                title: LocalizedText(ja: "甘辛サンマの蒲焼き丼", en: "Sweet-Savory Glazed Saury Bowl", zhHans: "蒲烧秋刀鱼盖饭", zhHant: "蒲燒秋刀魚蓋飯"),
                failureCase: LocalizedText(ja: "焼いたときに皮が破れた・身が割れた", en: "Skin tore or fish broke while grilling", zhHans: "煎烤时破皮或鱼身断裂", zhHant: "煎烤時破皮或魚身斷裂"),
                summary: LocalizedText(ja: "片栗粉をまぶして甘辛ダレを絡めれば、崩れた身も絶品どんぶりに！", en: "Dust with starch and glaze with teriyaki sauce over warm rice!", zhHans: "裹少许淀粉淋蒲烧汁，配白饭绝佳！", zhHant: "裹少許太白粉淋蒲燒汁，配白飯絕佳！"),
                ingredients: LocalizedText(ja: "サンマ、片栗粉、醤油・みりん・酒各大さじ1、砂糖小さじ2", en: "Saury, starch, 1 tbsp each soy/mirin/sake, 2 tsp sugar", zhHans: "秋刀鱼、淀粉、酱油/味醂/料酒各1大勺、糖2小勺", zhHant: "秋刀魚、太白粉、醬油/味醂/米酒各1大匙、糖2小匙"),
                steps: LocalizedText(ja: "1. 片栗粉を軽くまぶして焼く\n2. 合わせたタレを絡めてご飯にのせる", en: "1. Dust with starch and pan-fry\n2. Glaze with sauce and serve over rice", zhHans: "1. 裹淀粉煎至微脆\n2. 淋酱汁收浓盖在米饭上", zhHant: "1. 裹太白粉煎至微脆\n2. 淋醬汁收濃蓋在米飯上"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .silverBlue, bodyShape: .slenderLong, expectedAspectRatio: 4.5, rgbReference: [0.55, 0.62, 0.68])
    )

    // MARK: - 5. マダイ（鯛）
    static let madai = FishSpecies(
        id: "madai",
        name: LocalizedText(ja: "マダイ（真鯛）", en: "Red Sea Bream (Madai)", zhHans: "真鲷", zhHant: "真鯛"),
        subtitle: LocalizedText(
            ja: "お祝いやご馳走に！ウロコ飛び散り防止と三枚おろしに挑戦",
            en: "Celebration classic! Master splash-free scaling & crisp 3-piece filleting",
            zhHans: "节日宴客名鱼！掌握防飞溅刮鳞与三片切",
            zhHant: "節日宴客名魚！掌握防飛濺刮鱗與三片切"
        ),
        difficulty: .hard,
        isBeginnerRecommended: false,
        isProOnly: false,
        seasonMonths: [3, 4, 5, 10, 11],
        themeHexColor: "#D64933",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "ウロコと内臓を先に処理しておけば冷蔵で1〜2日熟成させて旨味を増すこともできます。",
                en: "Once scaled and gutted, it can even be aged 1–2 days in the fridge for richer umami.",
                zhHans: "先去鳞去内脏后可冷藏熟成1-2天，风味更佳。",
                zhHant: "先去鱗去內臟後可冷藏熟成1-2天，風味更佳。"
            ),
            rawEatingNote: LocalizedText(
                ja: "寄生虫リスクは比較的低い魚ですが、背ビレやエラの硬いトゲで手を切らないよう十分に注意してください。",
                en: "Low parasite risk, but watch out for sharp dorsal spines and gill covers!",
                zhHans: "寄生虫风险较低，但务必小心背鳍和鳃盖的尖刺扎手！",
                zhHant: "寄生蟲風險較低，但務必小心背鰭和鰓蓋的尖刺扎手！"
            ),
            bloodlineHandling: LocalizedText(
                ja: "血合いをしっかり洗い流し、頭と中骨は捨てずに塩焼きや「あら汁」「鯛めし」に活用できます。",
                en: "Rinse bloodline cleanly—save the head and spine for rich sea bream soup or rice!",
                zhHans: "洗净血合，鱼头和鱼骨可留作鲜美鱼汤或鲷鱼饭。",
                zhHant: "洗淨血合，魚頭和魚骨可留作鮮美魚湯或鯛魚飯。"
            ),
            freshnessCheck: LocalizedText(
                ja: "鮮やかな桜色で、目が澄んで盛り上がり、ヒレがピンと張っているものが新鮮です。",
                en: "Bright sakura-pink skin, clear bulging eyes, and firm fins.",
                zhHans: "体色粉红鲜亮、眼球饱满清澈、鱼鳍挺立。",
                zhHant: "體色粉紅鮮亮、眼球飽滿清澈、魚鰭挺立。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "madai-sashimi",
                dishCategory: .sashimi,
                routeTitle: LocalizedText(ja: "刺身・鯛めし（三枚おろし）", en: "Sashimi & Tai-meshi (3-Piece)", zhHans: "刺身・鲷鱼饭（三片切）", zhHant: "生魚片・鯛魚飯（三片切）"),
                estimatedMinutes: 15,
                steps: [
                    FilletingStep(
                        id: "madai-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ラップ越しにウロコ取り", en: "Scale Through Plastic Wrap", zhHans: "隔着保鲜膜刮鳞", zhHant: "隔著保鮮膜刮鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "新聞紙などを敷き、鯛にラップをかぶせます。ラップの上から包丁の背（またはウロコ取り）を尾から頭へ当てて、ウロコを落とします。ウロコがラップの中に収まるのでキッチンが汚れません。ヒレの際まで丁寧に。",
                            en: "Spread newspaper, then cover the sea bream with plastic wrap. Scrape through the wrap with the knife back (or a scaler) from tail to head, right up to the fin edges. The scales stay inside the wrap, so the kitchen stays clean.",
                            zhHans: "铺上报纸，给真鲷盖上保鲜膜。隔着保鲜膜用刀背（或刮鳞器）从尾向头刮，连鱼鳍边缘也要刮净。鱼鳞留在保鲜膜内，厨房不会弄脏。",
                            zhHant: "鋪上報紙，給真鯛蓋上保鮮膜。隔著保鮮膜用刀背（或刮鱗器）從尾向頭刮，連魚鰭邊緣也要刮淨。魚鱗留在保鮮膜內，廚房不會弄髒。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "ウロコ取りを使い、尾から頭へ、ヒレの際まで丁寧にウロコを落とします。",
                            en: "Use a dedicated scaler from tail to head, including around fins.",
                            zhHans: "用刮鳞器从尾向头彻底刮净，注意鱼鳍边缘。",
                            zhHant: "用刮鱗器從尾向頭徹底刮淨，注意魚鰭邊緣。"
                        ),
                        tip: LocalizedText(
                            ja: "背ビレのトゲが非常に鋭いので、キッチンバサミで先に少し切っておくと安全です。",
                            en: "Snip the sharp dorsal fin tips first with kitchen shears for safety.",
                            zhHans: "先用厨房剪剪掉尖锐的背鳍刺会更安全。",
                            zhHant: "先用料理剪剪掉尖銳的背鰭刺會更安全。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "袋の中でウロコ取り", en: "Scale Inside Bag", zhHans: "袋内刮鳞防飞溅", zhHant: "袋內刮鱗防飛濺"),
                            cutInstruction: LocalizedText(ja: "尾から頭へしっかりこすり落とす", en: "Scrape firmly tail to head", zhHans: "从尾向头用力刮除", zhHant: "從尾向頭用力刮除"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【ケガ注意】マダイの背ビレとエラのフチには非常に鋭いトゲがあります。最初にキッチンバサミでトゲ先を切ると安全です。",
                            en: "SHARP SPINES: Sea bream dorsal fins and gill edges are razor-sharp. Snip fin tips with shears first.",
                            zhHans: "【防扎伤注意】真鲷背鳍和鳃盖边缘非常锋利，建议先用厨房剪剪掉尖刺。",
                            zhHant: "【防刺傷注意】真鯛背鰭和鰓蓋邊緣非常鋒利，建議先用料理剪剪掉尖刺。"
                        )
                    ),
                    FilletingStep(
                        id: "madai-head",
                        stepNumber: 2,
                        title: LocalizedText(ja: "エラと内臓を取り、頭を落とす", en: "Remove Gills & Guts, Then the Head", zhHans: "去鳃去内脏再去头", zhHant: "去鰓去內臟再去頭"),
                        beginnerInstruction: LocalizedText(
                            ja: "まずエラぶたを開き、エラの付け根（エラ膜）に包丁を入れて切ります。肛門から胸ビレの下まで腹を切り開き、エラと内臓をまとめて引き出し、背骨沿いの血合いに切れ目を入れて流水でかき出して洗い、水気を拭きます。最後に胸ビレを持ち上げ、その後ろから斜めに包丁を入れて、反対側も同様に切り、背骨の関節で頭を落とします。",
                            en: "First open the gill cover and cut the gill membrane at the base. Slit the belly from the vent up under the pectoral fin, pull out gills and guts together, score the bloodline along the backbone, scrub it out under running water, and pat dry. Finally lift the pectoral fin, cut diagonally behind it, do the same on the other side, and cut through the backbone joint to remove the head.",
                            zhHans: "先掀开鳃盖，切断鳃根部的鳃膜。从肛门到胸鳍下方剖开鱼腹，将鳃和内脏一并拉出，在脊骨旁血合处划一刀，用流水冲洗干净并擦干。最后抬起胸鳍，在其后方斜切，翻面同样处理，沿脊骨关节切下鱼头。",
                            zhHant: "先掀開鰓蓋，切斷鰓根部的鰓膜。從肛門到胸鰭下方剖開魚腹，將鰓和內臟一併拉出，在脊骨旁血合處劃一刀，用流水沖洗乾淨並擦乾。最後抬起胸鰭，在其後方斜切，翻面同樣處理，沿脊骨關節切下魚頭。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "出刃の刃元で背骨の関節を探して断ち切り頭を落とし、腹を開いて内臓・血合いを洗い流します。",
                            en: "Find and sever the neck joint with the Deba heel, open belly, and wash guts & bloodline.",
                            zhHans: "用出刃刀根找准关节去头，剖腹洗净内脏血合。",
                            zhHant: "用出刃刀根找準關節去頭，剖腹洗淨內臟血合。"
                        ),
                        tip: LocalizedText(
                            ja: "骨が硬いので無理に叩き切らず、背骨の「関節の隙間」に刃を当てるとスッと切れます。",
                            en: "Don't force through solid bone—aim for the soft joint gap between vertebrae.",
                            zhHans: "不要硬砍骨头，刀刃对准脊椎骨关节缝隙就能轻松切断。",
                            zhHant: "不要硬砍骨頭，刀刃對準脊椎骨關節縫隙就能輕鬆切斷。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.headCut),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "斜め 45° 関節を狙う", en: "45° Aim at Joint", zhHans: "斜切 45° 找准关节", zhHant: "斜切 45° 找準關節"),
                            cutInstruction: LocalizedText(ja: "胸ビレの後ろに沿って頭を落とす", en: "Cut behind pectoral fin to remove head", zhHans: "沿胸鳍后方斜切去头", zhHant: "沿胸鰭後方斜切去頭"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "madai-2",
                        stepNumber: 3,
                        title: LocalizedText(ja: "中骨に沿って三枚におろす", en: "3-Piece Fillet Along Spine", zhHans: "沿主骨三片切", zhHant: "沿主骨三片切"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹側→背側の順に皮と身にガイド切れ目を入れ、包丁を中骨に平行（5°）に滑らせて片身を外します。裏返して背→腹の順に反対側もおろします。",
                            en: "Score belly then back, glide the knife parallel (5°) over the spine to detach the top fillet, then flip and repeat back then belly.",
                            zhHans: "先腹后背划开切口，刀身平行（5°）贴主骨滑切取下上半身，翻面按背到腹切下下半身。",
                            zhHant: "先腹後背劃開切口，刀身平行（5°）貼主骨滑切取下上半身，翻面按背到腹切下下半身。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹→背→背→腹の順に中骨へコツコツ当てて切り進め、最後に尾側の付け根を切り離します。",
                            en: "Cut belly → back, then back → belly along the spine and detach at the tail.",
                            zhHans: "按腹→背、背→腹顺序贴骨切进，完成三片切。",
                            zhHant: "按腹→背、背→腹順序貼骨切進，完成三片切。"
                        ),
                        tip: LocalizedText(
                            ja: "アラ（頭と中骨）は塩を振って熱湯にくぐらせると最高の「鯛のあら汁」になります！",
                            en: "Never throw away the head & bones—they make incredible soup!",
                            zhHans: "鱼头和鱼骨千万别扔，煮汤鲜掉眉毛！",
                            zhHant: "魚頭和魚骨千萬別扔，煮湯鮮美無比！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "中骨に平行 5°", en: "Parallel 5°", zhHans: "平行主骨 5°", zhHant: "平行主骨 5°"),
                            cutInstruction: LocalizedText(ja: "背・腹から中骨に沿って切る", en: "Cut along spine from back & belly", zhHans: "从背腹两侧贴主骨切开", zhHant: "從背腹兩側貼主骨切開"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "madai-bone",
                        stepNumber: 4,
                        title: LocalizedText(ja: "腹骨をすき、太い血合い骨を抜く", en: "Trim Ribs & Pull Pin Bones", zhHans: "片去腹骨并拔除粗刺", zhHant: "片去腹骨並拔除粗刺"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹骨に沿わせて包丁を15°に寝かせて薄く削ぎ落とし、中央に並ぶ硬くて太い血合い骨を骨抜きで1本ずつ抜きます。",
                            en: "Shave off rib bones thinly at 15°, then pull the thick center pin bones one by one with tweezers.",
                            zhHans: "斜15°薄削去腹骨，再用鱼骨夹逐根拔除中间较粗的小刺。",
                            zhHant: "斜15°薄削去腹骨，再用魚骨夾逐根拔除中間較粗的小刺。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨を逆さ包丁ですき取り、硬い血合い骨を骨抜きで抜き取ります。",
                            en: "Trim rib bones cleanly and pluck out the sturdy pin bones.",
                            zhHans: "片去腹骨后用骨夹拔净中间硬刺。",
                            zhHant: "片去腹骨後用骨夾拔淨中間硬刺。"
                        ),
                        tip: LocalizedText(
                            ja: "マダイの血合い骨は太くて硬いので、骨抜きをしっかり握って頭側へ斜めに引くと抜けやすいです。",
                            en: "Sea bream pin bones are thick—grip firmly and pull slightly toward the head direction.",
                            zhHans: "真鲷中线刺较粗，夹紧向鱼头方向斜拔最省力。",
                            zhHant: "真鯛中線刺較粗，夾緊向魚頭方向斜拔最省力。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "腹骨 15° + 骨抜き", en: "Ribs 15° + Tweezers", zhHans: "腹骨 15° + 鱼骨夹", zhHant: "腹骨 15° + 魚骨夾"),
                            cutInstruction: LocalizedText(ja: "腹骨を削ぎ、血合い骨を1本ずつ抜く", en: "Shave ribs & pluck pin bones", zhHans: "削去腹骨并逐根拔刺", zhHant: "削去腹骨並逐根拔刺"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "madai-skin",
                        stepNumber: 5,
                        title: LocalizedText(ja: "皮を引いて刺身用に整える", en: "Skin Fillet for Sashimi", zhHans: "剥皮整修准备切刺身", zhHant: "剝皮整修準備切生魚片"),
                        beginnerInstruction: LocalizedText(
                            ja: "皮を下にして尾側から皮と身の間に包丁を25°で入れ、皮を左手で左右に揺らしながら包丁を前に滑らせて皮を引きます。",
                            en: "Place skin-side down, wedge the blade at 25° at the tail end, and wiggle the skin with your left hand while gliding forward.",
                            zhHans: "皮朝下，从尾端以25°切入皮肉之间，左手左右轻拉鱼皮同时向前推刀剥皮。",
                            zhHant: "皮朝下，從尾端以25°切入皮肉之間，左手左右輕拉魚皮同時向前推刀剝皮。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "尾側から皮を引き、食べやすい厚さのそぎ切り・平造りにして刺身や鯛めしにします。",
                            en: "Skin from tail to head, then slice into sashimi or portion for tai-meshi.",
                            zhHans: "从尾向头剥皮后切片做刺身或鲷鱼饭。",
                            zhHant: "從尾向頭剝皮後切片做生魚片或鯛魚飯。"
                        ),
                        tip: LocalizedText(
                            ja: "鯛めし・焼き物・湯引き（皮霜造り）にする場合は皮をむかずにそのまま使ってOK！",
                            en: "Leave the skin on if making tai-meshi, grilling, or skin-seared sashimi!",
                            zhHans: "做鲷鱼饭、盐烤或烫皮刺身时可以保留鱼皮！",
                            zhHant: "做鯛魚飯、鹽烤或燙皮生魚片時可以保留魚皮！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 25°（寝かせる）", en: "Angle 25° (Flat)", zhHans: "角度 25°（平贴）", zhHant: "角度 25°（平貼）"),
                            cutInstruction: LocalizedText(ja: "尾→頭へ皮と身の間を滑らせる", en: "Slide between skin and flesh tail → head", zhHans: "从尾向头贴皮推切", zhHant: "從尾向頭貼皮推切"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-madai-taimeshi",
                title: LocalizedText(ja: "炊飯器で一発！絶品鯛めし", en: "One-Pot Rice Cooker Sea Bream Rice", zhHans: "电饭煲一键鲜美鲷鱼饭", zhHant: "電鍋一鍵鮮美鯛魚飯"),
                failureCase: LocalizedText(ja: "刺身用に綺麗に切れなかった・アラが余った", en: "Sashimi slices uneven or leftover trimmings", zhHans: "刺身切得不够齐整或剩余鱼肉", zhHant: "生魚片切得不夠齊整或剩餘魚肉"),
                summary: LocalizedText(ja: "お米と一緒に炊飯器に入れるだけ！崩れた身もほぐして混ぜるので失敗ゼロ。", en: "Cook with rice in a rice cooker—flaked together, unevenness disappears!", zhHans: "与大米同煮后拌匀，碎鱼肉也能变身高级料理！", zhHant: "與白米同煮後拌勻，碎魚肉也能變身高級料理！"),
                ingredients: LocalizedText(ja: "鯛の身やアラ、米2合、白だし大さじ2、酒大さじ2、生姜千切り", en: "Sea bream, 2 cups rice, 2 tbsp dashi, 2 tbsp sake, ginger", zhHans: "鲷鱼肉、大米2杯、白高汤2大勺、料酒2大勺、姜丝", zhHant: "鯛魚肉、白米2杯、白高湯2大匙、米酒2大匙、薑絲"),
                steps: LocalizedText(ja: "1. 鯛に軽く塩を振って表面を軽く焼く\n2. 研いだ米・調味料・鯛を入れて通常炊飯\n3. 骨を除いてほぐし混ぜて完成", en: "1. Lightly salt & sear fish\n2. Cook with rice & seasonings\n3. Remove bones, fluff and serve", zhHans: "1. 鱼肉微煎表面\n2. 与米和调料一起电饭煲煮熟\n3. 去骨拌匀即可", zhHant: "1. 魚肉微煎表面\n2. 與米和調料一起電鍋煮熟\n3. 去骨拌勻即可"),
                iconName: "sparkles"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .pinkRed, bodyShape: .tallRound, expectedAspectRatio: 1.9, rgbReference: [0.85, 0.45, 0.44])
    )

    // MARK: - 6. カレイ（鰈）
    static let karei = FishSpecies(
        id: "karei",
        name: LocalizedText(ja: "カレイ（鰈）", en: "Flounder (Karei)", zhHans: "鲽鱼（比目鱼）", zhHant: "鰈魚（比目魚）"),
        subtitle: LocalizedText(
            ja: "煮付けの王道！平たい魚ならではの切り方とヌメリ取り",
            en: "Classic simmered fish—learn how to prep flatfish cleanly",
            zhHans: "红烧经典！掌握扁平鱼的去黏液与切法",
            zhHant: "紅燒經典！掌握扁平魚的去黏液與切法"
        ),
        difficulty: .medium,
        isBeginnerRecommended: false,
        isProOnly: false,
        seasonMonths: [11, 12, 1, 2, 3],
        themeHexColor: "#7F5539",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "表面のヌメリが臭みの原因になります。包丁の背で優しくしごいて洗い落としましょう。",
                en: "Surface slime causes odor—scrape gently with the back of a knife and rinse.",
                zhHans: "表皮黏液是腥味来源，用刀背轻刮冲洗干净。",
                zhHant: "表皮黏液是腥味來源，用刀背輕刮沖洗乾淨。"
            ),
            rawEatingNote: LocalizedText(
                ja: "スーパーの切り身・丸カレイは基本的に煮付けや唐揚げなど加熱調理用です。",
                en: "Supermarket flounder is best suited for simmering or frying.",
                zhHans: "超市常见鲽鱼通常适合红烧、清蒸或油炸熟食。",
                zhHant: "超市常見鰈魚通常適合紅燒、清蒸或油炸熟食。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "内臓は頭の下の小さな腹部に集まっています。指先で丁寧に洗い出しましょう。",
                en: "Guts sit in a small pocket behind the head—rinse carefully with your finger.",
                zhHans: "内脏集中在头下方小腹腔内，用手指轻柔洗净。",
                zhHant: "內臟集中在頭下方小腹腔內，用手指輕柔洗淨。"
            ),
            freshnessCheck: LocalizedText(
                ja: "白いお腹側に透明感とツヤがあり、ふっくら厚みのあるものが良品です。",
                en: "Look for a glossy white underside and plump body.",
                zhHans: "白色鱼腹有光泽且鱼身厚实者新鲜。",
                zhHant: "白色魚腹有光澤且魚身厚實者新鮮。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "karei-simmered",
                dishCategory: .simmered,
                routeTitle: LocalizedText(ja: "煮付け用下処理（筒切り・飾り包丁）", en: "Simmered Prep (Portion & Score)", zhHans: "红烧预处理（切块划花刀）", zhHant: "紅燒前處理（切塊劃花刀）"),
                estimatedMinutes: 7,
                steps: [
                    FilletingStep(
                        id: "karei-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "表と裏のウロコ・ヌメリを取る", en: "Scrape Scales & Slime off Both Sides", zhHans: "刮净两面鱼鳞与黏液", zhHant: "刮淨兩面魚鱗與黏液"),
                        beginnerInstruction: LocalizedText(
                            ja: "カレイを置き、包丁の刃を立てて尾から頭に向かって小刻みに動かし、細かいウロコとヌメリをこそげ取ります。ヒレの際や頭のまわりも忘れずに。裏返して白い面も同じように取り、流水で洗い流します。",
                            en: "Hold the knife upright and scrape in short strokes from tail to head to remove the fine scales and slime, including along the fins and around the head. Flip and do the white side too, then rinse under running water.",
                            zhHans: "将刀刃立起，从尾向头小幅刮动，刮除细鳞与黏液，鱼鳍边缘与头部周围也别遗漏。翻面后白色一侧同样处理，再用流水冲净。",
                            zhHant: "將刀刃立起，從尾向頭小幅刮動，刮除細鱗與黏液，魚鰭邊緣與頭部周圍也別遺漏。翻面後白色一側同樣處理，再用流水沖淨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "包丁で表裏のウロコとヌメリをこそげ取り、水洗いします。",
                            en: "Scrape scales and slime off both sides with the knife and rinse.",
                            zhHans: "用刀刮净两面鳞片与黏液后冲洗。",
                            zhHant: "用刀刮淨兩面鱗片與黏液後沖洗。"
                        ),
                        tip: LocalizedText(
                            ja: "カレイのウロコはとても細かいので、指でなでてザラザラが残っていないか確認しましょう。",
                            en: "Flounder scales are very fine—run your finger over the skin to check no rough patches remain.",
                            zhHans: "鲽鱼鳞片很细，可用手指抚摸确认没有粗糙残留。",
                            zhHant: "鰈魚鱗片很細，可用手指撫摸確認沒有粗糙殘留。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "刃を立てて小刻みに", en: "Knife Upright, Short Strokes", zhHans: "刀刃立起小幅刮", zhHant: "刀刃立起小幅刮"),
                            cutInstruction: LocalizedText(ja: "尾から頭へウロコをこそげ取る（表裏とも）", en: "Scrape tail to head, both sides", zhHans: "从尾向头刮鳞（两面）", zhHant: "從尾向頭刮鱗（兩面）"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "karei-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭を切り落とし、内臓を取り出す", en: "Cut Off the Head & Remove Guts", zhHans: "切下鱼头并取出内脏", zhHant: "切下魚頭並取出內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "黒い面を上にして、エラぶたのすぐ後ろ（頭の付け根）に沿って包丁を斜めに入れ、中骨まで切ったら裏返して同じ位置から切り、頭を落とします。頭と一緒に内臓が付いてくるので引き出し、腹の中の残りや血合いを流水で洗って水気を拭きます。",
                            en: "Dark side up, cut diagonally along the back edge of the gill cover down to the backbone, flip and cut from the same line to remove the head. Pull the guts out with the head, rinse out the cavity and bloodline, and pat dry.",
                            zhHans: "深色面朝上，沿鳃盖正后方（头根部）斜切至中骨，翻面从同一位置切下鱼头。内脏会随鱼头一起拉出，再用流水洗净腹内残留与血合并擦干。",
                            zhHant: "深色面朝上，沿鰓蓋正後方（頭根部）斜切至中骨，翻面從同一位置切下魚頭。內臟會隨魚頭一起拉出，再用流水洗淨腹內殘留與血合並擦乾。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "エラぶたの後ろで頭を落とし、内臓を引き出して腹の中を洗い、水気を拭きます。",
                            en: "Remove the head behind the gill cover, pull out the guts, rinse the cavity, and pat dry.",
                            zhHans: "在鳃盖后切头，拉出内脏洗净腹腔并擦干。",
                            zhHant: "在鰓蓋後切頭，拉出內臟洗淨腹腔並擦乾。"
                        ),
                        tip: LocalizedText(
                            ja: "子持ちカレイの卵（オレンジ色の袋）は煮付けにすると美味しいので、破らないよう残しておきましょう。",
                            en: "If there's roe (an orange sac), keep it intact—it's delicious simmered.",
                            zhHans: "若有橙色鱼籽请小心保留，红烧非常美味。",
                            zhHant: "若有橙色魚卵請小心保留，紅燒非常美味。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.headCut),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "エラぶたの後ろを斜めに", en: "Diagonal Behind Gill Cover", zhHans: "鳃盖后斜切", zhHant: "鰓蓋後斜切"),
                            cutInstruction: LocalizedText(ja: "表裏から切って頭を落とし内臓を出す", en: "Cut both sides, remove head & guts", zhHans: "两面切下鱼头取出内脏", zhHant: "兩面切下魚頭取出內臟"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "karei-cut",
                        stepNumber: 3,
                        title: LocalizedText(ja: "鍋の大きさに合わせて筒切りにする", en: "Cut into Portions to Fit Your Pan", zhHans: "按锅具大小切段（筒切）", zhHant: "按鍋具大小切段（筒切）"),
                        beginnerInstruction: LocalizedText(
                            ja: "鍋に入る大きさに合わせ、包丁を垂直に当てて中骨ごと2〜3等分の筒切りにします。小さいカレイは切らずにそのままでOKです。（※お好みで黒い皮の身の厚いところに浅く切れ目を入れると煮崩れしにくくなります）",
                            en: "Cut straight down through the backbone into 2–3 portions to fit your pot (small flounder can stay whole). Optionally, score a shallow cut on the thick dark side to help prevent curling.",
                            zhHans: "按锅的大小，将刀垂直连中骨切成2～3段（小鲽鱼可整条不切）。（也可在深色鱼皮较厚处浅划一刀防破皮）",
                            zhHant: "按鍋的大小，將刀垂直連中骨切成2～3段（小鰈魚可整條不切）。（也可在深色魚皮較厚處淺劃一刀防破皮）"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "中骨ごと垂直に2〜3等分の筒切りにします。",
                            en: "Cut vertically through the bone into 2–3 portions.",
                            zhHans: "连骨垂直切成2～3段。",
                            zhHant: "連骨垂直切成2～3段。"
                        ),
                        tip: LocalizedText(
                            ja: "中骨は硬いので、包丁の背に手のひらを添えて真上から体重をかけると安全に切れます。",
                            en: "The backbone is hard—press down on the knife spine with your palm for a safe, clean cut.",
                            zhHans: "中骨较硬，用手掌压住刀背垂直向下切更安全。",
                            zhHant: "中骨較硬，用手掌壓住刀背垂直向下切更安全。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "垂直 90° で筒切り", en: "90° Vertical Cut", zhHans: "垂直 90° 切段", zhHant: "垂直 90° 切段"),
                            cutInstruction: LocalizedText(ja: "中骨ごと2〜3等分に切り分ける", en: "Cut through backbone into 2–3 pieces", zhHans: "连骨切成2～3段", zhHant: "連骨切成2～3段"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "karei-karaage",
                dishCategory: .fry,
                routeTitle: LocalizedText(ja: "小ぶりカレイの唐揚げ（骨ごとサクサク）", en: "Small Flounder Karaage (Whole Crispy)", zhHans: "小鲽鱼整条炸酥（连骨可食）", zhHant: "小鰈魚整條炸酥（連骨可食）"),
                estimatedMinutes: 8,
                steps: [
                    FilletingStep(
                        id: "karei-karaage-clean",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ウロコ・ヌメリ取りと、頭を落として内臓を出す", en: "Scale, Remove Head & Guts", zhHans: "刮鳞去黏液并去头去内脏", zhHant: "刮鱗去黏液並去頭去內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "シンクで包丁の刃を立て、尾から頭に向かって表裏のウロコとヌメリをこそげ落とします。次に頭の付け根に包丁を入れて頭を切り落とし、切り口から内臓をかき出して、腹の中を流水できれいに洗います。",
                            en: "In the sink, scrape scales and slime from both sides with the knife held upright, tail to head. Then cut the head off at its base, scrape out the guts through the cut, and rinse the cavity clean under running water.",
                            zhHans: "在水槽边将刀刃立起，从尾向头刮净两面鱼鳞与黏液。接着在头根部切下鱼头，从切口掏出内脏，再用流水冲洗干净腹腔。",
                            zhHant: "在水槽邊將刀刃立起，從尾向頭刮淨兩面魚鱗與黏液。接著在頭根部切下魚頭，從切口掏出內臟，再用流水沖洗乾淨腹腔。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "表裏のヌメリ・ウロコを取り、頭下の腹を裂いてエラと内臓を出し水洗いします。",
                            en: "Clean slime/scales, slit belly pocket, remove gills/guts, and rinse.",
                            zhHans: "刮净黏液鱼鳞，剖开腹腔去鳃去内脏洗净。",
                            zhHant: "刮淨黏液魚鱗，剖開腹腔去鰓去內臟洗淨。"
                        ),
                        tip: LocalizedText(
                            ja: "唐揚げ用の小ぶりなカレイは頭を残したまま姿揚げにすると見た目も豪華で、骨までカリッと食べられます。",
                            en: "Keep the head on for small whole-fried flounder—the bones turn crisp and edible!",
                            zhHans: "油炸用小鲽鱼保留鱼头整条炸，造型好看且连鱼骨都能酥脆吃下。",
                            zhHant: "油炸用小鰈魚保留魚頭整條炸，造型好看且連魚骨都能酥脆吃下。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁の背 30°", en: "Knife Spine 30°", zhHans: "刀背 30°", zhHant: "刀背 30°"),
                            cutInstruction: LocalizedText(ja: "両面のヌメリを取り腹の中を洗う", en: "Scrape both sides & clean belly", zhHans: "刮净两面并清洗腹腔", zhHant: "刮淨兩面並清洗腹腔"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "karei-karaage-fins",
                        stepNumber: 2,
                        title: LocalizedText(ja: "ヒレ先を整え、骨に届く斜め切れ目を入れる", en: "Trim Fin Edges & Score to the Bone", zhHans: "修剪鱼鳍并划斜刀至骨", zhHant: "修剪魚鰭並劃斜刀至骨"),
                        beginnerInstruction: LocalizedText(
                            ja: "硬い尾の先を包丁で切り落とします。次に黒い皮側の厚い身に、包丁で骨に当たる深さまで2〜3本の切れ目を入れます（反対側も同様）。これで油が中までしっかり通り、二度揚げで骨までサクサクになります。",
                            en: "Cut off the hard tip of the tail with the knife. Then make 2–3 cuts down to the bone in the thick flesh of the dark side (and the other side too). This lets the oil reach the center and makes the bones crisp when double-fried.",
                            zhHans: "用刀切掉坚硬的尾尖。再在深色一面较厚的鱼肉上划2～3刀至碰到骨头（另一面同样）。这样热油能渗透到里面，二次油炸后连骨都酥脆。",
                            zhHant: "用刀切掉堅硬的尾尖。再在深色一面較厚的魚肉上劃2～3刀至碰到骨頭（另一面同樣）。這樣熱油能滲透到裡面，二次油炸後連骨都酥脆。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "ヒレ先を揃えて両面に骨まで届く斜め切り込みを入れます。",
                            en: "Trim fin tips and score diagonally down to the bone on both sides.",
                            zhHans: "修齐鳍边并在两面划斜刀至骨。",
                            zhHant: "修齊鰭邊並在兩面劃斜刀至骨。"
                        ),
                        tip: LocalizedText(
                            ja: "骨に当たるまで深く切り込むことで、揚げ時間短縮＆身離れの良さが格段にアップします！",
                            en: "Scoring right down to the bone speeds up frying and makes eating effortless!",
                            zhHans: "切到鱼骨不仅缩短油炸时间，吃的时候也更容易夹取鱼肉！",
                            zhHant: "切到魚骨不僅縮短油炸時間，吃的時候也更容易夾取魚肉！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "骨まで届く深め切れ目", en: "Deep Score to Bone", zhHans: "深划至鱼骨", zhHant: "深劃至魚骨"),
                            cutInstruction: LocalizedText(ja: "ヒレを整え両面に2〜3本切り込む", en: "Trim fins & score 2–3 cuts", zhHans: "修鳍并在两面划2-3刀", zhHant: "修鰭並在兩面劃2-3刀"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "karei-karaage-dry",
                        stepNumber: 3,
                        title: LocalizedText(ja: "水気を完全に拭き、片栗粉を薄くまぶす", en: "Pat Completely Dry & Dust with Starch", zhHans: "彻底擦干并薄拍淀粉", zhHant: "徹底擦乾並薄拍太白粉"),
                        beginnerInstruction: LocalizedText(
                            ja: "キッチンペーパーで表面と腹の中・切れ目の間まで水気を徹底的に拭き取ります。軽く塩・こしょうを振り、揚げの直前に片栗粉を薄く均一にはたいて余分な粉を落とせば唐揚げ準備完了！",
                            en: "Blot all moisture inside the pocket and score lines with paper towels. Season lightly with salt & pepper, then dust evenly with potato starch right before frying.",
                            zhHans: "用厨房纸彻底吸干表面、腹腔及刀口内水分，撒少许盐和胡椒，下锅前薄拍一层淀粉即可油炸。",
                            zhHant: "用廚房紙徹底吸乾表面、腹腔及刀口內水分，撒少許鹽和胡椒，下鍋前薄拍一層太白粉即可油炸。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "水気を完全に拭き取り、下味と片栗粉を薄くまぶします。",
                            en: "Pat dry thoroughly, season, and coat lightly with starch.",
                            zhHans: "彻底擦干后调味并薄拍淀粉。",
                            zhHant: "徹底擦乾後調味並薄拍太白粉。"
                        ),
                        tip: LocalizedText(
                            ja: "水分が残っていると油ハネの原因になります。切れ目の中までペーパーを押し当てて拭きましょう。",
                            en: "Any trapped moisture causes oil splatter—press paper towels right into the score cuts!",
                            zhHans: "切口内残留水分容易溅油，务必用厨房纸按压吸干。",
                            zhHant: "切口內殘留水分容易濺油，務必用廚房紙按壓吸乾。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水気拭き→片栗粉", en: "Dry → Starch Coat", zhHans: "吸干→拍淀粉", zhHant: "吸乾→拍太白粉"),
                            cutInstruction: LocalizedText(ja: "切れ目の水気まで拭いて粉付け", en: "Blot score cuts & dust evenly", zhHans: "吸干刀口水分并拍粉", zhHant: "吸乾刀口水分並拍粉"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "karei-meuniere",
                dishCategory: .grilled,
                routeTitle: LocalizedText(ja: "5枚おろし（ムニエル・ソテー用）", en: "5-Piece Fillet (for Meunière / Sauté)", zhHans: "五片切（黄油香煎专用）", zhHant: "五片切（奶油香煎專用）"),
                estimatedMinutes: 14,
                steps: [
                    FilletingStep(
                        id: "karei-5-clean",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ウロコ・ヌメリ取りと、エラ・内臓の処理", en: "Scale, Slime, Gills & Guts", zhHans: "去鳞去黏液并处理鳃与内脏", zhHant: "去鱗去黏液並處理鰓與內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "包丁の刃を立てて尾から頭へ両面のウロコをこそげ取ります。エラぶたの下から包丁でエラを切り外し、腹に包丁を入れて内臓を取り出します（頭は付けたままでOK）。流水でヌメリと腹の中の血合いを洗い、水気をしっかり拭き取ります。",
                            en: "Scrape the scales off both sides with the knife held upright, tail to head. Cut the gills free from under the gill cover, slit the belly and take out the guts (the head can stay on). Rinse off slime and bloodline under running water and wipe thoroughly dry.",
                            zhHans: "将刀刃立起，从尾向头刮净两面鱼鳞。从鳃盖下用刀切下鱼鳃，剖开鱼腹取出内脏（鱼头可保留）。用流水冲净黏液与腹内血合，并彻底擦干。",
                            zhHant: "將刀刃立起，從尾向頭刮淨兩面魚鱗。從鰓蓋下用刀切下魚鰓，剖開魚腹取出內臟（魚頭可保留）。用流水沖淨黏液與腹內血合，並徹底擦乾。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "ウロコ取り後、カマ後ろから頭と内臓を外して水洗い・水気拭きします。",
                            en: "Scale, remove head & guts behind the collar, rinse, and blot dry.",
                            zhHans: "去鳞后切下鱼头带出内脏，洗净擦干。",
                            zhHant: "去鱗後切下魚頭帶出內臟，洗淨擦乾。"
                        ),
                        tip: LocalizedText(
                            ja: "5枚おろしは包丁の滑りが命！まな板と魚の水気を最初に拭いておくと手が滑りません。",
                            en: "Dry your board and fish first so your hands never slip while filleting flatfish!",
                            zhHans: "五片切讲究稳准，先擦干砧板和鱼身防滑最关键！",
                            zhHant: "五片切講究穩準，先擦乾砧板和魚身防滑最關鍵！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "頭・内臓を斜めカット", en: "Angled Head/Gut Cut", zhHans: "斜切去头与内脏", zhHant: "斜切去頭與內臟"),
                            cutInstruction: LocalizedText(ja: "ウロコを落とし頭と内臓を外す", en: "Scale & detach head with guts", zhHans: "去鳞并斜切去头内脏", zhHant: "去鱗並斜切去頭內臟"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "karei-5-fillet",
                        stepNumber: 2,
                        title: LocalizedText(ja: "中央線から上下2枚をおろす（表側）", en: "Fillet Top 2 Pieces Along Center Line", zhHans: "沿中线片下正面2片鱼肉", zhHant: "沿中線片下正面2片魚肉"),
                        beginnerInstruction: LocalizedText(
                            ja: "黒い皮側を上にして尾を左（または手前）に置き、真ん中の背骨のラインに沿って尾から頭へ1本まっすぐ切り込みを入れます。次に包丁を水平に寝かせ、中骨の上を滑らせるように背中側・お腹側それぞれの身を骨から外して2枚おろします。",
                            en: "Place dark side up, slice straight down the center spine line, then glide your knife flat along the bones to lift the dorsal and ventral fillets off the top side (2 pieces).",
                            zhHans: "深色面朝上，沿正中脊骨线切开后，将刀平贴骨面左右滑切，依次片下背侧与腹侧2片鱼肉。",
                            zhHant: "深色面朝上，沿正中脊骨線切開後，將刀平貼骨面左右滑切，依序片下背側與腹側2片魚肉。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "黒い面の中央線に包丁を入れ、中骨に沿わせて上身2枚を順に外します。",
                            en: "Score center spine on dark side and glide blade along bones to remove 2 top fillets.",
                            zhHans: "沿中线切开后贴骨片下正面2片鱼肉。",
                            zhHant: "沿中線切開後貼骨片下正面2片魚肉。"
                        ),
                        tip: LocalizedText(
                            ja: "平たい魚は1回で奥まで切ろうとせず、2〜3回に分けて骨に刃をコツコツ当てながら進めると綺麗におろせます。",
                            en: "Use 2–3 gentle passes feeling the bone with the blade tip rather than one deep cut.",
                            zhHans: "分2-3刀轻贴鱼骨推进，能把肉片得完整不浪费。",
                            zhHant: "分2-3刀輕貼魚骨推進，能把肉片得完整不浪費。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "中央線＋水平 5°", en: "Center Cut + Flat 5°", zhHans: "中线切入＋水平 5°", zhHant: "中線切入＋水平 5°"),
                            cutInstruction: LocalizedText(ja: "中央から背側・腹側の2枚を外す", en: "Lift top 2 fillets from center", zhHans: "从中央向两侧片下2片鱼肉", zhHant: "從中央向兩側片下2片魚肉"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "karei-5-flip",
                        stepNumber: 3,
                        title: LocalizedText(ja: "裏返して反対側の2枚をおろす（計5枚）", en: "Flip & Fillet Remaining 2 Pieces (5 Total)", zhHans: "翻面片下另外2片（共五片）", zhHant: "翻面片下另外2片（共五片）"),
                        beginnerInstruction: LocalizedText(
                            ja: "白いお腹側を上にして裏返し、先ほどと同じく中央の線に切れ目を入れます。骨に沿って包丁を滑らせて残りの2枚を外せば、身4枚＋中骨1枚の「5枚おろし」が完成！",
                            en: "Flip to white side up, score down the center line again, and glide your knife along the bones to lift the remaining 2 fillets—yielding 4 fillets + 1 frame (5 pieces)!",
                            zhHans: "翻至白色腹面朝上，同样沿中线切开后贴骨片下剩余2片，即完成4片鱼肉＋1副鱼骨的“五片切”！",
                            zhHant: "翻至白色腹面朝上，同樣沿中線切開後貼骨片下剩餘2片，即完成4片魚肉＋1副魚骨的「五片切」！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "白い面を上に返し、同様に中骨に沿わせて2枚をおろし計5枚にします。",
                            en: "Flip white side up and remove the remaining 2 fillets to complete 5-piece filleting.",
                            zhHans: "翻面后同样片下2片鱼肉完成五片切。",
                            zhHant: "翻面後同樣片下2片魚肉完成五片切。"
                        ),
                        tip: LocalizedText(
                            ja: "残った中骨と頭（アラ）は水から煮てお吸い物やブイヨンにすると旨味たっぷりです！",
                            en: "Simmer the leftover spine and head for rich fish stock or clear soup!",
                            zhHans: "剩下的中骨和鱼头用来熬鲜鱼高汤超鲜美！",
                            zhHant: "剩下的中骨和魚頭用來熬鮮魚高湯超鮮美！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "裏面も同様に 5°", en: "Flip & Glide 5°", zhHans: "翻面同样水平 5°", zhHant: "翻面同樣水平 5°"),
                            cutInstruction: LocalizedText(ja: "白い面から残り2枚を外す", en: "Lift remaining 2 fillets", zhHans: "从白面再片下2片鱼肉", zhHant: "從白面再片下2片魚肉"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "karei-5-skin",
                        stepNumber: 4,
                        title: LocalizedText(ja: "エンガワの硬い部分を整え、皮を引く（ムニエル準備）", en: "Trim Edges & Skin for Meunière", zhHans: "修去硬边并剥皮（香煎准备）", zhHant: "修去硬邊並剝皮（香煎準備）"),
                        beginnerInstruction: LocalizedText(
                            ja: "おろした4枚の身についている腹骨とエンガワ端の硬いヒレ元を薄く切り落とします。皮なしムニエルにする場合は皮を下にして尾側から包丁を水平に入れ、皮を揺らして引き剥がします。皮付きのまま焼く場合は皮目に浅く切れ目を入れ、塩こしょう・薄力粉をまぶして完成！",
                            en: "Trim belly ribs and hard fin edges from all 4 fillets. For skinless meunière, slide your blade flat from the tail to skin; or keep skin on, score lightly, season, and dust with flour!",
                            zhHans: "修剪4片鱼肉的腹骨与硬鳍边；若做无皮香煎，从尾端平贴片去鱼皮；带皮香煎则在皮面浅划刀，撒盐胡椒拍面粉即可。",
                            zhHant: "修剪4片魚肉的腹骨與硬鰭邊；若做無皮香煎，從尾端平貼片去魚皮；帶皮香煎則在皮面淺劃刀，撒鹽胡椒拍麵粉即可。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨・縁側の硬い部分を掃除し、用途に応じて皮を引いて粉付け準備をします。",
                            en: "Clean rib/fin trimmings, skin if desired, and prep for pan-searing.",
                            zhHans: "修净腹骨与硬边，按需剥皮后拍粉准备煎制。",
                            zhHant: "修淨腹骨與硬邊，按需剝皮後拍粉準備煎製。"
                        ),
                        tip: LocalizedText(
                            ja: "ムニエルは焼く直前に小麦粉を薄くまぶして余分な粉を叩き落とすと、バターでカリッと黄金色に焼けます！",
                            en: "Dust lightly with flour right before searing in butter for a golden crisp crust!",
                            zhHans: "下锅前再薄拍面粉并抖掉余粉，用黄油煎出金黄酥脆外皮！",
                            zhHant: "下鍋前再薄拍麵粉並抖掉餘粉，用奶油煎出金黃酥脆外皮！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "皮引き 5°・仕上げ", en: "Skinning 5° & Prep", zhHans: "剥皮 5°・收尾", zhHant: "剝皮 5°・收尾"),
                            cutInstruction: LocalizedText(ja: "端を整え皮を引いて粉付け準備", en: "Trim edges, skin & prep flour", zhHans: "修边剥皮并准备拍粉", zhHant: "修邊剝皮並準備拍粉"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-karei-karaage",
                title: LocalizedText(ja: "サクサク白身の竜田揚げ", en: "Crispy Flounder Tatsuta-Age", zhHans: "香脆鲽鱼块炸物", zhHant: "香脆鰈魚塊炸物"),
                failureCase: LocalizedText(ja: "煮崩れてしまった・綺麗に切れなかった", en: "Broke apart during cutting", zhHans: "切块不齐或易碎", zhHant: "切塊不齊或易碎"),
                summary: LocalizedText(ja: "一口大にして醤油・生姜・片栗粉で揚げれば外カリ中フワのご馳走に。", en: "Bite-sized pieces fried with ginger-soy & starch are crispy outside, fluffy inside.", zhHans: "切小块用姜汁酱油腌制裹粉油炸，外酥里嫩！", zhHant: "切小塊用薑汁醬油醃製裹粉油炸，外酥裡嫩！"),
                ingredients: LocalizedText(ja: "カレイの身、醤油大さじ1、酒大さじ1、おろし生姜、片栗粉", en: "Flounder, 1 tbsp soy, 1 tbsp sake, ginger, starch", zhHans: "鲽鱼肉、酱油1大勺、料酒1大勺、姜末、淀粉", zhHant: "鰈魚肉、醬油1大匙、米酒1大匙、薑末、太白粉"),
                steps: LocalizedText(ja: "1. 下味に10分漬ける\n2. 片栗粉をまぶして170℃でカリッと揚げる", en: "1. Marinate 10 min\n2. Coat in starch and fry at 170°C until crisp", zhHans: "1. 腌制10分钟\n2. 裹淀粉170℃炸至金黄酥脆", zhHant: "1. 醃製10分鐘\n2. 裹太白粉170℃炸至金黃酥脆"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .brownFlat, bodyShape: .flatDiamond, expectedAspectRatio: 1.7, rgbReference: [0.46, 0.38, 0.30])
    )

    // MARK: - 7. スルメイカ（イカ）
    static let surumeika = FishSpecies(
        id: "surumeika",
        name: LocalizedText(ja: "スルメイカ（イカ）", en: "Japanese Flying Squid", zhHans: "鱿鱼（太平洋褶柔鱼）", zhHant: "魷魚（真魷）"),
        subtitle: LocalizedText(
            ja: "骨がないので超簡単！指で引き抜くだけで輪切りも刺身も自由自在",
            en: "No bones at all! Just pull apart by hand for rings, stir-fries, or sashimi",
            zhHans: "没有鱼骨超简单！徒手一拉即可轻松处理",
            zhHant: "沒有魚骨超簡單！徒手一拉即可輕鬆處理"
        ),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [6, 7, 8, 9, 10, 11],
        themeHexColor: "#8E44AD",
        safetyInfo: SafetyInfo(
            anisakisRisk: .high,
            guttingUrgency: LocalizedText(
                ja: "買ったら早めにワタと軟骨を引き抜いておくと鮮度が長持ちします。",
                en: "Pull out guts and cartilage soon after purchase to keep it fresh.",
                zhHans: "买回后尽早拉出内脏与软骨更保鲜。",
                zhHant: "買回後儘早拉出內臟與軟骨更保鮮。"
            ),
            rawEatingNote: LocalizedText(
                ja: "イカはアニサキス寄生率が高い食材です。生食する場合は細く切る（糸造り）・細かい切れ目を入れる・目視確認するか、冷凍処理または加熱調理を推奨します。",
                en: "Squid has higher Anisakis risk. For raw eating, slice very thinly, score finely, inspect carefully, or freeze/cook thoroughly.",
                zhHans: "鱿鱼寄生虫风险较高，生食请切细丝并仔细检查，建议冷冻或熟食。",
                zhHant: "魷魚寄生蟲風險較高，生食請切細絲並仔細檢查，建議冷凍或熟食。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "墨袋を破らないようにそっと外し、胴の中を冷水で綺麗に洗い流します。",
                en: "Remove the ink sac gently without bursting and rinse inside the mantle.",
                zhHans: "小心摘除墨囊避免弄破，冷水洗净鱿鱼筒内部。",
                zhHant: "小心摘除墨囊避免弄破，冷水洗淨魷魚筒內部。"
            ),
            freshnessCheck: LocalizedText(
                ja: "透明感があり、茶褐色の色素が濃く、吸盤がしっかりしているものが新鮮です。",
                en: "Translucent body with rich brown pigments and firm suction cups.",
                zhHans: "体表有透明感、褐色斑纹清晰、吸盘紧实。",
                zhHant: "體表有透明感、褐色斑紋清晰、吸盤緊實。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "ika-rings",
                dishCategory: .fry,
                additionalDishCategories: [.simmered],
                routeTitle: LocalizedText(ja: "輪切り・イカリング・煮物", en: "Squid Rings / Stir-Fry / Simmered", zhHans: "鱿鱼圈・爆炒・炖煮", zhHant: "魷魚圈・熱炒・燉煮"),
                estimatedMinutes: 5,
                steps: [
                    FilletingStep(
                        id: "ika-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "胴と足をゆっくり引き抜く", en: "Pull Tentacles Out of Mantle", zhHans: "拉出鱿鱼足与内脏", zhHant: "拉出魷魚足與內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "胴の中に指を入れて軟骨の付け根を外し、目の下あたりを持ってゆっくり引き抜きます。透明なプラスチックのような軟骨も引き抜きます。",
                            en: "Slide a finger inside the mantle to detach the connective seam, then gently pull out the tentacles and guts. Pull out the clear plastic-like cartilage.",
                            zhHans: "伸指进鱿鱼筒剥离连接处，轻拉出触须和内脏，并抽出透明软骨。",
                            zhHant: "伸指進魷魚筒剝離連接處，輕拉出觸鬚和內臟，並抽出透明軟骨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胴とワタの接合部を指で外し、墨袋を破らないよう引き抜いて軟骨を除きます。",
                            en: "Detach the seam by finger, pull out guts intact, and remove cartilage.",
                            zhHans: "手指分离接缝，拉出内脏不破墨囊，抽出软骨。",
                            zhHant: "手指分離接縫，拉出內臟不破墨囊，抽出軟骨。"
                        ),
                        tip: LocalizedText(
                            ja: "骨が一切ないので包丁が怖い初心者でも楽しく捌けます！",
                            en: "Zero bones means zero stress for beginners!",
                            zhHans: "完全没有骨头，新手也能轻松上手！",
                            zhHant: "完全沒有骨頭，新手也能輕鬆上手！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.squidPull),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁不要！引き抜くだけ", en: "No Knife! Just Pull", zhHans: "无需动刀！直接拉出", zhHant: "無需動刀！直接拉出"),
                            cutInstruction: LocalizedText(ja: "胴を押さえて足とワタをゆっくり引く", en: "Hold mantle & pull tentacles gently", zhHans: "按住鱼筒缓慢拉出触须", zhHant: "按住魚筒緩慢拉出觸鬚"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【墨袋＆アニサキス注意】銀色の細い墨袋を破らないよう優しく引き抜いてください。生食時は必ず目視確認または細切りを徹底します。",
                            en: "INK SAC & PARASITE CHECK: Pull slowly so the silver ink sac doesn't burst, and inspect carefully if eating raw.",
                            zhHans: "【墨囊与寄生虫注意】缓慢拉出避免弄破银色墨囊，生食前务必目视检查。",
                            zhHant: "【墨囊與寄生蟲注意】緩慢拉出避免弄破銀色墨囊，生食前務必目視檢查。"
                        )
                    ),
                    FilletingStep(
                        id: "ika-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "目とくちばしを外し、吸盤をしごく", en: "Remove Eyes/Beak & Scrape Suckers", zhHans: "去眼与嘴并刮去吸盘硬环", zhHant: "去眼與嘴並刮去吸盤硬環"),
                        beginnerInstruction: LocalizedText(
                            ja: "目の少し上を90°で切り落とし、足の付け根中央の硬い「くちばし」を指で押し出します。足は包丁の背を当てて付け根から先へしごき、硬い吸盤の輪を取り除きます。",
                            en: "Cut just above the eyes at 90°, pop out the hard beak at the tentacle base, then scrape from base to tip with the knife spine to remove hard sucker rings.",
                            zhHans: "在眼睛上方90°切下，挤出触须中间的硬嘴，用刀背从根部向尖端刮去吸盘硬环。",
                            zhHant: "在眼睛上方90°切下，擠出觸鬚中間的硬嘴，用刀背從根部向尖端刮去吸盤硬環。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "目の上下を切り落としてくちばしを押し出し、吸盤の硬い輪を包丁でしごき取ります。",
                            en: "Trim eyes, pop out beak, and scrape hard suction rings with blade spine.",
                            zhHans: "去眼去嘴，用刀背刮去吸盘硬环。",
                            zhHant: "去眼去嘴，用刀背刮去吸盤硬環。"
                        ),
                        tip: LocalizedText(
                            ja: "吸盤の硬い輪を取っておくと、揚げたときの油ハネや口当たりが劇的に良くなります！",
                            en: "Removing the hard sucker rings prevents oil splatter and makes tentacles tender!",
                            zhHans: "刮净吸盘硬环能减少炸制溅油，口感也更好！",
                            zhHant: "刮淨吸盤硬環能減少炸製噴油，口感也更好！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁の背でしごく", en: "Scrape with Spine", zhHans: "用刀背刮净", zhHant: "用刀背刮淨"),
                            cutInstruction: LocalizedText(ja: "目・くちばし除去＋吸盤をしごく", en: "Remove eyes/beak & scrape suckers", zhHans: "去眼去嘴并刮吸盘", zhHant: "去眼去嘴並刮吸盤"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "ika-rings-wash",
                        stepNumber: 3,
                        title: LocalizedText(ja: "胴の中を洗い、キッチンペーパーで水気を拭く", en: "Rinse Inside Mantle & Pat Completely Dry", zhHans: "洗净鱿鱼筒内部并彻底擦干", zhHant: "洗淨魷魚筒內部並徹底擦乾"),
                        beginnerInstruction: LocalizedText(
                            ja: "胴の中を流水でサッと洗い、残ったワタや薄皮を拭き取ります。イカリングや炒め物にする場合は、油ハネを防ぐためキッチンペーパーで内側と外側の水気を徹底的に拭き取ります。",
                            en: "Rinse inside the mantle under cold water to remove remaining residue. Blot inside and outside thoroughly with paper towels to prevent oil splatter when frying.",
                            zhHans: "用流水冲洗鱿鱼筒内部残余内脏，用厨房纸把内外水分彻底吸干以防下锅炸油飞溅。",
                            zhHant: "用流水沖洗魷魚筒內部殘餘內臟，用廚房紙把內外水分徹底吸乾以防下鍋炸油噴濺。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胴内とエンペラ周りを洗い、表面と内側の水分を完全に拭き取ります。",
                            en: "Rinse inside mantle & fins, then pat both inside and outside bone-dry.",
                            zhHans: "洗净筒内与鳍部，内外彻底吸干水分。",
                            zhHant: "洗淨筒內與鰭部，內外徹底吸乾水分。"
                        ),
                        tip: LocalizedText(
                            ja: "炒め物や煮物なら皮はむかずにそのまま使って旨味アップ！フライは皮の薄皮をむくと跳ねにくいです。",
                            en: "Leave skin on for stir-fries and simmering; peel outer membrane for safer deep-frying!",
                            zhHans: "炒菜或红烧无需去皮更鲜香；油炸可撕去外膜更安全！",
                            zhHant: "炒菜或紅燒無需去皮更鮮香；油炸可撕去外膜更安全！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水気完全拭き取り", en: "Pat Bone-Dry", zhHans: "彻底擦干水分", zhHant: "徹底擦乾水分"),
                            cutInstruction: LocalizedText(ja: "胴の中までペーパーで拭く", en: "Blot inside & outside dry", zhHans: "用纸巾擦干筒内外", zhHant: "用紙巾擦乾筒內外"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "ika-rings-cut",
                        stepNumber: 4,
                        title: LocalizedText(ja: "胴を1.5cm幅の輪切り、ゲソを切り分ける", en: "Slice 1.5cm Rings & Portion Tentacles", zhHans: "鱿鱼筒切1.5cm圈并切分触须", zhHant: "魷魚筒切1.5cm圈並切分觸鬚"),
                        beginnerInstruction: LocalizedText(
                            ja: "胴はまな板に寝かせ、包丁を垂直（90°）に当てて1.5cm幅の輪切りにします。ゲソは2本ずつ食べやすい長さに切り分け、先端の細い部分は少し切り落とします。",
                            en: "Lay the mantle flat and slice straight down at 90° into 1.5 cm rings. Cut tentacles into pairs of 2 and trim thin tips.",
                            zhHans: "将鱿鱼筒平放，刀身垂直90°切成1.5cm宽的圈；触须每两根一组切开，修剪细尖。",
                            zhHant: "將魷魚筒平放，刀身垂直90°切成1.5cm寬的圈；觸鬚每兩根一組切開，修剪細尖。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胴を均等に輪切りにし、ゲソは2本単位で切り分けて加熱調理へ進みます。",
                            en: "Slice mantle into even rings and portion tentacles in pairs.",
                            zhHans: "均匀切圈，触须两根一组切分。",
                            zhHant: "均勻切圈，觸鬚兩根一組切分。"
                        ),
                        tip: LocalizedText(
                            ja: "イカリングにするときは、輪の裏表に楊枝で1ヶ所ずつ小さな穴を開けると破裂しにくくなります。",
                            en: "Prick rings lightly or dry well before breading so they don't pop in hot oil!",
                            zhHans: "裹粉前务必擦干，油炸不易爆裂！",
                            zhHant: "裹粉前務必擦乾，油炸不易爆裂！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "垂直 90° / 1.5cm幅", en: "90° Vertical / 1.5cm", zhHans: "垂直 90° / 1.5cm宽", zhHant: "垂直 90° / 1.5cm寬"),
                            cutInstruction: LocalizedText(ja: "輪切り＆ゲソを2本ずつカット", en: "Slice rings & cut tentacles in pairs", zhHans: "切圈并将触须两根一组切开", zhHant: "切圈並將觸鬚兩根一組切開"),
                            allowsKitchenShears: true
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "ika-sashimi",
                dishCategory: .sashimi,
                routeTitle: LocalizedText(ja: "お刺身・イカそうめん（皮むき＋細切り）", en: "Squid Sashimi & Ika-Somen (Peel & Slice)", zhHans: "鱿鱼刺身・鱿鱼丝（剥皮＋细切）", zhHant: "魷魚生魚片・魷魚絲（剝皮＋細切）"),
                estimatedMinutes: 8,
                steps: [
                    FilletingStep(
                        id: "ika-sashimi-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "胴と足を引き抜き、エンペラと軟骨を外す", en: "Pull Tentacles, Fins & Cartilage", zhHans: "拉出触须、摘下耳鳍与软骨", zhHant: "拉出觸鬚、摘下耳鰭與軟骨"),
                        beginnerInstruction: LocalizedText(
                            ja: "胴の中に指を入れて軟骨の付け根を外し、足とワタをゆっくり引き抜きます。透明な軟骨を抜き取り、三角のヒレ（エンペラ）と胴のあいだに指を入れてスーッと引き剥がします。",
                            en: "Slide a finger inside the mantle to detach the seam and gently pull out the tentacles and guts. Remove the clear cartilage, then slip fingers under the triangular fin (enpera) and peel it off.",
                            zhHans: "伸指进鱿鱼筒剥离接缝，缓慢拉出触须和内脏，抽出透明软骨，再用手指将三角耳鳍撕下。",
                            zhHant: "伸指進魷魚筒剝離接缝，緩慢拉出觸鬚和內臟，抽出透明軟骨，再用手指將三角耳鰭撕下。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胴とワタの接合部を外して墨袋を破らずに引き抜き、軟骨とエンペラを外して胴の内側を冷水で洗います。",
                            en: "Detach seam without bursting ink sac, remove cartilage and fins, and rinse mantle cavity cleanly.",
                            zhHans: "不破墨囊拉出内脏，去软骨与耳鳍后冷水洗净筒内。",
                            zhHant: "不破墨囊拉出內臟，去軟骨與耳鰭後冷水洗淨筒內。"
                        ),
                        tip: LocalizedText(
                            ja: "エンペラ（三角のヒレ）を引くとき、一緒に皮が少しめくれるので次の皮むきがグッと楽になります！",
                            en: "Peeling off the fin starts loosening the skin edge, making the next peeling step effortless!",
                            zhHans: "撕下耳鳍时会顺带掀起一点外皮，下一步剥皮会超级顺手！",
                            zhHant: "撕下耳鰭時會順帶掀起一點外皮，下一步剝皮會超級順手！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.squidPull),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁不要！手で外す", en: "No Knife! Peel by Hand", zhHans: "无需动刀！徒手剥离", zhHant: "無需動刀！徒手剝離"),
                            cutInstruction: LocalizedText(ja: "足・軟骨を抜きエンペラを剥がす", en: "Pull tentacles, cartilage & peel fin", zhHans: "抽出触须软骨并撕下耳鳍", zhHant: "抽出觸鬚軟骨並撕下耳鰭"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【生食の安全確認】必ず「刺身用」の新鮮なイカを使用し、内臓と胴の内側を冷水で綺麗に洗い流してください。",
                            en: "RAW SAFETY: Always use fresh sashimi-grade squid and rinse the cavity thoroughly with cold water.",
                            zhHans: "【生食安全确认】务必选用刺身级新鲜鱿鱼，并用冷水彻底洗净腹腔。",
                            zhHant: "【生食安全確認】務必選用生魚片級新鮮魷魚，並用冷水徹底洗淨腹腔。"
                        )
                    ),
                    FilletingStep(
                        id: "ika-sashimi-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "胴を開き、キッチンペーパーで皮をむく", en: "Open Mantle & Peel Skin with Paper Towel", zhHans: "剖开鱿鱼筒并用厨房纸剥皮", zhHant: "剖開魷魚筒並用廚房紙剝皮"),
                        beginnerInstruction: LocalizedText(
                            ja: "【こどもチャレンジOK！】胴の軟骨があった線に沿ってキッチンバサミ（または包丁）で縦に1本切り開きます。乾いたキッチンペーパーで茶色い薄皮の端をつまんで引っ張ると、ツルッと綺麗にむけます！内側の薄い膜も同様にこすり取ります。",
                            en: "KIDS CAN TRY! Snip open the mantle lengthwise along the cartilage line. Grip the brown outer skin edge with a dry paper towel and pull smoothly—it peels right off! Rub off the thin inner membrane too.",
                            zhHans: "【小朋友可试试！】沿软骨线剪开鱿鱼筒摊平。用干厨房纸捏住褐色外皮边缘一拉即可轻松剥净！内侧薄膜也一并擦去。",
                            zhHant: "【小朋友可試試！】沿軟骨線剪開魷魚筒攤平。用乾廚房紙捏住褐色外皮邊緣一拉即可輕鬆剝淨！內側薄膜也一併擦去。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胴を縦に開いて広げ、キッチンペーパーや布巾を使って表側の皮と、その下にある透明な薄皮まで綺麗にむき取ります。",
                            en: "Split mantle lengthwise and peel both the pigmented outer skin and translucent inner membrane with a towel.",
                            zhHans: "纵向剖开摊平，用厨房纸彻底剥去表皮及下层透明薄膜。",
                            zhHant: "縱向剖開攤平，用廚房紙徹底剝去表皮及下層透明薄膜。"
                        ),
                        tip: LocalizedText(
                            ja: "手やイカが濡れていると滑るので、乾いたキッチンペーパーを使うのが一発で綺麗にむくコツ！",
                            en: "A dry paper towel gives instant grip so slippery squid skin peels off in one piece!",
                            zhHans: "干厨房纸防滑力满分，一撕就能整张剥下外皮！",
                            zhHant: "乾廚房紙防滑力滿分，一撕就能整張剝下外皮！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "乾いた紙でスッとむく", en: "Dry Paper Towel Grip", zhHans: "干纸巾轻松剥皮", zhHant: "乾紙巾輕鬆剝皮"),
                            cutInstruction: LocalizedText(ja: "皮の端を紙でつまんで一気に引く", en: "Grip skin edge with paper & pull", zhHans: "用厨房纸捏住皮边顺势撕下", zhHant: "用廚房紙捏住皮邊順勢撕下"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "ika-sashimi-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "目視チェック＆表面に細かい格子切れ目", en: "Inspect & Score Fine Lattice Pattern", zhHans: "目视检查并在表面划细网格花刀", zhHant: "目視檢查並在表面劃細網格花刀"),
                        beginnerInstruction: LocalizedText(
                            ja: "白く透き通った身を明るい光にかざし、白っぽい糸状の異物（アニサキス）がいないか確認します。その後、包丁の先で身に浅く細かい斜め・格子の切れ目（隠し包丁）を入れると、噛みやすく甘みと醤油の絡みがグンとアップします！",
                            en: "Hold the translucent white flesh under bright light to inspect for any thread-like parasites. Then lightly score fine diagonal/lattice cuts across the surface—it makes every bite tender, sweeter, and holds soy sauce!",
                            zhHans: "将白嫩鱼肉对光目视检查有无异尖线虫。接着用刀尖在表面浅划细密斜纹或网格花刀，不仅更易咀嚼，还能激发出清甜口感！",
                            zhHant: "將白嫩魚肉對光目視檢查有無海獸胃線蟲。接著用刀尖在表面淺劃細密斜紋或網格花刀，不僅更易咀嚼，還能激發出清甜口感！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "アニサキスを目視確認し、内側の面に2〜3mm間隔で浅く細かい飾り包丁（松笠・鹿の子）を入れます。",
                            en: "Visually inspect for parasites and score fine 2–3 mm shallow crosshatch cuts across the inner surface.",
                            zhHans: "目视确认安全后，在内侧以2-3mm间距浅划细密花刀。",
                            zhHant: "目視確認安全後，在內側以2-3mm間距淺劃細密花刀。"
                        ),
                        tip: LocalizedText(
                            ja: "切れ目は身の厚みの半分ほどまで浅く！下まで切り落とさないよう、包丁の重みだけでスーッと引きます。",
                            en: "Score only halfway through the thickness using just the knife's weight—don't cut all the way through!",
                            zhHans: "花刀只划到鱼肉厚度一半即可，靠刀身自重轻拉不要切断！",
                            zhHant: "花刀只劃到魚肉厚度一半即可，靠刀身自重輕拉不要切斷！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "浅く細かい格子切れ目", en: "Shallow Fine Scoring", zhHans: "浅划细密花刀", zhHant: "淺劃細密花刀"),
                            cutInstruction: LocalizedText(ja: "2〜3mm間隔で表面に浅く切れ目", en: "Score shallow 2–3 mm lines", zhHans: "间隔2-3mm浅划花刀", zhHant: "間隔2-3mm淺劃花刀"),
                            allowsKitchenShears: false
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【重要・アニサキス対策】イカはアニサキスが潜みやすい食材です。目視チェック＋細かい切れ目（または-20℃で24時間以上冷凍）を必ず徹底してください。",
                            en: "IMPORTANT PARASITE SAFETY: Always visually inspect AND score finely (or freeze at -20°C for 24h+) before eating squid raw.",
                            zhHans: "【重要・防寄生虫】生食鱿鱼务必彻底目视检查并划细花刀（或-20℃冷冻24小时以上）。",
                            zhHant: "【重要・防寄生蟲】生食魷魚務必徹底目視檢查並劃細花刀（或-20℃冷凍24小時以上）。"
                        )
                    ),
                    FilletingStep(
                        id: "ika-sashimi-4",
                        stepNumber: 4,
                        title: LocalizedText(ja: "繊維を断つように細切り（イカそうめん）", en: "Slice Thinly Across the Grain", zhHans: "逆纤维切成细丝（鱿鱼刺身）", zhHant: "逆纖維切成細絲（魷魚生魚片）"),
                        beginnerInstruction: LocalizedText(
                            ja: "イカの身は横向き（胴の輪切り方向）に3〜5mm幅で細く切ると繊維が断ち切れて、驚くほど柔らかく甘い「イカそうめん」になります！食べやすい大きさにそぎ切りにしても絶品です。",
                            en: "Slice thinly (3–5 mm) across the width of the mantle to cut the muscle fibers—this makes silky, sweet 'Ika-Somen' sashimi noodles!",
                            zhHans: "沿横向（切圈方向）切成3-5mm细条即可切断纤维，入口即化超鲜甜！",
                            zhHant: "沿橫向（切圈方向）切成3-5mm細條即可切斷纖維，入口即化超鮮甜！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "身を縦半分に切り分けてから、繊維を断ち切るように3〜5mm幅の糸造り、または斜めのそぎ切りに仕上げます。",
                            en: "Halve lengthwise, then slice into 3–5 mm thin strips across the grain or angled sashimi slices.",
                            zhHans: "先纵切两半，再逆纤维切3-5mm细丝或斜切薄片。",
                            zhHant: "先縱切兩半，再逆纖維切3-5mm細絲或斜切薄片。"
                        ),
                        tip: LocalizedText(
                            ja: "おろし生姜＋醤油、または大葉を巻いて食べると家族みんなで大感動の美味しさです！",
                            en: "Serve with grated ginger & soy sauce, or wrapped in shiso leaf for peak sweetness!",
                            zhHans: "搭配姜末酱油或卷上紫苏叶，鲜甜口感全家都爱！",
                            zhHant: "搭配薑末醬油或捲上紫蘇葉，鮮甜口感全家都愛！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "3〜5mm幅に細切り", en: "3–5 mm Thin Strips", zhHans: "切3-5mm细丝", zhHant: "切3-5mm細絲"),
                            cutInstruction: LocalizedText(ja: "横向きに細く切って繊維を断つ", en: "Slice thinly across the grain", zhHans: "横向细切切断纤维", zhHant: "橫向細切切斷纖維"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-ika-butter",
                title: LocalizedText(ja: "やみつきイカバター醤油炒め", en: "Garlic Butter Soy Squid Stir-Fry", zhHans: "蒜香黄油酱油炒鱿鱼", zhHant: "蒜香奶油醬油炒魷魚"),
                failureCase: LocalizedText(ja: "墨袋が破れた・形が不揃いになった", en: "Ink sac burst or uneven slices", zhHans: "墨囊破了或切得不齐", zhHant: "墨囊破了或切得不齊"),
                summary: LocalizedText(ja: "墨がついても水で洗えば大丈夫！バター醤油で炒めれば香ばしいおつまみに。", en: "Just rinse off any ink and sear with butter & soy sauce—instant hit!", zhHans: "墨汁洗净即可，黄油酱油爆炒香气扑鼻！", zhHant: "墨汁洗淨即可，奶油醬油爆炒香氣撲鼻！"),
                ingredients: LocalizedText(ja: "イカ、バター15g、醤油大さじ1、おろしニンニク少々", en: "Squid, 15g butter, 1 tbsp soy sauce, pinch of garlic", zhHans: "鱿鱼、黄油15g、酱油1大勺、蒜末少许", zhHant: "魷魚、奶油15g、醬油1大匙、蒜末少許"),
                steps: LocalizedText(ja: "1. 水気を拭いたイカをバターとニンニクで強火炒め\n2. 醤油を鍋肌から回しかけて完成", en: "1. Sear dry squid with butter & garlic over high heat\n2. Splash soy sauce around pan edge", zhHans: "1. 吸干水分大火黄油蒜末快炒\n2. 沿锅边淋酱油出锅", zhHant: "1. 吸乾水分大火奶油蒜末快炒\n2. 沿鍋邊淋醬油出鍋"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .translucentWhite, bodyShape: .squidTube, expectedAspectRatio: 3.8, rgbReference: [0.78, 0.72, 0.72])
    )

    // MARK: - 8. 生サケ（秋鮭）
    static let salmon = FishSpecies(
        id: "salmon",
        name: LocalizedText(ja: "生サケ（秋鮭・1匹〜切り身）", en: "Fresh Salmon (Whole & Fillet)", zhHans: "鲜三文鱼 / 秋鲑鱼", zhHant: "鮮鮭魚（秋鮭）"),
        subtitle: LocalizedText(
            ja: "1匹のウロコ取り・三枚おろしから骨抜き・皮引き・ムニエル下処理まで",
            en: "From whole-salmon scaling & 3-piece filleting to pin-bone removal & skinning",
            zhHans: "从整鱼刮鳞、三片切到拔刺、去皮与香煎预处理",
            zhHant: "從整魚刮鱗、三片切到拔刺、去皮與香煎前處理"
        ),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [9, 10, 11],
        themeHexColor: "#E07A5F",
        safetyInfo: SafetyInfo(
            anisakisRisk: .high,
            guttingUrgency: LocalizedText(
                ja: "天然の秋鮭（生鮭）は必ず加熱調理してください。刺身で食べられるのは専用の養殖サーモンのみです。",
                en: "Wild fresh salmon MUST be cooked thoroughly. Only designated farmed sashimi salmon can be eaten raw.",
                zhHans: "野生鲜鲑鱼必须充分煮熟，仅限专用刺身级养殖三文鱼可生食。",
                zhHant: "野生鮮鮭魚必須充分煮熟，僅限專用生魚片級養殖鮭魚可生食。"
            ),
            rawEatingNote: LocalizedText(
                ja: "天然サケはアニサキス・サナダムシのリスクがあるため、中心部までしっかり火を通すムニエル・ホイル焼き・ちゃんちゃん焼きで楽しみましょう。",
                en: "Cook wild salmon through (meunière, foil-baked, or grilled) to prevent parasite risks.",
                zhHans: "野生鲑鱼请彻底加热，推荐黄油香煎或锡纸烤。",
                zhHant: "野生鮭魚請徹底加熱，推薦奶油香煎或錫箔烤。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "切り身の表面に塩を振って10分置き、キッチンペーパーで水分とドリップを拭き取ると臭みがゼロになります。",
                en: "Salt fillets for 10 min and pat away moisture/drip to eliminate fishiness.",
                zhHans: "撒盐静置10分钟并吸干析出水分即可彻底去腥。",
                zhHant: "撒鹽靜置10分鐘並吸乾析出水分即可徹底去腥。"
            ),
            freshnessCheck: LocalizedText(
                ja: "鮮やかなサーモンピンクで、パックの底に赤いドリップ（汁）が出ていないものを選びましょう。",
                en: "Bright orange-pink flesh with no liquid pooling in the tray.",
                zhHans: "鱼肉橙红鲜亮，包装底部无血水渗出者新鲜。",
                zhHant: "魚肉橙紅鮮亮，包裝底部無血水滲出者新鮮。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "salmon-prep",
                dishCategory: .grilled,
                additionalDishCategories: [.fry, .hotpot, .kanroniNanban],
                routeTitle: LocalizedText(ja: "丸ごと三枚おろし〜ムニエル・焼き鮭・フライ・アラ汁", en: "Whole Salmon 3-Piece Fillet & Prep", zhHans: "整鱼三片切・香煎・炸鱼排・鱼汤", zhHant: "整魚三片切・香煎・炸魚排・魚湯"),
                estimatedMinutes: 15,
                steps: [
                    FilletingStep(
                        id: "salmon-scale",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ウロコを取る（ヒレ周りまで丁寧に）", en: "Scrape All Scales Cleanly", zhHans: "刮净全身鱼鳞", zhHant: "刮淨全身魚鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "包丁の背（またはウロコ取り）を尾から頭方向へ動かしてウロコを取ります。背ビレ・腹ビレの付け根や頭周りも忘れずにこすり落とし、流水でサッと洗い流します。",
                            en: "Scrape scales from tail to head using the back of your knife or a scaler, paying attention around the fins and head, then rinse briefly.",
                            zhHans: "用刀背或刮鳞器从尾向头刮去鱼鳞，注意鱼鳍根部和鱼头周围，再用流水冲净。",
                            zhHant: "用刀背或刮鱗器從尾向頭刮去魚鱗，注意魚鰭根部和魚頭周圍，再用流水沖淨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "尾から頭へウロコを取り、残った細かいウロコは包丁の刃先ですき取ります。",
                            en: "Scrape tail to head and shave any remaining fine scales with the blade.",
                            zhHans: "从尾向头刮鳞，细小余鳞用刀刃轻片去除。",
                            zhHant: "從尾向頭刮鱗，細小餘鱗用刀刃輕片去除。"
                        ),
                        tip: LocalizedText(
                            ja: "生サケの皮は焼くと美味しいので、ウロコを丁寧に取り切っておくと食感が最高になります。",
                            en: "Salmon skin crisps up deliciously when cooked, so thorough scaling pays off!",
                            zhHans: "秋鲑鱼皮煎烤超香，把鱼鳞刮干净口感更好。",
                            zhHant: "秋鮭魚皮煎烤超香，把魚鱗刮乾淨口感更好。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "刃角 30°（尾→頭）", en: "30° Tail → Head", zhHans: "刀角 30°（尾→頭）", zhHant: "刀角 30°（尾→頭）"),
                            cutInstruction: LocalizedText(ja: "ヒレ周りまでウロコをこすり落とす", en: "Scrape scales around all fins", zhHans: "连同鱼鳍周围刮净鱼鳞", zhHant: "連同魚鰭周圍刮淨魚鱗"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "salmon-headgut",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭を落とし、内臓と血合いを取り除く", en: "Remove Head, Guts & Bloodline", zhHans: "去头去内脏与血合", zhHant: "去頭去內臟與血合"),
                        beginnerInstruction: LocalizedText(
                            ja: "胸ビレの後ろから頭に向かって斜めに包丁を入れて両側から頭を落とします。腹を肛門まで切り開いて内臓を出し、背骨沿いの血合い（黒い血の筋）を包丁の先で切り開いて流水で綺麗に洗い流します。",
                            en: "Cut diagonally behind the pectoral fins from both sides to remove the head. Slit the belly to the vent, scoop out guts, score the bloodline along the spine, and rinse clean.",
                            zhHans: "从胸鳍后方斜切去头，剖开鱼腹至肛门掏净内脏，划开脊骨血合后用流水洗净。",
                            zhHant: "從胸鰭後方斜切去頭，剖開魚腹至肛門掏淨內臟，劃開脊骨血合後用流水洗淨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "両側から斜めに切り込んで頭を外し、腹を割って内臓と血合いをかき出し水洗いします。",
                            en: "Remove head with angled cuts from both sides, gut, scrape bloodline, and rinse.",
                            zhHans: "两侧斜切去头，剖腹清净内脏与血合后水洗。",
                            zhHant: "兩側斜切去頭，剖腹清淨內臟與血合後水洗。"
                        ),
                        tip: LocalizedText(
                            ja: "洗ったあとはキッチンペーパーで腹の中と表面の水気をしっかり拭き取ると生臭さが残りません。",
                            en: "Pat the inside cavity and surface completely dry to prevent fishiness.",
                            zhHans: "洗净后用厨房纸彻底擦干腹腔和表面水分。",
                            zhHant: "洗淨後用廚房紙徹底擦乾腹腔和表面水分。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "胸ビレ後ろから斜めカット", en: "Angle Behind Pectoral Fin", zhHans: "胸鳍后方斜切", zhHant: "胸鰭後方斜切"),
                            cutInstruction: LocalizedText(ja: "頭を落とし腹を裂いて血合いを洗う", en: "Remove head, slit belly & rinse", zhHans: "去头剖腹并洗净血合", zhHant: "去頭剖腹並洗淨血合"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "salmon-fillet",
                        stepNumber: 3,
                        title: LocalizedText(ja: "中骨に沿って三枚におろす", en: "3-Piece Fillet Along the Spine", zhHans: "沿脊骨片成三片", zhHant: "沿脊骨片成三片"),
                        beginnerInstruction: LocalizedText(
                            ja: "背中側から中骨に刃を当てながら背骨まで切り込み、次に腹側からも同様に中骨まで切ります。最後に中骨と身のつながりを切り離して半身を外し、裏側も同じようにおろします。",
                            en: "Slice from the back down to the spine, then from the belly to the spine, and separate the fillet along the center bone. Flip and repeat on the other side.",
                            zhHans: "先从背部沿脊骨切至中骨，再从腹部切至中骨，切断连接处片下半边鱼肉，翻面重复。",
                            zhHant: "先從背部沿脊骨切至中骨，再從腹部切至中骨，切斷連接處片下半邊魚肉，翻面重複。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背→腹→中骨の順に包丁を入れ、上身・下身・中骨の3枚におろします。",
                            en: "Cut back, belly, then detach along spine to yield two fillets and the frame.",
                            zhHans: "按背→腹→中骨顺序片成三枚。",
                            zhHant: "按背→腹→中骨順序片成三枚。"
                        ),
                        tip: LocalizedText(
                            ja: "背ビレや硬い骨に当たったときは、無理に力を入れず関節に沿って刃先を進めると綺麗におろせます。",
                            en: "Don't force through hard bones—guide the blade tip smoothly along the joints.",
                            zhHans: "遇到硬骨不要硬砍，顺着骨节轻推刀尖即可。",
                            zhHant: "遇到硬骨不要硬砍，順著骨節輕推刀尖即可。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "中骨に沿わせて水平 10°", en: "10° Along Spine", zhHans: "贴脊骨水平 10°", zhHant: "貼脊骨水平 10°"),
                            cutInstruction: LocalizedText(ja: "背→腹の順に切り込み3枚に分離", en: "Cut back then belly to separate", zhHans: "先背再腹沿骨分离成三片", zhHant: "先背再腹沿骨分離成三片"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "salmon-ribs",
                        stepNumber: 4,
                        title: LocalizedText(ja: "腹骨とヒレ元の硬い部分を薄く削ぎ取る", en: "Shave Belly Ribs & Fin Base at 15°", zhHans: "斜15°薄片去腹骨与硬鳍边", zhHant: "斜15°薄片去腹骨與硬鰭邊"),
                        beginnerInstruction: LocalizedText(
                            ja: "切り身や半身の内側にある湾曲した腹骨に沿わせ、包丁を15°に寝かせて薄く削ぎ落とします。ハラス（腹側）の端の硬いヒレ元も切り落とします。",
                            en: "Angle the blade flat at 15° along the curved rib bones and shave them off thinly. Trim any hard fin base along the belly edge.",
                            zhHans: "刀身平斜15°贴着弯曲腹骨薄削去除，并修剪腹缘坚硬鱼鳍根部。",
                            zhHant: "刀身平斜15°貼著彎曲腹骨薄削去除，並修剪腹緣堅硬魚鰭根部。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨に沿わせて逆さ包丁で最小限の身だけをつけてすき取ります。",
                            en: "Shave rib cage cleanly keeping valuable belly meat intact.",
                            zhHans: "紧贴腹骨薄削，尽量保留鲜美鱼腩肉。",
                            zhHant: "緊貼腹骨薄削，盡量保留鮮美魚腩肉。"
                        ),
                        tip: LocalizedText(
                            ja: "削ぎ落とした腹骨（ハラス）は塩焼きにすると脂が乗って最高のおつまみになります！",
                            en: "Grill the trimmed belly ribs with salt—they're rich, fatty, and delicious!",
                            zhHans: "片下的鱼腩带骨肉撒盐烤制，油脂丰腴超美味！",
                            zhHant: "片下的魚腩帶骨肉撒鹽烤製，油脂豐腴超美味！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 15°（腹骨沿い）", en: "15° Along Ribs", zhHans: "角度 15°（贴腹骨）", zhHant: "角度 15°（貼腹骨）"),
                            cutInstruction: LocalizedText(ja: "骨に沿わせて手前に薄く削ぐ", en: "Shave thinly following bone curve", zhHans: "沿骨弧度向自己薄削", zhHant: "沿骨弧度向自己薄削"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "salmon-1",
                        stepNumber: 5,
                        title: LocalizedText(ja: "中骨沿いの小骨を指で探して引き抜く", en: "Find & Pluck Center Pin Bones", zhHans: "摸出并拔除中线小刺", zhHant: "摸出並拔除中線小刺"),
                        beginnerInstruction: LocalizedText(
                            ja: "身の中央を指先でそっとなぞると小骨の頭が触れます。骨抜き（または清潔なピンセット）で骨が刺さっている頭側方向へ斜めに引き抜きます。",
                            en: "Run fingertips along the center seam to feel pin bone tips, then pull diagonally toward the head end in the direction they point with tweezers.",
                            zhHans: "用指尖轻摸鱼肉中线找到刺头，顺着鱼刺向鱼头方向斜拔出。",
                            zhHant: "用指尖輕摸魚肉中線找到刺頭，順著魚刺向魚頭方向斜拔出。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "中骨沿いの小骨を骨抜きで1本ずつ抜き、指でなぞって抜け忘れがないか確認します。",
                            en: "Pluck all pin bones one by one and re-check with fingertips.",
                            zhHans: "逐一拔除中间小刺并用指尖复检确认无遗漏。",
                            zhHant: "逐一拔除中間小刺並用指尖複檢確認無遺漏。"
                        ),
                        tip: LocalizedText(
                            ja: "骨を抜く反対の手で周りの身を押さえると、身が裂けません。",
                            en: "Press the flesh around the bone with your other hand so it doesn't tear.",
                            zhHans: "另一只手按住鱼刺周围的鱼肉，拔刺时不破肉。",
                            zhHant: "另一隻手按住魚刺周圍的魚肉，拔刺時不破肉。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "骨抜きで頭側へ斜めに引く", en: "Pull Diagonally Toward Head", zhHans: "顺刺向头斜拔", zhHant: "順刺向頭斜拔"),
                            cutInstruction: LocalizedText(ja: "身を押さえながら小骨を抜く", en: "Hold flesh & pull pin bones", zhHans: "按住鱼肉轻拔小刺", zhHant: "按住魚肉輕拔小刺"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "salmon-2",
                        stepNumber: 6,
                        title: LocalizedText(ja: "皮を引く（皮なし料理向け）", en: "Skin the Fillet (Optional)", zhHans: "贴皮片去鱼皮（可选）", zhHant: "貼皮片去魚皮（可選）"),
                        beginnerInstruction: LocalizedText(
                            ja: "皮目を下にし、尾側の端から皮と身の間に三徳包丁を差し込みます。包丁はまな板にほぼ水平に固定し、左手で皮を左右に揺らしながら引っ張るとスルスル剥がれます！",
                            en: "Place skin-side down, slide your Santoku blade flat between skin and flesh at the tail, hold the knife steady, and wiggle-pull the skin!",
                            zhHans: "鱼皮朝下，从尾端平贴鱼皮切入，固定刀刃不动，左手左右轻晃拉动鱼皮即可完整剥离！",
                            zhHant: "魚皮朝下，從尾端平貼魚皮切入，固定刀刃不動，左手左右輕晃拉動魚皮即可完整剝離！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "包丁をまな板に押し当てて角度を保ち、皮を前後に動かして引き剥がします。",
                            en: "Keep the blade flat against the board and wiggle the skin away.",
                            zhHans: "刀刃平贴砧板，来回拉动鱼皮即可平滑去皮。",
                            zhHant: "刀刃平貼砧板，來回拉動魚皮即可平滑去皮。"
                        ),
                        tip: LocalizedText(
                            ja: "剥がした鮭の皮はトースターでカリッと焼くと絶品おつまみになります！",
                            en: "Toast the removed salmon skin until crispy for a delicious snack!",
                            zhHans: "剥下的三文鱼皮烤酥撒盐，香脆绝佳！",
                            zhHant: "剝下的鮭魚皮烤酥撒鹽，香脆絕佳！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "まな板に水平 5°", en: "Flat to Board 5°", zhHans: "平贴砧板 5°", zhHant: "平貼砧板 5°"),
                            cutInstruction: LocalizedText(ja: "包丁は固定し皮を揺らして引く", en: "Hold blade steady & wiggle skin", zhHans: "固定刀刃轻晃拉动鱼皮", zhHant: "固定刀刃輕晃拉動魚皮"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "salmon-salt",
                        stepNumber: 7,
                        title: LocalizedText(ja: "食べやすく切り分け、振り塩で水気と臭みを抜く", en: "Portion & Salt 10 Min to Firm Flesh", zhHans: "切块并撒盐去腥去水", zhHant: "切塊並撒鹽去腥去水"),
                        beginnerInstruction: LocalizedText(
                            ja: "食べやすい切り身サイズに切り分け、全体に軽く塩を振って10分置きます。浮き出た水分（ドリップ）をキッチンペーパーでしっかり拭き取ったら下処理完了！",
                            en: "Portion into fillets, lightly salt both sides for 10 min, and pat away all released moisture with paper towels.",
                            zhHans: "切成适口鱼块，两面薄撒盐静置10分钟，用厨房纸彻底吸干析出水分即可！",
                            zhHant: "切成適口魚塊，兩面薄撒鹽靜置10分鐘，用廚房紙徹底吸乾析出水分即可！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "切り身サイズに切り分け、振り塩10分でドリップを抜いて拭き取ります。",
                            en: "Portion cleanly, salt 10 min to draw moisture, and blot dry.",
                            zhHans: "切分鱼排，撒盐10分钟去水擦干。",
                            zhHant: "切分魚排，撒鹽10分鐘去水擦乾。"
                        ),
                        tip: LocalizedText(
                            ja: "甘塩鮭や塩鮭の切り身を使う場合は、塩は振らずに酒を少量振って10分置くと臭みが抜けます！",
                            en: "If starting from pre-salted fillets, use a splash of sake instead of salt for 10 min!",
                            zhHans: "若是已腌制的盐鲑鱼排，改用少许料酒静置10分钟去腥！",
                            zhHant: "若是已醃製的鹽鮭魚排，改用少許米酒靜置10分鐘去腥！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "塩10分タイマー", en: "10-Min Salt Rest", zhHans: "撒盐静置 10分钟", zhHant: "撒鹽靜置 10分鐘"),
                            cutInstruction: LocalizedText(ja: "振り塩10分後に水気を拭く", en: "Salt 10 min then pat dry", zhHans: "撒盐10分钟后擦干水分", zhHant: "撒鹽10分鐘後擦乾水分"),
                            allowsKitchenShears: false
                        ),
                        timerSeconds: 600
                    )
                ]
            ),
            FilletingRoute(
                id: "salmon-roe-shirako",
                dishCategory: .simmered,
                additionalDishCategories: [.hotpot, .sashimi],
                routeTitle: LocalizedText(ja: "筋子（いくら）・白子の下処理", en: "Salmon Roe (Sujiko/Ikura) & Milt (Shirako) Prep", zhHans: "鲑鱼筋子（鱼籽）与白子（鱼白）处理", zhHant: "鮭魚筋子（魚卵）與白子（魚白）處理"),
                estimatedMinutes: 10,
                steps: [
                    FilletingStep(
                        id: "salmon-sujiko",
                        stepNumber: 1,
                        title: LocalizedText(ja: "筋子（生筋子）をぬるま湯と塩水で優しくほぐす", en: "Gently Separate Salmon Roe in Warm Salt Water", zhHans: "用温盐水轻柔拆散生筋子鱼籽", zhHant: "用溫鹽水輕柔拆散生筋子魚卵"),
                        beginnerInstruction: LocalizedText(
                            ja: "秋鮭の腹から出た生筋子は、40℃程度のぬるま湯に塩小さじ1を溶かしたボウルの中で指の腹で優しくほぐします。薄皮や白いスジを取り除き、水気を切れば自家製いくらに！",
                            en: "Place fresh sujiko roe sac in a bowl of 40°C warm salted water (1 tsp salt) and gently massage apart with finger pads. Skim away membranes and drain cleanly for homemade ikura!",
                            zhHans: "将新鲜筋子放入40℃温淡盐水中，用指腹轻柔搓散鱼籽，挑净薄膜后沥干即可腌渍成晶莹鱼籽！",
                            zhHant: "將新鮮筋子放入40℃溫淡鹽水中，用指腹輕柔搓散魚卵，挑淨薄膜後瀝乾即可醃漬成晶瑩魚卵！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "薄皮を破らないようぬるま湯（40℃前後）で卵をほぐし、冷水で薄皮を浮き上がらせて取り除きます。",
                            en: "Loosen eggs gently in 40°C salted water, then rinse in cold water to float away membranes.",
                            zhHans: "40℃温水轻揉散开后用冷水漂洗去除薄膜。",
                            zhHant: "40℃溫水輕揉散開後用冷水漂洗去除薄膜。"
                        ),
                        tip: LocalizedText(
                            ja: "お湯が熱すぎると卵が白く煮えてしまうので、お風呂くらいの40℃を保つのがピカピカのいくらにするコツです！",
                            en: "Keep water around 40°C (warm bath temp)—hotter water cooks and clouds the roe!",
                            zhHans: "水温切忌过烫，保持40℃温热才能保留鱼籽晶莹剔透！",
                            zhHant: "水溫切忌過燙，保持40℃溫熱才能保留魚卵晶瑩剔透！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "40℃塩水・指でほぐす", en: "40°C Salt Water • Finger", zhHans: "40℃盐水・徒手轻揉", zhHant: "40℃鹽水・徒手輕揉"),
                            cutInstruction: LocalizedText(ja: "薄皮を外しながら粒をほぐす", en: "Separate eggs & skim membranes", zhHans: "搓散鱼籽并挑去薄膜", zhHant: "搓散魚卵並挑去薄膜"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "salmon-shirako",
                        stepNumber: 2,
                        title: LocalizedText(ja: "鮭の白子は血合いと筋を除き、塩揉み・湯引き", en: "Clean Salmon Shirako Veins, Salt & Blanch", zhHans: "去除鲑鱼白子血丝并盐洗焯水", zhHant: "去除鮭魚白子血絲並鹽洗汆燙"),
                        beginnerInstruction: LocalizedText(
                            ja: "鮭の白子は太い血管（血合い）と硬い筋を包丁や指で丁寧に取り除き、塩を振って優しく揉み洗いします。沸騰直前のお湯で30秒ほどサッと湯引きして冷水にとれば、鍋やバター焼きに絶品！",
                            en: "Remove dark veins and tough membranes from salmon milt (shirako), gently rinse with a pinch of salt, and blanch briefly for 30 sec before chilling in cold water—ready for hot pot or pan-searing!",
                            zhHans: "剔除鲑鱼白子上的粗血丝与筋膜，薄撒盐轻洗后在微沸水中快速焯烫30秒过冷水，火锅或黄油煎烤皆美味！",
                            zhHant: "剔除鮭魚白子上的粗血絲與筋膜，薄撒鹽輕洗後在微沸水中快速汆燙30秒過冷水，火鍋或奶油煎烤皆美味！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "血合いとスジを除いて塩洗いし、一口大に切ってサッと霜降り・湯引きします。",
                            en: "Trim veins and membranes, salt-wash, portion bite-size, and blanch briefly.",
                            zhHans: "清理血丝筋膜盐洗切块，快速焯水定型。",
                            zhHant: "清理血絲筋膜鹽洗切塊，快速汆燙定型。"
                        ),
                        tip: LocalizedText(
                            ja: "塩揉みと湯引きのひと手間で生臭さが完全に消え、濃厚でクリーミーな食感になります！",
                            en: "Salt-washing plus a quick blanch eliminates any odor and gives a rich, creamy texture!",
                            zhHans: "盐洗加快速焯水能彻底去腥，口感格外绵密鲜甜！",
                            zhHant: "鹽洗加快速汆燙能徹底去腥，口感格外綿密鮮甜！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "血合い除去＋湯引き30秒", en: "De-vein + 30s Blanch", zhHans: "去血丝＋焯水30秒", zhHant: "去血絲＋汆燙30秒"),
                            cutInstruction: LocalizedText(ja: "筋と血合いを取り塩洗い・湯引き", en: "Remove veins, salt & blanch", zhHans: "去血丝盐洗后快速焯水", zhHant: "去血絲鹽洗後快速汆燙"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-salmon-pasta",
                title: LocalizedText(ja: "ほぐし鮭のクリームパスタ / 鮭チャーハン", en: "Flaked Salmon Cream Pasta / Fried Rice", zhHans: "嫩滑鲑鱼奶油意面 / 鲑鱼炒饭", zhHant: "嫩滑鮭魚奶油義大利麵 / 鮭魚炒飯"),
                failureCase: LocalizedText(ja: "皮引きで身がボロボロになった", en: "Flesh broke while skinning", zhHans: "去皮时鱼肉碎了", zhHant: "去皮時魚肉碎了"),
                summary: LocalizedText(ja: "細かく崩れた鮭はパスタやチャーハンの具にすれば見栄えも味も満点！", en: "Torn salmon blends effortlessly into rich cream pasta or fried rice!", zhHans: "碎三文鱼肉做奶油意面或炒饭，色香味俱全！", zhHant: "碎鮭魚肉做奶油義大利麵或炒飯，色香味俱全！"),
                ingredients: LocalizedText(ja: "鮭の身、バター、牛乳または生クリーム、パスタまたはご飯、塩コショウ", en: "Salmon, butter, milk/cream, pasta or rice, salt & pepper", zhHans: "鲑鱼肉、黄油、牛奶/奶油、意面或米饭、盐胡椒", zhHant: "鮭魚肉、奶油、牛奶/鮮奶油、義大利麵或白飯、鹽胡椒"),
                steps: LocalizedText(ja: "1. バターで鮭をほぐしながら炒める\n2. 牛乳とコンソメで軽く煮詰めてパスタと絡める", en: "1. Sauté flaked salmon in butter\n2. Simmer with cream & toss with pasta", zhHans: "1. 黄油炒散鲑鱼肉\n2. 加奶油微煮后拌入意面", zhHant: "1. 奶油炒散鮭魚肉\n2. 加鮮奶油微煮後拌入義大利麵"),
                iconName: "sparkles"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .silverOrangeFlesh, bodyShape: .standardOval, expectedAspectRatio: 2.8, rgbReference: [0.88, 0.50, 0.38])
    )
}
