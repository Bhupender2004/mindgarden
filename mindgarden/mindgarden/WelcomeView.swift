import SwiftUI

struct WelcomeView: View {
    @State private var scale: CGFloat = 0.5
    @State private var opacity: Double = 0
    @State private var showMainApp = false

    var body: some View {
        if showMainApp {
            ContentView()
        } else {
            ZStack {
                LinearGradient(
                    colors: [.green.opacity(0.3), .white],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 24) {
                    Text("Welcome to")
                        .font(.title2)
                        .foregroundColor(.secondary)

                    Text("🌸 MindGarden 🌱")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("Grow your emotions, one day at a time.")
                        .font(.body)
                        .foregroundColor(.secondary)

                    // Flower animation
                    Text("🌼")
                        .font(.system(size: 80))
                        .scaleEffect(scale)
                        .opacity(opacity)
                        .onAppear {
                            withAnimation(.easeInOut(duration: 1.5).repeatForever()) {
                                scale = 1.1
                                opacity = 1
                            }
                        }
                }
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.8) {
                    withAnimation {
                        showMainApp = true
                    }
                }
            }
        }
    }
}

#Preview {
    WelcomeView()
}


