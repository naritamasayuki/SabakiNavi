import SwiftUI

/// 起動時に「家族みんなでお魚を捌くイラスト」とアプリ名を表示するスプラッシュ画面
struct SplashScreenView: View {
    var onFinished: () -> Void

    @State private var opacity: Double = 0.0
    @State private var scale: CGFloat = 0.94

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: "#FFFDF5"), Color(hex: "#E6F7FF"), Color(hex: "#E8FAF0")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 22) {
                Spacer()

                Image("SplashFamilyIllustration")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 300, maxHeight: 340)
                    .clipShape(RoundedRectangle(cornerRadius: 28))
                    .shadow(color: Color(hex: "#0E5B87").opacity(0.16), radius: 14, y: 6)
                    .scaleEffect(scale)

                VStack(spacing: 8) {
                    Text(L10n.string("home.title"))
                        .font(.largeTitle.bold())
                        .foregroundStyle(Color(hex: "#0E5B87"))

                    Text(L10n.string("home.subtitle"))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 28)
                }

                Spacer()
            }
            .opacity(opacity)
        }
        .contentShape(Rectangle())
        .onTapGesture {
            onFinished()
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.55)) {
                opacity = 1.0
                scale = 1.0
            }
            Task { @MainActor in
                try? await Task.sleep(nanoseconds: 2_100_000_000)
                withAnimation(.easeInOut(duration: 0.35)) {
                    onFinished()
                }
            }
        }
    }
}
