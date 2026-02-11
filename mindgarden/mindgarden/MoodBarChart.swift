import SwiftUI

struct MoodBarChartView: View {
    let summary: [Mood: Int]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            Text("Mood Distribution")
                .font(.headline)

            ForEach(Mood.allCases) { mood in
                let value = summary[mood, default: 0]

                HStack {
                    Text(mood.emoji)
                        .frame(width: 30)

                    GeometryReader { geo in
                        RoundedRectangle(cornerRadius: 8)
                            .fill(mood.color)
                            .frame(
                                width: geo.size.width * barWidth(for: value),
                                height: 14
                            )
                    }
                    .frame(height: 14)

                    Text("\(value)")
                        .frame(width: 30)
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemGray6))
        )
    }

    private func barWidth(for value: Int) -> CGFloat {
        let maxValue = summary.values.max() ?? 1
        return maxValue == 0 ? 0 : CGFloat(value) / CGFloat(maxValue)
    }
}

