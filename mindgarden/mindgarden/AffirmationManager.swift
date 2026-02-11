import Foundation

class AffirmationManager {
    
    static let affirmations = [
        "Today is a fresh start 🌿",
        "You are doing better than you think 💛",
        "Small progress is still progress 🌱",
        "Your feelings are valid 🌸",
        "Breathe. You are safe 🌊",
        "Growth takes time 🌳",
        "Peace begins with you ✨"
    ]
    
    static func dailyAffirmation() -> String {
        let day = Calendar.current.component(.day, from: Date())
        return affirmations[day % affirmations.count]
    }
}


