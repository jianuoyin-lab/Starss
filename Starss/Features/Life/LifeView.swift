import SwiftUI

struct LifeView: View {
    private let destinations: [AppDestination] = [
        .finance,
        .items,
        .goals,
        .memories,
        .travel
    ]

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 14) {
                ForEach(destinations) { destination in
                    FeatureCard(destination: destination)
                }
            }
            .padding(.horizontal, StarssTheme.horizontalPadding)
            .padding(.vertical, 16)
        }
        .background(StarssTheme.pageBackground)
        .navigationTitle("Life")
    }
}

#Preview {
    NavigationStack { LifeView() }
}
