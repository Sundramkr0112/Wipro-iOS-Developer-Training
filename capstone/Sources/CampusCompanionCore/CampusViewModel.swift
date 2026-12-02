import Foundation
import Combine

@MainActor
public final class CampusViewModel: ObservableObject {
    @Published public private(set) var events: [CampusEvent] = []
    @Published public private(set) var errorMessage: String?

    @Published public var searchText = ""
    @Published public var selectedCategory: EventCategory?

    private let service: EventService

    public init(service: EventService) {
        self.service = service
    }

    public func loadEvents() {
        do {
            events = try service.fetchEvents()
            errorMessage = nil
        } catch {
            events = []
            errorMessage = "Unable to load campus events."
        }
    }

    public var filteredEvents: [CampusEvent] {
        events
            .filter { event in
                let matchesSearch =
                    searchText.isEmpty ||
                    event.title.localizedCaseInsensitiveContains(searchText) ||
                    event.location.localizedCaseInsensitiveContains(searchText)

                let matchesCategory =
                    selectedCategory == nil ||
                    event.category == selectedCategory

                return matchesSearch && matchesCategory
            }
            .sorted { $0.date < $1.date }
    }

    public var registeredEvents: [CampusEvent] {
        events.filter { $0.isRegistered }
    }

    public var registrationCount: Int {
        registeredEvents.count
    }

    public func register(for eventID: UUID) throws {
        guard let index = events.firstIndex(where: { $0.id == eventID }) else {
            throw CampusError.eventNotFound
        }

        guard !events[index].isRegistered else {
            throw CampusError.alreadyRegistered
        }

        guard !events[index].isFull else {
            throw CampusError.eventFull
        }

        events[index].registeredCount += 1
        events[index].isRegistered = true
    }

    public func cancelRegistration(for eventID: UUID) {
        guard let index = events.firstIndex(where: { $0.id == eventID }) else {
            return
        }

        guard events[index].isRegistered else {
            return
        }

        events[index].registeredCount = max(
            0,
            events[index].registeredCount - 1
        )
        events[index].isRegistered = false
    }
}
