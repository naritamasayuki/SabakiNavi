import Foundation

/// 全20魚種それぞれの「子ども向けやさしい説明」「おやこおさかな豆知識」「専用3択クイズ」完全マスターデータ
enum FishTriviaAndQuizData {

    /// 写真の下に表示する、子どもにやさしく語りかけるひらがな説明文（全20種完全網羅・4言語対応）
    static let kidsDescriptions: [String: LocalizedText] = [
        "aji": LocalizedText(
            ja: "はじめて さばくのに ぴったりな おさかなだよ！ふらいや おさしみ、なめろうに すると とっても おいしいよ。",
            en: "The best starter fish for kids and parents! Super tasty as crispy fry or fresh sashimi.",
            zhHans: "最适合新手第一次练习的小鱼！炸鱼排或做刺身都超美味哦。",
            zhHant: "最適合新手第一次練習的小魚！炸魚排或做生魚片都超美味喔。"
        ),
        "iwashi": LocalizedText(
            ja: "ほうちょうを つかわずに、おやゆびで やさしく ひらける おさかなだよ！つみれじるや かばやきに ちょうせんしよう。",
            en: "A soft fish you can open gently with just your thumb—no knife needed!",
            zhHans: "不用菜刀、只用大拇指就能轻轻打开的小鱼！一起来做鱼丸汤或蒲烧吧。",
            zhHant: "不用菜刀、只用大拇指就能輕輕打開的小魚！一起來做魚丸湯或蒲燒吧。"
        ),
        "saba": LocalizedText(
            ja: "せなかの なみもようが かっこいい おさかなだよ！うろこが すくないから じゅんびが かんたん。しおやきや みそにが さいこう！",
            en: "Cool fish with wavy blue stripes! Almost no scales to scrape—yummy salt-grilled or miso-braised.",
            zhHans: "背上有酷酷波浪花纹的小鱼！几乎不用刮鳞，盐烤和味噌煮都超赞！",
            zhHant: "背上有酷酷波浪花紋的小魚！幾乎不用刮鱗，鹽烤和味噌煮都超讚！"
        ),
        "sanma": LocalizedText(
            ja: "あきに とっても おいしくなる ぴかぴかの ほそながい おさかなだよ！きっちんばさみで かんたんに しおやき じゅんびが できるよ。",
            en: "A shiny autumn favorite! Super easy to prep for grilling using kitchen shears.",
            zhHans: "秋天最美味的银亮细长小鱼！用厨房剪就能轻松做好盐烤准备。",
            zhHant: "秋天最美味的銀亮細長小魚！用料理剪就能輕鬆做好鹽烤準備。"
        ),
        "madai": LocalizedText(
            ja: "さくらいろが きれいな『おさかなの おうさま』だよ！うろこを ぽりぶくろの なかで とる じっけんに ちょうせんしてみよう。",
            en: "The pretty pink 'King of Fish'! Try the fun mess-free plastic-bag scaling trick together.",
            zhHans: "粉红漂亮的“鱼中之王”！一起来试试在塑料袋里刮鳞的有趣小实验吧。",
            zhHant: "粉紅漂亮的「魚中之王」！一起來試試在塑膠袋裡刮鱗的有趣小實驗吧。"
        ),
        "karei": LocalizedText(
            ja: "ひらべったい からだに、めが ふたつ ならんだ ふしぎな おさかなだよ！あまからい につけや からあげにすると ふわふわで おいしいよ。",
            en: "A cool flatfish with both eyes on one side! Fluffy and sweet when simmered.",
            zhHans: "身体扁平、两只眼睛并排的神奇小鱼！红烧起来又嫩又香。",
            zhHant: "身體扁平、兩隻眼睛並排的神奇小魚！紅燒起來又嫩又香。"
        ),
        "surumeika": LocalizedText(
            ja: "ほねが ないから とっても かんたん！あしを ゆっくり ひきぬく ところを、おうちの ひとと やってみよう。",
            en: "Zero bones at all! Gently pull out the tentacles together with a parent.",
            zhHans: "没有鱼骨超简单！和爸爸妈妈一起慢慢拉出鱿鱼足试试看吧。",
            zhHant: "沒有魚骨超簡單！和爸爸媽媽一起慢慢拉出魷魚足試試看吧。"
        ),
        "salmon": LocalizedText(
            ja: "きれいな おれんじいろの みが にんきの おさかなだよ！こぼねを ぬいて、ばたーで やくと とっても おいしいよ。",
            en: "Everyone's favorite bright orange fish! Pluck pin bones together and pan-fry with butter.",
            zhHans: "橙红色鱼肉超受欢迎的鲑鱼！一起拔掉小刺用黄油煎香超好吃。",
            zhHant: "橙紅色魚肉超受歡迎的鮭魚！一起拔掉小刺用奶油煎香超好吃。"
        ),
        "buri": LocalizedText(
            ja: "ふゆに あぶらが のって おいしくなる おおきな おさかなだよ！てりやきや ぶりだいこんを いっしょに つくろう。",
            en: "A big, rich winter fish! Great for sweet teriyaki or cozy radish stew.",
            zhHans: "冬天肥美的大鱼！一起来做香甜照烧或萝卜炖鱼吧。",
            zhHant: "冬天肥美的大魚！一起來做香甜照燒或蘿蔔燉魚吧。"
        ),
        "katsuo": LocalizedText(
            ja: "うみを はやく およぐ げんきな おさかなだよ！ふらいぱんで こんがり やいて、たたきや たつたあげに しよう。",
            en: "A speedy ocean swimmer! Great for seared tataki or crispy garlic bites.",
            zhHans: "在海里游得飞快的活力小鱼！煎炙或炸成香酥鱼块都很棒。",
            zhHant: "在海裡游得飛快的活力小魚！煎炙或炸成香酥魚塊都很棒。"
        ),
        "hokke": LocalizedText(
            ja: "きたの つめたい うみから やってきた おさかなだよ！なかまで しっかり やいて、ふわふわの みを たべようね。",
            en: "From chilly northern seas! Always cook thoroughly for fluffy, flaky grilled fish.",
            zhHans: "来自寒冷北方大海的鱼！彻底烤熟后鱼肉松软多汁。",
            zhHant: "來自寒冷北方大海的魚！徹底烤熟後魚肉鬆軟多汁。"
        ),
        "tara": LocalizedText(
            ja: "ゆきみたいに まっしろな みの おさかなだよ！しおを ふって 10ぷん まつと、ぷりぷりの おなべや むにえるに なるよ。",
            en: "Snow-white fish perfect for winter hot pot! Salt and wait 10 min for bouncy texture.",
            zhHans: "鱼肉像雪一样洁白！撒盐等10分钟就能做出弹嫩火锅或香煎鱼排。",
            zhHant: "魚肉像雪一樣潔白！撒鹽等10分鐘就能做出彈嫩火鍋或香煎魚排。"
        ),
        "kinmedai": LocalizedText(
            ja: "きんいろの おおきな めと、まっかな からだが かっこいい おさかなだよ！おうちの ひとと につけに ちょうせんしよう。",
            en: "A dazzling crimson fish with big golden eyes! A special celebration treat.",
            zhHans: "有着大金眼睛和鲜红鱼身的帅气深海鱼！和家人一起挑战红烧吧。",
            zhHant: "有著大金眼睛和鮮紅魚身的帥氣深海魚！和家人一起挑戰紅燒吧。"
        ),
        "tachiuo": LocalizedText(
            ja: "かがみみたいに ぎんいろに ひかる、ながーい おさかなだよ！うろこが ないから かんたんだけど、するどい はに きをつけようね。",
            en: "A mirror-silver ribbon fish with zero scales—just watch out for its sharp teeth!",
            zhHans: "像镜子一样闪亮的银色长鱼！免刮鳞超省事，但要小心锋利的牙齿哦。",
            zhHant: "像鏡子一樣閃亮的銀色長魚！免刮鱗超省事，但要小心鋒利的牙齒喔。"
        ),
        "kawahagi": LocalizedText(
            ja: "ばななみたいに かわが ぺりっと てで むける おもしろい おさかなだよ！さいしょに あたまの つのを はさみで きってね。",
            en: "Peels like a banana by hand! Just snip the little head horn first with shears.",
            zhHans: "能像剥香蕉一样用手剥皮的有趣小鱼！记得先用剪刀剪掉头顶小角哦。",
            zhHant: "能像剝香蕉一樣用手剝皮的有趣小魚！記得先用剪刀剪掉頭頂小角喔。"
        ),
        "kasago": LocalizedText(
            ja: "いわばに すんでいる、おめめが ぱっちりな おさかなだよ！せびれの ちくちくを さいしょに はさみで きると あんしんだよ。",
            en: "Big-eyed rockfish! Snip off the prickly dorsal fin tips first so it's super safe.",
            zhHans: "住在岩缝里的大眼睛小鱼！先用剪刀剪掉背鳍尖刺就很安全啦。",
            zhHant: "住在岩縫裡的大眼睛小魚！先用剪刀剪掉背鰭尖刺就很安全啦。"
        ),
        "madako": LocalizedText(
            ja: "くねくね 8ぽんの あしが かわいい たこだよ！しおで もこもこ あわを だして あらうのを、ぜひ いっしょに やってみてね。",
            en: "Cute 8-armed octopus! Kids love scrubbing it foamy with coarse salt.",
            zhHans: "8条弯弯触须的可爱章鱼！一起来用粗盐搓出泡泡洗干净吧。",
            zhHant: "8條彎彎觸鬚的可愛章魚！一起來用粗鹽搓出泡泡洗乾淨吧。"
        ),
        "shrimp": LocalizedText(
            ja: "みんな だいすきな ぷりぷり えびだよ！つまようじで せわたを とって、まっすぐな えびふらいに ちょうせんしよう。",
            en: "Everyone's favorite bouncy shrimp! Devein with a toothpick for straight fried shrimp.",
            zhHans: "人见人爱的Q弹大虾！一起用牙签挑虾线，炸出笔直的大虾排吧。",
            zhHant: "人見人愛的Q彈大蝦！一起用牙籤挑蝦線，炸出筆直的大蝦排吧。"
        ),
        "shirogisu": LocalizedText(
            ja: "おやこづりで よく つれる、ぴかぴかの『うみの じょおう』だよ！ぺっとぼとるの きゃっぷで うろことりを やってみよう。",
            en: "A family beach-fishing star! Try scaling it safely with a plastic bottle cap.",
            zhHans: "亲子钓鱼常钓到的“海洋女王”！用塑料瓶盖就能安全刮鳞哦。",
            zhHant: "親子釣魚常釣到的「海洋女王」！用塑膠瓶蓋就能安全刮鱗喔。"
        ),
        "haze": LocalizedText(
            ja: "かわと うみの あいだで つれる かわいい おさかなだよ！きっちんばさみだけで かんたんに からあげ じゅんびが できるよ。",
            en: "A cute river-mouth catch! Easy to prep for crispy frying with kitchen shears alone.",
            zhHans: "在河口钓到的可爱小鱼！只用厨房剪就能轻松做好炸鱼准备。",
            zhHant: "在河口釣到的可愛小魚！只用料理剪就能輕鬆做好炸魚準備。"
        ),
        "mebaru": LocalizedText(
            ja: "大きな めが チャームポイントの にづけの 王さまだよ！せビレの トゲを さきに ちょきん と きれば あんしんだよ。",
            en: "A big-eyed rockfish—king of simmered dishes! Snip the sharp fin tips first for safe prep.",
            zhHans: "大眼睛的红烧之王！先用剪刀剪掉鱼鳍尖刺就安全啦。",
            zhHant: "大眼睛的紅燒之王！先用剪刀剪掉魚鰭尖刺就安全啦。"
        ),
        "isaki": LocalizedText(
            ja: "初夏に あぶらが のって おいしい おさかな！しおやきに する ための ウロコとりと おなかのおそうじに チャレンジしよう。",
            en: "Rich and tasty in early summer! Practice scaling and cleaning it for salt-grilling.",
            zhHans: "初夏肥美鲜香！试试给它刮鱼鳞和清理肚肚，做盐烤鱼吧。",
            zhHant: "初夏肥美鮮香！試試幫牠刮魚鱗和清理肚肚，做鹽烤魚吧。"
        ),
        "hirame": LocalizedText(
            ja: "ひらべったい からだで ５まいおろしに ちょうせん！エンガワという コリコリの ぶぶんも とれるよ。",
            en: "Try the classic 5-piece fillet on this flat fish and discover crunchy engawa!",
            zhHans: "挑战扁平鱼经典的“五片切法”，还能片出脆爽的裙边肉哦！",
            zhHant: "挑戰扁平魚經典的「五片切法」，還能片出脆爽的裙邊肉喔！"
        ),
        "suzuki": LocalizedText(
            ja: "とっても 大きな おさかな！せいちょうすると なまえが かわる ふしぎな 白身魚（しろみざかな）だよ。",
            en: "A big, mild white fish famous for changing its name as it grows!",
            zhHans: "个头很大的美味白肉鱼！长大过程中还会改名字哦。",
            zhHant: "個頭很大的美味白肉魚！長大過程中還會改名字喔。"
        ),
        "kurodai": LocalizedText(
            ja: "つり人に にんきの かっこいい 黒い おさかな！かたい ウロコを ふくろの中で きれいにとろう。",
            en: "A cool, popular pier catch! Scale those tough scales cleanly inside a bag.",
            zhHans: "钓鱼人最爱的帅气黑鲷！放到袋子里把硬鱼鳞刮干净吧。",
            zhHant: "釣魚人最愛的帥氣黑鯛！放到袋子裡把硬魚鱗刮乾淨吧。"
        ),
        "aoriika": LocalizedText(
            ja: "あまくて モチモチの イカの王さま！すみぶくろを そっと とって、うすい かわを ペリッと むいてみよう。",
            en: "The sweet, tender king of squid! Gently remove the ink sac and peel the thin skin.",
            zhHans: "甘甜软糯的鱿鱼之王！小心取出墨袋，轻轻撕掉薄膜吧。",
            zhHant: "甘甜軟糯的花枝之王！小心取出墨袋，輕輕撕掉薄膜吧。"
        ),
        "sayori": LocalizedText(
            ja: "キラキラ ピカピカ ほそながい おさかな！おなかの 黒い まくを キレイにすると すきとおる 身になるよ。",
            en: "A shiny, slender silvery fish! Clean out the dark belly lining for pure white fillets.",
            zhHans: "亮晶晶的细长银鱼！把肚里的黑膜擦干净，鱼肉就会晶莹剔透哦。",
            zhHant: "亮晶晶的細長銀魚！把肚裡的黑膜擦乾淨，魚肉就會晶瑩剔透喔。"
        ),
        "ainame": LocalizedText(
            ja: "岩の あいだに かくれている おさかな！しおで ヌメリを あらって さばくと ふわっと おいしいよ。",
            en: "A rocky-reef fish! Wash off its natural slime with salt first for safe, tasty filleting.",
            zhHans: "躲在礁石间的鱼！先用盐搓去黏液再切，肉质又嫩又鲜。",
            zhHant: "躲在礁石間的魚！先用鹽搓去黏液再切，肉質又嫩又鮮。"
        )
    ]

