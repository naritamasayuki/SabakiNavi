import Foundation

/// 拡張魚種マスターカタログ（後半5魚種：タチウオ・カワハギ・カサゴ/メバル・マダコ・有頭エビ）
enum FishCatalogExtendedDataB {
    static let species: [FishSpecies] = [
        tachiuo,
        kawahagi,
        kasago,
        madako,
        shrimp
    ]

    // MARK: - 14. タチウオ（太刀魚）
    static let tachiuo = FishSpecies(
        id: "tachiuo",
        name: LocalizedText(ja: "タチウオ（太刀魚）", en: "Largehead Hairtail (Tachiuo)", zhHans: "带鱼（太刀鱼）", zhHant: "白帶魚（太刀魚）"),
        subtitle: LocalizedText(
            ja: "ウロコ取り不要！筒切り塩焼き・三枚おろし天ぷらを簡単マスター",
            en: "Zero scales! Super easy cutting for crispy grilled hairtail or tempura",
            zhHans: "无需刮鳞！切段香煎或三片切天妇罗轻松掌握",
            zhHant: "無需刮鱗！切段香煎或三片切天婦羅輕鬆掌握"
        ),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [7, 8, 9, 10, 11],
        themeHexColor: "#6C757D",
        safetyInfo: SafetyInfo(
            anisakisRisk: .medium,
            guttingUrgency: LocalizedText(
                ja: "銀色のピカピカした皮（グアニン層）は旨味があるのでこすり落とさず、流水で表面のぬめりだけ軽く洗います。",
                en: "Keep the shiny silver skin intact (it's delicious!)—just rinse gently.",
                zhHans: "银白色鱼皮富含鲜味无需刮掉，轻洗表面即可。",
                zhHant: "銀白色魚皮富含鮮味無需刮掉，輕洗表面即可。"
            ),
            rawEatingNote: LocalizedText(
                ja: "非常に鋭い歯があるため、丸魚の場合は頭付近を絶対に素手で掴まないでください。家庭では塩焼き・ムニエル・天ぷらがおすすめです。",
                en: "Watch out for razor-sharp teeth near the mouth! Best enjoyed salt-grilled or fried.",
                zhHans: "带鱼牙齿极锋利，切勿徒手抓鱼嘴附近。家庭推荐香煎、红烧或油炸。",
                zhHant: "白帶魚牙齒極鋒利，切勿徒手抓魚嘴附近。家庭推薦香煎、紅燒或油炸。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "内臓は頭から約10cmの短い範囲に収まっています。筒切りにしながら指で押し出すと簡単です。",
                en: "Guts sit in a compact section near the head—easy to push out when cutting into segments.",
                zhHans: "内脏集中在鱼头后约10cm内，切段时顺手掏净即可。",
                zhHant: "內臟集中在魚頭後約10cm內，切段時順手掏淨即可。"
            ),
            freshnessCheck: LocalizedText(
                ja: "鏡のように銀色に輝き、身に厚み（指3本分以上の幅）があるものが脂が乗っています。",
                en: "Mirror-like silver sheen and wide body (3+ fingers wide) mean rich fat.",
                zhHans: "体表银亮如镜、鱼身宽厚者油脂最丰厚。",
                zhHant: "體表銀亮如鏡、魚身寬厚者油脂最豐厚。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "tachiuo-grilled",
                dishCategory: .grilled,
                routeTitle: LocalizedText(ja: "筒切り・塩焼き＆ムニエル", en: "Segment Cuts for Grilling / Pan-Fry", zhHans: "切段香煎・盐烤", zhHant: "切段香煎・鹽烤"),
                estimatedMinutes: 5,
                steps: [
                    FilletingStep(
                        id: "tachi-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "頭と内臓を取り、7〜8cm幅に筒切り", en: "Remove Head/Guts & Cut 8cm Segments", zhHans: "去头去内脏并切8cm段", zhHant: "去頭去內臟並切8cm段"),
                        beginnerInstruction: LocalizedText(
                            ja: "頭を落とし、キッチンバサミで腹を肛門まで切って内臓と血合いを洗います。食べやすい7〜8cm幅に切り、両面に格子状の浅い切れ目を入れると絶品塩焼きに！",
                            en: "Cut off head, open belly to vent with shears, rinse bloodline, cut into 8 cm pieces, and score shallow crisscross lines on both sides!",
                            zhHans: "去头后用厨房剪剖腹洗净内脏血合，切成8cm段，两面浅划菱形花刀即可香煎！",
                            zhHant: "去頭後用料理剪剖腹洗淨內臟血合，切成8cm段，兩面淺劃菱形花刀即可香煎！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "頭を落とし腹を裂いて内臓を洗い、筒切りまたは三枚おろしにします。",
                            en: "Remove head, clean guts, and cut into segments or 3-piece fillets.",
                            zhHans: "去头剖腹洗净，切段或三片切。",
                            zhHant: "去頭剖腹洗淨，切段或三片切。"
                        ),
                        tip: LocalizedText(
                            ja: "背ビレ沿いの小骨は焼き上がったあとに菜箸でスッと一列に引き抜けます！",
                            en: "After grilling, the dorsal fin bones slide out cleanly in one neat strip!",
                            zhHans: "煎熟后背鳍小刺可用筷子整条轻松抽掉！",
                            zhHant: "煎熟後背鰭小刺可用筷子整條輕鬆抽掉！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "ウロコ不要 / 垂直 90°", en: "No Scaling / 90° Cut", zhHans: "免刮鳞 / 垂直切段", zhHant: "免刮鱗 / 垂直切段"),
                            cutInstruction: LocalizedText(ja: "7〜8cm幅に切り表面に浅く切れ目", en: "Cut 8 cm pieces & score lightly", zhHans: "切8cm段并浅划花刀", zhHant: "切8cm段並淺劃花刀"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【歯に注意】丸魚の場合、口の歯がカミソリのように鋭いため頭を持つときは胴側を持ってください。",
                            en: "SHARP TEETH: Never touch near the mouth—hold further back on the body.",
                            zhHans: "【小心利齿】带鱼牙齿锋利，操作时请握住鱼身中段。",
                            zhHant: "【小心利齒】白帶魚牙齒鋒利，操作時請握住魚身中段。"
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-tachi-kabayaki",
                title: LocalizedText(ja: "ふわふわタチウオの甘辛梅しそ巻き", en: "Fluffy Hairtail Teriyaki Roll", zhHans: "香酥糖醋带鱼块", zhHant: "香酥糖醋白帶魚塊"),
                failureCase: LocalizedText(ja: "三枚おろしで身が細切れになった", en: "Fillets tore into small pieces", zhHans: "切柳时鱼肉断裂", zhHant: "切柳時魚肉斷裂"),
                summary: LocalizedText(ja: "片栗粉をまぶして揚げ焼きにし、甘辛ダレを絡めればご飯が進みます！", en: "Dust with starch, pan-fry crisp, and toss in sweet-soy glaze!", zhHans: "裹淀粉半煎炸再淋照烧汁，外脆里嫩！", zhHant: "裹太白粉半煎炸再淋照燒汁，外脆裡嫩！"),
                ingredients: LocalizedText(ja: "タチウオ、片栗粉、醤油・みりん各大さじ1、大葉", en: "Hairtail, starch, 1 tbsp soy & mirin, shiso", zhHans: "带鱼、淀粉、酱油/味醂各1大勺、紫苏", zhHant: "白帶魚、太白粉、醬油/味醂各1大匙、紫蘇"),
                steps: LocalizedText(ja: "1. 片栗粉をまぶして揚げ焼き\n2. タレを絡めて仕上げる", en: "1. Coat in starch & pan-fry\n2. Glaze with sauce", zhHans: "1. 裹粉煎脆\n2. 淋酱汁收匀", zhHant: "1. 裹粉煎脆\n2. 淋醬汁收勻"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .silverBlue, bodyShape: .slenderLong, expectedAspectRatio: 6.0, rgbReference: [0.72, 0.74, 0.78])
    )

    // MARK: - 15. カワハギ（皮剥）
    static let kawahagi = FishSpecies(
        id: "kawahagi",
        name: LocalizedText(ja: "カワハギ（皮剥）", en: "Thread-sail Filefish (Kawahagi)", zhHans: "剥皮鱼（马面鱼）", zhHant: "剝皮魚（剝皮仔）"),
        subtitle: LocalizedText(
            ja: "名前の通り皮がペリッと手でむける！肝を潰さないコツと煮付け・鍋処理",
            en: "Peels like a banana by hand! Learn to save the prized creamy liver intact",
            zhHans: "名副其实手剥鱼皮超爽快！完整保留鲜美鱼肝的秘诀",
            zhHant: "名副其實手剝魚皮超爽快！完整保留鮮美魚肝的秘訣"
        ),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: true,
        seasonMonths: [10, 11, 12, 1, 2],
        themeHexColor: "#8D6A9F",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "美味しい「肝」は傷みやすいため、買ったら当日中に調理しましょう。",
                en: "The prized liver spoils quickly—cook on the day of purchase.",
                zhHans: "美味的鱼肝易变质，建议当天烹饪。",
                zhHant: "美味的魚肝易變質，建議當天烹飪。"
            ),
            rawEatingNote: LocalizedText(
                ja: "【重要】スーパーで買う一般的なカワハギ・ウマヅラハギは食用ですが、釣り場で獲れる類似種（ソウシハギ等）は猛毒を持つため、必ず販売店で確認済みのもののみ調理してください。",
                en: "IMPORTANT: Only cook verified market filefish—certain wild look-alikes are toxic.",
                zhHans: "【重要】请仅食用正规市场购买的剥皮鱼，切勿自行食用野外不明相似鱼种。",
                zhHant: "【重要】請僅食用正規市場購買的剝皮魚，切勿自行食用野外不明相似魚種。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "苦玉（胆のう）を潰さないよう内臓を外し、肝だけ綺麗に取り出せば煮付けや鍋が極上になります。",
                en: "Remove guts carefully without bursting the green gallbladder so the liver stays sweet.",
                zhHans: "去内脏时避免弄破绿色苦胆，保留完整鱼肝煮汤绝美。",
                zhHant: "去內臟時避免弄破綠色苦膽，保留完整魚肝煮湯絕美。"
            ),
            freshnessCheck: LocalizedText(
                ja: "お腹がふっくら膨らんでいるものは、美味しい肝が大きく育っている証拠です。",
                en: "A plump belly indicates a rich, well-developed liver.",
                zhHans: "鱼腹饱满鼓起代表鱼肝肥美。",
                zhHant: "魚腹飽滿鼓起代表魚肝肥美。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "kawahagi-peel",
                dishCategory: .prepSpecial,
                routeTitle: LocalizedText(ja: "手むき皮剥ぎ＆煮付け・鍋用下処理", en: "Hand-Peel Skin & Prep for Simmer/Hot Pot", zhHans: "徒手剥皮与红烧・火锅处理", zhHant: "徒手剝皮與紅燒・火鍋處理"),
                estimatedMinutes: 6,
                steps: [
                    FilletingStep(
                        id: "kawa-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "頭の角を切り、皮を一気に手でむく", en: "Snip Head Horn & Peel Skin by Hand", zhHans: "剪去头刺并徒手整张剥皮", zhHant: "剪去頭刺並徒手整張剝皮"),
                        beginnerInstruction: LocalizedText(
                            ja: "最初に頭の上の硬い角（トゲ）をキッチンバサミで切ります。口先に少し切れ目を入れ、そこから指で引っ張るだけで面白いほど全身の皮がペリッとむけます！",
                            en: "First snip off the hard horn on top of the head with shears. Make a tiny nick near the mouth and peel the entire skin off effortlessly by hand!",
                            zhHans: "先用厨房剪剪掉头顶硬刺，在嘴边剪一小口，用手一拉就能把整张鱼皮轻松剥下！",
                            zhHant: "先用料理剪剪掉頭頂硬刺，在嘴邊剪一小口，用手一拉就能把整張魚皮輕鬆剝下！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "角を切り落とし、口元から皮を引き剥がしてから頭と内臓を外し肝を取り出します。",
                            en: "Remove horn, peel skin cleanly, detach head, and separate the liver carefully.",
                            zhHans: "剪去硬刺剥净鱼皮，去头掏内脏并小心保留鱼肝。",
                            zhHant: "剪去硬刺剝淨魚皮，去頭掏內臟並小心保留魚肝。"
                        ),
                        tip: LocalizedText(
                            ja: "ウロコ取りが一切不要なので、実は一番キッチンが汚れない魚です！",
                            en: "Zero scales means zero mess on your kitchen counter!",
                            zhHans: "完全无需刮鳞，最不弄脏厨房！",
                            zhHant: "完全無需刮鱗，最不弄髒廚房！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "キッチンバサミ＋手むき", en: "Shears + Hand Peel", zhHans: "厨房剪＋徒手剥皮", zhHant: "料理剪＋徒手剝皮"),
                            cutInstruction: LocalizedText(ja: "角を切って口元から一気に皮をむく", en: "Snip horn & peel skin from mouth", zhHans: "剪去头刺从嘴边整张剥皮", zhHant: "剪去頭刺從嘴邊整張剝皮"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【角トゲ注意】頭の上の硬いトゲで刺さないよう、必ず最初にキッチンバサミで切り落としてください。",
                            en: "HORN SPINE: Always snip off the sharp dorsal horn first with shears.",
                            zhHans: "【小心头刺】务必最先用厨房剪剪掉头顶坚硬的背刺。",
                            zhHant: "【小心頭刺】務必最先用料理剪剪掉頭頂堅硬的背刺。"
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-kawa-nabe",
                title: LocalizedText(ja: "旨味爆発！カワハギの肝溶かし鍋", en: "Rich Filefish & Liver Hot Pot", zhHans: "鲜美剥皮鱼鱼肝火锅", zhHant: "鮮美剝皮魚魚肝火鍋"),
                failureCase: LocalizedText(ja: "肝が潰れてしまった・身が崩れた", en: "Liver broke or meat tore", zhHans: "鱼肝弄破或鱼肉切散", zhHant: "魚肝弄破或魚肉切散"),
                summary: LocalizedText(ja: "潰れた肝は味噌やポン酢に溶かせば最高に濃厚なつけダレ＆鍋スープに！", en: "Whisk broken liver into ponzu or miso broth for an unforgettable umami dip!", zhHans: "弄破的鱼肝融进味噌汤或蘸料中，鲜香浓郁到极致！", zhHant: "弄破的魚肝融進味噌湯或沾醬中，鮮香濃郁到極致！"),
                ingredients: LocalizedText(ja: "カワハギ、肝、白菜、豆腐、昆布だし、ポン酢", en: "Filefish, liver, napa cabbage, tofu, kombu dashi, ponzu", zhHans: "剥皮鱼、鱼肝、白菜、豆腐、昆布高汤、柚子醋", zhHant: "剝皮魚、魚肝、白菜、豆腐、昆布高湯、柚子醋"),
                steps: LocalizedText(ja: "1. 昆布だしでカワハギと野菜を煮る\n2. 肝をポン酢に溶かしていただく", en: "1. Simmer fish & veggies in dashi\n2. Whisk liver into ponzu for dipping", zhHans: "1. 高汤煮鱼与蔬菜\n2. 鱼肝拌入柚子醋蘸食", zhHant: "1. 高湯煮魚與蔬菜\n2. 魚肝拌入柚子醋沾食"),
                iconName: "bowl.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .brownFlat, bodyShape: .flatDiamond, expectedAspectRatio: 1.6, rgbReference: [0.55, 0.50, 0.44])
    )

    // MARK: - 16. カサゴ / メバル（根魚）
    static let kasago = FishSpecies(
        id: "kasago",
        name: LocalizedText(ja: "カサゴ・メバル（根魚）", en: "Rockfish (Kasago / Mebaru)", zhHans: "石斑/笠子鱼（根鱼）", zhHant: "石狗公・黑鮶（根魚）"),
        subtitle: LocalizedText(
            ja: "煮付け・唐揚げの王様！トゲを安全に処理して絶品白身を楽しむ",
            en: "King of simmered & fried rockfish—safely trim spines first!",
            zhHans: "红烧与油炸极品！安全剪除尖刺享受雪白蒜瓣肉",
            zhHant: "紅燒與油炸極品！安全剪除尖刺享受雪白蒜瓣肉"
        ),
        difficulty: .medium,
        isBeginnerRecommended: false,
        isProOnly: true,
        seasonMonths: [12, 1, 2, 3, 4],
        themeHexColor: "#C8553D",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "ウロコと内臓を取ってすぐ煮付けや味噌汁にすれば、プリプリの白身と極上出汁が出ます。",
                en: "Scale and gut cleanly—makes incredible simmered dishes and rich miso soup.",
                zhHans: "去鳞去内脏后红烧或煮味噌汤，鱼肉弹嫩汤鲜。",
                zhHant: "去鱗去內臟後紅燒或煮味噌湯，魚肉彈嫩湯鮮。"
            ),
            rawEatingNote: LocalizedText(
                ja: "背ビレ・腹ビレ・エラに非常に鋭いトゲがあります。作業の最初に必ずキッチンバサミでヒレのトゲ先を切り落としてください。",
                en: "Dorsal fins and gill covers have sharp spines—always snip them off first with shears!",
                zhHans: "背鳍与鳃盖有尖锐硬刺，操作前务必先用厨房剪剪掉！",
                zhHant: "背鰭與鰓蓋有尖銳硬刺，操作前務必先用料理剪剪掉！"
            ),
            bloodlineHandling: LocalizedText(
                ja: "腹を開いたら背骨沿いの血合いを歯ブラシや指で洗い流し、煮る前に熱湯で霜降りします。",
                en: "Scrub bloodline along the spine and blanch briefly before simmering.",
                zhHans: "洗净脊椎血合，红烧前沸水淋烫去腥。",
                zhHant: "洗淨脊椎血合，紅燒前沸水淋燙去腥。"
            ),
            freshnessCheck: LocalizedText(
                ja: "目が澄んで飛び出すように張りがあり、体表の赤や黒褐色が鮮やかなものが新鮮です。",
                en: "Clear, bright eyes and vivid skin coloration.",
                zhHans: "眼球清澈饱满、体色鲜亮者新鲜。",
                zhHant: "眼球清澈飽滿、體色鮮亮者新鮮。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "kasago-simmered",
                dishCategory: .simmered,
                routeTitle: LocalizedText(ja: "煮付け・唐揚げ（トゲ安全カット）", en: "Simmered / Fried (Safe Spine Trim)", zhHans: "红烧・油炸（安全剪刺预处理）", zhHant: "紅燒・油炸（安全剪刺前處理）"),
                estimatedMinutes: 8,
                steps: [
                    FilletingStep(
                        id: "kasago-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ヒレのトゲをキッチンバサミで全カット", en: "Snip All Sharp Fin Spines First", zhHans: "先用厨房剪剪净所有鱼鳍尖刺", zhHant: "先用料理剪剪淨所有魚鰭尖刺"),
                        beginnerInstruction: LocalizedText(
                            ja: "まずは安全第一！背ビレ・腹ビレ・尻ビレの鋭いトゲ先をキッチンバサミで切り落とします。その後ウロコを落とし、腹を開いて内臓とエラを取り洗います。",
                            en: "Safety first! Use kitchen shears to trim dorsal, pelvic, and anal fin spines. Then scale, open belly, remove gills & guts, and rinse.",
                            zhHans: "安全第一！先用厨房剪剪掉背鳍、腹鳍与臀鳍尖刺，再刮鳞剖腹去鳃去内脏洗净。",
                            zhHant: "安全第一！先用料理剪剪掉背鰭、腹鰭與臀鰭尖刺，再刮鱗剖腹去鰓去內臟洗淨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "トゲを落としてからウロコ・エラ・内臓を取り、身の厚い部分に飾り包丁を入れます。",
                            en: "Trim spines, scale, remove gills/guts, and score the thick body.",
                            zhHans: "剪刺刮鳞去鳃去内脏，鱼身划花刀。",
                            zhHant: "剪刺刮鱗去鰓去內臟，魚身劃花刀。"
                        ),
                        tip: LocalizedText(
                            ja: "頭と骨から極上の出汁が出るので、頭付きのまま煮付けや味噌汁にするのが一番美味しいです！",
                            en: "Cook whole with the head on—it releases unbelievable umami into the broth!",
                            zhHans: "带头整条红烧或煮汤，鲜味翻倍！",
                            zhHant: "帶頭整條紅燒或煮湯，鮮味翻倍！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "最初にハサミでトゲ切り", en: "Trim Spines First", zhHans: "先剪鱼刺再刮鳞", zhHant: "先剪魚刺再刮鱗"),
                            cutInstruction: LocalizedText(ja: "背ビレのトゲを切り落としてからウロコ取り", en: "Snip dorsal spines before scaling", zhHans: "剪去背鳍尖刺后再刮鳞", zhHant: "剪去背鰭尖刺後再刮鱗"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【刺傷注意】カサゴの背ビレとエラのトゲは非常に鋭いため、必ず最初にキッチンバサミで切ってください。",
                            en: "SHARP SPINES: Trim dorsal fins with kitchen shears before touching with bare hands.",
                            zhHans: "【防刺伤】背鳍与鳃盖尖刺锋利，务必最先剪除。",
                            zhHant: "【防刺傷】背鰭與鰓蓋尖刺鋒利，務必最先剪除。"
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-kasago-miso",
                title: LocalizedText(ja: "漁師風カサゴの豪快みそ汁", en: "Fisherman's Rich Rockfish Miso Soup", zhHans: "渔夫风味石斑鲜鱼味噌汤", zhHant: "漁夫風味石狗公鮮魚味噌湯"),
                failureCase: LocalizedText(ja: "身が崩れた・煮付けに失敗した", en: "Fell apart during cooking", zhHans: "红烧散碎", zhHant: "紅燒散碎"),
                summary: LocalizedText(ja: "ぶつ切りにして出汁と味噌で煮込めば、骨の髄まで旨味たっぷりの絶品汁物に！", en: "Simmer chunks in dashi & miso—rockfish bones make the richest soup!", zhHans: "切块煮味噌汤，汤鲜味浓！", zhHant: "切塊煮味噌湯，湯鮮味濃！"),
                ingredients: LocalizedText(ja: "カサゴ、水600ml、酒大さじ2、味噌大さじ2〜3、長ネギ", en: "Rockfish, 600ml water, 2 tbsp sake, 2–3 tbsp miso, scallions", zhHans: "鱼肉与骨、水600ml、料酒2大勺、味噌2-3大勺、葱花", zhHant: "魚肉與骨、水600ml、米酒2大匙、味噌2-3大匙、蔥花"),
                steps: LocalizedText(ja: "1. 熱湯で霜降りしたカサゴを水と酒で煮る\n2. アクを取って味噌を溶きネギを散らす", en: "1. Simmer blanched fish in water & sake\n2. Skim foam, whisk in miso & scallions", zhHans: "1. 焯水后加水与料酒煮沸\n2. 撇沫融化味噌撒葱花", zhHant: "1. 汆燙後加水與米酒煮沸\n2. 撇沫融化味噌撒蔥花"),
                iconName: "bowl.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .pinkRed, bodyShape: .tallRound, expectedAspectRatio: 2.3, rgbReference: [0.75, 0.34, 0.25])
    )

    // MARK: - 17. マダコ（真蛸）
    static let madako = FishSpecies(
        id: "madako",
        name: LocalizedText(ja: "マダコ（生タコ・茹でタコ）", en: "Common Octopus (Madako)", zhHans: "真章鱼（八爪鱼）", zhHant: "真章魚（八爪魚）"),
        subtitle: LocalizedText(
            ja: "生タコの塩もみヌメリ取り・カラストンビ除去・プリプリ茹で時間タイマー付き",
            en: "Salt-scrub slime removal, beak removal & built-in 3-min boiling timer",
            zhHans: "生章鱼盐搓去黏液、去眼去嘴与3分钟弹牙水煮计时器",
            zhHant: "生章魚鹽搓去黏液、去眼去嘴與3分鐘彈牙水煮計時器"
        ),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [6, 7, 8, 12, 1],
        themeHexColor: "#9B2226",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "生タコは吸盤の奥に砂やヌメリが残りやすいため、たっぷりの粗塩でしっかりもみ洗いするのがポイントです。",
                en: "Scrub thoroughly with coarse salt to remove slime and grit inside suction cups.",
                zhHans: "吸盘缝隙易藏沙与黏液，用粗盐充分揉搓洗净是关键。",
                zhHant: "吸盤縫隙易藏沙與黏液，用粗鹽充分揉搓洗淨是關鍵。"
            ),
            rawEatingNote: LocalizedText(
                ja: "生食（活ダコ刺身）以外は、沸騰した湯でサッと2〜3分茹でるとプリプリで安全に美味しく食べられます。",
                en: "Boil for 2–3 minutes for tender, safe, and snappy texture.",
                zhHans: "沸水煮2-3分钟即可安全享用弹牙口感。",
                zhHant: "沸水煮2-3分鐘即可安全享用彈牙口感。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "頭（胴）を裏返して内臓と墨袋を外し、足の中心にある硬い口（カラストンビ）を押し出します。",
                en: "Turn the head inside out to remove guts, and pop out the hard beak at the center of the legs.",
                zhHans: "翻开头囊去除内脏墨囊，挤出触须正中的硬嘴。",
                zhHant: "翻開頭囊去除內臟墨囊，擠出觸鬚正中的硬嘴。"
            ),
            freshnessCheck: LocalizedText(
                ja: "吸盤がぷっくりと立ち上がり、身に弾力があるものが新鮮です。",
                en: "Firm, plump suction cups and springy skin.",
                zhHans: "吸盘饱满有弹性者新鲜。",
                zhHant: "吸盤飽滿有彈性者新鮮。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "madako-boil",
                dishCategory: .prepSpecial,
                routeTitle: LocalizedText(ja: "塩もみヌメリ取り＆プリプリ茹で", en: "Salt-Scrub & Tender 3-Min Boil", zhHans: "盐搓去黏液与嫩煮3分钟", zhHant: "鹽搓去黏液與嫩煮3分鐘"),
                estimatedMinutes: 10,
                steps: [
                    FilletingStep(
                        id: "tako-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "粗塩でもみ洗いし、目と口を取り除く", en: "Salt-Scrub & Remove Eyes/Beak", zhHans: "粗盐揉搓洗净并去眼去嘴", zhHant: "粗鹽揉搓洗淨並去眼去嘴"),
                        beginnerInstruction: LocalizedText(
                            ja: "大さじ2の塩を振って泡が出るまで2分ほどしっかりもみ洗いし、流水で塩とヌメリを流します。キッチンバサミで目と、足の中央にある硬い口（カラストンビ）を取り除きます。",
                            en: "Scrub with 2 tbsp salt for 2 min until foamy, rinse clean, then snip out eyes and pop out the hard beak at the center of the legs.",
                            zhHans: "撒2大勺盐用力搓出白沫约2分钟，流水冲净后用剪刀剪去眼睛并挤出硬嘴。",
                            zhHant: "撒2大匙鹽用力搓出白沫約2分鐘，流水沖淨後用剪刀剪去眼睛並擠出硬嘴。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "内臓を外してから塩もみし、目・くちばしを取り除いて熱湯へ足先から入れます。",
                            en: "Clean guts, salt-scrub thoroughly, remove eyes/beak, and dip legs first into boiling water.",
                            zhHans: "去内脏盐搓洗净，去眼去嘴后从脚尖入沸水。",
                            zhHant: "去內臟鹽搓洗淨，去眼去嘴後從腳尖入沸水。"
                        ),
                        tip: LocalizedText(
                            ja: "茹で時間は3分が黄金ルール！茹ですぎると硬くなるのでタイマーを使いましょう。",
                            en: "3 minutes is the golden boiling time—use the built-in timer so it never gets rubbery!",
                            zhHans: "水煮3分钟是弹牙黄金时间，请配合计时器防止煮老！",
                            zhHant: "水煮3分鐘是彈牙黃金時間，請配合計時器防止煮老！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.squidPull),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "塩もみ＋茹で3分タイマー", en: "Salt-Scrub + 3-Min Boil", zhHans: "盐搓＋水煮3分钟", zhHant: "鹽搓＋水煮3分鐘"),
                            cutInstruction: LocalizedText(ja: "足先から熱湯に入れ3分茹でる", en: "Dip legs first & boil 3 min", zhHans: "脚尖先入沸水煮3分钟", zhHant: "腳尖先入沸水煮3分鐘"),
                            allowsKitchenShears: true
                        ),
                        timerSeconds: 180
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-tako-ajillo",
                title: LocalizedText(ja: "ぷりぷりタコのニンニクアヒージョ", en: "Garlic Olive Oil Octopus Ajillo", zhHans: "蒜香橄榄油焖章鱼", zhHant: "蒜香橄欖油燜章魚"),
                failureCase: LocalizedText(ja: "少し硬く茹ですぎた・形が崩れた", en: "Slightly overboiled or uneven pieces", zhHans: "煮得稍老或切块不齐", zhHant: "煮得稍老或切塊不齊"),
                summary: LocalizedText(ja: "オリーブオイルとニンニクで弱火でじっくり煮れば、驚くほど柔らかく仕上がります！", en: "Simmer gently in garlic olive oil to make it tender and aromatic!", zhHans: "小火橄榄油蒜香慢煮，口感立刻回嫩！", zhHant: "小火橄欖油蒜香慢煮，口感立刻回嫩！"),
                ingredients: LocalizedText(ja: "タコ、オリーブオイル100ml、ニンニク2片、鷹の爪、塩小さじ1/2", en: "Octopus, 100ml olive oil, 2 garlic cloves, chili, 1/2 tsp salt", zhHans: "章鱼、橄榄油100ml、蒜2瓣、干辣椒、盐半小勺", zhHant: "章魚、橄欖油100ml、蒜2瓣、乾辣椒、鹽半小匙"),
                steps: LocalizedText(ja: "1. 小鍋に全材料を入れて弱火で5〜8分煮る\n2. バゲットを添えて完成", en: "1. Simmer all ingredients on low heat 5–8 min\n2. Serve with crusty bread", zhHans: "1. 全部入锅小火慢煮5-8分钟\n2. 配法棍食用", zhHant: "1. 全部入鍋小火慢煮5-8分鐘\n2. 配法棍食用"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .pinkRed, bodyShape: .squidTube, expectedAspectRatio: 2.5, rgbReference: [0.68, 0.28, 0.30])
    )

    // MARK: - 18. 有頭エビ（赤エビ・ブラックタイガー）
    static let shrimp = FishSpecies(
        id: "shrimp",
        name: LocalizedText(ja: "エビ（ブラックタイガー・赤エビ）", en: "Prawns / Shrimp", zhHans: "鲜虾（黑虎虾・红虾）", zhHant: "鮮蝦（草蝦・天使紅蝦）"),
        subtitle: LocalizedText(
            ja: "つまようじで背ワタ取り＆エビフライが丸まらない「腹の筋切り」完全ガイド",
            en: "Toothpick deveining & belly-scoring trick so fried shrimp stay straight!",
            zhHans: "牙签去虾线＋炸虾不卷曲的“腹部断筋”绝招",
            zhHant: "牙籤去蝦線＋炸蝦不捲曲的「腹部斷筋」絕招"
        ),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
        themeHexColor: "#F48C06",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "背ワタを残すと砂っぽさや臭みの原因になるため、調理前に必ず抜きましょう。",
                en: "Always devein before cooking to remove grit and bitterness.",
                zhHans: "虾线易藏沙发腥，烹调前请务必挑出。",
                zhHant: "蝦線易藏沙發腥，烹調前請務必挑出。"
            ),
            rawEatingNote: LocalizedText(
                ja: "ブラックタイガー等は必ず加熱調理用です。赤エビ等で「刺身用」と表示されたもののみ生食できます。甲殻類アレルギーにもご注意ください。",
                en: "Cook black tiger shrimp thoroughly; only eat raw if labeled sashimi-grade. Watch for shellfish allergies.",
                zhHans: "普通鲜虾请彻底煮熟，仅限标注刺身级红虾可生食。注意甲壳类过敏。",
                zhHant: "一般鮮蝦請徹底煮熟，僅限標註生魚片級紅蝦可生食。注意甲殼類過敏。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "片栗粉大さじ1と塩小さじ1を揉み込んで水洗いすると、汚れと臭みが一掃されプリプリになります！",
                en: "Rub with 1 tbsp starch & 1 tsp salt then rinse—removes odor and boosts bounce!",
                zhHans: "加淀粉与盐抓洗再冲净，去腥且虾肉超Q弹！",
                zhHant: "加太白粉與鹽抓洗再沖淨，去腥且蝦肉超Q彈！"
            ),
            freshnessCheck: LocalizedText(
                ja: "殻に透明感とツヤがあり、頭と胴のつなぎ目が黒く変色していないものが新鮮です。",
                en: "Glossy translucent shells with no blackening around the head.",
                zhHans: "虾壳透亮有光泽、虾头连接处未发黑者新鲜。",
                zhHant: "蝦殼透亮有光澤、蝦頭連接處未發黑者新鮮。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "shrimp-prep",
                dishCategory: .prepSpecial,
                routeTitle: LocalizedText(ja: "殻むき・背ワタ取り・真っ直ぐ筋切り", en: "Peel, Devein & Straight-Cut Scoring", zhHans: "剥壳・挑虾线・腹部断筋", zhHant: "剝殼・挑蝦線・腹部斷筋"),
                estimatedMinutes: 6,
                steps: [
                    FilletingStep(
                        id: "shrimp-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "殻をむき、つまようじで背ワタを抜き取る", en: "Peel Shell & Devein with Toothpick", zhHans: "剥壳并用牙签挑出虾线", zhHant: "剝殼並用牙籤挑出蝦線"),
                        beginnerInstruction: LocalizedText(
                            ja: "尾の一節だけ残して殻をむきます。背中側から2〜3節目の間に竹串またはつまようじを刺し、黒い背ワタをそっと引き抜きます。尾の先の硬い剣先も切ると油ハネ防止！",
                            en: "Peel shell leaving the tail tip, insert a toothpick between the 2nd–3rd back segments to lift out the dark vein, and snip the sharp tail spike to stop oil splatter!",
                            zhHans: "留尾壳剥净虾壳，在背部第2-3节处插入牙签挑出黑虾线，剪去尾尖硬刺防炸油飞溅！",
                            zhHant: "留尾殼剝淨蝦殼，在背部第2-3節處插入牙籤挑出黑蝦線，剪去尾尖硬刺防炸油噴濺！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "殻をむき背中に浅く切れ目を入れて背ワタを取り、尾先を斜めに切り落として水を扱き出します。",
                            en: "Peel, shallow-slit back to devein, and trim tail tip to press out trapped water.",
                            zhHans: "剥壳开背去虾线，斜剪尾尖刮去水分。",
                            zhHant: "剝殼開背去蝦線，斜剪尾尖刮去水分。"
                        ),
                        tip: LocalizedText(
                            ja: "尾の先を少し切って水分をしごき出すと、エビフライを揚げるときに油が爆発しません！",
                            en: "Trimming & scraping the tail tip prevents dangerous oil splattering when frying!",
                            zhHans: "剪去尾尖并挤出水分，炸虾时绝不爆油！",
                            zhHant: "剪去尾尖並擠出水分，炸蝦時絕不爆油！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "つまようじ＋ハサミOK", en: "Toothpick + Shears OK", zhHans: "牙签＋剪刀即可", zhHant: "牙籤＋剪刀即可"),
                            cutInstruction: LocalizedText(ja: "背ワタを抜き、尾先を斜めカット", en: "Lift vein & snip tail tip", zhHans: "挑出虾线并剪去尾尖", zhHant: "挑出蝦線並剪去尾尖"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "shrimp-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "腹側に4ヶ所切り込みを入れて背を伸ばす", en: "Score Belly 4 Times & Press Straight", zhHans: "腹部划4刀并按压断筋", zhHant: "腹部劃4刀並按壓斷筋"),
                        beginnerInstruction: LocalizedText(
                            ja: "エビの腹側に斜めに4〜5ヶ所浅く切れ目を入れ、背中を上にして指で「プチプチ」と音がするまで軽く押し伸ばします。これで真っ直ぐなエビフライに！",
                            en: "Make 4–5 shallow cuts along the belly, flip back-up, and press down gently with fingers until you feel tiny snaps—now it fries perfectly straight!",
                            zhHans: "在虾腹斜划4-5刀，翻面朝上用手指轻按至听到轻微断筋声，炸出来笔直不弯曲！",
                            zhHant: "在蝦腹斜劃4-5刀，翻面朝上用手指輕按至聽到輕微斷筋聲，炸出來筆直不彎曲！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹側の節に斜め切り込みを入れ、まな板の上で押し伸ばして筋を断ちます。",
                            en: "Score belly joints diagonally and press flat on board to sever tendons.",
                            zhHans: "斜切腹节并按平断筋。",
                            zhHant: "斜切腹節並按平斷筋。"
                        ),
                        tip: LocalizedText(
                            ja: "押しすぎて身がちぎれないよう、人差し指の腹で優しく押すのがコツ。",
                            en: "Press gently with finger pads so you don't snap the shrimp in half.",
                            zhHans: "用指腹轻按即可，不要用力过猛压断。",
                            zhHant: "用指腹輕按即可，不要用力過猛壓斷。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.handOpen),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "腹に浅く 4ヶ所", en: "4 Shallow Belly Cuts", zhHans: "腹部浅划 4刀", zhHant: "腹部淺劃 4刀"),
                            cutInstruction: LocalizedText(ja: "腹に切れ目を入れて背中から押し伸ばす", en: "Score belly & press straight", zhHans: "腹切花刀并轻按拉直", zhHant: "腹切花刀並輕按拉直"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-shrimp-katsu",
                title: LocalizedText(ja: "ぷりぷり濃厚エビカツ＆エビマヨ", en: "Crispy Chopped Shrimp Cutlet", zhHans: "弹牙鲜虾饼 / 凤梨虾球", zhHant: "彈牙鮮蝦餅 / 鳳梨蝦球"),
                failureCase: LocalizedText(ja: "筋切りでエビがちぎれてしまった", en: "Shrimp snapped while straightening", zhHans: "断筋时把虾压断了", zhHant: "斷筋時把蝦壓斷了"),
                summary: LocalizedText(ja: "ちぎれたエビは粗く刻んで片栗粉・マヨネーズと混ぜて揚げれば絶品エビカツに！", en: "Roughly chop broken shrimp with starch & mayo to fry juicy shrimp patties!", zhHans: "断掉的虾切粗粒拌淀粉蛋黄酱炸成鲜虾饼，孩子超爱！", zhHant: "斷掉的蝦切粗粒拌太白粉美乃滋炸成鮮蝦餅，超受歡迎！"),
                ingredients: LocalizedText(ja: "エビ、はんぺん（または片栗粉大さじ1）、マヨネーズ大さじ1、塩コショウ、パン粉", en: "Shrimp, 1 tbsp starch, 1 tbsp mayo, salt & pepper, panko", zhHans: "鲜虾、淀粉1大勺、蛋黄酱1大勺、盐胡椒、面包糠", zhHant: "鮮蝦、太白粉1大匙、美乃滋1大匙、鹽胡椒、麵包粉"),
                steps: LocalizedText(ja: "1. エビを粗く刻んで調味料と混ぜ丸める\n2. パン粉をつけてカリッと揚げ焼き", en: "1. Chop shrimp, mix & shape patties\n2. Coat in panko and pan-fry crisp", zhHans: "1. 虾肉切粗粒拌匀整形\n2. 裹面包糠煎至金黄", zhHant: "1. 蝦肉切粗粒拌勻整形\n2. 裹麵包粉煎至金黃"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .silverOrangeFlesh, bodyShape: .slenderLong, expectedAspectRatio: 3.3, rgbReference: [0.90, 0.52, 0.25])
    )
}
