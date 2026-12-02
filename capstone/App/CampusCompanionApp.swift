import SwiftUI
import CampusCompanionCore

@main
struct CampusCompanionApp: App {
    @StateObject private var viewModel = CampusViewModel(
        service: SampleEventService()
    )

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}

struct ContentView: View {
    var body: some View {
        TabView {
            EventsView()
                .tabItem {
                    Label("Events", systemImage: "calendar")
                }

            RegistrationsView()
                .tabItem {
                    Label("My Events", systemImage: "checkmark.circle")
                }

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle")
                }
        }
    }
}

struct EventsView: View {
    @EnvironmentObject private var viewModel: CampusViewModel

    var body: some View {
        NavigationStack {
            VStack {
                Picker("Category", selection: $viewModel.selectedCategory) {
                    Text("All").tag(EventCategory?.none)

                    ForEach(EventCategory.allCases) { category in
                        Text(category.rawValue)
                            .tag(Optional(category))
                    }
                }
                .pickerStyle(.menu)
                .padding(.horizontal)

                if let error = viewModel.errorMessage {
                    ContentUnavailableView(
                        "Events Unavailable",
                        systemImage: "exclamationmark.triangle",
                        description: Text(error)
                    )
                } else if viewModel.filteredEvents.isEmpty {
                    ContentUnavailableView(
                        "No Events Found",
                        systemImage: "calendar.badge.exclamationmark",
                        description: Text("Try changing your search or category.")
                    )
                } else {
                    List(viewModel.filteredEvents) { event in
                        NavigationLink {
                            EventDetailView(eventID: event.id)
                        } label: {
                            VStack(alignment: .leading, spacing: 5) {
                                Text(event.title)
                                    .font(.headline)

                                Text(event.category.rawValue)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)

                                Text(event.location)
                                    .font(.caption)

                                Text("\(event.spotsRemaining) spots remaining")
                                    .font(.caption)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Campus Events")
            .searchable(text: $viewModel.searchText)
            .onAppear {
                if viewModel.events.isEmpty {
                    viewModel.loadEvents()
                }
            }
        }
    }
}

struct EventDetailView: View {
    @EnvironmentObject private var viewModel: CampusViewModel
    let eventID: UUID

    @State private var message = ""

    private var event: CampusEvent? {
        viewModel.events.first { $0.id == eventID }
    }

    var body: some View {
        Group {
            if let event {
                VStack(alignment: .leading, spacing: 16) {
                    Text(event.title)
                        .font(.largeTitle.bold())

                    Text(event.description)

                    Label(event.category.rawValue, systemImage: "tag")
                    Label(event.location, systemImage: "location")
                    Label(
                        event.date.formatted(date: .long, time: .shortened),
                        systemImage: "clock"
                    )

                    Text("Available spots: \(event.spotsRemaining)")

                    Button(
                        event.isRegistered ? "Registered" : "Register Now"
                    ) {
                        do {
                            try viewModel.register(for: eventID)
                            message = "Registration successful!"
                        } catch {
                            message = "Unable to register. Check availability."
                        }
                    }
                    .disabled(event.isRegistered || event.isFull)
                    .buttonStyle(.borderedProminent)

                    if !message.isEmpty {
                        Text(message)
                            .accessibilityIdentifier("registration.message")
                    }

                    Spacer()
                }
                .padding()
            } else {
                ContentUnavailableView(
                    "Event Not Found",
                    systemImage: "questionmark.circle"
                )
            }
        }
        .navigationTitle("Event Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct RegistrationsView: View {
    @EnvironmentObject private var viewModel: CampusViewModel

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.registeredEvents.isEmpty {
                    ContentUnavailableView(
                        "No Registrations",
                        systemImage: "calendar.badge.exclamationmark",
                        description: Text("Your registered events will appear here.")
                    )
                } else {
                    List(viewModel.registeredEvents) { event in
                        VStack(alignment: .leading) {
                            Text(event.title)
                                .font(.headline)

                            Text(event.date.formatted(date: .abbreviated, time: .shortened))
                                .font(.caption)

                            Button("Cancel Registration", role: .destructive) {
                                viewModel.cancelRegistration(for: event.id)
                            }
                        }
                    }
                }
            }
            .navigationTitle("My Registrations")
        }
    }
}

struct ProfileView: View {
    @EnvironmentObject private var viewModel: CampusViewModel

    var body: some View {
        NavigationStack {
            Form {
                Section("Student Profile") {
                    Label("Campus Companion Student", systemImage: "person.fill")
                    Text("Student account")
                }

                Section("Activity") {
                    LabeledContent(
                        "Registered Events",
                        value: "\(viewModel.registrationCount)"
                    )
                    LabeledContent(
                        "Available Events",
                        value: "\(viewModel.events.count)"
                    )
                }

                Section("About") {
                    Text("Campus Companion helps students discover and register for university events.")
                }
            }
            .navigationTitle("Profile")
        }
    }
}