    /// 魚種IDごとの固有豆知識（全20種完全網羅・4言語対応）
    static let funFacts: [String: LocalizedText] = [
        "aji": LocalizedText(
            ja: "アジの なまえは『あじ（味）が よい』から ついたんだよ！しっぽの ギザギザ『ゼイゴ』は 泳ぐときの かじ取りに 役立っているんだ。",
            en: "Aji's Japanese name literally comes from 'good taste' (aji)! Its bony tail scutes help it steer smoothly in the ocean.",
            zhHans: "竹荚鱼在日语里意为“味道极好”！尾巴上的硬棱鳞就像船舵一样帮助它灵活游动。",
            zhHant: "竹莢魚在日語裡意為「味道極好」！尾巴上的硬稜鱗就像船舵一樣幫助牠靈活游動。"
        ),
        "iwashi": LocalizedText(
            ja: "イワシは うみで なんびきも あつまって『スイミー』みたいな おおきな むれを つくるよ！あたまに いい DHA が たっぷり。",
            en: "Sardines swim together in giant shimmering schools to stay safe, and they are packed with brain-boosting DHA!",
            zhHans: "沙丁鱼喜欢成群结队游动来保护自己，而且富含帮助大脑发育的DHA！",
            zhHant: "沙丁魚喜歡成群結隊游動來保護自己，而且富含幫助大腦發育的DHA！"
        ),
        "saba": LocalizedText(
            ja: "サバは うみで 一生 およぎつづける アスリート！せなかの なみもようは、うえから とりに みつかりにくくする かくれみの なんだよ。",
            en: "Mackerel never stop swimming! Their wavy blue-green back patterns act as camouflage from seabirds above.",
            zhHans: "青花鱼一生都在不停游泳！背上的波浪花纹可以帮它们躲避海鸟的视线。",
            zhHant: "鯖魚一生都在不停游泳！背上的波浪花紋可以幫牠們躲避海鳥的視線。"
        ),
        "sanma": LocalizedText(
            ja: "サンマは かんじで『秋刀魚』と かくよ！あきに ぴかぴかの かたな みたいに ひかるからなんだ。なんと いぶくろ（胃）が ない めずらしい 魚だよ！",
            en: "Sanma means 'autumn sword fish' because it shines like a silver blade—and amazingly, it has no stomach!",
            zhHans: "秋刀鱼因秋天鱼身如银刀般闪亮而得名，更神奇的是它竟然没有胃！",
            zhHant: "秋刀魚因秋天魚身如銀刀般閃亮而得名，更神奇的是牠竟然沒有胃！"
        ),
        "madai": LocalizedText(
            ja: "マダイは おめでたい席の『おさかなの 王さま』！なんと 40ねん くらい いきる ながいきな おさかな なんだよ。",
            en: "Red Sea Bream is the 'King of Fish' for Japanese celebrations—and can live up to 40 years!",
            zhHans: "真鲷是日本喜庆宴席上的“鱼中之王”，寿命最长可达40年！",
            zhHant: "真鯛是日本喜慶宴席上的「魚中之王」，壽命最長可達40年！"
        ),
        "karei": LocalizedText(
            ja: "カレイの あかちゃんは ふつうの 魚と おなじで 左右に 目が あるよ！おおきくなると 片方の 目が うごいて ならぶんだ。",
            en: "Baby flounders start with one eye on each side—as they grow, one eye migrates over so both sit on top!",
            zhHans: "鲽鱼小时候眼睛长在两侧，长大后其中一只眼睛会慢慢移动到同一侧哦！",
            zhHant: "鰈魚小時候眼睛長在兩側，長大後其中一隻眼睛會慢慢移動到同一側喔！"
        ),
        "surumeika": LocalizedText(
            ja: "イカには なんと しんぞう（心臓）が 3つも あるよ！あしは 10ぽん あって、いちばん 長い 2ほん で エサを つかまえるんだ。",
            en: "Squid have THREE hearts! Out of their 10 arms, two extra-long tentacles shoot out to catch food.",
            zhHans: "鱿鱼竟然有3颗心脏！10条触须中有2条特别长，专门用来捕捉食物。",
            zhHant: "魷魚竟然有3顆心臟！10條觸鬚中有2條特別長，專門用來捕捉食物。"
        ),
        "salmon": LocalizedText(
            ja: "サケは かわで うまれて うみへ たびに でて、おとなになると うまれた かわへ ちゃんと かえってくる『たびの 名人』だよ！",
            en: "Salmon are born in rivers, journey across the ocean, and magically find their way back to the exact river they came from!",
            zhHans: "鲑鱼在河里出生、游向大海长大，成年后还能准确回到出生的河流，是了不起的旅行家！",
            zhHant: "鮭魚在河裡出生、游向大海長大，成年後還能準確回到出生的河流，是了不起的旅行家！"
        ),
        "buri": LocalizedText(
            ja: "ブリは おおきくなるたびに 名前が かわる『しゅっせうお（出世魚）』だよ！ワカシ→イナダ→ワラサ→ブリ と へんしんするんだ。",
            en: "Yellowtail is a 'promotion fish' whose Japanese name changes as it grows bigger—just like leveling up!",
            zhHans: "鰤鱼是日本著名的“出世鱼”，随着体型长大，名字会不断升级变化！",
            zhHant: "鰤魚是日本著名的「出世魚」，隨著體型長大，名字會不斷升級變化！"
        ),
        "katsuo": LocalizedText(
            ja: "カツオは じそく 60キロ で およぐ うみの スピードスター！おなか の しまもようは、こうふんしたときに だけ くっきり でるんだよ。",
            en: "Skipjack tuna can swim up to 60 km/h—and the dark stripes on its belly appear vividly when it gets excited!",
            zhHans: "鲣鱼游速高达每小时60公里，而且肚子上的条纹只有在兴奋时才会变深哦！",
            zhHant: "鰹魚游速高達每小時60公里，而且肚子上的條紋只有在興奮時才會變深喔！"
        ),
        "hokke": LocalizedText(
            ja: "ホッケは きたの つめたい うみに すんでいるよ！あかちゃんの ときは 青いけど、おとなになると ちゃいろっぽく いろが かわるんだ。",
            en: "Atka mackerel live in chilly northern seas—they start bright blue as babies and turn brownish as adults!",
            zhHans: "花鱼生活在寒冷的北方海域，幼鱼时是蓝色的，长大后会变成褐色。",
            zhHant: "花魚生活在寒冷的北方海域，幼魚時是藍色的，長大後會變成褐色。"
        ),
        "tara": LocalizedText(
            ja: "タラは 漢字で『魚へんに 雪（鱈）』と かくよ！雪の ふる ふゆに いちばん おいしくなって、身も 雪みたいに まっしろ だからなんだ。",
            en: "The kanji for Cod combines 'fish' + 'snow'—because it's tastiest in snowy winter and its flesh is snow-white!",
            zhHans: "鳕鱼在日语汉字里写作“鱼+雪”，因为下雪的冬天最美味，鱼肉也像雪一样洁白！",
            zhHant: "鱈魚在日語漢字裡寫作「魚+雪」，因為下雪的冬天最美味，魚肉也像雪一樣潔白！"
        ),
        "kinmedai": LocalizedText(
            ja: "キンメダイの 目が 金色に ピカピカ ひかるのは、くらい 深海でも わずかな 光を あつめて ものを みる ためなんだよ！",
            en: "Kinmedai's big golden eyes act like mirrors to gather tiny bits of light in the dark deep ocean!",
            zhHans: "金目鲷的大眼睛在黑暗深海中像镜子一样反射微光，帮助它看清周围！",
            zhHant: "金目鯛的大眼睛在黑暗深海中像鏡子一樣反射微光，幫助牠看清周圍！"
        ),
        "tachiuo": LocalizedText(
            ja: "タチウオは うみの中で なんと『あたまを 上にして たてに 立って』およぐ めずらしい 魚！ピカピカの 銀色は むかし パールの ざいりょうにも 使われたよ。",
            en: "Hairtail actually swim vertically standing straight up in the sea! Their mirror-silver coating was once used to make faux pearls.",
            zhHans: "带鱼在海里竟然是头朝上“站着”游泳的！银亮表皮过去还曾用来制作人造珍珠。",
            zhHant: "白帶魚在海裡竟然是頭朝上「站著」游泳的！銀亮表皮過去還曾用來製作人造珍珠。"
        ),
        "kawahagi": LocalizedText(
            ja: "カワハギの かわは ザラザラの 紙やすり みたい！でも ペリッと むくと 中から ツルツルの まっしろな 身が でてくるよ。",
            en: "Filefish skin feels like sandpaper, which is why peeling it off reveals super smooth, sweet white meat underneath!",
            zhHans: "剥皮鱼的皮像砂纸一样粗糙，但一整张剥下来后里面是雪白细嫩的鱼肉！",
            zhHant: "剝皮魚的皮像砂紙一樣粗糙，但一整張剝下來後裡面是雪白細嫩的魚肉！"
        ),
        "kasago": LocalizedText(
            ja: "カサゴは いわばの すきまに かくれて すむ『かくれんぼ名人』！卵ではなく、なんと あかちゃんを 直接うむ めずらしい おさかなだよ。",
            en: "Rockfish are hide-and-seek champions among coastal rocks—and amazingly, they give birth to live babies instead of laying eggs!",
            zhHans: "笠子鱼是岩石缝里的捉迷藏高手，而且它们是直接生出小鱼宝宝的卵胎生鱼类！",
            zhHant: "石狗公是岩石縫裡的捉迷藏高手，而且牠們是直接生出小魚寶寶的卵胎生魚類！"
        ),
        "madako": LocalizedText(
            ja: "タコは とっても あたまが よくて、ビンの フタを じぶんで 開けられるんだよ！うみでは 岩そっくりに いろを 変えて かくれるんだ。",
            en: "Octopuses are super smart—they can unscrew jar lids and change color in a split second to match rocks!",
            zhHans: "章鱼非常聪明，甚至能自己拧开瓶盖！还能瞬间变色伪装成海底岩石。",
            zhHant: "章魚非常聰明，甚至能自己轉開瓶蓋！還能瞬間變色偽裝成海底岩石。"
        ),
        "shrimp": LocalizedText(
            ja: "エビが ゆでたり やいたり すると まっ赤に なるのは、『アスタキサンチン』という カラダに いい 元気パワーの 色が でてくるからだよ！",
            en: "Shrimp turn bright red when cooked because heating unlocks a healthy antioxidant pigment called astaxanthin!",
            zhHans: "鲜虾煮熟后变红，是因为加热释放出了对身体有益的天然虾青素！",
            zhHant: "鮮蝦煮熟後變紅，是因為加熱釋放出了對身體有益的天然蝦紅素！"
        ),
        "shirogisu": LocalizedText(
            ja: "シロギスは きれいな すなの うみに すむ『うみの じょおう』だよ！ほねも あげると カリカリ おやつに なるんだ。",
            en: "Shirogisu is nicknamed 'Queen of the Sea'—and its fried spine makes a super crunchy calcium snack!",
            zhHans: "沙梭鱼被称为“海洋女王”，剔下的鱼骨炸脆后就是超香的补钙零食！",
            zhHant: "沙梭魚被稱為「海洋女王」，剔下的魚骨炸脆後就是超香的補鈣零食！"
        ),
        "haze": LocalizedText(
            ja: "マハゼは かわと うみが まざる ばしょに すんでいるよ！おなかの ヒレが きゅうばん みたいに なっていて、岩に ピタッと くっつけるんだ。",
            en: "Gobies live where rivers meet the sea—their belly fins form a tiny suction cup to cling onto rocks!",
            zhHans: "虾虎鱼生活在江海交界处，腹鳍像小吸盘一样能牢牢吸在石头上！",
            zhHant: "蝦虎魚生活在江海交界處，腹鰭像小吸盤一樣能牢牢吸在石頭上！"
        ),
        "mebaru": LocalizedText(
            ja: "メバルは「目が おおきくて はりだしている（眼張）」から この なまえが ついたんだよ！よるでも よく 見えるんだ。",
            en: "Mebaru means 'pop-eye' in Japanese—its huge eyes help it hunt easily in the dark!",
            zhHans: "黑鲪鱼因为眼睛又大又鼓，在日语里叫“眼张（Mebaru）”，夜里也能看得清哦！",
            zhHant: "黑鮶魚因為眼睛又大又鼓，在日語裡叫「眼張（Mebaru）」，夜裡也能看得清喔！"
        ),
        "isaki": LocalizedText(
            ja: "イサキの あかちゃんは「ウリボウ」って よばれて、イノシシの こどもみたいな しまもようが あるんだよ！",
            en: "Baby chicken grunts have stripes like baby wild boars, so Japanese anglers call them 'Uribou'!",
            zhHans: "小鸡鱼身上有像小野猪一样的条纹，日语里叫“小瓜猪（Uribou）”哦！",
            zhHant: "小雞魚身上有像小野豬一樣的條紋，日語裡叫「小瓜豬（Uribou）」喔！"
        ),
        "hirame": LocalizedText(
            ja: "ヒラメの あかちゃんは ふつうの さかなと おなじで りょうがわに 目が あるけど、おおきくなると 左がわに ２つ ならぶんだよ！",
            en: "Baby flounders start with one eye on each side, then one eye migrates as they grow!",
            zhHans: "小牙鲆刚出生时眼睛长在两侧，长大后两只眼会移到同一侧哦！",
            zhHant: "小牙鮃剛出生時眼睛長在兩側，長大後兩隻眼會移到同一側喔！"
        ),
        "suzuki": LocalizedText(
            ja: "スズキは おおきくなると なまえが かわる「出世魚（しゅっせうお）」だよ！セイゴ → フッコ → スズキ に かわるんだ。",
            en: "Japanese sea bass is a 'success fish' whose name changes as it grows: Seigo -> Fukko -> Suzuki!",
            zhHans: "日本海鲈鱼是“出世鱼”，长大过程中会三次改名：Seigo → Fukko → Suzuki！",
            zhHant: "日本海鱸魚是「出世魚」，長大過程中會三次改名：Seigo → Fukko → Suzuki！"
        ),
        "kurodai": LocalizedText(
            ja: "クロダイは おおきくなると おとこのこ から おんなのこ に かわるものが いる ふしぎな おさかなだよ！",
            en: "Black sea bream start life as males and many transform into females as they grow bigger!",
            zhHans: "神奇吧！黑鲷小时候是雄性，长大后很多会变成雌性哦！",
            zhHant: "神奇吧！黑鯛小時候是雄性，長大後很多會變成雌性喔！"
        ),
        "aoriika": LocalizedText(
            ja: "アオリイカは からだの いろを いっしゅんで かえることが できるんだよ！おどろくと とうめいから 茶色に かわるんだ。",
            en: "Bigfin reef squid can change color in an instant—from clear crystal to deep brown!",
            zhHans: "莱氏拟乌贼像变色龙一样，一瞬间就能从透明变成深褐色哦！",
            zhHant: "萊氏擬烏賊像變色龍一樣，一瞬間就能從透明變成深褐色喔！"
        ),
        "sayori": LocalizedText(
            ja: "サヨリは 下あごだけが ビヨーンと 長く のびていて、さきっぽが きれいな 赤色に なっているんだよ！",
            en: "Halfbeaks have a super-long lower jaw with a bright red tip!",
            zhHans: "鱵鱼只有下巴像长针一样长出，尖端还带漂亮的红色哦！",
            zhHant: "鱵魚只有下巴像長針一樣長出，尖端還帶漂亮的紅色喔！"
        ),
        "ainame": LocalizedText(
            ja: "アイナメは 岩の いろに あわせて からだの いろを かえて カモフラージュ（かくれんぼ）するのが とくいだよ！",
            en: "Fat greenlings are masters of camouflage, changing color to match nearby rocks!",
            zhHans: "六线鱼是伪装大师，能改变体色融进周围礁石里藏猫猫哦！",
            zhHant: "六線魚是偽裝大師，能改變體色融進周圍礁石裡藏貓貓喔！"
        )
    ]

