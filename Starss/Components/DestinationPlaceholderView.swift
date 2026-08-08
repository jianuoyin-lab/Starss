import SwiftUI

struct DestinationPlaceholderView: View {
    let destination: AppDestination

    var body: some View {
        ContentUnavailableView {
            Label(destination.title, systemImage: destination.systemImage)
        } description: {
            Text("The navigation foundation is ready. Product behavior will be implemented only after its specification is approved in BOOK.md.")
        }
        .navigationTitle(destination.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
