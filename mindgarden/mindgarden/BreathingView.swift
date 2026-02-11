import SwiftUI

struct BreathingView: View {
    
    @State private var isBreathingIn = true
    @State private var animate = false
    
    let breathingDuration: Double = 4.0
    
    var body: some View {
        
        ZStack {
            
            // Calm Gradient Background
            LinearGradient(
                colors: [
                    Color.blue.opacity(0.2),
                    Color.green.opacity(0.2)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 50) {
                
                Text("🌿 Breathing Garden")
                    .font(.largeTitle)
                    .bold()
                
                ZStack {
                    
                    // Breathing Circle
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [
                                    Color.green.opacity(0.6),
                                    Color.blue.opacity(0.4)
                                ],
                                center: .center,
                                startRadius: 10,
                                endRadius: 200
                            )
                        )
                        .frame(
                            width: animate ? 260 : 150,
                            height: animate ? 260 : 150
                        )
                        .animation(
                            .easeInOut(duration: breathingDuration),
                            value: animate
                        )
                    
                    // Inhale / Exhale Text
                    Text(isBreathingIn ? "Inhale 🌬️" : "Exhale 🌸")
                        .font(.title)
                        .bold()
                        .foregroundColor(.white)
                }
                
                Text("Follow the circle and breathe slowly")
                    .foregroundColor(.secondary)
            }
            .padding()
        }
        .onAppear {
            startBreathing()
        }
    }
    
    // MARK: - Breathing Logic
    func startBreathing() {
        
        Timer.scheduledTimer(withTimeInterval: breathingDuration, repeats: true) { _ in
            
            withAnimation(.easeInOut(duration: breathingDuration)) {
                animate.toggle()
            }
            
            isBreathingIn.toggle()
        }
    }
}
