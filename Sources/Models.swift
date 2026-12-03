import SwiftUI

enum Priority: String, CaseIterable, Identifiable {
    case low, medium, high

    var id: Self { self }

    var label: String {
        switch self {
        case .low: "נמוכה"
        case .medium: "רגילה"
        case .high: "גבוהה"
        }
    }

    var color: Color {
        switch self {
        case .low: .green
        case .medium: .orange
        case .high: .red
        }
    }
}

struct TodoTask: Identifiable, Equatable {
    let id = UUID()
    var title: String
    var isDone: Bool = false
    var priority: Priority = .medium
}
