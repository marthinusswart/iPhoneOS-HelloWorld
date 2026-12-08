import SwiftUI

struct ContentView: View {
    @State private var tapCount = 0

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: tapCount.isMultiple(of: 2) ? "globe" : "hand.wave.fill")
                .font(.system(size: 56))
                .foregroundStyle(.tint)
                .contentTransition(.symbolEffect(.replace))

            VStack(spacing: 6) {
                Text("Hello, World!")
                    .font(.largeTitle.bold())

                Text(tapCount == 0 ? "SwiftUI on iOS" : "Tapped \(tapCount) \(tapCount == 1 ? "time" : "times")")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Button {
                withAnimation {
                    tapCount += 1
                }
            } label: {
                Label("Say Hello", systemImage: "sparkles")
                    .font(.headline)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
