import SwiftUI

enum Category: String, Codable, CaseIterable, Identifiable {
    case food, transport, housing, entertainment, health, shopping, income, other

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .food:          "Food & Dining"
        case .transport:     "Transport"
        case .housing:       "Housing"
        case .entertainment: "Entertainment"
        case .health:        "Health"
        case .shopping:      "Shopping"
        case .income:        "Income"
        case .other:         "Other"
        }
    }

    var iconName: String {
        switch self {
        case .food:          "fork.knife"
        case .transport:     "car.fill"
        case .housing:       "house.fill"
        case .entertainment: "film.fill"
        case .health:        "heart.fill"
        case .shopping:      "bag.fill"
        case .income:        "arrow.down.circle.fill"
        case .other:         "ellipsis.circle.fill"
        }
    }

    var color: Color {
        switch self {
        case .food:          .orange
        case .transport:     .blue
        case .housing:       .purple
        case .entertainment: .pink
        case .health:        .red
        case .shopping:      .yellow
        case .income:        .green
        case .other:         .gray
        }
    }
}
