import SwiftUI

struct LearnView: View {
    
    @Binding var mode: ContentView.AppMode
    @State private var currentRegion: SurvivalRegion?
    @State private var score = 0
    @State private var mistakes = 0
    @AppStorage("highscore") private var highscore = 0
    
    @State private var selectedAnswer: String?
    @State private var showNextButton = false
    @State private var currentAnswers: [String] = []
    
    private let maxHearts = 3
    
    var body: some View {
        VStack(spacing: 24) {
            
            Text("Highscore: \(highscore)")
                .font(.title.bold())
            
            if currentRegion != nil {
                HStack {
                    ForEach(0..<maxHearts, id: \.self) { index in
                        Image(systemName: index < (maxHearts - mistakes) ? "heart.fill" : "heart")
                            .foregroundColor(.red)
                    }
                }
            }
            
            if let region = currentRegion {
                
                Text("Welche Gefahr ist typisch für:")
                
                Text(region.name)
                    .font(.title2.bold())
                
                VStack(spacing: 16) {
                    ForEach(currentAnswers, id: \.self) { answer in
                        
                        Button {
                            guard selectedAnswer == nil else { return }
                            selectedAnswer = answer
                            showNextButton = true
                            
                            if answer == region.dangers {
                                score += 1
                                highscore = max(highscore, score)
                            } else {
                                mistakes += 1
                            }
                        } label: {
                            Text(answer)
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(buttonColor(answer: answer, region: region))
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                        .disabled(selectedAnswer != nil)
                    }
                }
                
                if showNextButton {
                    Button("Weiter") {
                        if mistakes >= maxHearts {
                            resetQuiz()
                        } else {
                            nextQuestion()
                        }
                    }
                    .buttonStyle(.borderedProminent)
                }
                
            } else {
                Button("Quiz starten") {
                    startQuiz()
                }
                .buttonStyle(.borderedProminent)
            }
            
            Spacer()
        }
        .padding()
    }
    
    private func buttonColor(answer: String, region: SurvivalRegion) -> Color {
        guard let selected = selectedAnswer else { return .blue }
        if answer == region.dangers {
            return .green
        }
        if answer == selected {
            return .red
        }
        return .blue
    }
    
    private func startQuiz() {
        score = 0
        mistakes = 0
        nextQuestion()
    }
    
    private func nextQuestion() {
        currentRegion = SurvivalDatabase.regions.randomElement()
        selectedAnswer = nil
        showNextButton = false
        
        if let region = currentRegion {
            currentAnswers = generateFourAnswers(for: region)
        }
    }
    
    private func resetQuiz() {
        currentRegion = nil
        selectedAnswer = nil
        showNextButton = false
        score = 0
        mistakes = 0
        currentAnswers.removeAll()
    }
    
    private func generateFourAnswers(for region: SurvivalRegion) -> [String] {
        let wrongAnswers = SurvivalDatabase.regions
            .map { $0.dangers }
            .filter { $0 != region.dangers }
            .shuffled()
        
        var answers = Array(wrongAnswers.prefix(3))
        answers.append(region.dangers)
        
        return answers.shuffled()
    }
}
