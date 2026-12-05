import Foundation

/// 拡張魚種マスターカタログ（前半5魚種：ブリ・カツオ・ホッケ・タラ・キンメダイ）
enum FishCatalogExtendedDataA {
    static let species: [FishSpecies] = [
        buri,
        katsuo,
        hokke,
        tara,
        kinmedai
    ]

    // MARK: - 9. ブリ / ハマチ
    static let buri = FishSpecies(
        id: "buri",
        name: LocalizedText(ja: "ブリ・ハマチ（イナダ）", en: "Yellowtail (Buri / Hamachi)", zhHans: "鰤鱼（黄尾鱼）", zhHant: "鰤魚（青甘）"),
        subtitle: LocalizedText(
            ja: "冬の味覚！柵の切り方・ぶり大根の霜降り・照り焼きの臭み抜きを完全網羅",
            en: "Winter favorite! Master sashimi slicing, blanching for Buri-Daikon & teriyaki prep",
            zhHans: "冬季美味！掌握鱼柳切法、萝卜炖鱼焯水去腥与照烧预处理",
            zhHant: "冬季美味！掌握魚柳切法、蘿蔔燉魚汆燙去腥與照燒前處理"
        ),
        difficulty: .medium,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [11, 12, 1, 2, 3],
        themeHexColor: "#2B59C3",
        safetyInfo: SafetyInfo(
            anisakisRisk: .medium,
            guttingUrgency: LocalizedText(
                ja: "切り身やアラは血が溜まりやすいため、調理直前に塩を振って10分置くか霜降り（熱湯かけ）をすると劇的に美味しくなります。",
                en: "Salt fillets for 10 min or blanch bones/trimmings with hot water before cooking to remove fishiness.",
                zhHans: "鱼块和鱼骨易留血腥味，烹调前撒盐静置10分钟或沸水淋烫效果极佳。",
                zhHant: "魚塊和魚骨易留血腥味，烹調前撒鹽靜置10分鐘或沸水淋燙效果極佳。"
            ),
            rawEatingNote: LocalizedText(
                ja: "刺身にする場合は必ず「刺身用（養殖または生食用）」の柵を使用してください。天然モノはブリ糸状虫やアニサキスの目視確認が必須です。",
                en: "Use sashimi-grade loins for raw dishes. Inspect wild yellowtail carefully for parasites.",
                zhHans: "生食请选用“刺身用”鱼柳，野生个体须目视检查寄生虫。",
                zhHant: "生食請選用「生魚片用」魚柳，野生個體須目視檢查寄生蟲。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "柵の中央にある赤黒い血合いは、刺身ならV字に軽く削ぐと上品な味に。ぶり大根のアラは熱湯をかけて冷水で血の塊を洗い落とします。",
                en: "Trim dark bloodline slightly for clean sashimi; blanch trimmings and rinse away clots for simmering.",
                zhHans: "刺身可轻削去深色血合；炖煮用的鱼骨用沸水烫后冷水洗净血块。",
                zhHant: "生魚片可輕削去深色血合；燉煮用的魚骨用沸水燙後冷水洗淨血塊。"
            ),
            freshnessCheck: LocalizedText(
                ja: "身に透明感があり、血合い部分が茶色く変色せず鮮やかな赤色の柵・切り身を選びましょう。",
                en: "Look for translucent flesh and bright red (not brownish) bloodlines.",
                zhHans: "挑选鱼肉透亮、血合呈鲜红色而非暗褐色的鱼块。",
                zhHant: "挑選魚肉透亮、血合呈鮮紅色而非暗褐色的魚塊。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "buri-daikon-prep",
                dishCategory: .simmered,
                routeTitle: LocalizedText(ja: "ぶり大根・照り焼き（塩振り＆霜降り下処理）", en: "Buri-Daikon & Teriyaki (Salt & Blanch)", zhHans: "萝卜炖鰤鱼・照烧（去腥预处理）", zhHant: "蘿蔔燉鰤魚・照燒（去腥前處理）"),
                estimatedMinutes: 12,
                steps: [
                    FilletingStep(
                        id: "buri-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "振り塩で10分置いて臭みを引き出す", en: "Salt & Rest 10 Min to Draw Out Odor", zhHans: "撒盐静置10分钟去腥", zhHant: "撒鹽靜置10分鐘去腥"),
                        beginnerInstruction: LocalizedText(
                            ja: "切り身やアラの両面に軽く塩を振り、10分置きます。浮き出た水分（ドリップ）が臭みの元なので、キッチンペーパーでしっかり拭き取ります。",
                            en: "Lightly salt both sides of fillets or trimmings and rest 10 min. Pat away all released moisture with paper towels.",
                            zhHans: "两面薄撒一层盐静置10分钟，用厨房纸彻底擦干渗出的腥水。",
                            zhHant: "兩面薄撒一層鹽靜置10分鐘，用廚房紙徹底擦乾滲出的腥水。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "アラは食べやすい大きさに割り、全体に振り塩をして10分置きます。",
                            en: "Portion trimmings cleanly, salt evenly, and rest 10 min.",
                            zhHans: "鱼头鱼骨切适口大小，均匀撒盐静置10分钟。",
                            zhHant: "魚頭魚骨切適口大小，均勻撒鹽靜置10分鐘。"
                        ),
                        tip: LocalizedText(
                            ja: "この10分を省かないだけで、お店レベルの照り焼き・ぶり大根になります！",
                            en: "This 10-minute salt rest is the #1 secret to restaurant-quality flavor!",
                            zhHans: "千万不要省略这10分钟，去腥效果天差地别！",
                            zhHant: "千萬不要省略這10分鐘，去腥效果天差地別！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "振り塩 10分タイマー", en: "10-Min Salt Rest", zhHans: "撒盐静置 10分钟", zhHant: "撒鹽靜置 10分鐘"),
                            cutInstruction: LocalizedText(ja: "出た水分をペーパーで完全拭き取り", en: "Pat away all moisture thoroughly", zhHans: "彻底吸干析出水分", zhHant: "徹底吸乾析出水分"),
                            allowsKitchenShears: true
                        ),
                        timerSeconds: 600
                    ),
                    FilletingStep(
                        id: "buri-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "熱湯をかけて冷水で洗う（霜降り）", en: "Hot Water Blanch & Cold Rinse", zhHans: "沸水淋烫后冷水洗净", zhHant: "沸水淋燙後冷水洗淨"),
                        beginnerInstruction: LocalizedText(
                            ja: "ザルにブリを並べて熱湯を全体へサッと回しかけ、表面が白くなったらすぐ冷水へ移します。残ったウロコや血の塊を指で優しく洗い流せば完璧！",
                            en: "Place fish in a colander, pour boiling water quickly until surface turns white, plunge into cold water, and rub away any remaining scales or blood clots.",
                            zhHans: "将鱼摆在漏篮中快速淋上沸水至表面发白，立即浸入冷水洗净残留血块与鱼鳞。",
                            zhHant: "將魚擺在濾網中快速淋上沸水至表面發白，立即浸入冷水洗淨殘留血塊與魚鱗。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "80〜90℃の湯にくぐらせて霜降りし、氷水で締めてウロコ・血合いを掃除します。",
                            en: "Blanch briefly in 85°C water, chill in ice water, and clean scales/clots.",
                            zhHans: "85℃热水快速焯烫后过冰水清理血污。",
                            zhHant: "85℃熱水快速汆燙後過冰水清理血污。"
                        ),
                        tip: LocalizedText(
                            ja: "照り焼きにする場合は霜降りは不要で、塩を拭いたあと小麦粉を薄くまぶして焼きます。",
                            en: "For teriyaki, skip blanching—just dust lightly with flour after patting dry.",
                            zhHans: "做照烧时无需焯水，擦干后拍薄粉直接煎即可。",
                            zhHant: "做照燒時無需汆燙，擦乾後拍薄粉直接煎即可。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁不要！熱湯5秒", en: "No Knife! 5s Blanch", zhHans: "无需动刀！沸水5秒", zhHant: "無需動刀！沸水5秒"),
                            cutInstruction: LocalizedText(ja: "表面が白くなったらすぐ冷水へ", en: "Transfer to cold water once white", zhHans: "表面变白立即过冷水", zhHant: "表面變白立即過冷水"),
                            allowsKitchenShears: true
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "buri-sashimi",
                dishCategory: .sashimi,
                routeTitle: LocalizedText(ja: "刺身の平造り（柵の引き切り）", en: "Sashimi Slicing (Hira-zukuri)", zhHans: "刺身平切（拉刀切法）", zhHant: "生魚片平切（拉刀切法）"),
                estimatedMinutes: 5,
                steps: [
                    FilletingStep(
                        id: "buri-sashimi-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "刃元から刃先へ一気に引き切る", en: "Slice Smoothly in One Pulling Motion", zhHans: "从刀根向刀尖一气拉切", zhHant: "從刀根向刀尖一氣拉切"),
                        beginnerInstruction: LocalizedText(
                            ja: "柵の右端から約1cm幅で、三徳包丁の刃元を当てて手前にスッと1回で引き切ります。ノコギリのように前後させないのがツヤツヤ刺身のコツ！",
                            en: "Starting from the right end, slice 1 cm thick in ONE smooth pulling stroke from heel to tip—avoid sawing back and forth!",
                            zhHans: "从鱼柳右端切约1cm厚，刀根落刀向自己一气拉切到底，切忌来回锯切！",
                            zhHant: "從魚柳右端切約1cm厚，刀根落刀向自己一氣拉切到底，切忌來回鋸切！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "柳刃または出刃で繊維を断つように1回で引き切り、右へ倒しながら盛り付けます。",
                            en: "Slice across the grain in one single clean pull.",
                            zhHans: "逆着纹理一刀拉切整齐摆盘。",
                            zhHant: "逆著紋理一刀拉切整齊擺盤。"
                        ),
                        tip: LocalizedText(
                            ja: "1切れごとにキッチンペーパーで刃の脂を拭くと、切り口がプロのように美しくなります。",
                            en: "Wipe fat off the blade between cuts for razor-clean edges.",
                            zhHans: "每切几片擦拭一次刀刃油脂，切面更光亮。",
                            zhHant: "每切幾片擦拭一次刀刃油脂，切面更光亮。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "1回で引き切る（90°）", en: "Single Pull Cut (90°)", zhHans: "一刀拉切（90°）", zhHant: "一刀拉切（90°）"),
                            cutInstruction: LocalizedText(ja: "刃元から刃先へ手前にスッと引く", en: "Pull smoothly from heel to tip", zhHans: "从刀根顺滑拉至刀尖", zhHant: "從刀根順滑拉至刀尖"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-buri-zuke",
                title: LocalizedText(ja: "濃厚ゴマ醤油のブリ漬け丼", en: "Sesame Soy Marinated Yellowtail Bowl", zhHans: "浓郁芝麻酱油渍鰤鱼盖饭", zhHant: "濃郁芝麻醬油漬鰤魚蓋飯"),
                failureCase: LocalizedText(ja: "刺身が分厚すぎ・形がバラバラになった", en: "Sashimi slices turned out uneven", zhHans: "刺身切得厚薄不均", zhHant: "生魚片切得厚薄不均"),
                summary: LocalizedText(ja: "不揃いな刺身はゴマと醤油ダレに10分漬けて丼にすれば、見た目も味も専門店級！", en: "Marinate uneven slices in sesame soy sauce for 10 min and serve over hot rice!", zhHans: "切不齐的鱼片用芝麻酱油腌10分钟盖饭，香浓无比！", zhHant: "切不齊的魚片用芝麻醬油醃10分鐘蓋飯，香濃無比！"),
                ingredients: LocalizedText(ja: "ブリの刺身、醤油大さじ2、みりん大さじ1、すりごま大さじ1、わさび", en: "Yellowtail, 2 tbsp soy, 1 tbsp mirin, 1 tbsp ground sesame, wasabi", zhHans: "鰤鱼片、酱油2大勺、味醂1大勺、熟芝麻粉1大勺、芥末", zhHant: "鰤魚片、醬油2大匙、味醂1大匙、熟芝麻粉1大匙、山葵"),
                steps: LocalizedText(ja: "1. 調味料を混ぜてブリを10分漬ける\n2. 温かいご飯にのせて刻み海苔とネギを散らす", en: "1. Marinate fish 10 min\n2. Serve over warm rice with nori & scallions", zhHans: "1. 拌匀酱汁腌渍10分钟\n2. 铺在热米饭上撒海苔葱花", zhHant: "1. 拌勻醬汁醃漬10分鐘\n2. 鋪在熱白飯上撒海苔蔥花"),
                iconName: "sparkles"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .silverBlue, bodyShape: .standardOval, expectedAspectRatio: 3.0, rgbReference: [0.60, 0.65, 0.70]),
        knowledgeGuide: FishKnowledgeGuide(
            storageGuide: LocalizedText(
                ja: "【冷蔵】ペーパーで水気を拭きラップ密着で1〜2日。\n【冷凍】照り焼きダレ（醤油・酒・みりん）に漬けて下味冷凍すると3週間ふっくら保てます。",
                en: "Fridge: Wrap tightly dry (1–2 days).\nFreezer: Freeze marinated in teriyaki sauce for up to 3 weeks.",
                zhHans: "【冷藏】吸干水分密封1-2天。\n【冷冻】用照烧汁腌渍冷冻可保鲜3周且不柴。",
                zhHant: "【冷藏】吸乾水分密封1-2天。\n【冷凍】用照燒汁醃漬冷凍可保鮮3週且不柴。"
            ),
            partsUsage: LocalizedText(
                ja: "カマ（エラ下）は塩焼きが絶品！背身は刺身や照り焼き、脂の乗った腹身はぶりしゃぶに最適です。",
                en: "Collar (kama) is amazing salt-grilled; back loin for teriyaki; fatty belly for shabu-shabu.",
                zhHans: "鱼下巴盐烤绝佳，鱼背做照烧，肥美鱼腹最适合涮锅。",
                zhHant: "魚下巴鹽烤絕佳，魚背做照燒，肥美魚腹最適合涮鍋。"
            ),
            nutritionNote: LocalizedText(
                ja: "青魚トップクラスのDHA・EPAとビタミンD・鉄分を含み、冬場の栄養補給に優秀です。",
                en: "Packed with DHA/EPA omega-3s, vitamin D, and iron.",
                zhHans: "富含顶级DHA/EPA、维生素D与铁质。",
                zhHant: "富含頂級DHA/EPA、維生素D與鐵質。"
            ),
            bestSeasonings: LocalizedText(
                ja: "大根おろし、ポン酢、ゆず胡椒、生姜、醤油・みりん・黒胡椒",
                en: "Grated daikon, ponzu, yuzu kosho, ginger, soy sauce, mirin",
                zhHans: "萝卜泥、柚子醋、柚子胡椒、生姜、酱油味醂",
                zhHant: "蘿蔔泥、柚子醋、柚子胡椒、生薑、醬油味醂"
            )
        )
    )

    // MARK: - 10. カツオ（鰹）
    static let katsuo = FishSpecies(
        id: "katsuo",
        name: LocalizedText(ja: "カツオ（初鰹・戻り鰹）", en: "Skipjack Tuna (Katsuo)", zhHans: "鲣鱼（木鱼）", zhHant: "鰹魚（煙仔虎）"),
        subtitle: LocalizedText(
            ja: "春はさっぱり初鰹、秋は脂の乗った戻り鰹！厚切り刺身＆フライパンたたき",
            en: "Lean in spring, rich in autumn—master thick sashimi & pan-seared Tataki",
            zhHans: "春季清爽、秋季肥美！厚切刺身与平底锅炙烤鲣鱼",
            zhHant: "春季清爽、秋季肥美！厚切生魚片與平底鍋炙燒鰹魚"
        ),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [4, 5, 6, 9, 10, 11],
        themeHexColor: "#8B1E3F",
        safetyInfo: SafetyInfo(
            anisakisRisk: .high,
            guttingUrgency: LocalizedText(
                ja: "カツオは温度が上がるとヒスタミン食中毒の原因になりやすいため、買ったらすぐ冷蔵庫（チルド室）へ入れ、当日中に食べ切りましょう。",
                en: "Keep strictly chilled to prevent histamine buildup and consume on the day of purchase.",
                zhHans: "鲣鱼升温易产生组胺引起食物中毒，买回请立即冰温冷藏并当天食用。",
                zhHant: "鰹魚升溫易產生組織胺引起食物中毒，買回請立即冰溫冷藏並當天食用。"
            ),
            rawEatingNote: LocalizedText(
                ja: "生食は必ず「刺身用・たたき用」の柵を使用し、切る際に白い糸状のアニサキスがいないか目視確認してください。",
                en: "Use sashimi-grade loins only and visually inspect slices for Anisakis.",
                zhHans: "生食须选刺身级鱼柳，切片时注意目视检查寄生虫。",
                zhHant: "生食須選生魚片級魚柳，切片時注意目視檢查寄生蟲。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "血合い部分は鉄分豊富ですが臭みが出やすいため、新鮮でない場合や苦手な方は薄く切り落とすと食べやすくなります。",
                en: "Trim away dark bloodline thinly if you prefer a milder flavor.",
                zhHans: "若介意腥味可将深暗血合薄薄切去。",
                zhHant: "若介意腥味可將深暗血合薄薄切去。"
            ),
            freshnessCheck: LocalizedText(
                ja: "赤身が鮮やかなルビー色で、パック底に赤いドリップが少ないものを選びましょう。",
                en: "Look for vivid ruby-red meat with minimal liquid in the pack.",
                zhHans: "挑选鱼肉呈鲜艳红宝石色、包装底部血水少者。",
                zhHant: "挑選魚肉呈鮮豔紅寶石色、包裝底部血水少者。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "katsuo-tataki",
                dishCategory: .namero,
                routeTitle: LocalizedText(ja: "カツオのたたき＆厚切り刺身", en: "Pan-Seared Tataki & Thick Slices", zhHans: "香煎炙烤鲣鱼与厚切", zhHant: "香煎炙燒鰹魚與厚切"),
                estimatedMinutes: 6,
                steps: [
                    FilletingStep(
                        id: "katsuo-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "皮目を強火で香ばしく焼き、すぐ氷水へ", en: "Sear Skin High-Heat & Ice-Bath", zhHans: "大火煎脆鱼皮后立即冰镇", zhHant: "大火煎脆魚皮後立即冰鎮"),
                        beginnerInstruction: LocalizedText(
                            ja: "キッチンペーパーで水分を拭き、油を薄く引いた強火のフライパンで皮目を30秒、他の面を10秒ずつ焼きます。焼けたらすぐ氷水に10秒浸して水気を拭きます。",
                            en: "Pat dry, sear skin-side 30 sec and other sides 10 sec each in a hot oiled pan, plunge into ice water for 10 sec, then pat dry.",
                            zhHans: "擦干水分，热锅强火先煎鱼皮30秒、其余面各10秒，立即浸冰水10秒后吸干。",
                            zhHant: "擦乾水分，熱鍋強火先煎魚皮30秒、其餘面各10秒，立即浸冰水10秒後吸乾。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "金串またはフライパンで表面を素早く炙り、氷水で締めてから水気を拭き取ります。",
                            en: "Sear rapidly over high heat, chill briefly in ice water, and pat completely dry.",
                            zhHans: "大火快炙表皮，冰水定型后彻底擦干。",
                            zhHant: "大火快炙表皮，冰水定型後徹底擦乾。"
                        ),
                        tip: LocalizedText(
                            ja: "カツオは他の魚より少し厚め（1.2〜1.5cm）に切ると食感と旨味が引き立ちます！",
                            en: "Slice slightly thicker (1.2–1.5 cm) than other sashimi for rich meaty texture!",
                            zhHans: "比一般刺身切厚一些（约1.5cm）口感最棒！",
                            zhHant: "比一般生魚片切厚一些（約1.5cm）口感最棒！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "厚切り 1.5cm（90°）", en: "Thick 1.5cm Slice", zhHans: "厚切 1.5cm（90°）", zhHant: "厚切 1.5cm（90°）"),
                            cutInstruction: LocalizedText(ja: "皮目を下にして一気に引き切る", en: "Skin-side down, slice in one pull", zhHans: "鱼皮朝下一刀拉切", zhHant: "魚皮朝下一刀拉切"),
                            allowsKitchenShears: false
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【ヒスタミン＆アニサキス注意】常温放置は厳禁です。食べる直前まで冷やし、切り口を目視確認してください。",
                            en: "KEEP CHILLED: Never leave at room temp (histamine risk) and visually inspect slices.",
                            zhHans: "【防组胺与寄生虫】严禁常温久放，食用前保持冷藏并目视检查切面。",
                            zhHant: "【防組織胺與寄生蟲】嚴禁常溫久放，食用前保持冷藏並目視檢查切面。"
                        ),
                        timerSeconds: 30
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-katsuo-tatsuta",
                title: LocalizedText(ja: "お肉みたい！カツオのニンニク竜田揚げ", en: "Steak-Like Garlic Soy Katsuo Bites", zhHans: "蒜香炸鲣鱼块", zhHant: "蒜香炸鰹魚塊"),
                failureCase: LocalizedText(ja: "火が通りすぎた・生食が不安になった", en: "Overcooked while searing or prefer cooked", zhHans: "煎过头或担心生食", zhHant: "煎過頭或擔心生食"),
                summary: LocalizedText(ja: "ニンニク醤油で下味をつけて揚げれば、まるでお肉のようにジューシー！", en: "Marinate in garlic-soy and fry—juicy like tender beef bites!", zhHans: "蒜泥酱油腌制裹粉油炸，口感堪比嫩牛肉！", zhHant: "蒜泥醬油醃製裹粉油炸，口感堪比嫩牛肉！"),
                ingredients: LocalizedText(ja: "カツオ、醤油・酒各大さじ1、おろしニンニク・生姜、片栗粉", en: "Katsuo, 1 tbsp each soy & sake, garlic, ginger, starch", zhHans: "鲣鱼、酱油/料酒各1大勺、蒜泥姜末、淀粉", zhHant: "鰹魚、醬油/米酒各1大匙、蒜泥薑末、太白粉"),
                steps: LocalizedText(ja: "1. 一口大にして下味に10分漬ける\n2. 片栗粉をまぶしてカリッと揚げる", en: "1. Cut bite-size & marinate 10 min\n2. Coat in starch and fry crisp", zhHans: "1. 切块腌10分钟\n2. 裹淀粉炸至金黄", zhHant: "1. 切塊醃10分鐘\n2. 裹太白粉炸至金黃"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .darkBlueStripe, bodyShape: .standardOval, expectedAspectRatio: 2.9, rgbReference: [0.45, 0.25, 0.30])
    )

    // MARK: - 11. ホッケ（真ホッケ）
    static let hokke = FishSpecies(
        id: "hokke",
        name: LocalizedText(ja: "ホッケ（真ホッケ）", en: "Atka Mackerel (Hokke)", zhHans: "远东多线鱼（花鱼）", zhHant: "花魚（多線魚）"),
        subtitle: LocalizedText(
            ja: "居酒屋の定番！生ホッケの背開き・フライ・塩焼き下処理",
            en: "Izakaya classic! Learn how to butterfly fresh Hokke for grilling or frying",
            zhHans: "居酒屋名菜！鲜花鱼背开、盐烤与油炸预处理",
            zhHant: "居酒屋名菜！鮮花魚背開、鹽烤與油炸前處理"
        ),
        difficulty: .medium,
        isBeginnerRecommended: false,
        isProOnly: false,
        seasonMonths: [9, 10, 11, 12, 1],
        themeHexColor: "#5C6B73",
        safetyInfo: SafetyInfo(
            anisakisRisk: .high,
            guttingUrgency: LocalizedText(
                ja: "生ホッケは鮮度低下が非常に早いため、買ったらすぐ内臓と頭を落として下処理します。",
                en: "Fresh Hokke spoils fast—gut and prep immediately after buying.",
                zhHans: "鲜花鱼极易变质，买回请立刻去头去内脏。",
                zhHant: "鮮花魚極易變質，買回請立刻去頭去內臟。"
            ),
            rawEatingNote: LocalizedText(
                ja: "【生食禁止】ホッケはアニサキス寄生率が非常に高いため、必ず中心部まで十分に加熱調理（塩焼き・フライ・煮付け）してください。",
                en: "DO NOT EAT RAW: Very high Anisakis rate—always cook thoroughly.",
                zhHans: "【严禁生食】寄生虫率极高，务必彻底加热熟食！",
                zhHant: "【嚴禁生食】寄生蟲率極高，務必徹底加熱熟食！"
            ),
            bloodlineHandling: LocalizedText(
                ja: "背骨の血合いを冷水で綺麗に洗い、酒を軽く振って水気を拭くと上品に焼き上がります。",
                en: "Rinse bloodline cleanly and splash lightly with sake before patting dry.",
                zhHans: "洗净血合并抹少许料酒去腥。",
                zhHant: "洗淨血合並抹少許米酒去腥。"
            ),
            freshnessCheck: LocalizedText(
                ja: "身に張りがあり、お腹がブヨブヨしていないものを選びましょう。",
                en: "Choose firm fish with taut, non-mushy bellies.",
                zhHans: "挑选鱼身紧实、鱼腹不发软者。",
                zhHant: "挑選魚身緊實、魚腹不發軟者。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "hokke-open",
                dishCategory: .grilled,
                routeTitle: LocalizedText(ja: "開き・塩焼き・フライ下処理", en: "Butterfly Open for Grilling / Frying", zhHans: "背开盐烤・油炸处理", zhHant: "背開鹽烤・油炸處理"),
                estimatedMinutes: 9,
                steps: [
                    FilletingStep(
                        id: "hokke-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "頭と内臓を取り、背中から開く", en: "Remove Head/Guts & Butterfly Open", zhHans: "去头去内脏并背开", zhHant: "去頭去內臟並背開"),
                        beginnerInstruction: LocalizedText(
                            ja: "ウロコをこすり落として頭と内臓を取り、中骨に沿って背中から大きく開きます。全体に塩を振って10分置き、水気を拭いて焼き上げましょう！",
                            en: "Scale, remove head/guts, butterfly open along the spine, salt for 10 min, pat dry, and grill thoroughly!",
                            zhHans: "刮鳞去头去内脏后沿主骨背开，撒盐静置10分钟擦干彻底烤熟！",
                            zhHant: "刮鱗去頭去內臟後沿主骨背開，撒鹽靜置10分鐘擦乾徹底烤熟！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "頭を割って開くか頭を落とし、背から中骨に沿って開いて血合いを洗います。",
                            en: "Butterfly along the spine, rinse bloodline, and salt before grilling.",
                            zhHans: "沿主骨背开洗净血合，撒盐烤制。",
                            zhHant: "沿主骨背開洗淨血合，撒鹽烤製。"
                        ),
                        tip: LocalizedText(
                            ja: "皮がフライパンにくっつきやすいので、クッキングシートを敷いて焼くと綺麗に仕上がります。",
                            en: "Grill on parchment paper in a frying pan so the skin never sticks.",
                            zhHans: "平底锅垫烘焙纸煎烤，鱼皮完整不粘锅。",
                            zhHant: "平底鍋墊烘焙紙煎烤，魚皮完整不黏鍋。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.backOpen),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "背開き・必ず加熱", en: "Back Open / Cook Well", zhHans: "背开・务必熟食", zhHant: "背開・務必熟食"),
                            cutInstruction: LocalizedText(ja: "中骨に沿って本のように開く", en: "Open flat along spine", zhHans: "沿主骨像翻书般展开", zhHant: "沿主骨像翻書般展開"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【生食厳禁】ホッケは必ず中心部までしっかり加熱してください。",
                            en: "COOK THOROUGHLY: Never serve Atka mackerel raw.",
                            zhHans: "【严禁生食】务必彻底加热至中心熟透。",
                            zhHant: "【嚴禁生食】務必徹底加熱至中心熟透。"
                        ),
                        timerSeconds: 600
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-hokke-chanchan",
                title: LocalizedText(ja: "ホッケの味噌バターちゃんちゃん焼き", en: "Miso Butter Vegetable Foil Bake", zhHans: "味噌黄油蔬菜焗花鱼", zhHant: "味噌奶油蔬菜焗花魚"),
                failureCase: LocalizedText(ja: "開いたときに身がボロボロになった", en: "Flesh crumbled when butterflying", zhHans: "背开时鱼肉散碎", zhHant: "背開時魚肉散碎"),
                summary: LocalizedText(ja: "キャベツ・玉ねぎ・味噌バターと一緒に蒸し焼きにすれば崩れた身も絶品！", en: "Steam-roast with cabbage, onion & miso butter—broken pieces taste amazing!", zhHans: "配卷心菜洋葱与味噌黄油焖烤，鲜甜下饭！", zhHant: "配高麗菜洋蔥與味噌奶油燜烤，鮮甜下飯！"),
                ingredients: LocalizedText(ja: "ホッケ、キャベツ、玉ねぎ、味噌大さじ2、みりん大さじ1、バター15g", en: "Hokke, cabbage, onion, 2 tbsp miso, 1 tbsp mirin, 15g butter", zhHans: "花鱼、卷心菜、洋葱、味噌2大勺、味醂1大勺、黄油15g", zhHant: "花魚、高麗菜、洋蔥、味噌2大匙、味醂1大匙、奶油15g"),
                steps: LocalizedText(ja: "1. フライパンに野菜とホッケをのせる\n2. 味噌ダレとバターをかけて蓋をし10分蒸し焼き", en: "1. Layer veggies & fish in pan\n2. Top with miso & butter, cover and steam 10 min", zhHans: "1. 锅中铺蔬菜与鱼肉\n2. 淋味噌酱和黄油加盖焖10分钟", zhHant: "1. 鍋中鋪蔬菜與魚肉\n2. 淋味噌醬和奶油加蓋燜10分鐘"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .brownFlat, bodyShape: .standardOval, expectedAspectRatio: 3.1, rgbReference: [0.42, 0.44, 0.45])
    )

    // MARK: - 12. タラ（真鱈）
    static let tara = FishSpecies(
        id: "tara",
        name: LocalizedText(ja: "タラ（真鱈・切り身）", en: "Pacific Cod (Tara)", zhHans: "真鳕鱼", zhHant: "真鱈魚"),
        subtitle: LocalizedText(
            ja: "冬の鍋・ムニエルの主役！水っぽい白身をプリッとさせる塩振り水抜きテク",
            en: "Winter hot-pot & meunière star—firm up moist cod fillets with salting prep",
            zhHans: "冬日火锅与香煎主角！盐渍去水让鳕鱼肉质紧实弹嫩",
            zhHant: "冬日火鍋與香煎主角！鹽漬去水讓鱈魚肉質緊實彈嫩"
        ),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [11, 12, 1, 2],
        themeHexColor: "#4A7C59",
        safetyInfo: SafetyInfo(
            anisakisRisk: .high,
            guttingUrgency: LocalizedText(
                ja: "タラは水分が多く臭みが出やすいため、調理前に必ず塩を振って10分置き水気を抜きます。",
                en: "Cod holds lots of water—salt 10 min before cooking and blot dry.",
                zhHans: "鳕鱼含水量高易有腥味，烹调前请撒盐静置10分钟去水。",
                zhHant: "鱈魚含水量高易有腥味，烹調前請撒鹽靜置10分鐘去水。"
            ),
            rawEatingNote: LocalizedText(
                ja: "【加熱必須】生タラは寄生虫リスクが高いため、鍋・ホイル焼き・ムニエル・フライ等で中心まで十分に加熱してください。",
                en: "MUST COOK: Always cook fresh cod thoroughly in hot pot, baked, or pan-seared.",
                zhHans: "【必须熟食】鲜鳕鱼寄生虫风险高，请彻底煮熟或煎熟。",
                zhHant: "【必須熟食】鮮鱈魚寄生蟲風險高，請徹底煮熟或煎熟。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "鍋に入れる場合は熱湯にくぐらせる（霜降り）とスープが濁らず上品に仕上がります。",
                en: "Quickly blanch before adding to hot pot to keep broth crystal-clear.",
                zhHans: "下火锅前先用沸水快速焯烫，汤底清澈无腥味。",
                zhHant: "下火鍋前先用沸水快速汆燙，湯底清澈無腥味。"
            ),
            freshnessCheck: LocalizedText(
                ja: "白身に乳白色のツヤと透明感があり、パック内にドリップが出ていないものが新鮮です。",
                en: "Choose glossy pearly-white fillets with no excess liquid in tray.",
                zhHans: "鱼肉洁白有光泽、包装无积水者新鲜。",
                zhHant: "魚肉潔白有光澤、包裝無積水者新鮮。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "tara-hotpot",
                dishCategory: .hotpot,
                routeTitle: LocalizedText(ja: "鍋・ムニエル下処理（水抜き＆骨取り）", en: "Hot Pot & Meunière Prep (Firm & De-bone)", zhHans: "火锅・香煎预处理（去水去刺）", zhHant: "火鍋・香煎前處理（去水去刺）"),
                estimatedMinutes: 12,
                steps: [
                    FilletingStep(
                        id: "tara-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "振り塩10分で水分と臭みを抜く", en: "Salt 10 Min to Firm Up Flesh", zhHans: "撒盐10分钟去腥紧肉", zhHant: "撒鹽10分鐘去腥緊肉"),
                        beginnerInstruction: LocalizedText(
                            ja: "切り身に塩を軽く振って10分置き、出た水気をキッチンペーパーで押さえて拭き取ります。太い骨はキッチンバサミで切り落とすと食べやすい！",
                            en: "Lightly salt fillets, rest 10 min, blot moisture dry, and snip out thick bones with kitchen shears!",
                            zhHans: "撒薄盐静置10分钟，吸干水分并用厨房剪剪去粗骨！",
                            zhHant: "撒薄鹽靜置10分鐘，吸乾水分並用料理剪剪去粗骨！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "塩をして10分置き、鍋用なら一口大にそぎ切りして熱湯にくぐらせます。",
                            en: "Salt 10 min, slice on a bias for hot pot, and blanch briefly.",
                            zhHans: "盐渍10分钟后斜切大块并快速焯水。",
                            zhHant: "鹽漬10分鐘後斜切大塊並快速汆燙。"
                        ),
                        tip: LocalizedText(
                            ja: "水抜きをすると鍋でも身が崩れにくくなり、ムニエルは外がカリッと焼けます！",
                            en: "Salting keeps cod intact in hot pot and crispy in butter!",
                            zhHans: "去水后炖煮不易散，香煎外酥里嫩！",
                            zhHant: "去水後燉煮不易散，香煎外酥裡嫩！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "振り塩 10分 / ハサミOK", en: "10-Min Salt / Shears OK", zhHans: "撒盐 10分钟 / 可用剪刀", zhHant: "撒鹽 10分鐘 / 可用剪刀"),
                            cutInstruction: LocalizedText(ja: "太い骨を切り落とし水気を拭く", en: "Trim bones & blot completely dry", zhHans: "剪去粗骨并彻底吸干水分", zhHant: "剪去粗骨並徹底吸乾水分"),
                            allowsKitchenShears: true
                        ),
                        timerSeconds: 600
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-tara-gratin",
                title: LocalizedText(ja: "とろ〜りタラとじゃがいものチーズグラタン", en: "Creamy Cod & Potato Gratin", zhHans: "奶香鳕鱼土豆芝士焗饭", zhHant: "奶香鱈魚馬鈴薯起司焗烤"),
                failureCase: LocalizedText(ja: "焼いたときに白身がほろほろ崩れた", en: "Delicate cod flaked apart in pan", zhHans: "煎制时鱼肉散碎", zhHant: "煎製時魚肉散碎"),
                summary: LocalizedText(ja: "崩れた白身はホワイトソースとチーズを絡めてトースターで焼くだけ！", en: "Fold flaked cod into creamy sauce with cheese and broil until golden!", zhHans: "散碎鳕鱼拌奶油芝士烤至金黄，奶香四溢！", zhHant: "散碎鱈魚拌奶油起司烤至金黃，奶香四溢！"),
                ingredients: LocalizedText(ja: "タラの身、じゃがいも、牛乳、バター、小麦粉、ピザ用チーズ", en: "Cod, potato, milk, butter, flour, melting cheese", zhHans: "鳕鱼肉、土豆、牛奶、黄油、面粉、马苏里拉芝士", zhHant: "鱈魚肉、馬鈴薯、牛奶、奶油、麵粉、起司絲"),
                steps: LocalizedText(ja: "1. レンチンしたじゃがいもとタラを耐熱皿へ\n2. ホワイトソースとチーズをのせて焼き色をつける", en: "1. Place cooked potato & cod in dish\n2. Top with cream sauce & cheese, bake until bubbly", zhHans: "1. 土豆与鳕鱼入烤碗\n2. 淋白酱铺芝士烤至微焦", zhHant: "1. 馬鈴薯與鱈魚入烤碗\n2. 淋白醬鋪起司烤至微焦"),
                iconName: "sparkles"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .translucentWhite, bodyShape: .standardOval, expectedAspectRatio: 2.7, rgbReference: [0.76, 0.78, 0.78])
    )

    // MARK: - 13. キンメダイ（金目鯛）
    static let kinmedai = FishSpecies(
        id: "kinmedai",
        name: LocalizedText(ja: "キンメダイ（金目鯛）", en: "Splendid Alfonsino (Kinmedai)", zhHans: "金目鲷", zhHant: "金目鯛"),
        subtitle: LocalizedText(
            ja: "ご馳走の極み！赤い皮を美しく残すウロコ取り＆姿煮・煮付けの下処理",
            en: "Luxury red fish—keep the vibrant skin intact for classic simmered Kinmedai",
            zhHans: "高级红鱼！保留鲜红鱼皮的刮鳞与红烧整鱼处理",
            zhHant: "高級紅魚！保留鮮紅魚皮的刮鱗與紅燒整魚處理"
        ),
        difficulty: .hard,
        isBeginnerRecommended: false,
        isProOnly: false,
        seasonMonths: [12, 1, 2, 3, 4],
        themeHexColor: "#E63946",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "ウロコと内臓を綺麗に掃除して霜降りをすれば、真っ赤な皮がツヤツヤの煮付けになります。",
                en: "Clean scales and guts thoroughly, then blanch quickly for glossy red simmered fish.",
                zhHans: "彻底去鳞去内脏后快速淋烫，红烧皮色鲜亮。",
                zhHant: "徹底去鱗去內臟後快速淋燙，紅燒皮色鮮亮。"
            ),
            rawEatingNote: LocalizedText(
                ja: "刺身にする場合は皮目を熱湯でサッと炙る「湯霜造り」にすると脂の甘みが倍増します。",
                en: "For sashimi, lightly scald the skin with hot water (Yushimo) to unlock rich fat.",
                zhHans: "做刺身时用沸水略烫鱼皮（汤霜造）更鲜甜。",
                zhHant: "做生魚片時用沸水略燙魚皮（湯霜造）更鮮甜。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "エラの裏と腹の血合いを流水で丁寧に洗い流します。",
                en: "Rinse carefully behind the gills and along the inner spine.",
                zhHans: "用流水洗净鳃后与腹腔血合。",
                zhHant: "用流水洗淨鰓後與腹腔血合。"
            ),
            freshnessCheck: LocalizedText(
                ja: "目が金色に澄んで大きく、体表の赤色が鮮やかなものを選びましょう。",
                en: "Look for bright golden-clear eyes and vivid crimson skin.",
                zhHans: "眼球金亮清澈、鱼身鲜红者为上品。",
                zhHant: "眼球金亮清澈、魚身鮮紅者為上品。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "kinmedai-simmered",
                dishCategory: .simmered,
                routeTitle: LocalizedText(ja: "姿煮・切り身煮付け下処理", en: "Whole Simmered Prep", zhHans: "红烧金目鲷预处理", zhHant: "紅燒金目鯛前處理"),
                estimatedMinutes: 12,
                steps: [
                    FilletingStep(
                        id: "kinme-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ウロコ取り＆エラ・内臓除去、飾り包丁", en: "Scale, Gut & Score Skin", zhHans: "刮鳞去鳃去内脏并划花刀", zhHant: "刮鱗去鰓去內臟並劃花刀"),
                        beginnerInstruction: LocalizedText(
                            ja: "ポリ袋の中でウロコを丁寧に落とし、キッチンバサミでエラと腹を切って内臓を洗います。身の厚い部分に十字の切れ目を入れ、熱湯をかけて霜降りします。",
                            en: "Scale inside a plastic bag, snip gills & open belly with shears to rinse guts, score an X on the thick side, and blanch briefly.",
                            zhHans: "袋内刮鳞，用厨房剪去鳃剖腹洗净，在厚肉处划十字花刀后沸水淋烫。",
                            zhHant: "袋內刮鱗，用料理剪去鰓剖腹洗淨，在厚肉處劃十字花刀後沸水淋燙。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "ウロコを隅々まで落とし、ツボ抜きまたは腹開きで内臓とエラを除き、飾り包丁を入れます。",
                            en: "Scale thoroughly, remove gills/guts, score skin, and blanch.",
                            zhHans: "刮净鱼鳞，去除鱼鳃与内脏，划花刀焯水。",
                            zhHant: "刮淨魚鱗，去除魚鰓與內臟，劃花刀汆燙。"
                        ),
                        tip: LocalizedText(
                            ja: "落とし蓋（アルミホイルでOK）をして短時間・強めの中火で煮ると身がふっくら！",
                            en: "Simmer briskly with a foil drop-lid so the meat stays fluffy!",
                            zhHans: "盖上锡纸落盖中大火快煮，鱼肉最嫩！",
                            zhHant: "蓋上錫箔紙落蓋中大火快煮，魚肉最嫩！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "赤い皮を傷つけない", en: "Protect Red Skin", zhHans: "轻刮保护红皮", zhHant: "輕刮保護紅皮"),
                            cutInstruction: LocalizedText(ja: "ウロコを落とし中央に×の切れ目", en: "Scale & score an X on center", zhHans: "刮鳞并在中央划十字", zhHant: "刮鱗並在中央劃十字"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【トゲ注意】ヒレとエラのフチが鋭いので、手を切らないようキッチンペーパー越しに押さえて作業してください。",
                            en: "SHARP EDGES: Hold through a paper towel to protect fingers from sharp gill covers and fins.",
                            zhHans: "【防划伤】鱼鳃边缘与鱼鳍锋利，建议垫厨房纸按住操作。",
                            zhHant: "【防割傷】魚鰓邊緣與魚鰭鋒利，建議墊廚房紙按住操作。"
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-kinme-ochazuke",
                title: LocalizedText(ja: "極上キンメダイのほぐし出汁茶漬け", en: "Luxury Flaked Kinmedai Dashi Rice", zhHans: "极品金目鲷高汤茶泡饭", zhHant: "極品金目鯛高湯茶泡飯"),
                failureCase: LocalizedText(ja: "煮付けで皮が破れた・身が崩れた", en: "Skin tore while simmering", zhHans: "红烧时破皮或散开", zhHant: "紅燒時破皮或散開"),
                summary: LocalizedText(ja: "ほぐした身をご飯にのせて熱い出汁とわさびをかければ料亭の締め料理に！", en: "Flake over hot rice with steaming dashi & wasabi for an upscale finale!", zhHans: "鱼肉拆碎盖饭浇热高汤配芥末，鲜美无比！", zhHant: "魚肉拆碎蓋飯澆熱高湯配山葵，鮮美無比！"),
                ingredients: LocalizedText(ja: "キンメダイの身、ご飯、白だし＋お湯、刻み三つ葉、わさび", en: "Kinmedai, rice, hot dashi, herbs, wasabi", zhHans: "金目鲷肉、米饭、热高汤、香葱、芥末", zhHant: "金目鯛肉、白飯、熱高湯、蔥花、山葵"),
                steps: LocalizedText(ja: "1. 骨を除いて身をほぐす\n2. ご飯にのせて熱い出汁を注ぐ", en: "1. Remove bones & flake\n2. Serve over rice and pour hot dashi", zhHans: "1. 去骨拆肉\n2. 铺饭上浇热高汤", zhHant: "1. 去骨拆肉\n2. 鋪飯上澆熱高湯"),
                iconName: "bowl.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .pinkRed, bodyShape: .tallRound, expectedAspectRatio: 2.1, rgbReference: [0.88, 0.28, 0.30])
    )
}
