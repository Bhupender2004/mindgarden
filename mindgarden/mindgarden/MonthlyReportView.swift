import SwiftUI

struct MonthlyReportView: View {
    
    let gardenVM: GardenViewModel
    
    var body: some View {
        
        NavigationStack {
            
            GeometryReader { geometry in
                let isIpad = geometry.size.width > 700
                let summary = gardenVM.monthlyMoodSummary()
                
                ScrollView {
                    
                    VStack(alignment: .leading, spacing: 32) {
                        
                        // MARK: Mood Distribution
                        VStack(alignment: .leading, spacing: 16) {
                            
                            Text("Mood Distribution")
                                .font(isIpad ? .largeTitle : .title2)
                                .fontWeight(.semibold)
                            
                            MoodBarChartView(summary: summary)
                                .frame(height: isIpad ? 220 : 180)
                        }
                        
                        
                        // MARK: Insight Section
                        VStack(alignment: .leading, spacing: 12) {
                            
                            Text("🧠 Insight of the Month")
                                .font(.title3)
                                .fontWeight(.semibold)
                            
                            Text(gardenVM.monthlyInsight())
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.leading)
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 14)
                                        .fill(Color(.systemGray6))
                                )
                        }
                        
                        
                        // MARK: Emotional Summary
                        VStack(alignment: .leading, spacing: 16) {
                            
                            Text("This Month’s Emotional Summary")
                                .font(.title3)
                                .fontWeight(.semibold)
                            
                            ForEach(Mood.allCases) { mood in
                                
                                HStack {
                                    Text(mood.emoji)
                                        .font(.title3)
                                    
                                    Text(mood.rawValue.capitalized)
                                    
                                    Spacer()
                                    
                                    Text("\(summary[mood, default: 0]) days")
                                        .foregroundColor(.secondary)
                                }
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 14)
                                        .fill(Color(.systemGray6))
                                )
                            }
                        }
                        
                        
                        // MARK: Streak
                        VStack(alignment: .leading, spacing: 8) {
                            
                            Divider()
                            
                            Text("🔥 Longest Streak")
                                .font(.headline)
                            
                            Text("\(gardenVM.maxStreak) days")
                                .font(isIpad ? .system(size: 32, weight: .bold) : .title2)
                        }
                        
                        
                        Spacer(minLength: 30)
                    }
                    .padding(.horizontal, isIpad ? 120 : 20)
                    .padding(.top, 20)
                }
            }
            .navigationTitle("Monthly Report")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
