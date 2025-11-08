import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var showWelcome = true

    var body: some View {
        ZStack {
            NavigationStack {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Horang App")
                        .font(.largeTitle).bold()

                    Text("A lightweight SwiftUI starter to accelerate feature prototyping.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    TextField("Search features", text: $viewModel.searchText)
                        .textFieldStyle(.roundedBorder)

                    List(viewModel.features) { feature in
                        FeatureRow(feature: feature)
                    }
                    .listStyle(.plain)
                }
                .padding()
                .navigationTitle("Home")
            }
            .blur(radius: showWelcome ? 8 : 0)
            .animation(.easeOut(duration: 0.4), value: showWelcome)

            if showWelcome {
                Color.black.opacity(0.25)
                    .ignoresSafeArea()
                    .transition(.opacity)

                WelcomeSplashView()
                    .transition(.scale.combined(with: .opacity))
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.8) {
                            withAnimation(.spring(response: 0.8, dampingFraction: 0.8)) {
                                showWelcome = false
                            }
                        }
                    }
            }
        }
    }
}

#Preview {
    ContentView()
}
