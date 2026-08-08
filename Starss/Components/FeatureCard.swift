import SwiftUI

struct FeatureCard: View {
    let destination: AppDestination

    var body: some View {
        NavigationLink(value: AppRoute.destination(destination)) {
            HStack(spacing: 16) {
                Image(systemName: destination.systemImage)
                    .font(.title2)
                    .foregroundStyle(StarssTheme.tint)
                    .frame(width: 44, height: 44)
                    .background(StarssTheme.tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 14))

                VStack(alignment: .leading, spacing: 4) {
                    Text(destination.title)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    Text(destination.subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)
                }

                Spacer(minLength: 8)

                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.tertiary)
            }
            .padding(16)
            .background(StarssTheme.cardBackground, in: RoundedRectangle(cornerRadius: StarssTheme.cornerRadius))
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("feature.\(destination.rawValue)")
    }
}
