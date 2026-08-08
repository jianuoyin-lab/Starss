import SwiftUI

@main
struct StarssApp: App {
    var body: some Scene {
        WindowGroup {
            AppShellView()
                .tint(StarssTheme.tint)
        }
    }
}
