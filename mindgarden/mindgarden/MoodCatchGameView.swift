import SwiftUI

struct FallingMood: Identifiable {
    let id = UUID()
    let emoji: String
    var xPosition: CGFloat
    var yPosition: CGFloat
}

struct MoodCatchGameView: View {
    
    // MARK: Game States
    @State private var moods: [FallingMood] = []
    @State private var score = 0
    @State private var highScore = UserDefaults.standard.integer(forKey: "HighScore")
    @State private var lives = 3
    @State private var gameOver = false
    @State private var showConfetti = false
    
    @State private var spawnSpeed: Double = 1.0
    @State private var fallSpeed: CGFloat = 5
    
    @State private var spawnTimer: Timer?
    @State private var moveTimer: Timer?
    
    let moodOptions = ["🙂", "😡", "😢", "😴", "😍", "😰"]
    
    // ✅ FIXED VARIABLE NAME
    let correctMoods = ["🙂", "😍"]
    
    var body: some View {
        
        ZStack {
            
            LinearGradient(
                colors: [Color.blue.opacity(0.3), Color.green.opacity(0.3)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 8) {
                
                Text("🎯 Mood Catch")
                    .font(.largeTitle)
                    .bold()
                
                Text("Catch 🙂 and 😍 only")
                    .foregroundColor(.secondary)
                
                HStack(spacing: 20) {
                    Text("Score: \(score)")
                    Text("🏆 High: \(highScore)")
                }
                .font(.headline)
                
                HStack {
                    ForEach(0..<lives, id: \.self) { _ in
                        Text("❤️")
                    }
                }
                .font(.title2)
                
                Spacer()
            }
            .padding(.top)
            
            // Falling Emojis
            ForEach(moods) { mood in
                Text(mood.emoji)
                    .font(.system(size: 50))
                    .position(x: mood.xPosition,
                              y: mood.yPosition)
                    .onTapGesture {
                        handleTap(mood: mood)
                    }
            }
            
            if showConfetti {
                ConfettiView()
            }
            
            if gameOver {
                gameOverView
            }
        }
        .onAppear {
            startGame()
        }
        .onDisappear {
            stopTimers()
        }
    }
    
    // MARK: Start Game
    func startGame() {
        moods.removeAll()
        score = 0
        lives = 3
        gameOver = false
        spawnSpeed = 1.0
        fallSpeed = 5
        showConfetti = false
        
        stopTimers()
        
        spawnTimer = Timer.scheduledTimer(withTimeInterval: spawnSpeed, repeats: true) { _ in
            spawnMood()
        }
        
        moveTimer = Timer.scheduledTimer(withTimeInterval: 0.03, repeats: true) { _ in
            moveMoods()
        }
    }
    
    func stopTimers() {
        spawnTimer?.invalidate()
        moveTimer?.invalidate()
    }
    
    // MARK: Spawn
    func spawnMood() {
        guard !gameOver else { return }
        
        let randomEmoji = moodOptions.randomElement()!
        
        let newMood = FallingMood(
            emoji: randomEmoji,
            xPosition: CGFloat.random(in: 50...(UIScreen.main.bounds.width - 50)),
            yPosition: -50
        )
        
        moods.append(newMood)
    }
    
    // MARK: Move
    func moveMoods() {
        guard !gameOver else { return }
        
        for index in moods.indices {
            moods[index].yPosition += fallSpeed
        }
        
        moods.removeAll { mood in
            if mood.yPosition > UIScreen.main.bounds.height {
                
                // Lose life if correct mood falls
                if correctMoods.contains(mood.emoji) {
                    loseLife()
                }
                
                return true
            }
            return false
        }
    }
    
    // MARK: Tap
    func handleTap(mood: FallingMood) {
        
        if correctMoods.contains(mood.emoji) {
            score += 1
            
            if score == 10 {
                triggerConfetti()
            }
            
            increaseDifficulty()
            
        } else {
            loseLife()
        }
        
        moods.removeAll { $0.id == mood.id }
    }
    
    // MARK: Lives
    func loseLife() {
        lives -= 1
        
        if lives <= 0 {
            endGame()
        }
    }
    
    // MARK: End Game
    func endGame() {
        gameOver = true
        stopTimers()
        
        if score > highScore {
            highScore = score
            UserDefaults.standard.set(score, forKey: "HighScore")
        }
    }
    
    // MARK: Difficulty
    func increaseDifficulty() {
        if score % 5 == 0 {
            fallSpeed += 1
            spawnSpeed = max(0.4, spawnSpeed - 0.1)
            
            spawnTimer?.invalidate()
            spawnTimer = Timer.scheduledTimer(withTimeInterval: spawnSpeed, repeats: true) { _ in
                spawnMood()
            }
        }
    }
    
    // MARK: Confetti
    func triggerConfetti() {
        showConfetti = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            showConfetti = false
        }
    }
    
    // MARK: Game Over UI
    var gameOverView: some View {
        VStack(spacing: 20) {
            
            Text("💥 Game Over")
                .font(.largeTitle)
                .bold()
            
            Text("Final Score: \(score)")
                .font(.title2)
            
            Button("Play Again") {
                startGame()
            }
            .padding()
            .frame(maxWidth: 200)
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(12)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
        .shadow(radius: 10)
    }
}

struct ConfettiView: View {
    @State private var animate = false
    
    var body: some View {
        ZStack {
            ForEach(0..<20) { _ in
                Circle()
                    .fill(Color.random())
                    .frame(width: 10, height: 10)
                    .position(
                        x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                        y: animate ? UIScreen.main.bounds.height : -50
                    )
                    .animation(
                        .easeIn(duration: Double.random(in: 1...2)),
                        value: animate
                    )
            }
        }
        .onAppear {
            animate = true
        }
    }
}

extension Color {
    static func random() -> Color {
        Color(
            red: Double.random(in: 0...1),
            green: Double.random(in: 0...1),
            blue: Double.random(in: 0...1)
        )
    }
}
