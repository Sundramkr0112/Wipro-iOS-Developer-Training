import SwiftUI

struct EventRegistrationView: View {
    @State private var name = ""
    @State private var email = ""
    @State private var selectedEvent = "iOS Development Workshop"
    @State private var wantsUpdates = false
    @State private var acceptedTerms = false
    @State private var showingSuccess = false
    @State private var errorMessage = ""

    private let events = [
        "iOS Development Workshop",
        "SwiftUI Bootcamp",
        "Mobile App Design"
    ]

    private var isFormValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        isValidEmail(email) &&
        acceptedTerms
    }

    private func isValidEmail(_ value: String) -> Bool {
        let parts = value.split(separator: "@")
        return parts.count == 2 &&
            parts[1].contains(".") &&
            !parts[1].hasPrefix(".") &&
            !parts[1].hasSuffix(".")
    }

    private func submitForm() {
        guard isFormValid else {
            errorMessage = "Enter a valid name and email, then accept the terms."
            return
        }

        errorMessage = ""
        showingSuccess = true
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Personal Information") {
                    TextField("Full name", text: $name)
                        .textContentType(.name)
                        .textInputAutocapitalization(.words)

                    TextField("Email address", text: $email)
                        .textContentType(.emailAddress)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }

                Section("Event Selection") {
                    Picker("Choose event", selection: $selectedEvent) {
                        ForEach(events, id: \.self) { event in
                            Text(event).tag(event)
                        }
                    }

                    Toggle("Receive event updates", isOn: $wantsUpdates)
                }

                Section("Confirmation") {
                    Toggle("I accept the registration terms", isOn: $acceptedTerms)
                }

                Section {
                    Button(action: submitForm) {
                        HStack {
                            Spacer()
                            Text("Register")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                    }
                    .disabled(!isFormValid)
                }

                if !errorMessage.isEmpty {
                    Section {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                    }
                }

                Section("Registration Preview") {
                    LabeledContent("Name", value: name.isEmpty ? "Not entered" : name)
                    LabeledContent("Event", value: selectedEvent)
                    LabeledContent("Updates", value: wantsUpdates ? "Yes" : "No")
                }
            }
            .navigationTitle("Event Registration")
            .alert("Registration Successful", isPresented: $showingSuccess) {
                Button("Done", role: .cancel) { }
            } message: {
                Text("\(name), your registration for \(selectedEvent) has been submitted.")
            }
        }
    }
}

#Preview {
    EventRegistrationView()
}
