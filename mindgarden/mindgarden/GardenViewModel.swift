import SwiftUI

class GardenViewModel: ObservableObject {

    @Published var plants: [Plant] = [] {
        didSet {
            savePlants()
        }
    }

    private let saveKey = "SavedPlants"

    init() {
        loadPlants()
        fadeOldPlants()
    }
    
//    @Published var currentAppDate: Date = Date()   // ⬅️ TESTABLE DATE
//
//    init() {
//        loadPlants()
//        fadeOldPlants()
//    }


    // MARK: - Add Plant (One per day)
    func addPlant(for mood: Mood) {
        let today = Calendar.current.startOfDay(for: Date())

        if plants.contains(where: {
            Calendar.current.isDate($0.date, inSameDayAs: today)
        }) {
            return
        }

        let newPlant = Plant(mood: mood, date: Date())
        plants.append(newPlant)
    }
    
//    func addPlant(for mood: Mood) {
//        let today = Calendar.current.startOfDay(for: currentAppDate)
//
//        if plants.contains(where: {
//            Calendar.current.isDate($0.date, inSameDayAs: today)
//        }) {
//            return
//        }
//
//        let newPlant = Plant(mood: mood, date: currentAppDate)
//        plants.append(newPlant)
//    }

    

    // MARK: - Current Streak
    var currentStreak: Int {
        let dates = plants
            .map { Calendar.current.startOfDay(for: $0.date) }
            .sorted(by: >)

        guard !dates.isEmpty else { return 0 }

        var streak = 1

        for i in 1..<dates.count {
            if Calendar.current.date(byAdding: .day, value: -1, to: dates[i - 1]) == dates[i] {
                streak += 1
            } else {
                break
            }
        }
        return streak
    }

    // MARK: - Max Streak
    var maxStreak: Int {
        let dates = plants
            .map { Calendar.current.startOfDay(for: $0.date) }
            .sorted()

        guard !dates.isEmpty else { return 0 }

        var maxStreak = 1
        var currentStreak = 1

        for i in 1..<dates.count {
            if Calendar.current.date(byAdding: .day, value: 1, to: dates[i - 1]) == dates[i] {
                currentStreak += 1
                maxStreak = max(maxStreak, currentStreak)
            } else {
                currentStreak = 1
            }
        }
        return maxStreak
    }

    // MARK: - Monthly Summary ✅ THIS WAS MISSING
    func monthlyMoodSummary(for month: Date = Date()) -> [Mood: Int] {
        let calendar = Calendar.current

        return plants
            .filter {
                calendar.isDate($0.date, equalTo: month, toGranularity: .month)
            }
            .reduce(into: [:]) { result, plant in
                result[plant.mood, default: 0] += 1
            }
    }

    // MARK: - Fade Old Plants
    func fadeOldPlants() {
        let today = Calendar.current.startOfDay(for: Date())

        plants = plants.map { plant in
            let plantDate = Calendar.current.startOfDay(for: plant.date)
            let daysOld = Calendar.current.dateComponents(
                [.day],
                from: plantDate,
                to: today
            ).day ?? 0

            var updatedPlant = plant
            updatedPlant.opacity = max(0.3, 1.0 - Double(daysOld) * 0.15)
            return updatedPlant
        }
    }

    // MARK: - Persistence
    private func savePlants() {
        if let data = try? JSONEncoder().encode(plants) {
            UserDefaults.standard.set(data, forKey: saveKey)
        }
    }

    private func loadPlants() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([Plant].self, from: data) {
            plants = decoded
        }
    }
    
    func monthlyInsight() -> String {
        let summary = monthlyMoodSummary()

        guard let dominantMood = summary.max(by: { $0.value < $1.value })?.key else {
            return "You haven’t logged enough moods this month yet."
        }

        switch dominantMood {
        case .happy:
            return "This month was filled with positivity and joy. Keep nurturing what makes you happy 🌸"
        case .calm:
            return "You experienced a calm and balanced month. A great foundation for well-being 🌿"
        case .sad:
            return "This month seems emotionally heavy. Be kind to yourself and take things gently 🌱"
        case .anxious:
            return "You faced a lot of anxious moments. Small pauses and breathing can help 🌵"
        case .tired:
            return "You felt tired often this month. Rest is productive too 🍂"
        }
    }

}
