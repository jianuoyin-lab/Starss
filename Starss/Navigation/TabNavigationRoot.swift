import SwiftUI

@MainActor
struct TabNavigationRoot<Content: View>: View {
    @Bindable var router: RouterPath
    private let content: Content

    init(router: RouterPath, @ViewBuilder content: () -> Content) {
        self.router = router
        self.content = content()
    }

    var body: some View {
        NavigationStack(path: $router.path) {
            content
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .destination(let destination):
                        DestinationPlaceholderView(destination: destination)
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        StarssAIOrb()
                    }
                }
        }
        .environment(router)
    }
}
