import SwiftUI

enum Mood: String, CaseIterable, Identifiable, Codable {
    case happy
    case calm
    case sad
    case anxious
    case tired

    var id: String { rawValue }

    var emoji: String {
        switch self {
        case .happy: return "😊"
        case .calm: return "😌"
        case .sad: return "😔"
        case .anxious: return "😰"
        case .tired: return "😴"
        }
    }

    var plantSymbol: String {
        switch self {
        case .happy: return "🌸"
        case .calm: return "🌿"
        case .sad: return "🌱"
        case .anxious: return "🌵"
        case .tired: return "🍂"
        }
    }

    var color: Color {
        switch self {
        case .happy: return .pink
        case .calm: return .green
        case .sad: return .blue
        case .anxious: return .orange
        case .tired: return .brown
        }
    }
}

struct Plant: Identifiable, Codable {
    let id = UUID()
    let mood: Mood
    let date: Date
    var note: String?
    var opacity: Double = 1.0
}
