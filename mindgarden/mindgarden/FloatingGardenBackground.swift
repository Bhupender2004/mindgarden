import SwiftUI

struct FloatingGardenBackground: View {
    
    @State private var animate = false
    
    let symbols = ["🍃","🌸","🌿","🌼"]
    
    var body: some View {
        ZStack {
            
            // Soft Calm Gradient
            LinearGradient(
                colors: [
                    Color.blue.opacity(0.15),
                    Color.green.opacity(0.15),
                    Color.mint.opacity(0.15)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // Floating Elements
            ForEach(0..<15) { i in
                Text(symbols.randomElement()!)
                    .font(.system(size: CGFloat.random(in: 20...40)))
                    .opacity(0.4)
                    .position(
                        x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                        y: animate
                        ? UIScreen.main.bounds.height + 50
                        : -50
                    )
                    .animation(
                        .linear(duration: Double.random(in: 8...18))
                        .repeatForever(autoreverses: false),
                        value: animate
                    )
            }
        }
        .onAppear {
            animate = true
        }
    }
}
