import Foundation

/// 親子フィッシング・釣り初心者が釣る定番魚（シロギス・マハゼ）と親子おさかなクイズ集
enum FishCatalogFamilyFishingData {
    static let species: [FishSpecies] = [
        shirogisu,
        haze
    ]

    /// 魚種ごとの親子3択クイズ（個別設定がない魚にも汎用クイズを提供）
    static func quiz(for fishId: String) -> KidsFishQuiz {
        switch fishId {
        case "aji":
            return KidsFishQuiz(
                question: LocalizedText(ja: "アジの しっぽの ちかくに ある かたいトゲを なんというかな？", en: "What are the hard tail scales on Aji called?", zhHans: "竹荚鱼尾巴附近硬硬的鳞片叫什么？", zhHant: "竹莢魚尾巴附近硬硬的鱗片叫什麼？"),
                choices: [
                    LocalizedText(ja: "ゼイゴ", en: "Zeigo (Scutes)", zhHans: "棱鳞（Zeigo）", zhHant: "稜鱗（Zeigo）"),
                    LocalizedText(ja: "ヒゲ", en: "Whiskers", zhHans: "胡须", zhHant: "鬍鬚"),
                    LocalizedText(ja: "ツノ", en: "Horns", zhHans: "触角", zhHant: "觸角")
                ],
                correctIndex: 0,
                explanation: LocalizedText(ja: "せいかい！『ゼイゴ』は かたくて 口に のこるから、さしみに するまえに とるんだよ。", en: "Correct! Zeigo are tough scutes we shave off before making sashimi.", zhHans: "答对了！棱鳞很硬，做刺身前要削掉哦。", zhHant: "答對了！稜鱗很硬，做生魚片前要削掉喔。")
            )
        case "iwashi":
            return KidsFishQuiz(
                question: LocalizedText(ja: "イワシは ほうちょうを つかわずに 何で さばけるかな？", en: "What can you use to fillet sardines without a knife?", zhHans: "沙丁鱼不用刀可以用什么来切开？", zhHant: "沙丁魚不用刀可以用什麼來切開？"),
                choices: [
                    LocalizedText(ja: "スプーン", en: "A spoon", zhHans: "勺子", zhHant: "湯匙"),
                    LocalizedText(ja: "おやゆび（手びらき）", en: "Your thumb (Hand-open)", zhHans: "大拇指（手开）", zhHant: "大拇指（手開）"),
                    LocalizedText(ja: "おはし", en: "Chopsticks", zhHans: "筷子", zhHant: "筷子")
                ],
                correctIndex: 1,
                explanation: LocalizedText(ja: "せいかい！イワシは やわらかいから、おやゆびで スーッと ほねを はずせるよ！", en: "Correct! Sardines are soft enough to open gently with just your thumb!", zhHans: "答对了！沙丁鱼很软，用大拇指轻轻一推就能去骨！", zhHant: "答對了！沙丁魚很軟，用大拇指輕輕一推就能去骨！")
            )
        case "shirogisu":
            return KidsFishQuiz(
                question: LocalizedText(ja: "シロギスは うみの どんな ばしょに すんでいるかな？", en: "Where do Japanese Whiting (Shirogisu) live in the sea?", zhHans: "沙梭鱼生活在海里的什么地方？", zhHant: "沙梭魚生活在海裡的什麼地方？"),
                choices: [
                    LocalizedText(ja: "すなはまの ちかく（すなの 上）", en: "Sandy seafloors", zhHans: "沙滩附近的沙底", zhHant: "沙灘附近的沙底"),
                    LocalizedText(ja: "こおりの 下", en: "Under ice", zhHans: "冰层下面", zhHant: "冰層下面"),
                    LocalizedText(ja: "かわの おく", en: "Deep rivers", zhHans: "深山河里", zhHant: "深山河裡")
                ],
                correctIndex: 0,
                explanation: LocalizedText(ja: "せいかい！きれいな すなの うみに すんでいるから『海の女王』とも よばれるよ！", en: "Correct! They love clean sandy beaches and are nicknamed 'Queen of the Sea'!", zhHans: "答对了！它们住在干净的沙底海域，被称为“海洋女王”！", zhHant: "答對了！牠們住在乾淨的沙底海域，被稱為「海洋女王」！")
            )
        case "haze":
            return KidsFishQuiz(
                question: LocalizedText(ja: "マハゼを おいしく たべる 人気の りょうりは どれかな？", en: "What is a super popular way to cook Goby (Haze)?", zhHans: "虾虎鱼最受欢迎的美味做法是什么？", zhHant: "蝦虎魚最受歡迎的美味做法是什麼？"),
                choices: [
                    LocalizedText(ja: "サクサクの てんぷら・からあげ", en: "Crispy Tempura & Fried", zhHans: "香酥天妇罗・油炸", zhHant: "香酥天婦羅・油炸"),
                    LocalizedText(ja: "アイスクリーム", en: "Ice cream", zhHans: "冰淇淋", zhHant: "冰淇淋"),
                    LocalizedText(ja: "ジャム", en: "Jam", zhHans: "果酱", zhHant: "果醬")
                ],
                correctIndex: 0,
                explanation: LocalizedText(ja: "せいかい！ふわふわの しろみだから、てんぷらや からあげに すると さいこうだよ！", en: "Correct! Fluffy white goby meat makes amazing tempura!", zhHans: "答对了！洁白细嫩的鱼肉炸天妇罗超好吃！", zhHant: "答對了！潔白細嫩的魚肉炸天婦羅超好吃！")
            )
        default:
            return KidsFishQuiz(
                question: LocalizedText(ja: "おさかなの においを とるために、まな板は どっちで 洗うのが せいかい？", en: "Should you wash a fishy cutting board with cold water or hot water first?", zhHans: "清洗切过鱼的砧板，最开始应该用冷水还是热水？", zhHant: "清洗切過魚的砧板，最開始應該用冷水還是熱水？"),
                choices: [
                    LocalizedText(ja: "つめたい 水", en: "Cold water", zhHans: "冷水", zhHant: "冷水"),
                    LocalizedText(ja: "あつい お湯", en: "Hot water", zhHans: "热水", zhHant: "熱水"),
                    LocalizedText(ja: "オレンジジュース", en: "Orange juice", zhHans: "橙汁", zhHant: "柳橙汁")
                ],
                correctIndex: 0,
                explanation: LocalizedText(ja: "せいかい！お湯だと においが しみついちゃうから、さいしょは つめたい 水で 洗おうね！", en: "Correct! Cold water washes proteins away before odor sets in.", zhHans: "答对了！热水会让腥味凝固，先用冷水洗最干净！", zhHant: "答對了！熱水會讓腥味凝固，先用冷水洗最乾淨！")
            )
        }
    }

