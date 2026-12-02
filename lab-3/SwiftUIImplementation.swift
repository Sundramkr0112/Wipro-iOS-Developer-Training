import SwiftUI

struct SwiftUIScreen: View {
    @State private var name = ""
    @State private var result = "Your result will appear here"

    var body: some View {
        VStack(spacing: 20) {
            Text("Student Greeting App")
                .font(.largeTitle)
                .fontWeight(.bold)

            TextField("Enter your name", text: $name)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)

            Button("Submit") {
                let trimmedName = name.trimmingCharacters(in: .whitespaces)

                if trimmedName.isEmpty {
                    result = "Please enter your name."
                } else {
                    result = "Hello, \(trimmedName)! Welcome to SwiftUI."
                }
            }
            .buttonStyle(.borderedProminent)

            Text(result)
                .font(.headline)
                .multilineTextAlignment(.center)
                .padding()
        }
        .padding()
    }
}

#Preview {
    SwiftUIScreen()
}
