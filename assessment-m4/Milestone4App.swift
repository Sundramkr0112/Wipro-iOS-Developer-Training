import SwiftUI
import Observation

struct MilestoneCourse: Identifiable, Hashable {
    let id: Int
    let title: String
    let description: String
    var isFavourite: Bool
}

@Observable
final class MilestoneCourseStore {
    var courses = [
        MilestoneCourse(id: 1, title: "Swift Fundamentals", description: "Learn Swift programming fundamentals.", isFavourite: false),
        MilestoneCourse(id: 2, title: "SwiftUI Development", description: "Build interfaces using SwiftUI.", isFavourite: true),
        MilestoneCourse(id: 3, title: "iOS Networking", description: "Fetch and display data from APIs.", isFavourite: false)
    ]

    func toggleFavourite(_ id: Int) {
        guard let index = courses.firstIndex(where: { $0.id == id }) else {
            return
        }
        courses[index].isFavourite.toggle()
    }
}

struct Milestone4RootView: View {
    @State private var store = MilestoneCourseStore()
    @State private var showingRegistration = false

    var body: some View {
        NavigationStack {
            List(store.courses) { course in
                NavigationLink {
                    MilestoneCourseDetailView(courseID: course.id, store: store)
                } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 5) {
                            Text(course.title)
                                .font(.headline)
                            Text(course.description)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        Image(systemName: course.isFavourite ? "heart.fill" : "heart")
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("Learning Hub")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingRegistration = true
                    } label: {
                        Image(systemName: "person.badge.plus")
                    }
                    .accessibilityLabel("Register for an event")
                }
            }
            .sheet(isPresented: $showingRegistration) {
                MilestoneRegistrationView()
            }
        }
    }
}

struct MilestoneCourseDetailView: View {
    let courseID: Int
    let store: MilestoneCourseStore

    private var course: MilestoneCourse? {
        store.courses.first(where: { $0.id == courseID })
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            if let course {
                Text(course.title)
                    .font(.largeTitle.bold())

                Text(course.description)

                Button {
                    store.toggleFavourite(courseID)
                } label: {
                    Label(
                        course.isFavourite ? "Remove Favourite" : "Add Favourite",
                        systemImage: course.isFavourite ? "heart.fill" : "heart"
                    )
                }
                .buttonStyle(.borderedProminent)
            } else {
                ContentUnavailableView("Course Not Found", systemImage: "book")
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Course Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct MilestoneRegistrationView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var email = ""
    @State private var acceptedTerms = false
    @State private var submitted = false

    private var validEmail: Bool {
        let parts = email.split(separator: "@")
        return parts.count == 2 &&
            parts[1].contains(".") &&
            !parts[1].hasPrefix(".") &&
            !parts[1].hasSuffix(".")
    }

    private var canSubmit: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        validEmail && acceptedTerms
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Personal Details") {
                    TextField("Full name", text: $name)
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                }

                Section("Confirmation") {
                    Toggle("I accept the terms", isOn: $acceptedTerms)
                }

                Section {
                    Button("Submit Registration") {
                        submitted = true
                    }
                    .disabled(!canSubmit)
                }
            }
            .navigationTitle("Event Registration")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
            .alert("Registration Successful", isPresented: $submitted) {
                Button("Done") {
                    dismiss()
                }
            } message: {
                Text("Thank you, \(name). Your registration was submitted.")
            }
        }
    }
}

#Preview {
    Milestone4RootView()
}
