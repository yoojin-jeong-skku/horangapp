import SwiftUI

struct FeatureRow: View {
    let feature: Feature

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: feature.systemImageName)
                .frame(width: 32, height: 32)
                .background(Theme.gradient)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 2) {
                Text(feature.title)
                    .font(.headline)
                Text(feature.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    FeatureRow(feature: Feature(title: "Preview", subtitle: "Check layout quickly", systemImageName: "wand.and.stars"))
}
