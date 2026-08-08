import SwiftUI

@MainActor
struct AppShellView: View {
    @State private var selectedTab: AppTab = .home
    @State private var homeRouter = RouterPath()
    @State private var lifeRouter = RouterPath()
    @State private var toolsRouter = RouterPath()
    @State private var settingsRouter = RouterPath()

    var body: some View {
        TabView(selection: $selectedTab) {
            TabNavigationRoot(router: homeRouter) {
                HomeView()
            }
            .tabItem { AppTab.home.label }
            .tag(AppTab.home)

            TabNavigationRoot(router: lifeRouter) {
                LifeView()
            }
            .tabItem { AppTab.life.label }
            .tag(AppTab.life)

            TabNavigationRoot(router: toolsRouter) {
                ToolsView()
            }
            .tabItem { AppTab.tools.label }
            .tag(AppTab.tools)

            TabNavigationRoot(router: settingsRouter) {
                SettingsView()
            }
            .tabItem { AppTab.settings.label }
            .tag(AppTab.settings)
        }
        .accessibilityIdentifier("starss.app.tabs")
    }
}

#Preview {
    AppShellView()
}
