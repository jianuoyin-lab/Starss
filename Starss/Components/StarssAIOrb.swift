import SwiftUI

struct StarssAIOrb: View {
    @State private var isPresented = false

    var body: some View {
        Button {
            isPresented = true
        } label: {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [.indigo, .purple, .cyan.opacity(0.8)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                Circle()
                    .stroke(.white.opacity(0.65), lineWidth: 1)
                Image(systemName: "sparkles")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.white)
            }
            .frame(width: 34, height: 34)
            .shadow(color: .indigo.opacity(0.25), radius: 8, y: 3)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Starss AI")
        .accessibilityHint("Opens the contextual AI foundation")
        .accessibilityIdentifier("starss.ai.orb")
        .sheet(isPresented: $isPresented) {
            StarssAIFoundationSheet()
        }
    }
}

private struct StarssAIFoundationSheet: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ContentUnavailableView {
                Label("Starss AI", systemImage: "sparkles")
            } description: {
                Text("The shared entry point is ready. Context, providers, privacy rules, and AI actions are intentionally not implemented yet.")
            }
            .navigationTitle("Starss AI")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium])
    }
}