    // MARK: - 19. シロギス（キス）— 親子ちょい投げ釣りの王様
    static let shirogisu = FishSpecies(
        id: "shirogisu",
        name: LocalizedText(ja: "シロギス（キス）", en: "Japanese Whiting (Shirogisu)", zhHans: "沙梭鱼（多鳞鱚）", zhHant: "沙梭魚（沙腸仔）"),
        subtitle: LocalizedText(
            ja: "おやこ釣り（ちょい投げ）の大定番！ふわふわ天ぷらの背開きにチャレンジ",
            en: "Family beach-fishing favorite! Easy butterfly cut for fluffy tempura",
            zhHans: "亲子海钓必中名鱼！轻松背开做香酥天妇罗",
            zhHant: "親子海釣必中名魚！輕鬆背開做香酥天婦羅"
        ),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [5, 6, 7, 8, 9, 10],
        themeHexColor: "#48CAE4",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "釣ったら氷を入れたクーラーボックスでしっかり冷やして持ち帰り、その日のうちにウロコと内臓を取りましょう。",
                en: "Keep chilled in an ice cooler right after catching, then scale and gut the same day.",
                zhHans: "钓获后立即放入冰盒保鲜，回家当天去鳞去内脏。",
                zhHant: "釣獲後立即放入冰桶保鮮，回家當天去鱗去內臟。"
            ),
            rawEatingNote: LocalizedText(
                ja: "毒トゲはありませんが、背ビレが少しチクッとするので優しく持ちましょう。初心者・子どもには天ぷらや唐揚げが最高です！",
                en: "No venomous spines, though dorsal fins can be slightly prickly—tempura is the #1 family dish!",
                zhHans: "无毒刺，仅背鳍略扎手。最适合全家一起做天妇罗！",
                zhHant: "無毒刺，僅背鰭略扎手。最適合全家一起做天婦羅！"
            ),
            bloodlineHandling: LocalizedText(
                ja: "頭を落として腹を洗う際、指の腹で優しく水を流すだけで綺麗になります。",
                en: "Simply rinse the belly gently under cold water after removing the head.",
                zhHans: "去头后在冷水下轻柔冲洗腹腔即可。",
                zhHant: "去頭後在冷水下輕柔沖洗腹腔即可。"
            ),
            freshnessCheck: LocalizedText(
                ja: "パールのように透き通る白ピンク色で、身にハリがあるものが新鮮です。",
                en: "Pearly translucent pinkish-white skin with a firm body.",
                zhHans: "体色如珍珠般透亮微粉、鱼身紧实。",
                zhHant: "體色如珍珠般透亮微粉、魚身緊實。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "shirogisu-tempura",
                dishCategory: .fry,
                additionalDishCategories: [.kanroniNanban],
                routeTitle: LocalizedText(ja: "てんぷら用・背開き（おやこチャレンジ）", en: "Tempura Butterfly Cut (Family Friendly)", zhHans: "天妇罗背开（亲子推荐）", zhHant: "天婦羅背開（親子推薦）"),
                estimatedMinutes: 6,
                steps: [
                    FilletingStep(
                        id: "kisu-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "ペットボトルキャップでウロコ取り", en: "Scale with a Bottle Cap", zhHans: "用瓶盖安全刮鳞", zhHant: "用瓶蓋安全刮鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "【こどもチャレンジOK！】ペットボトルのキャップを使い、しっぽから頭に向かって優しくウロコをこすり落とします。ボウルに水を張って中でやると飛び散りません！",
                            en: "KIDS CAN TRY! Gently rub scales from tail to head using a plastic bottle cap inside a bowl of water—safe and splash-free!",
                            zhHans: "【小朋友可试试！】在装水的盆里用塑料瓶盖从尾向头轻轻刮鳞，安全又不飞溅！",
                            zhHant: "【小朋友可試試！】在裝水的盆裡用塑膠瓶蓋從尾向頭輕輕刮鱗，安全又不飛濺！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "包丁の刃先で尾から頭へウロコを丁寧に落とします。",
                            en: "Scrape scales lightly from tail to head with the blade.",
                            zhHans: "用刀尖从尾向头轻刮鱼鳞。",
                            zhHant: "用刀尖從尾向頭輕刮魚鱗。"
                        ),
                        tip: LocalizedText(
                            ja: "シロギスのウロコは小さくて取れやすいので、お子様の「はじめてのウロコ取り」にぴったり！",
                            en: "Tiny soft scales make this the best first scaling task for kids!",
                            zhHans: "沙梭鱼鳞又小又软，最适合小朋友第一次练习！",
                            zhHant: "沙梭魚鱗又小又軟，最適合小朋友第一次練習！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "キャップでOK！安全", en: "Bottle Cap Safe!", zhHans: "塑料瓶盖超安全！", zhHant: "塑膠瓶蓋超安全！"),
                            cutInstruction: LocalizedText(ja: "尾から頭へ優しくこする", en: "Rub gently from tail to head", zhHans: "从尾向头轻轻刮除", zhHant: "從尾向頭輕輕刮除"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "kisu-headgut",
                        stepNumber: 2,
                        title: LocalizedText(ja: "頭を落とし、腹を裂いて内臓と黒い膜を洗う", en: "Remove Head, Open Belly & Rinse Cavity", zhHans: "去头剖腹洗净内脏与黑膜", zhHant: "去頭剖腹洗淨內臟與黑膜"),
                        beginnerInstruction: LocalizedText(
                            ja: "おとなと一緒に胸ビレの後ろに包丁を斜めに入れて頭を落とし、包丁で腹を肛門まで切って（ハサミでも可）内臓を取り出します。腹の中の黒い膜と血合いを流水で綺麗に洗い流します。",
                            en: "With an adult, cut off head diagonally behind pectoral fin, slice belly open to vent with a knife (or shears), remove guts, and rinse away dark membrane & bloodline.",
                            zhHans: "在大人协助下于胸鳍后斜切去头，用刀（或剪刀）剖腹掏净内脏，并冲洗干净腹内黑膜与血合。",
                            zhHant: "在大人協助下於胸鰭後斜切去頭，用刀（或剪刀）剖腹掏淨內臟，並沖洗乾淨腹內黑膜與血合。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "頭を落として腹を裂き、腹腔の血合いと黒膜を流水で綺麗に洗い流します。",
                            en: "Remove head, open belly, and wash away dark membrane and bloodline cleanly.",
                            zhHans: "去头剖腹，洗净腹内黑膜与血污。",
                            zhHant: "去頭剖腹，洗淨腹內黑膜與血污。"
                        ),
                        tip: LocalizedText(
                            ja: "腹の黒い膜を指で優しくこすり落とすと、天ぷらにしたとき苦味や臭みが一切出ません！",
                            en: "Rubbing off the dark belly membrane removes any bitterness when deep-fried!",
                            zhHans: "洗净腹内黑膜，炸天妇罗时毫无苦味与腥味！",
                            zhHant: "洗淨腹內黑膜，炸天婦羅時毫無苦味與腥味！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "頭を斜めに落とす", en: "Cut Head Diagonally", zhHans: "斜切去头剖腹", zhHant: "斜切去頭剖腹"),
                            cutInstruction: LocalizedText(ja: "頭・内臓を取り腹の中を洗う", en: "Remove head/guts & rinse belly", zhHans: "去头内脏并洗净腹腔", zhHant: "去頭內臟並洗淨腹腔"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "kisu-2",
                        stepNumber: 3,
                        title: LocalizedText(ja: "背中から中骨に沿って開き、中骨を切る", en: "Butterfly From Back & Snip Center Spine", zhHans: "沿主骨背开并剪去中骨", zhHant: "沿主骨背開並剪去中骨"),
                        beginnerInstruction: LocalizedText(
                            ja: "背中から中骨の上に包丁を水平（5°）に滑らせて開き、尾の付け根の骨を包丁（ハサミでも可）で切って中骨を取り除きます。これで綺麗な扇形の天ぷら型に！",
                            en: "Slice horizontally (5°) from the back along the spine to butterfly open, then cut the spine at the tail base with a knife (or shears) for a classic tempura fan shape!",
                            zhHans: "刀身水平5°从背部沿主骨剖开，用刀（或剪刀）切断尾骨并剔除中骨，呈现完美扇形天妇罗造型！",
                            zhHant: "刀身水平5°從背部沿主骨剖開，用刀（或剪刀）切斷尾骨並剔除中骨，呈現完美扇形天婦羅造型！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "背から中骨に沿って開いて中骨を切り取り、残った腹骨を薄くすき取ります。",
                            en: "Butterfly from the back, remove center spine, and trim any belly ribs.",
                            zhHans: "从背部沿骨剖开并剔除中骨与余骨。",
                            zhHant: "從背部沿骨剖開並剔除中骨與餘骨。"
                        ),
                        tip: LocalizedText(
                            ja: "外した中骨は素揚げにして塩を振ると、子どもが大喜びする「骨せんべい」になります！",
                            en: "Deep-fry the removed spines with a pinch of salt for crunchy bone chips kids love!",
                            zhHans: "剔下的鱼骨油炸撒盐，就是超香脆的鱼骨脆片！",
                            zhHant: "剔下的魚骨油炸撒鹽，就是超香脆的魚骨脆片！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.backOpen),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水平 5° / ハサミ活用", en: "5° Flat / Shears OK", zhHans: "水平 5° / 配合剪刀", zhHant: "水平 5° / 配合剪刀"),
                            cutInstruction: LocalizedText(ja: "背中から開いて中骨を包丁で切る（ハサミ可）", en: "Open from back & cut spine (shears OK)", zhHans: "背开并用刀去主骨（剪刀亦可）", zhHant: "背開並用刀去主骨（剪刀亦可）"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "kisu-tail",
                        stepNumber: 4,
                        title: LocalizedText(ja: "水気を拭いて尾先を揃え、衣付けの準備", en: "Pat Dry & Trim Tail for Tempura", zhHans: "擦干水分并修剪鱼尾准备油炸", zhHant: "擦乾水分並修剪魚尾準備油炸"),
                        beginnerInstruction: LocalizedText(
                            ja: "キッチンペーパーで身と皮の水気をしっかり拭き取ります。尻尾の先を包丁で斜めに切り揃えると（ハサミでも可）見た目も美しく、油ハネも防げます！",
                            en: "Pat flesh and skin completely dry with paper towels, and trim the tail tip neatly at an angle with a knife (or shears) to prevent oil splatter and look crisp!",
                            zhHans: "用厨房纸吸干鱼身水分，用刀（或剪刀）斜切修齐鱼尾防止炸油飞溅，即可裹浆油炸！",
                            zhHant: "用廚房紙吸乾魚身水分，用刀（或剪刀）斜切修齊魚尾防止炸油噴濺，即可裹漿油炸！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "余分なヒレや腹骨を整え、水分を拭き取って打ち粉（薄力粉）を薄く振ります。",
                            en: "Trim stray fins, blot completely dry, and dust lightly with flour.",
                            zhHans: "修去多余鱼鳍并擦干拍薄粉。",
                            zhHant: "修去多餘魚鰭並擦乾拍薄粉。"
                        ),
                        tip: LocalizedText(
                            ja: "揚げる直前に薄力粉を軽くまぶしてから冷たい天ぷら衣をつけると、サクサクに揚がります！",
                            en: "Dust with dry flour just before dipping in cold tempura batter for maximum crispness!",
                            zhHans: "裹冷面糊前先拍一层薄干粉，炸出来格外酥脆！",
                            zhHant: "裹冷麵糊前先拍一層薄乾粉，炸出來格外酥脆！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水気拭き＋尾先カット", en: "Pat Dry + Trim Tail", zhHans: "擦干＋修剪鱼尾", zhHant: "擦乾＋修剪魚尾"),
                            cutInstruction: LocalizedText(ja: "水分を拭き尾先を整える", en: "Pat dry & trim tail neatly", zhHans: "吸干水分修整鱼尾", zhHant: "吸乾水分修整魚尾"),
                            allowsKitchenShears: true
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-kisu-karaage",
                title: LocalizedText(ja: "カリッと丸ごとキスのひとくち唐揚げ", en: "Crispy Bite-Size Fried Whiting", zhHans: "香酥一口炸沙梭鱼", zhHant: "香酥一口炸沙梭魚"),
                failureCase: LocalizedText(ja: "背開きで身が切れてしまった", en: "Fillet split while opening", zhHans: "背开时鱼身切断了", zhHant: "背開時魚身切斷了"),
                summary: LocalizedText(ja: "ちぎれた身も片栗粉と青のりをまぶして揚げれば「のり塩フィッシュ」に大変身！", en: "Toss in starch & seaweed flakes for irresistible crispy fish bites!", zhHans: "裹淀粉和海苔碎炸成海苔脆鱼块，小朋友抢着吃！", zhHant: "裹太白粉和海苔粉炸成海苔脆魚塊，小朋友搶著吃！"),
                ingredients: LocalizedText(ja: "シロギス、片栗粉大さじ2、青のり、塩少々", en: "Whiting, 2 tbsp starch, aonori seaweed, pinch of salt", zhHans: "沙梭鱼、淀粉2大勺、海苔碎、少许盐", zhHant: "沙梭魚、太白粉2大匙、海苔粉、少許鹽"),
                steps: LocalizedText(ja: "1. ポリ袋に魚・片栗粉・塩を入れてシャカシャカ振る\n2. 170℃の油でカリッと揚げる", en: "1. Shake fish & starch in a bag\n2. Fry crisp at 170°C", zhHans: "1. 放进袋中摇匀裹粉\n2. 170℃炸至金黄酥脆", zhHant: "1. 放進袋中搖勻裹粉\n2. 170℃炸至金黃酥脆"),
                iconName: "flame.fill"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .translucentWhite, bodyShape: .slenderLong, expectedAspectRatio: 4.0, rgbReference: [0.80, 0.80, 0.78]),
        acquisitionSources: [.beginnerFishing, .fishMarket],
        kidsFunFact: LocalizedText(
            ja: "シロギスは きれいな すなの うみに すむ『うみの じょおう』だよ！ほねも あげると カリカリ おやつに なるよ。",
            en: "Shirogisu is nicknamed 'Queen of the Sea'—and its fried spine makes a crunchy snack!",
            zhHans: "沙梭鱼被称为“海洋女王”，剔下的鱼骨炸脆后超级好吃哦！",
            zhHant: "沙梭魚被稱為「海洋女王」，剔下的魚骨炸脆後超級好吃喔！"
        ),
        kidsQuiz: quiz(for: "shirogisu")
    )

    // MARK: - 20. マハゼ（ハゼ）— 親子ハゼ釣りの超定番
    static let haze = FishSpecies(
        id: "haze",
        name: LocalizedText(ja: "マハゼ（ハゼ）", en: "Yellowfin Goby (Haze)", zhHans: "真虾虎鱼", zhHant: "真蝦虎魚"),
        subtitle: LocalizedText(
            ja: "おやこ釣りの大定番！キッチンバサミだけで簡単にできる唐揚げ・天ぷら処理",
            en: "Classic family river-mouth catch—prep easily with kitchen shears only!",
            zhHans: "亲子钓鱼入门首选！仅用厨房剪就能轻松处理",
            zhHant: "親子釣魚入門首選！僅用料理剪就能輕鬆處理"
        ),
        difficulty: .easy,
        isBeginnerRecommended: true,
        isProOnly: false,
        seasonMonths: [7, 8, 9, 10, 11],
        themeHexColor: "#B08968",
        safetyInfo: SafetyInfo(
            anisakisRisk: .low,
            guttingUrgency: LocalizedText(
                ja: "釣ったハゼは表面のヌメリを塩で軽くもみ洗いすると、臭みが消えて驚くほど上品な味になります。",
                en: "Lightly rub with salt to rinse off surface slime for super clean flavor.",
                zhHans: "用盐轻搓洗去表面黏液，口感鲜甜无腥味。",
                zhHant: "用鹽輕搓洗去表面黏液，口感鮮甜無腥味。"
            ),
            rawEatingNote: LocalizedText(
                ja: "毒トゲはなく安全ですが、河口域の魚のため必ず天ぷら・唐揚げ・甘露煮など十分に加熱調理して食べましょう。",
                en: "No venomous spines, but always cook thoroughly (tempura or deep-fried).",
                zhHans: "无毒刺很安全，但河口鱼类请务必炸熟或煮熟食用。",
                zhHant: "無毒刺很安全，但河口魚類請務必炸熟或煮熟食用。"
            ),
            bloodlineHandling: LocalizedText(
                ja: "キッチンバサミで頭と内臓を取ったあと、流水で腹の中をサッと洗うだけでOK！",
                en: "Snip off head and guts with shears, then give the belly a quick rinse.",
                zhHans: "用剪刀去头去内脏后流水冲净即可！",
                zhHant: "用剪刀去頭去內臟後流水沖淨即可！"
            ),
            freshnessCheck: LocalizedText(
                ja: "釣ったらすぐ氷締めにすると身が白くぷりぷりに保てます。",
                en: "Ice-chill right after catching to keep the white flesh bouncy.",
                zhHans: "钓获后立即冰镇最能保持鱼肉弹嫩。",
                zhHant: "釣獲後立即冰鎮最能保持魚肉彈嫩。"
            )
        ),
        routes: [
            FilletingRoute(
                id: "haze-karaage",
                dishCategory: .fry,
                additionalDishCategories: [.kanroniNanban],
                routeTitle: LocalizedText(ja: "ハサミで簡単！唐揚げ・天ぷら下処理", en: "Shears-Only Prep for Fried / Tempura", zhHans: "厨房剪轻松处理（炸鱼・天妇罗）", zhHant: "料理剪輕鬆處理（炸魚・天婦羅）"),
                estimatedMinutes: 5,
                steps: [
                    FilletingStep(
                        id: "haze-1",
                        stepNumber: 1,
                        title: LocalizedText(ja: "塩でヌメリを洗い、ウロコをこすり落とす", en: "Salt-Wash Slime & Rub Off Scales", zhHans: "盐洗去黏液并轻刮鱼鳞", zhHant: "鹽洗去黏液並輕刮魚鱗"),
                        beginnerInstruction: LocalizedText(
                            ja: "【こどもチャレンジOK！】ボウルにハゼと塩小さじ1を入れて優しく混ぜ、流水でヌメリを洗います。ウロコも指やキャップで簡単に取れます！",
                            en: "KIDS CAN TRY! Gently swirl goby with 1 tsp salt in a bowl, rinse off slime, and rub off tiny scales with a bottle cap!",
                            zhHans: "【小朋友可试试！】加1小勺盐轻拌洗净黏液，用瓶盖轻松刮鳞！",
                            zhHant: "【小朋友可試試！】加1小匙鹽輕拌洗淨黏液，用瓶蓋輕鬆刮鱗！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "塩でヌメリを洗い流し、包丁の背でウロコを落とします。",
                            en: "Rinse slime with salt and scrape scales lightly.",
                            zhHans: "盐洗去黏液并用刀背刮鳞。",
                            zhHant: "鹽洗去黏液並用刀背刮鱗。"
                        ),
                        tip: LocalizedText(
                            ja: "小さいハゼ（10cm以下）は骨まで柔らかいので、頭と内臓を取るだけで丸ごと唐揚げにできます！",
                            en: "Small gobies (under 10 cm) can be deep-fried whole once gutted—crunchy and calcium-rich!",
                            zhHans: "10cm以下的小虾虎鱼去头去内脏即可整条酥炸，连骨头都能吃！",
                            zhHant: "10cm以下的小蝦虎魚去頭去內臟即可整條酥炸，連骨頭都能吃！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.scaling),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "包丁不要！塩洗い", en: "No Knife! Salt Wash", zhHans: "无需动刀！盐洗", zhHant: "無需動刀！鹽洗"),
                            cutInstruction: LocalizedText(ja: "塩で優しく洗ってウロコを落とす", en: "Salt-wash & rub off scales", zhHans: "盐洗去黏液并去鳞", zhHant: "鹽洗去黏液並去鱗"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "haze-2",
                        stepNumber: 2,
                        title: LocalizedText(ja: "キッチンバサミで頭と内臓をパチン！", en: "Snip Head & Guts with Kitchen Shears", zhHans: "用厨房剪剪头去内脏", zhHant: "用料理剪剪頭去內臟"),
                        beginnerInstruction: LocalizedText(
                            ja: "キッチンバサミで胸ビレの後ろから頭を落とし、そのまま腹をチョキッと切って内臓をかき出し流水で洗い流します。",
                            en: "Snip off the head behind the pectoral fin and open the belly with kitchen shears, pull out guts, and rinse clean under cold water.",
                            zhHans: "用厨房剪在胸鳍后剪去鱼头，剪开鱼腹掏净内脏并用流水冲洗干净。",
                            zhHant: "用料理剪在胸鰭後剪去魚頭，剪開魚腹掏淨內臟並用流水沖洗乾淨。"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "頭を落とし腹を裂いて内臓と腹腔の汚れを流水で綺麗に洗い流します。",
                            en: "Remove head/guts and rinse belly cavity thoroughly.",
                            zhHans: "去头去内脏并冲洗腹腔。",
                            zhHant: "去頭去內臟並沖洗腹腔。"
                        ),
                        tip: LocalizedText(
                            ja: "自分で釣った魚を自分で下処理して食べる体験は、お子様にとって最高の食育になります！",
                            en: "Preparing and eating a fish they caught themselves is an unforgettable moment for kids!",
                            zhHans: "亲手处理并品尝自己钓到的鱼，是给孩子最棒的食育体验！",
                            zhHant: "親手處理並品嚐自己釣到的魚，是給孩子最棒的食育體驗！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.gutting),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "キッチンバサミだけでOK", en: "Kitchen Shears Only!", zhHans: "仅用厨房剪即可", zhHant: "僅用料理剪即可"),
                            cutInstruction: LocalizedText(ja: "頭と腹をチョキッと切って洗う", en: "Snip head & belly, then rinse", zhHans: "剪去鱼头与腹腔并洗净", zhHant: "剪去魚頭與腹腔並洗淨"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "haze-dry",
                        stepNumber: 3,
                        title: LocalizedText(ja: "水気を徹底拭き取り（大きめは背開きに）", en: "Pat Bone-Dry (Butterfly Large Ones)", zhHans: "彻底吸干水分（大个头可背开）", zhHant: "徹底吸乾水分（大個頭可背開）"),
                        beginnerInstruction: LocalizedText(
                            ja: "キッチンペーパーで1尾ずつ水気をしっかり拭き取ります。15cm以上の大きいハゼは、背中から包丁を水平（5°）に入れて開くと中骨が外れて天ぷらにぴったり！",
                            en: "Pat each goby completely dry with paper towels. For large gobies (over 15 cm), butterfly open from the back at 5° and remove the spine for tempura!",
                            zhHans: "用厨房纸逐条吸干水分；15cm以上的大虾虎鱼可从背部水平5°剖开剔除主骨炸天妇罗！",
                            zhHant: "用廚房紙逐條吸乾水分；15cm以上的大蝦虎魚可從背部水平5°剖開剔除主骨炸天婦羅！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "唐揚げ用は水気を拭き、天ぷら用の大型個体は背開きにして中骨を外します。",
                            en: "Blot dry for karaage, or butterfly large gobies and remove center bone for tempura.",
                            zhHans: "炸鱼擦干水分，大个头背开去骨做天妇罗。",
                            zhHant: "炸魚擦乾水分，大個頭背開去骨做天婦羅。"
                        ),
                        tip: LocalizedText(
                            ja: "水気が残っていると油に入れたときに跳ねるので、お腹の中までペーパーで押さえるのが安全のコツです。",
                            en: "Blotting inside the belly cavity prevents hot oil splatter when frying!",
                            zhHans: "彻底擦干腹腔内水分，下锅炸制才不会溅油！",
                            zhHant: "徹底擦乾腹腔內水分，下鍋炸製才不會噴油！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "水気完全拭き取り", en: "Pat Bone-Dry", zhHans: "彻底擦干水分", zhHant: "徹底擦乾水分"),
                            cutInstruction: LocalizedText(ja: "お腹の中までペーパーで拭く", en: "Blot inside belly & skin dry", zhHans: "擦干鱼腹与表面水分", zhHant: "擦乾魚腹與表面水分"),
                            allowsKitchenShears: true
                        )
                    ),
                    FilletingStep(
                        id: "haze-coat",
                        stepNumber: 4,
                        title: LocalizedText(ja: "ポリ袋で片栗粉をまぶしてカリッと揚げる", en: "Dust Potato Starch in Bag & Deep-Fry", zhHans: "袋中摇匀裹淀粉后酥炸", zhHant: "袋中搖勻裹太白粉後酥炸"),
                        beginnerInstruction: LocalizedText(
                            ja: "新しいポリ袋に片栗粉大さじ2とハゼを入れ、空気を入れてシャカシャカ振ると手も汚れず均一に衣がつきます！170℃の油で3〜4分カリッと揚げて完成。",
                            en: "Put 2 tbsp potato starch and gobies in a clean plastic bag, inflate and shake gently to coat evenly without mess, then fry at 170°C for 3–4 min!",
                            zhHans: "在干净塑料袋中放入2大勺淀粉与虾虎鱼，鼓气轻摇即可均匀裹粉不脏手，170℃炸3-4分钟金黄酥脆！",
                            zhHant: "在乾淨塑膠袋中放入2大匙太白粉與蝦虎魚，鼓氣輕搖即可均勻裹粉不髒手，170℃炸3-4分鐘金黃酥脆！"
                        ),
                        debaInstruction: LocalizedText(
                            ja: "余分な粉を軽くはたき落とし、170℃でカリッと二度揚げすると骨まで香ばしくなります。",
                            en: "Shake off excess starch and double-fry at 170°C until crisp through the bones.",
                            zhHans: "抖去多余干粉，170℃复炸至骨酥肉嫩。",
                            zhHant: "抖去多餘乾粉，170℃複炸至骨酥肉嫩。"
                        ),
                        tip: LocalizedText(
                            ja: "揚げたてに塩を軽く振るか、甘酢に漬けて「ハゼの南蛮漬け」にしても絶品です！",
                            en: "Sprinkle with sea salt right out of the fryer, or marinate in sweet-tangy nanban sauce!",
                            zhHans: "出锅趁热撒盐或浸入糖醋南蛮汁都超级美味！",
                            zhHant: "出鍋趁熱撒鹽或浸入糖醋南蠻汁都超級美味！"
                        ),
                        durationSeconds: 5,
                        mediaSource: .interactiveDiagram(.trimming),
                        knifeGuide: KnifeGuideSpec(
                            angleLabel: LocalizedText(ja: "ポリ袋でシャカシャカ", en: "Bag-Shake Starch Coat", zhHans: "袋内摇匀裹粉", zhHant: "袋內搖勻裹粉"),
                            cutInstruction: LocalizedText(ja: "薄く片栗粉をまぶし170℃で揚げる", en: "Coat evenly & fry at 170°C", zhHans: "均匀裹粉170℃油炸", zhHant: "均勻裹粉170℃油炸"),
                            allowsKitchenShears: true
                        )
                    )
                ]
            )
        ],
        recoveryRecipes: [
            RecoveryRecipe(
                id: "rec-haze-nanban",
                title: LocalizedText(ja: "さっぱり甘酢のハゼ南蛮漬け", en: "Sweet-Tangy Marinated Fried Goby", zhHans: "酸甜南蛮渍酥炸虾虎鱼", zhHant: "酸甜南蠻漬酥炸蝦虎魚"),
                failureCase: LocalizedText(ja: "揚げたときに形が崩れた・骨が少し気になる", en: "Uneven fry or slightly bony", zhHans: "炸碎了或略感有骨刺", zhHant: "炸碎了或略感有魚刺"),
                summary: LocalizedText(ja: "揚げたてを玉ねぎ・人参と一緒に甘酢ダレに漬けると骨まで柔らかく絶品に！", en: "Marinating hot fried goby in sweet vinegar softens bones and tastes amazing!", zhHans: "趁热浸入洋葱胡萝卜酸甜汁中，连骨头都酥软入味！", zhHant: "趁熱浸入洋蔥紅蘿蔔酸甜汁中，連骨頭都酥軟入味！"),
                ingredients: LocalizedText(ja: "揚げたハゼ、玉ねぎスライス、酢大さじ3、醤油大さじ2、砂糖大さじ2", en: "Fried goby, sliced onion, 3 tbsp vinegar, 2 tbsp soy, 2 tbsp sugar", zhHans: "炸虾虎鱼、洋葱丝、醋3大勺、酱油2大勺、糖2大勺", zhHant: "炸蝦虎魚、洋蔥絲、醋3大匙、醬油2大匙、糖2大匙"),
                steps: LocalizedText(ja: "1. 調味料と玉ねぎを混ぜる\n2. 揚げたてのハゼを15分漬けて完成", en: "1. Mix marinade & onion\n2. Soak hot fried goby 15 min", zhHans: "1. 调好酸甜汁加洋葱\n2. 趁热浸泡15分钟即可", zhHant: "1. 調好酸甜汁加洋蔥\n2. 趁熱浸泡15分鐘即可"),
                iconName: "sparkles"
            )
        ],
        visualTraits: VisualTraits(primaryColor: .brownFlat, bodyShape: .slenderLong, expectedAspectRatio: 4.2, rgbReference: [0.62, 0.50, 0.38]),
        acquisitionSources: [.beginnerFishing],
        kidsFunFact: LocalizedText(
            ja: "マハゼは かわと うみが まざる ばしょに いるよ！おおきな 目で エサを みつけて パクッと たべるんだ。",
            en: "Gobies live where rivers meet the sea and are super fun for kids to catch!",
            zhHans: "虾虎鱼生活在江海交界处，大大的眼睛非常可爱，很适合小朋友垂钓！",
            zhHant: "蝦虎魚生活在江海交界處，大大的眼睛非常可愛，很適合小朋友垂釣！"
        ),
        kidsQuiz: quiz(for: "haze")
    )
}
