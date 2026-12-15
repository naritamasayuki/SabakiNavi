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
                additionalDishCategories: [.fry, .simmered, .kanroniNanban],
                routeTitle: LocalizedText(ja: "筒切り（塩焼き・竜田揚げ・天ぷら・煮付け）", en: "Segment Cuts (Grill / Fried / Tempura / Simmer)", zhHans: "切段（盐烤・炸块・天妇罗・红烧）", zhHant: "切段（鹽烤・炸塊・天婦羅・紅燒）"),
                estimatedMinutes: 5,
                steps: [
                    FilletingStep(
                        id: "tachi-slime",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ウロコ不要！表面のヌメリを優しく洗い流す", en: "No Scales! Gently Wash Off Surface Slime", zhHans: "免刮鳞！轻柔洗净表面黏液", zhHant: "免刮鱗！輕柔洗淨表面黏液"),
                        beginnerInstruction: LocalizedText(
                            ja: "タチウオはウロコがない魚です。キッチンペーパーか手で、銀色の皮を剥がさないよう優しく撫でながら流水でヌメリだけを洗い流します。",
                            en: "Hairtail has no scales. Gently stroke under cold running water with your hand or paper towel to wash off slime without rubbing off the shiny silver layer.",
                            zhHans: "白带鱼没有鱼鳞，在流水下用手或厨房纸轻拂洗去表面黏液，注意保留银色鱼皮。",
                            zhHant: "白帶魚沒有魚鱗，在流水下用手或廚房紙輕拂洗去表面黏液，注意保留銀色魚皮。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "銀皮のグアニン層を傷つけないよう、包丁の背で軽く撫でてヌメリを除きます。",
                            en: "Lightly glide the knife spine to remove slime while preserving silver skin.",
                            zhHans: "用刀背轻刮去黏液，保护银亮鱼皮。",
                            zhHant: "用刀背輕刮去黏液，保護銀亮魚皮。"
                        ),
                        tip: LocalizedText(
                            ja: "ウロコ取りが不要で飛び散りゼロ！銀色の皮は旨味があるので落とさず残しましょう。",
                            en: "Zero scale mess! Leave the shiny silver skin intact—it packs great flavor.",
                            zhHans: "完全不用刮鳞，银皮鲜香请务必保留！",
                            zhHant: "完全不用刮鱗，銀皮鮮香請務必保留！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "ウロコ不要・優しく洗う", en: "No Scaling • Gentle Wash", zhHans: "免刮鳞・轻柔洗净", zhHant: "免刮鱗・輕柔洗淨"),
                            cutInstruction: LocalizedText(ja: "銀皮を傷つけずヌメリを流す", en: "Rinse slime preserving silver skin", zhHans: "洗去黏液保留银皮", zhHant: "洗去黏液保留銀皮"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【歯に注意】丸魚の場合、口の歯がカミソリのように鋭いため頭を持つときは胴側を持ってください。",
                            en: "SHARP TEETH: Never touch near the mouth—hold further back on the body.",
                            zhHans: "【小心利齿】带鱼牙齿锋利，操作时请握住鱼身中段。",
                            zhHant: "【小心利齒】白帶魚牙齒鋒利，操作時請握住魚身中段。"
                        )
                    ),
                    FilletingStep(
                        id: "tachi-1",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭を切り落とし、腹を裂いて内臓と血合いを洗う", en: "Remove Head, Open Belly & Clean Bloodline", zhHans: "去头剖腹洗净内脏与血合", zhHant: "去頭剖腹洗淨內臟與血合"),
                        beginnerInstruction: LocalizedText(
                            ja: "胸ビレの後ろに包丁を垂直（90°）に入れて頭を落とし、キッチンバサミで腹を肛門まで切って内臓をかき出します。中骨の血合いを流水で洗います。",
                            en: "Slice head off at 90° behind pectoral fin, open belly to vent with shears, pull out guts, and rinse spine bloodline clean under cold water.",
                            zhHans: "在胸鳍后垂直90°切去鱼头，用厨房剪剪开鱼腹至肛门掏净内脏并冲净血合。",
                            zhHant: "在胸鰭後垂直90°切去魚頭，用料理剪剪開魚腹至肛門掏淨內臟並衝淨血合。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "頭を落として腹を開き、腹腔の黒い膜と血合いを綺麗に洗い流します。",
                            en: "Detach head, open belly, and wash dark membrane and bloodline clean.",
                            zhHans: "去头剖腹，洗净腹内黑膜与血污。",
                            zhHant: "去頭剖腹，洗淨腹內黑膜與血污。"
                        ),
                        tip: LocalizedText(
                            ja: "尻尾の細い先端（食べる身がない部分）もこのタイミングで切り落とすと調理しやすいです。",
                            en: "Snip off the paper-thin tail tip right now so it fits neatly in your pan!",
                            zhHans: "此时顺便剪掉最细的鱼尾尖端，下锅更方便！",
                            zhHant: "此時順便剪掉最細的魚尾尖端，下鍋更方便！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "垂直 90° / ハサミOK", en: "90° Vertical / Shears OK", zhHans: "垂直 90° / 可用剪刀", zhHant: "垂直 90° / 可用剪刀"),
                            cutInstruction: LocalizedText(ja: "頭を落とし腹を開いて洗う", en: "Cut head, open belly & rinse", zhHans: "去头剖腹并洗净", zhHant: "去頭剖腹並洗淨"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "tachi-cut",
                        stepNumber: 3,
                        title: LocalizedText(ja: "食べやすい7〜8cm幅に筒切りにする", en: "Cut Into 7–8cm Crosswise Segments", zhHans: "切成7–8cm适口鱼段", zhHant: "切成7–8cm適口魚段"),
                        beginnerInstruction: LocalizedText(
                            ja: "まな板にタチウオを横長に置き、包丁を垂直（90°）に当てて7〜8cm幅の筒切りにします。中骨は柔らかいので刃元でスッと切れます。",
                            en: "Lay hairtail horizontally on the board and slice straight down at 90° into 7–8 cm segments—the center spine is soft and cuts easily.",
                            zhHans: "将带鱼横放在砧板上，刀身垂直90°切成7-8cm长的鱼段，中间鱼骨较软很好切断。",
                            zhHant: "將白帶魚橫放在砧板上，刀身垂直90°切成7-8cm長的魚段，中間魚骨較軟很好切斷。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "盛り付けやフライパンに合わせて均等な幅（7〜8cm）で筒切りにします。",
                            en: "Portion evenly into 7–8 cm segments suited to your pan.",
                            zhHans: "按锅具大小均匀切成7-8cm段。",
                            zhHant: "按鍋具大小均勻切成7-8cm段。"
                        ),
                        tip: LocalizedText(
                            ja: "背ビレ沿いの小骨は焼き上がったあとに菜箸でスッと一列に引き抜けます！",
                            en: "After grilling, the dorsal fin bones slide out cleanly in one neat strip!",
                            zhHans: "煎熟后背鳍小刺可用筷子整条轻松抽掉！",
                            zhHant: "煎熟後背鰭小刺可用筷子整條輕鬆抽掉！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "垂直 90°（7〜8cm幅）", en: "90° Cut (7–8cm)", zhHans: "垂直 90°（7–8cm段）", zhHant: "垂直 90°（7–8cm段）"),
                            cutInstruction: LocalizedText(ja: "均等な幅で筒切りにする", en: "Slice into even 7–8 cm segments", zhHans: "均匀切成7-8cm鱼段", zhHant: "均勻切成7-8cm魚段"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "tachi-score",
                        stepNumber: 4,
                        title: LocalizedText(ja: "両面に格子状（×）の浅い飾り包丁を入れる", en: "Score Shallow Crisscross Cuts on Both Sides", zhHans: "两面浅划菱形花刀", zhHant: "兩面淺劃菱形花刀"),
                        beginnerInstruction: LocalizedText(
                            ja: "切り分けたタチウオの両面に、包丁を軽く当てて深さ2〜3mmの斜め格子状の切れ目を入れます。全体に塩を振って10分置き、水気を拭けば焼くだけ！",
                            en: "Make shallow 2–3 mm crisscross scoring cuts on both sides of each piece, lightly salt for 10 min, blot dry, and pan-sear or grill!",
                            zhHans: "在鱼段两面轻划深2-3mm的菱形花刀，薄撒盐静置10分钟吸干水分即可香煎！",
                            zhHant: "在魚段兩面輕劃深2-3mm的菱形花刀，薄撒鹽靜置10分鐘吸乾水分即可香煎！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "皮目に浅く飾り包丁を入れ、焼き縮みを防ぎつつ火通りと味染みを良くします。",
                            en: "Score shallow diagonal lines on skin to prevent curling and speed cooking.",
                            zhHans: "鱼皮浅划花刀防卷曲并更易入味。",
                            zhHant: "魚皮淺劃花刀防捲曲並更易入味。"
                        ),
                        tip: LocalizedText(
                            ja: "焼く直前に小麦粉を薄くまぶすと、皮がパリッと香ばしく身はふっくら仕上がります。",
                            en: "Dust lightly with flour right before pan-frying for crisp skin and fluffy white meat!",
                            zhHans: "煎前拍一层薄面粉，外皮金黄酥脆、鱼肉绵软鲜甜！",
                            zhHant: "煎前拍一層薄麵粉，外皮金黃酥脆、魚肉綿軟鮮甜！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "浅く2〜3mm（格子状）", en: "Shallow 2–3mm Grid", zhHans: "浅划2–3mm（菱形）", zhHant: "淺劃2–3mm（菱形）"),
                            cutInstruction: LocalizedText(ja: "両面に浅い切れ目を入れて塩を振る", en: "Score shallow grid & salt lightly", zhHans: "两面浅划花刀并撒薄盐", zhHant: "兩面淺劃花刀並撒薄鹽"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "tachiuo-sashimi",
                dishCategory: .sashimi,
                routeTitle: LocalizedText(ja: "お刺身（三枚おろし・炙り刺身）", en: "Sashimi & Seared Aburi (3-Piece Fillet)", zhHans: "刺身・炙烤刺身（三片切）", zhHant: "生魚片・炙燒生魚片（三片切）"),
                estimatedMinutes: 12,
                steps: [
                    FilletingStep(
                        id: "tachi-sashimi-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "頭を落とし、内臓と腹の血合いを洗う", en: "Remove Head, Guts & Rinse Cavity", zhHans: "去头去内脏并洗净腹腔血合", zhHant: "去頭去內臟並洗淨腹腔血合"),
                        beginnerInstruction: LocalizedText(
                            ja: "新鮮なタチウオの頭を胸ビレの後ろで切り落とし、腹を裂いて内臓と中骨の血合いを流水で綺麗に洗い流し、水気を拭き取ります。",
                            en: "Cut head off behind pectoral fin on sashimi-grade hairtail, open belly to remove guts, rinse spine bloodline thoroughly, and pat completely dry.",
                            zhHans: "选用新鲜白带鱼去头剖腹掏净内脏，冲净血合并用厨房纸彻底擦干。",
                            zhHant: "選用新鮮白帶魚去頭剖腹掏淨內臟，衝淨血並用廚房紙徹底擦乾。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "頭を落として腹を清潔に洗い、水気を完全に拭き取って三枚おろしの準備をします。",
                            en: "Remove head, wash cavity cleanly, and pat bone-dry before 3-piece filleting.",
                            zhHans: "去头洗净腹腔并彻底擦干准备三片切。",
                            zhHant: "去頭洗淨腹腔並徹底擦乾準備三片切。"
                        ),
                        tip: LocalizedText(
                            ja: "お刺身用は銀色の皮を残して炙り（焼き霜造り）にすると、皮目の香ばしさと身の甘みが最高です！",
                            en: "Leave the silver skin on for aburi (seared sashimi)—it adds rich aroma and sweetness!",
                            zhHans: "刺身保留银皮微炙（炙烤刺身），鱼皮焦香、鱼肉鲜甜无比！",
                            zhHant: "生魚片保留銀皮微炙（炙燒生魚片），魚皮焦香、魚肉鮮甜無比！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "頭・内臓取り＆水気拭き", en: "Head/Gut + Pat Dry", zhHans: "去头去内脏并擦干", zhHant: "去頭去內臟並擦乾"),
                            cutInstruction: LocalizedText(ja: "血合いを洗い水気を完全に拭く", en: "Rinse bloodline & pat dry", zhHans: "洗净血合并彻底擦干", zhHant: "洗淨血合併徹底擦乾"),
                            allowsKitchenShears: false
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【アニサキス注意】刺身にする場合は鮮度の良いものを選び、内臓を早く取り除いて身の表面を目視確認してください。",
                            en: "RAW FISH SAFETY: Use fresh sashimi-grade hairtail, gut promptly, and visually inspect fillets.",
                            zhHans: "【生食注意】请选用鲜度高的白带鱼，尽快去内脏并目视检查鱼肉。",
                            zhHant: "【生食注意】請選用鮮度高的白帶魚，盡快去內臟並目視檢查魚肉。"
                        )
                    ),
                    FilletingStep(
                        id: "tachi-sashimi-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "背ビレの付け根に沿って三枚におろす", en: "3-Piece Fillet Along Dorsal Fin Spine", zhHans: "沿背鳍骨下刀三片切", zhHant: "沿背鰭骨下刀三片切"),
                        beginnerInstruction: LocalizedText(
                            ja: "背ビレのすぐ脇に浅く切り込みを入れてから、中骨に沿って包丁を水平に滑らせ、背側と腹側から順番に身を切り離して三枚におろします。",
                            en: "Score lightly along the dorsal fin base first, then glide your knife flat along the center spine from dorsal and belly sides to lift off clean fillets.",
                            zhHans: "先沿背鳍旁浅划一刀，再刀身平贴主骨从背腹两侧推进片下鱼肉。",
                            zhHant: "先沿背鰭旁淺劃一刀，再刀身平貼主骨從背腹兩側推進片下魚肉。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背ビレ沿いに包丁を立ててガイドを入れ、骨に刃を当てながら三枚におろします。",
                            en: "Guide along the dorsal fin bones and fillet cleanly along the spine.",
                            zhHans: "沿背鳍骨划开引导线后贴骨片下鱼肉。",
                            zhHant: "沿背鰭骨劃開引導線後貼骨片下魚肉。"
                        ),
                        tip: LocalizedText(
                            ja: "タチウオは体が細長いので、半分の長さに切ってから三枚におろすと初心者でもとても扱いやすいです！",
                            en: "Halving the long body first makes 3-piece filleting much easier for beginners!",
                            zhHans: "带鱼较长，先切半再三片切更容易操作！",
                            zhHant: "白帶魚較長，先切半再三片切更容易操作！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "背ビレ脇→中骨へ水平", en: "Dorsal Guide → Flat Cut", zhHans: "背鳍旁引导→平贴片下", zhHant: "背鰭旁引導→平貼片下"),
                            cutInstruction: LocalizedText(ja: "中骨に沿って三枚におろす", en: "Fillet cleanly along spine", zhHans: "沿主骨片成三片", zhHant: "沿主骨片成三片"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "tachi-sashimi-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "腹骨をすき、細切り・そぎ切りのお刺身に", en: "Trim Belly Ribs & Slice Thin Sashimi", zhHans: "片去腹骨并切成刺身薄片", zhHant: "片去腹骨並切成生魚片薄片"),
                        beginnerInstruction: LocalizedText(
                            ja: "薄く腹骨をすき取り、銀色の皮目に軽く切り込みを入れて（または炙って）、食べやすいそぎ切りや細切りにしたらタチウオお刺身の完成！",
                            en: "Thinly shave off the belly ribs, lightly score (or torch-sear) the silver skin, and slice into bite-size bias cuts or thin strips!",
                            zhHans: "薄片去腹骨，在银皮表面浅划斜纹（或微炙），斜切成适口刺身即成！",
                            zhHant: "薄片去腹骨，在銀皮表面淺劃斜紋（或微炙），斜切成適口生魚片即成！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨・縁側小骨を整え、皮目に細かな切れ目を入れてそぎ切りにします。",
                            en: "Trim belly ribs, score skin lightly for tenderness, and slice on a bias.",
                            zhHans: "修净腹骨并在鱼皮轻划花刀后斜切刺身。",
                            zhHant: "修淨腹骨並在魚皮輕劃花刀後斜切生魚片。"
                        ),
                        tip: LocalizedText(
                            ja: "銀色の皮は少し噛み切りにくいので、5mm間隔で細かい隠し包丁を入れると口当たりが抜群になります。",
                            en: "Scoring the silver skin every 5 mm makes every bite tender and easy to chew!",
                            zhHans: "在银皮每隔5mm浅划隐刀，入口更嫩滑好嚼！",
                            zhHant: "在銀皮每隔5mm淺劃隱刀，入口更嫩滑好嚼！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "腹骨すき＋そぎ切り", en: "Trim Ribs + Bias Slice", zhHans: "去腹骨＋斜切刺身", zhHant: "去腹骨＋斜切生魚片"),
                            cutInstruction: LocalizedText(ja: "隠し包丁を入れてお刺身に切る", en: "Score skin & slice bias sashimi", zhHans: "划隐刀后斜切刺身", zhHant: "劃隱刀後斜切生魚片"),
                            allowsKitchenShears: false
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
        isProOnly: false,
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
                dishCategory: .simmered,
                additionalDishCategories: [.hotpot, .fry, .sashimi],
                routeTitle: LocalizedText(ja: "手むき皮剥ぎ＆煮付け・鍋・唐揚げ用", en: "Hand-Peel Skin & Prep for Simmer/Hot Pot/Fry", zhHans: "徒手剥皮与红烧・火锅・炸块处理", zhHant: "徒手剝皮與紅燒・火鍋・炸塊處理"),
                estimatedMinutes: 6,
                steps: [
                    FilletingStep(
                        id: "kawa-head",
                        stepNumber: 1,
                        title: LocalizedText(ja: "角を切り、頭を外して「肝」を取り出す", en: "Snip Horn, Detach Head & Save Liver", zhHans: "剪角去头并小心取出鱼肝", zhHant: "剪角去頭並小心取出魚肝"),
                        beginnerInstruction: LocalizedText(
                            ja: "最初に頭の上の硬い角（トゲ）をキッチンバサミで切り落とします。次に頭と胴の境目（背骨側）に包丁で浅く切れ目を入れ、頭を折るように手前に引いて外し、中から出たピンク色の大きな「肝」を潰さないよう指で優しく取り分けます。",
                            en: "First snip off the hard horn spine on top of the head with shears. Make a shallow cut behind the head bone, snap/pull the head forward to open, and gently lift out the pink liver intact.",
                            zhHans: "先用剪刀剪掉头顶硬刺，在头后方脊椎处浅切一刀向前折下鱼头，用手指轻柔捧出完整粉红鱼肝。",
                            zhHant: "先用料理剪剪掉頭頂硬刺，在頭後方脊椎處淺切一刀向前折下魚頭，用手指輕柔捧出完整粉紅魚肝。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "角を落としてから頭を外し、肝を傷つけないよう取り出して緑色の苦玉（胆嚢）を慎重に外します。",
                            en: "Remove horn, detach head carefully without breaking the liver, and pinch off the green gallbladder.",
                            zhHans: "剪掉硬刺后去头护肝，剔除绿色苦胆。",
                            zhHant: "剪掉硬刺後去頭護肝，剔除綠色苦膽。"
                        ),
                        tip: LocalizedText(
                            ja: "緑色の小さな「苦玉（胆嚢）」が肝についているので、潰さないよう指でそっとつまんで外しましょう！",
                            en: "Pinch off the tiny green gallbladder attached to the liver gently so it doesn't burst!",
                            zhHans: "鱼肝旁有个小绿苦胆，轻摘去除勿弄破！",
                            zhHant: "魚肝旁有個小綠苦膽，輕摘去除勿弄破！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "肝を潰さず優しく引く", en: "Pull Gently Save Liver", zhHans: "轻拉护肝勿弄破", zhHant: "輕拉護肝勿弄破"),
                            cutInstruction: LocalizedText(ja: "角を切り、頭を外して肝を取り出す", en: "Snip horn, snap head & save liver", zhHans: "剪角去头并取出鱼肝", zhHant: "剪角去頭並取出魚肝"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【角トゲ注意】頭の上の硬いトゲで刺さないよう、必ず最初にキッチンバサミで切り落としてください。",
                            en: "HORN SPINE: Always snip off the sharp dorsal horn first with shears.",
                            zhHans: "【小心头刺】务必最先用厨房剪剪掉头顶坚硬的背刺。",
                            zhHant: "【小心頭刺】務必最先用料理剪剪掉頭頂堅硬的背刺。"
                        )
                    ),
                    FilletingStep(
                        id: "kawa-gut",
                        stepNumber: 2,
                        title: LocalizedText(ja: "残った内臓・腹膜・血合いを洗い流す", en: "Rinse Remaining Guts, Membrane & Bloodline", zhHans: "冲净余留内脏、腹膜与血合", zhHant: "沖淨餘留內臟、腹膜與血合"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹腔に残った内臓や薄い腹膜、中骨沿いの血合いを流水で丁寧に洗い流し、キッチンペーパーで水気をしっかり拭き取ります。",
                            en: "Rinse away any remaining guts, thin belly membrane, and spine bloodline under cold water, then pat completely dry with paper towels.",
                            zhHans: "用流水洗净腹腔余留内脏、腹膜与血合，再用厨房纸彻底擦干水分。",
                            zhHant: "用流水洗淨腹腔餘留內臟、腹膜與血合，再用廚房紙徹底擦乾水分。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹の内側の薄い膜と血合いを洗い落とし、表面の水分を拭き取ります。",
                            en: "Wash out belly membrane & bloodline, and blot dry.",
                            zhHans: "洗净腹膜血污并擦干。",
                            zhHant: "洗淨腹膜血污並擦乾。"
                        ),
                        tip: LocalizedText(
                            ja: "取り出した肝も塩水でサッと洗い、キッチンペーパーで水気を拭いておくと煮付けや肝醤油に使えます！",
                            en: "Briefly rinse the saved liver in salted water and pat dry—ready to simmer or whisk into soy!",
                            zhHans: "鱼肝用淡盐水轻洗擦干，煮鱼或调肝酱油都绝美！",
                            zhHant: "魚肝用淡鹽水輕洗擦乾，煮魚或調肝醬油都絕美！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "流水洗い＋水気拭き", en: "Cold Rinse + Pat Dry", zhHans: "流水洗净＋擦干", zhHant: "流水洗淨＋擦乾"),
                            cutInstruction: LocalizedText(ja: "腹の血合いと膜を洗い水気を拭く", en: "Rinse belly & pat dry", zhHans: "洗净腹腔并擦干", zhHant: "洗淨腹腔並擦乾"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "kawa-1",
                        stepNumber: 3,
                        title: LocalizedText(ja: "頭側の切り口から全身の皮を一気に手でむく", en: "Peel Entire Skin by Hand from Head Edge", zhHans: "从头部切口徒手整张剥皮", zhHant: "從頭部切口徒手整張剝皮"),
                        beginnerInstruction: LocalizedText(
                            ja: "頭を外した切り口の縁（または背中側）を指でつまみ、尾に向かって一気に引っ張ります。厚くて丈夫な皮が驚くほどペリッと全身からむけます！",
                            en: "Pinch the edge of the tough skin near the neck cut and pull steadily toward the tail—the entire thick skin peels off cleanly in one piece!",
                            zhHans: "捏住头部切口边缘或背侧鱼皮，向鱼尾方向一气撕下，整张厚鱼皮会轻松完整剥离！",
                            zhHant: "捏住頭部切口邊緣或背側魚皮，向魚尾方向一氣撕下，整張厚魚皮會輕鬆完整剝離！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "首元や口元の皮を引き剥がして両面の厚い皮を綺麗にむきます。",
                            en: "Peel the tough skin cleanly off both sides from the neck opening.",
                            zhHans: "从颈口撕下两面厚鱼皮。",
                            zhHant: "從頸口撕下兩面厚魚皮。"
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
                            angleLabel: LocalizedText(ja: "指でつまんで手むき", en: "Pinch & Hand Peel", zhHans: "徒手整张剥皮", zhHant: "徒手整張剝皮"),
                            cutInstruction: LocalizedText(ja: "切り口から尾に向かって一気に皮をむく", en: "Peel skin from cut toward tail", zhHans: "从切口向尾整张剥皮", zhHant: "從切口向尾整張剝皮"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "kawa-cut",
                        stepNumber: 4,
                        title: LocalizedText(ja: "ヒレを切り、煮付け用切り分け・三枚おろし", en: "Trim Fins & Portion or 3-Piece Fillet", zhHans: "修剪鱼鳍并切段或三片切", zhHant: "修剪魚鰭並切段或三片切"),
                        beginnerInstruction: LocalizedText(
                            ja: "背ビレと尻ビレをキッチンバサミで切り落とします。煮付けや鍋にする場合は包丁を90°に当てて2〜3等分のぶつ切りに、刺身やムニエルにする場合は中骨に沿って三枚におろします。",
                            en: "Snip off dorsal and anal fins with shears. Cut into 2–3 portions at 90° for simmering/hot pot, or fillet along the backbone for sashimi/pan-frying.",
                            zhHans: "用厨房剪剪去背鳍与臀鳍；红烧或火锅时垂直90°切成2-3段，做刺身或香煎时则沿主骨片成三片。",
                            zhHant: "用料理剪剪去背鰭與臀鰭；紅燒或火鍋時垂直90°切成2-3段，做生魚片或香煎時則沿主骨片成三片。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背・尻ビレを落とし、用途に合わせてぶつ切りまたは三枚におろします。",
                            en: "Trim fins, then portion for simmering or 3-piece fillet along the spine.",
                            zhHans: "剪去鱼鳍后按用途切块或三片切。",
                            zhHant: "剪去魚鰭後按用途切塊或三片切。"
                        ),
                        tip: LocalizedText(
                            ja: "煮付けにするときは、最後に肝を煮汁にポンと加えてサッと火を通すと絶品です！",
                            en: "Add the saved liver in the final 2 minutes of simmering for an ultra-rich glaze!",
                            zhHans: "红烧出锅前2分钟放入鱼肝同煮，汤汁浓醇无比！",
                            zhHant: "紅燒出鍋前2分鐘放入魚肝同煮，湯汁濃醇無比！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "ハサミ＋包丁 90°", en: "Shears + 90° Cut", zhHans: "剪刀＋90°切分", zhHant: "剪刀＋90°切分"),
                            cutInstruction: LocalizedText(ja: "ヒレを切り2〜3等分または三枚に", en: "Trim fins & portion or fillet", zhHans: "剪鳍后切段或三片切", zhHant: "剪鰭後切段或三片切"),
                            allowsKitchenShears: true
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
        isProOnly: false,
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
                additionalDishCategories: [.fry, .kanroniNanban],
                routeTitle: LocalizedText(ja: "煮付け・丸ごと唐揚げ（トゲ安全カット）", en: "Simmered / Whole Karaage (Safe Spine Trim)", zhHans: "红烧・整条酥炸（安全剪刺预处理）", zhHant: "紅燒・整條酥炸（安全剪刺前處理）"),
                estimatedMinutes: 8,
                steps: [
                    FilletingStep(
                        id: "kasago-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ヒレのトゲをキッチンバサミで全カット", en: "Snip All Sharp Fin Spines First", zhHans: "先用厨房剪剪净所有鱼鳍尖刺", zhHant: "先用料理剪剪淨所有魚鰭尖刺"),
                        beginnerInstruction: LocalizedText(
                            ja: "まずは安全第一！背ビレ・腹ビレ・尻ビレの鋭いトゲ先をキッチンバサミで切り落とします。これで素手でも安心して掴めます。",
                            en: "Safety first! Use kitchen shears to trim off all sharp dorsal, pelvic, and anal fin spines before handling.",
                            zhHans: "安全第一！最先用厨房剪剪掉背鳍、腹鳍与臀鳍的尖刺，之后徒手抓握更安全。",
                            zhHant: "安全第一！最先用料理剪剪掉背鰭、腹鰭與臀鰭的尖刺，之後徒手抓握更安全。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背ビレ・腹ビレ・尻ビレ・エラのトゲ先をキッチンバサミで切り揃えます。",
                            en: "Trim all dorsal, ventral, anal spines and sharp gill edges with shears.",
                            zhHans: "用厨房剪剪齐各处尖刺与鳃盖边缘。",
                            zhHant: "用料理剪剪齊各處尖刺與鰓蓋邊緣。"
                        ),
                        tip: LocalizedText(
                            ja: "最初にトゲを切っておくだけで、怪我のリスクがほぼゼロになります！",
                            en: "Trimming spines first eliminates almost all risk of painful pokes!",
                            zhHans: "先剪掉尖刺，几乎不会再被扎伤！",
                            zhHant: "先剪掉尖刺，幾乎不會再被扎傷！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "最初にハサミでトゲ切り", en: "Trim Spines First", zhHans: "先剪鱼刺再操作", zhHant: "先剪魚刺再操作"),
                            cutInstruction: LocalizedText(ja: "背ビレ・腹ビレのトゲを切り落とす", en: "Snip dorsal & pelvic spines", zhHans: "剪去背鳍与腹鳍尖刺", zhHant: "剪去背鰭與腹鰭尖刺"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【刺傷注意】カサゴの背ビレとエラのトゲは非常に鋭いため、必ず最初にキッチンバサミで切ってください。",
                            en: "SHARP SPINES: Trim dorsal fins with kitchen shears before touching with bare hands.",
                            zhHans: "【防刺伤】背鳍与鳃盖尖刺锋利，务必最先剪除。",
                            zhHant: "【防刺傷】背鰭與鰓蓋尖刺鋒利，務必最先剪除。"
                        )
                    ),
                    FilletingStep(
                        id: "kasago-scale",
                        stepNumber: 2,
                        title: LocalizedText(ja: "包丁を30°に立ててウロコをこすり落とす", en: "Scrape Scales Tail to Head at 30°", zhHans: "刀尖30°从尾向头刮净鱼鳞", zhHant: "刀尖30°從尾向頭刮淨魚鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "包丁の刃先（またはペットボトルキャップ）を30°に立て、尾から頭に向かって細かいウロコをこすり落とします。ヒレの周りや頭の下も忘れずに！",
                            en: "Hold your knife tip (or a bottle cap) at 30° and scrape fine scales from tail to head, including around fins and under the chin.",
                            zhHans: "刀尖或瓶盖立起30°，从尾向头仔细刮净鱼鳞，鱼鳍旁与下巴处别遗漏！",
                            zhHant: "刀尖或瓶蓋立起30°，從尾向頭仔細刮淨魚鱗，魚鰭旁與下巴處別遺漏！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "包丁の刃先で小ウロコを頭・ヒレ際まで徹底的にすき取ります。",
                            en: "Scrape all fine scales thoroughly around head and fin bases.",
                            zhHans: "用刀尖彻底刮净头部与鱼鳍根部细鳞。",
                            zhHant: "用刀尖徹底刮淨頭部與魚鰭根部細鱗。"
                        ),
                        tip: LocalizedText(
                            ja: "ポリ袋や水を張ったボウルの中でやると、ウロコが周りに飛び散りません。",
                            en: "Scale inside a plastic bag or water bowl to keep scales from flying everywhere!",
                            zhHans: "在塑料袋或水盆里刮鳞，鱼鳞绝不乱飞！",
                            zhHant: "在塑膠袋或水盆裡刮鱗，魚鱗絕不亂飛！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "刃角 30°（尾→頭）", en: "30° Tail → Head", zhHans: "刀角 30°（尾→头）", zhHant: "刀角 30°（尾→頭）"),
                            cutInstruction: LocalizedText(ja: "ヒレ際まで丁寧にウロコ落とし", en: "Scrape scales around fin bases", zhHans: "仔细刮净鱼鳍边缘鱼鳞", zhHant: "仔細刮淨魚鰭邊緣魚鱗"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "kasago-gut",
                        stepNumber: 3,
                        title: LocalizedText(ja: "エラと内臓を取り、腹の中を洗う", en: "Remove Gills/Guts & Rinse Cavity", zhHans: "去鳃去内脏并洗净腹腔", zhHant: "去鰓去內臟並洗淨腹腔"),
                        beginnerInstruction: LocalizedText(
                            ja: "エラ蓋を開けてキッチンバサミでエラを外し、腹を肛門まで開いて内臓をかき出します。中骨沿いの血合いを流水で綺麗に洗い流します。",
                            en: "Lift the gill cover, snip out gills with shears, open belly to vent to pull guts, and rinse spine bloodline thoroughly.",
                            zhHans: "掀开鳃盖用剪刀剪去鱼鳃，剖腹至肛门掏净内脏并用流水冲净血合。",
                            zhHant: "掀開鰓蓋用剪刀剪去魚鰓，剖腹至肛門掏淨內臟並用流水衝淨血合。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "ツボ抜きまたは腹開きでエラ・内臓を除き、腹腔を綺麗に掃除します。",
                            en: "Remove gills and guts cleanly and scrub inside cavity.",
                            zhHans: "去除鱼鳃与内脏，洗净腹腔。",
                            zhHant: "去除魚鰓與內臟，洗淨腹腔。"
                        ),
                        tip: LocalizedText(
                            ja: "頭と骨から極上の出汁が出るので、頭付きのまま煮付けや味噌汁にするのが一番美味しいです！",
                            en: "Cook whole with the head on—it releases unbelievable umami into the broth!",
                            zhHans: "带头整条红烧或煮汤，鲜味翻倍！",
                            zhHant: "帶頭整條紅燒或煮湯，鮮味翻倍！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "ハサミでエラ・腹を切る", en: "Shears for Gills & Belly", zhHans: "剪刀去鳃剖腹", zhHant: "剪刀去鰓剖腹"),
                            cutInstruction: LocalizedText(ja: "エラと内臓を外し流水で洗う", en: "Remove gills/guts & rinse clean", zhHans: "去鳃去内脏并流水洗净", zhHant: "去鰓去內臟並流水洗淨"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "kasago-score",
                        stepNumber: 4,
                        title: LocalizedText(ja: "身の厚い部分に斜め飾り包丁を入れる", en: "Score Diagonal Cuts on Thick Side", zhHans: "在厚肉处斜划两道花刀", zhHant: "在厚肉處斜劃兩道花刀"),
                        beginnerInstruction: LocalizedText(
                            ja: "水気を拭き取ったら、身の厚い部分に包丁を90°に当てて斜め2本（または十字×）の切れ目を深さ5mmほど入れます。煮汁の味がよく染み、煮崩れも防げます！",
                            en: "Pat dry, hold knife at 90°, and score two diagonal slashes (or an X) about 5mm deep on the thickest part so sauce absorbs evenly without bursting the skin!",
                            zhHans: "擦干水分后在厚肉处垂直90°斜划2刀（或十字）深约5mm，既防破皮又极易入味！",
                            zhHant: "擦乾水分後在厚肉處垂直90°斜劃2刀（或十字）深約5mm，既防破皮又極易入味！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "表側の厚肉部へ中骨手前まで飾り包丁を入れ、煮付け・唐揚げへ進みます。",
                            en: "Score presentation side down toward the center bone for simmering or frying.",
                            zhHans: "正面划花刀至接近鱼骨，随后可红烧或酥炸。",
                            zhHant: "正面劃花刀至接近魚骨，隨後可紅燒或酥炸。"
                        ),
                        tip: LocalizedText(
                            ja: "唐揚げにする場合は水気をしっかり拭いて片栗粉を隙間なくまぶし、170℃でじっくり揚げるとヒレや小骨もカリッと食べられます！",
                            en: "For crispy whole-fried rockfish, dust well with potato starch and fry at 170°C until fins crunch!",
                            zhHans: "整条酥炸时裹满淀粉170℃慢炸，鱼鳍也能脆到直接吃！",
                            zhHant: "整條酥炸時裹滿太白粉170℃慢炸，魚鰭也能脆到直接吃！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "垂直 90°・深さ5mm", en: "90° Cut • 5mm Deep", zhHans: "垂直 90°・深5mm", zhHant: "垂直 90°・深5mm"),
                            cutInstruction: LocalizedText(ja: "厚い部分に2本の切れ目を入れる", en: "Score 2 slashes on thick flesh", zhHans: "在厚肉处斜划两道花刀", zhHant: "在厚肉處斜劃兩道花刀"),
                            allowsKitchenShears: false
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
            ja: "生タコの塩もみヌメリ取り・カラストンビ除去・プリプリ茹でのコツ",
            en: "Salt-scrub slime removal, beak removal & tender 3-min boiling tips",
            zhHans: "生章鱼盐搓去黏液、去眼去嘴与3分钟弹牙水煮秘诀",
            zhHant: "生章魚鹽搓去黏液、去眼去嘴與3分鐘彈牙水煮秘訣"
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
                dishCategory: .sashimi,
                additionalDishCategories: [.fry],
                routeTitle: LocalizedText(ja: "刺身・唐揚げ等（基本の下処理）", en: "Sashimi, Karaage & Fried Prep", zhHans: "刺身・炸章鱼等（基础处理）", zhHant: "生魚片・炸章魚等（基礎處理）"),
                estimatedMinutes: 10,
                steps: [
                    FilletingStep(
                        id: "tako-gut",
                        stepNumber: 1,
                        title: LocalizedText(ja: "頭（胴）を裏返して内臓を外す", en: "Turn Mantle Inside-Out & Remove Guts", zhHans: "翻转章鱼头取出内脏", zhHant: "翻轉章魚頭取出內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "タコの頭（袋状の部分）を指でひっくり返して裏返し、中につながっている内臓と墨袋の付け根をちぎって取り除き、水で軽く洗います。",
                            en: "Turn the octopus mantle (head pouch) inside out with your fingers, detach and remove the guts and ink sac cleanly, and rinse lightly.",
                            zhHans: "用手指将章鱼头（袋状部分）翻面，摘除连接在内的内脏与墨囊，清水略微冲洗。",
                            zhHant: "用手指將章魚頭（袋狀部分）翻面，摘除連接在內的內臟與墨囊，清水略微沖洗。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胴を裏返してスミ袋を破らないよう内臓を外し、元に戻します。",
                            en: "Invert mantle, remove viscera without bursting ink sac, and flip back.",
                            zhHans: "翻出章鱼头摘除内脏不破墨囊，翻回原状。",
                            zhHant: "翻出章魚頭摘除內臟不破墨囊，翻回原狀。"
                        ),
                        tip: LocalizedText(
                            ja: "スーパーで買う「下処理済み・ボイル済み」の場合は、ステップ4の切り分けへ進んでOK！",
                            en: "Bought pre-cleaned or pre-boiled octopus? Jump straight to Step 4 for slicing!",
                            zhHans: "若买的是已煮熟处理好的章鱼，可直接跳到第4步切块！",
                            zhHant: "若買的是已煮熟處理好的章魚，可直接跳到第4步切塊！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.squidPull),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁不要！裏返して取る", en: "No Knife! Flip & Pull", zhHans: "无需动刀！翻转取出", zhHant: "無需動刀！翻轉取出"),
                            cutInstruction: LocalizedText(ja: "頭を裏返して内臓を外す", en: "Invert mantle & pull guts", zhHans: "翻面摘除内脏", zhHant: "翻面摘除內臟"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "tako-beak",
                        stepNumber: 2,
                        title: LocalizedText(ja: "目と硬い口（カラストンビ）を取り除く", en: "Remove Eyes & Hard Center Beak", zhHans: "去除眼睛与中间硬嘴", zhHant: "去除眼睛與中間硬嘴"),
                        beginnerInstruction: LocalizedText(
                            ja: "8本の足の中央を裏側から指で押し出し、黒くて硬い口（カラストンビ）をキッチンバサミや指で引き抜きます。目の周りもハサミで切り込みを入れて取り除きます。",
                            en: "Push up the center between the 8 legs from underneath and pull out the hard black beak (karasutonbi) with fingers or shears. Snip out the eyes cleanly too.",
                            zhHans: "从八爪鱼底部中央向上顶出黑色硬嘴并拔除，再用剪刀剪除双眼。",
                            zhHant: "從八爪魚底部中央向上頂出黑色硬嘴並拔除，再用剪刀剪除雙眼。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "足の中心のクチバシを押し出して抜き、目を切り取ります。",
                            en: "Pop out center beak and cut away the eyes cleanly.",
                            zhHans: "挤出中心硬嘴并切除眼睛。",
                            zhHant: "擠出中心硬嘴並切除眼睛。"
                        ),
                        tip: LocalizedText(
                            ja: "硬い口は取り忘れると食べたときにガリッと当たるので、最初に抜いておくと安心です！",
                            en: "Removing the hard beak early guarantees every bite stays tender.",
                            zhHans: "提前去掉硬嘴，吃起来更放心！",
                            zhHant: "提前去掉硬嘴，吃起來更放心！"
                        ),
                        durationSeconds: 4,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "指で押し出し＋ハサミ", en: "Push Out + Shears", zhHans: "顶出硬嘴＋剪刀", zhHant: "頂出硬嘴＋剪刀"),
                            cutInstruction: LocalizedText(ja: "足の中央から口（カラストンビ）と目を除く", en: "Remove hard beak & eyes", zhHans: "取出中心硬嘴与双眼", zhHant: "取出中心硬嘴與雙眼"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "tako-1",
                        stepNumber: 3,
                        title: LocalizedText(ja: "粗塩で2分しっかりもみ洗いし、ヌメリを落とす", en: "Scrub with Coarse Salt for 2 Min", zhHans: "粗盐揉搓2分钟彻底去黏液", zhHant: "粗鹽揉搓2分鐘徹底去黏液"),
                        beginnerInstruction: LocalizedText(
                            ja: "ボウルにタコと粗塩大さじ2を入れ、白い泡が出るまで2分ほど吸盤の隙間までしっかりもみ洗いし、流水で塩とヌメリを綺麗に洗い流します。",
                            en: "Place octopus in a bowl with 2 tbsp coarse salt, scrub thoroughly into suction cups for 2 min until foamy, then rinse completely clean under cold water.",
                            zhHans: "加2大勺粗盐用力揉搓吸盘缝隙约2分钟至起白沫，再用流水彻底冲净盐与黏液。",
                            zhHant: "加2大匙粗鹽用力揉搓吸盤縫隙約2分鐘至起白沫，再用流水徹底沖淨鹽與黏液。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "塩もみで吸盤の汚れとヌメリを落とし、水洗いして水気を切ります。",
                            en: "Salt-scrub suction cups thoroughly, rinse well, and drain.",
                            zhHans: "盐搓洗净吸盘污垢黏液后冲净沥干。",
                            zhHant: "鹽搓洗淨吸盤污垢黏液後沖淨瀝乾。"
                        ),
                        tip: LocalizedText(
                            ja: "ヌメリを徹底的に落とすと、茹でたときの生臭さがゼロになり吸盤が綺麗に立ちます！",
                            en: "Scrubbing off all slime eliminates odor and makes suction cups plump up neatly!",
                            zhHans: "彻底搓洗黏液后毫无腥味，吸盘饱满立挺！",
                            zhHant: "徹底搓洗黏液後毫無腥味，吸盤飽滿立挺！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.squidPull),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "粗塩で2分もみ洗い", en: "2-Min Salt Scrub", zhHans: "粗盐揉搓2分钟", zhHant: "粗鹽揉搓2分鐘"),
                            cutInstruction: LocalizedText(ja: "吸盤まで塩もみし流水で流す", en: "Salt-scrub suction cups & rinse", zhHans: "搓洗吸盘并冲净黏液", zhHant: "搓洗吸盤並沖淨黏液"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "tako-boil-step",
                        stepNumber: 4,
                        title: LocalizedText(ja: "足先から熱湯に入れて3分間茹でる", en: "Dip Legs First & Boil 3 Minutes", zhHans: "脚尖先入沸水煮3分钟", zhHant: "腳尖先入沸水煮3分鐘"),
                        beginnerInstruction: LocalizedText(
                            ja: "たっぷりのお湯を沸かし（お好みで緑茶や塩少々）、足先を3秒ずつお湯につけてクルンと丸めてから全体を沈めます。タイマーで正確に3分茹でたら冷水へ！",
                            en: "Bring a large pot of water to a boil, dip the leg tips in for 3 seconds to curl neatly, then submerge whole and boil strictly for 3 minutes before chilling!",
                            zhHans: "烧开大锅水，先把脚尖轻蘸沸水3秒卷起，再整只下锅严格计时煮3分钟后捞出！",
                            zhHant: "燒開大鍋水，先把腳尖輕蘸沸水3秒捲起，再整隻下鍋嚴格計時煮3分鐘後撈出！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "足先からゆっくり湯に入れ、赤く色づいて弾力が出たら引き上げて冷まします。",
                            en: "Lower legs first into boiling water, simmer 3 min until vibrant red, and cool.",
                            zhHans: "脚尖先入锅，煮至鲜红有弹性即捞出晾凉。",
                            zhHant: "腳尖先入鍋，煮至鮮紅有彈性即撈出晾涼。"
                        ),
                        tip: LocalizedText(
                            ja: "茹で時間は3分が黄金ルール！茹ですぎると硬くなるので時間を測ってサッと引き上げましょう。",
                            en: "3 minutes is the golden boiling time—watch the clock closely so it never gets rubbery!",
                            zhHans: "水煮3分钟是弹牙黄金时间，请看好时间防止煮老！",
                            zhHant: "水煮3分鐘是彈牙黃金時間，請看好時間防止煮老！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.squidPull),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "茹で時間 3分タイマー", en: "3-Min Boil Timer", zhHans: "水煮3分钟计时", zhHant: "水煮3分鐘計時"),
                            cutInstruction: LocalizedText(ja: "足先から入れて3分茹でる", en: "Dip legs first & boil 3 min", zhHans: "脚尖先入沸水煮3分钟", zhHant: "腳尖先入沸水煮3分鐘"),
                            allowsKitchenShears: false
                        ),
                        timerSeconds: 180
                    ),
                    FilletingStep(
                        id: "tako-cut",
                        stepNumber: 5,
                        title: LocalizedText(ja: "足を1本ずつ切り離し、斜め45°にそぎ切り", en: "Separate Legs & Slice on 45° Bias", zhHans: "拆开章鱼脚并斜45°切片", zhHant: "拆開章魚腳並斜45°切片"),
                        beginnerInstruction: LocalizedText(
                            ja: "冷めたタコの足を1本ずつ根元から切り離します。包丁を45°に寝かせて、手前に引きながら波型または薄めのそぎ切りにすると口当たりが柔らかく食べやすくなります！",
                            en: "Separate each leg at the base, angle the knife at 45°, and pull-slice on a thin diagonal bias for tender, easy-to-chew sashimi or salad cuts!",
                            zhHans: "将凉透的章鱼脚从根部逐根切下，刀身斜45°拉切薄片，口感更鲜嫩易嚼！",
                            zhHant: "將涼透的章魚腳從根部逐根切下，刀身斜45°拉切薄片，口感更鮮嫩易嚼！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "足と頭に切り分け、刺身の「そぎ切り」またはたこ焼き用の「ぶつ切り」にします。",
                            en: "Separate head and legs, then bias-slice for sashimi or chunk-cut.",
                            zhHans: "拆开足与头，斜切刺身片或切丁。",
                            zhHant: "拆開足與頭，斜切生魚片或切丁。"
                        ),
                        tip: LocalizedText(
                            ja: "包丁を少し前後に揺らしながら切る「さざ波切り」にすると、醤油が絡みやすく絶品です！",
                            en: "Use a gentle wave motion while slicing ('sazanami-giri') so soy sauce clings beautifully!",
                            zhHans: "拉刀时微微抖动切出波纹面，更易蘸满酱油！",
                            zhHant: "拉刀時微微抖動切出波紋面，更易沾滿醬油！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 45°（そぎ切り）", en: "Angle 45° (Bias Slice)", zhHans: "角度 45°（斜拉切）", zhHant: "角度 45°（斜拉切）"),
                            cutInstruction: LocalizedText(ja: "足を分けて斜めにそぎ切り", en: "Separate legs & slice at 45°", zhHans: "分脚后斜45°切片", zhHant: "分腳後斜45°切片"),
                            allowsKitchenShears: false
                        )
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
                dishCategory: .sashimi,
                additionalDishCategories: [.fry],
                routeTitle: LocalizedText(ja: "刺身・唐揚げ等（基本の下処理）", en: "Sashimi, Fried Shrimp & Tempura Prep", zhHans: "刺身・炸虾等（基础处理）", zhHant: "生魚片・炸蝦等（基礎處理）"),
                estimatedMinutes: 6,
                steps: [
                    FilletingStep(
                        id: "shrimp-head",
                        stepNumber: 1,
                        title: LocalizedText(ja: "有頭エビの頭をねじって外す", en: "Twist Off Head of Whole Shrimp", zhHans: "拧下带头虾虾头", zhHant: "擰下帶頭蝦蝦頭"),
                        beginnerInstruction: LocalizedText(
                            ja: "頭付き（有頭）エビの場合は、胴と頭のつなぎ目を両手で持ち、頭を軽く折るようにひねって引き抜きます。（※無頭エビの場合は次のステップへ！）",
                            en: "For head-on shrimp, hold the body and head gently and twist/snap the head off. (Skip straight to Step 2 if using headless shrimp!)",
                            zhHans: "若是带头鲜虾，双手轻握虾头与虾身连接处，轻轻折拧取下虾头。（若买的是去头虾请直接进入第2步！）",
                            zhHant: "若是帶頭鮮蝦，雙手輕握蝦頭與蝦身連接處，輕輕折擰取下蝦頭。（若買的是去頭蝦請直接進入第2步！）"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "頭の付け根をひねって外し、必要なら味噌スープ・出汁用に取っておきます。",
                            en: "Twist off the head cleanly; save heads for rich broth or bisque if desired.",
                            zhHans: "拧下虾头，可留作熬汤提鲜。",
                            zhHant: "擰下蝦頭，可留作熬湯提鮮。"
                        ),
                        tip: LocalizedText(
                            ja: "外したエビの頭は、お味噌汁やパスタのソースで炒めると濃厚なダシが出ます！",
                            en: "Don't toss the heads—simmer them in miso soup or pasta sauce for incredible umami!",
                            zhHans: "拧下的虾头拿来煮味增汤或炒意面酱汁，鲜味十足！",
                            zhHant: "擰下的蝦頭拿來煮味噌湯或炒義大利麵醬汁，鮮味十足！"
                        ),
                        durationSeconds: 3,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "手でねじって外す", en: "Twist Off by Hand", zhHans: "徒手拧下", zhHant: "徒手擰下"),
                            cutInstruction: LocalizedText(ja: "頭と胴のつなぎ目を軽く折って外す", en: "Twist & pull off shrimp head", zhHans: "轻折拧下虾头", zhHant: "輕折擰下蝦頭"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "shrimp-1",
                        stepNumber: 2,
                        title: LocalizedText(ja: "背中に包丁で切り込みを入れて背ワタを抜き、塩で洗う", en: "Slit Back with Knife to Devein & Salt-Wash", zhHans: "用刀开背挑出虾线并盐洗", zhHant: "用刀開背挑出蝦線並鹽洗"),
                        beginnerInstruction: LocalizedText(
                            ja: "頭側の付け根から尾に向けて、背中に包丁で浅く切り込みを入れ、そのまま包丁の先で黒い背ワタを取り除きます。その後、ボウルで少量の塩を加えて優しく揉み洗いし、水を替えて2回ほど流します。",
                            en: "Make a shallow slit along the back from head end toward tail with a knife, lift out the dark vein using the knife tip, then gently rub with a pinch of salt and rinse twice.",
                            zhHans: "从头端向尾部在虾背用刀浅划一刀，用刀尖挑出黑虾线，加少许盐轻揉并用清水冲洗两次。",
                            zhHant: "從頭端向尾部在蝦背用刀淺劃一刀，用刀尖挑出黑蝦線，加少許鹽輕揉並用清水沖洗兩次。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背に浅く包丁を入れて背ワタを抜き取り、塩で揉み洗いして臭みと汚れを落とします。",
                            en: "Make a shallow back slit to devein, then wash away odor and dirt with salt.",
                            zhHans: "开背去虾线，用盐揉洗去除腥味污垢。",
                            zhHant: "開背去蝦線，用鹽揉洗去除腥味污垢。"
                        ),
                        tip: LocalizedText(
                            ja: "背に浅く切り込みを入れておくと、背ワタが切れずにスッと綺麗に取れるだけでなく、加熱したとき背中も美しく開きます！",
                            en: "A shallow knife slit removes the vein cleanly in one piece and helps the shrimp bloom neatly when cooked!",
                            zhHans: "浅划一刀不仅能完整挑出虾线，烹调时虾背也更美观！",
                            zhHant: "淺劃一刀不僅能完整挑出蝦線，烹調時蝦背也更美觀！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "背に浅く包丁＋塩洗い", en: "Shallow Back Slit + Salt", zhHans: "刀背浅划＋盐洗", zhHant: "刀背淺劃＋鹽洗"),
                            cutInstruction: LocalizedText(ja: "背ワタを取り塩で揉み洗い", en: "Devein with knife & salt-wash", zhHans: "去虾线并用盐揉洗", zhHant: "去蝦線並用鹽揉洗"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "shrimp-dry",
                        stepNumber: 3,
                        title: LocalizedText(ja: "キッチンペーパーで水気を完全に拭き取る", en: "Blot Bone-Dry with Paper Towels", zhHans: "用厨房纸彻底吸干水分", zhHant: "用廚房紙徹底吸乾水分"),
                        beginnerInstruction: LocalizedText(
                            ja: "キッチンペーパーでエビ1尾ずつを挟み、表面と尾の中の水気をしっかり押さえて拭き取ります。これで衣が剥がれず、油ハネも防げてプリプリの仕上がりに！",
                            en: "Press each shrimp gently between paper towels to absorb all surface and tail moisture—breading sticks cleanly and oil won't splatter!",
                            zhHans: "用厨房纸逐只夹住按压，吸干表面与尾部水分，裹粉不脱落且炸制不溅油！",
                            zhHant: "用廚房紙逐隻夾住按壓，吸乾表面與尾部水分，裹粉不脫落且炸製不噴油！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "全体の水分を完全に拭き取り、次の筋切り工程へ進みます。",
                            en: "Blot completely dry before scoring the belly tendons.",
                            zhHans: "彻底吸干水分后准备断筋。",
                            zhHant: "徹底吸乾水分後準備斷筋。"
                        ),
                        tip: LocalizedText(
                            ja: "先に水気を拭いておくと、まな板が滑らず安全に腹の筋切りができます！",
                            en: "Drying first keeps the shrimp from slipping on the board when scoring!",
                            zhHans: "先擦干水分，下一步切腹断筋时不易打滑！",
                            zhHant: "先擦乾水分，下一步切腹斷筋時不易打滑！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水気完全拭き取り", en: "Pat Bone-Dry", zhHans: "彻底擦干水分", zhHant: "徹底擦乾水分"),
                            cutInstruction: LocalizedText(ja: "ペーパーで挟んで水気を取る", en: "Press dry in paper towels", zhHans: "用厨房纸按压吸干", zhHant: "用廚房紙按壓吸乾"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "shrimp-2",
                        stepNumber: 4,
                        title: LocalizedText(ja: "腹側に4ヶ所切り込みを入れて背を伸ばす", en: "Score Belly 4 Times & Press Straight", zhHans: "腹部划4刀并按压断筋", zhHant: "腹部劃4刀並按壓斷筋"),
                        beginnerInstruction: LocalizedText(
                            ja: "エビの腹側に包丁を45°に当てて4〜5ヶ所浅く切れ目を入れ、背中を上にして指で「プチプチ」と音がするまで軽く押し伸ばします。これで真っ直ぐなエビフライに！",
                            en: "Make 4–5 shallow 45° cuts along the belly, flip back-up, and press down gently with fingers until you feel tiny snaps—now it fries perfectly straight!",
                            zhHans: "在虾腹以45°浅划4-5刀，翻面朝上用手指轻按至听到轻微断筋声，炸出来笔直不弯曲！",
                            zhHant: "在蝦腹以45°淺劃4-5刀，翻面朝上用手指輕按至聽到輕微斷筋聲，炸出來筆直不彎曲！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹側の節に斜め切り込みを入れ、まな板の上で押し伸ばして筋を断ちます。",
                            en: "Score belly joints diagonally and press flat on board to sever tendons.",
                            zhHans: "斜切腹节并按平断筋。",
                            zhHant: "斜切腹節並按平斷筋。"
                        ),
                        tip: LocalizedText(
                            ja: "押しすぎて身がちぎれないよう、人差し指の腹で優しく押すのがコツ。次は尾先の仕上げです！",
                            en: "Press gently with finger pads so you don't snap the shrimp—next, finish the tail tip!",
                            zhHans: "用指腹轻按即可勿压断，接下来修整虾尾！",
                            zhHant: "用指腹輕按即可勿壓斷，接下來修整蝦尾！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.handOpen),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "腹に浅く 4ヶ所（45°）", en: "4 Shallow Cuts (45°)", zhHans: "腹部浅划 4刀（45°）", zhHant: "腹部淺劃 4刀（45°）"),
                            cutInstruction: LocalizedText(ja: "腹に切れ目を入れて背中から押し伸ばす", en: "Score belly & press straight", zhHans: "腹切花刀并轻按拉直", zhHant: "腹切花刀並輕按拉直"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "shrimp-peel",
                        stepNumber: 5,
                        title: LocalizedText(ja: "尾先の剣先を包丁で切り、水分をしごき出す", en: "Trim Tail Spike with Knife & Scrape Water", zhHans: "用刀修剪尾尖并刮出水分", zhHant: "用刀修剪尾尖並刮出水分"),
                        beginnerInstruction: LocalizedText(
                            ja: "尾の真ん中にある尖った硬い「剣先」と尾先を包丁で斜めに切り落とし、包丁の刃（または背）で尾の内側の水分をしごき出します。これで油ハネ防止と美しい仕上がりが完成！",
                            en: "Trim off the sharp center tail spike and tips diagonally with a knife, then scrape trapped water out from inside the tail using the blade to prevent oil splatter!",
                            zhHans: "用刀斜切掉尾端中间尖刺与尾尖，再用刀身刮出尾壳内的水分，防止炸油飞溅！",
                            zhHant: "用刀斜切掉尾端中間尖刺與尾尖，再用刀身刮出尾殼內的水分，防止炸油噴濺！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "尾先と剣先を包丁で斜めに切り落とし、包丁で尾の中の水をしごき出します。",
                            en: "Trim tail tip and spike on a bias with a knife and scrape out trapped water.",
                            zhHans: "用刀斜切尾尖与尾刺，刮净内部水分。",
                            zhHant: "用刀斜切尾尖與尾刺，刮淨內部水分。"
                        ),
                        tip: LocalizedText(
                            ja: "尾の先を少し切って水分をしごき出すと、エビフライや天ぷらを揚げるときに油が跳ねません！",
                            en: "Trimming & scraping the tail tip prevents dangerous oil splattering when frying!",
                            zhHans: "剪去尾尖并挤出水分，炸虾时绝不爆油！",
                            zhHant: "剪去尾尖並擠出水分，炸蝦時絕不爆油！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁で尾先カット＋しごく", en: "Knife Trim + Scrape Tail", zhHans: "用刀修尾＋刮水", zhHant: "用刀修尾＋刮水"),
                            cutInstruction: LocalizedText(ja: "尾先を斜めに切り水分をしごく", en: "Trim tail diagonally & scrape water", zhHans: "斜切尾尖并刮出水分", zhHant: "斜切尾尖並刮出水分"),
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
