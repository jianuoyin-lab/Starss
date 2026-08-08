import SwiftUI

struct ToolsView: View {
    private let destinations: [AppDestination] = [.video, .files, .ocr]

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
        .navigationTitle("Tools")
    }
}

#Preview {
    NavigationStack { ToolsView() }
}
