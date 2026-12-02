import Foundation

public enum EventCategory: String, CaseIterable, Identifiable {
    case technical = "Technical"
    case cultural = "Cultural"
    case sports = "Sports"
    case academic = "Academic"

    public var id: String { rawValue }
}

public struct CampusEvent: Identifiable, Equatable {
    public let id: UUID
    public var title: String
    public var description: String
    public var category: EventCategory
    public var date: Date
    public var location: String
    public var capacity: Int
    public var registeredCount: Int
    public var isRegistered: Bool

    public init(
        id: UUID = UUID(),
        title: String,
        description: String,
        category: EventCategory,
        date: Date,
        location: String,
        capacity: Int,
        registeredCount: Int = 0,
        isRegistered: Bool = false
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.category = category
        self.date = date
        self.location = location
        self.capacity = capacity
        self.registeredCount = registeredCount
        self.isRegistered = isRegistered
    }

    public var spotsRemaining: Int {
        max(0, capacity - registeredCount)
    }

    public var isFull: Bool {
        registeredCount >= capacity
    }
}

public enum CampusError: Error, Equatable {
    case eventNotFound
    case eventFull
    case alreadyRegistered
    case invalidCapacity
    case dataUnavailable
}

public protocol EventService {
    func fetchEvents() throws -> [CampusEvent]
}

public struct SampleEventService: EventService {
    public init() {}

    public func fetchEvents() throws -> [CampusEvent] {
        let calendar = Calendar.current
        let today = Date()

        return [
            CampusEvent(
                title: "Hackathon 2026",
                description: "Build innovative software solutions with a team.",
                category: .technical,
                date: calendar.date(byAdding: .day, value: 3, to: today)!,
                location: "Computer Science Block",
                capacity: 100,
                registeredCount: 65
            ),
            CampusEvent(
                title: "Cultural Night",
                description: "Music, dance and student performances.",
                category: .cultural,
                date: calendar.date(byAdding: .day, value: 7, to: today)!,
                location: "Main Auditorium",
                capacity: 200,
                registeredCount: 120
            ),
            CampusEvent(
                title: "Football Tournament",
                description: "Inter-department football competition.",
                category: .sports,
                date: calendar.date(byAdding: .day, value: 10, to: today)!,
                location: "University Ground",
                capacity: 50,
                registeredCount: 50
            ),
            CampusEvent(
                title: "Research Seminar",
                description: "A seminar on research and innovation.",
                category: .academic,
                date: calendar.date(byAdding: .day, value: 14, to: today)!,
                location: "Seminar Hall",
                capacity: 80,
                registeredCount: 20
            )
        ]
    }
}
