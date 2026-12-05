import SwiftUI

/// 釣り場の危険な毒魚モデル
struct ToxicFishInfo: Identifiable, Hashable, Sendable {
    let id: String
    let name: LocalizedText
    let dangerPoint: LocalizedText
    let howToSpot: LocalizedText
    let firstAid: LocalizedText
    let accentHex: String
}

/// 親子で釣りに行く前に必ず予習したい「ぜったいさわらないで！毒魚ガイド」
struct ToxicFishGuideView: View {
    @Environment(\.dismiss) private var dismiss

    static let dangerousFish: [ToxicFishInfo] = [
        ToxicFishInfo(
            id: "gonzui",
            name: LocalizedText(ja: "ゴンズイ", en: "Striped Eel Catfish (Gonzui)", zhHans: "鳗鲶（海土虱）", zhHant: "鰻鯰（沙毛）"),
            dangerPoint: LocalizedText(ja: "背ビレと胸ビレに強い毒トゲ（死んでも毒が残ります！）", en: "Venomous dorsal & pectoral spines (toxic even after death!)", zhHans: "背鳍与胸鳍含剧毒硬刺（死后依然有毒！）", zhHant: "背鰭與胸鰭含劇毒硬刺（死後依然有毒！）"),
            howToSpot: LocalizedText(ja: "黒茶色の体に黄色い線があり、口にヒゲがある。堤防で群れて釣れやすい。", en: "Dark body with yellow stripes and whiskers around the mouth.", zhHans: "深褐色鱼身带黄色纵纹，嘴边有胡须。", zhHant: "深褐色魚身帶黃色縱紋，嘴邊有鬍鬚。"),
            firstAid: LocalizedText(ja: "絶対に素手で触らず魚つかみで海へ戻す。刺されたら40〜45℃のお湯に浸けて病院へ。", en: "Release with pliers only. If stung, soak in 40–45°C hot water and seek medical care.", zhHans: "切勿徒手触碰！如被刺伤用40-45℃热水浸泡并立刻就医。", zhHant: "切勿徒手觸碰！若被刺傷用40-45℃熱水浸泡並立刻就醫。"),
            accentHex: "#D62828"
        ),
        ToxicFishInfo(
            id: "haokoze",
            name: LocalizedText(ja: "ハオコゼ", en: "Redfin Velvetfish (Haokoze)", zhHans: "赤蜂鲉（红虎鱼）", zhHant: "紅虎魚（赤蜂鮋）"),
            dangerPoint: LocalizedText(ja: "背ビレのトゲに激しい痛みを伴う毒", en: "Painfully venomous dorsal spines", zhHans: "背鳍硬刺含剧痛毒素", zhHant: "背鰭硬刺含劇痛毒素"),
            howToSpot: LocalizedText(ja: "手のひらより小さい赤茶色の魚で、背ビレがギザギザ。カサゴの赤ちゃんと間違いやすい！", en: "Tiny reddish-brown fish with jagged dorsal fins—often mistaken for baby rockfish!", zhHans: "比手掌小的红褐色小鱼，极易误认为小石斑！", zhHant: "比手掌小的紅褐色小魚，極易誤認為小石狗公！"),
            firstAid: LocalizedText(ja: "小さな赤い魚が釣れたら子どもは絶対触らず大人に確認！刺されたらお湯で温め病院へ。", en: "Kids should never touch tiny red fish—call an adult! Soak sting in hot water & see a doctor.", zhHans: "钓到红色小鱼绝对不要让孩子碰！刺伤需热水浸泡并就医。", zhHant: "釣到紅色小魚絕對不要讓孩子碰！刺傷需熱水浸泡並就醫。"),
            accentHex: "#E63946"
        ),
        ToxicFishInfo(
            id: "aigo",
            name: LocalizedText(ja: "アイゴ（バリ）", en: "Rabbitfish (Aigo)", zhHans: "蓝子鱼（泥猛）", zhHant: "臭肚魚（象魚）"),
            dangerPoint: LocalizedText(ja: "背ビレ・腹ビレ・尻ビレすべてのトゲに強い毒", en: "Venomous spines on dorsal, pelvic, and anal fins", zhHans: "背鳍、腹鳍与臀鳍全都有毒刺", zhHant: "背鰭、腹鰭與臀鰭全都有毒刺"),
            howToSpot: LocalizedText(ja: "茶色と白のまだら模様で平べったい。サビキ釣りでよく掛かる。", en: "Flat mottled brown-and-white body, common on sabiki rigs.", zhHans: "褐白斑驳的扁平鱼，浮游矶钓常见。", zhHant: "褐白斑駁的扁平魚，堤防釣魚常見。"),
            firstAid: LocalizedText(ja: "フィッシュグリップ＋ペンチで針を外し海へ戻す。刺されたら熱いお湯で温め病院へ。", en: "Use fish grips & pliers to release. Treat stings with hot water and medical care.", zhHans: "用控鱼器与尖嘴钳摘钩放生，刺伤请热敷就医。", zhHant: "用控魚器與尖嘴鉗摘鉤放生，刺傷請熱敷就醫。"),
            accentHex: "#B56576"
        ),
        ToxicFishInfo(
            id: "fugu",
            name: LocalizedText(ja: "フグの仲間（クサフグ等）", en: "Pufferfish (Fugu)", zhHans: "河豚（草河豚等）", zhHant: "河豚（草河豚等）"),
            dangerPoint: LocalizedText(ja: "【致死性の猛毒】絶対に持ち帰らない・自分で捌かない・食べない！", en: "LETHAL TOXIN: Never take home, fillet, or eat!", zhHans: "【致命剧毒】绝对不可带回、不可自行处理、不可食用！", zhHant: "【致命劇毒】絕對不可帶回、不可自行處理、不可食用！"),
            howToSpot: LocalizedText(ja: "お腹をぷっくり膨らませ、歯がくちばしのように硬い。サビキやちょい投げでよく釣れる。", en: "Puffs up its belly when caught and has hard beak-like teeth.", zhHans: "受惊会鼓起肚子，有坚硬鸟喙状牙齿。", zhHant: "受驚會鼓起肚子，有堅硬鳥喙狀牙齒。"),
            firstAid: LocalizedText(ja: "歯で噛まれないよう気をつけてすぐ海へ逃がしましょう。", en: "Watch out for sharp biting teeth and release back to sea immediately.", zhHans: "小心锋利牙齿咬伤，立即放回大海。", zhHant: "小心鋒利牙齒咬傷，立即放回大海。"),
            accentHex: "#9B2226"
        ),
        ToxicFishInfo(
            id: "akaei",
            name: LocalizedText(ja: "アカエイ", en: "Red Stingray (Akaei)", zhHans: "赤魟（魔鬼鱼）", zhHant: "赤魟（土魠魟）"),
            dangerPoint: LocalizedText(ja: "ムチのような長い尻尾の付け根にノコギリ状の猛毒トゲ", en: "Serrated venomous barb on its whip-like tail", zhHans: "鞭状长尾根部带有锯齿状剧毒尾刺", zhHant: "鞭狀長尾根部帶有鋸齒狀劇毒尾刺"),
            howToSpot: LocalizedText(ja: "ひし形の平たい体と長い尻尾。砂浜のちょい投げ釣りで稀に掛かる。", en: "Flat diamond body with a long tail, occasionally caught from sandy beaches.", zhHans: "菱形扁平身体配长尾，沙滩钓偶见。", zhHant: "菱形扁平身體配長尾，沙灘釣偶見。"),
            firstAid: LocalizedText(ja: "絶対に近づかず糸を切って逃がす。刺された場合は直ちに救急受診してください。", en: "Never approach—cut the line immediately. Seek emergency medical help if stung.", zhHans: "切勿靠近，直接剪断鱼线放生；若刺伤立刻急诊！", zhHant: "切勿靠近，直接剪斷魚線放生；若刺傷立刻急診！"),
            accentHex: "#780000"
        )
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Text(L10n.string("family.toxic.subtitle"))
                        .font(.subheadline.bold())
                        .foregroundStyle(.red)
                        .padding(12)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.red.opacity(0.10))
                        .clipShape(RoundedRectangle(cornerRadius: 12))

                    ForEach(Self.dangerousFish) { item in
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Image(systemName: "exclamationmark.octagon.fill")
                                    .font(.title2)
                                    .foregroundStyle(Color(hex: item.accentHex))
                                Text(item.name.text)
                                    .font(.headline)
                                Spacer()
                            }
                            Text(item.dangerPoint.text)
                                .font(.subheadline.bold())
                                .foregroundStyle(Color(hex: item.accentHex))
                            Text(item.howToSpot.text)
                                .font(.caption)
                                .foregroundStyle(.primary)
                            Text(item.firstAid.text)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.secondarySystemBackground))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color(hex: item.accentHex).opacity(0.35), lineWidth: 1.2)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                }
                .padding()
            }
            .navigationTitle(L10n.string("family.toxic.title"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L10n.string("common.close")) { dismiss() }
                }
            }
        }
    }
}
