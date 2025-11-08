import Foundation

final class AppState: ObservableObject {
    @Published var welcomeMessage: String = "Welcome to Horang App"
    @Published var features: [Feature] = FeatureService().loadFeatures()
}
