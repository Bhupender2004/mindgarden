import SwiftUI

struct GardenView: View {
    let plants: [Plant]

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(plants) { plant in
                    VStack(spacing: 8) {

                        Text(plant.mood.emoji)
                            .font(.system(size: 44))

                        Text(plant.mood.rawValue.capitalized)
                            .font(.caption)
                            .foregroundColor(.secondary)

                        Text(plant.mood.plantSymbol)
                            .font(.system(size: 32))
                            .opacity(plant.opacity)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(plant.mood.color.opacity(0.15))
                    )
                }
            }
            .padding()
        }
    }
}
