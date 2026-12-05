import SwiftUI

/// 初心者でも一目で「どこに・どの角度で・どう動かすか」が直感的にわかる高視認性アニメーション図解キャンバス
struct FishDiagramCanvas: View {
    let fishId: String
    let animationType: DiagramAnimationType
    let toolMode: ToolMode
    let knifeGuide: KnifeGuideSpec
    let fishColor: Color
    /// 0.0 〜 1.0 のループ進捗
    let progress: Double
    /// 左利きモード（図解と切り込み方向を左右反転）
    var isLeftHanded: Bool = false

    /// 3段階の動作フェーズ（0: 位置合わせ / 1: カット・動作中 / 2: 仕上がり確認）
    private var phaseIndex: Int {
        if progress < 0.20 { return 0 }
        if progress < 0.80 { return 1 }
        return 2
    }

    /// 動作中フェーズ（0.2〜0.8）を 0.0〜1.0 に正規化した値
    private var actionProgress: Double {
        if progress <= 0.20 { return 0.0 }
        if progress >= 0.80 { return 1.0 }
        return (progress - 0.20) / 0.60
    }

    var body: some View {
        ZStack {
            // 子どもにも親しみやすいパステルマリン×クリームの明るい背景
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        colors: [Color(hex: "#E6F7FF"), Color(hex: "#E8FAF0")],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            GeometryReader { geo in
                let size = geo.size
                ZStack {
                    // メイン図解キャンバス（魚体・ヒレ・中骨・切り離し変化・ガイド矢印・包丁イラスト）
                    Canvas { context, canvasSize in
                        drawBoardGrid(in: &context, size: canvasSize)
                        drawAnimatedFishScene(in: &context, size: canvasSize)
                        drawGuideArrowsAndCutLine(in: &context, size: canvasSize)
                        drawAnimatedTool(in: &context, size: canvasSize)
                    }

                    // 三枚おろし・背開き時は右上に「断面ガイド（中骨に対する包丁の位置）」を表示
                    if animationType == .threePieceFillet || animationType == .backOpen {
                        crossSectionInset
                            .position(x: size.width - 54, y: 46)
                    }
                }
                .scaleEffect(x: isLeftHanded ? -1 : 1, y: 1)
            }
            .padding(14)

            // オーバーレイUI（文字は常に正立で見やすく表示）
            VStack {
                HStack(alignment: .top) {
                    // 左上: 包丁角度＆道具バッジ
                    Label(knifeGuide.angleLabel.text, systemImage: toolIconName)
                        .font(.caption.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color.white.opacity(0.92))
                        .foregroundStyle(Color(hex: "#0E5B87"))
                        .clipShape(Capsule())
                        .shadow(color: .black.opacity(0.08), radius: 2, y: 1)

                    Spacer()
                }

                Spacer()

                // 下部: 3ステップ動作フェーズドット ＋ わかりやすい切り込みガイド
                VStack(spacing: 6) {
                    HStack(spacing: 6) {
                        phaseDot(index: 0, label: phaseLabel(0))
                        phaseDot(index: 1, label: phaseLabel(1))
                        phaseDot(index: 2, label: phaseLabel(2))
                    }

                    Text(knifeGuide.cutInstruction.text)
                        .font(.caption.bold())
                        .padding(.horizontal, 14)
                        .padding(.vertical, 6)
                        .background(Color(hex: "#0D2B3E").opacity(0.86))
                        .foregroundStyle(.white)
                        .clipShape(Capsule())
                }
            }
            .padding(12)
        }
    }

    private func phaseDot(index: Int, label: String) -> some View {
        let active = phaseIndex == index
        return Text(label)
            .font(.system(size: 10, weight: active ? .bold : .medium))
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(active ? Color.orange : Color.white.opacity(0.75))
            .foregroundStyle(active ? .white : .secondary)
            .clipShape(Capsule())
    }

