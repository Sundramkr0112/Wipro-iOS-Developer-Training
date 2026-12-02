import Foundation

enum Grade: String, Equatable {
    case A
    case B
    case C
    case D
    case F
}

struct GradeCalculator {
    static func grade(for marks: Int) -> Grade? {
        guard (0...100).contains(marks) else {
            return nil
        }

        switch marks {
        case 90...100: return .A
        case 80..<90: return .B
        case 70..<80: return .C
        case 60..<70: return .D
        default: return .F
        }
    }
}

enum FormValidationResult: Equatable {
    case valid
    case emptyName
    case invalidEmail
}

struct FormValidator {
    static func validate(name: String, email: String) -> FormValidationResult {
        let cleanedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleanedName.isEmpty else {
            return .emptyName
        }

        let parts = cleanedEmail.split(separator: "@", omittingEmptySubsequences: false)

        guard parts.count == 2,
              !parts[0].isEmpty,
              parts[1].contains("."),
              !parts[1].hasPrefix("."),
              !parts[1].hasSuffix(".") else {
            return .invalidEmail
        }

        return .valid
    }
}

struct TaskItem: Identifiable, Equatable, Sendable {
    let id: Int
    let title: String
    var isCompleted: Bool
}

protocol TaskService: Sendable {
    func fetchTasks() async throws -> [TaskItem]
}

struct SampleTaskService: TaskService {
    func fetchTasks() async throws -> [TaskItem] {
        [
            TaskItem(id: 1, title: "Complete Swift basics", isCompleted: true),
            TaskItem(id: 2, title: "Practice XCTest", isCompleted: false)
        ]
    }
}

@MainActor
final class TaskViewModel {
    private let service: any TaskService

    private(set) var tasks: [TaskItem] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    init(service: any TaskService) {
        self.service = service
    }

    func addTask(title: String) -> Bool {
        let cleanedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleanedTitle.isEmpty else {
            return false
        }

        let nextID = (tasks.map(\.id).max() ?? 0) + 1

        tasks.append(
            TaskItem(id: nextID, title: cleanedTitle, isCompleted: false)
        )

        return true
    }

    func toggleTask(id: Int) {
        guard let index = tasks.firstIndex(where: { $0.id == id }) else {
            return
        }

        tasks[index].isCompleted.toggle()
    }

    func loadTasks() async {
        isLoading = true
        errorMessage = nil

        do {
            tasks = try await service.fetchTasks()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
