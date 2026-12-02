import SwiftUI

struct RegistrationView: View {
    @State private var name = ""
    @State private var email = ""
    @State private var message = ""
    @State private var isRegistered = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Student Registration") {
                    TextField("Enter your name", text: $name)
                        .accessibilityIdentifier("registration.name")

                    TextField("Enter your email", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .accessibilityIdentifier("registration.email")

                    Button("Register") {
                        submitForm()
                    }
                    .accessibilityIdentifier("register.submit")
                }

                if !message.isEmpty {
                    Section {
                        Text(message)
                            .accessibilityIdentifier(
                                isRegistered
                                ? "registration.success"
                                : "registration.error"
                            )
                    }
                }
            }
            .navigationTitle("Registration")
        }
    }

    private func submitForm() {
        let trimmedName = name.trimmingCharacters(in: .whitespaces)
        let trimmedEmail = email.trimmingCharacters(in: .whitespaces)

        guard !trimmedName.isEmpty else {
            showError("Name is required.")
            return
        }

        guard trimmedEmail.contains("@"),
              trimmedEmail.contains(".") else {
            showError("Enter a valid email address.")
            return
        }

        message = "Registration successful for \(trimmedName)!"
        isRegistered = true
    }

    private func showError(_ text: String) {
        message = text
        isRegistered = false
    }
}
