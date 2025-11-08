import Foundation

/// Temporary local service that feeds the UI with sample data.
struct FeatureService {
    func loadFeatures() -> [Feature] {
        [
            Feature(title: "Plan", subtitle: "Organize goals and milestones", systemImageName: "calendar"),
            Feature(title: "Track", subtitle: "Monitor progress with quick stats", systemImageName: "chart.bar"),
            Feature(title: "Share", subtitle: "Invite teammates and sync", systemImageName: "person.2")
        ]
    }
}
