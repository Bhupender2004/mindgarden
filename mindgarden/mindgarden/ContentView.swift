import SwiftUI

// MARK: - Helpers

func currentSeason() -> String {
    let month = Calendar.current.component(.month, from: Date())
    switch month {
    case 3...5: return "🌸 Spring"
    case 6...8: return "☀️ Summer"
    case 9...11: return "🍂 Autumn"
    default: return "❄️ Winter"
    }
}

func dayOrNightIcon() -> String {
    let hour = Calendar.current.component(.hour, from: Date())
    return (hour >= 6 && hour < 18) ? "☀️" : "🌙"
}

func formattedCurrentDate() -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "EEEE, d MMMM yyyy"
    return formatter.string(from: Date())
}

// MARK: - ContentView

struct ContentView: View {
    
    let season = SeasonTheme.current
    
    @State private var showReport = false
    @StateObject private var gardenVM = GardenViewModel()
    @State private var selectedMood: Mood?
    @State private var reflectionText = ""
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                // 🌸 Floating Background (Gradient + Animation)
                FloatingGardenBackground()
                    .ignoresSafeArea()
                    .zIndex(0)
                
                GeometryReader { geometry in
                    
                    let isIpad = geometry.size.width > 700
                    
                    ScrollView {
                        
                        VStack(spacing: 32) {
                            
                            // MARK: Header
                            VStack(spacing: 8) {
                                
                                Text("How are you feeling today?")
                                    .font(isIpad ? .system(size: 36, weight: .bold) : .title2)
                                    .multilineTextAlignment(.center)
                                
                                Text(formattedCurrentDate())
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                
                                Text("🔥 \(gardenVM.currentStreak)-day streak")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                            .padding(.top, 30)
                            
                            
                            // MARK: Daily Affirmation
                            VStack(alignment: .leading, spacing: 8) {
                                
                                Text("🌸 Daily Affirmation")
                                    .font(.headline)
                                
                                Text(AffirmationManager.dailyAffirmation())
                                    .padding()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(.ultraThinMaterial)
                                    .cornerRadius(16)
                            }
                            .padding(.horizontal, isIpad ? 120 : 16)
                            
                            
                            // MARK: Mood Buttons
                            HStack {
                                Spacer()
                                
                                LazyVGrid(
                                    columns: Array(
                                        repeating: GridItem(.flexible(), spacing: isIpad ? 30 : 18),
                                        count: 5
                                    ),
                                    spacing: isIpad ? 30 : 18
                                ) {
                                    ForEach(Mood.allCases) { mood in
                                        Button {
                                            withAnimation(.spring()) {
                                                selectedMood = mood
                                            }
                                        } label: {
                                            ZStack {
                                                Circle()
                                                    .fill(
                                                        mood.color.opacity(
                                                            selectedMood == mood ? 0.85 : 0.25
                                                        )
                                                    )
                                                    .frame(
                                                        width: isIpad ? 100 : 70,
                                                        height: isIpad ? 100 : 70
                                                    )
                                                    .shadow(
                                                        color: selectedMood == mood
                                                        ? mood.color.opacity(0.4)
                                                        : .clear,
                                                        radius: 8
                                                    )
                                                
                                                Text(mood.emoji)
                                                    .font(
                                                        isIpad
                                                        ? .system(size: 44)
                                                        : .system(size: 28)
                                                    )
                                            }
                                            .scaleEffect(selectedMood == mood ? 1.1 : 1.0)
                                        }
                                    }
                                }
                                .frame(maxWidth: isIpad ? 650 : .infinity)
                                
                                Spacer()
                            }
                            
                            
                            // MARK: Reflection
                            if selectedMood != nil {
                                TextField("Write a short reflection (optional)", text: $reflectionText)
                                    .textFieldStyle(.roundedBorder)
                                    .padding(.horizontal, isIpad ? 120 : 16)
                                    .transition(.opacity)
                            }
                            
                            
                            // MARK: Plant Button
                            if let mood = selectedMood {
                                Button {
                                    withAnimation(.spring()) {
                                        gardenVM.addPlant(for: mood)
                                        reflectionText = ""
                                        selectedMood = nil
                                    }
                                } label: {
                                    Text("Plant My Mood 🌱")
                                        .fontWeight(.semibold)
                                        .padding(.horizontal, 32)
                                        .padding(.vertical, 14)
                                        .background(Color.green.opacity(0.9))
                                        .foregroundColor(.white)
                                        .cornerRadius(14)
                                        .shadow(radius: 6)
                                }
                            }
                            
                            
                            Divider()
                                .padding(.vertical, 8)
                            
                            
                            // MARK: Calm & Game Section
                            VStack(spacing: 16) {
                                
                                NavigationLink(destination: BreathingView()) {
                                    Text("🌿 Calm Me")
                                        .font(.headline)
                                        .padding()
                                        .frame(maxWidth: .infinity)
                                        .background(.ultraThinMaterial)
                                        .cornerRadius(16)
                                }
                                
                                NavigationLink(destination: MoodCatchGameView()) {
                                    Text("🍃 Play Mood Catch")
                                        .font(.headline)
                                        .padding()
                                        .frame(maxWidth: .infinity)
                                        .background(.ultraThinMaterial)
                                        .cornerRadius(16)
                                }
                            }
                            .padding(.horizontal, isIpad ? 120 : 16)
                            
                            
                            // MARK: Report Button
                            Button {
                                showReport.toggle()
                            } label: {
                                Text("📊 View Monthly Report")
                                    .fontWeight(.medium)
                                    .font(isIpad ? .title3 : .body)
                            }
                            .sheet(isPresented: $showReport) {
                                MonthlyReportView(gardenVM: gardenVM)
                            }
                            
                            
                            // MARK: Garden View
                            GardenView(plants: gardenVM.plants)
                                .padding(.horizontal, isIpad ? 80 : 16)
                            
                            Spacer(minLength: 50)
                        }
                        .padding()
                    }
                    .zIndex(1)
                }
            }
            .navigationTitle(season.title)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
