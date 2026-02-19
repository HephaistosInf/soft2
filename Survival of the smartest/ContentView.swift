import SwiftUI

struct ContentView: View {
    
    enum AppMode {
        case selection
        case learn
    }
    
    @State private var mode: AppMode = .selection
    
    var body: some View {
        NavigationStack {
            switch mode {
            case .selection:
                VStack(spacing: 30) {
                    Text("Survival Quiz")
                        .font(.largeTitle.bold())
                    
                    Button("Lern Modus starten") {
                        mode = .learn
                    }
                    .buttonStyle(.borderedProminent)
                }
                
            case .learn:
                LearnView(mode: $mode)
            }
        }
    }
}
