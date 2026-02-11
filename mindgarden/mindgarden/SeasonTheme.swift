import SwiftUI

enum SeasonTheme {
    case spring
    case summer
    case autumn
    case winter

    static var current: SeasonTheme {
        let month = Calendar.current.component(.month, from: Date())

        switch month {
        case 3...5: return .spring
        case 6...8: return .summer
        case 9...11: return .autumn
        default: return .winter
        }
    }

    var backgroundColor: Color {
        switch self {
        case .spring: return Color.green.opacity(0.15)
        case .summer: return Color.yellow.opacity(0.15)
        case .autumn: return Color.orange.opacity(0.15)
        case .winter: return Color.blue.opacity(0.15)
        }
    }

    var title: String {
        switch self {
        case .spring: return "Spring Garden 🌸"
        case .summer: return "Summer Garden ☀️"
        case .autumn: return "Autumn Garden 🍁"
        case .winter: return "Winter Garden ❄️"
        }
    }
}