    private func phaseLabel(_ index: Int) -> String {
        switch index {
        case 0: return LocalizedText(ja: "1. 位置合わせ", en: "1. Align", zhHans: "1. 对准位置", zhHant: "1. 對準位置").text
        case 1: return LocalizedText(ja: "2. 動かす", en: "2. Cut / Move", zhHans: "2. 运刀动作", zhHant: "2. 運刀動作").text
        default: return LocalizedText(ja: "3. 仕上がり", en: "3. Result", zhHans: "3. 完成状态", zhHant: "3. 完成狀態").text
        }
    }

    private var toolIconName: String {
        if animationType == .handOpen || animationType == .squidPull {
            return "hand.point.up.left.fill"
        }
        if toolMode == .beginnerSantokuShears && knifeGuide.allowsKitchenShears {
            return "scissors"
        }
        return "angle"
    }

    /// 魚の輪切り断面ミニ図解（中骨の上を包丁が滑る位置が一目でわかる）
    private var crossSectionInset: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.white.opacity(0.92))
                .frame(width: 78, height: 64)
                .shadow(color: .black.opacity(0.08), radius: 2, y: 1)

            Canvas { ctx, s in
                let cx = s.width / 2
                let cy = s.height / 2
                // 魚の断面（縦楕円）
                let oval = CGRect(x: cx - 16, y: cy - 22, width: 32, height: 44)
                ctx.fill(Path(ellipseIn: oval), with: .color(fishColor.opacity(0.25)))
                ctx.stroke(Path(ellipseIn: oval), with: .color(fishColor), lineWidth: 1.5)
                // 中骨（中央の白い丸＋縦線）
                var boneLine = Path()
                boneLine.move(to: CGPoint(x: cx, y: cy - 18))
                boneLine.addLine(to: CGPoint(x: cx, y: cy + 18))
                ctx.stroke(boneLine, with: .color(.gray), lineWidth: 1.5)
                ctx.fill(Path(ellipseIn: CGRect(x: cx - 4, y: cy - 4, width: 8, height: 8)), with: .color(.white))
                ctx.stroke(Path(ellipseIn: CGRect(x: cx - 4, y: cy - 4, width: 8, height: 8)), with: .color(.gray), lineWidth: 1.5)

                // 赤い包丁ライン（中骨のすぐ横を通る）
                let cutY = cy - 20 + CGFloat(actionProgress) * 34
                var blade = Path()
                blade.move(to: CGPoint(x: cx + 6, y: cutY - 8))
                blade.addLine(to: CGPoint(x: cx + 6, y: cutY + 4))
                ctx.stroke(blade, with: .color(.red), style: StrokeStyle(lineWidth: 2.5, lineCap: .round))
            }
            .frame(width: 78, height: 64)
        }
    }

    // MARK: - 描画ロジック

    private func drawBoardGrid(in context: inout GraphicsContext, size: CGSize) {
        let step: CGFloat = 24
        var grid = Path()
        var x: CGFloat = step
        while x < size.width {
            grid.move(to: CGPoint(x: x, y: 0))
            grid.addLine(to: CGPoint(x: x, y: size.height))
            x += step
        }
        var y: CGFloat = step
        while y < size.height {
            grid.move(to: CGPoint(x: 0, y: y))
            grid.addLine(to: CGPoint(x: size.width, y: y))
            y += step
        }
        context.stroke(grid, with: .color(Color.gray.opacity(0.08)), lineWidth: 0.7)
    }

    /// 工程ごとの魚体＆ビフォー・アフター変化を描画
    private func drawAnimatedFishScene(in context: inout GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height
        let midY = h * 0.48

        if fishId == "shrimp" {
            drawShrimpScene(in: &context, size: size, midY: midY)
            return
        }
        if fishId == "madako" {
            drawOctopusScene(in: &context, size: size, midY: midY)
            return
        }
        if fishId == "surumeika" || animationType == .squidPull {
            drawSquidScene(in: &context, size: size, midY: midY)
            return
        }

        // 頭落とし工程の後半は頭が左へスッと分離する演出
        let headDetachOffset: CGFloat = (animationType == .headCut && progress > 0.75)
            ? CGFloat((progress - 0.75) / 0.25) * -18.0
            : 0.0

        // 三枚おろし・背開きの後半は上身が少し持ち上がって切り離れが見える演出
        let filletLiftOffset: CGFloat = ((animationType == .threePieceFillet || animationType == .backOpen) && progress > 0.78)
            ? CGFloat((progress - 0.78) / 0.22) * -12.0
            : 0.0

        // 可愛いシャボン玉アクセント
        let bubbles: [(CGFloat, CGFloat, CGFloat)] = [
            (w * 0.14, h * 0.22, 12),
            (w * 0.82, h * 0.24, 9),
            (w * 0.86, h * 0.72, 11),
            (w * 0.18, h * 0.76, 8)
        ]
        for (bx, by, br) in bubbles {
            let rect = CGRect(x: bx - br / 2, y: by - br / 2, width: br, height: br)
            context.fill(Path(ellipseIn: rect), with: .color(.white.opacity(0.55)))
            context.stroke(Path(ellipseIn: rect), with: .color(.white.opacity(0.85)), lineWidth: 1.2)
        }

        // 背ビレ・腹ビレ（丸みのある可愛いフォルム）
        var dorsalFin = Path()
        dorsalFin.move(to: CGPoint(x: w * 0.36, y: midY - h * 0.16))
        dorsalFin.addQuadCurve(to: CGPoint(x: w * 0.64, y: midY - h * 0.13), control: CGPoint(x: w * 0.48, y: midY - h * 0.31))
        context.fill(dorsalFin, with: .color(fishColor.opacity(0.45)))
        context.stroke(dorsalFin, with: .color(fishColor.opacity(0.85)), lineWidth: 2.0)

        // 魚体本体（ぷっくり丸みのある絵本風シルエット）
        var body = Path()
        body.move(to: CGPoint(x: w * 0.12 + headDetachOffset, y: midY))
        body.addQuadCurve(to: CGPoint(x: w * 0.75, y: midY - h * 0.06), control: CGPoint(x: w * 0.42, y: midY - h * 0.35 + filletLiftOffset))
        // 尾ビレ（丸く可愛い曲線）
        body.addQuadCurve(to: CGPoint(x: w * 0.90, y: midY - h * 0.20), control: CGPoint(x: w * 0.86, y: midY - h * 0.10))
        body.addQuadCurve(to: CGPoint(x: w * 0.84, y: midY), control: CGPoint(x: w * 0.91, y: midY - h * 0.05))
        body.addQuadCurve(to: CGPoint(x: w * 0.90, y: midY + h * 0.20), control: CGPoint(x: w * 0.91, y: midY + h * 0.05))
        body.addQuadCurve(to: CGPoint(x: w * 0.75, y: midY + h * 0.06), control: CGPoint(x: w * 0.86, y: midY + h * 0.10))
        body.addQuadCurve(to: CGPoint(x: w * 0.12 + headDetachOffset, y: midY), control: CGPoint(x: w * 0.42, y: midY + h * 0.35))

        context.fill(body, with: .color(fishColor.opacity(0.32)))
        context.stroke(body, with: .color(fishColor.opacity(0.92)), lineWidth: 2.6)

        // 可愛い大きなキラキラ目・ピンクほっぺ・にっこり笑顔（頭と一緒に移動）
        let eyeRect = CGRect(x: w * 0.18 + headDetachOffset, y: midY - h * 0.08, width: 15, height: 15)
        context.fill(Path(ellipseIn: eyeRect), with: .color(Color(hex: "#2D232E")))
        context.fill(Path(ellipseIn: CGRect(x: eyeRect.minX + 3, y: eyeRect.minY + 3, width: 5, height: 5)), with: .color(.white))
        // ピンクのほっぺ
        let cheekRect = CGRect(x: w * 0.22 + headDetachOffset, y: midY + h * 0.03, width: 14, height: 8)
        context.fill(Path(ellipseIn: cheekRect), with: .color(Color(hex: "#FF8FAB").opacity(0.80)))
        // にっこり口
        var smile = Path()
        smile.move(to: CGPoint(x: w * 0.145 + headDetachOffset, y: midY + h * 0.03))
        smile.addQuadCurve(
            to: CGPoint(x: w * 0.195 + headDetachOffset, y: midY + h * 0.04),
            control: CGPoint(x: w * 0.17 + headDetachOffset, y: midY + h * 0.08)
        )
        context.stroke(smile, with: .color(Color(hex: "#2D232E")), style: StrokeStyle(lineWidth: 2.0, lineCap: .round))

        // エラ＆胸ビレ
        var gill = Path()
        gill.move(to: CGPoint(x: w * 0.28 + headDetachOffset, y: midY - h * 0.15))
        gill.addQuadCurve(to: CGPoint(x: w * 0.27 + headDetachOffset, y: midY + h * 0.15), control: CGPoint(x: w * 0.33 + headDetachOffset, y: midY))
        context.stroke(gill, with: .color(fishColor.opacity(0.75)), lineWidth: 2.0)

        var pectoralFin = Path()
        pectoralFin.move(to: CGPoint(x: w * 0.30 + headDetachOffset, y: midY + h * 0.02))
        pectoralFin.addLine(to: CGPoint(x: w * 0.39 + headDetachOffset, y: midY + h * 0.09))
        pectoralFin.addLine(to: CGPoint(x: w * 0.32 + headDetachOffset, y: midY + h * 0.11))
        pectoralFin.closeSubpath()
        context.fill(pectoralFin, with: .color(fishColor.opacity(0.45)))

        // 中骨ライン（破線）
        var spine = Path()
        spine.move(to: CGPoint(x: w * 0.30, y: midY))
        spine.addLine(to: CGPoint(x: w * 0.77, y: midY))
        context.stroke(spine, with: .color(Color.gray.opacity(0.45)), style: StrokeStyle(lineWidth: 1.8, dash: [5, 4]))

        // 工程別の強調ビジュアル
        switch animationType {
        case .scaling:
            // ウロコの粒：包丁が通過した後ろ側から消えて綺麗になる
            for idx in 0..<8 {
                let ratio = Double(idx) / 7.0
                let sx = w * 0.72 - CGFloat(ratio) * w * 0.38
                let sy = midY - h * 0.07 + CGFloat(idx % 2 == 0 ? -8 : 8)
                if actionProgress < ratio {
                    let scaleRect = CGRect(x: sx - 5, y: sy - 5, width: 10, height: 10)
                    context.stroke(Path(ellipseIn: scaleRect), with: .color(fishColor.opacity(0.65)), lineWidth: 1.5)
                }
            }
        case .zeigoRemoval:
            // 尾側のギザギザ硬鱗（ゼイゴ）
            var zeigo = Path()
            for i in 0..<6 {
                let zx = w * 0.75 - CGFloat(i) * 14
                zeigo.move(to: CGPoint(x: zx, y: midY - 4))
                zeigo.addLine(to: CGPoint(x: zx - 7, y: midY))
                zeigo.addLine(to: CGPoint(x: zx, y: midY + 4))
            }
            context.stroke(zeigo, with: .color(Color.orange.opacity(max(0.2, 1.0 - actionProgress))), lineWidth: 2.2)
        case .gutting:
            // 内臓＆血合い（赤茶色）がフェードアウトして綺麗になる演出
            let gutOpacity = max(0.08, 1.0 - actionProgress)
            let gutRect = CGRect(x: w * 0.33, y: midY + h * 0.03, width: w * 0.22, height: h * 0.14)
            context.fill(Path(ellipseIn: gutRect), with: .color(Color.red.opacity(0.32 * gutOpacity)))
        case .skinning:
            // 剥がれてくる皮のロール表現
            let peelX = w * 0.30 + CGFloat(actionProgress) * w * 0.44
            var peeledSkin = Path()
            peeledSkin.move(to: CGPoint(x: w * 0.30, y: midY + 6))
            peeledSkin.addQuadCurve(
                to: CGPoint(x: peelX, y: midY - 12),
                control: CGPoint(x: (w * 0.30 + peelX) / 2, y: midY + 14)
            )
            context.stroke(peeledSkin, with: .color(fishColor), lineWidth: 3.5)
        case .handOpen:
            // 後半で中骨が上へフワッと浮き上がる
            if progress > 0.72 {
                let lift = CGFloat((progress - 0.72) / 0.28) * -16
                var liftedBone = Path()
                liftedBone.move(to: CGPoint(x: w * 0.32, y: midY + lift))
                liftedBone.addLine(to: CGPoint(x: w * 0.74, y: midY + lift))
                context.stroke(liftedBone, with: .color(.white), lineWidth: 4)
                context.stroke(liftedBone, with: .color(.orange), lineWidth: 2)
            }
        default:
            break
        }
    }

    /// エビ専用の手順シーン（くるんと丸いエビ・背ワタ・尾先・腹の筋切り）
    private func drawShrimpScene(in context: inout GraphicsContext, size: CGSize, midY: CGFloat) {
        let w = size.width
        let h = size.height
        let orange = Color(hex: "#FF7B54")
        let stripe = Color(hex: "#FFD6BA")

        // 長いひげ
        var whiskers = Path()
        whiskers.move(to: CGPoint(x: w * 0.28, y: midY - 6))
        whiskers.addQuadCurve(to: CGPoint(x: w * 0.10, y: midY + 18), control: CGPoint(x: w * 0.14, y: midY - 20))
        context.stroke(whiskers, with: .color(Color(hex: "#E85D04")), style: StrokeStyle(lineWidth: 2.0, lineCap: .round))

        // 扇形の尾ビレ（右）
        var tail = Path()
        tail.move(to: CGPoint(x: w * 0.72, y: midY + 4))
        tail.addLine(to: CGPoint(x: w * 0.86, y: midY - 12))
        tail.addLine(to: CGPoint(x: w * 0.84, y: midY + 18))
        tail.closeSubpath()
        context.fill(tail, with: .color(Color(hex: "#E63946")))

        // エビの胴体（左から右へ節を重ねる）
        let segs: [(CGFloat, CGFloat, CGFloat)] = [
            (0.32, midY - 4, 46),
            (0.44, midY - 10, 42),
            (0.55, midY - 8, 38),
            (0.64, midY - 2, 32),
            (0.71, midY + 4, 24)
        ]
        for (i, seg) in segs.enumerated() {
            let rect = CGRect(x: w * seg.0 - seg.2 / 2, y: seg.1 - seg.2 / 2, width: seg.2, height: seg.2)
            context.fill(Path(ellipseIn: rect), with: .color(i % 2 == 1 ? stripe : orange))
            context.stroke(Path(ellipseIn: rect), with: .color(orange), lineWidth: 2.2)
        }

        // 可愛い目・ほっぺ・笑顔
        let eye = CGRect(x: w * 0.25, y: midY - 14, width: 12, height: 12)
        context.fill(Path(ellipseIn: eye), with: .color(Color(hex: "#2D232E")))
        context.fill(Path(ellipseIn: CGRect(x: eye.minX + 2.5, y: eye.minY + 2.5, width: 4, height: 4)), with: .color(.white))
        context.fill(Path(ellipseIn: CGRect(x: w * 0.29, y: midY - 1, width: 11, height: 6)), with: .color(Color(hex: "#FF8FAB").opacity(0.8)))

        // 背ワタ（工程1の進行に合わせてスッと上に抜ける演出）
        if animationType == .trimming {
            let lift = CGFloat(actionProgress) * -22
            var vein = Path()
            vein.move(to: CGPoint(x: w * 0.42, y: midY - 22 + lift))
            vein.addQuadCurve(to: CGPoint(x: w * 0.64, y: midY - 14 + lift), control: CGPoint(x: w * 0.53, y: midY - 30 + lift))
            context.stroke(vein, with: .color(Color(hex: "#343A40").opacity(max(0.2, 1.0 - actionProgress * 0.7))), style: StrokeStyle(lineWidth: 3.0, lineCap: .round))
        }
    }

    /// マダコ専用の手順シーン（まん丸頭＋くるん足＋塩もみ泡演出）
    private func drawOctopusScene(in context: inout GraphicsContext, size: CGSize, midY: CGFloat) {
        let w = size.width
        let h = size.height
        let red = Color(hex: "#E63946")

        // くるんと広がったタコ足
        let legOffsets: [(CGFloat, CGFloat)] = [
            (0.26, 0.70), (0.36, 0.76), (0.46, 0.78),
            (0.54, 0.78), (0.64, 0.76), (0.74, 0.70)
        ]
        for (idx, (lx, ly)) in legOffsets.enumerated() {
            let sway = CGFloat(sin(actionProgress * .pi * 4 + Double(idx))) * 4
            var leg = Path()
            leg.move(to: CGPoint(x: w * 0.50 + (lx - 0.50) * w * 0.5, y: midY + 12))
            leg.addQuadCurve(
                to: CGPoint(x: w * lx + sway, y: h * ly),
                control: CGPoint(x: w * lx, y: h * (ly + 0.08))
            )
            context.stroke(leg, with: .color(red), style: StrokeStyle(lineWidth: 11, lineCap: .round))
            context.fill(Path(ellipseIn: CGRect(x: w * lx + sway - 3, y: h * ly - 4, width: 6, height: 6)), with: .color(.white.opacity(0.85)))
        }

        // まん丸ドーム状の頭
        let head = CGRect(x: w * 0.34, y: midY - 52, width: w * 0.32, height: 76)
        context.fill(Path(ellipseIn: head), with: .color(red))
        context.fill(Path(ellipseIn: CGRect(x: head.minX + 14, y: head.minY + 12, width: 18, height: 10)), with: .color(.white.opacity(0.35)))

        // 可愛いタコの顔
        for ex in [w * 0.44, w * 0.56] {
            let er = CGRect(x: ex - 6, y: midY - 12, width: 12, height: 12)
            context.fill(Path(ellipseIn: er), with: .color(Color(hex: "#2D232E")))
            context.fill(Path(ellipseIn: CGRect(x: er.minX + 2.5, y: er.minY + 2.5, width: 4, height: 4)), with: .color(.white))
        }
        context.fill(Path(ellipseIn: CGRect(x: w * 0.37, y: midY + 2, width: 11, height: 6)), with: .color(Color(hex: "#FF8FAB").opacity(0.8)))
        context.fill(Path(ellipseIn: CGRect(x: w * 0.52, y: midY + 2, width: 11, height: 6)), with: .color(Color(hex: "#FF8FAB").opacity(0.8)))

        // 塩もみのモコモコ泡演出
        for i in 0..<6 {
            let bx = w * (0.34 + Double(i) * 0.065)
            let by = midY + 22 + CGFloat(sin(actionProgress * .pi * 6 + Double(i))) * 6
            let r: CGFloat = 10 + CGFloat(i % 2) * 4
            context.fill(Path(ellipseIn: CGRect(x: bx - r / 2, y: by - r / 2, width: r, height: r)), with: .color(.white.opacity(0.75)))
        }
    }

    private func drawSquidScene(in context: inout GraphicsContext, size: CGSize, midY: CGFloat) {
        let w = size.width
        let h = size.height

        // 左側の三角エンペラ（イカの耳）
        var fins = Path()
        fins.move(to: CGPoint(x: w * 0.12, y: midY))
        fins.addLine(to: CGPoint(x: w * 0.28, y: midY - h * 0.20))
        fins.addLine(to: CGPoint(x: w * 0.28, y: midY + h * 0.20))
        fins.closeSubpath()
        context.fill(fins, with: .color(Color(hex: "#C77DFF").opacity(0.55)))
        context.stroke(fins, with: .color(fishColor), lineWidth: 2.0)

        // イカの筒状の胴体
        var mantle = Path()
        mantle.move(to: CGPoint(x: w * 0.16, y: midY))
        mantle.addQuadCurve(to: CGPoint(x: w * 0.54, y: midY - h * 0.15), control: CGPoint(x: w * 0.30, y: midY - h * 0.19))
        mantle.addLine(to: CGPoint(x: w * 0.54, y: midY + h * 0.15))
        mantle.addQuadCurve(to: CGPoint(x: w * 0.16, y: midY), control: CGPoint(x: w * 0.30, y: midY + h * 0.19))
        context.fill(mantle, with: .color(Color(hex: "#F3E8FF")))
        context.stroke(mantle, with: .color(fishColor), lineWidth: 2.2)

        // イカの可愛いキラキラ目＆ピンクほっぺ
        let squidEye = CGRect(x: w * 0.44, y: midY - 12, width: 11, height: 11)
        context.fill(Path(ellipseIn: squidEye), with: .color(Color(hex: "#2D232E")))
        context.fill(Path(ellipseIn: CGRect(x: squidEye.minX + 2.5, y: squidEye.minY + 2.5, width: 4, height: 4)), with: .color(.white))
        context.fill(Path(ellipseIn: CGRect(x: w * 0.43, y: midY + 2, width: 12, height: 7)), with: .color(Color(hex: "#FF8FAB").opacity(0.75)))

        // 右へ引き抜かれる足とワタ
        let pullOffset = CGFloat(actionProgress) * w * 0.18
        var tentacles = Path()
        for i in -2...2 {
            let y = midY + CGFloat(i) * h * 0.055
            tentacles.move(to: CGPoint(x: w * 0.52 + pullOffset, y: y))
            tentacles.addLine(to: CGPoint(x: w * 0.74 + pullOffset, y: y + CGFloat(i) * 4))
        }
        context.stroke(tentacles, with: .color(fishColor.opacity(0.88)), style: StrokeStyle(lineWidth: 3.8, lineCap: .round))
    }

    /// 切り込みガイド線（赤破線＋進行オレンジ線＋先端矢印）
    private func drawGuideArrowsAndCutLine(in context: inout GraphicsContext, size: CGSize) {
        let (start, end) = cutVector(in: size)

        // 全体ガイド（赤破線）
        var dashed = Path()
        dashed.move(to: start)
        dashed.addLine(to: end)
        context.stroke(
            dashed,
            with: .color(Color.red.opacity(0.75)),
            style: StrokeStyle(lineWidth: 3.2, lineCap: .round, dash: [8, 5])
        )

        // 始点の丸マーカー
        let startDot = CGRect(x: start.x - 5, y: start.y - 5, width: 10, height: 10)
        context.fill(Path(ellipseIn: startDot), with: .color(.red))

        // 終点の方向矢印ヘッド
        let angle = atan2(end.y - start.y, end.x - start.x)
        let arrowLen: CGFloat = 11
        var arrowHead = Path()
        arrowHead.move(to: end)
        arrowHead.addLine(to: CGPoint(x: end.x - arrowLen * cos(angle - .pi / 6), y: end.y - arrowLen * sin(angle - .pi / 6)))
        arrowHead.move(to: end)
        arrowHead.addLine(to: CGPoint(x: end.x - arrowLen * cos(angle + .pi / 6), y: end.y - arrowLen * sin(angle + .pi / 6)))
        context.stroke(arrowHead, with: .color(.red), style: StrokeStyle(lineWidth: 3.0, lineCap: .round))

        // 現在の進行ハイライト線
        let current = CGPoint(
            x: start.x + (end.x - start.x) * CGFloat(actionProgress),
            y: start.y + (end.y - start.y) * CGFloat(actionProgress)
        )
        var activeLine = Path()
        activeLine.move(to: start)
        activeLine.addLine(to: current)
        context.stroke(activeLine, with: .color(.orange), style: StrokeStyle(lineWidth: 5.0, lineCap: .round))
    }

    /// リアルな包丁・キッチンバサミ・指イラストを現在位置に描画
    private func drawAnimatedTool(in context: inout GraphicsContext, size: CGSize) {
        let (start, end) = cutVector(in: size)
        let pos = CGPoint(
            x: start.x + (end.x - start.x) * CGFloat(actionProgress),
            y: start.y + (end.y - start.y) * CGFloat(actionProgress)
        )

        context.drawLayer { layer in
            layer.translateBy(x: pos.x, y: pos.y)

            if animationType == .handOpen || animationType == .squidPull {
                // 親指アイコン（丸い指先）
                let thumb = CGRect(x: -14, y: -10, width: 28, height: 20)
                layer.fill(Path(roundedRect: thumb, cornerRadius: 10), with: .color(Color(hex: "#F4C29F")))
                layer.stroke(Path(roundedRect: thumb, cornerRadius: 10), with: .color(Color(hex: "#C68B59")), lineWidth: 2)
                return
            }

            if toolMode == .beginnerSantokuShears && knifeGuide.allowsKitchenShears {
                // チョキチョキ開閉するキッチンバサミ
                let openAngle = CGFloat(sin(actionProgress * .pi * 8)) * 0.22 + 0.25
                for sign in [-1.0, 1.0] {
                    layer.drawLayer { bladeCtx in
                        bladeCtx.rotate(by: .radians(Double(sign) * Double(openAngle)))
                        var b = Path()
                        b.move(to: .zero)
                        b.addLine(to: CGPoint(x: 24, y: -3 * sign))
                        b.addLine(to: CGPoint(x: 26, y: 0))
                        b.closeSubpath()
                        bladeCtx.fill(b, with: .color(Color(hex: "#ADB5BD")))
                        bladeCtx.stroke(b, with: .color(Color(hex: "#495057")), lineWidth: 1.5)
                    }
                }
                layer.fill(Path(ellipseIn: CGRect(x: -4, y: -4, width: 8, height: 8)), with: .color(.red))
                return
            }

            // 三徳包丁／出刃包丁のイラスト（角度を保ってスライド）
            layer.rotate(by: .degrees(-24))
            var blade = Path()
            blade.move(to: CGPoint(x: 0, y: 0))
            blade.addLine(to: CGPoint(x: 34, y: -12))
            blade.addLine(to: CGPoint(x: 34, y: 2))
            blade.addQuadCurve(to: CGPoint(x: 0, y: 0), control: CGPoint(x: 16, y: 6))
            layer.fill(blade, with: .color(Color(hex: "#E9ECEF")))
            layer.stroke(blade, with: .color(Color(hex: "#343A40")), lineWidth: 1.8)

            // 包丁の柄
            let handle = CGRect(x: 34, y: -9, width: 20, height: 9)
            layer.fill(Path(roundedRect: handle, cornerRadius: 3), with: .color(toolMode == .debaKnife ? Color(hex: "#D4A373") : Color(hex: "#212529")))
        }
    }

    /// 工程に応じた切り込みラインの始点・終点
    private func cutVector(in size: CGSize) -> (CGPoint, CGPoint) {
        let w = size.width
        let h = size.height
        let midY = h * 0.48

        switch animationType {
        case .scaling:
            return (CGPoint(x: w * 0.74, y: midY - h * 0.08), CGPoint(x: w * 0.32, y: midY - h * 0.08))
        case .zeigoRemoval:
            return (CGPoint(x: w * 0.78, y: midY), CGPoint(x: w * 0.46, y: midY))
        case .headCut:
            return (CGPoint(x: w * 0.34, y: midY - h * 0.24), CGPoint(x: w * 0.26, y: midY + h * 0.24))
        case .gutting:
            return (CGPoint(x: w * 0.30, y: midY + h * 0.14), CGPoint(x: w * 0.58, y: midY + h * 0.16))
        case .threePieceFillet:
            return (CGPoint(x: w * 0.30, y: midY - h * 0.10), CGPoint(x: w * 0.76, y: midY - h * 0.02))
        case .backOpen:
            return (CGPoint(x: w * 0.30, y: midY - h * 0.16), CGPoint(x: w * 0.76, y: midY - h * 0.05))
        case .handOpen:
            return (CGPoint(x: w * 0.30, y: midY), CGPoint(x: w * 0.76, y: midY))
        case .skinning:
            return (CGPoint(x: w * 0.30, y: midY + h * 0.04), CGPoint(x: w * 0.76, y: midY + h * 0.04))
        case .trimming:
            return (CGPoint(x: w * 0.38, y: midY - h * 0.10), CGPoint(x: w * 0.60, y: midY + h * 0.14))
        case .squidPull:
            return (CGPoint(x: w * 0.52, y: midY), CGPoint(x: w * 0.76, y: midY))
        }
    }
}
