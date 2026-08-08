import SwiftUI

enum AppTab: String, CaseIterable, Hashable, Identifiable {
    case home
    case life
    case tools
    case settings

    var id: String { rawValue }

    var title: LocalizedStringKey {
        switch self {
        case .home: "Home"
        case .life: "Life"
        case .tools: "Tools"
        case .settings: "Settings"
        }
    }

    var systemImage: String {
        switch self {
        case .home: "house"
        case .life: "heart.text.square"
        case .tools: "wrench.and.screwdriver"
        case .settings: "gearshape"
        }
    }

    @ViewBuilder
    var label: some View {
        Label(title, systemImage: systemImage)
    }
}
