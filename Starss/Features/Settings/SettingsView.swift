import SwiftUI

struct SettingsView: View {
    var body: some View {
        List {
            Section("Foundation") {
                Label("Local-first", systemImage: "iphone")
                Label("No account or server", systemImage: "lock.shield")
                Label("No third-party dependencies", systemImage: "shippingbox")
            }

            Section("About") {
                LabeledContent("Product", value: "Starss")
                LabeledContent("Foundation", value: "1.0")
            }
        }
        .navigationTitle("Settings")
    }
}

#Preview {
    NavigationStack { SettingsView() }
}
