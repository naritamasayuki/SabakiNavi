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
    ] + FishCatalogExtendedDataA.species + FishCatalogExtendedDataB.species + FishCatalogFamilyFishingData.species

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
                .filter { $0.dishCategory == category }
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
        "aji": "あじ 鯵 さしみ ふらい なめろう",
        "iwashi": "いわし 鰯 てびらき つみれ",
        "saba": "さば 鯖 みそに しおやき",
        "sanma": "さんま 秋刀魚 しおやき",
        "madai": "たい まだい 鯛 真鯛 たいめし",
        "karei": "かれい 鰈 につけ",
        "surumeika": "いか するめいか 烏賊 わぎり",
        "salmon": "さけ しゃけ サーモン 鮭 むにえる",
        "buri": "ぶり はまち いなだ 鰤 てりやき ぶりだいこん",
        "katsuo": "かつお 鰹 たたき",
        "hokke": "ほっけ ひらき",
        "tara": "たら 鱈 なべ むにえる",
        "kinmedai": "きんめだい きんめ たい 金目鯛 につけ",
        "tachiuo": "たちうお 太刀魚 しおやき",
        "kawahagi": "かわはぎ 皮剥 なべ",
        "kasago": "かさご めばる 根魚 につけ",
        "madako": "たこ まだこ 蛸 しおもみ ゆでだこ",
        "shrimp": "えび 海老 ぶらっくたいがー あかえび えびふらい てんぷら せわた",
        "shirogisu": "きす しろぎす てんぷら ちょいなげ",
        "haze": "はぜ まはぜ からあげ てんぷら"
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
                routeTitle: LocalizedText(ja: "アジフライ（背開き）", en: "Aji Fry (Back Butterfly)", zhHans: "炸竹荚鱼排（背开）", zhHant: "炸竹莢魚排（背開）"),
                estimatedMinutes: 7,
                steps: [
                    FilletingStep(
                        id: "aji-fry-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "頭を落として内臓を洗う", en: "Remove Head & Clean Belly", zhHans: "去头洗净内脏", zhHant: "去頭洗淨內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "ウロコとゼイゴを取ったら、頭を落としてキッチンバサミで腹を小さく開いて内臓を洗い流します。尾ビレは残すと見た目も本格的！",
                            en: "Remove scales and zeigo, cut off the head, clean the guts, and keep the tail fin intact for classic Aji Fry.",
                            zhHans: "去鳞去硬刺后切头去内脏，保留尾鳍炸出来更好看！",
                            zhHant: "去鱗去硬刺後切頭去內臟，保留尾鰭炸出來更好看！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "ウロコ・ゼイゴを取り、頭を落として腹を割らずに内臓を引き出すか最小限に開いて洗います。",
                            en: "Remove scales/zeigo, remove head, and clean guts while preserving the belly seam.",
                            zhHans: "去鳞去硬刺，切头后尽量不破腹掏出内脏并洗净。",
                            zhHant: "去鱗去硬刺，切頭後盡量不破腹掏出內臟並洗淨。"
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
                            cutInstruction: LocalizedText(ja: "頭だけ落とし尾ビレは残す", en: "Remove head, keep tail fin", zhHans: "去头保留尾鳍", zhHant: "去頭保留尾鰭"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "aji-fry-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "背中から開く（背開き）", en: "Butterfly Open from the Back", zhHans: "从鱼背剖开", zhHant: "從魚背剖開"),
                        beginnerInstruction: LocalizedText(
                            ja: "背中側から中骨に沿って切り込みを入れ、腹の皮1枚を残して本のようにパカッと開きます。中骨の下にも包丁を通し、尾の付け根をキッチンバサミで切ると簡単！",
                            en: "Slice from the back along the spine, leaving the belly skin intact like opening a book. Snip the spine at the tail with kitchen shears.",
                            zhHans: "从鱼背沿主骨切入，留腹皮不切断像翻书一样展开，用厨房剪剪断尾部主骨！",
                            zhHant: "從魚背沿主骨切入，留腹皮不切斷像翻書一樣展開，用料理剪剪斷尾部主骨！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背から中骨に沿って開き、中骨の下に刃を入れて尾の付け根で中骨を折り取ります。",
                            en: "Open from the back along the spine, separate beneath the spine, and snap off the bone at the tail.",
                            zhHans: "从背切入沿骨展开，剔除中骨并在尾端切断。",
                            zhHant: "從背切入沿骨展開，剔除中骨並在尾端切斷。"
                        ),
                        tip: LocalizedText(
                            ja: "中骨の付け根はキッチンバサミでパチンと切ると包丁を痛めず安全です。",
                            en: "Using kitchen shears to snip the tail spine saves your knife edge.",
                            zhHans: "用厨房剪剪断尾骨既安全又不伤刀刃。",
                            zhHant: "用料理剪剪斷尾骨既安全又不傷刀刃。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.backOpen),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "背から水平 / ハサミ活用", en: "Back Horizontal / Shears", zhHans: "背部平切 / 配合剪刀", zhHant: "背部平切 / 配合剪刀"),
                            cutInstruction: LocalizedText(ja: "腹皮を残して左右に開く", en: "Open wide keeping belly skin intact", zhHans: "保留腹皮向两侧展开", zhHant: "保留腹皮向兩側展開"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "aji-fry-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "腹骨を取って下味準備", en: "Trim Rib Bones & Season", zhHans: "去腹骨准备裹粉", zhHant: "去腹骨準備裹粉"),
                        beginnerInstruction: LocalizedText(
                            ja: "左右の腹骨を包丁で薄くすき取るか、キッチンバサミで切り落とします。水分をしっかり拭いて塩コショウすれば衣付けの準備完了！",
                            en: "Trim the rib bones thinly with a knife or shears, pat dry, and season with salt and pepper.",
                            zhHans: "用刀或厨房剪去除两侧腹骨，吸干水分撒盐胡椒即可裹粉油炸。",
                            zhHant: "用刀或料理剪去除兩側腹骨，吸乾水分撒鹽胡椒即可裹粉油炸。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "左右の腹骨を丁寧にすき取り、中骨付近の太い小骨を骨抜きで抜いて仕上げます。",
                            en: "Shave both sets of rib bones and pull any thick pin bones.",
                            zhHans: "仔细片去两侧腹骨并拔除粗小刺。",
                            zhHant: "仔細片去兩側腹骨並拔除粗小刺。"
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
                routeTitle: LocalizedText(ja: "なめろう（三枚おろし＋たたき）", en: "Namero (Minced with Miso)", zhHans: "味噌剁竹荚鱼泥", zhHant: "味噌剁竹莢魚泥"),
                estimatedMinutes: 9,
                steps: [
                    FilletingStep(
                        id: "aji-namero-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "三枚におろして皮をむく", en: "3-Piece Fillet & Peel Skin", zhHans: "三片切并剥皮", zhHant: "三片切並剝皮"),
                        beginnerInstruction: LocalizedText(
                            ja: "頭・内臓を取り三枚におろして皮をむきます。なめろうは細かく叩くので、身が少し崩れても全く問題ありません！初心者に一番おすすめ。",
                            en: "Fillet into 3 pieces and peel the skin. Since we mince it finely, torn flesh doesn't matter at all—super forgiving!",
                            zhHans: "去头去内脏三片切并剥皮。因为最后要剁碎，鱼肉切散也完全没关系！",
                            zhHant: "去頭去內臟三片切並剝皮。因為最後要剁碎，魚肉切散也完全沒關係！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "三枚におろし、腹骨と血合い骨をすべて取り除いて皮をむきます。",
                            en: "Fillet cleanly, remove all rib and pin bones, and peel the skin.",
                            zhHans: "三片切后去除腹骨和中间刺并剥皮。",
                            zhHant: "三片切後去除腹骨和中間刺並剝皮。"
                        ),
                        tip: LocalizedText(
                            ja: "小骨が残らないよう指先でなぞって確認しましょう。",
                            en: "Run your fingertips over the fillet to make sure no pin bones remain.",
                            zhHans: "用指尖轻摸确认没有残留鱼刺。",
                            zhHant: "用指尖輕摸確認沒有殘留魚刺。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "中骨に平行 5°", en: "Parallel 5°", zhHans: "平行鱼骨 5°", zhHant: "平行魚骨 5°"),
                            cutInstruction: LocalizedText(ja: "崩れてもOK！しっかり身を取る", en: "Don't worry about tears!", zhHans: "切散也没关系，尽量取净鱼肉", zhHant: "切散也沒關係，盡量取淨魚肉"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "aji-namero-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "薬味・味噌と一緒にトントン叩く", en: "Mince with Herbs & Miso", zhHans: "加葱姜味噌剁成泥", zhHant: "加蔥薑味噌剁成泥"),
                        beginnerInstruction: LocalizedText(
                            ja: "身を細切りにしてから、刻みネギ・生姜・大葉・味噌をのせ、三徳包丁で粘りが出るまでリズミカルに叩きます。",
                            en: "Slice into strips, top with green onion, ginger, shiso, and miso, then chop rhythmically until sticky.",
                            zhHans: "鱼肉切条后放上葱花、姜末、紫苏和味噌，用菜刀剁至微微起粘。",
                            zhHant: "魚肉切條後放上蔥花、薑末、紫蘇和味噌，用菜刀剁至微微起黏。"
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
                            ja: "頭側の断面から中骨の上に親指を当て、尾に向かってスーッと滑らせて開きます。反対側も親指で中骨を浮かせ、尾の付け根でポキッと折って骨を外せば完成！",
                            en: "Place your thumb on top of the spine from the head end and glide toward the tail to open. Lift the spine off the other side and snap at the tail!",
                            zhHans: "从鱼头切口处将拇指贴在主骨上方，向尾部轻推展开。再将另一侧鱼骨轻轻剥离，在尾端折断即可！",
                            zhHant: "從魚頭切口處將拇指貼在主骨上方，向尾部輕推展開。再將另一側魚骨輕輕剝離，在尾端折斷即可！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "親指を中骨に当てて頭から尾へ一気に開き、中骨を外して腹骨を薄く削ぎます。",
                            en: "Glide thumb along spine from head to tail, detach spine, and trim belly ribs.",
                            zhHans: "拇指沿主骨一气推开，取下主骨后薄削腹骨。",
                            zhHant: "拇指沿主骨一氣推開，取下主骨後薄削腹骨。"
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
                routeTitle: LocalizedText(ja: "味噌煮・塩焼き（三枚おろし）", en: "Miso Braised / Grilled (3-Piece)", zhHans: "味噌煮・盐烤（三片切）", zhHant: "味噌煮・鹽烤（三片切）"),
                estimatedMinutes: 10,
                steps: [
                    FilletingStep(
                        id: "saba-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "頭を落とし、すぐ内臓と血合いを洗う", en: "Remove Head, Guts & Bloodline", zhHans: "去头并立即洗净内脏血合", zhHant: "去頭並立即洗淨內臟血合"),
                        beginnerInstruction: LocalizedText(
                            ja: "サバはウロコがほぼ無いので表面を水洗いするだけ！頭を落としたらキッチンバサミで腹を切り開き、内臓と背骨の血合いを冷水で徹底的に洗います。",
                            en: "Mackerel has almost no scales—just rinse! Cut off head, open belly with shears, remove guts, and wash bloodline well.",
                            zhHans: "青花鱼几乎无鳞，冲洗表面后切头，用厨房剪剖腹彻底洗净内脏与血合。",
                            zhHant: "鯖魚幾乎無鱗，沖洗表面後切頭，用料理剪剖腹徹底洗淨內臟與血合。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胸ビレの後ろから頭を落とし、腹を切り開いて内臓・血合いを素早く除去して流水洗浄します。",
                            en: "Remove head, slit belly, and rapidly clean guts and bloodline under cold water.",
                            zhHans: "切头剖腹，迅速去除内脏和血合并用流水洗净。",
                            zhHant: "切頭剖腹，迅速去除內臟和血合並用流水洗淨。"
                        ),
                        tip: LocalizedText(
                            ja: "ウロコ取りが不要なので実は準備がとても楽な魚です。",
                            en: "No scaling needed makes prep surprisingly quick!",
                            zhHans: "无需刮鳞，前处理非常省心。",
                            zhHant: "無需刮鱗，前處理非常省心。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "ウロコ取り不要 / ハサミOK", en: "No Scaling / Shears OK", zhHans: "免刮鳞 / 可用剪刀", zhHant: "免刮鱗 / 可用剪刀"),
                            cutInstruction: LocalizedText(ja: "頭を落とし腹を開いて血合い洗浄", en: "Remove head & clean bloodline", zhHans: "去头剖腹洗净血合", zhHant: "去頭剖腹洗淨血合"),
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
                        stepNumber: 2,
                        title: LocalizedText(ja: "中骨に沿って三枚におろす", en: "3-Piece Fillet Along Spine", zhHans: "沿主骨三片切", zhHant: "沿主骨三片切"),
                        beginnerInstruction: LocalizedText(
                            ja: "身が柔らかいので力を入れすぎず、三徳包丁を前後に小さく動かしながら中骨の上を滑らせます。",
                            en: "Mackerel flesh is soft—use light sawing motions with your Santoku knife along the spine.",
                            zhHans: "鱼肉较软，不要用力下压，用菜刀前后轻锯沿主骨滑切。",
                            zhHant: "魚肉較軟，不要用力下壓，用菜刀前後輕鋸沿主骨滑切。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹→背の順に中骨まで入れ、骨の上を滑らせて切り離します。反対側も同様に。",
                            en: "Cut belly then back to spine, glide cleanly along the bone, flip and repeat.",
                            zhHans: "按腹到背切至主骨并贴骨滑切，翻面同法。",
                            zhHant: "按腹到背切至主骨並貼骨滑切，翻面同法。"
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
                            cutInstruction: LocalizedText(ja: "小さく引きながら中骨に沿わせる", en: "Gentle sawing strokes along spine", zhHans: "轻锯沿主骨滑动", zhHant: "輕鋸沿主骨滑動"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "saba-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "腹骨をすき取り、皮に飾り包丁", en: "Trim Ribs & Score Skin", zhHans: "去腹骨并在鱼皮划花刀", zhHant: "去腹骨並在魚皮劃花刀"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹骨を薄くすき取り、食べやすい大きさに切ります。皮目に浅くバッテン（×）の切り込みを入れると、煮崩れ防止＆味がよく染みます！",
                            en: "Trim rib bones, cut into portions, and score a shallow 'X' on the skin so flavor absorbs and skin won't burst.",
                            zhHans: "薄削去腹骨切块，在鱼皮表面浅划十字花刀，防破皮且更入味！",
                            zhHant: "薄削去腹骨切塊，在魚皮表面淺劃十字花刀，防破皮且更入味！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨をすき取り、血合い骨はV字に切り取るか骨抜きで抜き、皮に飾り包丁を入れます。",
                            en: "Trim rib bones, V-cut or pluck pin bones, and score the skin.",
                            zhHans: "片去腹骨与中间刺，并在鱼皮划花刀。",
                            zhHant: "片去腹骨與中間刺，並在魚皮劃花刀。"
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
                routeTitle: LocalizedText(ja: "塩焼き（内臓取り・半身カット）", en: "Salt-Grilled (Gut & Halve)", zhHans: "盐烤（去内脏切半）", zhHant: "鹽烤（去內臟切半）"),
                estimatedMinutes: 4,
                steps: [
                    FilletingStep(
                        id: "sanma-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "頭と内臓をキッチンバサミで処理", en: "Trim Head & Gut with Shears", zhHans: "用厨房剪去头去内脏", zhHant: "用料理剪去頭去內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "表面を軽く水洗いし、フライパンやグリルに収まるよう頭を落として半分に切ります。キッチンバサミで腹を切って内臓を出し、水洗いして水気を拭きます。",
                            en: "Rinse lightly, halve to fit your grill, open belly with kitchen shears, remove guts, rinse, and pat dry.",
                            zhHans: "冲洗表面后切头并切半以适应煎锅，用剪刀剖腹去内脏洗净擦干。",
                            zhHant: "沖洗表面後切頭並切半以適應煎鍋，用剪刀剖腹去內臟洗淨擦乾。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "頭を落として腹を裂き、内臓と血合いを洗い流して飾り包丁を入れます。",
                            en: "Remove head, slit belly, rinse bloodline, and score the sides.",
                            zhHans: "切头剖腹洗净血合，表面划花刀。",
                            zhHant: "切頭剖腹洗淨血合，表面劃花刀。"
                        ),
                        tip: LocalizedText(
                            ja: "焼く15分前に塩を振って出た水気を拭くと、皮がパリッと焼けます！",
                            en: "Salt 15 min before grilling and pat dry for crispy skin!",
                            zhHans: "烤前15分钟撒盐并擦干水分，鱼皮更酥脆！",
                            zhHant: "烤前15分鐘撒鹽並擦乾水分，魚皮更酥脆！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "キッチンバサミOK", en: "Kitchen Shears OK", zhHans: "可用厨房剪", zhHant: "可用料理剪"),
                            cutInstruction: LocalizedText(ja: "腹を開いて内臓を洗い流す", en: "Open belly and rinse guts", zhHans: "剖腹洗净内脏", zhHant: "剖腹洗淨內臟"),
                            allowsKitchenShears: true
                        ),
                        timerSeconds: 900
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
                        title: LocalizedText(ja: "ビニール袋の中でウロコ取り", en: "Scale Inside a Plastic Bag", zhHans: "在塑料袋中防飞溅刮鳞", zhHant: "在塑膠袋中防飛濺刮鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "鯛のウロコは大きく硬いので、大きめのポリ袋に鯛とペットボトルキャップ（またはウロコ取り）を入れてこするとキッチンが汚れません！",
                            en: "Sea bream scales fly everywhere—scale inside a large plastic bag using a bottle cap or scaler to keep your kitchen spotless!",
                            zhHans: "真鲷鱼鳞又大又硬，放进大号塑料袋内刮鳞，完全不会溅得到处都是！",
                            zhHant: "真鯛魚鱗又大又硬，放進大號塑膠袋內刮鱗，完全不會濺得到處都是！"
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
                        id: "madai-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭を落とし三枚におろす", en: "Remove Head & 3-Piece Fillet", zhHans: "去头并三片切", zhHant: "去頭並三片切"),
                        beginnerInstruction: LocalizedText(
                            ja: "骨が硬いので無理に力を入れず、関節の隙間を探して頭を落とします。三枚おろしは背・腹から中骨に当てて少しずつ切り進めます。",
                            en: "Bones are sturdy—find the joint behind the head rather than forcing it. Cut cleanly along the spine in gentle passes.",
                            zhHans: "真鲷鱼骨较硬，找准关节缝隙去头，再贴主骨分次切下鱼柳。",
                            zhHant: "真鯛魚骨較硬，找準關節縫隙去頭，再貼主骨分次切下魚柳。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "出刃の刃元で背骨の関節を断ち頭を落とし、五段階のガイドで三枚におろします。",
                            en: "Sever the neck joint with the Deba heel and fillet cleanly in stages.",
                            zhHans: "用出刃刀根切断颈骨关节，分步完成三片切。",
                            zhHant: "用出刃刀根切斷頸骨關節，分步完成三片切。"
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
                        title: LocalizedText(ja: "ヌメリ・ウロコ取りと内臓出し", en: "Remove Slime, Scales & Guts", zhHans: "去黏液鱼鳞与内脏", zhHant: "去黏液魚鱗與內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "両面の細かいウロコとヌメリを包丁の背で落とし、キッチンバサミでヒレ先を少し整えます。頭の下の腹を切り開いて内臓を取り、冷水で洗います。",
                            en: "Scrape fine scales/slime with the knife back, trim fin edges with shears, open the small belly pocket to remove guts, and rinse.",
                            zhHans: "用刀背刮净两面细鳞与黏液，用剪刀修剪鱼鳍并剖开小腹去内脏洗净。",
                            zhHant: "用刀背刮淨兩面細鱗與黏液，用剪刀修剪魚鰭並剖開小腹去內臟洗淨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "ウロコとヌメリを落とし、頭の下に切れ目を入れて内臓をかき出し水洗いします。",
                            en: "Scrape scales/slime, slit below the head, and clean guts.",
                            zhHans: "刮鳞去黏液，在头下切口掏净内脏洗净。",
                            zhHant: "刮鱗去黏液，在頭下切口掏淨內臟洗淨。"
                        ),
                        tip: LocalizedText(
                            ja: "子持ちカレイの卵は美味しいので、内臓だけ丁寧に取り除き卵は残しましょう！",
                            en: "Keep the roe intact if it's roe-bearing flounder—it's a delicacy!",
                            zhHans: "如果带鱼籽请小心保留，红烧超级美味！",
                            zhHant: "如果帶魚卵請小心保留，紅燒超級美味！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁の背で優しく", en: "Back of Knife Gently", zhHans: "用刀背轻刮", zhHant: "用刀背輕刮"),
                            cutInstruction: LocalizedText(ja: "表裏のヌメリを落とし腹を開ける", en: "Scrape both sides & clean pocket", zhHans: "刮净两面黏液并去内脏", zhHant: "刮淨兩面黏液並去內臟"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "karei-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "黒い皮側に×印の飾り包丁", en: "Score an X on the Dark Skin", zhHans: "在深色鱼皮划十字花刀", zhHant: "在深色魚皮劃十字花刀"),
                        beginnerInstruction: LocalizedText(
                            ja: "黒い皮側を上にして、身の厚い部分に大きく「×」の切り込みを入れます。これで煮崩れを防ぎ、中まで短時間で火が通ります。",
                            en: "Place dark side up and score a clean 'X' across the thickest meat so it cooks evenly without curling.",
                            zhHans: "深色面朝上，在厚肉处划十字花刀，防止破皮且受热均匀。",
                            zhHant: "深色面朝上，在厚肉處劃十字花刀，防止破皮且受熱均勻。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "食べやすい幅に切り分け、黒い皮側に骨まで届く切り込みを入れます。",
                            en: "Portion if large and score dark skin down to the bone.",
                            zhHans: "切大块并在深色皮面划刀至骨。",
                            zhHant: "切大塊並在深色皮面劃刀至骨。"
                        ),
                        tip: LocalizedText(
                            ja: "煮る前に熱湯をかけて冷水で洗う「霜降り」をすると料亭のような仕上がりに。",
                            en: "Quick hot-water blanching removes any remaining fishy aroma.",
                            zhHans: "红烧前用热水淋烫去腥，成品更鲜香。",
                            zhHant: "紅燒前用熱水淋燙去腥，成品更鮮香。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "黒い皮に×カット", en: "X Score on Dark Skin", zhHans: "深色皮划十字", zhHant: "深色皮劃十字"),
                            cutInstruction: LocalizedText(ja: "身の厚い中央に×の切れ目", en: "Score X across thick center", zhHans: "在鱼身厚处划十字花刀", zhHant: "在魚身厚處劃十字花刀"),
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
                        title: LocalizedText(ja: "目とくちばしを外し、輪切りにする", en: "Remove Eyes/Beak & Slice Rings", zhHans: "去眼与嘴并切圈", zhHant: "去眼與嘴並切圈"),
                        beginnerInstruction: LocalizedText(
                            ja: "キッチンバサミで目の少し上を切り落とし、足の付け根中央の硬い「くちばし」を押し出します。胴は1.5cm幅の輪切りに！",
                            en: "Snip just above the eyes with shears, pop out the hard beak at the base of the tentacles, and slice the tube into 1.5 cm rings!",
                            zhHans: "用剪刀剪去眼部，挤出触须中间的硬嘴，鱿鱼筒切成1.5cm宽的圈即可！",
                            zhHant: "用剪刀剪去眼部，擠出觸鬚中間的硬嘴，魷魚筒切成1.5cm寬的圈即可！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "目の上下を切り落としてくちばしを押し出し、吸盤の硬い輪を包丁でしごき取ってから切り分けます。",
                            en: "Trim eyes, pop out beak, scrape hard suction rings, and slice.",
                            zhHans: "去眼去嘴，刮去吸盘硬环后切段。",
                            zhHant: "去眼去嘴，刮去吸盤硬環後切段。"
                        ),
                        tip: LocalizedText(
                            ja: "炒め物や煮物なら皮はむかずにそのまま使って旨味アップ！",
                            en: "Leave the skin on for stir-fries and simmering for extra umami!",
                            zhHans: "炒菜或红烧无需去皮，更鲜更香！",
                            zhHant: "炒菜或紅燒無需去皮，更鮮更香！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "垂直 90° / ハサミOK", en: "90° / Shears OK", zhHans: "垂直 90° / 可用剪刀", zhHant: "垂直 90° / 可用剪刀"),
                            cutInstruction: LocalizedText(ja: "1.5cm幅に輪切りカット", en: "Cut into 1.5 cm rings", zhHans: "切成1.5cm宽鱿鱼圈", zhHant: "切成1.5cm寬魷魚圈"),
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
        name: LocalizedText(ja: "生サケ（秋鮭・切り身応用）", en: "Fresh Salmon (Fillet & Prep)", zhHans: "鲜三文鱼 / 秋鲑鱼", zhHant: "鮮鮭魚（秋鮭）"),
        subtitle: LocalizedText(
            ja: "スーパーの切り身や半身から始める！骨抜き・皮引き・ムニエル下処理",
            en: "Great for supermarket fillets—master pin-bone removal & skinning",
            zhHans: "从超市鱼排开始！掌握拔刺、去皮与香煎预处理",
            zhHant: "從超市魚排開始！掌握拔刺、去皮與香煎前處理"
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
                routeTitle: LocalizedText(ja: "ムニエル・焼き鮭（骨抜き＆皮引き）", en: "Meunière / Grilled (De-bone & Skin)", zhHans: "香煎鱼排（拔刺与去皮）", zhHant: "香煎魚排（拔刺與去皮）"),
                estimatedMinutes: 5,
                steps: [
                    FilletingStep(
                        id: "salmon-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "小骨を指で探して引き抜く", en: "Find & Pluck Pin Bones", zhHans: "摸出并拔除鱼刺", zhHant: "摸出並拔除魚刺"),
                        beginnerInstruction: LocalizedText(
                            ja: "身の中央を指先でそっとなぞると小骨の頭が触れます。骨抜き（または清潔なピンセット）で骨が刺さっている方向へ斜めに引き抜きます。",
                            en: "Run fingertips along the center seam to feel pin bone tips, then pull diagonally in the direction they point with tweezers.",
                            zhHans: "用指尖轻摸鱼肉中线找到刺头，顺着鱼刺斜向拔出。",
                            zhHant: "用指尖輕摸魚肉中線找到刺頭，順著魚刺斜向拔出。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨を薄くすき取り、中骨沿いの小骨を骨抜きで1本ずつ抜きます。",
                            en: "Trim belly ribs thinly and pluck all pin bones one by one.",
                            zhHans: "薄削腹骨，逐一拔除中间小刺。",
                            zhHant: "薄削腹骨，逐一拔除中間小刺。"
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
                            angleLabel: LocalizedText(ja: "骨抜きで斜めに引く", en: "Pull Diagonally", zhHans: "顺刺斜向拔出", zhHant: "順刺斜向拔出"),
                            cutInstruction: LocalizedText(ja: "身を押さえながら小骨を抜く", en: "Hold flesh & pull pin bones", zhHans: "按住鱼肉轻拔小刺", zhHant: "按住魚肉輕拔小刺"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "salmon-2",
                        stepNumber: 2,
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
