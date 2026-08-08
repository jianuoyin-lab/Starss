import Observation
import SwiftUI

enum AppRoute: Hashable {
    case destination(AppDestination)
}

enum AppDestination: String, CaseIterable, Hashable, Identifiable {
    case calendar
    case health
    case finance
    case items
    case goals
    case memories
    case travel
    case video
    case files
    case ocr

    var id: String { rawValue }

    var title: String {
        switch self {
        case .calendar: "Calendar"
        case .health: "Health"
        case .finance: "Finance"
        case .items: "Items"
        case .goals: "Goals"
        case .memories: "Memories"
        case .travel: "Travel Tickets"
        case .video: "Video"
        case .files: "Files"
        case .ocr: "OCR"
        }
    }

    var subtitle: String {
        switch self {
        case .calendar: "Dates, schedules, anniversaries, and countdowns"
        case .health: "Sleep, heart rate, steps, and trends"
        case .finance: "Import, organize, and understand spending"
        case .items: "Remember what you bought and how long you use it"
        case .goals: "Ordinary goals, money goals, and progress"
        case .memories: "Birthdays, anniversaries, and special experiences"
        case .travel: "Upcoming plans and completed travel records"
        case .video: "Inspect and convert media for iPhone compatibility"
        case .files: "Preview, classify, and organize personal files"
        case .ocr: "Turn images and screenshots into useful information"
        }
    }

    var systemImage: String {
        switch self {
        case .calendar: "calendar"
        case .health: "heart.text.square"
        case .finance: "chart.pie"
        case .items: "shippingbox"
        case .goals: "scope"
        case .memories: "sparkles.rectangle.stack"
        case .travel: "ticket"
        case .video: "play.rectangle"
        case .files: "folder"
        case .ocr: "viewfinder"
        }
    }
}

@MainActor
@Observable
final class RouterPath {
    var path: [AppRoute] = []

    func navigate(to route: AppRoute) {
        path.append(route)
    }

    func reset() {
        path.removeAll()
    }
}
