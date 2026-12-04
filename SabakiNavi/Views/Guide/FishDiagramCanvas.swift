import SwiftUI

/// 魚のシルエット上に切り込みライン・包丁角度・動きを5秒ループで描画するインタラクティブ図解キャンバス
struct FishDiagramCanvas: View {
    let animationType: DiagramAnimationType
    let toolMode: ToolMode
    let knifeGuide: KnifeGuideSpec
    let fishColor: Color
    /// 0.0 〜 1.0 のループ進捗
    let progress: Double
    /// 左利きモード（図解と切り込み方向を左右反転）
    var isLeftHanded: Bool = false

    var body: some View {
        ZStack {
            // まな板風の清潔な背景
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        colors: [Color(hex: "#F4F8FB"), Color(hex: "#E6F0F7")],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )

            GeometryReader { geo in
                let size = geo.size
                ZStack {
                    // 魚体シルエットと部位
                    Canvas { context, canvasSize in
                        drawFishSilhouette(in: &context, size: canvasSize)
                        drawCutGuide(in: &context, size: canvasSize)
                    }

                    // アニメーションする道具アイコン（包丁 / ハサミ / 指）
                    movingToolIndicator(in: size)
                }
                .scaleEffect(x: isLeftHanded ? -1 : 1, y: 1)
            }
            .padding(16)

            // 左上: 包丁角度バッジ
            VStack {
                HStack {
                    Label(knifeGuide.angleLabel.text, systemImage: toolIconName)
                        .font(.caption.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(.ultraThinMaterial)
                        .foregroundStyle(Color(hex: "#0E5B87"))
                        .clipShape(Capsule())
                    Spacer()
                }
                Spacer()
                // 下部: 切り込みガイドテキスト
                Text(knifeGuide.cutInstruction.text)
                    .font(.caption.bold())
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.black.opacity(0.68))
                    .foregroundStyle(.white)
                    .clipShape(Capsule())
            }
            .padding(12)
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

    /// 魚のシルエットを描画（イカの場合は筒状シルエット）
    private func drawFishSilhouette(in context: inout GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height
        let midY = h * 0.50

        if animationType == .squidPull {
            // イカのシルエット（胴＋ヒレ＋足）
            var mantle = Path()
            mantle.move(to: CGPoint(x: w * 0.14, y: midY))
            mantle.addQuadCurve(to: CGPoint(x: w * 0.58, y: midY - h * 0.18), control: CGPoint(x: w * 0.30, y: midY - h * 0.24))
            mantle.addLine(to: CGPoint(x: w * 0.58, y: midY + h * 0.18))
            mantle.addQuadCurve(to: CGPoint(x: w * 0.14, y: midY), control: CGPoint(x: w * 0.30, y: midY + h * 0.24))
            context.fill(mantle, with: .color(fishColor.opacity(0.28)))
            context.stroke(mantle, with: .color(fishColor.opacity(0.75)), lineWidth: 2)

            // 引き抜かれる足（progress に応じて右へ移動）
            let offset = CGFloat(progress) * w * 0.16
            var tentacles = Path()
            for i in -2...2 {
                let y = midY + CGFloat(i) * h * 0.06
                tentacles.move(to: CGPoint(x: w * 0.56 + offset, y: y))
                tentacles.addLine(to: CGPoint(x: w * 0.78 + offset, y: y + CGFloat(i) * 4))
            }
            context.stroke(tentacles, with: .color(fishColor.opacity(0.85)), style: StrokeStyle(lineWidth: 3.5, lineCap: .round))
            return
        }

        // 一般的な魚のシルエット（左が頭、右が尾）
        var body = Path()
        body.move(to: CGPoint(x: w * 0.12, y: midY))
        body.addQuadCurve(to: CGPoint(x: w * 0.76, y: midY - h * 0.06), control: CGPoint(x: w * 0.42, y: midY - h * 0.36))
        // 尾ビレ
        body.addLine(to: CGPoint(x: w * 0.90, y: midY - h * 0.22))
        body.addLine(to: CGPoint(x: w * 0.85, y: midY))
        body.addLine(to: CGPoint(x: w * 0.90, y: midY + h * 0.22))
        body.addLine(to: CGPoint(x: w * 0.76, y: midY + h * 0.06))
        body.addQuadCurve(to: CGPoint(x: w * 0.12, y: midY), control: CGPoint(x: w * 0.42, y: midY + h * 0.36))

        context.fill(body, with: .color(fishColor.opacity(0.26)))
        context.stroke(body, with: .color(fishColor.opacity(0.8)), lineWidth: 2.2)

        // 目
        let eyeRect = CGRect(x: w * 0.19, y: midY - h * 0.06, width: 10, height: 10)
        context.fill(Path(ellipseIn: eyeRect), with: .color(Color(hex: "#1A2B3C")))

        // エラのライン
        var gill = Path()
        gill.move(to: CGPoint(x: w * 0.28, y: midY - h * 0.15))
        gill.addQuadCurve(to: CGPoint(x: w * 0.27, y: midY + h * 0.16), control: CGPoint(x: w * 0.33, y: midY))
        context.stroke(gill, with: .color(fishColor.opacity(0.65)), lineWidth: 1.8)

        // 中骨ガイド（うっすら表示）
        var spine = Path()
        spine.move(to: CGPoint(x: w * 0.29, y: midY))
        spine.addLine(to: CGPoint(x: w * 0.78, y: midY))
        context.stroke(spine, with: .color(Color.gray.opacity(0.35)), style: StrokeStyle(lineWidth: 1.5, dash: [4, 4]))
    }

    /// 工程ごとの切り込みガイド線（赤破線＋進行ハイライト）を描画
    private func drawCutGuide(in context: inout GraphicsContext, size: CGSize) {
        let (start, end) = cutVector(in: size)
        var dashedLine = Path()
        dashedLine.move(to: start)
        dashedLine.addLine(to: end)
        context.stroke(
            dashedLine,
            with: .color(Color.red.opacity(0.75)),
            style: StrokeStyle(lineWidth: 3, lineCap: .round, dash: [7, 5])
        )

        // 進捗に応じたアクティブハイライト線
        let current = CGPoint(
            x: start.x + (end.x - start.x) * CGFloat(progress),
            y: start.y + (end.y - start.y) * CGFloat(progress)
        )
        var activeLine = Path()
        activeLine.move(to: start)
        activeLine.addLine(to: current)
        context.stroke(
            activeLine,
            with: .color(Color.orange),
            style: StrokeStyle(lineWidth: 4.5, lineCap: .round)
        )
    }

    /// 工程に応じた切り込みラインの始点・終点
    private func cutVector(in size: CGSize) -> (CGPoint, CGPoint) {
        let w = size.width
        let h = size.height
        let midY = h * 0.50

        switch animationType {
        case .scaling:
            return (CGPoint(x: w * 0.74, y: midY - h * 0.08), CGPoint(x: w * 0.30, y: midY - h * 0.08))
        case .zeigoRemoval:
            return (CGPoint(x: w * 0.78, y: midY), CGPoint(x: w * 0.48, y: midY))
        case .headCut:
            return (CGPoint(x: w * 0.34, y: midY - h * 0.24), CGPoint(x: w * 0.26, y: midY + h * 0.24))
        case .gutting:
            return (CGPoint(x: w * 0.30, y: midY + h * 0.16), CGPoint(x: w * 0.58, y: midY + h * 0.18))
        case .threePieceFillet:
            return (CGPoint(x: w * 0.30, y: midY - h * 0.12), CGPoint(x: w * 0.76, y: midY - h * 0.02))
        case .backOpen:
            return (CGPoint(x: w * 0.30, y: midY - h * 0.18), CGPoint(x: w * 0.76, y: midY - h * 0.05))
        case .handOpen:
            return (CGPoint(x: w * 0.30, y: midY), CGPoint(x: w * 0.76, y: midY))
        case .skinning:
            return (CGPoint(x: w * 0.30, y: midY + h * 0.04), CGPoint(x: w * 0.76, y: midY + h * 0.04))
        case .trimming:
            return (CGPoint(x: w * 0.38, y: midY - h * 0.12), CGPoint(x: w * 0.58, y: midY + h * 0.14))
        case .squidPull:
            return (CGPoint(x: w * 0.52, y: midY), CGPoint(x: w * 0.76, y: midY))
        }
    }

    @ViewBuilder
    private func movingToolIndicator(in size: CGSize) -> some View {
        let (start, end) = cutVector(in: size)
        let x = start.x + (end.x - start.x) * CGFloat(progress)
        let y = start.y + (end.y - start.y) * CGFloat(progress)

        let icon: String = {
            if animationType == .handOpen || animationType == .squidPull {
                return "hand.point.right.fill"
            }
            if toolMode == .beginnerSantokuShears && knifeGuide.allowsKitchenShears {
                return "scissors"
            }
            return "arrow.forward.circle.fill"
        }()

        Image(systemName: icon)
            .font(.title2.bold())
            .foregroundStyle(.white)
            .padding(8)
            .background(Color.red)
            .clipShape(Circle())
            .shadow(radius: 3)
            .position(x: x, y: y)
    }
}
