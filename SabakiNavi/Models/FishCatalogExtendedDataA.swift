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
                additionalDishCategories: [.grilled, .hotpot],
                routeTitle: LocalizedText(ja: "1匹三枚おろし〜柵取り・切り身（ぶり大根・照り焼き用）", en: "Whole Yellowtail: Fillet, Loins & Portions", zhHans: "整鱼三片切・分鱼柳切块（炖萝卜・照烧用）", zhHant: "整魚三片切・分魚柳切塊（燉蘿蔔・照燒用）"),
                estimatedMinutes: 15,
                steps: [
                    FilletingStep(
                        id: "buri-scale",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ウロコを取る（ヒレ周り・カマまで）", en: "Scrape All Scales Cleanly", zhHans: "刮去全身鱼鳞", zhHant: "刮去全身魚鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "1匹のブリ・ハマチ（または切り身・アラ）の皮目のウロコを、包丁の背（またはウロコ取り）で尾から頭方向へ優しくこすり落とし、流水で洗い流します。",
                            en: "Scrape scales from tail to head along the body, fins, and collar using the back of your knife or a scaler, then rinse clean under cold water.",
                            zhHans: "用刀背或刮鳞器从尾向头刮净鱼身、鳍边与鱼鳃附近的细鳞，用流水洗净。",
                            zhHant: "用刀背或刮鱗器從尾向頭刮淨魚身、鰭邊與魚鰓附近的細鱗，用流水洗淨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "尾から頭へウロコを取り、カマやヒレの付け根も包丁の刃先で丁寧にすき取ります。",
                            en: "Scrape scales tail-to-head and shave remaining fine scales around the collar and fins.",
                            zhHans: "从尾向头刮净鱼鳞，鱼鳃和鳍边余鳞用刀刃轻片去除。",
                            zhHant: "從尾向頭刮淨魚鱗，魚鰓和鰭邊餘鱗用刀刃輕片去除。"
                        ),
                        tip: LocalizedText(
                            ja: "ブリのウロコは小さくて硬めなので、シンクの中で水を少し流しながらこすると飛び散りません。",
                            en: "Yellowtail scales are tiny and firm—scrape inside the sink under a thin stream of water.",
                            zhHans: "鰤鱼鳞片细小较硬，在水槽中边冲水边刮不会飞溅。",
                            zhHant: "鰤魚鱗片細小較硬，在水槽中邊沖水邊刮不會飛濺。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁の背 30°（尾→頭）", en: "Knife Spine 30°", zhHans: "刀背 30°（尾→頭）", zhHant: "刀背 30°（尾→頭）"),
                            cutInstruction: LocalizedText(ja: "尾から頭へ細かいウロコを落とす", en: "Scrape fine scales tail → head", zhHans: "从尾向头刮去细鳞", zhHant: "從尾向頭刮去細鱗"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "buri-headgut",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭・カマを落とし、内臓と血合いを洗う", en: "Remove Head, Guts & Bloodline", zhHans: "去头去内脏并洗净血合", zhHant: "去頭去內臟並洗淨血合"),
                        beginnerInstruction: LocalizedText(
                            ja: "エラ蓋を開いてエラを外し、胸ビレの後ろから斜めに包丁を入れて両側から頭（とカマ）を落とします。腹を肛門まで切り開いて内臓を出し、背骨沿いの血合いを流水で綺麗に洗い流します。",
                            en: "Lift the gill cover to remove gills, cut diagonally behind the pectoral fins from both sides to detach the head, slit the belly to scoop out guts, and rinse the bloodline clean.",
                            zhHans: "掀开鳃盖去鳃，从胸鳍后方斜切去头，剖开鱼腹掏净内脏并用流水洗净脊骨血合。",
                            zhHant: "掀開鰓蓋去鰓，從胸鰭後方斜切去頭，剖開魚腹掏淨內臟並用流水洗淨脊骨血合。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "エラを外してカマ後ろから頭を落とし、腹を裂いて内臓と血合いをかき出して水洗いします。",
                            en: "Remove gills and head behind the collar, gut cleanly, scrape the bloodline, and rinse.",
                            zhHans: "去鳃切头后剖腹清理内脏与血合，洗净擦干。",
                            zhHant: "去鰓切頭後剖腹清理內臟與血合，洗淨擦乾。"
                        ),
                        tip: LocalizedText(
                            ja: "落とした頭（兜）とカマは捨てずに次のステップで霜降りすれば、ぶり大根や塩焼きの主役になります！",
                            en: "Save the head and collar—blanch them in the next steps for rich Buri-Daikon or grilled collar!",
                            zhHans: "切下的鱼头和鱼下巴别丢，焯水后做萝卜炖鱼或盐烤超美味！",
                            zhHant: "切下的魚頭和魚下巴別丟，汆燙後做蘿蔔燉魚或鹽烤超美味！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "胸ビレ後ろから斜めカット", en: "Angle Behind Pectoral Fin", zhHans: "胸鳍后方斜切", zhHant: "胸鰭後方斜切"),
                            cutInstruction: LocalizedText(ja: "頭・エラ・内臓を取り血合いを洗う", en: "Remove head/gills/guts & rinse", zhHans: "去头去鳃去内脏并洗净", zhHant: "去頭去鰓去內臟並洗淨"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "buri-fillet",
                        stepNumber: 3,
                        title: LocalizedText(ja: "中骨に沿って三枚におろす", en: "3-Piece Fillet Along the Spine", zhHans: "沿脊骨片成三片", zhHant: "沿脊骨片成三片"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹側・背側と順に中骨に刃を当てながら切り込みを入れ、最後に中骨と身のつながりを切り離して片身をはがします。裏側も同様におろして三枚にします。",
                            en: "Cut along the belly side then the back side down to the center spine, sever the connection along the backbone to lift the fillet, then flip and repeat.",
                            zhHans: "依次从腹部和背部贴骨切入，沿脊骨切断连接取下半边鱼肉，翻面同样片成三枚。",
                            zhHant: "依序從腹部和背部貼骨切入，沿脊骨切斷連接取下半邊魚肉，翻面同樣片成三枚。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹→背→背→腹の順で中骨に沿わせ、上下の身と中骨の3枚におろします。",
                            en: "Guide the deba along the spine in standard four-pass order to yield two fillets and the frame.",
                            zhHans: "按标准四步贴骨下刀片成三枚。",
                            zhHant: "按標準四步貼骨下刀片成三枚。"
                        ),
                        tip: LocalizedText(
                            ja: "大きな魚なので、1回で深く切ろうとせず2〜3回に分けて刃先を骨に沿わせると失敗しません。",
                            en: "Use 2–3 gentle passes along the bone instead of forcing one deep cut.",
                            zhHans: "鱼身较厚，分2-3刀顺骨轻推比一刀到底更不容易切偏。",
                            zhHant: "魚身較厚，分2-3刀順骨輕推比一刀到底更不容易切偏。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "中骨に沿わせて水平 10°", en: "10° Along Spine", zhHans: "贴脊骨水平 10°", zhHant: "貼脊骨水平 10°"),
                            cutInstruction: LocalizedText(ja: "腹→背から切り込み3枚に分離", en: "Cut belly & back along spine", zhHans: "从腹背沿骨分离成三片", zhHant: "從腹背沿骨分離成三片"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "buri-bones",
                        stepNumber: 4,
                        title: LocalizedText(ja: "腹骨をすき取り、血合い骨を抜く", en: "Shave Belly Ribs & Pluck Pin Bones", zhHans: "片去腹骨并拔除血合刺", zhHant: "片去腹骨並拔除血合刺"),
                        beginnerInstruction: LocalizedText(
                            ja: "包丁を15°に寝かせて湾曲した腹骨を薄く削ぎ落とします。さらに身の中央の血合い沿いにある太い小骨を骨抜きで1本ずつ抜き取ります。",
                            en: "Angle your knife at 15° to thinly shave off the curved belly ribs, then pluck the row of pin bones along the center bloodline using tweezers.",
                            zhHans: "刀身平斜15°薄片去弯曲腹骨，再用鱼骨镊沿血合线逐一拔除中间硬刺。",
                            zhHant: "刀身平斜15°薄片去彎曲腹骨，再用魚骨鑷沿血合線逐一拔除中間硬刺。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "逆さ包丁で腹骨をすき取り、血合い骨を骨抜きで抜いて水気を拭きます。",
                            en: "Shave belly ribs cleanly and pluck pin bones along the bloodline.",
                            zhHans: "贴骨片去腹骨并拔净血合刺。",
                            zhHant: "貼骨片去腹骨並拔淨血合刺。"
                        ),
                        tip: LocalizedText(
                            ja: "刺身にするときは血合い骨に沿って上下（背身・腹身）に切り分けると骨抜きがさらに楽になります！",
                            en: "For sashimi, splitting along the bloodline into dorsal and belly loins makes bone removal effortless!",
                            zhHans: "做刺身时沿血合线分成背柳和腹柳，去刺更轻松！",
                            zhHant: "做生魚片時沿血合線分成背柳和腹柳，去刺更輕鬆！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁 15° + 骨抜き", en: "15° Shave + Tweezers", zhHans: "角度 15° + 拔刺", zhHant: "角度 15° + 拔刺"),
                            cutInstruction: LocalizedText(ja: "腹骨をすき取り血合い骨を抜く", en: "Shave ribs & pull pin bones", zhHans: "片去腹骨并拔除血合刺", zhHant: "片去腹骨並拔除血合刺"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "buri-saku",
                        stepNumber: 5,
                        title: LocalizedText(ja: "背と腹の柵に分け、切り身にする", en: "Split into Loins (Saku) & Cut Fillets", zhHans: "分成背腹鱼柳并切成鱼块", zhHant: "分成背腹魚柳並切成魚塊"),
                        beginnerInstruction: LocalizedText(
                            ja: "腹骨を取った半身を皮を下にして置き、真ん中の血合い骨の列のすぐ横に包丁を入れて、背側と腹側の2本の「柵（さく）」に切り分けます。血合い骨が残った側は骨ごと細くV字に切り取ります。柵を包丁を少し寝かせて3〜4cm幅に切れば、照り焼きやぶり大根に使う切り身の完成です。",
                            en: "Lay the rib-trimmed half fillet skin-down and cut right alongside the central row of pin bones to split it into a back loin and a belly loin (saku). Cut away the strip with the pin bones in a thin V. Slice each loin at a slight angle into 3–4 cm pieces to finish fillets for teriyaki or simmering.",
                            zhHans: "将去掉腹骨的半身鱼皮朝下放，沿中央血合骨一侧下刀，分成背侧与腹侧两条鱼柳（柵）。带血合骨的一侧连骨切成细V字去除。再将鱼柳稍斜切成3～4cm宽，照烧或炖萝卜用的鱼块就完成了。",
                            zhHant: "將去掉腹骨的半身魚皮朝下放，沿中央血合骨一側下刀，分成背側與腹側兩條魚柳（柵）。帶血合骨的一側連骨切成細V字去除。再將魚柳稍斜切成3～4cm寬，照燒或燉蘿蔔用的魚塊就完成了。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "血合い骨に沿って背身・腹身の柵に分け、骨をV字に除いてから用途に合わせた幅の切り身にします。",
                            en: "Split into back and belly loins along the pin bones, remove the bones in a V, then portion into fillets.",
                            zhHans: "沿血合骨分成背腹鱼柳，V字去骨后按用途切块。",
                            zhHant: "沿血合骨分成背腹魚柳，V字去骨後按用途切塊。"
                        ),
                        tip: LocalizedText(
                            ja: "切り身は厚さをそろえると火の通りが均一になります。余った頭や中骨（アラ）はぶり大根やあら汁に使えます。",
                            en: "Keep the pieces the same thickness so they cook evenly. Save the head and frame for buri-daikon or fish soup.",
                            zhHans: "鱼块厚度一致受热更均匀。剩下的鱼头鱼骨可用来炖萝卜或煮鱼汤。",
                            zhHant: "魚塊厚度一致受熱更均勻。剩下的魚頭魚骨可用來燉蘿蔔或煮魚湯。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "柵に分けてから切り身に", en: "Loins First, Then Fillets", zhHans: "先分鱼柳再切块", zhHant: "先分魚柳再切塊"),
                            cutInstruction: LocalizedText(ja: "血合い骨の横で背と腹に分け、3〜4cm幅に切る", en: "Split at pin bones, cut 3–4 cm pieces", zhHans: "沿血合骨分背腹，切3～4cm宽", zhHant: "沿血合骨分背腹，切3～4cm寬"),
                            allowsKitchenShears: false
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
                        id: "buri-sashimi-trim",
                        stepNumber: 1,
                        title: LocalizedText(ja: "水分を拭き、血合いと小骨を掃除する", en: "Pat Dry & Trim Bloodline / Pin Bones", zhHans: "擦干水分并修去血合与小刺", zhHant: "擦乾水分並修去血合與小刺"),
                        beginnerInstruction: LocalizedText(
                            ja: "柵のドリップ（水分）をキッチンペーパーで優しく拭き取ります。中央に残った血合いや硬い小骨があれば、包丁を45°に当ててV字に浅く削ぎ落とします。",
                            en: "Gently pat dry any moisture from the loin. If dark bloodline or pin bones remain along the center, trim them shallowly in a V-shape at 45°.",
                            zhHans: "用厨房纸轻吸干鱼柳表面水分，若中间留有深色血合或小刺，以45°角浅切V字修除。",
                            zhHant: "用廚房紙輕吸乾魚柳表面水分，若中間留有深色血合或小刺，以45°角淺切V字修除。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "柵の血合い・小骨をV字に軽く削ぎ、盛り付けやすい幅に整えます。",
                            en: "Trim center bloodline cleanly in a shallow V and square off the loin.",
                            zhHans: "轻削去血合并修整鱼柳形状。",
                            zhHant: "輕削去血合併修整魚柳形狀。"
                        ),
                        tip: LocalizedText(
                            ja: "この一手間だけで生臭さが消え、口に入れた瞬間とろける甘みだけが残ります！",
                            en: "This simple trim removes all fishiness and leaves pure melt-in-your-mouth sweetness!",
                            zhHans: "这一步能彻底去除腥味，只留入口即化的鲜甜！",
                            zhHant: "這一步能徹底去除腥味，只留入口即化的鮮甜！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "V字に浅く 45°", en: "Shallow V-Cut 45°", zhHans: "浅切V字 45°", zhHant: "淺切V字 45°"),
                            cutInstruction: LocalizedText(ja: "水分を拭き中央の血合いを軽く除く", en: "Pat dry & trim center bloodline", zhHans: "吸干水分并修去中间血合", zhHant: "吸乾水分並修去中間血合"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "buri-sashimi-1",
                        stepNumber: 2,
                        title: LocalizedText(ja: "柵の向きを揃え、刃元から刃先へ一気に引き切る", en: "Align Loin & Slice in One Pulling Stroke", zhHans: "摆正鱼柳并一刀顺滑拉切", zhHant: "擺正魚柳並一刀順滑拉切"),
                        beginnerInstruction: LocalizedText(
                            ja: "皮目を上（または外側）、厚い側を奥にして柵をまな板に置きます。右端から約1cm幅で包丁を90°に当て、刃元（手元側）から刃先まで使って、手前にスッと一息で引き切ります。ノコギリのように前後させないのがツヤツヤ刺身のコツ！",
                            en: "Place the loin with the thicker side away from you. Starting at the right end, set the blade at 90° for 1 cm slices and pull smoothly in ONE stroke from heel to tip toward yourself—never saw back and forth!",
                            zhHans: "将鱼柳较厚一侧朝里摆正，从右端起切约1cm厚，刀身垂直90°从刀根一气拉切至刀尖，切忌来回锯切！",
                            zhHant: "將魚柳較厚一側朝裡擺正，從右端起切約1cm厚，刀身垂直90°從刀根一氣拉切至刀尖，切忌來回鋸切！"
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
                    ),
                    FilletingStep(
                        id: "buri-sashimi-plate",
                        stepNumber: 3,
                        title: LocalizedText(ja: "断面を見せながら立体的に盛り付ける", en: "Fan & Plate Sashimi Slices", zhHans: "立体扇形摆盘", zhHant: "立體扇形擺盤"),
                        beginnerInstruction: LocalizedText(
                            ja: "切った刺身を包丁の腹ですくい、右へ少しずつずらして重ねながら冷やしたお皿へ盛り付けます。大根のツマや大葉を添えるとお店の一皿に！",
                            en: "Lift each slice with the flat of the blade and fan them slightly overlapping onto a chilled plate with shiso leaves.",
                            zhHans: "用刀面托起切好的刺身，在冰镇盘中微微错开叠放，配紫苏叶即成名店摆盘！",
                            zhHant: "用刀面托起切好的生魚片，在冰鎮盤中微微錯開疊放，配紫蘇葉即成名店擺盤！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹身と背身を交互または奥・手前に盛り分け、山葵を添えます。",
                            en: "Arrange belly and back cuts neatly and garnish with wasabi.",
                            zhHans: "腹肉与背肉分层摆盘，搭配现磨芥末。",
                            zhHant: "腹肉與背肉分層擺盤，搭配現磨山葵。"
                        ),
                        tip: LocalizedText(
                            ja: "お皿をあらかじめ冷蔵庫で10分冷やしておくと、脂が溶けず最後まで美味しく食べられます。",
                            en: "Chill the serving plate in the fridge for 10 min so the rich fat stays firm!",
                            zhHans: "提前冰镇餐盘10分钟，鱼脂不易融化更鲜美！",
                            zhHant: "提前冰鎮餐盤10分鐘，魚脂不易融化更鮮美！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "冷やした皿に盛り付け", en: "Plate on Chilled Dish", zhHans: "冰镇餐盘摆盘", zhHant: "冰鎮餐盤擺盤"),
                            cutInstruction: LocalizedText(ja: "少しずつ重ねて立体感を出す", en: "Overlap slightly for height", zhHans: "错落叠放显立体感", zhHant: "錯落疊放顯立體感"),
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
                routeTitle: LocalizedText(ja: "1匹三枚おろし〜カツオのたたき＆厚切り刺身", en: "Whole Bonito 3-Piece Fillet to Tataki", zhHans: "整鱼三片切〜炙烤鲣鱼与刺身", zhHant: "整魚三片切〜炙燒鰹魚與生魚片"),
                estimatedMinutes: 16,
                steps: [
                    FilletingStep(
                        id: "katsuo-headgut",
                        stepNumber: 1,
                        title: LocalizedText(ja: "頭を落とし、腹を裂いて内臓と血合いを洗う", en: "Remove Head, Guts & Bloodline", zhHans: "去头去内脏并洗净血合", zhHant: "去頭去內臟並洗淨血合"),
                        beginnerInstruction: LocalizedText(
                            ja: "胸ビレ周りの硬いウロコ（鎧部分）を軽く落とし、胸ビレの後ろから斜めに包丁を入れて頭を落とします。腹を肛門まで切り開いて内臓を出し、背骨沿いの血合いを流水で綺麗に洗い流して水気を拭きます。",
                            en: "Lightly scrape tough collar scales behind the head, cut diagonally behind the pectoral fin to remove the head, slit the belly to remove guts, rinse the bloodline clean, and pat dry.",
                            zhHans: "轻刮鳃后硬鳞，从胸鳍后斜切去头，剖开鱼腹掏净内脏并用流水洗净血合擦干。",
                            zhHant: "輕刮鰓後硬鱗，從胸鰭後斜切去頭，剖開魚腹掏淨內臟並用流水洗淨血合擦乾。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "胸ビレ後ろから斜めに頭を落とし、腹を割って内臓と血合いを水洗いして拭き取ります。",
                            en: "Remove head behind pectoral fin, gut, rinse bloodline, and blot dry.",
                            zhHans: "胸鳍后斜切去头，剖腹清净内脏与血合后擦干。",
                            zhHant: "胸鰭後斜切去頭，剖腹清淨內臟與血合後擦乾。"
                        ),
                        tip: LocalizedText(
                            ja: "カツオは水気を嫌う魚です。洗ったらすぐにキッチンペーパーで腹の中まで完全に拭き取りましょう！",
                            en: "Bonito loses flavor if soaked in water—pat the cavity bone-dry immediately after rinsing!",
                            zhHans: "鲣鱼忌水，洗净后务必立刻用厨房纸擦干腹腔！",
                            zhHant: "鰹魚忌水，洗淨後務必立刻用廚房紙擦乾腹腔！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "胸ビレ後ろから斜めカット", en: "Angle Behind Pectoral Fin", zhHans: "胸鳍后方斜切", zhHant: "胸鰭後方斜切"),
                            cutInstruction: LocalizedText(ja: "頭を落とし腹を裂いて血合いを洗う", en: "Remove head, slit belly & rinse", zhHans: "去头剖腹并洗净血合", zhHant: "去頭剖腹並洗淨血合"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "katsuo-fillet",
                        stepNumber: 2,
                        title: LocalizedText(ja: "背ビレを外し、中骨に沿って三枚におろす", en: "3-Piece Fillet Along the Spine", zhHans: "沿脊骨片成三片", zhHant: "沿脊骨片成三片"),
                        beginnerInstruction: LocalizedText(
                            ja: "背ビレの両脇に浅く切り込みを入れて背ビレを引き抜きます。次に背側・腹側から中骨に刃を当てながら切り込み、中骨と身のつながりを切り離して半身を外します。裏返して反対側も同様におろします。",
                            en: "Score along both sides of the dorsal fin to pull it out, then slice from back and belly down to the spine to detach the top fillet. Flip and repeat on the other side.",
                            zhHans: "在背鳍两侧浅划一刀拔除背鳍，再从背腹贴脊骨切入片下半边鱼肉，翻面同样片成三枚。",
                            zhHant: "在背鰭兩側淺劃一刀拔除背鰭，再從背腹貼脊骨切入片下半邊魚肉，翻面同樣片成三枚。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背ビレを取り除いたあと、背→腹の順に中骨に沿わせて3枚におろします。",
                            en: "Remove dorsal fin and fillet cleanly along the spine in three pieces.",
                            zhHans: "去背鳍后贴骨片成三枚。",
                            zhHant: "去背鰭後貼骨片成三枚。"
                        ),
                        tip: LocalizedText(
                            ja: "カツオの身は柔らかいので、包丁で押さえつけず刃先をスーッと引いて切り進めるのがコツです。",
                            en: "Bonito flesh is tender—glide the blade smoothly instead of pressing down hard.",
                            zhHans: "鲣鱼肉质偏软，切勿重压，轻推拉刀最不容易破肉。",
                            zhHant: "鰹魚肉質偏軟，切勿重壓，輕推拉刀最不容易破肉。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "中骨に沿わせて水平 10°", en: "10° Along Spine", zhHans: "贴脊骨水平 10°", zhHant: "貼脊骨水平 10°"),
                            cutInstruction: LocalizedText(ja: "背ビレを外し背→腹から三枚おろし", en: "Remove fin & 3-piece fillet", zhHans: "去背鳍并贴骨片成三片", zhHant: "去背鰭並貼骨片成三片"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "katsuo-loin",
                        stepNumber: 3,
                        title: LocalizedText(ja: "腹骨をすき取り、血合いを外して「柵（節）」にする", en: "Trim Ribs, Split Along Bloodline into Loins", zhHans: "片去腹骨并分切血合成鱼柳", zhHant: "片去腹骨並分切血合成魚柳"),
                        beginnerInstruction: LocalizedText(
                            ja: "包丁を15°に寝かせて腹骨を薄く削ぎ落とします。さらに中央の赤黒い血合い（と中骨）の左右に沿って切り分け、血合い部分をV字に削ぎ取れば「背節・腹節（柵）」の完成です！",
                            en: "Shave off the curved belly ribs at 15°, then split the fillet along both sides of the dark center bloodline to yield clean back and belly loins (saku).",
                            zhHans: "刀身平斜15°片去腹骨，再沿中央深色血合两侧切开并剔除血合骨，即成背柳与腹柳（鱼柳）。",
                            zhHant: "刀身平斜15°片去腹骨，再沿中央深色血合兩側切開並剔除血合骨，即成背柳與腹柳（魚柳）。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨をすき取り、中央の血合いと小骨を挟むように背節・腹節の柵に仕立てます。",
                            en: "Shave ribs and split into dorsal and ventral saku loins removing the bloodline.",
                            zhHans: "片去腹骨后剔除中线血合制成背腹鱼柳。",
                            zhHant: "片去腹骨後剔除中線血合製成背腹魚柳。"
                        ),
                        tip: LocalizedText(
                            ja: "切り出した背節・腹節の切り口に白い糸のような寄生虫がいないか、ここでしっかり目視確認しましょう。",
                            en: "Inspect the freshly cut loin faces carefully for any parasites before searing!",
                            zhHans: "分切鱼柳时顺便目视检查切面，食用更安心。",
                            zhHant: "分切魚柳時順便目視檢查切面，食用更安心。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "腹骨 15°＋血合いV字除去", en: "15° Ribs + V-Trim Bloodline", zhHans: "腹骨15°＋V型去血合", zhHant: "腹骨15°＋V型去血合"),
                            cutInstruction: LocalizedText(ja: "腹骨と血合いを外し柵に整える", en: "Trim ribs & bloodline into loins", zhHans: "去腹骨与血合制成鱼柳", zhHant: "去腹骨與血合製成魚柳"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "katsuo-dry",
                        stepNumber: 4,
                        title: LocalizedText(ja: "水分を拭き取り、皮目に塩を軽く振る", en: "Pat Completely Dry & Lightly Salt Skin", zhHans: "吸干水分并在鱼皮轻撒盐", zhHant: "吸乾水分並在魚皮輕撒鹽"),
                        beginnerInstruction: LocalizedText(
                            ja: "柵の周りの水分をキッチンペーパーで徹底的に拭き取ります。皮目を中心に軽く塩を振ると、焼いたときに香ばしくパリッと仕上がります。",
                            en: "Thoroughly blot all surface moisture from the loin with paper towels, then sprinkle a light pinch of salt on the skin side for crisp searing.",
                            zhHans: "用厨房纸彻底吸干鱼柳表面水分，在鱼皮面薄撒一层盐，煎烤时更香脆。",
                            zhHant: "用廚房紙徹底吸乾魚柳表面水分，在魚皮面薄撒一層鹽，煎烤時更香脆。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "血合いやドリップを拭き、皮側に軽く振り塩をして炙りの準備をします。",
                            en: "Pat dry all moisture and lightly salt the skin side before searing.",
                            zhHans: "擦净血水后在鱼皮轻撒盐准备炙烤。",
                            zhHant: "擦淨血水後在魚皮輕撒鹽準備炙烤。"
                        ),
                        tip: LocalizedText(
                            ja: "水分が残っているとフライパンで蒸し焼きになって生臭くなります。しっかり拭くのが鉄則！",
                            en: "Any leftover moisture steams the fish instead of searing—pat bone-dry!",
                            zhHans: "残留水分会导致油煎出水变腥，务必彻底吸干！",
                            zhHant: "殘留水分會導致油煎出水變腥，務必徹底吸乾！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水気完全拭き取り", en: "Pat Bone-Dry", zhHans: "彻底擦干水分", zhHant: "徹底擦乾水分"),
                            cutInstruction: LocalizedText(ja: "ペーパーで拭いて皮に塩を振る", en: "Blot dry & salt skin lightly", zhHans: "擦干水分在鱼皮撒薄盐", zhHant: "擦乾水分在魚皮撒薄鹽"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "katsuo-1",
                        stepNumber: 5,
                        title: LocalizedText(ja: "皮目を強火で香ばしく焼き、すぐ氷水へ", en: "Sear Skin High-Heat & Ice-Bath", zhHans: "大火煎脆鱼皮后立即冰镇", zhHant: "大火煎脆魚皮後立即冰鎮"),
                        beginnerInstruction: LocalizedText(
                            ja: "油を薄く引いた強火のフライパンで皮目を30秒、他の面を10秒ずつ焼きます。焼けたらすぐ氷水に10秒浸して冷やし、すぐ引き上げて水気を拭きます。",
                            en: "Sear skin-side 30 sec and other sides 10 sec each in a hot oiled pan, plunge into ice water for 10 sec, then remove and pat dry.",
                            zhHans: "热锅强火先煎鱼皮30秒、其余面各10秒，立即浸冰水10秒后取出吸干。",
                            zhHant: "熱鍋強火先煎魚皮30秒、其餘面各10秒，立即浸冰水10秒後取出吸乾。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "金串またはフライパンで表面を素早く炙り、氷水で締めてから水気を拭き取ります。",
                            en: "Sear rapidly over high heat, chill briefly in ice water, and pat completely dry.",
                            zhHans: "大火快炙表皮，冰水定型后彻底擦干。",
                            zhHant: "大火快炙表皮，冰水定型後徹底擦乾。"
                        ),
                        tip: LocalizedText(
                            ja: "氷水に長く浸けすぎると水っぽくなるので、表面が冷えたらすぐ取り出しましょう！",
                            en: "Don't soak too long in ice water—10 seconds is plenty to chill the outside!",
                            zhHans: "冰镇切勿过久，表面降温即刻捞出擦干！",
                            zhHant: "冰鎮切勿過久，表面降溫即刻撈出擦乾！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "皮30秒＋氷水10秒", en: "30s Sear + 10s Ice", zhHans: "煎30秒＋冰镇10秒", zhHant: "煎30秒＋冰鎮10秒"),
                            cutInstruction: LocalizedText(ja: "表面を炙りすぐ氷水で締める", en: "Sear outside & chill in ice bath", zhHans: "炙烤表面后立即冰镇", zhHant: "炙烤表面後立即冰鎮"),
                            allowsKitchenShears: false
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【ヒスタミン＆アニサキス注意】常温放置は厳禁です。食べる直前まで冷やし、切り口を目視確認してください。",
                            en: "KEEP CHILLED: Never leave at room temp (histamine risk) and visually inspect slices.",
                            zhHans: "【防组胺与寄生虫】严禁常温久放，食用前保持冷藏并目视检查切面。",
                            zhHant: "【防組織胺與寄生蟲】嚴禁常溫久放，食用前保持冷藏並目視檢查切面。"
                        ),
                        timerSeconds: 30
                    ),
                    FilletingStep(
                        id: "katsuo-slice",
                        stepNumber: 6,
                        title: LocalizedText(ja: "皮目を下にして1.5cmの厚切りに引き切る", en: "Slice 1.5cm Thick Skin-Side Down", zhHans: "鱼皮朝下1.5cm厚切拉刀", zhHant: "魚皮朝下1.5cm厚切拉刀"),
                        beginnerInstruction: LocalizedText(
                            ja: "炙った皮目を下にしてまな板に置き、包丁を垂直（90°）に当てて1.2〜1.5cm幅で一気に引き切ります。皮目を下にすると身が崩れません。",
                            en: "Place seared skin-side down on the board and slice 1.2–1.5 cm thick at 90° in one smooth pulling motion—skin-down prevents crumbling.",
                            zhHans: "将烤过的鱼皮朝下放在砧板上，刀身垂直90°一刀拉切1.2-1.5cm厚片，皮朝下切不易散碎。",
                            zhHant: "將烤過的魚皮朝下放在砧板上，刀身垂直90°一刀拉切1.2-1.5cm厚片，皮朝下切不易散碎。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "皮を下にして刃元から刃先へ大きく引き切り、厚めの平造りにします。",
                            en: "Cut thick hira-zukuri slices skin-side down with one full blade stroke.",
                            zhHans: "皮朝下一气拉切出厚实的平切刺身。",
                            zhHant: "皮朝下一氣拉切出厚實的平切生魚片。"
                        ),
                        tip: LocalizedText(
                            ja: "カツオは他の魚より少し厚め（1.5cm）に切ると食感と旨味が引き立ちます！",
                            en: "Slice slightly thicker (1.5 cm) than other sashimi for rich meaty texture!",
                            zhHans: "比一般刺身切厚一些（约1.5cm）口感最棒！",
                            zhHant: "比一般生魚片切厚一些（約1.5cm）口感最棒！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "厚切り 1.5cm（90°）", en: "Thick 1.5cm (90°)", zhHans: "厚切 1.5cm（90°）", zhHant: "厚切 1.5cm（90°）"),
                            cutInstruction: LocalizedText(ja: "皮目を下にして一気に引き切る", en: "Skin-side down, slice in one pull", zhHans: "鱼皮朝下一刀拉切", zhHant: "魚皮朝下一刀拉切"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "katsuo-finish",
                        stepNumber: 7,
                        title: LocalizedText(ja: "薬味をたっぷりのせて軽く叩き馴染ませる", en: "Top with Aromatics & Lightly Press", zhHans: "铺满佐料轻拍入味", zhHant: "鋪滿佐料輕拍入味"),
                        beginnerInstruction: LocalizedText(
                            ja: "皿に並べたカツオの上にスライス玉ねぎ・ネギ・スライスニンニク・生姜をたっぷりのせ、ポン酢（または塩）をかけて包丁の腹で軽く押さえると「たたき」の完成！",
                            en: "Arrange slices on a plate, pile on sliced onion, scallions, garlic & ginger, drizzle ponzu or sprinkle salt, and press gently with the flat of the knife!",
                            zhHans: "摆盘后铺满洋葱丝、葱花、蒜片与姜末，淋上柚子醋或粗盐，用刀面轻拍入味即成正宗炙烤鲣鱼！",
                            zhHant: "擺盤後鋪滿洋蔥絲、蔥花、蒜片與薑末，淋上柚子醋或粗鹽，用刀面輕拍入味即成正宗炙燒鰹魚！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "薬味と塩またはポン酢を回しかけ、手のひらや包丁の腹で軽く叩いて馴染ませます。",
                            en: "Dress with aromatics and salt/ponzu, lightly patting to infuse flavor.",
                            zhHans: "铺佐料淋调味汁，轻拍使风味融合。",
                            zhHant: "鋪佐料淋調味汁，輕拍使風味融合。"
                        ),
                        tip: LocalizedText(
                            ja: "粗塩だけで食べる「塩たたき」も、カツオ本来の旨味がダイレクトに味わえて絶品です。",
                            en: "Try 'Shio-Tataki' with just flaky sea salt and garlic—unbelievably delicious!",
                            zhHans: "单配海盐与蒜片的“盐炙鲣鱼”更能突出鱼肉鲜甜！",
                            zhHant: "單配海鹽與蒜片的「鹽炙鰹魚」更能突出魚肉鮮甜！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "薬味＋包丁の腹で軽く押す", en: "Aromatics + Gentle Press", zhHans: "佐料＋刀面轻拍", zhHant: "佐料＋刀面輕拍"),
                            cutInstruction: LocalizedText(ja: "薬味をのせて味を馴染ませる", en: "Top with aromatics & pat gently", zhHans: "铺佐料轻拍入味", zhHant: "鋪佐料輕拍入味"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "katsuo-tatsuta-simmered",
                dishCategory: .fry,
                additionalDishCategories: [.simmered],
                routeTitle: LocalizedText(ja: "竜田揚げ・角煮（煮付け）用・角切り下処理", en: "Bite-Size Prep for Tatsuta-age & Simmered Cubes", zhHans: "炸块（龙田扬）・红烧鱼块切分处理", zhHant: "炸塊（龍田揚）・紅燒魚塊切分處理"),
                estimatedMinutes: 6,
                steps: [
                    FilletingStep(
                        id: "katsuo-tatsuta-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "血合いを取り除き、2〜3cmの角切りにする", en: "Trim Bloodline & Cut 2–3cm Cubes", zhHans: "去血合并切成2–3cm见方鱼块", zhHant: "去血合併切成2–3cm見方魚塊"),
                        beginnerInstruction: LocalizedText(
                            ja: "おろした柵から血合い（黒っぽい部分）を切り落とし、水気をキッチンペーパーで拭いてから、火が均一に通るよう2〜3cm角のひと口大に切り分けます。",
                            en: "Trim away the dark bloodline from the loin, pat dry with paper towels, and cut into even 2–3 cm bite-size cubes for even frying or simmering.",
                            zhHans: "从鱼柳切去深色血合，厨房纸吸干水分后切成2-3cm均匀方块，煎炸或红烧都容易熟透。",
                            zhHant: "從魚柳切去深色血合，廚房紙吸乾水分後切成2-3cm均勻方塊，煎炸或紅燒都容易熟透。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "血合いを切り落として2〜3cmの角切り（ぶつ切り）に揃えます。",
                            en: "Remove bloodline cleanly and cube into uniform 2–3 cm portions.",
                            zhHans: "修去血合并切分均匀2-3cm见方鱼块。",
                            zhHant: "修去血合併切分均勻2-3cm見方魚塊。"
                        ),
                        tip: LocalizedText(
                            ja: "大きさを揃えると、竜田揚げも煮付けもパサつかずジューシーに仕上がります！",
                            en: "Even cubes cook uniformly without drying out!",
                            zhHans: "大小一致受热均匀，炸制或红烧都不干柴！",
                            zhHant: "大小一致受熱均勻，炸製或紅燒都不乾柴！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "垂直 90°（2〜3cm角）", en: "90° Cut (2–3cm Cubes)", zhHans: "垂直 90°（2–3cm方块）", zhHant: "垂直 90°（2–3cm方塊）"),
                            cutInstruction: LocalizedText(ja: "血合いを取りひと口大に角切り", en: "Trim bloodline & cube evenly", zhHans: "去血合并切匀方块", zhHant: "去血合併切勻方塊"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "katsuo-tatsuta-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "下味揉み込み・片栗粉（煮付けは霜降り）で仕上げ", en: "Season & Coat Starch (or Blanch for Simmer)", zhHans: "腌味裹粉（红烧则快速焯水）", zhHant: "醃味裹粉（紅燒則快速汆燙）"),
                        beginnerInstruction: LocalizedText(
                            ja: "竜田揚げは醤油・酒・おろし生姜・ニンニクを揉み込んで10分置き、水気を拭いて片栗粉をまぶします。煮付けにする場合は熱湯をサッと回しかけて霜降りすれば臭みゼロ！",
                            en: "For Tatsuta-age, marinate 10 min in soy sauce, sake, ginger & garlic, then coat with potato starch. For simmering, pour hot water quickly over the cubes to blanch away odor!",
                            zhHans: "炸龙田扬用酱油料酒姜蒜腌10分钟后裹淀粉；红烧则淋一遍滚水快速焯烫去腥即可下锅！",
                            zhHant: "炸龍田揚用醬油米酒薑蒜醃10分鐘後裹太白粉；紅燒則淋一遍滾水快速汆燙去腥即可下鍋！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "揚げ用は下味＋片栗粉、煮付け用は霜降り・水洗いでアクを抜いて調理へ進みます。",
                            en: "Marinate & starch-coat for frying, or blanch & chill for simmering.",
                            zhHans: "油炸腌味裹粉，红烧焯水去腥。",
                            zhHant: "油炸醃味裹粉，紅燒汆燙去腥。"
                        ),
                        tip: LocalizedText(
                            ja: "お刺身用でないサクや余った端材でも、竜田揚げや生姜煮にするとお肉のように美味しく食べられます！",
                            en: "Even leftover trimmings become juicy, meaty bites when fried or simmered with ginger!",
                            zhHans: "边角料做成蒜香炸块或生姜红烧，口感媲美嫩肉！",
                            zhHant: "邊角料做成蒜香炸塊或生薑紅燒，口感媲美嫩肉！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "下味＋片栗粉 / 霜降り", en: "Season+Starch / Blanch", zhHans: "腌味裹粉 / 焯水", zhHant: "醃味裹粉 / 汆燙"),
                            cutInstruction: LocalizedText(ja: "料理に合わせて衣付けまたは湯通し", en: "Coat with starch or quick-blanch", zhHans: "按做法裹粉或淋烫去腥", zhHant: "按做法裹粉或淋燙去腥"),
                            allowsKitchenShears: false
                        )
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
                        id: "hokke-scale",
                        stepNumber: 1,
                        title: LocalizedText(ja: "細かいウロコを尾から頭へこすり落とす", en: "Scrape Fine Scales Tail to Head", zhHans: "从尾向头刮净细小鱼鳞", zhHant: "從尾向頭刮淨細小魚鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "ホッケは細かいウロコがびっしり付いているため、包丁の刃先を30°に立てて尾から頭に向かって丁寧にこすり落とし、流水で洗い流します。",
                            en: "Atka mackerel has fine scales—angle your knife at 30° and scrape carefully from tail to head, then rinse clean under cold water.",
                            zhHans: "花鱼鱼鳞细密，将刀尖立起30°从尾向头仔细刮除后用流水冲净。",
                            zhHant: "花魚魚鱗細密，將刀尖立起30°從尾向頭仔細刮除後用流水沖淨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "皮を傷つけないよう包丁の背または刃先でヒレの際までウロコを落とします。",
                            en: "Scrape fine scales cleanly up to the fin bases without tearing skin.",
                            zhHans: "刮净鱼鳞至鱼鳍根部，注意不要刮破鱼皮。",
                            zhHant: "刮淨魚鱗至魚鰭根部，注意不要刮破魚皮。"
                        ),
                        tip: LocalizedText(
                            ja: "ヌメリも一緒に洗い流しておくと、開くときに手が滑りにくくなります。",
                            en: "Washing off slime during scaling gives you a safer grip when butterflying.",
                            zhHans: "刮鳞时顺便洗去黏液，背开时防滑更安全。",
                            zhHant: "刮鱗時順便洗去黏液，背開時防滑更安全。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "刃角 30°（尾→頭）", en: "30° Tail → Head", zhHans: "刀角 30°（尾→头）", zhHant: "刀角 30°（尾→頭）"),
                            cutInstruction: LocalizedText(ja: "細かいウロコを丁寧に落とす", en: "Scrape fine scales gently", zhHans: "仔细刮去细密鱼鳞", zhHant: "仔細刮去細密魚鱗"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "hokke-headgut",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭を落とし、腹を裂いて内臓と血合いを洗う", en: "Remove Head & Clean Guts / Bloodline", zhHans: "去头剖腹洗净内脏与血合", zhHant: "去頭剖腹洗淨內臟與血合"),
                        beginnerInstruction: LocalizedText(
                            ja: "胸ビレの後ろに包丁を斜めに入れて頭を切り落とし、腹を肛門まで開いて内臓をかき出します。背骨沿いの血合い（血の筋）を爪や歯ブラシで綺麗に洗い流します。",
                            en: "Cut off the head diagonally behind the pectoral fin, slice belly open to the vent to pull guts, and scrub the dark bloodline along the spine clean.",
                            zhHans: "在胸鳍后斜切去头，剖腹至肛门掏净内脏，彻底洗净贴近脊椎的黑血合。",
                            zhHant: "在胸鰭後斜切去頭，剖腹至肛門掏淨內臟，徹底洗淨貼近脊椎的黑血合。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "頭を落として腹を裂き、中骨の血合いに切れ目を入れて流水で洗い流します。",
                            en: "Detach head, gut cleanly, score membrane over bloodline, and rinse thoroughly.",
                            zhHans: "去头剖腹，划开血合薄膜冲净。",
                            zhHant: "去頭剖腹，劃開血合薄膜沖淨。"
                        ),
                        tip: LocalizedText(
                            ja: "血合いをしっかり洗うだけで、焼いたときの臭みが驚くほど消えます！",
                            en: "Rinsing the spine bloodline thoroughly eliminates virtually all fishiness when grilled!",
                            zhHans: "洗净脊椎血合能彻底去除烤制时的腥味！",
                            zhHant: "洗淨脊椎血合能徹底去除烤製時的腥味！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "斜めに頭を落とす", en: "Cut Head Diagonally", zhHans: "斜切去头剖腹", zhHant: "斜切去頭剖腹"),
                            cutInstruction: LocalizedText(ja: "頭と内臓を外し血合いを洗う", en: "Remove head/guts & scrub bloodline", zhHans: "去头内脏并洗净血合", zhHant: "去頭內臟並洗淨血合"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【生食厳禁】ホッケは必ず中心部までしっかり加熱してください。",
                            en: "COOK THOROUGHLY: Never serve Atka mackerel raw.",
                            zhHans: "【严禁生食】务必彻底加热至中心熟透。",
                            zhHant: "【嚴禁生食】務必徹底加熱至中心熟透。"
                        )
                    ),
                    FilletingStep(
                        id: "hokke-1",
                        stepNumber: 3,
                        title: LocalizedText(ja: "背中から中骨に沿って大きく開く", en: "Butterfly Open From Back Along Spine", zhHans: "从背部沿主骨展开", zhHant: "從背部沿主骨展開"),
                        beginnerInstruction: LocalizedText(
                            ja: "背側を手前に置き、中骨の上面に包丁を水平（5°）に当てて背ビレの横から尾まで切り開きます。腹側の皮1枚を残して本のようにパカッと開けば完璧！",
                            en: "Place back toward you, hold the knife flat (5°) above the spine, and slice from dorsal edge to tail, leaving the belly skin intact like an open book!",
                            zhHans: "鱼背朝自己，刀身水平5°贴主骨上方从背鳍旁切至尾部，保留腹部一层皮如翻书般展开！",
                            zhHant: "魚背朝自己，刀身水平5°貼主骨上方從背鰭旁切至尾部，保留腹部一層皮如翻書般展開！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背から中骨に沿って切り開き、中骨を切り離さず観音開きにして整えます。",
                            en: "Butterfly open cleanly from the back along the spine, keeping belly hinge intact.",
                            zhHans: "从背部沿主骨剖开成完整对半蝶形。",
                            zhHant: "從背部沿主骨剖開成完整對半蝶形。"
                        ),
                        tip: LocalizedText(
                            ja: "背開きにすると両面に均等に火が通り、身もふっくらジューシーに焼き上がります。",
                            en: "Butterflying lets both halves cook evenly and stay plump and juicy.",
                            zhHans: "背开使鱼身受热均匀，烤出来鲜嫩多汁。",
                            zhHant: "背開使魚身受熱均勻，烤出來鮮嫩多汁。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.backOpen),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 5°（背開き）", en: "5° Back Butterfly", zhHans: "角度 5°（背开）", zhHant: "角度 5°（背開）"),
                            cutInstruction: LocalizedText(ja: "中骨に沿って本のように開く", en: "Open flat along spine", zhHans: "沿主骨像翻书般展开", zhHant: "沿主骨像翻書般展開"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "hokke-salt",
                        stepNumber: 4,
                        title: LocalizedText(ja: "振り塩10分で水気を拭いて焼きへ", en: "Salt 10 Min, Pat Dry & Prep to Grill", zhHans: "撒盐10分钟擦干准备煎烤", zhHant: "撒鹽10分鐘擦乾準備煎烤"),
                        beginnerInstruction: LocalizedText(
                            ja: "開いたホッケの両面に塩を軽く振り、10分置いて出た水分をキッチンペーパーで拭き取ります。クッキングシートを敷いたフライパンでしっかり中心まで焼けば完成！",
                            en: "Lightly salt both sides of the butterflied fish, rest 10 min, blot moisture dry, and grill thoroughly on parchment paper!",
                            zhHans: "两面薄撒盐静置10分钟，用厨房纸吸干渗出水分，垫烘焙纸彻底煎烤至熟透！",
                            zhHant: "兩面薄撒鹽靜置10分鐘，用廚房紙吸乾滲出水分，墊烘焙紙徹底煎烤至熟透！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "立て塩または振り塩をして10分置き、水気を拭き取って焼きに入ります。",
                            en: "Salt 10 min, blot surface dry, and proceed to grill thoroughly.",
                            zhHans: "盐渍10分钟擦干后进行烤制。",
                            zhHant: "鹽漬10分鐘擦乾後進行烤製。"
                        ),
                        tip: LocalizedText(
                            ja: "皮がフライパンにくっつきやすいので、クッキングシートを敷いて焼くと綺麗に仕上がります。",
                            en: "Grill on parchment paper in a frying pan so the skin never sticks.",
                            zhHans: "平底锅垫烘焙纸煎烤，鱼皮完整不粘锅。",
                            zhHant: "平底鍋墊烘焙紙煎烤，魚皮完整不黏鍋。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "振り塩 10分・必ず加熱", en: "10m Salt • Cook Well", zhHans: "撒盐10分钟・务必熟食", zhHant: "撒鹽10分鐘・務必熟食"),
                            cutInstruction: LocalizedText(ja: "水分を拭き取り加熱調理へ", en: "Pat dry & cook thoroughly", zhHans: "吸干水分彻底加热", zhHant: "吸乾水分徹底加熱"),
                            allowsKitchenShears: true
                        ),
                        timerSeconds: 600
                    )
                ]
            ),
            FilletingRoute(
                id: "hokke-fillet",
                dishCategory: .fry,
                additionalDishCategories: [.grilled, .kanroniNanban, .meatballs],
                routeTitle: LocalizedText(ja: "三枚おろし（ムニエル・フライ用）", en: "3-Piece Fillet (Meunière / Fry)", zhHans: "三片切（香煎・炸鱼排专用）", zhHant: "三片切（香煎・炸魚排專用）"),
                estimatedMinutes: 12,
                steps: [
                    FilletingStep(
                        id: "hokke-3-clean",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ウロコ取り・頭落とし＆内臓血合い洗い", en: "Scale, Remove Head & Clean Guts", zhHans: "刮鳞去头并洗净内脏血合", zhHant: "刮鱗去頭並洗淨內臟血合"),
                        beginnerInstruction: LocalizedText(
                            ja: "尾から頭方向へ細かいウロコを包丁でこすり落とし、胸ビレ後ろから斜めに頭を落とします。腹を裂いて内臓と背骨沿いの血合いを流水で綺麗に洗い、水気を拭き取ります。",
                            en: "Scrape fine scales tail-to-head, cut head diagonally behind the pectoral fin, slit belly to remove guts and bloodline, rinse clean, and pat dry.",
                            zhHans: "从尾向头刮净细鳞，胸鳍后斜切去头，剖腹掏净内脏与血合后冲净擦干。",
                            zhHant: "從尾向頭刮淨細鱗，胸鰭後斜切去頭，剖腹掏淨內臟與血合後沖淨擦乾。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "ウロコ・頭・内臓・血合いを処理し、水気を拭き取って三枚おろしの準備をします。",
                            en: "Clean scales, head, guts, and bloodline, then pat dry for filleting.",
                            zhHans: "去鳞去头去内脏洗净擦干准备三片切。",
                            zhHant: "去鱗去頭去內臟洗淨擦乾準備三片切。"
                        ),
                        tip: LocalizedText(
                            ja: "ホッケは身が柔らかく水気が出やすいので、洗った後にペーパーでしっかり拭くのが崩れないコツです。",
                            en: "Atka mackerel flesh is delicate—pat completely dry after rinsing so it stays firm.",
                            zhHans: "花鱼肉软易出水，洗后擦干才不容易碎。",
                            zhHant: "花魚肉軟易出水，洗後擦乾才不容易碎。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "ウロコ→頭・内臓洗い", en: "Scale → Head & Gut", zhHans: "去鳞→去头内脏", zhHant: "去鱗→去頭內臟"),
                            cutInstruction: LocalizedText(ja: "ウロコと頭・内臓を取り水気を拭く", en: "Scale, clean head/guts & dry", zhHans: "刮鳞去头内脏并擦干", zhHant: "刮鱗去頭內臟並擦乾"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "hokke-3-fillet",
                        stepNumber: 2,
                        title: LocalizedText(ja: "中骨に沿って三枚におろす", en: "3-Piece Fillet Along Spine", zhHans: "沿脊骨片成三片", zhHant: "沿脊骨片成三片"),
                        beginnerInstruction: LocalizedText(
                            ja: "背側・腹側と順に中骨に刃を当てながら切り込みを入れ、最後に中骨と身のつながりを切り離して半身を外します。裏返して反対側も同様におろし、上下の身と中骨の3枚にします。",
                            en: "Score along the back and belly down to the spine, sever along the center bone to lift the top fillet, then flip and repeat to yield two fillets and the frame.",
                            zhHans: "依次从背部和腹部贴骨切入，沿脊骨切断连接取下半边鱼肉，翻面同样片成三枚。",
                            zhHant: "依序從背部和腹部貼骨切入，沿脊骨切斷連接取下半邊魚肉，翻面同樣片成三枚。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背→腹の順に中骨に沿わせ、上下2枚のフィレと中骨におろします。",
                            en: "Fillet along the spine into two boneless-side fillets and the frame.",
                            zhHans: "贴骨片下两片鱼柳与中骨。",
                            zhHant: "貼骨片下兩片魚柳與中骨。"
                        ),
                        tip: LocalizedText(
                            ja: "ムニエルやフライ用は、中骨を外した2枚のフィレにすることで子どもでも骨を気にせずパクパク食べられます！",
                            en: "3-piece filleting removes the spine completely—ideal for kid-friendly pan-frying or crispy fish fry!",
                            zhHans: "三片切完全去除大脊骨，做香煎或炸鱼排更适合全家享用！",
                            zhHant: "三片切完全去除大脊骨，做香煎或炸魚排更適合全家享用！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "中骨に沿わせて水平 10°", en: "10° Along Spine", zhHans: "贴脊骨水平 10°", zhHant: "貼脊骨水平 10°"),
                            cutInstruction: LocalizedText(ja: "背→腹から切り込み3枚におろす", en: "Cut back & belly to 3-piece fillet", zhHans: "从背腹切入片成三枚", zhHant: "從背腹切入片成三枚"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "hokke-3-bones",
                        stepNumber: 3,
                        title: LocalizedText(ja: "背ビレと腹骨を切り落とす", en: "Cut Off Dorsal Fin & Belly Ribs", zhHans: "切下背鳍与腹骨", zhHant: "切下背鰭與腹骨"),
                        beginnerInstruction: LocalizedText(
                            ja: "おろした身を皮を下にして置き、背ビレのついた細い部分を包丁で斜めに切り落とします。次に腹側の薄い腹骨の部分を、包丁を寝かせて薄くそぎ切るように切り落とします。",
                            en: "Lay the fillet skin-down and cut off the narrow strip along the back that holds the dorsal fin. Then slice off the thin belly rib section with the knife laid almost flat.",
                            zhHans: "将鱼片皮朝下放，斜切掉带背鳍的细条。再将刀放平，薄薄片掉腹侧的薄腹骨部分。",
                            zhHant: "將魚片皮朝下放，斜切掉帶背鰭的細條。再將刀放平，薄薄片掉腹側的薄腹骨部分。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨をすき取り、中央の小骨を骨抜きで抜いて完全に骨なしフィレにします。",
                            en: "Shave belly ribs and pluck all center pin bones for boneless fillets.",
                            zhHans: "片去腹骨并拔净中线小刺。",
                            zhHant: "片去腹骨並拔淨中線小刺。"
                        ),
                        tip: LocalizedText(
                            ja: "指先で身の真ん中をそっとなぞって引っかかる骨がないか確認すると安心です。",
                            en: "Run a fingertip gently down the center seam to double-check no pin bones remain.",
                            zhHans: "拔完后用指尖轻摸中线复检，确保无刺更安心。",
                            zhHant: "拔完後用指尖輕摸中線複檢，確保無刺更安心。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "腹骨 15° + 骨抜き", en: "15° Ribs + Tweezers", zhHans: "腹骨15° + 拔刺", zhHant: "腹骨15° + 拔刺"),
                            cutInstruction: LocalizedText(ja: "腹骨と小骨を完全に取り除く", en: "Shave ribs & pull pin bones", zhHans: "去腹骨并拔除小刺", zhHant: "去腹骨並拔除小刺"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "hokke-3-prep",
                        stepNumber: 4,
                        title: LocalizedText(ja: "皮を引き、食べやすい切り身にする", en: "Skin & Cut into Portions", zhHans: "去皮并切成适口鱼块", zhHant: "去皮並切成適口魚塊"),
                        beginnerInstruction: LocalizedText(
                            ja: "皮を下にして尾側の端に包丁を入れ、皮を手で引きながら包丁を前へ滑らせて身から皮を外します。皮を外した身を、フライやムニエルに使いやすい棒状（幅2〜3cm）に切り分けます。",
                            en: "With the skin down, slip the knife in at the tail end, pull the skin with your hand and slide the blade forward to separate the flesh. Cut the skinned fillet into 2–3 cm sticks, ready for frying or meunière.",
                            zhHans: "皮朝下从尾端下刀，一手拉皮一手将刀向前推，使鱼肉与鱼皮分离。再将去皮鱼肉切成2～3cm宽的条状，方便做炸鱼或香煎。",
                            zhHant: "皮朝下從尾端下刀，一手拉皮一手將刀向前推，使魚肉與魚皮分離。再將去皮魚肉切成2～3cm寬的條狀，方便做炸魚或香煎。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "食べやすい幅に切り分けて振り塩し、水気を拭いて粉付け準備をします。",
                            en: "Portion cleanly, salt, blot dry, and dust with flour.",
                            zhHans: "切块盐渍擦干后拍粉。",
                            zhHant: "切塊鹽漬擦乾後拍粉。"
                        ),
                        tip: LocalizedText(
                            ja: "ムニエルは皮目から焼き、フライは170℃の油で3〜4分かけて中までしっかり火を通しましょう。",
                            en: "Sear skin-side down for meunière, or deep-fry 3–4 min at 170°C until cooked through.",
                            zhHans: "香煎先煎鱼皮，油炸170℃炸3-4分钟确保中心熟透。",
                            zhHant: "香煎先煎魚皮，油炸170℃炸3-4分鐘確保中心熟透。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "切り分け→塩・粉付け", en: "Portion → Salt & Dust", zhHans: "切块→撒盐拍粉", zhHant: "切塊→撒鹽拍粉"),
                            cutInstruction: LocalizedText(ja: "食べやすく切り水気を拭く", en: "Portion & blot dry thoroughly", zhHans: "切块并彻底擦干", zhHant: "切塊並徹底擦乾"),
                            allowsKitchenShears: false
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
        name: LocalizedText(ja: "タラ（真鱈・1匹〜切り身）", en: "Pacific Cod (Whole & Fillet)", zhHans: "真鳕鱼（整鱼与鱼块）", zhHant: "真鱈魚（整魚與魚塊）"),
        subtitle: LocalizedText(
            ja: "1匹のウロコ・頭・内臓処理〜三枚おろしから、鍋・ムニエルの水抜きテクまで",
            en: "From whole-cod cleaning & 3-piece filleting to salting prep for hot pot & meunière",
            zhHans: "从整鱼去鳞、去头内脏、三片切到火锅与香煎去水预处理",
            zhHant: "從整魚去鱗、去頭內臟、三片切到火鍋與香煎去水前處理"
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
                additionalDishCategories: [.grilled, .kanroniNanban, .meatballs],
                routeTitle: LocalizedText(ja: "1匹からの捌き〜鍋・ムニエル下処理", en: "Whole Cod 3-Piece Fillet to Hot Pot / Meunière", zhHans: "整鱼三片切〜火锅与香煎处理", zhHant: "整魚三片切〜火鍋與香煎處理"),
                estimatedMinutes: 16,
                steps: [
                    FilletingStep(
                        id: "tara-scale",
                        stepNumber: 1,
                        title: LocalizedText(ja: "細かいウロコと表面のヌメリを取る", en: "Scrape Fine Scales & Slime", zhHans: "刮去细鳞与表面黏液", zhHant: "刮去細鱗與表面黏液"),
                        beginnerInstruction: LocalizedText(
                            ja: "マダラの皮表面には細かいウロコと独特のヌメリがあります。包丁の背を30°に当てて尾から頭に向かって優しくこすり落とし、流水でヌメリを洗い流します。",
                            en: "Pacific cod has fine scales and surface slime—gently scrape from tail to head at 30° using the back of your knife, then rinse clean under cold water.",
                            zhHans: "真鳕鱼表面有细鳞和黏液，用刀背呈30°从尾向头轻刮去除，再用流水洗净黏液。",
                            zhHant: "真鱈魚表面有細鱗和黏液，用刀背呈30°從尾向頭輕刮去除，再用流水洗淨黏液。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "尾から頭方向へ細かいウロコとヌメリを包丁の背で落とし、水洗いして水気を拭きます。",
                            en: "Scrape fine scales and slime tail-to-head with the knife spine, rinse, and pat dry.",
                            zhHans: "用刀背从尾向头刮净细鳞黏液后洗净擦干。",
                            zhHant: "用刀背從尾向頭刮淨細鱗黏液後洗淨擦乾。"
                        ),
                        tip: LocalizedText(
                            ja: "タラの皮は破れやすいので、力を入れすぎず包丁の背でなでるように落とすのがコツです。",
                            en: "Cod skin tears easily—use a light, gentle sweeping motion with the back of the blade.",
                            zhHans: "鳕鱼皮较薄易破，用力轻柔顺刮即可。",
                            zhHant: "鱈魚皮較薄易破，用力輕柔順刮即可。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁の背 30°（優しく）", en: "Knife Spine 30° (Gentle)", zhHans: "刀背 30°（轻柔）", zhHant: "刀背 30°（輕柔）"),
                            cutInstruction: LocalizedText(ja: "尾→頭へウロコとヌメリを落とす", en: "Scrape scales & slime tail → head", zhHans: "从尾向头刮净鱼鳞黏液", zhHant: "從尾向頭刮淨魚鱗黏液"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "tara-headgut",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭を落とし、腹を裂いて内臓（白子・たらこ）と血合いを取る", en: "Remove Head, Separate Roe/Milt & Clean Guts", zhHans: "去头剖腹取出内脏（鱼白/鱼籽）与血合", zhHant: "去頭剖腹取出內臟（魚白/魚卵）與血合"),
                        beginnerInstruction: LocalizedText(
                            ja: "胸ビレの後ろから斜めに包丁を入れて頭を落とします。腹を肛門まで浅く切り開き、冬場に入っている「白子（タチ）」や「たらこ（真子）」を傷つけないようそっと取り分けます。残りの内臓と背骨沿いの血合いを流水で綺麗に洗い流します。",
                            en: "Cut diagonally behind the pectoral fin to remove the head. Shallowly slit the belly to carefully set aside prized milt or roe if present, then remove remaining guts and rinse the spine bloodline clean.",
                            zhHans: "从胸鳍后斜切去头，浅剖鱼腹小心取出冬季珍贵的鱼白或鱼籽，再清理其余内脏并洗净脊骨血合。",
                            zhHant: "從胸鰭後斜切去頭，淺剖魚腹小心取出冬季珍貴的魚白或魚卵，再清理其餘內臟並洗淨脊骨血合。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "頭を落として腹を裂き、白子・真子を取り分けてから内臓と血合いを洗い出します。",
                            en: "Detach head, slit belly carefully to save roe/milt, then clean guts and bloodline.",
                            zhHans: "去头剖腹，先取出鱼白鱼籽再洗净内脏与血合。",
                            zhHant: "去頭剖腹，先取出魚白魚卵再洗淨內臟與血合。"
                        ),
                        tip: LocalizedText(
                            ja: "白子やたらこが入っていたら大当たり！軽く塩水で洗って鍋やポン酢で楽しめます。",
                            en: "Finding milt or roe inside winter cod is a bonus—rinse lightly in salted water for hot pot!",
                            zhHans: "冬季真鳕鱼常带鱼白或鱼籽，用淡盐水略洗即可下锅超鲜美！",
                            zhHant: "冬季真鱈魚常帶魚白或魚卵，用淡鹽水略洗即可下鍋超鮮美！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "腹は浅く・白子注意", en: "Shallow Belly Cut", zhHans: "浅剖鱼腹防破", zhHant: "淺剖魚腹防破"),
                            cutInstruction: LocalizedText(ja: "頭を落とし内臓と血合いを洗う", en: "Remove head, clean guts & rinse", zhHans: "去头清内脏并洗净血合", zhHant: "去頭清內臟並洗淨血合"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "tara-fillet",
                        stepNumber: 3,
                        title: LocalizedText(ja: "中骨に沿って三枚におろす", en: "3-Piece Fillet Along the Spine", zhHans: "沿脊骨片成三片", zhHant: "沿脊骨片成三片"),
                        beginnerInstruction: LocalizedText(
                            ja: "背側・腹側の順に中骨に刃を当てながら切り込み、中骨の上を包丁で滑らせて上身を外します。タラは身が柔らかいので手で身を持ち上げすぎず、まな板に沿わせながら反対側も同様におろします。",
                            en: "Slice from back then belly down to the spine and glide the blade along the backbone to detach the top fillet. Support the soft flesh gently on the board as you flip and repeat.",
                            zhHans: "依次从背部和腹部贴脊骨切入片下鱼肉；鳕鱼肉软，切勿用力提拉，平贴砧板翻面片成三枚。",
                            zhHant: "依序從背部和腹部貼脊骨切入片下魚肉；鱈魚肉軟，切勿用力提拉，平貼砧板翻面片成三枚。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "身割れを防ぐため刃を大きく動かさず、中骨に沿って3枚におろします。",
                            en: "Use smooth steady cuts along the spine so the delicate flesh stays intact.",
                            zhHans: "稳妥贴骨下刀避免肉碎，片成三枚。",
                            zhHant: "穩妥貼骨下刀避免肉碎，片成三枚。"
                        ),
                        tip: LocalizedText(
                            ja: "頭と中骨（アラ）は捨てずに鍋の出汁やタラ汁（じゃっぱ汁）にすると極上の旨味が出ます！",
                            en: "Simmer the head and spine for deeply flavorful winter cod broth!",
                            zhHans: "鱼头和鱼骨用来煮火锅汤底鲜甜无比！",
                            zhHant: "魚頭和魚骨用來煮火鍋湯底鮮甜無比！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.threePieceFillet),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "中骨に沿わせて水平 10°", en: "10° Along Spine", zhHans: "贴脊骨水平 10°", zhHant: "貼脊骨水平 10°"),
                            cutInstruction: LocalizedText(ja: "柔らかな身を崩さず三枚におろす", en: "3-piece fillet gently along spine", zhHans: "轻柔贴骨片成三枚", zhHant: "輕柔貼骨片成三枚"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "tara-bone",
                        stepNumber: 4,
                        title: LocalizedText(ja: "太い骨と血合い骨を抜き取る", en: "Trim Thick Bones & Pluck Pin Bones", zhHans: "剪除粗骨并拔出小刺", zhHant: "剪除粗骨並拔出小刺"),
                        beginnerInstruction: LocalizedText(
                            ja: "切り身の中央を指でなぞって硬い骨を探し、太い骨はキッチンバサミで切り落とし、細い血合い骨は骨抜きで頭側へ斜めに引き抜きます。",
                            en: "Feel along the center for bones: snip thick rib bones with kitchen shears, and pull center pin bones diagonally with tweezers.",
                            zhHans: "用手指摸出鱼刺位置，粗骨用厨房剪剪掉，中间细刺用鱼骨夹斜向拔出。",
                            zhHant: "用手指摸出魚刺位置，粗骨用料理剪剪掉，中間細刺用魚骨夾斜向拔出。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "残っている腹骨を薄くすき取り、中骨沿いの小骨を骨抜きで抜きます。",
                            en: "Trim residual belly ribs thinly and pluck all center pin bones.",
                            zhHans: "薄削余骨并用骨夹拔除中线刺。",
                            zhHant: "薄削餘骨並用骨夾拔除中線刺。"
                        ),
                        tip: LocalizedText(
                            ja: "タラの骨は太いですが身が柔らかいので、左手で周りの身を押さえながら抜くと綺麗に取れます。",
                            en: "Cod flesh is soft—press gently around the bone with your other hand while pulling.",
                            zhHans: "鳕鱼肉较嫩，拔刺时左手轻按周围防破肉。",
                            zhHant: "鱈魚肉較嫩，拔刺時左手輕按周圍防破肉。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "骨抜き＋ハサミOK", en: "Tweezers + Shears OK", zhHans: "鱼骨夹＋剪刀即可", zhHant: "魚骨夾＋剪刀即可"),
                            cutInstruction: LocalizedText(ja: "太い骨と小骨を取り除く", en: "Remove thick & pin bones", zhHans: "去除粗骨与小刺", zhHant: "去除粗骨與小刺"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "tara-1",
                        stepNumber: 5,
                        title: LocalizedText(ja: "振り塩10分で余分な水分と臭みを抜く", en: "Salt 10 Min to Firm Up Flesh", zhHans: "撒盐10分钟去腥紧肉", zhHant: "撒鹽10分鐘去腥緊肉"),
                        beginnerInstruction: LocalizedText(
                            ja: "三枚におろした身（または切り身）に軽く塩を振って10分置き、浮き出た水分をキッチンペーパーで押さえてしっかり拭き取ります。これで柔らかいタラの身がキュッと締まります。",
                            en: "Lightly salt the fillets, rest 10 min, and gently press dry with paper towels to draw out excess moisture and firm up the delicate flesh.",
                            zhHans: "在鱼肉两面薄撒盐静置10分钟，用厨房纸按压吸干渗出的水分，使软嫩鱼肉更紧实。",
                            zhHant: "在魚肉兩面薄撒鹽靜置10分鐘，用廚房紙按壓吸乾滲出的水分，使軟嫩魚肉更緊實。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "振り塩をして10分置き、ドリップをペーパーで拭き取って臭みを抜きます。",
                            en: "Salt 10 min and blot away moisture thoroughly before portioning.",
                            zhHans: "盐渍10分钟后吸干渗水去腥。",
                            zhHant: "鹽漬10分鐘後吸乾滲水去腥。"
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
                            angleLabel: LocalizedText(ja: "振り塩 10分タイマー", en: "10-Min Salt Rest", zhHans: "撒盐静置 10分钟", zhHant: "撒鹽靜置 10分鐘"),
                            cutInstruction: LocalizedText(ja: "出た水気をペーパーで拭く", en: "Blot away released moisture", zhHans: "吸干析出的水分", zhHant: "吸乾析出的水分"),
                            allowsKitchenShears: true
                        ),
                        timerSeconds: 600
                    ),
                    FilletingStep(
                        id: "tara-cut",
                        stepNumber: 6,
                        title: LocalizedText(ja: "包丁を45°に寝かせて一口大にそぎ切り", en: "Slice Bite-Size Pieces at 45° Angle", zhHans: "刀身斜45°切适口块", zhHant: "刀身斜45°切適口塊"),
                        beginnerInstruction: LocalizedText(
                            ja: "鍋用なら包丁を45°に寝かせて、皮を下にして一口大のそぎ切りにします。斜めに切ることで表面積が広がり、火通りが早く身崩れしにくくなります。",
                            en: "For hot pot, place skin-side down and slice bite-size pieces at a 45° angle—diagonal cuts cook faster and stay intact.",
                            zhHans: "炖锅用时将鱼皮朝下，刀身斜45°片切适口块，斜面受热均匀不易散。",
                            zhHant: "燉鍋用時將魚皮朝下，刀身斜45°片切適口塊，斜面受熱均勻不易散。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "鍋用は一口大のそぎ切りに、ムニエルやフライ用は2〜3等分に切り分けます。",
                            en: "Slice on a 45° bias for hot pot, or cut into 2–3 portions for meunière.",
                            zhHans: "火锅斜切大块，香煎切成2-3份。",
                            zhHant: "火鍋斜切大塊，香煎切成2-3份。"
                        ),
                        tip: LocalizedText(
                            ja: "皮付きの場合は、最後に皮だけスッと引き切ると綺麗に切り離せます。",
                            en: "Cut cleanly through the skin at the end of each stroke so the flesh doesn't pull.",
                            zhHans: "最后干脆切断鱼皮，防止撕扯鱼肉。",
                            zhHant: "最後乾脆切斷魚皮，防止撕扯魚肉。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁角度 45°（そぎ切り）", en: "Angle 45° (Bias Cut)", zhHans: "角度 45°（斜片切）", zhHant: "角度 45°（斜片切）"),
                            cutInstruction: LocalizedText(ja: "皮を下にして一口大にそぎ切る", en: "Skin-down, slice on a 45° bias", zhHans: "鱼皮朝下斜45°切片", zhHant: "魚皮朝下斜45°切片"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "tara-blanch",
                        stepNumber: 7,
                        title: LocalizedText(ja: "鍋用は熱湯霜降り・ムニエル用は粉付け", en: "Blanch for Hot Pot or Flour for Pan-Fry", zhHans: "火锅用焯水・香煎用拍粉", zhHant: "火鍋用汆燙・香煎用拍粉"),
                        beginnerInstruction: LocalizedText(
                            ja: "鍋に入れる場合はザルに並べて80〜90℃の熱湯をサッと回しかけ、すぐ冷水へ浸して水気を拭きます（臭みゼロ！）。ムニエル用は薄力粉を薄くまぶします。",
                            en: "For hot pot, pour 85°C hot water quickly over the cuts, chill in cold water, and pat dry for a crystal-clear broth. For meunière, dust lightly with flour.",
                            zhHans: "下锅前用85℃热水快速淋烫过冷水吸干，汤底清澈不腥；香煎则拍薄面粉即可。",
                            zhHant: "下鍋前用85℃熱水快速淋燙過冷水吸乾，湯底清澈不腥；香煎則拍薄麵粉即可。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "鍋用は湯通しして冷水で締め、ムニエル用は水気を拭いて粉をまぶします。",
                            en: "Blanch & chill for hot pot, or blot dry & dust flour for pan-searing.",
                            zhHans: "火锅焯水定型，香煎擦干裹粉。",
                            zhHant: "火鍋汆燙定型，香煎擦乾裹粉。"
                        ),
                        tip: LocalizedText(
                            ja: "ムニエルは皮目から中火でカリッと焼き、最後にバターを絡めると香ばしさ満点です！",
                            en: "Pan-fry skin-side down first until crisp, then baste with butter at the end!",
                            zhHans: "香煎时先煎鱼皮至金黄酥脆，最后淋黄油超香！",
                            zhHant: "香煎時先煎魚皮至金黃酥脆，最後淋奶油超香！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "霜降り 5秒 / 必ず加熱", en: "5s Blanch • Cook Well", zhHans: "焯水5秒・务必熟食", zhHant: "汆燙5秒・務必熟食"),
                            cutInstruction: LocalizedText(ja: "湯通し後冷水へ・中心まで加熱", en: "Blanch, chill & cook thoroughly", zhHans: "焯水过冷水后彻底煮熟", zhHant: "汆燙過冷水後徹底煮熟"),
                            allowsKitchenShears: true
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "tara-fry-meuniere",
                dishCategory: .fry,
                additionalDishCategories: [.grilled],
                routeTitle: LocalizedText(ja: "フライ・ムニエル用（骨抜き＆水抜き）", en: "Fillet & Portion Prep for Fry / Meunière", zhHans: "炸鱼排・香煎专用（拔刺去水）", zhHant: "炸魚排・香煎專用（拔刺去水）"),
                estimatedMinutes: 8,
                steps: [
                    FilletingStep(
                        id: "tara-fry-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "小骨を抜き取り、振り塩10分で水気を拭く", en: "Remove Pin Bones & Salt 10 Min to Drain", zhHans: "拔净鱼刺并撒盐10分钟吸干水分", zhHant: "拔淨魚刺並撒鹽10分鐘吸乾水分"),
                        beginnerInstruction: LocalizedText(
                            ja: "三枚におろした身（または切り身）を指でなぞって小骨を骨抜きで引き抜き、両面に軽く塩を振って10分置いたら、浮き出た水分をペーパーでしっかり拭き取ります。",
                            en: "Feel along the fillet for pin bones and pull them out with tweezers, lightly salt both sides for 10 min, and blot all released moisture dry with paper towels.",
                            zhHans: "用手指摸出鱼肉小刺并用夹子拔净，两面薄撒盐静置10分钟，用厨房纸吸干渗出的多余水分。",
                            zhHant: "用手指摸出魚肉小刺並用夾子拔淨，兩面薄撒鹽靜置10分鐘，用廚房紙吸乾滲出的多餘水分。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "腹骨と血合い骨を完全に除き、振り塩で水分と臭みを抜いて身を引き締めます。",
                            en: "Clear ribs and pin bones completely, then salt-drain to firm the delicate flesh.",
                            zhHans: "清除腹骨与小刺，撒盐去水令鱼肉紧实。",
                            zhHant: "清除腹骨與小刺，撒鹽去水令魚肉緊實。"
                        ),
                        tip: LocalizedText(
                            ja: "タラは水分が多い魚なので、水抜きをしっかりするほどフライの衣がサクサクに揚がります！",
                            en: "Cod holds extra moisture—thoroughly blotting dry keeps fried breading super crisp!",
                            zhHans: "鳕鱼水分多，吸干水分后炸制更酥脆、不脱糊！",
                            zhHant: "鱈魚水分多，吸乾水分後炸製更酥脆、不脫糊！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "小骨抜き＋振り塩10分", en: "Pin-Bone + 10m Salt", zhHans: "拔刺＋撒盐10分钟", zhHant: "拔刺＋撒鹽10分鐘"),
                            cutInstruction: LocalizedText(ja: "小骨を抜き水気をしっかり拭く", en: "Pull pin bones & blot bone-dry", zhHans: "拔除鱼刺并彻底擦干", zhHant: "拔除魚刺並徹底擦乾"),
                            allowsKitchenShears: false
                        ),
                        timerSeconds: 600
                    ),
                    FilletingStep(
                        id: "tara-fry-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "食べやすい大きさに切り、薄力粉を軽くまぶす", en: "Cut Portions & Dust Lightly with Flour", zhHans: "切适口块并拍薄面粉", zhHant: "切適口塊並拍薄麵粉"),
                        beginnerInstruction: LocalizedText(
                            ja: "フライ用はひと口大〜2等分に切り分け、ムニエル用は皮目に2本切り込みを入れてから、表面に薄く薄力粉をまぶせば焼く・揚げる準備完了！",
                            en: "Cut into bite-size portions for frying (or score skin twice for meunière), then dust lightly with all-purpose flour so breading or butter sears crisply!",
                            zhHans: "炸鱼排切成适口块，香煎则在鱼皮划两刀，表面薄拍一层低筋面粉即可下锅！",
                            zhHant: "炸魚排切成適口塊，香煎則在魚皮劃兩刀，表面薄拍一層低筋麵粉即可下鍋！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "用途に合わせて均等に切り分け、焼く・揚げる直前に打ち粉を薄くまとわせます。",
                            en: "Portion evenly and dust lightly with flour right before cooking.",
                            zhHans: "按做法均匀分块并在下锅前拍薄粉。",
                            zhHant: "按做法均勻分塊並在下鍋前拍薄粉。"
                        ),
                        tip: LocalizedText(
                            ja: "フィッシュ＆チップスやタルタルソース添えのタラフライは子どもに大人気の定番メニューです！",
                            en: "Crispy cod fish & chips with tartar sauce is a guaranteed family favorite!",
                            zhHans: "外酥里嫩的炸鳕鱼排配塔塔酱深受孩子喜爱！",
                            zhHant: "外酥裡嫩的炸鱈魚排配塔塔醬深受孩子喜愛！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "切り分け＋打ち粉", en: "Portion + Flour Dust", zhHans: "分块＋拍薄粉", zhHant: "分塊＋拍薄粉"),
                            cutInstruction: LocalizedText(ja: "均等に切り分けて薄力粉を振る", en: "Portion evenly & dust with flour", zhHans: "均匀分块并薄拍面粉", zhHant: "均勻分塊並薄拍麵粉"),
                            allowsKitchenShears: false
                        )
                    )
                ]
            ),
            FilletingRoute(
                id: "tara-offal",
                dishCategory: .hotpot,
                additionalDishCategories: [.simmered],
                routeTitle: LocalizedText(ja: "白子（タチ）・真子（たらこ）・肝の下処理", en: "Cod Milt (Shirako), Roe (Mako) & Liver Prep", zhHans: "真鳕白子・鱼籽（真子）・鱼肝处理", zhHant: "真鱈白子・魚卵（真子）・魚肝處理"),
                estimatedMinutes: 10,
                steps: [
                    FilletingStep(
                        id: "tara-shirako",
                        stepNumber: 1,
                        title: LocalizedText(ja: "白子（タチ）の筋・血合い取りと塩洗い・湯引き", en: "Clean Cod Milt (Shirako), Salt-Wash & Blanch", zhHans: "清理鳕鱼白子血丝盐洗并焯水", zhHant: "清理鱈魚白子血絲鹽洗並汆燙"),
                        beginnerInstruction: LocalizedText(
                            ja: "真鱈の白子は赤い筋（血管）と硬い部分を包丁の背や手で外し、一口大に切り分けてから塩で優しく洗い、熱湯で30秒ほどサッと湯引きして冷水で締めます。",
                            en: "Remove dark veins and tough stems from cod shirako, cut into bite-size lobes, gently rinse in salted water, blanch for 30 sec in simmering water, and chill in cold water.",
                            zhHans: "挑除真鳕白子上的粗血丝与硬蒂，切分适口块后盐洗去黏液，沸水轻烫30秒后过冷水备用。",
                            zhHant: "挑除真鱈白子上的粗血絲與硬蒂，切分適口塊後鹽洗去黏液，沸水輕燙30秒後過冷水備用。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "血管・結合部を切り分け、塩水洗いのあと沸騰湯で短時間湯引きして氷水に落とします。",
                            en: "Separate lobes cleanly, salt-rinse, and brief-blanch into ice water.",
                            zhHans: "分切白子并盐洗，快速焯烫后过冰水定型。",
                            zhHant: "分切白子並鹽洗，快速汆燙後過冰水定型。"
                        ),
                        tip: LocalizedText(
                            ja: "湯引きした白子はそのままポン酢で、または鍋やバタームニエルにしても濃厚クリーミーで絶品です！",
                            en: "Enjoy blanched shirako in hot pot, butter-seared, or warm with ponzu!",
                            zhHans: "焯烫后的白子入火锅、浇柚子醋或黄油煎烤都入口即化！",
                            zhHant: "汆燙後的白子入火鍋、淋柚子醋或奶油煎烤都入口即化！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "筋取り＋湯引き30秒", en: "Trim Veins + 30s Blanch", zhHans: "去血丝＋焯水30秒", zhHant: "去血絲＋汆燙30秒"),
                            cutInstruction: LocalizedText(ja: "血合いを外し一口大で湯引き", en: "Clean veins, portion & blanch", zhHans: "清理血丝切块后焯水", zhHant: "清理血絲切塊後汆燙"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "tara-mako",
                        stepNumber: 2,
                        title: LocalizedText(ja: "真子（たらこ）の薄皮掃除と一口大カット", en: "Clean Cod Roe (Mako) & Slice into Portions", zhHans: "清理真子（鳕鱼籽）并切适口段", zhHant: "清理真子（鱈魚卵）並切適口段"),
                        beginnerInstruction: LocalizedText(
                            ja: "真鱈の卵（真子）は表面の太い血管を指で軽くしごいて血を抜き、水洗いして水気を拭いてから、煮崩れしないよう3〜4cm幅に輪切りにして煮付けに！",
                            en: "Gently press blood out from surface veins on cod roe (mako), rinse quickly and pat dry, then slice into 3–4 cm rounds so it blooms cleanly when simmered!",
                            zhHans: "轻压表面血管挤出余血，流水略洗擦干后切成3-4cm厚段即可红烧，粒粒分明不散碎！",
                            zhHant: "輕壓表面血管擠出餘血，流水略洗擦乾後切成3-4cm厚段即可紅燒，粒粒分明不散碎！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "血管の血をしごき出して水洗いし、3〜4cm幅の輪切りにして甘辛く煮付けます。",
                            en: "Clear surface blood veins, rinse gently, and slice 3–4 cm thick for simmering.",
                            zhHans: "挤去血管余血洗净后切3-4cm厚段红烧。",
                            zhHant: "擠去血管餘血洗淨後切3-4cm厚段紅燒。"
                        ),
                        tip: LocalizedText(
                            ja: "真子を煮るときに少し切り目や輪切りにしておくと、中まで味が染みて「花の蕾」のように開きます！",
                            en: "Slicing into 3–4 cm rounds lets the roe flower open and soak up sweet soy broth!",
                            zhHans: "切厚段炖煮会如花苞般绽开，入味极佳！",
                            zhHant: "切厚段燉煮會如花苞般綻開，入味極佳！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "血抜き＋3〜4cm輪切り", en: "De-vein + 3–4cm Cuts", zhHans: "挤余血＋切3–4cm厚段", zhHant: "擠餘血＋切3–4cm厚段"),
                            cutInstruction: LocalizedText(ja: "水洗いして3〜4cm幅に切る", en: "Rinse & slice 3–4 cm rounds", zhHans: "洗净后切3-4cm厚段", zhHant: "洗淨後切3-4cm厚段"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "tara-kimo",
                        stepNumber: 3,
                        title: LocalizedText(ja: "肝の薄皮・血管取りと塩水洗い", en: "Clean Cod Liver Membrane, Salt-Rinse & Prep", zhHans: "清理鳕鱼肝薄膜血丝并盐水洗净", zhHant: "清理鱈魚肝薄膜血絲並鹽水洗淨"),
                        beginnerInstruction: LocalizedText(
                            ja: "真鱈の肝は苦玉（緑色の胆嚢）が混ざっていないか確認し、表面の薄い膜と血管を取り除いて塩水（または酒）で優しく洗い、鍋の出汁溶きやポン酢蒸しにします。",
                            en: "Check that no green gall bladder remains on the cod liver, peel away thin outer membrane and dark veins, rinse gently in salted water or sake, and add to hot pot broth or steam!",
                            zhHans: "确认未沾染绿色苦胆后剥去表面薄膜与血丝，用淡盐水或料酒轻柔洗净即可入火锅提鲜或清蒸。",
                            zhHant: "確認未沾染綠色苦膽後剝去表面薄膜與血絲，用淡鹽水或米酒輕柔洗淨即可入火鍋提鮮或清蒸。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "苦玉を除き、筋と血管を掃除して酒または塩水で臭みを抜きます。",
                            en: "Trim veins and membranes cleanly, then rinse in sake or salt water.",
                            zhHans: "清理筋膜血丝并用料酒或盐水去腥。",
                            zhHant: "清理筋膜血絲並用米酒或鹽水去腥。"
                        ),
                        tip: LocalizedText(
                            ja: "タラの肝を鍋の出汁に少し溶かし込むと、お店のような濃厚でコク深い鱈ちり鍋になります！",
                            en: "Melting a bit of cod liver into your hot pot broth gives restaurant-level richness!",
                            zhHans: "将少许鳕鱼肝化入火锅汤底，鲜浓醇香堪比名店！",
                            zhHant: "將少許鱈魚肝化入火鍋湯底，鮮濃醇香堪比名店！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "薄皮・筋取り＋塩水洗い", en: "Peel + Salt-Water Rinse", zhHans: "去薄膜血丝＋盐水洗", zhHant: "去薄膜血絲＋鹽水洗"),
                            cutInstruction: LocalizedText(ja: "血管を除いて塩水で洗う", en: "Clear veins & rinse in salt water", zhHans: "清理血丝后用盐水洗净", zhHant: "清理血絲後用鹽水洗淨"),
                            allowsKitchenShears: false
                        )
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
                        title: LocalizedText(ja: "赤い皮を傷つけずウロコを丁寧に落とす", en: "Scale Gently Without Tearing Red Skin", zhHans: "轻柔刮鳞保护鲜红鱼皮", zhHant: "輕柔刮鱗保護鮮紅魚皮"),
                        beginnerInstruction: LocalizedText(
                            ja: "ポリ袋や水の中で、包丁の刃先を30°に立てて尾から頭に向かって優しくウロコを落とします。ヒレやエラのトゲが鋭いのでペーパー越しに押さえます。",
                            en: "Inside a plastic bag or bowl of water, scrape scales gently from tail to head at 30° without tearing the red skin. Hold fins/gills through a paper towel.",
                            zhHans: "在袋内或水中将刀尖立起30°从尾向头轻刮鱼鳞，垫厨房纸按住鱼身防被尖刺划伤。",
                            zhHant: "在袋內或水中將刀尖立起30°從尾向頭輕刮魚鱗，墊廚房紙按住魚身防被尖刺割傷。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "ヒレの付け根や目の周りまで小ウロコを残さず丁寧にすき取ります。",
                            en: "Remove all small scales carefully around fin bases and head.",
                            zhHans: "仔细刮净鱼鳍根部与头部周围细鳞。",
                            zhHant: "仔細刮淨魚鰭根部與頭部周圍細鱗。"
                        ),
                        tip: LocalizedText(
                            ja: "赤い皮が破れないよう力を入れすぎず、なでるように動かすのがポイントです。",
                            en: "Use light sweeping strokes so the vibrant crimson skin stays picture-perfect!",
                            zhHans: "轻扫刮鳞勿用力过猛，保持红皮完整美感！",
                            zhHant: "輕掃刮鱗勿用力過猛，保持紅皮完整美感！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "刃角 30°（優しく）", en: "30° Gentle Scrape", zhHans: "刀角 30°（轻刮）", zhHant: "刀角 30°（輕刮）"),
                            cutInstruction: LocalizedText(ja: "赤い皮を傷つけず尾→頭へ", en: "Scrape tail → head gently", zhHans: "从尾向头轻刮保护红皮", zhHant: "從尾向頭輕刮保護紅皮"),
                            allowsKitchenShears: true
                        ),
                        safetyAlert: LocalizedText(
                            ja: "【トゲ注意】ヒレとエラのフチが鋭いので、手を切らないようキッチンペーパー越しに押さえて作業してください。",
                            en: "SHARP EDGES: Hold through a paper towel to protect fingers from sharp gill covers and fins.",
                            zhHans: "【防划伤】鱼鳃边缘与鱼鳍锋利，建议垫厨房纸按住操作。",
                            zhHant: "【防割傷】魚鰓邊緣與魚鰭鋒利，建議墊廚房紙按住操作。"
                        )
                    ),
                    FilletingStep(
                        id: "kinme-gut",
                        stepNumber: 2,
                        title: LocalizedText(ja: "エラと内臓を取り、腹の中を洗う", en: "Remove Gills/Guts & Rinse Cavity", zhHans: "去鳃去内脏并洗净腹腔", zhHant: "去鰓去內臟並洗淨腹腔"),
                        beginnerInstruction: LocalizedText(
                            ja: "エラぶたを開き、包丁の刃先でエラと中骨のつなぎ目、側面の膜、あごの下を順に切ってエラを外します。腹を肛門まで切り開いてエラと内臓をまとめて引き抜き、中骨沿いの黒い膜と血合いを歯ブラシなどでこすり落として流水で洗います。",
                            en: "Open the gill cover and, with the knife tip, cut the gills free where they join the backbone, along the side membrane and under the jaw. Slit the belly to the vent and pull out gills and guts together. Scrub the black membrane and bloodline along the spine with a toothbrush and rinse under running water.",
                            zhHans: "掀开鳃盖，用刀尖依次切断鳃与中骨的连接、侧面薄膜及下颚下方，取下鱼鳃。剖腹至肛门，将鳃与内脏一并拉出，再用牙刷刷去脊骨旁的黑膜与血合，并用流水冲净。",
                            zhHant: "掀開鰓蓋，用刀尖依次切斷鰓與中骨的連接、側面薄膜及下顎下方，取下魚鰓。剖腹至肛門，將鰓與內臟一併拉出，再用牙刷刷去脊骨旁的黑膜與血合，並用流水沖淨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "ツボ抜きまたは腹開きでエラ・内臓を除き、腹腔の血合いを掃除します。",
                            en: "Remove gills and guts cleanly and wash inside cavity completely.",
                            zhHans: "去除鱼鳃与内脏，洗净腹腔血污。",
                            zhHant: "去除魚鰓與內臟，洗淨腹腔血污。"
                        ),
                        tip: LocalizedText(
                            ja: "エラと内臓を丁寧に取り除くことで、煮付けの煮汁が澄んで雑味のない味になります。",
                            en: "Cleaning behind the gills keeps your simmering sauce clear and rich without bitterness.",
                            zhHans: "彻底去鳃能保证红烧汤汁清亮无杂味。",
                            zhHant: "徹底去鰓能保證紅燒湯汁清亮無雜味。"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁の刃先でエラを外す", en: "Knife Tip for Gills", zhHans: "用刀尖取鳃", zhHant: "用刀尖取鰓"),
                            cutInstruction: LocalizedText(ja: "エラの上下を切って外し、腹を開いて内臓を出す", en: "Cut gills free, open belly, remove guts", zhHans: "切断鳃上下取出，剖腹去内脏", zhHant: "切斷鰓上下取出，剖腹去內臟"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "kinme-score",
                        stepNumber: 3,
                        title: LocalizedText(ja: "身の厚い部分に十字（×）の飾り包丁", en: "Score an X Cut on Thick Side", zhHans: "在厚肉处划十字花刀", zhHant: "在厚肉處劃十字花刀"),
                        beginnerInstruction: LocalizedText(
                            ja: "盛り付けたとき表になる側の、一番身が厚い部分に包丁を垂直（90°）に当てて深さ5mmほどの十字（×）の切れ目を入れます。煮崩れ防止と味染みアップ！",
                            en: "Hold knife at 90° and score a 5mm-deep X on the thickest part of the presentation side—prevents skin bursting and helps sauce soak in.",
                            zhHans: "在朝上摆盘面的最厚肉处垂直90°划深约5mm的十字花刀，防止破皮且更易入味。",
                            zhHant: "在朝上擺盤面的最厚肉處垂直90°劃深約5mm的十字花刀，防止破皮且更易入味。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "表側の厚肉部へ中骨に届く手前まで飾り包丁（十字または斜め2本）を入れます。",
                            en: "Score presentation side neatly down to just shy of the center bone.",
                            zhHans: "在正面厚肉处划花刀至接近鱼骨。",
                            zhHant: "在正面厚肉處劃花刀至接近魚骨。"
                        ),
                        tip: LocalizedText(
                            ja: "切り身にする場合は、2〜3等分のぶつ切りにしてから皮面に斜め1本の切れ目を入れます。",
                            en: "If cutting into steaks, portion first and score one diagonal slash on the skin!",
                            zhHans: "若切块红烧，先切块再在鱼皮斜划一刀即可！",
                            zhHant: "若切塊紅燒，先切塊再在魚皮斜劃一刀即可！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "垂直 90°・深さ5mm", en: "90° Cut • 5mm Deep", zhHans: "垂直 90°・深5mm", zhHant: "垂直 90°・深5mm"),
                            cutInstruction: LocalizedText(ja: "厚い部分に×の切れ目を入れる", en: "Score an X on thick flesh", zhHans: "在厚肉处划十字花刀", zhHant: "在厚肉處劃十字花刀"),
                            allowsKitchenShears: false
                        )
                    ),
                    FilletingStep(
                        id: "kinme-blanch",
                        stepNumber: 4,
                        title: LocalizedText(ja: "80℃のお湯で霜降りし、冷水でウロコを流す", en: "Blanch in 80°C Water & Cold-Rinse", zhHans: "80℃热水焯烫并用冷水洗去余鳞", zhHant: "80℃熱水汆燙並用冷水洗去餘鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "80℃くらいのお湯（沸騰に少し水を足した温度）に金目鯛をサッとくぐらせて霜降りにします。すぐ流水の冷水に取り、指で表面を優しくなでて残ったウロコやぬめりを洗い流し、水気を拭き取ります。",
                            en: "Dip the alfonsino briefly into ~80°C hot water to blanch, then immediately cool under running cold water while gently rubbing off any remaining scales or slime, and pat dry.",
                            zhHans: "将金目鲷在约80℃热水中快速焯烫一下，立即用流动冷水冲洗，用手轻揉洗净残留鱼鳞与黏液后擦干。",
                            zhHant: "將金目鯛在約80℃熱水中快速汆燙一下，立即用流動冷水沖洗，用手輕揉洗淨殘留魚鱗與黏液後擦乾。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "霜降りで表面の臭みを飛ばし、冷水で締めてウロコ・血合いを最終掃除します。",
                            en: "Blanch briefly to remove odor, chill, and do a final clean of scales and clots.",
                            zhHans: "快速焯烫去腥后过冷水，彻底清理残留鳞片与血污。",
                            zhHant: "快速汆燙去腥後過冷水，徹底清理殘留鱗片與血污。"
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
                            angleLabel: LocalizedText(ja: "熱湯5秒＋冷水洗い", en: "5s Blanch + Cold Wash", zhHans: "热水5秒＋冷水洗", zhHant: "熱水5秒＋冷水洗"),
                            cutInstruction: LocalizedText(ja: "霜降りして余分なウロコを流す", en: "Blanch & rinse stray scales", zhHans: "淋烫后洗净余鳞", zhHant: "淋燙後洗淨餘鱗"),
                            allowsKitchenShears: true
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
