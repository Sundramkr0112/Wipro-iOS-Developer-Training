import SwiftUI

struct PerformanceDemoView: View {
    @State private var numbers: [Int] = []
    @State private var result = 0
    @State private var isLoading = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Performance Lab")
                    .font(.title)

                Text("Generated items: \(numbers.count)")
                Text("Calculation result: \(result)")

                Button("Generate 100,000 Items") {
                    generateItems()
                }
                .accessibilityIdentifier("performance.generate")

                Button("Run Calculation") {
                    runCalculation()
                }
                .accessibilityIdentifier("performance.calculate")

                if isLoading {
                    ProgressView("Processing...")
                }

                List(numbers.prefix(100), id: \.self) { number in
                    Text("Item \(number)")
                }
            }
            .padding()
            .navigationTitle("Instruments Demo")
        }
    }

    private func generateItems() {
        numbers = Array(1...100_000)
    }

    private func runCalculation() {
        isLoading = true

        Task {
            let calculated = await Task.detached(priority: .userInitiated) {
                (1...5_000_000).reduce(0) { partial, value in
                    partial + (value % 10)
                }
            }.value

            result = calculated
            isLoading = false
        }
    }
}