    /// 魚種IDごとの専用3択クイズ（全20種完全網羅・4言語対応）
    static func quiz(for fishId: String) -> KidsFishQuiz {
        if let q = quizzes[fishId] {
            return q
        }
        return FishCatalogFamilyFishingData.quiz(for: fishId)
    }

    static let quizzes: [String: KidsFishQuiz] = [
        // 全20種、上の豆知識と一切内容が被らない（ネタバレゼロの）別ネタクイズ！
        "aji": KidsFishQuiz(
            question: LocalizedText(ja: "しんせんな アジを スーパーで えらぶとき、どんな『目』のものが いいかな？", en: "What kind of eyes should a super-fresh Aji have at the store?", zhHans: "在超市挑选新鲜竹荚鱼时，应该选什么样眼睛的？", zhHant: "在超市挑選新鮮竹莢魚時，應該選什麼樣眼睛的？"),
            choices: [
                LocalizedText(ja: "くろめが キラキラ すんでいる", en: "Clear and shiny black eyes", zhHans: "黑眼珠清澈透亮", zhHant: "黑眼珠清澈透亮"),
                LocalizedText(ja: "しろく にごっている", en: "Cloudy white eyes", zhHans: "发白浑浊", zhHant: "發白混濁"),
                LocalizedText(ja: "めを とじている", en: "Eyes closed", zhHans: "闭着眼睛", zhHant: "閉著眼睛")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！目が すんでいて おなかが ぴかぴか している アジが とっても しんせんだよ。", en: "Correct! Clear, bright eyes mean the fish is super fresh!", zhHans: "答对了！眼睛清澈透亮的鱼最鲜美！", zhHant: "答對了！眼睛清澈透亮的魚最鮮美！")
        ),
        "iwashi": KidsFishQuiz(
            question: LocalizedText(ja: "イワシの からだの よこに ならんでいる ものは どれかな？", en: "What pattern runs along the sides of a Japanese Sardine?", zhHans: "沙丁鱼身体侧面排成一排的是什么？", zhHant: "沙丁魚身體側面排成一排的是什麼？"),
            choices: [
                LocalizedText(ja: "くろい てんてん（7つ星）", en: "A row of dark spots", zhHans: "一排黑色小圆点", zhHant: "一排黑色小圓點"),
                LocalizedText(ja: "にじいろの ハート", en: "Rainbow hearts", zhHans: "彩虹爱心", zhHant: "彩虹愛心"),
                LocalizedText(ja: "トゲトゲの ハリ", en: "Sharp needles", zhHans: "尖尖的针刺", zhHant: "尖尖的針刺")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！くろい てんてんが ならんでいるから『ななつぼし』とも よばれるんだよ。", en: "Correct! Its neat row of dark side spots gives it the nickname 'Seven Stars'!", zhHans: "答对了！侧面有7个左右的小黑点，所以也叫“七星鱼”哦！", zhHant: "答對了！側面有7個左右的小黑點，所以也叫「七星魚」喔！")
        ),
        "saba": KidsFishQuiz(
            question: LocalizedText(ja: "サバを かってきたら、さいしょに すぐ やるべきことは どれかな？", en: "What should you do first right after buying mackerel?", zhHans: "买回青花鱼后最先应该做什么？", zhHant: "買回鯖魚後最先應該做什麼？"),
            choices: [
                LocalizedText(ja: "ないぞう（おなか）を すぐ とる", en: "Remove the guts right away", zhHans: "马上清理内脏", zhHant: "馬上清理內臟"),
                LocalizedText(ja: "つくえの 上に おいておく", en: "Leave it on the table", zhHans: "放在桌子上", zhHant: "放在桌子上"),
                LocalizedText(ja: "おゆで ゆでる", en: "Boil it whole", zhHans: "整条水煮", zhHant: "整條水煮")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！サバは おなかが いたみやすいから、すぐ 内臓を とるのが あんぜんの コツだよ。", en: "Correct! Gutting mackerel early keeps it fresh and safe.", zhHans: "答对了！尽早去内脏最保鲜安全。", zhHant: "答對了！儘早去內臟最保鮮安全。")
        ),
        "sanma": KidsFishQuiz(
            question: LocalizedText(ja: "あぶらが のった おいしい サンマは、くちさき（したあご）が 何いろかな？", en: "What color is the tip of the lower jaw on a super-fresh Sanma?", zhHans: "油脂丰厚的新鲜秋刀鱼，下巴尖端是什么颜色？", zhHant: "油脂豐厚的新鮮秋刀魚，下巴尖端是什麼顏色？"),
            choices: [
                LocalizedText(ja: "きいろ（黄色）", en: "Yellow!", zhHans: "黄色！", zhHant: "黃色！"),
                LocalizedText(ja: "むらさき色", en: "Purple", zhHans: "紫色", zhHant: "紫色"),
                LocalizedText(ja: "みどり色", en: "Green", zhHans: "绿色", zhHant: "綠色")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！したあごの さきが きいろく ひかっている サンマが しんせんで おいしいよ！", en: "Correct! A bright yellow lower jaw tip is the #1 sign of fresh Sanma!", zhHans: "答对了！下颌尖端发黄代表秋刀鱼非常新鲜肥美！", zhHant: "答對了！下顎尖端發黃代表秋刀魚非常新鮮肥美！")
        ),
        "madai": KidsFishQuiz(
            question: LocalizedText(ja: "マダイの ウロコを とるとき、とびちらない すごい 裏ワザは どれ？", en: "What is the best mess-free trick for scaling Sea Bream?", zhHans: "给真鲷刮鳞时防止鱼鳞乱飞的妙招是？", zhHant: "幫真鯛刮鱗時防止魚鱗亂飛的妙招是？"),
            choices: [
                LocalizedText(ja: "おおきな ポリぶくろの 中で とる", en: "Scale inside a large plastic bag", zhHans: "在大塑料袋里面刮", zhHant: "在大塑膠袋裡面刮"),
                LocalizedText(ja: "そとで とる", en: "Go outside", zhHans: "拿到屋外刮", zhHant: "拿到屋外刮"),
                LocalizedText(ja: "ドライヤーを かける", en: "Use a hair dryer", zhHans: "用吹风机吹", zhHant: "用吹風機吹")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！ポリぶくろの 中なら ウロコが とばず、キッチンが ピカピカの まま だよ！", en: "Correct! Scaling inside a bag keeps your kitchen spotless!", zhHans: "答对了！在袋子里刮鳞厨房一点都不会脏！", zhHant: "答對了！在袋子裡刮鱗廚房一點都不會髒！")
        ),
        "karei": KidsFishQuiz(
            question: LocalizedText(ja: "カレイを にる まえに、くろい 皮に いれる きれいな 切れ目の かたちは？", en: "What shape do we score on flounder's dark skin before simmering?", zhHans: "红烧鲽鱼前在深色鱼皮上划什么形状的花刀？", zhHant: "紅燒鰈魚前在深色魚皮上劃什麼形狀的花刀？"),
            choices: [
                LocalizedText(ja: "バッテン（×）の かたち", en: "An 'X' shape", zhHans: "十字交叉（×）", zhHant: "十字交叉（×）"),
                LocalizedText(ja: "まる（○）の かたち", en: "A circle", zhHans: "圆形", zhHant: "圓形"),
                LocalizedText(ja: "ほし（★）の かたち", en: "A star", zhHans: "星形", zhHant: "星形")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！バッテンに 切れ目を 入れると、あじが しっかり しみこんで きれいに にえるよ。", en: "Correct! Scoring an 'X' helps flavor soak in and prevents skin from curling!", zhHans: "答对了！划十字花刀最入味且不破皮！", zhHant: "答對了！劃十字花刀最入味且不破皮！")
        ),
        "surumeika": KidsFishQuiz(
            question: LocalizedText(ja: "イカの からだの 中から スルッと ひきぬける、プラスチックみたいな ほねは どれ？", en: "What clear plastic-like part slides out from inside a squid's body?", zhHans: "从鱿鱼身体里可以抽出来的透明塑料片状结构叫什么？", zhHant: "從魷魚身體裡可以抽出來的透明塑膠片狀結構叫什麼？"),
            choices: [
                LocalizedText(ja: "とうめいな なんこつ（ふね）", en: "Clear cartilage (pen)", zhHans: "透明软骨", zhHant: "透明軟骨"),
                LocalizedText(ja: "かたい かいがら", en: "Hard clamshell", zhHans: "硬贝壳", zhHant: "硬貝殼"),
                LocalizedText(ja: "きいろい ばね", en: "Yellow spring", zhHans: "黄色弹簧", zhHant: "黃色彈簧")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！とうめいな 下じき みたいな なんこつが すぽっと ぬけて おもしろいよ！", en: "Correct! It looks just like a clear plastic bookmark!", zhHans: "答对了！像透明书签一样，一拉就出来超好玩！", zhHant: "答對了！像透明書籤一樣，一拉就出來超好玩！")
        ),
        "salmon": KidsFishQuiz(
            question: LocalizedText(ja: "サケの 身は オレンジいろだけど、実は 何ざかなの なかま？", en: "Salmon flesh is orange—so is it classified as red fish or white fish?", zhHans: "三文鱼肉是橙色的，它其实属于红肉鱼还是白肉鱼？", zhHant: "鮭魚肉是橙色的，牠其實屬於紅肉魚還是白肉魚？"),
            choices: [
                LocalizedText(ja: "しろみざかな（白身魚）", en: "White fish!", zhHans: "白肉鱼！", zhHant: "白肉魚！"),
                LocalizedText(ja: "あかみざかな（赤身魚）", en: "Red fish", zhHans: "红肉鱼", zhHant: "紅肉魚"),
                LocalizedText(ja: "みどりざかな", en: "Green fish", zhHans: "绿肉鱼", zhHant: "綠肉魚")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！サケは 白身魚なんだよ。エビの なかま（オキアミ）を たべるから オレンジいろに なるんだ！", en: "Correct! Salmon is actually a white fish—its diet of krill turns it orange!", zhHans: "答对了！鲑鱼其实是白肉鱼，吃了磷虾才变成橙色哦！", zhHant: "答對了！鮭魚其實是白肉魚，吃了磷蝦才變成橙色喔！")
        ),
        "buri": KidsFishQuiz(
            question: LocalizedText(ja: "ブリの てりやき や ぶりだいこんを 臭みゼロに する 10ぷんテクは どれ？", en: "What 10-minute prep trick removes fishiness before cooking Yellowtail?", zhHans: "让照烧鰤鱼或萝卜炖鱼完全去腥的10分钟妙招是？", zhHant: "讓照燒鰤魚或蘿蔔燉魚完全去腥的10分鐘妙招是？"),
            choices: [
                LocalizedText(ja: "しおを ふって 10ぷん おき、みずけを ふく", en: "Salt for 10 min & pat dry", zhHans: "撒盐静置10分钟并吸干水分", zhHant: "撒鹽靜置10分鐘並吸乾水分"),
                LocalizedText(ja: "ぎゅうにゅうに つける", en: "Soak in milk", zhHans: "泡在牛奶里", zhHant: "泡在牛奶裡"),
                LocalizedText(ja: "さとうを たくさん かける", en: "Cover in sugar", zhHans: "撒满白糖", zhHant: "撒滿白糖")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！しおで でた みずけを キッチンペーパーで ふくだけで おみせの あじに なるよ！", en: "Correct! Blotting away salt-drawn moisture makes it restaurant-delicious!", zhHans: "答对了！擦干盐逼出的腥水就能做出餐厅级美味！", zhHant: "答對了！擦乾鹽逼出的腥水就能做出餐廳級美味！")
        ),
        "katsuo": KidsFishQuiz(
            question: LocalizedText(ja: "カツオは 一年においしい 旬が なんかい あるかな？", en: "How many peak seasons does Skipjack Tuna (Katsuo) have each year?", zhHans: "鲣鱼一年有几次最美味的当季？", zhHant: "鰹魚一年有幾次最美味的當季？"),
            choices: [
                LocalizedText(ja: "春と秋の 2かい！", en: "Twice (Spring & Autumn)!", zhHans: "春、秋两次！", zhHant: "春、秋兩次！"),
                LocalizedText(ja: "10ねんに 1かい", en: "Once every 10 years", zhHans: "10年一次", zhHant: "10年一次"),
                LocalizedText(ja: "ない", en: "None", zhHans: "没有", zhHant: "沒有")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！春の『初ガツオ』と 秋の『戻りガツオ』、2かい 楽しめるんだよ！", en: "Correct! Lean Spring Katsuo and rich Autumn Katsuo!", zhHans: "答对了！春季清爽、秋季肥美，一年享受两次！", zhHant: "答對了！春季清爽、秋季肥美，一年享受兩次！")
        ),
        "hokke": KidsFishQuiz(
            question: LocalizedText(ja: "生ホッケを おいしく 安全に たべるには どうするかな？", en: "How should fresh Atka mackerel (Hokke) always be eaten?", zhHans: "鲜花鱼怎么吃才最美味又安全？", zhHant: "鮮花魚怎麼吃才最美味又安全？"),
            choices: [
                LocalizedText(ja: "中まで しっかり 火をとおして やく・あげる", en: "Cook thoroughly by grilling or frying", zhHans: "彻底烤熟或炸熟", zhHant: "徹底烤熟或炸熟"),
                LocalizedText(ja: "そのまま 生で たべる", en: "Eat raw", zhHans: "直接生吃", zhHant: "直接生吃"),
                LocalizedText(ja: "こおらせて かじる", en: "Bite it frozen", zhHans: "冻着啃", zhHant: "凍著啃")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！しっかり 焼いた ホッケは ふわふわで ごはんが とまらないよ！", en: "Correct! Thoroughly grilled Hokke is super fluffy and delicious!", zhHans: "答对了！烤熟的花鱼肉质松软超下饭！", zhHant: "答對了！烤熟的花魚肉質鬆軟超下飯！")
        ),
        "tara": KidsFishQuiz(
            question: LocalizedText(ja: "タラの あごの 下に ちょこんと ついている かわいい ものは 何かな？", en: "What cute feature hangs right under a Pacific Cod's chin?", zhHans: "真鳕鱼下巴下面长着一个可爱的什么小东西？", zhHant: "真鱈魚下巴下面長著一個可愛的什麼小東西？"),
            choices: [
                LocalizedText(ja: "1ぽんの ヒゲ", en: "One little chin whisker (barbel)!", zhHans: "一根小胡须！", zhHant: "一根小鬍鬚！"),
                LocalizedText(ja: "おおきな リボン", en: "A big ribbon", zhHans: "大蝴蝶结", zhHant: "大蝴蝶結"),
                LocalizedText(ja: "ちいさな ツノ", en: "A tiny horn", zhHans: "小触角", zhHant: "小觸角")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！あごの 1ぽんの ヒゲで、うみの そこの エサを さがして たべるんだよ！", en: "Correct! It uses its single chin barbel to feel for food along the seafloor!", zhHans: "答对了！靠下巴的小胡须在海底寻找食物哦！", zhHant: "答對了！靠下巴的小鬍鬚在海底尋找食物喔！")
        ),
        "kinmedai": KidsFishQuiz(
            question: LocalizedText(ja: "キンメダイが すんでいる うみの ばしょは どこかな？", en: "Where in the ocean does Kinmedai live?", zhHans: "金目鲷生活在海里的什么深度？", zhHant: "金目鯛生活在海裡的什麼深度？"),
            choices: [
                LocalizedText(ja: "200メートルいじょうの ふかい うみ（深海）", en: "Deep ocean (200m+ deep!)", zhHans: "200米以上的深海！", zhHant: "200公尺以上的深海！"),
                LocalizedText(ja: "あさい いけ", en: "Shallow ponds", zhHans: "浅水池塘", zhHant: "淺水池塘"),
                LocalizedText(ja: "すなはまの 上", en: "On the sandy beach", zhHans: "沙滩表面", zhHant: "沙灘表面")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！くらい ふかい うみに すむ 魚は、敵から みにくい『赤色』が おおいんだよ。", en: "Correct! Red color becomes invisible in deep dark water to hide from predators!", zhHans: "答对了！深海里红色反而不容易被天敌发现哦！", zhHant: "答對了！深海裡紅色反而不容易被天敵發現喔！")
        ),
        "tachiuo": KidsFishQuiz(
            question: LocalizedText(ja: "タチウオを さわるとき、いちばん きをつける ばしょは どこかな？", en: "Which part of Hairtail (Tachiuo) must you be most careful around?", zhHans: "触碰整条带鱼时最需要注意哪个部位？", zhHant: "觸碰整條白帶魚時最需要注意哪個部位？"),
            choices: [
                LocalizedText(ja: "くちの するどい 歯（は）", en: "Its razor-sharp teeth", zhHans: "嘴里锋利的牙齿", zhHant: "嘴裡鋒利的牙齒"),
                LocalizedText(ja: "やわらかい おなか", en: "Its soft belly", zhHans: "柔软的肚子", zhHant: "柔軟的肚子"),
                LocalizedText(ja: "しっぽの 先", en: "The tip of its tail", zhHans: "尾巴尖", zhHant: "尾巴尖")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！くちの 歯が とっても するどいから、かならず 胴体（からだ）を もとうね。", en: "Correct! Always hold the middle body well away from its sharp mouth.", zhHans: "答对了！带鱼牙齿很锋利，一定要握住鱼身中段！", zhHant: "答對了！白帶魚牙齒很鋒利，一定要握住魚身中段！")
        ),
        "kawahagi": KidsFishQuiz(
            question: LocalizedText(ja: "カワハギの おなかが ぷっくり ふくらんでいるのは、何がおおきい しるし？", en: "What prized delicacy inside Filefish makes its belly look plump?", zhHans: "剥皮鱼肚子鼓鼓的，说明里面什么部位最肥美？", zhHant: "剝皮魚肚子鼓鼓的，說明裡面什麼部位最肥美？"),
            choices: [
                LocalizedText(ja: "とろける『きも（肝）』", en: "Its creamy liver!", zhHans: "香浓肥美的鱼肝！", zhHant: "香濃肥美的魚肝！"),
                LocalizedText(ja: "くうき（空気）", en: "Air bubbles", zhHans: "空气", zhHant: "空氣"),
                LocalizedText(ja: "小いし（小石）", en: "Little pebbles", zhHans: "小石子", zhHant: "小石子")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！あき〜ふゆの カワハギは『うみの フォアグラ』と よばれるほど きもが おいしいんだよ。", en: "Correct! Winter filefish liver is famously called 'foie gras of the sea'!", zhHans: "答对了！秋冬的剥皮鱼肝被称为“海中鹅肝”！", zhHant: "答對了！秋冬的剝皮魚肝被稱為「海中鵝肝」！")
        ),
        "kasago": KidsFishQuiz(
            question: LocalizedText(ja: "カサゴを さばくとき、一番さいしょに ハサミで 切るのは どこかな？", en: "What should you snip off FIRST with shears when prepping Rockfish?", zhHans: "处理笠子鱼时最先应该用剪刀剪掉哪里？", zhHant: "處理石狗公時最先應該用剪刀剪掉哪裡？"),
            choices: [
                LocalizedText(ja: "せびれの チクチクした トゲ先", en: "Sharp dorsal fin tips", zhHans: "背鳍尖锐的刺尖", zhHant: "背鰭尖銳的刺尖"),
                LocalizedText(ja: "しっぽだけ", en: "Only the tail", zhHans: "只剪尾巴", zhHant: "只剪尾巴"),
                LocalizedText(ja: "くちびる", en: "Lips", zhHans: "嘴唇", zhHant: "嘴唇")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！さいしょに トゲ先を 切っておくと 手が いたくならなくて あんしんだよ！", en: "Correct! Snipping the sharp fin tips first keeps hands safe!", zhHans: "答对了！先剪掉刺尖再处理最安全！", zhHant: "答對了！先剪掉刺尖再處理最安全！")
        ),
        "madako": KidsFishQuiz(
            question: LocalizedText(ja: "生タコの ヌメリを とるのに つかう 身近な ちょうみりょうは？", en: "Which kitchen ingredient scrubs slime off raw octopus?", zhHans: "去除生章鱼黏液最常用的厨房调料是？", zhHant: "去除生章魚黏液最常用的廚房調味料是？"),
            choices: [
                LocalizedText(ja: "しお（粗塩）", en: "Coarse salt", zhHans: "粗盐", zhHant: "粗鹽"),
                LocalizedText(ja: "さとう", en: "Sugar", zhHans: "白糖", zhHant: "白糖"),
                LocalizedText(ja: "ケチャップ", en: "Ketchup", zhHans: "番茄酱", zhHant: "番茄醬")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！しおで モコモコ 泡が でるまで もむと ピカピカ ぷりぷりに なるよ！", en: "Correct! Scrubbing with salt leaves octopus squeaky clean and bouncy!", zhHans: "答对了！用盐揉搓出白沫洗净后超级弹牙！", zhHant: "答對了！用鹽揉搓出白沫洗淨後超級彈牙！")
        ),
        "shrimp": KidsFishQuiz(
            question: LocalizedText(ja: "エビフライを まっすぐ あげるための ひみつの テクは どれかな？", en: "What's the secret trick so fried shrimp stay straight instead of curling?", zhHans: "让炸虾保持笔直不弯曲的秘密绝招是？", zhHant: "讓炸蝦保持筆直不彎曲的秘密絕招是？"),
            choices: [
                LocalizedText(ja: "おなか側に きりこみを 入れて プチッと のばす", en: "Score the belly & gently press straight", zhHans: "腹部划几刀并轻按断筋", zhHant: "腹部劃幾刀並輕按斷筋"),
                LocalizedText(ja: "れいとうこで こおらせる", en: "Freeze it solid", zhHans: "冻硬再炸", zhHant: "凍硬再炸"),
                LocalizedText(ja: "なにも しない", en: "Do nothing", zhHans: "什么都不做", zhHant: "什麼都不做")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！『すじ切り』を すると お店みたいな まっすぐ エビフライに なるよ！", en: "Correct! Belly scoring makes restaurant-straight fried shrimp!", zhHans: "答对了！断筋后就能炸出餐厅级的笔直炸虾！", zhHant: "答對了！斷筋後就能炸出餐廳級的筆直炸蝦！")
        ),
        "shirogisu": KidsFishQuiz(
            question: LocalizedText(ja: "シロギスの ウロコを おやこで 安全に とれる みじかな どうぐは？", en: "What safe everyday item can kids use to scale Shirogisu?", zhHans: "亲子可以安全用来给沙梭鱼刮鳞的日常物品是？", zhHant: "親子可以安全用來幫沙梭魚刮鱗的日常物品是？"),
            choices: [
                LocalizedText(ja: "ペットボトルの キャップ", en: "A plastic bottle cap!", zhHans: "塑料瓶盖！", zhHant: "塑膠瓶蓋！"),
                LocalizedText(ja: "けしごむ", en: "An eraser", zhHans: "橡皮擦", zhHant: "橡皮擦"),
                LocalizedText(ja: "ストロー", en: "A drinking straw", zhHans: "吸管", zhHant: "吸管")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！キャップの ギザギザで こすると、手を きらずに きれいに ウロコが とれるよ！", en: "Correct! The ridges of a bottle cap lift scales cleanly without sharp edges!", zhHans: "答对了！瓶盖边缘既不伤手又能把鱼鳞刮得很干净！", zhHant: "答對了！瓶蓋邊緣既不傷手又能把魚鱗刮得很乾淨！")
        ),
        "haze": KidsFishQuiz(
            question: LocalizedText(ja: "ちいさい マハゼ（10センチいか）を カリッと たべる 人気の りょうりは？", en: "What is a super popular crispy dish for small Gobies?", zhHans: "小个头虾虎鱼最受欢迎的香酥做法是？", zhHant: "小個頭蝦虎魚最受歡迎的香酥做法是？"),
            choices: [
                LocalizedText(ja: "まるごと からあげ・てんぷら", en: "Whole Crispy Fried / Tempura", zhHans: "整条酥炸・天妇罗", zhHant: "整條酥炸・天婦羅"),
                LocalizedText(ja: "アイスクリーム", en: "Ice cream", zhHans: "冰淇淋", zhHant: "冰淇淋"),
                LocalizedText(ja: "プリン", en: "Pudding", zhHans: "布丁", zhHant: "布丁")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！ほねまで やわらかいから、まるごと カリッと あげると さいこうだよ！", en: "Correct! Their tiny bones turn crispy and delicious when fried whole!", zhHans: "答对了！连骨头都能酥脆吃下，超级补钙！", zhHant: "答對了！連骨頭都能酥脆吃下，超級補鈣！")
        ),
        "mebaru": KidsFishQuiz(
            question: LocalizedText(ja: "メバルを さばく ときに さいしょに きをつける ことは どれかな？", en: "What should you watch out for FIRST when handling rockfish?", zhHans: "处理黑鲪鱼时，最先要注意什么？", zhHant: "處理黑鮶魚時，最先要注意什麼？"),
            choices: [
                LocalizedText(ja: "せビレの とがった トゲ", en: "Sharp spines on the dorsal fin", zhHans: "背鳍上的尖刺", zhHant: "背鰭上的尖刺"),
                LocalizedText(ja: "しっぽの いろ", en: "The color of the tail", zhHans: "尾巴的颜色", zhHant: "尾巴的顏色"),
                LocalizedText(ja: "ウロコの かず", en: "Counting every scale", zhHans: "鱼鳞的数量", zhHant: "魚鱗的數量")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！せビレや エラぶたの トゲさきを さいしょに ハサミで きると あんぜんだよ！", en: "Correct! Snipping the sharp fin tips first keeps your hands safe!", zhHans: "答对了！先剪掉背鳍尖刺就不扎手啦！", zhHant: "答對了！先剪掉背鰭尖刺就不扎手啦！")
        ),
        "isaki": KidsFishQuiz(
            question: LocalizedText(ja: "イサキを しおやきに するとき、ヒレに 塩（しお）を つける りゆうは？", en: "Why put extra salt on the fins before grilling?", zhHans: "盐烤鸡鱼前在鱼鳍上抹盐的原因是？", zhHant: "鹽烤雞魚前在魚鰭上抹鹽的原因是？"),
            choices: [
                LocalizedText(ja: "ヒレが こげないように するため", en: "To keep the fins from burning", zhHans: "防止鱼鳍烤焦", zhHant: "防止魚鰭烤焦"),
                LocalizedText(ja: "およげるように するため", en: "To help it swim", zhHans: "帮它游泳", zhHant: "幫牠游泳"),
                LocalizedText(ja: "いろを 青くするため", en: "To turn them blue", zhHans: "让它变蓝", zhHant: "讓牠變藍")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！『化粧塩（けしょうじお）』といって、ヒレが きれいに 焼ける ひとくふうだよ！", en: "Correct! That decorative salt protects delicate fins from charring!", zhHans: "答对了！这叫“化妆盐”，能让鱼鳍烤得又完整又漂亮！", zhHant: "答對了！這叫「化妝鹽」，能讓魚鰭烤得又完整又漂亮！")
        ),
        "hirame": KidsFishQuiz(
            question: LocalizedText(ja: "おなかを 手前に むけたとき、ヒラメの 目は どっちがわに あるかな？", en: "When the belly faces you, which side are a Hirame's eyes on?", zhHans: "鱼腹朝自己时，牙鲆的眼睛在哪一侧？", zhHant: "魚腹朝自己時，牙鮃的眼睛在哪一側？"),
            choices: [
                LocalizedText(ja: "左側（ひだりヒラメ）", en: "The left side!", zhHans: "左侧（左鲆）！", zhHant: "左側（左鮃）！"),
                LocalizedText(ja: "右側（みぎヒラメ）", en: "The right side", zhHans: "右侧", zhHant: "右側"),
                LocalizedText(ja: "おなかの うら", en: "Under the belly", zhHans: "肚皮底下", zhHant: "肚皮底下")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！『ひだりヒラメに みぎカレイ』という おぼえかたが あるよ！", en: "Correct! 'Left Hirame, Right Karei' is the classic rule!", zhHans: "答对了！口诀就是“左鲆右鲽”哦！", zhHant: "答對了！口訣就是「左鮃右鰈」喔！")
        ),
        "suzuki": KidsFishQuiz(
            question: LocalizedText(ja: "スズキを さばくときに とくに 気をつける カミソリみたいに 鋭い ところは？", en: "Which part of a sea bass is razor-sharp?", zhHans: "处理海鲈鱼时，哪个部位像刀刃一样锋利？", zhHant: "處理海鱸魚時，哪個部位像刀刃一樣鋒利？"),
            choices: [
                LocalizedText(ja: "エラぶた（ほっぺたの ふち）", en: "The gill cover edge", zhHans: "鳃盖边缘", zhHant: "鰓蓋邊緣"),
                LocalizedText(ja: "くちびる", en: "The lips", zhHans: "嘴唇", zhHant: "嘴唇"),
                LocalizedText(ja: "おなかの まく", en: "The belly lining", zhHans: "腹膜", zhHant: "腹膜")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！エラぶたが とっても するどいから、タオルや 手ぶくろで おさえて さばこう！", en: "Correct! Always hold with a towel or glove around those sharp gill plates!", zhHans: "答对了！鳃盖非常锋利，一定要垫毛巾或戴手套按住哦！", zhHant: "答對了！鰓蓋非常鋒利，一定要墊毛巾或戴手套按住喔！")
        ),
        "kurodai": KidsFishQuiz(
            question: LocalizedText(ja: "クロダイのおなかの 中にある 黒いまく を きちんと とると どうなるかな？", en: "What happens when you clean out the black belly lining cleanly?", zhHans: "把黑鲷肚里的黑膜洗干净会怎么样？", zhHant: "把黑鯛肚裡的黑膜洗乾淨會怎樣？"),
            choices: [
                LocalizedText(ja: "においが なくなって おいしくなる！", en: "Fishy smell disappears!", zhHans: "没有腥味，变得超好吃！", zhHant: "沒有腥味，變得超好吃！"),
                LocalizedText(ja: "いろが 赤くなる", en: "It turns bright red", zhHans: "会变成红色", zhHant: "會變成紅色"),
                LocalizedText(ja: "おおきさが 2ばいに なる", en: "It doubles in size", zhHans: "会变大两倍", zhHant: "會變大兩倍")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！おなかの中の 黒い まくが においの もと だから きれいに 洗い流そう！", en: "Correct! Removing that membrane makes the white meat clean and sweet!", zhHans: "答对了！黑膜是腥味来源，洗净后鱼肉鲜甜无比！", zhHant: "答對了！黑膜是腥味來源，洗淨後魚肉鮮甜無比！")
        ),
        "aoriika": KidsFishQuiz(
            question: LocalizedText(ja: "アオリイカの あまさ・おいしさを ひきだす さばきかたの コツは？", en: "What trick makes bigfin reef squid taste extra sweet and tender?", zhHans: "让莱氏拟乌贼口感更甜糯的处理秘诀是？", zhHant: "讓萊氏擬烏賊口感更甜糯的處理秘訣是？"),
            choices: [
                LocalizedText(ja: "おもてと うらの うすい皮を しっかり むく", en: "Peeling both outer & inner thin membranes", zhHans: "把外皮和内侧薄膜都剥干净", zhHant: "把外皮和內側薄膜都剝乾淨"),
                LocalizedText(ja: "おゆで 1じかん にる", en: "Boiling for an hour", zhHans: "水煮一小时", zhHant: "水煮一小時"),
                LocalizedText(ja: "かわを つけたまま まるかじり", en: "Eating whole with skin on", zhHans: "带皮直接啃", zhHant: "帶皮直接啃")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！きっちんぺーぱーを つかって うすかわまで むくと モチモチになるよ！", en: "Correct! Peeling the thin membranes with paper towel unlocks pure sweetness!", zhHans: "答对了！借助厨房纸剥净薄膜，口感绵密又甘甜！", zhHant: "答對了！借助廚房紙剝淨薄膜，口感綿密又甘甜！")
        ),
        "sayori": KidsFishQuiz(
            question: LocalizedText(ja: "サヨリの ほそながい 中骨（なかぼね）は、どうすると おやつに なるかな？", en: "How can you turn slender halfbeak backbones into a tasty snack?", zhHans: "鱵鱼细长的中骨怎么做可以变成美味小零食？", zhHant: "鱵魚細長的中骨怎麼做可以變成美味小零食？"),
            choices: [
                LocalizedText(ja: "油で カリッと あげて 骨せんべいに する", en: "Deep-fry into crispy bone crackers!", zhHans: "油炸做成酥脆鱼骨饼！", zhHant: "油炸做成酥脆魚骨餅！"),
                LocalizedText(ja: "れいとうこで こおらせる", en: "Freeze them raw", zhHans: "直接冻起来", zhHant: "直接凍起來"),
                LocalizedText(ja: "おみずにつける", en: "Soak in water", zhHans: "泡在水里", zhHant: "泡在水裡")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！カルシウムたっぷりの カリカリ ほねせんべいは こどもにも だいにんきだよ！", en: "Correct! Crispy fried bone crackers are full of calcium!", zhHans: "答对了！香脆鱼骨饼富含钙质，小朋友最喜欢啦！", zhHant: "答對了！香脆魚骨餅富含鈣質，小朋友最喜歡啦！")
        ),
        "ainame": KidsFishQuiz(
            question: LocalizedText(ja: "アイナメの ぬるぬるした ヌメリを とるのに ぴったりな ちょうみりょうは？", en: "What kitchen staple helps wash off fat greenling's slime?", zhHans: "哪种厨房调料最适合搓去六线鱼表面的黏液？", zhHant: "哪種廚房調料最適合搓去六線魚表面的黏液？"),
            choices: [
                LocalizedText(ja: "しお（お塩で もみあらい）", en: "Salt (scrub and rinse)", zhHans: "食盐（盐搓清洗）", zhHant: "食鹽（鹽搓清洗）"),
                LocalizedText(ja: "チョコレートソース", en: "Chocolate syrup", zhHans: "巧克力酱", zhHant: "巧克力醬"),
                LocalizedText(ja: "さとう", en: "Sugar", zhHans: "白糖", zhHant: "白糖")
            ],
            correctIndex: 0,
            explanation: LocalizedText(ja: "せいかい！お塩で もむと ヌメリが とれて まな板の うえで すべらなくなるよ！", en: "Correct! Scrubbing with salt removes slime so it won't slip on the board!", zhHans: "答对了！用盐搓洗去黏液后，放在菜板上就不打滑啦！", zhHant: "答對了！用鹽搓洗去黏液後，放在菜板上就不打滑啦！")
        )
    ]
}
