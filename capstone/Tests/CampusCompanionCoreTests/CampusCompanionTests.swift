import XCTest
@testable import CampusCompanionCore

struct MockEventService: EventService {
    let events: [CampusEvent]
    let shouldFail: Bool

    func fetchEvents() throws -> [CampusEvent] {
        if shouldFail {
            throw CampusError.dataUnavailable
        }
        return events
    }
}

@MainActor
final class CampusCompanionTests: XCTestCase {

    private func makeEvent(
        title: String = "Test Hackathon",
        category: EventCategory = .technical,
        capacity: Int = 10,
        registered: Int = 2
    ) -> CampusEvent {
        CampusEvent(
            title: title,
            description: "Test event",
            category: category,
            date: Date(),
            location: "Main Hall",
            capacity: capacity,
            registeredCount: registered
        )
    }

    func testLoadEventsSuccessfully() {
        let event = makeEvent()
        let viewModel = CampusViewModel(
            service: MockEventService(events: [event], shouldFail: false)
        )

        viewModel.loadEvents()

        XCTAssertEqual(viewModel.events.count, 1)
        XCTAssertNil(viewModel.errorMessage)
    }

    func testLoadEventsHandlesFailure() {
        let viewModel = CampusViewModel(
            service: MockEventService(events: [], shouldFail: true)
        )

        viewModel.loadEvents()

        XCTAssertTrue(viewModel.events.isEmpty)
        XCTAssertNotNil(viewModel.errorMessage)
    }

    func testSearchFindsMatchingEvent() {
        let event = makeEvent(title: "Swift Workshop")
        let viewModel = CampusViewModel(
            service: MockEventService(events: [event], shouldFail: false)
        )

        viewModel.loadEvents()
        viewModel.searchText = "swift"

        XCTAssertEqual(viewModel.filteredEvents.count, 1)
    }

    func testSearchReturnsNoResultsForUnknownText() {
        let viewModel = CampusViewModel(
            service: MockEventService(
                events: [makeEvent()],
                shouldFail: false
            )
        )

        viewModel.loadEvents()
        viewModel.searchText = "Unknown Event"

        XCTAssertTrue(viewModel.filteredEvents.isEmpty)
    }

    func testCategoryFilter() {
        let events = [
            makeEvent(title: "Coding", category: .technical),
            makeEvent(title: "Football", category: .sports)
        ]

        let viewModel = CampusViewModel(
            service: MockEventService(events: events, shouldFail: false)
        )

        viewModel.loadEvents()
        viewModel.selectedCategory = .sports

        XCTAssertEqual(viewModel.filteredEvents.count, 1)
        XCTAssertEqual(viewModel.filteredEvents.first?.category, .sports)
    }

    func testSuccessfulRegistration() throws {
        let event = makeEvent()
        let viewModel = CampusViewModel(
            service: MockEventService(events: [event], shouldFail: false)
        )

        viewModel.loadEvents()
        try viewModel.register(for: event.id)

        XCTAssertTrue(viewModel.events[0].isRegistered)
        XCTAssertEqual(viewModel.events[0].registeredCount, 3)
        XCTAssertEqual(viewModel.registrationCount, 1)
    }

    func testDuplicateRegistrationIsRejected() throws {
        var event = makeEvent()
        event.isRegistered = true

        let viewModel = CampusViewModel(
            service: MockEventService(events: [event], shouldFail: false)
        )

        viewModel.loadEvents()

        XCTAssertThrowsError(try viewModel.register(for: event.id)) {
            XCTAssertEqual($0 as? CampusError, .alreadyRegistered)
        }
    }

    func testFullEventRegistrationIsRejected() {
        let event = makeEvent(capacity: 10, registered: 10)
        let viewModel = CampusViewModel(
            service: MockEventService(events: [event], shouldFail: false)
        )

        viewModel.loadEvents()

        XCTAssertThrowsError(try viewModel.register(for: event.id)) {
            XCTAssertEqual($0 as? CampusError, .eventFull)
        }
    }

    func testUnknownEventRegistrationIsRejected() {
        let viewModel = CampusViewModel(
            service: MockEventService(events: [], shouldFail: false)
        )

        viewModel.loadEvents()

        XCTAssertThrowsError(try viewModel.register(for: UUID())) {
            XCTAssertEqual($0 as? CampusError, .eventNotFound)
        }
    }

    func testCancelRegistration() throws {
        let event = makeEvent()
        let viewModel = CampusViewModel(
            service: MockEventService(events: [event], shouldFail: false)
        )

        viewModel.loadEvents()
        try viewModel.register(for: event.id)
        viewModel.cancelRegistration(for: event.id)

        XCTAssertFalse(viewModel.events[0].isRegistered)
        XCTAssertEqual(viewModel.events[0].registeredCount, 2)
        XCTAssertEqual(viewModel.registrationCount, 0)
    }
}
