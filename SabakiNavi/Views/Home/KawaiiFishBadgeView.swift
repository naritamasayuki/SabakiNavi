import SwiftUI

/// 子ども向けの可愛いお魚キャラクターイラスト（魚種ごとの色・形に対応）
struct KawaiiFishBadgeView: View {
    let fish: FishSpecies
    var size: CGFloat = 52
    var isSilhouette: Bool = false

    var body: some View {
        ZStack {
            // パステル背景
            Circle()
                .fill(
                    isSilhouette
                        ? LinearGradient(colors: [Color(.systemGray5), Color(.systemGray6)], startPoint: .topLeading, endPoint: .bottomTrailing)
                        : LinearGradient(
                            colors: [fish.themeColor.opacity(0.22), Color(hex: "#D8F3DC").opacity(0.45)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                )

            Canvas { context, s in
                let w = s.width
                let h = s.height
                let cx = w * 0.48
                let cy = h * 0.52
                let bodyColor = isSilhouette ? Color.gray.opacity(0.35) : fish.themeColor
                let bellyColor = isSilhouette ? Color.gray.opacity(0.22) : Color.white.opacity(0.85)

                if fish.visualTraits.bodyShape == .squidTube {
                    // 可愛いイカ・タコキャラ
                    let headRect = CGRect(x: w * 0.24, y: h * 0.16, width: w * 0.52, height: h * 0.48)
                    context.fill(Path(ellipseIn: headRect), with: .color(bodyColor))
                    // ぷっくり足
                    for i in 0..<4 {
                        let lx = w * 0.30 + CGFloat(i) * w * 0.13
                        let leg = CGRect(x: lx - 4, y: h * 0.56, width: 8, height: h * 0.24)
                        context.fill(Path(roundedRect: leg, cornerRadius: 4), with: .color(bodyColor))
                    }
                    if !isSilhouette {
                        drawKawaiiFace(in: &context, leftEye: CGPoint(x: w * 0.40, y: h * 0.40), rightEye: CGPoint(x: w * 0.60, y: h * 0.40), scale: w / 56.0)
                    }
                    return
                }

                // ぷっくり丸い尾ビレ
                var tail = Path()
                tail.move(to: CGPoint(x: w * 0.72, y: cy))
                tail.addQuadCurve(to: CGPoint(x: w * 0.88, y: cy - h * 0.18), control: CGPoint(x: w * 0.86, y: cy - h * 0.06))
                tail.addQuadCurve(to: CGPoint(x: w * 0.82, y: cy), control: CGPoint(x: w * 0.90, y: cy))
                tail.addQuadCurve(to: CGPoint(x: w * 0.88, y: cy + h * 0.18), control: CGPoint(x: w * 0.90, y: cy))
                tail.addQuadCurve(to: CGPoint(x: w * 0.72, y: cy), control: CGPoint(x: w * 0.86, y: cy + h * 0.06))
                context.fill(tail, with: .color(bodyColor))

                // 背ビレ（丸み）
                let topFin = CGRect(x: w * 0.38, y: cy - h * 0.30, width: w * 0.22, height: h * 0.16)
                context.fill(Path(ellipseIn: topFin), with: .color(bodyColor.opacity(0.85)))

                // 体型に応じたぷっくりボディ
                let bodyWidth: CGFloat = (fish.visualTraits.bodyShape == .slenderLong) ? w * 0.66 : w * 0.60
                let bodyHeight: CGFloat = (fish.visualTraits.bodyShape == .tallRound || fish.visualTraits.bodyShape == .flatDiamond) ? h * 0.52 : h * 0.44
                let bodyRect = CGRect(x: cx - bodyWidth * 0.52, y: cy - bodyHeight * 0.5, width: bodyWidth, height: bodyHeight)
                context.fill(Path(ellipseIn: bodyRect), with: .color(bodyColor))

                // 白い可愛いお腹ハイライト
                let bellyRect = CGRect(x: bodyRect.minX + 3, y: cy - bodyHeight * 0.12, width: bodyWidth * 0.82, height: bodyHeight * 0.56)
                context.fill(Path(ellipseIn: bellyRect), with: .color(bellyColor))

                // 胸ビレ
                let sideFin = CGRect(x: cx - 4, y: cy + 2, width: w * 0.16, height: h * 0.11)
                context.fill(Path(ellipseIn: sideFin), with: .color(bodyColor.opacity(0.75)))

                if !isSilhouette {
                    // キラキラ目＆ピンクほっぺ＆にっこり口
                    let eyePos = CGPoint(x: bodyRect.minX + bodyWidth * 0.25, y: cy - bodyHeight * 0.06)
                    let r = max(2.8, w * 0.068)
                    context.fill(Path(ellipseIn: CGRect(x: eyePos.x - r, y: eyePos.y - r, width: r * 2, height: r * 2)), with: .color(Color(hex: "#2D232E")))
                    // 目のハイライト
                    context.fill(Path(ellipseIn: CGRect(x: eyePos.x - r * 0.5, y: eyePos.y - r * 0.6, width: r * 0.7, height: r * 0.7)), with: .color(.white))
                    // ピンクのほっぺ
                    context.fill(
                        Path(ellipseIn: CGRect(x: eyePos.x + r * 0.5, y: eyePos.y + r * 0.6, width: r * 1.6, height: r * 0.95)),
                        with: .color(Color(hex: "#FF8FAB").opacity(0.75))
                    )
                    // にっこり口
                    var smile = Path()
                    smile.move(to: CGPoint(x: bodyRect.minX + bodyWidth * 0.06, y: cy + 2))
                    smile.addQuadCurve(
                        to: CGPoint(x: bodyRect.minX + bodyWidth * 0.18, y: cy + 3),
                        control: CGPoint(x: bodyRect.minX + bodyWidth * 0.12, y: cy + 7)
                    )
                    context.stroke(smile, with: .color(Color(hex: "#2D232E")), style: StrokeStyle(lineWidth: max(1.2, w * 0.03), lineCap: .round))
                }
            }
        }
        .frame(width: size, height: size)
    }

    private func drawKawaiiFace(in context: inout GraphicsContext, leftEye: CGPoint, rightEye: CGPoint, scale: CGFloat) {
        let r = 3.2 * scale
        for eye in [leftEye, rightEye] {
            context.fill(Path(ellipseIn: CGRect(x: eye.x - r, y: eye.y - r, width: r * 2, height: r * 2)), with: .color(Color(hex: "#2D232E")))
            context.fill(Path(ellipseIn: CGRect(x: eye.x - r * 0.45, y: eye.y - r * 0.55, width: r * 0.7, height: r * 0.7)), with: .color(.white))
        }
        // ピンクほっぺ
        let cheekW = 5.5 * scale
        let cheekH = 3.2 * scale
        context.fill(Path(ellipseIn: CGRect(x: leftEye.x - cheekW * 0.7, y: leftEye.y + r * 0.8, width: cheekW, height: cheekH)), with: .color(Color(hex: "#FF8FAB").opacity(0.75)))
        context.fill(Path(ellipseIn: CGRect(x: rightEye.x - cheekW * 0.3, y: rightEye.y + r * 0.8, width: cheekW, height: cheekH)), with: .color(Color(hex: "#FF8FAB").opacity(0.75)))
    }
}
