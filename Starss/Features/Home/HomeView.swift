import SwiftUI

struct HomeView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("See today clearly.")
                    .font(.title2.weight(.semibold))
                    .accessibilityAddTraits(.isHeader)

                FeatureCard(destination: .calendar)
                FeatureCard(destination: .health)
            }
            .padding(.horizontal, StarssTheme.horizontalPadding)
            .padding(.vertical, 16)
        }
        .background(StarssTheme.pageBackground)
        .navigationTitle("Home")
    }
}

#Preview {
    NavigationStack { HomeView() }
}
