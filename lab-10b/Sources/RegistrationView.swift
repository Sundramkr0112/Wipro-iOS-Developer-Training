import SwiftUI

struct RegistrationView: View {
    @State private var name = ""
    @State private var email = ""
    @State private var errorMessage = ""
    @State private var isRegistered = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Student Registration") {
                    TextField("Enter full name", text: $name)
                        .textContentType(.name)
                        .accessibilityIdentifier("registration.name")

                    TextField("Enter email address", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .accessibilityIdentifier("registration.email")
                }

                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundStyle(.red)
                        .accessibilityIdentifier("registration.error")
                }

                Button("Register") {
                    submitRegistration()
                }
                .accessibilityIdentifier("register.submit")

                if isRegistered {
                    Text("Registration successful!")
                        .foregroundStyle(.green)
                        .accessibilityIdentifier("registration.success")
                }
            }
            .navigationTitle("Registration")
        }
    }

    private func submitRegistration() {
        let cleanName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleanName.isEmpty else {
            errorMessage = "Please enter your name."
            isRegistered = false
            return
        }

        guard cleanEmail.contains("@"),
              cleanEmail.contains("."),
              !cleanEmail.hasPrefix("@"),
              !cleanEmail.hasSuffix(".") else {
            errorMessage = "Please enter a valid email address."
            isRegistered = false
            return
        }

        errorMessage = ""
        isRegistered = true
    }
}
