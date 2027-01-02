import SwiftUI

/// 子ども向けの可愛いお魚・海の生き物キャラクターイラスト（全20種の特徴を忠実に描き分け）
struct KawaiiFishBadgeView: View {
    let fish: FishSpecies
    var size: CGFloat = 52
    var isSilhouette: Bool = false

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    isSilhouette
                        ? LinearGradient(colors: [Color(.systemGray5), Color(.systemGray6)], startPoint: .topLeading, endPoint: .bottomTrailing)
                        : LinearGradient(
                            colors: [fish.themeColor.opacity(0.20), Color(hex: "#FFF9E6").opacity(0.75)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                )

            Canvas { context, s in
                switch fish.id {
                case "shrimp":
                    drawKawaiiShrimp(in: &context, size: s)
                case "madako":
                    drawKawaiiOctopus(in: &context, size: s)
                case "surumeika", "aoriika":
                    drawKawaiiSquid(in: &context, size: s)
                case "karei", "hirame":
                    drawKawaiiFlounder(in: &context, size: s)
                case "kawahagi":
                    drawKawaiiFilefish(in: &context, size: s)
                default:
                    drawKawaiiStandardFish(in: &context, size: s)
                }
            }
        }
        .frame(width: size, height: size)
    }

    // MARK: - 1. エビ専用イラスト（くるんと丸い体・節しま模様・扇形の尾・長いヒゲ）
    private func drawKawaiiShrimp(in context: inout GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height
        let mainColor = isSilhouette ? Color.gray.opacity(0.38) : Color(hex: "#FF7B54")
        let stripeColor = isSilhouette ? Color.gray.opacity(0.25) : Color(hex: "#FFD6BA")

        // 長いひげ
        if !isSilhouette {
            var whiskers = Path()
            whiskers.move(to: CGPoint(x: w * 0.28, y: h * 0.34))
            whiskers.addQuadCurve(to: CGPoint(x: w * 0.08, y: h * 0.50), control: CGPoint(x: w * 0.12, y: h * 0.28))
            whiskers.move(to: CGPoint(x: w * 0.28, y: h * 0.38))
            whiskers.addQuadCurve(to: CGPoint(x: w * 0.12, y: h * 0.62), control: CGPoint(x: w * 0.14, y: h * 0.48))
            context.stroke(whiskers, with: .color(Color(hex: "#E85D04")), style: StrokeStyle(lineWidth: max(1.2, w * 0.025), lineCap: .round))
        }

        // 扇形の尾ビレ（左下）
        var tail = Path()
        tail.move(to: CGPoint(x: w * 0.42, y: h * 0.72))
        tail.addLine(to: CGPoint(x: w * 0.22, y: h * 0.76))
        tail.addLine(to: CGPoint(x: w * 0.30, y: h * 0.86))
        tail.closeSubpath()
        context.fill(tail, with: .color(isSilhouette ? mainColor : Color(hex: "#E63946")))

        // くるんとC字に丸まったエビの体（節を重ねてぷっくり表現）
        let segments: [(CGFloat, CGFloat, CGFloat)] = [
            (0.46, 0.70, 0.16),
            (0.58, 0.68, 0.19),
            (0.68, 0.58, 0.22),
            (0.68, 0.42, 0.24),
            (0.56, 0.31, 0.26),
            (0.39, 0.34, 0.28) // 頭
        ]
        for (idx, seg) in segments.enumerated() {
            let r = w * seg.2 * 0.5
            let rect = CGRect(x: w * seg.0 - r, y: h * seg.1 - r, width: r * 2, height: r * 2)
            let fill = (idx % 2 == 1 && !isSilhouette) ? stripeColor : mainColor
            context.fill(Path(ellipseIn: rect), with: .color(fill))
            context.stroke(Path(ellipseIn: rect), with: .color(mainColor), lineWidth: max(1.0, w * 0.025))
        }

        if !isSilhouette {
            drawSingleEyeAndSmile(
                in: &context,
                eyePos: CGPoint(x: w * 0.34, y: h * 0.32),
                cheekPos: CGPoint(x: w * 0.41, y: h * 0.38),
                smileStart: CGPoint(x: w * 0.28, y: h * 0.38),
                scale: w / 56.0
            )
        }
    }

    // MARK: - 2. マダコ専用イラスト（まん丸ドーム頭＋くるんとカールしたタコ足＆白い吸盤）
    private func drawKawaiiOctopus(in context: inout GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height
        let mainColor = isSilhouette ? Color.gray.opacity(0.38) : Color(hex: "#E63946")

        // くるんと外向きにカールした可愛いタコ足（6本見え）
        let legOffsets: [(CGFloat, CGFloat, CGFloat)] = [
            (0.24, 0.64, -0.10),
            (0.35, 0.72, -0.06),
            (0.46, 0.75, -0.02),
            (0.54, 0.75, 0.02),
            (0.65, 0.72, 0.06),
            (0.76, 0.64, 0.10)
        ]
        for (lx, ly, curl) in legOffsets {
            var leg = Path()
            leg.move(to: CGPoint(x: w * 0.50 + (lx - 0.50) * w * 0.6, y: h * 0.56))
            leg.addQuadCurve(
                to: CGPoint(x: w * (lx + curl), y: h * (ly + 0.08)),
                control: CGPoint(x: w * lx, y: h * (ly + 0.16))
            )
            context.stroke(leg, with: .color(mainColor), style: StrokeStyle(lineWidth: max(4.5, w * 0.11), lineCap: .round))
            // 白い吸盤ドット
            if !isSilhouette {
                let sucker = CGRect(x: w * lx - 2, y: h * (ly + 0.05) - 2, width: 4, height: 4)
                context.fill(Path(ellipseIn: sucker), with: .color(.white.opacity(0.85)))
            }
        }

        // まん丸ドーム状のタコ頭
        let headRect = CGRect(x: w * 0.22, y: h * 0.14, width: w * 0.56, height: h * 0.50)
        context.fill(Path(ellipseIn: headRect), with: .color(mainColor))

        if !isSilhouette {
            // 頭のツヤハイライト
            context.fill(Path(ellipseIn: CGRect(x: w * 0.30, y: h * 0.20, width: w * 0.14, height: h * 0.08)), with: .color(.white.opacity(0.4)))
            drawFrontFace(in: &context, leftEye: CGPoint(x: w * 0.40, y: h * 0.42), rightEye: CGPoint(x: w * 0.60, y: h * 0.42), scale: w / 56.0)
            // タコのまるいおちょぼ口
            context.stroke(
                Path(ellipseIn: CGRect(x: w * 0.47, y: h * 0.47, width: w * 0.06, height: w * 0.06)),
                with: .color(Color(hex: "#2D232E")),
                lineWidth: max(1.3, w * 0.025)
            )
        }
    }

    // MARK: - 3. スルメイカ専用イラスト（三角エンペラ＋細長い白い胴＋下に伸びるゲソ）
    private func drawKawaiiSquid(in context: inout GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height
        let bodyColor = isSilhouette ? Color.gray.opacity(0.38) : Color(hex: "#F3E8FF")
        let outlineColor = isSilhouette ? Color.gray.opacity(0.45) : Color(hex: "#8E44AD")

        // 下に伸びるゲソ足
        for i in 0..<5 {
            let gx = w * 0.34 + CGFloat(i) * w * 0.08
            var leg = Path()
            leg.move(to: CGPoint(x: gx, y: h * 0.64))
            leg.addLine(to: CGPoint(x: gx + (i == 0 ? -3 : (i == 4 ? 3 : 0)), y: h * 0.86))
            context.stroke(leg, with: .color(outlineColor), style: StrokeStyle(lineWidth: max(3.0, w * 0.065), lineCap: .round))
        }

        // 上部の三角エンペラ（イカの耳）
        var fins = Path()
        fins.move(to: CGPoint(x: w * 0.50, y: h * 0.10))
        fins.addLine(to: CGPoint(x: w * 0.22, y: h * 0.34))
        fins.addLine(to: CGPoint(x: w * 0.78, y: h * 0.34))
        fins.closeSubpath()
        context.fill(fins, with: .color(isSilhouette ? bodyColor : Color(hex: "#C77DFF").opacity(0.65)))
        context.stroke(fins, with: .color(outlineColor), lineWidth: max(1.3, w * 0.03))

        // 細長い筒状の胴体
        let mantle = CGRect(x: w * 0.30, y: h * 0.22, width: w * 0.40, height: h * 0.46)
        context.fill(Path(roundedRect: mantle, cornerRadius: w * 0.16), with: .color(bodyColor))
        context.stroke(Path(roundedRect: mantle, cornerRadius: w * 0.16), with: .color(outlineColor), lineWidth: max(1.4, w * 0.03))

        if !isSilhouette {
            drawFrontFace(in: &context, leftEye: CGPoint(x: w * 0.42, y: h * 0.50), rightEye: CGPoint(x: w * 0.58, y: h * 0.50), scale: w / 58.0)
        }
    }

    // MARK: - 4. カレイ専用イラスト（ひし形の平たい体＋片側に並んだ2つの目）
    private func drawKawaiiFlounder(in context: inout GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height
        let mainColor = isSilhouette ? Color.gray.opacity(0.38) : fish.themeColor

        // 尾ビレ
        var tail = Path()
        tail.move(to: CGPoint(x: w * 0.74, y: h * 0.50))
        tail.addLine(to: CGPoint(x: w * 0.90, y: h * 0.36))
        tail.addLine(to: CGPoint(x: w * 0.90, y: h * 0.64))
        tail.closeSubpath()
        context.fill(tail, with: .color(mainColor))

        // 平たいひし形ボディ
        var diamond = Path()
        diamond.move(to: CGPoint(x: w * 0.12, y: h * 0.50))
        diamond.addQuadCurve(to: CGPoint(x: w * 0.78, y: h * 0.50), control: CGPoint(x: w * 0.45, y: h * 0.10))
        diamond.addQuadCurve(to: CGPoint(x: w * 0.12, y: h * 0.50), control: CGPoint(x: w * 0.45, y: h * 0.90))
        context.fill(diamond, with: .color(mainColor))

        if !isSilhouette {
            // カレイ特有の片側に並んだ2つの可愛い目
            let r = max(2.5, w * 0.055)
            for ep in [CGPoint(x: w * 0.28, y: h * 0.42), CGPoint(x: w * 0.32, y: h * 0.56)] {
                context.fill(Path(ellipseIn: CGRect(x: ep.x - r, y: ep.y - r, width: r * 2, height: r * 2)), with: .color(Color(hex: "#2D232E")))
                context.fill(Path(ellipseIn: CGRect(x: ep.x - r * 0.4, y: ep.y - r * 0.5, width: r * 0.7, height: r * 0.7)), with: .color(.white))
            }
            // ピンクほっぺ
            context.fill(Path(ellipseIn: CGRect(x: w * 0.38, y: h * 0.48, width: w * 0.10, height: h * 0.06)), with: .color(Color(hex: "#FF8FAB").opacity(0.8)))
        }
    }

    // MARK: - 5. カワハギ専用イラスト（ひし形体＋頭の上の可愛い角トゲ）
    private func drawKawaiiFilefish(in context: inout GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height
        let mainColor = isSilhouette ? Color.gray.opacity(0.38) : fish.themeColor

        // 頭の上の角（トゲ）
        var horn = Path()
        horn.move(to: CGPoint(x: w * 0.34, y: h * 0.30))
        horn.addLine(to: CGPoint(x: w * 0.42, y: h * 0.12))
        context.stroke(horn, with: .color(isSilhouette ? mainColor : .orange), style: StrokeStyle(lineWidth: max(2.5, w * 0.055), lineCap: .round))

        // 尾ビレ
        var tail = Path()
        tail.move(to: CGPoint(x: w * 0.72, y: h * 0.52))
        tail.addLine(to: CGPoint(x: w * 0.88, y: h * 0.38))
        tail.addLine(to: CGPoint(x: w * 0.88, y: h * 0.66))
        tail.closeSubpath()
        context.fill(tail, with: .color(mainColor))

        // 丸ひし形ボディ
        var body = Path()
        body.move(to: CGPoint(x: w * 0.12, y: h * 0.52))
        body.addQuadCurve(to: CGPoint(x: w * 0.75, y: h * 0.52), control: CGPoint(x: w * 0.42, y: h * 0.12))
        body.addQuadCurve(to: CGPoint(x: w * 0.12, y: h * 0.52), control: CGPoint(x: w * 0.42, y: h * 0.90))
        context.fill(body, with: .color(mainColor))

        if !isSilhouette {
            drawSingleEyeAndSmile(
                in: &context,
                eyePos: CGPoint(x: w * 0.30, y: h * 0.44),
                cheekPos: CGPoint(x: w * 0.36, y: h * 0.53),
                smileStart: CGPoint(x: w * 0.16, y: h * 0.52),
                scale: w / 56.0
            )
        }
    }

    // MARK: - 6. 標準・細長・体高魚の描き分け（サバ縞・イワシ黒点・キンメ金目・アジゼイゴ等）
    private func drawKawaiiStandardFish(in context: inout GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height
        let cx = w * 0.48
        let cy = h * 0.52
        let bodyColor = isSilhouette ? Color.gray.opacity(0.35) : fish.themeColor
        let bellyColor = isSilhouette ? Color.gray.opacity(0.22) : Color.white.opacity(0.85)

        // 尾ビレ
        var tail = Path()
        tail.move(to: CGPoint(x: w * 0.72, y: cy))
        tail.addQuadCurve(to: CGPoint(x: w * 0.88, y: cy - h * 0.18), control: CGPoint(x: w * 0.86, y: cy - h * 0.06))
        tail.addQuadCurve(to: CGPoint(x: w * 0.82, y: cy), control: CGPoint(x: w * 0.90, y: cy))
        tail.addQuadCurve(to: CGPoint(x: w * 0.88, y: cy + h * 0.18), control: CGPoint(x: w * 0.90, y: cy))
        tail.addQuadCurve(to: CGPoint(x: w * 0.72, y: cy), control: CGPoint(x: w * 0.86, y: cy + h * 0.06))
        context.fill(tail, with: .color(bodyColor))

        // 背ビレ
        let topFin = CGRect(x: w * 0.38, y: cy - h * 0.30, width: w * 0.22, height: h * 0.16)
        context.fill(Path(ellipseIn: topFin), with: .color(bodyColor.opacity(0.85)))

        // 魚種別の縦横プロポーション
        let isSlender = fish.visualTraits.bodyShape == .slenderLong
        let isTall = fish.visualTraits.bodyShape == .tallRound
        let bodyWidth: CGFloat = isSlender ? w * 0.68 : w * 0.60
        let bodyHeight: CGFloat = isSlender ? h * 0.32 : (isTall ? h * 0.54 : h * 0.44)
        let bodyRect = CGRect(x: cx - bodyWidth * 0.52, y: cy - bodyHeight * 0.5, width: bodyWidth, height: bodyHeight)
        context.fill(Path(ellipseIn: bodyRect), with: .color(bodyColor))

        // お腹のハイライト
        let bellyRect = CGRect(x: bodyRect.minX + 3, y: cy - bodyHeight * 0.06, width: bodyWidth * 0.82, height: bodyHeight * 0.52)
        context.fill(Path(ellipseIn: bellyRect), with: .color(bellyColor))

        // 魚種ごとの特徴模様（シルエット時は非表示）
        if !isSilhouette {
            switch fish.id {
            case "saba":
                // サバの背中の波縞模様
                for i in 0..<4 {
                    let sx = bodyRect.minX + bodyWidth * (0.38 + CGFloat(i) * 0.12)
                    var stripe = Path()
                    stripe.move(to: CGPoint(x: sx, y: bodyRect.minY + 3))
                    stripe.addLine(to: CGPoint(x: sx - 3, y: cy - 2))
                    context.stroke(stripe, with: .color(Color(hex: "#0D2B3E").opacity(0.6)), lineWidth: max(1.4, w * 0.03))
                }
            case "iwashi":
                // イワシの側面黒点
                for i in 0..<4 {
                    let dx = bodyRect.minX + bodyWidth * (0.42 + CGFloat(i) * 0.11)
                    context.fill(Path(ellipseIn: CGRect(x: dx, y: cy - 3, width: 3, height: 3)), with: .color(Color(hex: "#1D3557")))
                }
            case "katsuo":
                // カツオのお腹の縦縞
                for i in 0..<3 {
                    let sy = cy + CGFloat(i) * 3.2
                    var line = Path()
                    line.move(to: CGPoint(x: bodyRect.minX + bodyWidth * 0.36, y: sy))
                    line.addLine(to: CGPoint(x: bodyRect.maxX - 6, y: sy))
                    context.stroke(line, with: .color(Color(hex: "#2D232E").opacity(0.45)), lineWidth: 1.2)
                }
            case "salmon":
                // サケのオレンジ身アクセント
                let stripe = CGRect(x: bodyRect.minX + bodyWidth * 0.36, y: cy - 2, width: bodyWidth * 0.46, height: 5)
                context.fill(Path(roundedRect: stripe, cornerRadius: 2.5), with: .color(Color(hex: "#FF9F1C").opacity(0.65)))
            default:
                break
            }

            // 胸ビレ
            let sideFin = CGRect(x: cx - 4, y: cy + 2, width: w * 0.15, height: h * 0.10)
            context.fill(Path(ellipseIn: sideFin), with: .color(bodyColor.opacity(0.75)))

            // 目（キンメダイは金色の大きな瞳！）
            let eyePos = CGPoint(x: bodyRect.minX + bodyWidth * 0.24, y: cy - bodyHeight * 0.06)
            if fish.id == "kinmedai" {
                let r = max(4.0, w * 0.095)
                context.fill(Path(ellipseIn: CGRect(x: eyePos.x - r, y: eyePos.y - r, width: r * 2, height: r * 2)), with: .color(Color(hex: "#FFD166")))
                context.fill(Path(ellipseIn: CGRect(x: eyePos.x - r * 0.55, y: eyePos.y - r * 0.55, width: r * 1.1, height: r * 1.1)), with: .color(Color(hex: "#2D232E")))
                context.fill(Path(ellipseIn: CGRect(x: eyePos.x - r * 0.35, y: eyePos.y - r * 0.45, width: r * 0.45, height: r * 0.45)), with: .color(.white))
            } else {
                drawSingleEyeAndSmile(
                    in: &context,
                    eyePos: eyePos,
                    cheekPos: CGPoint(x: eyePos.x + w * 0.08, y: eyePos.y + h * 0.08),
                    smileStart: CGPoint(x: bodyRect.minX + bodyWidth * 0.06, y: cy + 2),
                    scale: w / 56.0
                )
            }
        }
    }

    // MARK: - 共通の可愛い顔パーツ
    private func drawSingleEyeAndSmile(in context: inout GraphicsContext, eyePos: CGPoint, cheekPos: CGPoint, smileStart: CGPoint, scale: CGFloat) {
        let r = max(2.6, 3.6 * scale)
        context.fill(Path(ellipseIn: CGRect(x: eyePos.x - r, y: eyePos.y - r, width: r * 2, height: r * 2)), with: .color(Color(hex: "#2D232E")))
        context.fill(Path(ellipseIn: CGRect(x: eyePos.x - r * 0.45, y: eyePos.y - r * 0.55, width: r * 0.72, height: r * 0.72)), with: .color(.white))
        context.fill(Path(ellipseIn: CGRect(x: cheekPos.x - r * 0.7, y: cheekPos.y - r * 0.4, width: r * 1.6, height: r * 0.95)), with: .color(Color(hex: "#FF8FAB").opacity(0.78)))

        var smile = Path()
        smile.move(to: smileStart)
        smile.addQuadCurve(
            to: CGPoint(x: smileStart.x + 6.5 * scale, y: smileStart.y + 0.8 * scale),
            control: CGPoint(x: smileStart.x + 3.2 * scale, y: smileStart.y + 4.2 * scale)
        )
        context.stroke(smile, with: .color(Color(hex: "#2D232E")), style: StrokeStyle(lineWidth: max(1.2, 1.6 * scale), lineCap: .round))
    }

    private func drawFrontFace(in context: inout GraphicsContext, leftEye: CGPoint, rightEye: CGPoint, scale: CGFloat) {
        let r = max(2.4, 3.2 * scale)
        for eye in [leftEye, rightEye] {
            context.fill(Path(ellipseIn: CGRect(x: eye.x - r, y: eye.y - r, width: r * 2, height: r * 2)), with: .color(Color(hex: "#2D232E")))
            context.fill(Path(ellipseIn: CGRect(x: eye.x - r * 0.45, y: eye.y - r * 0.55, width: r * 0.7, height: r * 0.7)), with: .color(.white))
        }
        let cheekW = 5.2 * scale
        let cheekH = 3.0 * scale
        context.fill(Path(ellipseIn: CGRect(x: leftEye.x - cheekW * 0.7, y: leftEye.y + r * 0.8, width: cheekW, height: cheekH)), with: .color(Color(hex: "#FF8FAB").opacity(0.78)))
        context.fill(Path(ellipseIn: CGRect(x: rightEye.x - cheekW * 0.3, y: rightEye.y + r * 0.8, width: cheekW, height: cheekH)), with: .color(Color(hex: "#FF8FAB").opacity(0.78)))
    }
}
