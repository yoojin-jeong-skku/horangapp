import Foundation

struct Feature: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let subtitle: String
    let systemImageName: String
}
