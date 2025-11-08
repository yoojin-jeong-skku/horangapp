import SwiftUI

struct WelcomeSplashView: View {
    @State private var hasAppeared = false
    @State private var bounce = false

    var body: some View {
        VStack(spacing: 16) {
            Image("HorangCat")
                .resizable()
                .scaledToFill()
                .frame(width: 240, height: 240)
                .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
                .shadow(color: .black.opacity(0.25), radius: 18, x: 0, y: 12)

            Text("welcome to horang world")
                .font(.custom("Marker Felt", size: 32))
                .foregroundStyle(Color(red: 92 / 255, green: 64 / 255, blue: 38 / 255))
                .shadow(color: .black.opacity(0.2), radius: 1)
        }
        .padding(32)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 36, style: .continuous))
        .scaleEffect(hasAppeared ? (bounce ? 1.04 : 0.96) : 0.8)
        .opacity(hasAppeared ? 1 : 0)
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.65)) {
                hasAppeared = true
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                bounce = true
            }
        }
        .animation(.spring(response: 1.2, dampingFraction: 0.35).repeatForever(autoreverses: true), value: bounce)
    }
}

#Preview {
    ZStack {
        Color.orange.opacity(0.2).ignoresSafeArea()
        WelcomeSplashView()
    }
}
