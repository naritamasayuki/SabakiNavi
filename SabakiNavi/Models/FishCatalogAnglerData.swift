import Foundation

/// 釣り人（堤防・船釣り）に人気の8魚種を追加する拡張カタログ
/// 釣行後の氷締め・トゲ注意・ヌメリ/臭み対策など、実践的な安全ポイントを網羅
enum FishCatalogAnglerData {
    static let species: [FishSpecies] = [
        mebaru,
        isaki,
        hirame,
        suzuki,
        kurodai,
        aoriika,
        sayori,
        ainame
    ]

    // MARK: - 1. メバル（煮付け・刺身）
    static let mebaru = FishSpecies(
        id: "mebaru",
        name: LocalizedText(ja: "メバル", en: "Black Rockfish", zhHans: "黑鲪鱼", zhHant: "黑鮶魚"),
        subtitle: LocalizedText(ja: "煮付けの王様！トゲに気をつけてウロコと内臓を取ろう", en: "King of simmered fish! Mind the spines while scaling & gutting", zhHans: "红烧之王！小心背鳍硬刺，去鳞去内脏", zhHant: "紅燒之王！小心背鰭硬刺，去鱗去內臟"),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [12, 1, 2, 3, 4, 5],
        themeHexColor: "#4A5568",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "釣ったらすぐ氷水で締め、帰宅後は背ビレのトゲに注意して当日中に内臓を取りましょう。",
                en: "Ice-chill immediately after catching; remove guts the same day while watching out for dorsal spines.",
                zhHans: "钓获后立即冰镇，回家当天小心背鳍刺取出内脏。",
                zhHant: "釣獲後立即冰鎮，回家當天小心背鰭刺取出內臟。"
            ),
            rawEatingNote: LocalizedText(
                ja: "新鮮なものは刺身も絶品ですが、基本は煮付け・塩焼きなどの加熱料理が安心です。",
                en: "Very fresh rockfish makes great sashimi, though simmering or grilling is safest for beginners.",
                zhHans: "新鲜时可做刺身，但初学者建议红烧或盐烤食用更安心。",
                zhHant: "新鮮時可做生魚片，但初學者建議紅燒或鹽烤食用更安心。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "背骨の血合いは歯ブラシや割り箸でしっかり洗い流すと、煮付けの臭みがなくなります。",
                en: "Scrub the bloodline along the spine thoroughly to eliminate fishy odor when simmering.",
                zhHans: "用刷子刷净脊骨血合，红烧时完全不腥。",
                zhHant: "用刷子刷淨脊骨血合，紅燒時完全不腥。"
            ),
            freshnessCheck: LocalizedText(
                ja: "名前の通り大きな目が澄んでいて、張りがあるものを選びましょう。",
                en: "Look for large, clear eyes and firm flesh.",
                zhHans: "如其名拥有大眼睛，挑选眼球清澈、鱼身紧实的。",
                zhHant: "如其名擁有大眼睛，挑選眼球清澈、魚身緊實的。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "mebaru-simmered",
                dishCategory: .simmered,
                additionalDishCategories: [.grilled],
                routeTitle: LocalizedText(ja: "ウロコ・ツボ抜き（煮付け・塩焼き用）", en: "Scale & Gut Whole (Simmered / Grilled)", zhHans: "去鳞掏鳃净膛（红烧・盐烤）", zhHant: "去鱗掏鰓淨膛（紅燒・鹽烤）"),
                estimatedMinutes: 7,
                steps: [
                    FilletingStep(
                        id: "mebaru-simmer-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "トゲをキッチンバサミで切る", en: "Trim Sharp Spines with Shears", zhHans: "用厨房剪修剪硬刺", zhHant: "用廚房剪修剪硬刺"),
                        beginnerInstruction: LocalizedText(
                            ja: "最初に背ビレ・腹ビレの鋭いトゲ先をキッチンバサミで少し切り落とすと、安全に作業できます。",
                            en: "Snip off the sharp tips of the dorsal and anal fins with kitchen shears first for safe handling.",
                            zhHans: "先用厨房剪剪掉背鳍和臀鳍的尖刺，后续处理更安全。",
                            zhHant: "先用廚房剪剪掉背鰭和臀鰭的尖刺，後續處理更安全。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背ビレのトゲに触れないよう厚手の布巾で押さえるか、ハサミでトゲ先を落とします。",
                            en: "Hold with a thick towel or snip fin tips so the dorsal spines don't prick your hands.",
                            zhHans: "用厚毛巾按住或剪去鳍尖，避免被背鳍刺扎伤。",
                            zhHant: "用厚毛巾按住或剪去鰭尖，避免被背鰭刺扎傷。"
                        ),
                        tip: LocalizedText(ja: "ヒレを立ててハサミを入れると簡単に切れます。", en: "Raise the fin slightly to snip cleanly.", zhHans: "立起鱼鳍再剪更轻松。", zhHant: "立起魚鰭再剪更輕鬆。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "ハサミ：水平", en: "Shears: Flat", zhHans: "剪刀：平剪", zhHant: "剪刀：平剪"),
                            cutInstruction: LocalizedText(ja: "背ビレ・腹ビレの先端だけカット", en: "Snip only the sharp fin tips", zhHans: "仅剪去鱼鳍尖端硬刺", zhHant: "僅剪去魚鰭尖端硬刺"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(ja: "メバルの背ビレとエラ蓋には鋭いトゲがあります！素手で強く握らないでください。", en: "Watch out for sharp spines on the dorsal fin and gill cover!", zhHans: "小心背鳍和鳃盖上的硬刺！切勿徒手紧握。", zhHant: "小心背鰭和鰓蓋上的硬刺！切勿徒手緊握。")
                    ),
                    FilletingStep(
                        id: "mebaru-simmer-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "ウロコを取る", en: "Scale the Fish", zhHans: "刮除鱼鳞", zhHant: "刮除魚鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "ペットボトルのキャップやウロコ取りで、尾から頭へ向かって細かいウロコをこすり落とします。",
                            en: "Scrape scales from tail to head using a scaler or bottle cap.",
                            zhHans: "用刮鳞器或瓶盖从鱼尾向鱼头方向刮净细鳞。",
                            zhHant: "用刮鱗器或瓶蓋從魚尾向魚頭方向刮淨細鱗。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "包丁の背を寝かせ、ヒレの付け根やエラ周りまで丁寧にウロコを引きます。",
                            en: "Use the back of the knife to scrape scales cleanly around fins and gills.",
                            zhHans: "用刀背从尾向头刮鳞，鱼鳍根部和鳃周也要刮净。",
                            zhHant: "用刀背從尾向頭刮鱗，魚鰭根部和鰓周也要刮淨。"
                        ),
                        tip: LocalizedText(ja: "ポリ袋の中で作業するとウロコが飛び散りません。", en: "Scale inside a plastic bag to prevent mess.", zhHans: "在塑料袋内刮鳞可防鱼鳞飞溅。", zhHant: "在塑膠袋內刮鱗可防魚鱗飛濺。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "寝かせ 15°", en: "Low 15°", zhHans: "平放 15°", zhHant: "平放 15°"),
                            cutInstruction: LocalizedText(ja: "尾→頭へ小刻みにこする", en: "Short strokes from tail to head", zhHans: "从尾向头小幅度刮除", zhHant: "從尾向頭小幅度刮除"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "mebaru-simmer-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "腹を裂いてエラ・内臓を取る", en: "Cut Belly & Remove Gills/Guts", zhHans: "剖腹去鳃和内脏", zhHant: "剖腹去鰓和內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹の尻穴からエラの付け根までハサミまたは包丁で切り開き、エラと内臓をまとめて取り出して血合いを洗います。",
                            en: "Cut from vent to throat, pull out gills and guts together, and rinse the bloodline.",
                            zhHans: "从肛门剪开至喉部，将鱼鳃与内脏一同取出并洗净血合。",
                            zhHant: "從肛門剪開至喉部，將魚鰓與內臟一同取出並洗淨血合。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "お腹を裂いてエラと内臓を出し、背骨に沿った血合い膜に切れ目を入れて水洗いします。",
                            en: "Slit belly, remove gills and guts, score bloodline membrane along the spine, and rinse.",
                            zhHans: "剖腹取出鱼鳃与内脏，划破脊骨血合膜后用冷水洗净。",
                            zhHant: "剖腹取出魚鰓與內臟，劃破脊骨血合膜後用冷水洗淨。"
                        ),
                        tip: LocalizedText(ja: "水気をしっかり拭き、表面に十字の飾り包丁を入れると煮汁が染みます。", en: "Pat dry and score an X on the side so broth soaks in.", zhHans: "擦干水分并在鱼身划十字花刀，更易入味。", zhHant: "擦乾水分並在魚身劃十字花刀，更易入味。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "刃先浅め 15°", en: "Shallow Tip 15°", zhHans: "浅刀尖 15°", zhHant: "淺刀尖 15°"),
                            cutInstruction: LocalizedText(ja: "尻穴から喉元へ浅く開く", en: "Shallow cut from vent to throat", zhHans: "从肛门浅剖至喉部", zhHant: "從肛門淺剖至喉部"),
                            allowsKitchenShears: true
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "mebaru-sashimi",
                dishCategory: .sashimi,
                routeTitle: LocalizedText(ja: "三枚おろし（刺身用）", en: "3-Piece Fillet (Sashimi)", zhHans: "三片切法（刺身用）", zhHant: "三片切法（生魚片用）"),
                estimatedMinutes: 10,
                steps: [
                    FilletingStep(
                        id: "mebaru-sashimi-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "トゲ切り・ウロコ取り・頭落とし", en: "Trim Spines, Scale & Behead", zhHans: "剪刺刮鳞并去头", zhHant: "剪刺刮鱗並去頭"),
                        beginnerInstruction: LocalizedText(
                            ja: "トゲ先を切り、ウロコを取ったら、胸ビレの後ろから斜めに切り込んで頭と内臓を落とします。",
                            en: "Snip spine tips, scale, then cut diagonally behind pectoral fins to remove head and guts.",
                            zhHans: "剪去硬刺、刮净鱼鳞后，从胸鳍后斜切去头并掏净内脏。",
                            zhHant: "剪去硬刺、刮淨魚鱗後，從胸鰭後斜切去頭並掏淨內臟。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "ウロコを引き、頭をタスキ掛けに切り落として内臓・血合いを水洗いし、水気を拭き取ります。",
                            en: "Scale, remove head diagonally, gut, wash bloodline, and pat completely dry.",
                            zhHans: "刮鳞后斜切去头，掏净内脏与血合并彻底擦干。",
                            zhHant: "刮鱗後斜切去頭，掏淨內臟與血合併徹底擦乾。"
                        ),
                        tip: LocalizedText(ja: "洗った後はキッチンペーパーで腹の中まで水気を拭きます。", en: "Pat dry inside the belly cavity thoroughly.", zhHans: "洗净后用厨房纸将腹腔内也擦干。", zhHant: "洗淨後用廚房紙將腹腔內也擦乾。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.headCut),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "斜め 45°", en: "Diagonal 45°", zhHans: "斜切 45°", zhHant: "斜切 45°"),
                            cutInstruction: LocalizedText(ja: "胸ビレ後ろから頭を落とす", en: "Cut behind pectoral fin to remove head", zhHans: "从胸鳍后斜切去头", zhHant: "從胸鰭後斜切去頭"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "mebaru-sashimi-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "骨に沿って三枚におろす", en: "Fillet into 3 Pieces", zhHans: "沿骨片下三片", zhHant: "沿骨片下三片"),
                        beginnerInstruction: LocalizedText(
                            ja: "背→腹の順に中骨の上へ包丁を滑らせ、両面の身を切り離して3枚（身2＋中骨1）にします。",
                            en: "Slide blade along the backbone from back then belly to separate both fillets.",
                            zhHans: "先背侧后腹侧贴着主骨片下两侧鱼肉，分成三片。",
                            zhHant: "先背側後腹側貼著主骨片下兩側魚肉，分成三片。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "中骨のカリカリという感触を確かめながら、刃を水平に保って身を切り離します。",
                            en: "Feel the spine gently with the blade held flat as you separate the fillets.",
                            zhHans: "感受刀刃贴着脊骨的触感，保持水平片下鱼肉。",
                            zhHant: "感受刀刃貼著脊骨的觸感，保持水平片下魚肉。"
                        ),
                        tip: LocalizedText(ja: "メバルは身がしっかりしているので初心者でもおろしやすいです。", en: "Rockfish has firm flesh, making it beginner-friendly to fillet.", zhHans: "黑鲪鱼肉紧实，新手也很容易片好。", zhHant: "黑鮶魚肉緊實，新手也很容易片好。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水平 0°", en: "Flat 0°", zhHans: "水平 0°", zhHant: "水平 0°"),
                            cutInstruction: LocalizedText(ja: "中骨に沿ってゆっくり滑らせる", en: "Glide smoothly along the spine", zhHans: "沿脊骨平稳滑切", zhHant: "沿脊骨平穩滑切"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "mebaru-sashimi-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "腹骨・皮引きで刺身に仕上げる", en: "Remove Belly Bones & Skin", zhHans: "片除腹刺并剥皮切片", zhHant: "片除腹刺並剝皮切片"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹骨を薄くすき取り、皮目を下にして尾側から皮を引き、小骨を毛抜きで抜いて薄造りにします。",
                            en: "Shave off rib bones, pull skin from tail end, pluck pin bones, and slice thinly.",
                            zhHans: "片除腹刺，鱼皮朝下从尾部剥去鱼皮，拔除小刺后切片。",
                            zhHant: "片除腹刺，魚皮朝下從尾部剝去魚皮，拔除小刺後切片。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "包丁を寝かせて腹骨をすき取り、皮を引いて食べやすいそぎ切りにします。",
                            en: "Shave rib bones with blade angled flat, skin the fillet, and bias-slice.",
                            zhHans: "刀身放平片净腹刺，去皮后斜切成刺身片。",
                            zhHant: "刀身放平片淨腹刺，去皮後斜切成生魚片。"
                        ),
                        tip: LocalizedText(ja: "身がプリプリなので薄めに切ると甘みが引き立ちます。", en: "Slice thinly to highlight its crisp, sweet texture.", zhHans: "肉质脆弹，切薄片更能尝出甘甜。", zhHant: "肉質脆彈，切薄片更能嚐出甘甜。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "皮際 10°", en: "Skin Line 10°", zhHans: "贴皮 10°", zhHant: "貼皮 10°"),
                            cutInstruction: LocalizedText(ja: "皮を引っ張りながら刃を進める", en: "Pull skin gently against the blade", zhHans: "轻拉鱼皮贴皮推进", zhHant: "輕拉魚皮貼皮推進"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "mebaru-rec-1",
                title: LocalizedText(ja: "メバルのアクアパッツァ", en: "Rockfish Acqua Pazza", zhHans: "意式水煮黑鲪鱼", zhHant: "義式水煮黑鮶魚"),
                failureCase: LocalizedText(ja: "身が崩れて刺身にならなかった時", en: "When fillets broke apart for sashimi", zhHans: "鱼肉片碎无法做刺身时", zhHant: "魚肉片碎無法做生魚片時"),
                summary: LocalizedText(ja: "ミニトマト・あさり・オリーブオイルで蒸し煮にするだけで豪華な洋風一皿に。", en: "Simmer with cherry tomatoes, clams, and olive oil for an instant restaurant dish.", zhHans: "加小番茄、蛤蜊和橄榄油炖煮即成美味大菜。", zhHant: "加小番茄、蛤蜊和橄欖油燉煮即成美味大菜。"),
                ingredients: LocalizedText(ja: "メバル切り身、ミニトマト、あさり、にんにく、白ワイン", en: "Rockfish pieces, cherry tomatoes, clams, garlic, white wine", zhHans: "黑鲪鱼块、小番茄、蛤蜊、大蒜、白葡萄酒", zhHant: "黑鮶魚塊、小番茄、蛤蜊、大蒜、白葡萄酒"),
                steps: LocalizedText(ja: "1. にんにくと魚を焼く 2. 具材と水・酒を入れ蓋して6分蒸す。", en: "1. Sear fish with garlic. 2. Add clams, tomatoes & liquid; steam 6 min.", zhHans: "1. 煎香大蒜和鱼。2. 加配料和酒水加盖焖6分钟。", zhHant: "1. 煎香大蒜和魚。2. 加配料和酒水加蓋燜6分鐘。"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .brownFlat, bodyShape: .tallRound, expectedAspectRatio: 2.3, rgbReference: [0.35, 0.34, 0.32]),
        knowledgeGuide: FishKnowledgeGuide(
            storageGuide: LocalizedText(ja: "ウロコと内臓を取ってキッチンペーパーで包み、冷蔵で2日、冷凍で2週間。", en: "Scale, gut, wrap in paper towel; fridge 2 days, freezer 2 weeks.", zhHans: "去鳞净膛后用厨房纸包裹，冷藏2天、冷冻2周。", zhHant: "去鱗淨膛後用廚房紙包裹，冷藏2天、冷凍2週。"),
            partsUsage: LocalizedText(ja: "アラ（頭と中骨）は味噌汁や潮汁にすると絶品の出汁が出ます。", en: "Head and bones make rich clear soup or miso soup stock.", zhHans: "鱼头和鱼骨用来煮味噌汤或清汤非常鲜美。", zhHant: "魚頭和魚骨用來煮味噌湯或清湯非常鮮美。"),
            nutritionNote: LocalizedText(ja: "高タンパク・低脂質で消化が良く、子どもや年配の方にもぴったり。", en: "High-protein, low-fat, and easy to digest.", zhHans: "高蛋白低脂肪、易于消化，适合老少食用。", zhHant: "高蛋白低脂肪、易於消化，適合老少食用。"),
            bestSeasonings: LocalizedText(ja: "しょうが・ごぼう・醤油・みりん（煮付け）", en: "Ginger, burdock root, soy sauce & mirin", zhHans: "姜丝、牛蒡、酱油、味醂", zhHant: "薑絲、牛蒡、醬油、味醂")
        ),
        acquisitionSources: [.beginnerFishing, .fishMarket],
        kidsFunFact: LocalizedText(ja: "メバルは「めが おおきくて はりだしている（眼張）」から この なまえが ついたよ！", en: "Mebaru gets its name from its big, popping eyes that help it see in the dark!", zhHans: "黑鲪鱼因为眼睛又大又鼓，在日语里叫“眼张（Mebaru）”哦！", zhHant: "黑鮶魚因為眼睛又大又鼓，在日語裡叫「眼張（Mebaru）」喔！"),
        kidsQuiz: KidsFishQuiz(
            question: LocalizedText(ja: "メバルを さばく ときに さいしょに きをつける ことは どれかな？", en: "What should you watch out for FIRST when handling rockfish?", zhHans: "处理黑鲪鱼时，最先要注意什么？", zhHant: "處理黑鮶魚時，最先要注意什麼？"),
            choices: [
                LocalizedText(ja: "せビレの とがった トゲ", en: "Sharp spines on the dorsal fin", zhHans: "背鳍上的尖刺", zhHant: "背鰭上的尖刺"),
                LocalizedText(ja: "しっぽの いろ", en: "The color of the tail", zhHans: "尾巴的颜色", zhHant: "尾巴的顏色"),
                LocalizedText(ja: "うろこの かず", en: "Counting every scale", zhHans: "鱼鳞的数量", zhHant: "魚鱗的數量")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せビレや エラぶたに 鋭いトゲが あるから、さいしょに ハサミで とがった さきを きると あんぜんだよ！", en: "Snipping the sharp fin tips first keeps your hands safe!", zhHans: "背鳍和鳃盖有尖刺，先用剪刀剪掉刺尖就安全啦！", zhHant: "背鰭和鰓蓋有尖刺，先用剪刀剪掉刺尖就安全啦！")
        )
    )

    // MARK: - 2. イサキ（塩焼き・刺身）
    static let isaki = FishSpecies(
        id: "isaki",
        name: LocalizedText(ja: "イサキ", en: "Chicken Grunt", zhHans: "鸡鱼（伊佐木）", zhHant: "雞魚（伊佐木）"),
        subtitle: LocalizedText(ja: "梅雨〜夏の絶品！硬い背ビレとウロコに注意して捌こう", en: "Summer delicacy! Watch the stiff dorsal spines & firm scales", zhHans: "初夏极品！注意坚硬背刺与鱼鳞", zhHant: "初夏極品！注意堅硬背刺與魚鱗"),
        difficulty: .medium,
        isBeginnerRecommended: false,
        isProOnly: false,
        seasonMonths: [5, 6, 7, 8],
        themeHexColor: "#718096",
        safetyInfo: SafetyInfo(
            anisakisRisk: .medium,
            guttingUrgency: LocalizedText(
                ja: "夏場の魚なので釣ったら即氷締めし、帰宅後すぐに内臓を取り出してください。",
                en: "A summer-season fish—ice immediately on catch and gut promptly at home.",
                zhHans: "夏秋鱼类易变质，钓获后需立即冰镇，回家尽快去内脏。",
                zhHant: "夏秋魚類易變質，釣獲後需立即冰鎮，回家盡快去內臟。"
            ),
            rawEatingNote: LocalizedText(
                ja: "脂がのった梅雨イサキは刺身・炙りが最高ですが、アニサキス対策として腹身の薄皮と内臓周辺は目視確認しましょう。",
                en: "Great for sashimi and seared skin (aburi); visually inspect belly flesh for parasites.",
                zhHans: "梅雨季肥美的鸡鱼适合刺身或炙烤，请目视检查腹肉寄生虫。",
                zhHant: "梅雨季肥美的雞魚適合生魚片或炙燒，請目視檢查腹肉寄生蟲。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "背骨の血合いが濃いので、塩焼き用でも腹を開いて丁寧に洗い流しましょう。",
                en: "Flush out the dark bloodline along the spine carefully before grilling.",
                zhHans: "脊骨血合较浓，盐烤前也要剖腹仔细洗净。",
                zhHant: "脊骨血合較濃，鹽烤前也要剖腹仔細洗淨。"
            ),
            freshnessCheck: LocalizedText(
                ja: "体側にうっすら縞模様が残り、お腹が張っているものが新鮮です。",
                en: "Look for a plump belly and glossy skin.",
                zhHans: "挑选腹部饱满、鱼身有光泽的新鲜个体。",
                zhHant: "挑選腹部飽滿、魚身有光澤的新鮮個體。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "isaki-grilled",
                dishCategory: .grilled,
                additionalDishCategories: [.simmered],
                routeTitle: LocalizedText(ja: "ウロコ・ワタ取り（塩焼き用）", en: "Scale & Gut (Salt-Grilled)", zhHans: "去鳞净膛（盐烤用）", zhHant: "去鱗淨膛（鹽烤用）"),
                estimatedMinutes: 7,
                steps: [
                    FilletingStep(
                        id: "isaki-grill-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "硬いウロコを丁寧に取る", en: "Scale Thoroughly", zhHans: "彻底刮除硬鳞", zhHant: "徹底刮除硬鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "イサキはウロコが飛び散りやすいので、シンクの低い位置やポリ袋の中で尾から頭へしっかりこすり落とします。",
                            en: "Scale thoroughly inside a bag or deep sink from tail to head, as scales scatter easily.",
                            zhHans: "鸡鱼鱼鳞易飞溅，建议在水槽低处或袋内从尾向头刮净。",
                            zhHant: "雞魚魚鱗易飛濺，建議在水槽低處或袋內從尾向頭刮淨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背ビレのトゲに注意しながら、包丁の背またはウロコ取りでヒレ際までウロコを引きます。",
                            en: "Scrape scales up to the fins while avoiding the stiff dorsal spines.",
                            zhHans: "避开背鳍硬刺，用刀背或刮鳞器将鱼鳍边缘也刮净。",
                            zhHant: "避開背鰭硬刺，用刀背或刮鱗器將魚鰭邊緣也刮淨。"
                        ),
                        tip: LocalizedText(ja: "背ビレの先を先にハサミで切っておくと手が安全です。", en: "Snip dorsal fin tips first to protect your hands.", zhHans: "先剪掉背鳍尖端更安全。", zhHant: "先剪掉背鰭尖端更安全。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "寝かせ 15°", en: "Flat 15°", zhHans: "平放 15°", zhHant: "平放 15°"),
                            cutInstruction: LocalizedText(ja: "背ビレを避けて尾→頭へ", en: "Tail to head, avoiding spines", zhHans: "避开背刺从尾向头刮", zhHant: "避開背刺從尾向頭刮"),
                            allowsKitchenShears: false
                        ),
                        safetyAlert: LocalizedText(ja: "イサキの背ビレは硬く鋭いです。刺さると痛いのでトゲの向きに注意！", en: "Chicken grunt dorsal spines are very stiff and sharp!", zhHans: "鸡鱼背鳍刺非常坚硬锋利，请小心手部！", zhHant: "雞魚背鰭刺非常堅硬鋒利，請小心手部！")
                    ),
                    FilletingStep(
                        id: "isaki-grill-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "腹開きとエラ・内臓取り", en: "Gut & Remove Gills", zhHans: "剖腹去鳃和内脏", zhHant: "剖腹去鰓和內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "尻穴から胸ビレの間まで切り開き、エラと内臓を取り出して背骨の血合いを洗い流します。",
                            en: "Open the belly, remove gills and guts, and rinse out the bloodline.",
                            zhHans: "剖开腹部，取出鱼鳃和内脏并冲洗脊骨血合。",
                            zhHant: "剖開腹部，取出魚鰓和內臟並沖洗脊骨血合。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹を最小限に開いて内臓・エラを抜き、水気を拭き取ってから飾り包丁と振り塩をします。",
                            en: "Slit belly neatly, remove guts and gills, pat dry, score, and salt.",
                            zhHans: "俐落剖腹去鳃和内脏，擦干后划花刀并抹盐。",
                            zhHant: "俐落剖腹去鰓和內臟，擦乾後劃花刀並抹鹽。"
                        ),
                        tip: LocalizedText(ja: "ヒレに化粧塩をすると焦げずに綺麗に焼けます。", en: "Coat fins lightly with salt so they don't char on the grill.", zhHans: "鱼鳍抹点盐烤出来不易焦。", zhHant: "魚鰭抹點鹽烤出來不易焦。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "刃先 15°", en: "Tip 15°", zhHans: "刀尖 15°", zhHant: "刀尖 15°"),
                            cutInstruction: LocalizedText(ja: "内臓を傷つけず腹を開く", en: "Open belly without piercing guts", zhHans: "勿划破内脏剖开腹部", zhHant: "勿劃破內臟剖開腹部"),
                            allowsKitchenShears: true
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "isaki-sashimi",
                dishCategory: .sashimi,
                routeTitle: LocalizedText(ja: "三枚おろし（刺身・炙り用）", en: "3-Piece Fillet (Sashimi / Aburi)", zhHans: "三片切法（刺身・炙烤）", zhHant: "三片切法（生魚片・炙燒）"),
                estimatedMinutes: 10,
                steps: [
                    FilletingStep(
                        id: "isaki-sashimi-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ウロコ取り・頭落とし・水洗い", en: "Scale, Behead & Wash", zhHans: "刮鳞去头并洗净", zhHant: "刮鱗去頭並洗淨"),
                        beginnerInstruction: LocalizedText(
                            ja: "ウロコを取ったら胸ビレ後ろから頭を落とし、腹を開いて内臓・血合いを洗い流して水気を拭きます。",
                            en: "Scale, remove head behind pectoral fins, gut, wash bloodline, and pat dry.",
                            zhHans: "刮净鱼鳞，从胸鳍后去头，净膛洗净血合并擦干。",
                            zhHant: "刮淨魚鱗，從胸鰭後去頭，淨膛洗淨血合併擦乾。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "タスキ掛けに頭を落として内臓を抜き、塩水でさっと洗ってペーパーで水気を拭きます。",
                            en: "Behead diagonally, gut, rinse briefly, and wipe completely dry.",
                            zhHans: "斜切去头并净膛，快洗后彻底擦干水分。",
                            zhHant: "斜切去頭並淨膛，快洗後徹底擦乾水分。"
                        ),
                        tip: LocalizedText(ja: "炙り（焼き霜造り）にする場合は皮を残すので、ウロコを1枚も残さず取りましょう。", en: "Leave zero scales behind if searing the skin.", zhHans: "要做炙烤刺身时皮要保留，鱼鳞务必刮干净。", zhHant: "要做炙燒生魚片時皮要保留，魚鱗務必刮乾淨。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.headCut),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "斜め 45°", en: "Diagonal 45°", zhHans: "斜切 45°", zhHant: "斜切 45°"),
                            cutInstruction: LocalizedText(ja: "胸ビレ後ろから中骨を断つ", en: "Cut through spine behind fin", zhHans: "从胸鳍后切断脊骨", zhHant: "從胸鰭後切斷脊骨"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "isaki-sashimi-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "中骨に沿って三枚におろす", en: "3-Piece Fillet Along Spine", zhHans: "贴骨片成三片", zhHant: "貼骨片成三片"),
                        beginnerInstruction: LocalizedText(
                            ja: "背→腹の順に切り込みを入れ、中骨の上を滑らせて3枚におろします。",
                            en: "Cut back then belly along the ribs and glide across the spine.",
                            zhHans: "先背侧后腹侧入刀，沿脊骨滑切分成三片。",
                            zhHant: "先背側後腹側入刀，沿脊骨滑切分成三片。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "3段階で刃を進め、腹骨を断ちながら身を切り離します。",
                            en: "Advance in smooth strokes, severing rib joints cleanly.",
                            zhHans: "分段进刀贴骨片肉，切断腹骨根部。",
                            zhHant: "分段進刀貼骨片肉，切斷腹骨根部。"
                        ),
                        tip: LocalizedText(ja: "皮付きのままバーナーで皮目を炙ると香ばしさが倍増します。", en: "Torching the skin side unlocks amazing smoky richness.", zhHans: "保留鱼皮用喷枪炙烤表面，香气倍增。", zhHant: "保留魚皮用噴槍炙烤表面，香氣倍增。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水平 0°", en: "Flat 0°", zhHans: "水平 0°", zhHant: "水平 0°"),
                            cutInstruction: LocalizedText(ja: "骨の上を滑らせる", en: "Glide above the bone", zhHans: "沿骨滑切", zhHant: "沿骨滑切"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "isaki-sashimi-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "腹骨・血合い骨を取る", en: "Trim Belly & Pin Bones", zhHans: "去除腹刺与中间小刺", zhHant: "去除腹刺與中間小刺"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹骨を薄くすき取り、中央の血合い骨を骨抜きで抜いてから皮を引く（または炙る）と食べやすくなります。",
                            en: "Shave rib bones, pluck pin bones, then skin or sear.",
                            zhHans: "片除腹刺，用鱼骨夹拔净中间小刺后再去皮或炙烤。",
                            zhHant: "片除腹刺，用魚骨夾拔淨中間小刺後再去皮或炙燒。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "逆さ包丁で腹骨をすき、骨抜きで小骨を頭側へ引き抜きます。",
                            en: "Shave ribs cleanly and pull pin bones toward the head side.",
                            zhHans: "反握刀片除腹刺，向鱼头方向拔出小刺。",
                            zhHant: "反握刀片除腹刺，向魚頭方向拔出小刺。"
                        ),
                        tip: LocalizedText(ja: "皮を引くときは尾側から包丁を寝かせて引きます。", en: "Pull skin from tail to head with the blade held low.", zhHans: "去皮时刀刃放平从尾部推进。", zhHant: "去皮時刀刃放平從尾部推進。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "皮際 10°", en: "Low 10°", zhHans: "贴皮 10°", zhHant: "貼皮 10°"),
                            cutInstruction: LocalizedText(ja: "腹骨を薄くすき取る", en: "Shave rib bones thinly", zhHans: "薄片去腹刺", zhHant: "薄片去腹刺"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "isaki-rec-1",
                title: LocalizedText(ja: "イサキのなめろう風・香草パン粉焼き", en: "Herb-Crusted Baked Grunt", zhHans: "香草面包糠烤鸡鱼", zhHant: "香草麵包糠烤雞魚"),
                failureCase: LocalizedText(ja: "身が柔らかくて刺身が崩れた時", en: "When flesh is too soft to slice neatly", zhHans: "鱼肉太软切不成刺身时", zhHant: "魚肉太軟切不成生魚片時"),
                summary: LocalizedText(ja: "オリーブオイル・パン粉・粉チーズをのせてトースターで焼くだけ！", en: "Top with olive oil, breadcrumbs & parmesan and toast until golden.", zhHans: "撒上橄榄油、面包糠和芝士粉烤至金黄即可。", zhHant: "撒上橄欖油、麵包糠和起司粉烤至金黃即可。"),
                ingredients: LocalizedText(ja: "イサキ切り身、パン粉、粉チーズ、オリーブオイル、塩こしょう", en: "Grunt fillets, panko, parmesan, olive oil, salt & pepper", zhHans: "鸡鱼肉、面包糠、芝士粉、橄榄油、盐和黑胡椒", zhHant: "雞魚肉、麵包糠、起司粉、橄欖油、鹽和黑胡椒"),
                steps: LocalizedText(ja: "1. 塩こしょうした身に具材をのせる 2. トースターで8分焼く。", en: "1. Season fish and top with crumb mix. 2. Bake 8 min.", zhHans: "1. 鱼肉调味后铺上配料。2. 烤箱烤8分钟。", zhHant: "1. 魚肉調味後鋪上配料。2. 烤箱烤8分鐘。"),
                iconName: "stove.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .silverBlue, bodyShape: .standardOval, expectedAspectRatio: 2.7, rgbReference: [0.46, 0.50, 0.56]),
        knowledgeGuide: FishKnowledgeGuide(
            storageGuide: LocalizedText(ja: "内臓処理後、冷蔵で1〜2日。脂が多いため冷凍時は1枚ずつラップで密着させます。", en: "Fridge 1–2 days after gutting; wrap tightly individually before freezing.", zhHans: "去内脏后冷藏1～2天，油脂丰富冷冻时需逐片包紧。", zhHant: "去內臟後冷藏1～2天，油脂豐富冷凍時需逐片包緊。"),
            partsUsage: LocalizedText(ja: "真子・白子が入っていたら甘辛く煮付けると絶品です。", en: "Roe or milt can be simmered in sweet soy broth.", zhHans: "若有鱼籽或鱼白，红烧非常美味。", zhHant: "若有魚卵或魚白，紅燒非常美味。"),
            nutritionNote: LocalizedText(ja: "DHA・EPAが豊富で夏の体力回復におすすめです。", en: "Rich in omega-3 fatty acids (DHA/EPA).", zhHans: "富含DHA与EPA，适合夏季补充营养。", zhHant: "富含DHA與EPA，適合夏季補充營養。"),
            bestSeasonings: LocalizedText(ja: "わさび醤油・ポン酢・すだち・粗塩", en: "Wasabi soy, ponzu, sudachi citrus, sea salt", zhHans: "芥末酱油、橙醋、青柠、粗盐", zhHant: "山葵醬油、橙醋、青檸、粗鹽")
        ),
        acquisitionSources: [.beginnerFishing, .fishMarket],
        kidsFunFact: LocalizedText(ja: "イサキの こどもは「ウリボウ」って よばれて、イノシシの あかちゃん みたいな しまもようが あるんだよ！", en: "Baby chicken grunts have stripes like baby wild boars, so Japanese anglers call them 'Uribou'!", zhHans: "小鸡鱼身上有像小野猪一样的花纹，所以叫“小瓜猪（Uribou）”哦！", zhHant: "小雞魚身上有像小野豬一樣的花紋，所以叫「小瓜豬（Uribou）」喔！"),
        kidsQuiz: nil
    )

    // MARK: - 3. ヒラメ（五枚おろし）
    static let hirame = FishSpecies(
        id: "hirame",
        name: LocalizedText(ja: "ヒラメ", en: "Olive Flounder", zhHans: "牙鲆（比目鱼）", zhHant: "牙鮃（比目魚）"),
        subtitle: LocalizedText(ja: "憧れの五枚おろし！表裏のヌメリとエンガワをマスターしよう", en: "Master the classic 5-piece fillet & prized engawa fin muscle", zhHans: "挑战经典五片切法！掌握去黏液与取裙边肉技巧", zhHant: "挑戰經典五片切法！掌握去黏液與取裙邊肉技巧"),
        difficulty: .hard,
        isBeginnerRecommended: false,
        isProOnly: false,
        seasonMonths: [11, 12, 1, 2, 3],
        themeHexColor: "#8D6E63",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "釣り上げたらエラを切って血抜きし、鋭い歯に注意しながら氷冷して持ち帰りましょう。",
                en: "Bleed through the gills on catch and chill on ice—watch out for its sharp teeth!",
                zhHans: "钓获后剪鳃放血并冰镇，小心锋利牙齿！",
                zhHant: "釣獲後剪鰓放血並冰鎮，小心鋒利牙齒！"
            ),
            rawEatingNote: LocalizedText(
                ja: "刺身（薄造り・昆布締め）やエンガワが定番。ヌメリを塩や包丁でしっかり落とすと臭みが消えます。",
                en: "Classic sashimi & engawa fish. Scrape away all surface slime to keep flavor pure.",
                zhHans: "生鱼片与裙边肉极佳。彻底刮除表面黏液即可去腥。",
                zhHant: "生魚片與裙邊肉極佳。徹底刮除表面黏液即可去腥。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "中骨に沿った血合いは浅いため、内臓を取り除いた後に水でさっと洗えば十分です。",
                en: "Remove guts cleanly and rinse the small cavity thoroughly.",
                zhHans: "清理内脏后将腹腔冲洗干净即可。",
                zhHant: "清理內臟後將腹腔沖洗乾淨即可。"
            ),
            freshnessCheck: LocalizedText(
                ja: "裏側（白い面）が真っ白でツヤがあり、身に弾力があるものが新鮮です。",
                en: "Look for a bright, glossy white underside and firm body.",
                zhHans: "背面（白色面）洁白有光泽、肉质有弹性的为佳。",
                zhHant: "背面（白色面）潔白有光澤、肉質有彈性的為佳。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "hirame-sashimi",
                dishCategory: .sashimi,
                additionalDishCategories: [.fry, .grilled],
                routeTitle: LocalizedText(ja: "五枚おろし（刺身・エンガワ）", en: "5-Piece Fillet (Sashimi & Engawa)", zhHans: "五片切法（刺身・裙边）", zhHant: "五片切法（生魚片・裙邊）"),
                estimatedMinutes: 15,
                steps: [
                    FilletingStep(
                        id: "hirame-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ヌメリ・ウロコ取り（包丁の刃でこする）", en: "Scrape Slime & Tiny Scales", zhHans: "刮除黏液与细小鱼鳞", zhHant: "刮除黏液與細小魚鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "ヒラメのウロコは細かいので、包丁の刃先を軽く立てて尾から頭へこすり、ヌメリと一緒に落とします。",
                            en: "Use the knife edge gently from tail to head to scrape off tiny scales and surface slime.",
                            zhHans: "牙鲆鱼鳞细小，用刀刃轻立从尾向头将鱼鳞连同黏液一起刮除。",
                            zhHant: "牙鮃魚鱗細小，用刀刃輕立從尾向頭將魚鱗連同黏液一起刮除。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "表裏両面のヌメリと細かなウロコをすき取るようにこすり、真水で洗い流して水気を拭きます。",
                            en: "Scrape both sides cleanly, rinse briefly, and pat thoroughly dry.",
                            zhHans: "两面刮净黏液与细鳞后冲洗并擦干。",
                            zhHant: "兩面刮淨黏液與細鱗後沖洗並擦乾。"
                        ),
                        tip: LocalizedText(ja: "「左ヒラメに右カレイ」：腹を手前にして頭が左ならヒラメです。", en: "Eyes on the left when belly faces you = Hirame (flounder)!", zhHans: "口诀“左鲆右鲽”：鱼腹朝自己时鱼头在左就是牙鲆。", zhHant: "口訣「左鮃右鰈」：魚腹朝自己時魚頭在左就是牙鮃。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "立て気味 60°", en: "Upright 60°", zhHans: "立刀 60°", zhHant: "立刀 60°"),
                            cutInstruction: LocalizedText(ja: "表裏のヌメリとウロコをこする", en: "Scrape slime & fine scales both sides", zhHans: "刮除两面黏液和细鳞", zhHant: "刮除兩面黏液和細鱗"),
                            allowsKitchenShears: false
                        ),
                        safetyAlert: LocalizedText(ja: "ヒラメの口には鋭い歯があります！指を口に入れないよう注意してください。", en: "Flounder have sharp teeth—never put fingers inside the mouth!", zhHans: "牙鲆牙齿非常锋利！切勿将手指伸入鱼口。", zhHant: "牙鮃牙齒非常鋒利！切勿將手指伸入魚口。")
                    ),
                    FilletingStep(
                        id: "hirame-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭・内臓を取り除く", en: "Remove Head & Guts", zhHans: "去头与清理内脏", zhHant: "去頭與清理內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "目の後ろからカーブさせて頭を切り落とし、お腹の小さな内臓を取り出して洗います。",
                            en: "Cut in a curve behind the eyes to remove the head, then scoop out the small gut pocket and rinse.",
                            zhHans: "沿眼后弧形切下鱼头，掏出小型腹腔内脏并洗净。",
                            zhHant: "沿眼後弧形切下魚頭，掏出小型腹腔內臟並洗淨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "裏側の腹ビレの付け根から半円状に頭を切り落とし、内臓・血合いを水洗いします。",
                            en: "Make a curved cut behind the gill cover, remove guts, rinse, and pat dry.",
                            zhHans: "从鳃盖后弧形切下鱼头，清理内脏并洗净擦干。",
                            zhHant: "從鰓蓋後弧形切下魚頭，清理內臟並洗淨擦乾。"
                        ),
                        tip: LocalizedText(ja: "頭と骨は絶品の出汁が出るので捨てずにアラ汁に！", en: "Keep the head and frame for delicious clear soup stock.", zhHans: "鱼头和鱼骨非常鲜美，可留着煮汤。", zhHant: "魚頭和魚骨非常鮮美，可留著煮湯。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.headCut),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "カーブ切り", en: "Curved Cut", zhHans: "弧形切", zhHant: "弧形切"),
                            cutInstruction: LocalizedText(ja: "エラ蓋に沿って半円状に落とす", en: "Curved cut behind gill cover", zhHans: "沿鳃盖后弧形切断", zhHant: "沿鰓蓋後弧形切斷"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "hirame-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "背側・腹側に分けて5枚におろす", en: "Fillet Both Sides into 5 Pieces", zhHans: "分背腹片下四片肉（五片切法）", zhHant: "分背腹片下四片肉（五片切法）"),
                        beginnerInstruction: LocalizedText(
                            ja: "中央の中骨ラインに沿って切れ目を入れ、背側と腹側の2枚ずつ（計4枚＋中骨1枚＝5枚）を切り離します。",
                            en: "Score down the center spine line, then peel off the upper and lower fillets on each side (4 fillets + frame = 5 pieces).",
                            zhHans: "沿中央主骨线划开，分别片下左右背腹共4片鱼肉与1片中骨。",
                            zhHant: "沿中央主骨線劃開，分別片下左右背腹共4片魚肉與1片中骨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "中央の側線から中骨まで切り込み、左右へ包丁を水平に滑らせて4枚の身を切り離します。エンガワの付け根までしっかり取るのがコツです。",
                            en: "Cut to the spine along the lateral line, glide flat toward both edges to lift 4 fillets including the engawa.",
                            zhHans: "沿侧线切至脊骨，向两侧平推片下含裙边的4片鱼肉。",
                            zhHant: "沿側線切至脊骨，向兩側平推片下含裙邊的4片魚肉。"
                        ),
                        tip: LocalizedText(ja: "ヒレの縁（エンガワ）がコリコリで一番の人気部位です。", en: "The fin muscle edge (engawa) is the prized crunchy part!", zhHans: "靠鱼鳍边缘的裙边肉口感脆爽，是最珍贵的部位。", zhHant: "靠魚鰭邊緣的裙邊肉口感脆爽，是最珍貴的部位。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水平 0°", en: "Flat 0°", zhHans: "水平 0°", zhHant: "水平 0°"),
                            cutInstruction: LocalizedText(ja: "中骨から外側へ滑らせる", en: "Glide from center spine outward", zhHans: "从中央脊骨向外平推", zhHant: "從中央脊骨向外平推"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "hirame-4",
                        stepNumber: 4,
                        title: LocalizedText(ja: "皮引きと薄造り", en: "Skin & Thin-Slice", zhHans: "去皮并薄切刺身", zhHant: "去皮並薄切生魚片"),
                        beginnerInstruction: LocalizedText(
                            ja: "皮を下にして尾側から包丁を寝かせて皮を引き、エンガワを分けてから薄く削ぎ切りにします。",
                            en: "Skin from tail end with blade flat, separate engawa, and slice thinly.",
                            zhHans: "鱼皮朝下从尾部片去鱼皮，分离裙边后薄切装盘。",
                            zhHant: "魚皮朝下從尾部片去魚皮，分離裙邊後薄切裝盤。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "皮目を引いて薄造りまたは昆布締め用に切り分けます。",
                            en: "Skin cleanly and slice thinly for sashimi or kombu curing.",
                            zhHans: "片净鱼皮后切成薄片或做昆布腌。",
                            zhHant: "片淨魚皮後切成薄片或做昆布醃。"
                        ),
                        tip: LocalizedText(ja: "お皿が透けるくらいの薄造りにすると甘みと歯ごたえが最高です。", en: "Slice thin enough to see the plate pattern underneath.", zhHans: "切到能隐约透出盘花纹的厚度，口感最好。", zhHant: "切到能隱約透出盤花紋的厚度，口感最好。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "皮際 10°", en: "Low 10°", zhHans: "贴皮 10°", zhHant: "貼皮 10°"),
                            cutInstruction: LocalizedText(ja: "皮を引いて身を外す", en: "Slide blade between skin and flesh", zhHans: "贴皮推进去皮", zhHant: "貼皮推進去皮"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "hirame-rec-1",
                title: LocalizedText(ja: "ヒラメの昆布締め・ムニエル", en: "Kombu-Cured Flounder or Meunière", zhHans: "昆布腌牙鲆或黄油香煎", zhHant: "昆布醃牙鮃或奶油香煎"),
                failureCase: LocalizedText(ja: "薄造りが厚くなったり崩れた時", en: "When slices turned out uneven or thick", zhHans: "薄片切太厚或碎掉时", zhHant: "薄片切太厚或碎掉時"),
                summary: LocalizedText(ja: "昆布で挟んで1晩置けば料亭の味！厚めならバタームニエルも絶品です。", en: "Wrap in kombu overnight for umami sashimi, or pan-sear in butter.", zhHans: "用昆布夹住冷藏一晚即成料亭美味，块大则适合黄油香煎。", zhHant: "用昆布夾住冷藏一晚即成料亭美味，塊大則適合奶油香煎。"),
                ingredients: LocalizedText(ja: "ヒラメの身、出汁昆布、酒（またはバター・薄力粉）", en: "Flounder fillets, kombu kelp, sake (or butter & flour)", zhHans: "牙鲆鱼肉、昆布、清酒（或黄油、面粉）", zhHant: "牙鮃魚肉、昆布、清酒（或奶油、麵粉）"),
                steps: LocalizedText(ja: "1. 酒で拭いた昆布で身を挟む 2. ラップして冷蔵で半日〜1晩置く。", en: "1. Wipe kombu with sake and sandwich fillets. 2. Chill overnight.", zhHans: "1. 用沾清酒的昆布夹住鱼肉。2. 包好冷藏一晚。", zhHant: "1. 用沾清酒的昆布夾住魚肉。2. 包好冷藏一晚。"),
                iconName: "sparkles"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .brownFlat, bodyShape: .flatDiamond, expectedAspectRatio: 1.75, rgbReference: [0.55, 0.43, 0.39]),
        knowledgeGuide: FishKnowledgeGuide(
            storageGuide: LocalizedText(ja: "5枚におろしてキッチンペーパーとラップで包み、冷蔵2〜3日（熟成して旨味が増します）。", en: "Store filleted and wrapped in fridge for 2–3 days (aging deepens umami).", zhHans: "片成五片后用纸巾包裹冷藏2～3天，稍微熟成更鲜美。", zhHant: "片成五片後用紙巾包裹冷藏2～3天，稍微熟成更鮮美。"),
            partsUsage: LocalizedText(ja: "エンガワは炙り寿司、中骨と頭は潮汁や唐揚げに無駄なく使えます。", en: "Use engawa for seared nigiri and bones for soup or karaage.", zhHans: "裙边做炙烤寿司，鱼骨煮汤或油炸。", zhHant: "裙邊做炙燒壽司，魚骨煮湯或油炸。"),
            nutritionNote: LocalizedText(ja: "皮やエンガワにコラーゲンが豊富。白身で低脂肪な高級魚です。", en: "Rich in collagen around the engawa; lean, high-protein white fish.", zhHans: "裙边富含胶原蛋白，肉质低脂高蛋白。", zhHant: "裙邊富含膠原蛋白，肉質低脂高蛋白。"),
            bestSeasonings: LocalizedText(ja: "もみじおろし・ポン酢・塩すだち", en: "Spicy grated radish, ponzu, salt & citrus", zhHans: "辣萝卜泥、橙醋、海盐青柠", zhHant: "辣蘿蔔泥、橙醋、海鹽青檸")
        ),
        acquisitionSources: [.beginnerFishing, .fishMarket],
        kidsFunFact: LocalizedText(ja: "ヒラメの あかちゃんは 普通の さかなみたいに りょうがわに 目が あるけど、おおきくなると 左がわに 2つ ならぶんだよ！", en: "Baby flounders have one eye on each side, then one eye migrates as they grow!", zhHans: "小牙鲆刚出生时眼睛长在两侧，长大后两只眼会移到同一侧哦！", zhHant: "小牙鮃剛出生時眼睛長在兩側，長大後兩隻眼會移到同一側喔！"),
        kidsQuiz: nil
    )

    // MARK: - 4. スズキ（シーバス・ムニエル/刺身）
    static let suzuki = FishSpecies(
        id: "suzuki",
        name: LocalizedText(ja: "スズキ（シーバス）", en: "Japanese Sea Bass", zhHans: "日本海鲈鱼", zhHant: "日本海鱸魚"),
        subtitle: LocalizedText(ja: "大物ターゲット！エラ蓋のトゲと皮引きで臭みゼロの白身に", en: "Trophy catch! Mind the gill plate edges & skin cleanly", zhHans: "路亚热门大物！小心鳃盖利刃，去皮去腥变美味白肉", zhHant: "路亞熱門大物！小心鰓蓋利刃，去皮去腥變美味白肉"),
        difficulty: .medium,
        isBeginnerRecommended: false,
        isProOnly: false,
        seasonMonths: [6, 7, 8, 9, 10],
        themeHexColor: "#4A6FA5",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "釣ったらすぐ血抜き・氷締めを。大型でクーラーに入らない場合は現場で頭と内臓を落とすと鮮度が保てます。",
                en: "Bleed and ice immediately. If too large for your cooler, gut at the shore to preserve quality.",
                zhHans: "钓获后尽快放血冰镇。若鱼体太大，可在现场先去头去内脏保鲜。",
                zhHant: "釣獲後盡快放血冰鎮。若魚體太大，可在現場先去頭去內臟保鮮。"
            ),
            rawEatingNote: LocalizedText(
                ja: "洗い（冷水締め刺身）やポワレが絶品。皮目に河口域特有の匂いが残ることがあるため、刺身は皮を厚めに引くのがコツです。",
                en: "Skin can hold coastal odor—slice the skin off slightly thicker for sashimi, or sear crispy for poêlé.",
                zhHans: "海鲈鱼皮有时带少许海味，做刺身建议略厚去皮，或香煎至鱼皮酥脆。",
                zhHant: "海鱸魚皮有時帶少許海味，做生魚片建議略厚去皮，或香煎至魚皮酥脆。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "大きな魚ほど血合いが太いため、内臓除去後に腹腔を流水でよく洗い水気を拭き取ります。",
                en: "Flush out the thick bloodline along the spine and wipe completely dry.",
                zhHans: "大型鱼血合较粗，净膛后务必洗净并彻底擦干。",
                zhHant: "大型魚血合較粗，淨膛後務必洗淨並徹底擦乾。"
            ),
            freshnessCheck: LocalizedText(
                ja: "エラが鮮やかな赤色で、銀色のウロコに張りがあるものが良品です。",
                en: "Check for bright red gills and tight silvery scales.",
                zhHans: "鱼鳃鲜红、银鳞紧实有光泽的为佳。",
                zhHant: "魚鰓鮮紅、銀鱗緊實有光澤的為佳。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "suzuki-three-piece",
                dishCategory: .grilled,
                additionalDishCategories: [.sashimi, .fry],
                routeTitle: LocalizedText(ja: "三枚おろし（ムニエル・刺身用）", en: "3-Piece Fillet (Meunière / Sashimi)", zhHans: "三片切法（香煎・刺身）", zhHant: "三片切法（香煎・生魚片）"),
                estimatedMinutes: 12,
                steps: [
                    FilletingStep(
                        id: "suzuki-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "大きなウロコ取り（エラ蓋に注意）", en: "Scale Carefully (Watch Gill Edges)", zhHans: "刮除大鱼鳞（小心鳃盖边缘）", zhHant: "刮除大魚鱗（小心鰓蓋邊緣）"),
                        beginnerInstruction: LocalizedText(
                            ja: "厚手の軍手かタオルで押さえながら、大きめのウロコ取りで尾から頭に向かってしっかり落とします。",
                            en: "Wear a glove or hold with a towel while scaling from tail to head.",
                            zhHans: "用毛巾或防滑手套按住鱼身，从尾向头刮除大鱼鳞。",
                            zhHant: "用毛巾或防滑手套按住魚身，從尾向頭刮除大魚鱗。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "エラ蓋がカミソリのように鋭いため、必ず布巾越しに押さえてウロコを引きます。",
                            en: "Hold firmly through a towel to avoid razor-sharp gill covers while scaling.",
                            zhHans: "鳃盖边缘如刀刃般锋利，务必隔着毛巾按住刮鳞。",
                            zhHant: "鰓蓋邊緣如刀刃般鋒利，務必隔著毛巾按住刮鱗。"
                        ),
                        tip: LocalizedText(ja: "シンクで飛び散らないよう大きめのビニール袋の中が安心です。", en: "Scale inside a large plastic bag to contain big scales.", zhHans: "鱼鳞较大易飞溅，放入大塑料袋内刮更干净。", zhHant: "魚鱗較大易飛濺，放入大塑膠袋內刮更乾淨。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "寝かせ 15°", en: "Low 15°", zhHans: "平放 15°", zhHant: "平放 15°"),
                            cutInstruction: LocalizedText(ja: "ヒレの際までしっかり落とす", en: "Scale cleanly up to the fins", zhHans: "刮净鱼鳍边缘鱼鳞", zhHant: "刮淨魚鰭邊緣魚鱗"),
                            allowsKitchenShears: false
                        ),
                        safetyAlert: LocalizedText(ja: "スズキのエラ蓋はカミソリのように鋭利です！軍手・タオル必須！", en: "Sea bass gill plates are razor sharp—use a towel or glove!", zhHans: "海鲈鱼鳃盖非常锋利！请戴手套或垫毛巾！", zhHant: "海鱸魚鰓蓋非常鋒利！請戴手套或墊毛巾！")
                    ),
                    FilletingStep(
                        id: "suzuki-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭・内臓を取り除き水洗い", en: "Remove Head, Guts & Wash", zhHans: "去头去内脏并洗净", zhHant: "去頭去內臟並洗淨"),
                        beginnerInstruction: LocalizedText(
                            ja: "胸ビレ後ろから斜めに切り込み、骨の関節で頭を外します。腹を開いて内臓・血合いを洗い流します。",
                            en: "Cut behind pectoral fins to separate the head at the joint, then gut and rinse the cavity.",
                            zhHans: "从胸鳍后斜切并在骨节处切下鱼头，剖腹清理内脏和血合。",
                            zhHant: "從胸鰭後斜切並在骨節處切下魚頭，剖腹清理內臟和血合。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "硬い中骨は出刃の根元で押し切り、内臓と血合いを取り除いて水気を拭き取ります。",
                            en: "Sever the thick spine with the heel of the knife, gut, rinse, and wipe completely dry.",
                            zhHans: "用刀根切断较粗脊骨，净膛洗净后彻底擦干。",
                            zhHant: "用刀根切斷較粗脊骨，淨膛洗淨後徹底擦乾。"
                        ),
                        tip: LocalizedText(ja: "腹腔をキッチンペーパーで徹底的に拭くと臭みが出ません。", en: "Dry the belly cavity thoroughly to prevent odor.", zhHans: "腹腔擦得越干越没有腥味。", zhHant: "腹腔擦得越乾越沒有腥味。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.headCut),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "斜め 45°", en: "Diagonal 45°", zhHans: "斜切 45°", zhHant: "斜切 45°"),
                            cutInstruction: LocalizedText(ja: "関節を狙って頭を落とす", en: "Target the neck joint to behead", zhHans: "对准骨节切下鱼头", zhHant: "對準骨節切下魚頭"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "suzuki-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "大名おろし・三枚おろし", en: "Fillet Along the Spine", zhHans: "沿骨片下两侧鱼肉", zhHant: "沿骨片下兩側魚肉"),
                        beginnerInstruction: LocalizedText(
                            ja: "背→腹の順に切れ目を入れ、中骨の上を滑らせて両側の身を切り離します。",
                            en: "Cut along back and belly, then glide over the spine to lift each fillet.",
                            zhHans: "先背侧后腹侧入刀，沿脊骨片下两侧鱼肉。",
                            zhHant: "先背側後腹側入刀，沿脊骨片下兩側魚肉。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "大きな魚体なので、背と腹のガイドラインを深めに入れてから中骨に沿って切り離します。",
                            en: "Score deeply along back and belly first, then separate cleanly off the spine.",
                            zhHans: "鱼体较大，先在背腹切出较深导槽，再贴骨片下。",
                            zhHant: "魚體較大，先在背腹切出較深導槽，再貼骨片下。"
                        ),
                        tip: LocalizedText(ja: "ムニエル・フライ用なら皮付きのままでOKです！", en: "Keep the skin on if pan-searing or frying!", zhHans: "煎烤或油炸时保留鱼皮更香脆。", zhHant: "煎烤或油炸時保留魚皮更香脆。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水平 0°", en: "Flat 0°", zhHans: "水平 0°", zhHant: "水平 0°"),
                            cutInstruction: LocalizedText(ja: "背腹ガイド後、中骨に沿って滑らせる", en: "Score back & belly, then glide along spine", zhHans: "切出导槽后贴脊骨滑切", zhHant: "切出導槽後貼脊骨滑切"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "suzuki-4",
                        stepNumber: 4,
                        title: LocalizedText(ja: "腹骨・血合い骨・皮引き（刺身の場合）", en: "Trim Ribs, Pin Bones & Skin", zhHans: "去腹刺、小刺与剥皮", zhHant: "去腹刺、小刺與剝皮"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹骨をすき取り、中央の太い小骨を毛抜きで抜きます。刺身にする場合は皮目を引いて仕上げます。",
                            en: "Shave rib bones, pull thick pin bones, and skin if making sashimi.",
                            zhHans: "片净腹刺，拔除中间较粗鱼刺；做刺身时去皮切片。",
                            zhHant: "片淨腹刺，拔除中間較粗魚刺；做生魚片時去皮切片。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨をすき、刺身用は皮を引いた後に塩を振って冷水で「スズキの洗い」にしても絶品です。",
                            en: "Shave ribs, skin cleanly, and slice for sashimi or iced 'arai'.",
                            zhHans: "片净腹刺、去皮后切薄片，可做冰水洗刺身。",
                            zhHant: "片淨腹刺、去皮後切薄片，可做冰水洗生魚片。"
                        ),
                        tip: LocalizedText(ja: "切り身にして1切れずつ冷凍すると平日の夕飯に大活躍します。", en: "Freeze portioned fillets individually for quick weeknight meals.", zhHans: "切成鱼排逐块冷冻，平日做菜超方便。", zhHant: "切成魚排逐塊冷凍，平日做菜超方便。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "皮際 10°", en: "Low 10°", zhHans: "贴皮 10°", zhHant: "貼皮 10°"),
                            cutInstruction: LocalizedText(ja: "皮を引いて切り分ける", en: "Skin and portion fillets", zhHans: "去皮并分切鱼排", zhHant: "去皮並分切魚排"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "suzuki-rec-1",
                title: LocalizedText(ja: "スズキのチーズパン粉フライ", en: "Crispy Herb-Cheese Sea Bass Fry", zhHans: "芝士香草炸海鲈鱼排", zhHant: "起司香草炸海鱸魚排"),
                failureCase: LocalizedText(ja: "皮引きに失敗したり身が割れた時", en: "When skinning tore the fillet", zhHans: "去皮失败或鱼肉碎掉时", zhHant: "去皮失敗或魚肉碎掉時"),
                summary: LocalizedText(ja: "クセのない白身なので子どもも大好き！タルタルソースでどうぞ。", en: "Mild, flaky white fish kids love—serve with tartar sauce!", zhHans: "白肉鲜嫩无腥味，孩子们最爱！搭配塔塔酱绝配。", zhHant: "白肉鮮嫩無腥味，孩子們最愛！搭配塔塔醬絕配。"),
                ingredients: LocalizedText(ja: "スズキ切り身、パン粉、粉チーズ、卵、薄力粉", en: "Sea bass pieces, panko, parmesan, egg, flour", zhHans: "海鲈鱼块、面包糠、芝士粉、鸡蛋、面粉", zhHant: "海鱸魚塊、麵包糠、起司粉、雞蛋、麵粉"),
                steps: LocalizedText(ja: "1. 塩こしょうして衣をつける 2. 170℃で3〜4分揚げる。", en: "1. Season and bread. 2. Fry at 170°C for 3–4 min.", zhHans: "1. 调味裹粉糊和面包糠。2. 170℃炸3～4分钟。", zhHant: "1. 調味裹粉糊和麵包糠。2. 170℃炸3～4分鐘。"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .silverBlue, bodyShape: .slenderLong, expectedAspectRatio: 3.3, rgbReference: [0.29, 0.44, 0.65]),
        knowledgeGuide: FishKnowledgeGuide(
            storageGuide: LocalizedText(ja: "三枚におろしてキッチンペーパーで包み、冷蔵2〜3日、切り身で冷凍1ヶ月。", en: "Fridge 2–3 days wrapped in paper; freeze portioned up to 1 month.", zhHans: "片好后纸巾包裹冷藏2～3天，分装冷冻可存1个月。", zhHant: "片好後紙巾包裹冷藏2～3天，分裝冷凍可存1個月。"),
            partsUsage: LocalizedText(ja: "カマ（胸ビレ周り）は塩焼きにすると脂がのっていて絶品です。", en: "Grilled collar (kama) is rich and juicy.", zhHans: "鱼下巴肉质肥美，盐烤非常好吃。", zhHant: "魚下巴肉質肥美，鹽烤非常好吃。"),
            nutritionNote: LocalizedText(ja: "ビタミンDや良質なたんぱく質が豊富でヘルシーな白身魚です。", en: "High in vitamin D and lean protein.", zhHans: "富含维生素D与优质蛋白的低脂白肉。", zhHant: "富含維生素D與優質蛋白的低脂白肉。"),
            bestSeasonings: LocalizedText(ja: "バター・レモン・ハーブ・梅肉（洗い用）", en: "Butter, lemon, herbs, plum paste", zhHans: "黄油、柠檬、香草、梅子酱", zhHant: "奶油、檸檬、香草、梅子醬")
        ),
        acquisitionSources: [.beginnerFishing, .fishMarket],
        kidsFunFact: LocalizedText(ja: "スズキは おおきくなると なまえが かわる「出世魚（しゅっせうお）」だよ！セイゴ → フッコ → スズキ になるんだ。", en: "Japanese sea bass changes names as it grows: Seigo -> Fukko -> Suzuki!", zhHans: "日本海鲈鱼是“出世鱼”，长大过程中会三次改名：Seigo → Fukko → Suzuki！", zhHant: "日本海鱸魚是「出世魚」，長大過程中會三次改名：Seigo → Fukko → Suzuki！"),
        kidsQuiz: nil
    )

    // MARK: - 5. クロダイ（チヌ・刺身/塩焼き）
    static let kurodai = FishSpecies(
        id: "kurodai",
        name: LocalizedText(ja: "クロダイ（チヌ）", en: "Black Sea Bream", zhHans: "黑鲷", zhHant: "黑鯛"),
        subtitle: LocalizedText(ja: "堤防釣りの好敵手！硬いウロコと鋭い背ビレを攻略しよう", en: "Popular pier catch! Tackle tough scales & sharp spines safely", zhHans: "堤坝垂钓人气王！轻松应对硬鳞与硬刺", zhHant: "堤壩垂釣人氣王！輕鬆應對硬鱗與硬刺"),
        difficulty: .medium,
        isBeginnerRecommended: false,
        isProOnly: false,
        seasonMonths: [3, 4, 5, 10, 11],
        themeHexColor: "#2D3748",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "雑食性のため、釣ったらすぐに血抜き＆氷締めし、帰宅後すぐに内臓と黒い腹膜を取り除くと美味しく食べられます。",
                en: "Omnivorous—bleed & ice on catch, and remove guts + black belly lining promptly for clean taste.",
                zhHans: "因属杂食性鱼类，钓获后需立即放血冰镇，回家尽快掏净内脏与腹内黑膜。",
                zhHant: "因屬雜食性魚類，釣獲後需立即放血冰鎮，回家盡快掏淨內臟與腹內黑膜。"
            ),
            rawEatingNote: LocalizedText(
                ja: "寒い時期の「寒チヌ」は臭みがなく極上の刺身になります。夏場は塩焼きや鯛めし・煮付けも人気です。",
                en: "Winter 'Kan-Chinu' makes superb sashimi; summer catches shine grilled, simmered, or in sea bream rice.",
                zhHans: "冬季黑鲷肉甜无腥最适合刺身；夏秋季盐烤或做鲷鱼饭也很棒。",
                zhHant: "冬季黑鯛肉甜無腥最適合生魚片；夏秋季鹽烤或做鯛魚飯也很棒。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "腹腔内の黒い膜と背骨の血合いは臭みの原因になるため、ブラシでしっかり落とします。",
                en: "Scrub out the black lining and spine bloodline completely.",
                zhHans: "腹内黑膜与脊骨血合是腥味来源，需彻底刷净。",
                zhHant: "腹內黑膜與脊骨血合是腥味來源，需徹底刷淨。"
            ),
            freshnessCheck: LocalizedText(
                ja: "目が澄んで体表に銀黒のツヤがあるものを選びましょう。",
                en: "Look for clear eyes and glossy dark-silver scales.",
                zhHans: "眼球清澈、银黑体表有光泽的为佳。",
                zhHant: "眼球清澈、銀黑體表有光澤的為佳。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "kurodai-three-piece",
                dishCategory: .sashimi,
                additionalDishCategories: [.grilled, .simmered],
                routeTitle: LocalizedText(ja: "三枚おろし（刺身・鯛めし用）", en: "3-Piece Fillet (Sashimi / Tai-meshi)", zhHans: "三片切法（刺身・鲷鱼饭）", zhHant: "三片切法（生魚片・鯛魚飯）"),
                estimatedMinutes: 12,
                steps: [
                    FilletingStep(
                        id: "kurodai-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "硬いウロコを袋の中で取る", en: "Scale Tough Scales Inside Bag", zhHans: "在袋内刮除硬鳞", zhHant: "在袋內刮除硬鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "タイの仲間でウロコが硬く飛びやすいので、大きなビニール袋の中でウロコ取りを使いしっかり落とします。",
                            en: "Use a scaler inside a large bag—its thick scales fly far!",
                            zhHans: "黑鲷鱼鳞坚硬易飞溅，请放入大塑料袋中用刮鳞器刮净。",
                            zhHant: "黑鯛魚鱗堅硬易飛濺，請放入大塑膠袋中用刮鱗器刮淨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背ビレの鋭いトゲを避けつつ、尾から頭へウロコを引きます。ヒレ先をハサミで切っておくと安全です。",
                            en: "Snip fin tips first if preferred, then scrape tough scales from tail to head.",
                            zhHans: "先剪掉背鳍尖刺更安全，从尾向头彻底刮除硬鳞。",
                            zhHant: "先剪掉背鰭尖刺更安全，從尾向頭徹底刮除硬鱗。"
                        ),
                        tip: LocalizedText(ja: "胸ビレ・エラの後ろのウロコが残りやすいので指で触って確認しましょう。", en: "Check behind pectoral fins by touch for missed scales.", zhHans: "胸鳍与鳃盖后方易漏刮，用手摸确认一下。", zhHant: "胸鰭與鰓蓋後方易漏刮，用手摸確認一下。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "寝かせ 15°", en: "Low 15°", zhHans: "平放 15°", zhHant: "平放 15°"),
                            cutInstruction: LocalizedText(ja: "ヒレの際までしっかり落とす", en: "Scrape firmly around fin bases", zhHans: "刮净鱼鳍根部硬鳞", zhHant: "刮淨魚鰭根部硬鱗"),
                            allowsKitchenShears: false
                        ),
                        safetyAlert: LocalizedText(ja: "クロダイの背ビレ・尻ビレのトゲは非常に硬く鋭いです！", en: "Watch out for the very stiff dorsal and anal fin spines!", zhHans: "黑鲷背鳍和臀鳍硬刺极其锋利！", zhHant: "黑鯛背鰭和臀鰭硬刺極其鋒利！")
                    ),
                    FilletingStep(
                        id: "kurodai-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭・内臓・黒い膜を落とす", en: "Behead, Gut & Scrub Black Lining", zhHans: "去头净膛并刷除黑膜", zhHant: "去頭淨膛並刷除黑膜"),
                        beginnerInstruction: LocalizedText(
                            ja: "胸ビレの後ろから頭を落とし、腹を開いて内臓と黒い腹膜・血合いをブラシで綺麗に洗い流します。",
                            en: "Remove head behind pectoral fins, open belly, and scrub out guts, black lining, and bloodline.",
                            zhHans: "从胸鳍后去头，剖腹刷净内脏、腹内黑膜和血合。",
                            zhHant: "從胸鰭後去頭，剖腹刷淨內臟、腹內黑膜和血合。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "中骨が硬いので出刃の根元で関節を切り、腹腔を丁寧に水洗いして水気を拭きます。",
                            en: "Cut spine cleanly at the joint with knife heel, wash cavity thoroughly, and pat dry.",
                            zhHans: "用刀根切断关节，彻底洗净腹腔并擦干。",
                            zhHant: "用刀根切斷關節，徹底洗淨腹腔並擦乾。"
                        ),
                        tip: LocalizedText(ja: "黒い膜を残さないことが、臭みをゼロにする最大のポイントです。", en: "Removing all black belly membrane is the secret to zero fishiness.", zhHans: "刮净腹内黑膜是去腥的最大秘诀。", zhHant: "刮淨腹內黑膜是去腥的最大秘訣。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.headCut),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "斜め 45°", en: "Diagonal 45°", zhHans: "斜切 45°", zhHant: "斜切 45°"),
                            cutInstruction: LocalizedText(ja: "胸ビレ後ろから頭を落とす", en: "Cut diagonally behind pectoral fin", zhHans: "从胸鳍后斜切去头", zhHant: "從胸鰭後斜切去頭"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "kurodai-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "中骨に沿って三枚におろす", en: "3-Piece Fillet", zhHans: "贴骨片成三片", zhHant: "貼骨片成三片"),
                        beginnerInstruction: LocalizedText(
                            ja: "背→腹の順に切り込みを入れ、硬い中骨に刃を沿わせて3枚におろします。",
                            en: "Score back then belly, and glide along the sturdy spine to separate both fillets.",
                            zhHans: "先背侧后腹侧入刀，沿坚硬脊骨片下两侧鱼肉。",
                            zhHant: "先背側後腹側入刀，沿堅硬脊骨片下兩側魚肉。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "骨が硬いので無理に力を入れず、骨の上を滑らせるように小刻みに切り進みます。",
                            en: "Let the blade glide cleanly along the hard bones without forcing.",
                            zhHans: "鱼骨较硬勿蛮力，顺着骨面小幅度平稳片下。",
                            zhHant: "魚骨較硬勿蠻力，順著骨面小幅度平穩片下。"
                        ),
                        tip: LocalizedText(ja: "骨が太いので、腹骨の付け根も1本ずつ確実に切ると身割れしません。", en: "Cut rib joints cleanly one by one so fillets stay intact.", zhHans: "逐根切断腹骨根部可防止鱼肉裂开。", zhHant: "逐根切斷腹骨根部可防止魚肉裂開。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水平 0°", en: "Flat 0°", zhHans: "水平 0°", zhHant: "水平 0°"),
                            cutInstruction: LocalizedText(ja: "中骨に沿って滑らせる", en: "Glide smoothly along the spine", zhHans: "贴脊骨平稳滑切", zhHant: "貼脊骨平穩滑切"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "kurodai-4",
                        stepNumber: 4,
                        title: LocalizedText(ja: "腹骨・皮引き（または湯霜造り）", en: "Trim Ribs & Skin (or Yushimo)", zhHans: "去腹刺并剥皮（或烫皮刺身）", zhHant: "去腹刺並剝皮（或燙皮生魚片）"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹骨を薄くすき取り、小骨を毛抜きで抜いて皮を引けば透き通る白身の完成です。",
                            en: "Shave ribs, pluck pin bones, and skin for crisp white sashimi.",
                            zhHans: "片净腹刺、拔出小刺并剥皮，即成晶莹白肉刺身。",
                            zhHant: "片淨腹刺、拔出小刺並剝皮，即成晶瑩白肉刺身。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "皮を引いて刺身に、または皮付きのまま熱湯を掛けて「湯霜造り」にすると皮の旨味も味わえます。",
                            en: "Skin for classic sashimi, or blanch skin-on in boiling water & ice ('yushimo').",
                            zhHans: "可去皮切片，或保留鱼皮淋沸水冰镇做成“汤霜刺身”。",
                            zhHant: "可去皮切片，或保留魚皮淋沸水冰鎮做成「湯霜生魚片」。"
                        ),
                        tip: LocalizedText(ja: "中骨と頭は焼いて「チヌ飯（炊き込みご飯）」にすると最高です！", en: "Grill the head and frame to make fragrant sea bream rice!", zhHans: "鱼头和鱼骨烤香后用来煮“黑鲷炊饭”超赞！", zhHant: "魚頭和魚骨烤香後用來煮「黑鯛炊飯」超讚！"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "皮際 10°", en: "Low 10°", zhHans: "贴皮 10°", zhHant: "貼皮 10°"),
                            cutInstruction: LocalizedText(ja: "皮を引いて身を外す", en: "Separate skin cleanly", zhHans: "贴皮推进去皮", zhHant: "貼皮推進去皮"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "kurodai-rec-1",
                title: LocalizedText(ja: "香ばしクロダイ鯛めし", en: "Black Sea Bream Rice", zhHans: "香烤黑鲷炊饭", zhHant: "香烤黑鯛炊飯"),
                failureCase: LocalizedText(ja: "身が崩れたり臭みが心配な時", en: "When fillets broke or worried about subtle odor", zhHans: "鱼肉切碎或担心有轻微海味时", zhHant: "魚肉切碎或擔心有輕微海味時"),
                summary: LocalizedText(ja: "塩焼きにした身とお米・出汁・しょうがを炊飯器に入れるだけ！", en: "Grill the fish, then cook with rice, dashi, and ginger in a rice cooker.", zhHans: "鱼肉盐烤后与大米、高汤、姜丝同煮即可。", zhHant: "魚肉鹽烤後與白米、高湯、薑絲同煮即可。"),
                ingredients: LocalizedText(ja: "クロダイ、米2合、白だし、酒、しょうが", en: "Sea bream, 2 cups rice, dashi, sake, ginger", zhHans: "黑鲷、大米2杯、白高汤、清酒、姜丝", zhHant: "黑鯛、白米2杯、白高湯、清酒、薑絲"),
                steps: LocalizedText(ja: "1. 魚に塩をしてこんがり焼く 2. 米と調味料の上にのせて炊飯し、骨を外して混ぜる。", en: "1. Salt and grill fish. 2. Cook on top of rice & broth, remove bones, fluff.", zhHans: "1. 鱼抹盐烤香。2. 放米和水上煮熟，剔骨拌匀。", zhHant: "1. 魚抹鹽烤香。2. 放米和水上煮熟，剔骨拌勻。"),
                iconName: "bowl.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .silverBlue, bodyShape: .tallRound, expectedAspectRatio: 2.2, rgbReference: [0.18, 0.22, 0.28]),
        knowledgeGuide: FishKnowledgeGuide(
            storageGuide: LocalizedText(ja: "ウロコ・内臓を取って冷蔵で2〜3日、切り身で冷凍2週間。", en: "Fridge 2–3 days after scaling & gutting; freeze 2 weeks.", zhHans: "去鳞净膛后冷藏2～3天，冷冻2周。", zhHant: "去鱗淨膛後冷藏2～3天，冷凍2週。"),
            partsUsage: LocalizedText(ja: "アラは焼き霜にして潮汁や炊き込みご飯の出汁に活用できます。", en: "Roasted bones add deep richness to clear soup or rice.", zhHans: "烤香后的鱼骨适合熬汤或煮炊饭。", zhHant: "烤香後的魚骨適合熬湯或煮炊飯。"),
            nutritionNote: LocalizedText(ja: "タウリンや良質なたんぱく質が豊富で疲労回復に役立ちます。", en: "Rich in taurine and lean protein.", zhHans: "富含牛磺酸与优质蛋白。", zhHant: "富含牛磺酸與優質蛋白。"),
            bestSeasonings: LocalizedText(ja: "わさび・塩すだち・しょうが・だし醤油", en: "Wasabi, salt & citrus, ginger, dashi soy", zhHans: "芥末、海盐青柠、姜丝、高汤酱油", zhHant: "山葵、海鹽青檸、薑絲、高湯醬油")
        ),
        acquisitionSources: [.beginnerFishing, .fishMarket],
        kidsFunFact: LocalizedText(ja: "クロダイは せいちょうすると おとこのこ から おんなのこ に せいべつが かわる ふしぎな さかなだよ！", en: "Amazing fact: Black sea bream start life as males and many change into females as they grow larger!", zhHans: "神奇吧！黑鲷小时候是雄性，长大后很多会变成雌性哦！", zhHant: "神奇吧！黑鯛小時候是雄性，長大後很多會變成雌性喔！"),
        kidsQuiz: nil
    )

    // MARK: - 6. アオリイカ（刺身・ゲソ天）
    static let aoriika = FishSpecies(
        id: "aoriika",
        name: LocalizedText(ja: "アオリイカ", en: "Bigfin Reef Squid", zhHans: "莱氏拟乌贼（软丝）", zhHant: "萊氏擬烏賊（軟絲）"),
        subtitle: LocalizedText(ja: "イカの王様！墨袋を破らずに抜いて極上ねっとり刺身に", en: "King of squid! Pull ink sac cleanly for silky-sweet sashimi", zhHans: "鱿鱼之王！不弄破墨袋轻松剥皮，品尝绵密甘甜刺身", zhHant: "花枝之王！不弄破墨袋輕鬆剝皮，品嚐綿密甘甜生魚片"),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [4, 5, 9, 10, 11],
        themeHexColor: "#805AD5",
        safetyInfo: SafetyInfo(
            anisakisRisk: .medium,
            guttingUrgency: LocalizedText(
                ja: "釣ったらジップロック等の袋に入れ、真水や氷に直接触れさせないよう冷やして持ち帰りましょう。",
                en: "Store inside a sealed bag on ice—never let freshwater or melting ice touch the squid directly!",
                zhHans: "装入密封袋放冰上保鲜，切勿让淡水或融冰直接接触鱿鱼！",
                zhHant: "裝入密封袋放冰上保鮮，切勿讓淡水或融冰直接接觸花枝！"
            ),
            rawEatingNote: LocalizedText(
                ja: "念のため刺身にする前に薄皮をしっかり剥き、光を透かして目視確認、または隠し包丁を入れると安心・美味です。",
                en: "Peel off both outer and inner thin membranes cleanly and score lightly for tender, safe sashimi.",
                zhHans: "切刺身前务必剥净内外两层薄膜并划花刀，既安全又软糯。",
                zhHant: "切生魚片前務必剝淨內外兩層薄膜並劃花刀，既安全又軟糯。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "墨袋を破らないよう指先で付け根をつまんでそっと外すのが一番のコツです。",
                en: "Pinch the base of the ink sac gently to detach it without bursting.",
                zhHans: "捏住墨袋根部轻轻取下，避免弄破染黑。",
                zhHant: "捏住墨袋根部輕輕取下，避免弄破染黑。"
            ),
            freshnessCheck: LocalizedText(
                ja: "透明感があり、触ると色が変化するほど鮮度の高いものが最高です。",
                en: "Translucent flesh with shifting pigment spots indicates peak freshness.",
                zhHans: "肉身透明、触碰会变色的是极品鲜度。",
                zhHant: "肉身透明、觸碰會變色的是極品鮮度。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "aoriika-sashimi",
                dishCategory: .sashimi,
                additionalDishCategories: [.fry, .simmered],
                routeTitle: LocalizedText(ja: "胴開き・薄皮むき（刺身・ゲソ揚げ）", en: "Mantle Open & Peel (Sashimi / Fried)", zhHans: "剖筒剥膜（刺身・炸鱿鱼须）", zhHant: "剖筒剝膜（生魚片・炸花枝腳）"),
                estimatedMinutes: 8,
                steps: [
                    FilletingStep(
                        id: "aoriika-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "胴とワタを外し、墨袋と軟骨を抜く", en: "Pull Innards, Ink Sac & Quill", zhHans: "抽内脏、墨袋与透明软骨", zhHant: "抽內臟、墨袋與透明軟骨"),
                        beginnerInstruction: LocalizedText(
                            ja: "胴の中に指を入れて軟骨との繋がりを外し、足ごとそっと引き抜いて透明な軟骨（甲）を引き抜きます。",
                            en: "Slide finger inside the mantle to detach the connective tissue, gently pull out tentacles & guts, then pull out the clear plastic-like quill.",
                            zhHans: "手指伸入筒内剥开连接处，连同鱿鱼须轻轻抽出内脏，并抽去透明软骨。",
                            zhHant: "手指伸入筒內剝開連接處，連同花枝腳輕輕抽出內臟，並抽去透明軟骨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "軟骨に沿って指で剥がし、墨袋を破らないようワタを引き抜きます。ゲソは目の下で切り離し、クチバシを押し出します。",
                            en: "Detach gently along the quill without bursting the ink sac; cut tentacles below eyes and pop out the hard beak.",
                            zhHans: "顺着软骨剥开并小心不弄破墨袋拉出内脏；在眼下切下触须挤出硬嘴。",
                            zhHant: "順著軟骨剝開並小心不弄破墨袋拉出內臟；在眼下切下觸鬚擠出硬嘴。"
                        ),
                        tip: LocalizedText(ja: "水洗いは手早く！真水に長く浸けると甘みが抜けて白くなります。", en: "Rinse very briefly—soaking in freshwater dulls the sweetness.", zhHans: "冲洗动作要快！泡淡水久了甜味会流失。", zhHant: "沖洗動作要快！泡淡水久了甜味會流失。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.squidPull),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "指作業OK", en: "Hand Work OK", zhHans: "徒手即可", zhHant: "徒手即可"),
                            cutInstruction: LocalizedText(ja: "指を奥まで入れてそっと抜く", en: "Slide finger inside & pull gently", zhHans: "手指伸入轻柔抽出", zhHant: "手指伸入輕柔抽出"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(ja: "墨袋を破ると真っ黒になります！銀色の細長い袋はそっとつまんで外しましょう。", en: "Don't pop the silvery ink sac—pinch at its base to remove cleanly!", zhHans: "小心别弄破银色细长的墨袋！捏住根部轻取。", zhHant: "小心別弄破銀色細長的墨袋！捏住根部輕取。")
                    ),
                    FilletingStep(
                        id: "aoriika-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "エンペラ（耳）と表裏の薄皮をむく", en: "Peel Fins & Thin Membranes", zhHans: "剥除耳鳍与内外薄膜", zhHant: "剝除耳鰭與內外薄膜"),
                        beginnerInstruction: LocalizedText(
                            ja: "胴を開いて水気を拭き、キッチンペーパーを使うとヌルッと滑らずに表皮と内側の薄皮まで綺麗にむけます。",
                            en: "Split mantle open, pat dry, and grip the outer skin and inner membrane with paper towels to peel easily.",
                            zhHans: "剖开鱿鱼筒擦干，借助厨房纸防滑即可轻松撕净外皮与内侧薄膜。",
                            zhHant: "剖開花枝筒擦乾，借助廚房紙防滑即可輕鬆撕淨外皮與內側薄膜。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "エンペラを付け根から剥がし、乾いた布巾やペーパーで薄皮を3枚（外皮＋内外の薄皮）むきます。",
                            en: "Peel off side fins, then strip away outer skin and inner thin membranes using dry paper.",
                            zhHans: "撕下侧边耳鳍，用干纸巾防滑撕净外皮与内外薄膜。",
                            zhHant: "撕下側邊耳鰭，用乾紙巾防滑撕淨外皮與內外薄膜。"
                        ),
                        tip: LocalizedText(ja: "アオリイカの薄皮までむくと、驚くほど甘くねっとりした食感になります！", en: "Peeling the inner membrane unlocks incredible sweetness and tenderness!", zhHans: "把内层薄膜也剥掉，口感会变得无比绵密甘甜！", zhHant: "把內層薄膜也剝掉，口感會變得無比綿密甘甜！"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "ペーパー使用", en: "Use Paper Towel", zhHans: "用厨房纸辅助", zhHant: "用廚房紙輔助"),
                            cutInstruction: LocalizedText(ja: "薄皮をつまんで引き剥がす", en: "Pinch & peel thin membranes", zhHans: "捏住薄膜整片撕下", zhHant: "捏住薄膜整片撕下"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "aoriika-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "隠し包丁を入れて糸造り・そぎ切り", en: "Score Lightly & Slice", zhHans: "划细花刀并切片", zhHant: "劃細花刀並切片"),
                        beginnerInstruction: LocalizedText(
                            ja: "身の片面に細かい格子状の切り込み（隠し包丁）を入れてから細切りまたはそぎ切りにします。",
                            en: "Score tiny shallow crisscross lines on one side, then slice into strips or angled bites.",
                            zhHans: "在一面浅浅划出细密菱形花刀，再切条或斜切。",
                            zhHant: "在一面淺淺劃出細密菱形花刀，再切條或斜切。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "厚い身は繊維を断つように細かく隠し包丁を入れ、食べやすい幅に切り分けます。",
                            en: "Score finely across fibers to tenderize the thick flesh, then slice cleanly.",
                            zhHans: "肉厚处多划细花刀切断纤维，再切成适口大小。",
                            zhHant: "肉厚處多劃細花刀切斷纖維，再切成適口大小。"
                        ),
                        tip: LocalizedText(ja: "エンペラやゲソは塩焼きや唐揚げにすると家族みんな大喜び！", en: "Fins and tentacles make amazing crispy karaage or butter sauté!", zhHans: "耳鳍和鱿鱼须用来盐烤或炸鸡块风味炸，全家都超爱！", zhHant: "耳鰭和花枝腳用來鹽烤或酥炸，全家都超愛！"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "浅く 2mm", en: "Shallow 2mm", zhHans: "浅划 2mm", zhHant: "淺劃 2mm"),
                            cutInstruction: LocalizedText(ja: "表面に細かく隠し包丁を入れる", en: "Score shallow grid pattern", zhHans: "表面浅划细密花刀", zhHant: "表面淺劃細密花刀"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "aoriika-rec-1",
                title: LocalizedText(ja: "ゲソとエンペラのバター醤油炒め", en: "Butter Soy Squid Tentacles", zhHans: "黄油酱油炒鱿鱼须", zhHant: "奶油醬油炒花枝腳"),
                failureCase: LocalizedText(ja: "薄皮むきに疲れた時やゲソが余った時", en: "Leftover tentacles & fins or when tired of peeling", zhHans: "懒得剥皮或剩下的鱿鱼须与耳鳍", zhHant: "懶得剝皮或剩下的花枝腳與耳鰭"),
                summary: LocalizedText(ja: "フライパンでサッと炒めるだけ！おつまみにもご飯のお供にも最高。", en: "Quick stir-fry in butter and soy sauce—ready in 3 minutes!", zhHans: "下锅快炒3分钟，下酒下饭两相宜！", zhHant: "下鍋快炒3分鐘，下酒下飯兩相宜！"),
                ingredients: LocalizedText(ja: "イカ（ゲソ・エンペラ）、バター、醤油、にんにく", en: "Squid fins & tentacles, butter, soy sauce, garlic", zhHans: "鱿鱼须与耳鳍、黄油、酱油、大蒜", zhHant: "花枝腳與耳鰭、奶油、醬油、大蒜"),
                steps: LocalizedText(ja: "1. 食べやすく切る 2. バターで炒めて醤油を回し入れる。", en: "1. Cut into bite pieces. 2. Sear in butter, finish with soy.", zhHans: "1. 切小块。2. 黄油炒香后淋入酱油即可。", zhHant: "1. 切小塊。2. 奶油炒香後淋入醬油即可。"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .translucentWhite, bodyShape: .squidTube, expectedAspectRatio: 2.2, rgbReference: [0.85, 0.85, 0.90]),
        knowledgeGuide: FishKnowledgeGuide(
            storageGuide: LocalizedText(ja: "薄皮をむいてラップでぴったり包み、冷凍保存すると数ヶ月美味しく食べられます（冷凍でさらに柔らかくなります！）。", en: "Peel membranes and wrap tightly to freeze for months—freezing actually tenderizes squid!", zhHans: "剥膜后贴身包紧冷冻可存数月，冷冻后口感反而更软糯！", zhHant: "剝膜後貼身包緊冷凍可存數月，冷凍後口感反而更軟糯！"),
            partsUsage: LocalizedText(ja: "ゲソの吸盤は塩で揉んでぬめりを取ると食感が良くなります。", en: "Rub tentacles with salt to remove slime before cooking.", zhHans: "鱿鱼须吸盘用盐搓洗去黏液后口感更好。", zhHant: "花枝腳吸盤用鹽搓洗去黏液後口感更好。"),
            nutritionNote: LocalizedText(ja: "高タンパク・低カロリーでタウリンが非常に豊富です。", en: "High-protein, low-calorie, packed with taurine.", zhHans: "高蛋白低热量，富含牛磺酸。", zhHant: "高蛋白低熱量，富含牛磺酸。"),
            bestSeasonings: LocalizedText(ja: "わさび醤油・塩すだち・しょうが醤油", en: "Wasabi soy, salt & citrus, ginger soy", zhHans: "芥末酱油、海盐青柠、姜汁酱油", zhHant: "山葵醬油、海鹽青檸、薑汁醬油")
        ),
        acquisitionSources: [.beginnerFishing, .fishMarket],
        kidsFunFact: LocalizedText(ja: "アオリイカは さかなに にている けど、じつは 10ぽんの あしを もった イカの なかま！しゅんかんで 体の いろを かえられるんだよ。", en: "Bigfin reef squid can change their skin color in a flash like a chameleon!", zhHans: "莱氏拟乌贼像变色龙一样，能在瞬间改变身体颜色哦！", zhHant: "萊氏擬烏賊像變色龍一樣，能在瞬間改變身體顏色喔！"),
        kidsQuiz: nil
    )

    // MARK: - 7. サヨリ（刺身・天ぷら）
    static let sayori = FishSpecies(
        id: "sayori",
        name: LocalizedText(ja: "サヨリ", en: "Japanese Halfbeak", zhHans: "鱵鱼（针鱼）", zhHant: "鱵魚（水針魚）"),
        subtitle: LocalizedText(ja: "透き通る銀の貴婦人！腹の黒い膜を綺麗に取って上品な刺身に", en: "Silvery delicacy! Scrub out the black belly lining cleanly", zhHans: "晶莹剔透的银色鱼！清净腹内黑膜做成高雅刺身", zhHant: "晶瑩剔透的銀色魚！清淨腹內黑膜做成高雅生魚片"),
        difficulty: .medium,
        isBeginnerRecommended: false,
        isProOnly: false,
        seasonMonths: [2, 3, 4, 5, 10, 11],
        themeHexColor: "#63B3ED",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "傷みが早い魚です。氷水でしっかり冷やし、当日中に下処理しましょう。",
                en: "Perishable—keep iced tightly and clean the same day.",
                zhHans: "较易腐坏，需充分冰镇并于当天处理。",
                zhHant: "較易腐壞，需充分冰鎮並於當天處理。"
            ),
            rawEatingNote: LocalizedText(
                ja: "お腹の黒い膜（腹膜）を完全に落とせば生食も絶品。天ぷらもふわふわで子どもに人気です。",
                en: "Scrub out the black belly membrane completely for pristine sashimi, or fry into airy tempura.",
                zhHans: "彻底刮净腹内黑膜后生食极鲜，做天妇罗也非常松软美味。",
                zhHant: "徹底刮淨腹內黑膜後生食極鮮，做天婦羅也非常鬆軟美味。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "腹の黒い薄皮は指やキッチンペーパーでこするとスッと剥がれます。",
                en: "Rub the black belly lining gently with a paper towel—it peels away cleanly.",
                zhHans: "用厨房纸轻轻一擦，腹内黑膜就能干净脱落。",
                zhHant: "用廚房紙輕輕一擦，腹內黑膜就能乾淨脫落。"
            ),
            freshnessCheck: LocalizedText(
                ja: "細長い体がピンと張っていて、下顎の先端の赤みが鮮やかなものが新鮮です。",
                en: "Look for a firm body and bright red tip on the lower jaw.",
                zhHans: "鱼身挺拔、下颌尖端呈鲜红色的最为新鲜。",
                zhHant: "魚身挺拔、下顎尖端呈鮮紅色的最為新鮮。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "sayori-sashimi",
                dishCategory: .sashimi,
                additionalDishCategories: [.fry],
                routeTitle: LocalizedText(ja: "細身の三枚おろし・皮むき（刺身・天ぷら）", en: "Slender Fillet & Peel (Sashimi / Tempura)", zhHans: "细身三片切法与剥皮（刺身・天妇罗）", zhHant: "細身三片切法與剝皮（生魚片・天婦羅）"),
                estimatedMinutes: 9,
                steps: [
                    FilletingStep(
                        id: "sayori-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ウロコ・頭落とし・腹開きの黒膜取り", en: "Scale, Behead & Remove Black Lining", zhHans: "刮鳞去头并清净黑膜", zhHant: "刮鱗去頭並清淨黑膜"),
                        beginnerInstruction: LocalizedText(
                            ja: "指で優しくウロコをこすり落とし、頭を切って腹を裂き、内臓と黒い膜をペーパーで拭き取ります。",
                            en: "Rub off delicate scales gently by hand, remove head, open belly, and wipe out guts and black lining.",
                            zhHans: "用手轻搓掉细鳞，切头剖腹，用纸巾擦净内脏与腹内黑膜。",
                            zhHant: "用手輕搓掉細鱗，切頭剖腹，用紙巾擦淨內臟與腹內黑膜。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "細かいウロコを水の中で落とし、胸ビレ後ろから頭を切り、開いた腹の黒い膜を綺麗に洗います。",
                            en: "Wash off scales, behead behind pectoral fins, open belly, and rinse out the black membrane completely.",
                            zhHans: "水中去鳞，从胸鳍后去头，剖腹洗净所有黑膜。",
                            zhHant: "水中去鱗，從胸鰭後去頭，剖腹洗淨所有黑膜。"
                        ),
                        tip: LocalizedText(ja: "ここを綺麗にすると「サヨリの腹黒」も透き通る真っ白な身になります。", en: "Clean removal of the black lining makes the fillet crystal clear!", zhHans: "去净黑膜后鱼肉就会呈现晶莹剔透的雪白质感。", zhHant: "去淨黑膜後魚肉就會呈現晶瑩剔透的雪白質感。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "刃先 15°", en: "Tip 15°", zhHans: "刀尖 15°", zhHant: "刀尖 15°"),
                            cutInstruction: LocalizedText(ja: "頭を落とし、腹を開いて黒膜除去", en: "Behead & clean out black belly lining", zhHans: "去头剖腹并擦净黑膜", zhHant: "去頭剖腹並擦淨黑膜"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "sayori-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "中骨に沿って大名おろし", en: "Fillet Along Slender Spine", zhHans: "沿细长脊骨片肉", zhHant: "沿細長脊骨片肉"),
                        beginnerInstruction: LocalizedText(
                            ja: "細長い体なので、包丁を寝かせて頭側から尾へ向かって一気に滑らせる「大名おろし」が簡単です。",
                            en: "Hold blade flat and glide in one smooth stroke from head end to tail along the spine.",
                            zhHans: "鱼身细长，刀身放平从头向尾一刀片下最简单。",
                            zhHant: "魚身細長，刀身放平從頭向尾一刀片下最簡單。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "中骨の上をそっと滑らせて両身をおろし、腹骨を薄くすき取ります。",
                            en: "Glide gently along the thin spine on both sides, then shave rib bones thinly.",
                            zhHans: "轻柔贴着细脊骨片下两侧鱼肉，再片除腹刺。",
                            zhHant: "輕柔貼著細脊骨片下兩側魚肉，再片除腹刺。"
                        ),
                        tip: LocalizedText(ja: "天ぷら用なら中骨を外す「松葉おろし」や背開きでもOK！", en: "For tempura, simply remove the center spine and leave tail joined!", zhHans: "做天妇罗只需剔除中骨即可下锅炸。", zhHant: "做天婦羅只需剔除中骨即可下鍋炸。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水平 0°", en: "Flat 0°", zhHans: "水平 0°", zhHant: "水平 0°"),
                            cutInstruction: LocalizedText(ja: "頭側から尾へ一気に滑らせる", en: "One smooth stroke head to tail", zhHans: "从头向尾一次滑切", zhHant: "從頭向尾一次滑切"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "sayori-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "薄皮を手でむく（刺身仕上げ）", en: "Peel Skin by Hand", zhHans: "徒手剥除薄皮", zhHant: "徒手剝除薄皮"),
                        beginnerInstruction: LocalizedText(
                            ja: "サヨリの皮は薄いので、頭側の端を少しめくって指でつまみ、尾へ向かってスッと手で引き剥がせます！",
                            en: "Start peeling from the head end and strip the thin skin cleanly toward the tail by hand!",
                            zhHans: "鱵鱼皮很薄，从头端挑起一点，捏住即可整条徒手撕下！",
                            zhHant: "鱵魚皮很薄，從頭端挑起一點，捏住即可整條徒手撕下！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "頭側の皮を爪で少し引っ掛けて一気に尾側へ引き剥がし、お好みの幅で細切りにします。",
                            en: "Catch the skin edge at the head end, pull off smoothly, and slice.",
                            zhHans: "从头端撕下整张鱼皮后切成细条刺身。",
                            zhHant: "從頭端撕下整張魚皮後切成細條生魚片。"
                        ),
                        tip: LocalizedText(ja: "しょうが醤油で食べると上品な甘みが口に広がります。", en: "Enjoy with ginger soy sauce for delicate sweetness!", zhHans: "搭配姜汁酱油食用，清甜爽口！", zhHant: "搭配薑汁醬油食用，清甜爽口！"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "手でOK", en: "By Hand OK", zhHans: "徒手即可", zhHant: "徒手即可"),
                            cutInstruction: LocalizedText(ja: "頭側から尾側へ一気にむく", en: "Peel head to tail smoothly", zhHans: "从头向尾整条撕下", zhHant: "從頭向尾整條撕下"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "sayori-rec-1",
                title: LocalizedText(ja: "サヨリの梅しそロール天ぷら", en: "Plum & Shiso Halfbeak Tempura", zhHans: "梅子紫苏卷炸鱵鱼", zhHant: "梅子紫蘇捲炸鱵魚"),
                failureCase: LocalizedText(ja: "身が細くてボロボロになった時", en: "When thin fillets tore during skinning", zhHans: "鱼肉太细撕破时", zhHant: "魚肉太細撕破時"),
                summary: LocalizedText(ja: "大葉と梅肉を巻いて天ぷら衣で揚げるだけ！見た目も華やか。", en: "Roll with shiso leaf and plum paste, dip in batter, and fry crispy.", zhHans: "卷入紫苏叶和梅子酱裹糊油炸，色香味俱全！", zhHant: "捲入紫蘇葉和梅子醬裹糊油炸，色香味俱全！"),
                ingredients: LocalizedText(ja: "サヨリの身、大葉、梅肉、天ぷら粉", en: "Halfbeak fillets, shiso, plum paste, tempura batter", zhHans: "鱵鱼肉、紫苏叶、梅子酱、天妇罗粉", zhHant: "鱵魚肉、紫蘇葉、梅子醬、天婦羅粉"),
                steps: LocalizedText(ja: "1. 大葉・梅肉をのせて巻く 2. 180℃で1〜2分揚げる。", en: "1. Roll with shiso & plum. 2. Fry at 180°C for 1–2 min.", zhHans: "1. 铺紫苏梅酱卷起。2. 180℃炸1～2分钟。", zhHant: "1. 鋪紫蘇梅醬捲起。2. 180℃炸1～2分鐘。"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .silverBlue, bodyShape: .slenderLong, expectedAspectRatio: 4.5, rgbReference: [0.39, 0.70, 0.93]),
        knowledgeGuide: FishKnowledgeGuide(
            storageGuide: LocalizedText(ja: "黒膜と水気を取って冷蔵で1〜2日。細身なので早めに食べ切るのがベスト。", en: "Eat within 1–2 days after cleaning.", zhHans: "清理黑膜后冷藏1～2天，建议尽早食用。", zhHant: "清理黑膜後冷藏1～2天，建議盡早食用。"),
            partsUsage: LocalizedText(ja: "中骨は素揚げにして「骨せんべい」にするとカルシウム満点のおやつに！", en: "Deep-fry the thin spines into crispy bone crackers!", zhHans: "中骨油炸成脆骨饼，补钙又美味！", zhHant: "中骨油炸成脆骨餅，補鈣又美味！"),
            nutritionNote: LocalizedText(ja: "非常に低脂肪な白身魚で、お吸い物や天ぷらにも最適です。", en: "Ultra-lean white fish, great for soup and tempura.", zhHans: "极低脂白肉鱼，非常适合煮汤和天妇罗。", zhHant: "極低脂白肉魚，非常適合煮湯和天婦羅。"),
            bestSeasonings: LocalizedText(ja: "しょうが・すだち・梅肉・大葉", en: "Ginger, sudachi citrus, plum paste, shiso", zhHans: "姜末、青柠、梅子酱、紫苏", zhHant: "薑末、青檸、梅子醬、紫蘇")
        ),
        acquisitionSources: [.beginnerFishing, .fishMarket],
        kidsFunFact: LocalizedText(ja: "サヨリは 下あご だけが ビヨーンと 長くのびているのが チャームポイントだよ！", en: "Halfbeaks get their English name because only their lower jaw grows super long!", zhHans: "鱵鱼最大的特点就是只有下巴长得像针一样长哦！", zhHant: "鱵魚最大的特點就是只有下巴長得像針一樣長喔！")
    )

    // MARK: - 8. アイナメ（刺身・唐揚げ）
    static let ainame = FishSpecies(
        id: "ainame",
        name: LocalizedText(ja: "アイナメ", en: "Fat Greenling", zhHans: "六线鱼（黄鱼）", zhHant: "六線魚（黃魚）"),
        subtitle: LocalizedText(ja: "旨味たっぷりの白身！塩もみでヌメリを取っておろそう", en: "Rich white fish! Scrub away slime with salt before filleting", zhHans: "鲜美紧实白肉！先用盐搓去黏液再轻松三片切", zhHant: "鮮美緊實白肉！先用鹽搓去黏液再輕鬆三片切"),
        difficulty: .medium,
        isBeginnerRecommended: false,
        isProOnly: false,
        seasonMonths: [11, 12, 1, 2, 5, 6],
        themeHexColor: "#B7791F",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "根魚で丈夫ですが、釣ったら氷冷し当日中にヌメリと内臓を処理すると美味しくいただけます。",
                en: "Keep iced after catching and remove slime & guts the same day.",
                zhHans: "钓获后冰镇保鲜，当天去黏液与内脏最佳。",
                zhHant: "釣獲後冰鎮保鮮，當天去黏液與內臟最佳。"
            ),
            rawEatingNote: LocalizedText(
                ja: "ヌメリを塩でしっかり落とせば極上の刺身や焼き霜造りになります。骨が太いので唐揚げも人気です。",
                en: "Scrubbing slime with salt makes clean sashimi; frying or simmering is also delicious.",
                zhHans: "用盐搓净黏液后适合做刺身或炙烤，油炸也非常酥脆鲜美。",
                zhHant: "用鹽搓淨黏液後適合做生魚片或炙烤，油炸也非常酥脆鮮美。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "腹腔を洗う際に背骨の血合いを割り箸や歯ブラシで掻き出しましょう。",
                en: "Scrape out the spine bloodline cleanly while rinsing the belly.",
                zhHans: "洗净腹腔时顺便刷净脊骨血合。",
                zhHant: "洗淨腹腔時順便刷淨脊骨血合。"
            ),
            freshnessCheck: LocalizedText(
                ja: "体表がツヤツヤで目が澄み、身が硬く締まっているものが良品です。",
                en: "Look for firm flesh, glossy skin, and clear eyes.",
                zhHans: "挑选肉质紧实、体表有光泽、眼睛清澈的。",
                zhHant: "挑選肉質緊實、體表有光澤、眼睛清澈的。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "ainame-three-piece",
                dishCategory: .sashimi,
                additionalDishCategories: [.fry, .simmered],
                routeTitle: LocalizedText(ja: "ヌメリ取り・三枚おろし（刺身・唐揚げ）", en: "De-Slime & 3-Piece Fillet (Sashimi / Fry)", zhHans: "去黏液与三片切法（刺身・炸鱼）", zhHant: "去黏液與三片切法（生魚片・炸魚）"),
                estimatedMinutes: 11,
                steps: [
                    FilletingStep(
                        id: "ainame-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "塩もみでヌメリとウロコを取る", en: "Salt-Scrub Slime & Tiny Scales", zhHans: "用盐搓去黏液与细鳞", zhHant: "用鹽搓去黏液與細鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "体表のヌメリを塩大さじ1で軽く揉み洗いして落とし、小さなウロコを包丁の背でこすり取ります。",
                            en: "Rub body with a tablespoon of salt to wash off slime, then scrape tiny scales with knife back.",
                            zhHans: "撒一大勺盐搓洗体表黏液并冲净，再用刀背刮净细鳞。",
                            zhHant: "撒一大匙鹽搓洗體表黏液並沖淨，再用刀背刮淨細鱗。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "塩でヌメリを落としてから、包丁で細かいウロコを尾から頭へすき取るように落とします。",
                            en: "Salt-wash slime first, then scrape fine scales tail-to-head cleanly.",
                            zhHans: "先用盐洗净黏液，再从尾向头刮净细小鱼鳞。",
                            zhHant: "先用鹽洗淨黏液，再從尾向頭刮淨細小魚鱗。"
                        ),
                        tip: LocalizedText(ja: "ヌメリを取るとまな板の上で滑らなくなり、安全に捌けます！", en: "Removing slime keeps the fish from slipping on the cutting board!", zhHans: "去净黏液后鱼身不打滑，切起来更安全！", zhHant: "去淨黏液後魚身不打滑，切起來更安全！"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "寝かせ 15°", en: "Low 15°", zhHans: "平放 15°", zhHant: "平放 15°"),
                            cutInstruction: LocalizedText(ja: "塩もみ後、細かいウロコを取る", en: "Salt-wash, then scrape fine scales", zhHans: "盐洗后刮除细鳞", zhHant: "鹽洗後刮除細鱗"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "ainame-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭・内臓を取り除き水洗い", en: "Remove Head, Guts & Wash", zhHans: "去头净膛并洗净", zhHant: "去頭淨膛並洗淨"),
                        beginnerInstruction: LocalizedText(
                            ja: "胸ビレ後ろから頭を切り落とし、腹を開いて内臓と血合いを取り除き、水気をしっかり拭きます。",
                            en: "Behead behind pectoral fins, open belly, remove guts & bloodline, and pat dry.",
                            zhHans: "从胸鳍后去头，剖腹清理内脏和血合并擦干水分。",
                            zhHant: "從胸鰭後去頭，剖腹清理內臟和血合併擦乾水分。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胸ビレから斜めに頭を落とし、内臓・血合いを水洗いしてペーパーで水分を拭き取ります。",
                            en: "Cut head diagonally, wash cavity thoroughly, and wipe completely dry.",
                            zhHans: "斜切去头并彻底洗净腹腔，用厨房纸擦干。",
                            zhHant: "斜切去頭並徹底洗淨腹腔，用廚房紙擦乾。"
                        ),
                        tip: LocalizedText(ja: "胃袋が大きいので傷つけないように気をつけましょう。", en: "Careful not to puncture the large stomach when gutting.", zhHans: "鱼胃较大，剖腹时注意不要划破。", zhHant: "魚胃較大，剖腹時注意不要劃破。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.headCut),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "斜め 45°", en: "Diagonal 45°", zhHans: "斜切 45°", zhHant: "斜切 45°"),
                            cutInstruction: LocalizedText(ja: "胸ビレ後ろから頭を落とす", en: "Cut diagonally behind pectoral fin", zhHans: "从胸鳍后斜切去头", zhHant: "從胸鰭後斜切去頭"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "ainame-3",
                        stepNumber: 3,
                        title: LocalizedText(ja: "中骨に沿って三枚におろす", en: "3-Piece Fillet Along Spine", zhHans: "贴脊骨片成三片", zhHant: "貼脊骨片成三片"),
                        beginnerInstruction: LocalizedText(
                            ja: "背→腹の順に切れ目を入れ、中骨の上を滑らせて3枚におろします。",
                            en: "Cut back then belly, and glide along the spine to separate both fillets.",
                            zhHans: "先背侧后腹侧入刀，沿脊骨片下两侧鱼肉。",
                            zhHant: "先背側後腹側入刀，沿脊骨片下兩側魚肉。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "弾力のある身なので、切れ味の良い包丁でスッと中骨に沿って切り離します。",
                            en: "Firm, bouncy flesh—glide steadily along the spine to lift clean fillets.",
                            zhHans: "肉质富有弹性，沿脊骨平稳推进片下完整鱼肉。",
                            zhHant: "肉質富有彈性，沿脊骨平穩推進片下完整魚肉。"
                        ),
                        tip: LocalizedText(ja: "唐揚げ用なら皮付きのまま一口大に切るだけでOK！", en: "For karaage, leave skin on and cut into bite-size chunks!", zhHans: "做炸鱼块保留鱼皮直接切块下锅即可。", zhHant: "做炸魚塊保留魚皮直接切塊下鍋即可。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水平 0°", en: "Flat 0°", zhHans: "水平 0°", zhHant: "水平 0°"),
                            cutInstruction: LocalizedText(ja: "中骨に沿って滑らせる", en: "Glide smoothly along the spine", zhHans: "贴脊骨平稳滑切", zhHant: "貼脊骨平穩滑切"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "ainame-4",
                        stepNumber: 4,
                        title: LocalizedText(ja: "腹骨・血合い骨抜きと皮引き", en: "Trim Ribs, Pin Bones & Skin", zhHans: "去腹刺、拔小刺并去皮", zhHant: "去腹刺、拔小刺並去皮"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹骨を薄くすき取り、中央の太めの小骨を毛抜きでしっかり抜いてから皮を引きます。",
                            en: "Shave rib bones, pluck the thick pin bones thoroughly, and peel the skin.",
                            zhHans: "片净腹刺，用鱼骨夹拔除中间较粗小刺后再去皮。",
                            zhHant: "片淨腹刺，用魚骨夾拔除中間較粗小刺後再去皮。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "小骨が太いので一本ずつ確実に抜き、皮を引いて薄造りまたは湯霜造りにします。",
                            en: "Pull every pin bone cleanly, skin, and slice thinly.",
                            zhHans: "细心拔净所有小刺，去皮后切成薄片刺身。",
                            zhHant: "細心拔淨所有小刺，去皮後切成薄片生魚片。"
                        ),
                        tip: LocalizedText(ja: "小骨は指でなぞって確認しながら抜くと安心です。", en: "Run a finger along the center line to feel for any remaining pin bones.", zhHans: "用手轻摸中线确认，拔净小刺吃起来更放心。", zhHant: "用手輕摸中線確認，拔淨小刺吃起來更放心。"),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.skinning),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "皮際 10°", en: "Low 10°", zhHans: "贴皮 10°", zhHant: "貼皮 10°"),
                            cutInstruction: LocalizedText(ja: "皮を引いて仕上げる", en: "Skin cleanly", zhHans: "贴皮推进去皮", zhHant: "貼皮推進去皮"),
                            allowsKitchenShears: false
                        ),
                        safetyAlert: LocalizedText(ja: "アイナメは中央の小骨が太めです。子どもが食べる時は小骨をしっかり抜きましょう！", en: "Pin bones are thick—pluck carefully, especially for kids!", zhHans: "六线鱼中间小刺较粗，给小朋友吃时务必拔干净！", zhHant: "六線魚中間小刺較粗，給小朋友吃時務必拔乾淨！")
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "ainame-rec-1",
                title: LocalizedText(ja: "アイナメのサクサク唐揚げ", en: "Crispy Fat Greenling Karaage", zhHans: "香酥炸六线鱼块", zhHant: "香酥炸六線魚塊"),
                failureCase: LocalizedText(ja: "皮引きに失敗した時や小骨取りが大変な時", en: "When skinning slipped or you want a quick crispy dish", zhHans: "去皮失败或想快速做香脆热菜时", zhHant: "去皮失敗或想快速做香脆熱菜時"),
                summary: LocalizedText(ja: "片栗粉をまぶして揚げるだけ！外カリッ中フワッの絶品おかず。", en: "Dust with potato starch and fry until golden—crispy outside, fluffy inside!", zhHans: "裹上淀粉下锅炸，外酥里嫩超下饭！", zhHant: "裹上太白粉下鍋炸，外酥內嫩超下飯！"),
                ingredients: LocalizedText(ja: "アイナメ切り身、醤油、酒、しょうが、片栗粉", en: "Greenling chunks, soy sauce, sake, ginger, potato starch", zhHans: "六线鱼块、酱油、料酒、姜汁、淀粉", zhHant: "六線魚塊、醬油、米酒、薑汁、太白粉"),
                steps: LocalizedText(ja: "1. 下味に10分漬ける 2. 片栗粉をまぶして170℃で4分揚げる。", en: "1. Marinate 10 min. 2. Coat in starch and fry 4 min at 170°C.", zhHans: "1. 腌制10分钟。2. 裹淀粉170℃炸4分钟。", zhHant: "1. 醃製10分鐘。2. 裹太白粉170℃炸4分鐘。"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .brownFlat, bodyShape: .standardOval, expectedAspectRatio: 3.1, rgbReference: [0.72, 0.47, 0.12]),
        knowledgeGuide: FishKnowledgeGuide(
            storageGuide: LocalizedText(ja: "ヌメリと内臓を取って冷蔵で2日、切り身にして冷凍2週間。", en: "Fridge 2 days after de-sliming & gutting; freeze 2 weeks.", zhHans: "去黏液和内脏后冷藏2天，切块冷冻可存2周。", zhHant: "去黏液和內臟後冷藏2天，切塊冷凍可存2週。"),
            partsUsage: LocalizedText(ja: "アラからは澄んだ上品な出汁が出るため、お吸い物（葛たたき）に最高です。", en: "Frames make crystal-clear gourmet soup stock.", zhHans: "鱼骨鱼头熬出的高汤非常清澈鲜美。", zhHant: "魚骨魚頭熬出的高湯非常清澈鮮美。"),
            nutritionNote: LocalizedText(ja: "脂質が少なく消化が良いため、離乳食や回復食にも向いています。", en: "Lean and easy to digest.", zhHans: "脂肪含量低、易消化。", zhHant: "脂肪含量低、易消化。"),
            bestSeasonings: LocalizedText(ja: "もみじおろし・ポン酢・わさび・塩レモン", en: "Spicy grated radish, ponzu, wasabi, lemon salt", zhHans: "辣萝卜泥、橙醋、芥末、柠檬盐", zhHant: "辣蘿蔔泥、橙醋、山葵、檸檬鹽")
        ),
        acquisitionSources: [.beginnerFishing, .fishMarket],
        kidsFunFact: LocalizedText(ja: "アイナメは 岩のあいだに すんでいて、からだの いろを まわりの 岩に あわせて 変える ことができるんだよ！", en: "Fat greenlings live among rocks and camouflage their colors to match!", zhHans: "六线鱼住在礁石间，能根据周围岩石改变自己的颜色来伪装哦！", zhHant: "六線魚住在礁石間，能根據周圍岩石改變自己的顏色來偽裝喔！")
    )
}
