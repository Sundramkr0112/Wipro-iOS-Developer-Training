import Foundation

var courses = ["Swift", "Java", "Python", "UIKit", "SwiftUI"]

print("INITIAL COURSES:", courses)

// R1: Add a course
courses.append("iOS Development")
print("\nAFTER ADD:", courses)

// R1: Remove a course
courses.removeAll { $0 == "UIKit" }
print("AFTER REMOVE:", courses)

// R1: Sort courses
courses.sort()
print("SORTED COURSES:", courses)

// R1: Filter courses
let filteredCourses = courses.filter {
    $0.localizedCaseInsensitiveContains("Swift")
}
print("SWIFT COURSES:", filteredCourses)

// R1: Search for a course
let searchCourse = "Java"
if let foundCourse = courses.first(where: {
    $0.localizedCaseInsensitiveCompare(searchCourse) == .orderedSame
}) {
    print("SEARCH RESULT:", foundCourse)
} else {
    print("COURSE NOT FOUND")
}

// R2: Set removes duplicate student IDs
let studentIDs = [101, 102, 103, 101, 104, 102, 105]
let uniqueStudentIDs = Set(studentIDs)

print("\nORIGINAL STUDENT IDs:", studentIDs)
print("UNIQUE STUDENT IDs:", uniqueStudentIDs.sorted())
print("UNIQUE COUNT:", uniqueStudentIDs.count)

// R3: Dictionary maps student IDs to marks
let studentMarks = [
    101: 85,
    102: 92,
    103: 67,
    104: 78,
    105: 95,
    106: 42
]

print("\nSTUDENT MARKS:", studentMarks.sorted { $0.key < $1.key })

// Find topper
if let topper = studentMarks.max(by: { $0.value < $1.value }) {
    print("TOPPER: Student \(topper.key), Marks: \(topper.value)")
}

// Find students below 50 marks
let failedStudents = studentMarks.filter { $0.value < 50 }

print("STUDENTS BELOW 50:")
for (id, marks) in failedStudents.sorted(by: { $0.key < $1.key }) {
    print("Student \(id): \(marks)")
}

// R4: Enum with switch
enum TaskPriority {
    case low
    case medium
    case high
    case critical
}

func priorityLabel(_ priority: TaskPriority) -> String {
    switch priority {
    case .low:
        return "Low Priority"
    case .medium:
        return "Medium Priority"
    case .high:
        return "High Priority"
    case .critical:
        return "Critical: Immediate Attention Required"
    }
}

let priorities: [TaskPriority] = [
    .low, .medium, .high, .critical
]

print("\nTASK PRIORITIES:")
for priority in priorities {
    print(priorityLabel(priority))
}

// Extension: Enum with associated values
enum APIResult {
    case success(data: String)
    case failure(message: String)
}

func displayAPIResult(_ result: APIResult) {
    switch result {
    case .success(let data):
        print("API SUCCESS:", data)
    case .failure(let message):
        print("API ERROR:", message)
    }
}

print("\nAPI RESULT:")
displayAPIResult(.success(data: "Courses loaded successfully"))
displayAPIResult(.failure(message: "Network unavailable"))
