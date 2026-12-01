import Foundation

// Lab 1C: Collections and Enums

// 1. Array: keep the course list in the order we want to display it.
var courses = ["Swift", "Python", "Java", "iOS Development"]

print("1. ARRAY")
print("Starting courses: \(courses)")

courses.append("Data Structures")
print("After adding a course: \(courses)")

if let index = courses.firstIndex(of: "Java") {
    courses.remove(at: index)
}
print("After removing Java: \(courses)")

courses.sort()
print("Sorted courses: \(courses)")

let coursesWithS = courses.filter { $0.lowercased().hasPrefix("s") }
print("Courses starting with S: \(coursesWithS)")

let searchCourse = "Swift"
if courses.contains(searchCourse) {
    print("Search for \(searchCourse): found")
} else {
    print("Search for \(searchCourse): not found")
}

// 2. Set: student IDs should be unique.
print("\n2. SET")
let submittedIDs = [101, 102, 103, 102, 104, 101, 105, 103]
let uniqueIDs = Set(submittedIDs)
print("All submitted IDs: \(submittedIDs)")
print("Unique student IDs: \(uniqueIDs.sorted())")
print("Unique student count: \(uniqueIDs.count)")

// 3. Dictionary: each student ID is linked to one mark.
print("\n3. DICTIONARY")
let studentMarks = [
    101: 86,
    102: 74,
    103: 92,
    104: 58,
    105: 67
]

if let topper = studentMarks.max(by: { $0.value < $1.value }) {
    print("Topper: ID \(topper.key), marks \(topper.value)")
}

let passThreshold = 70
let belowThreshold = studentMarks
    .filter { $0.value < passThreshold }
    .sorted { $0.key < $1.key }

print("Students scoring below \(passThreshold):")
if belowThreshold.isEmpty {
    print("None")
} else {
    for (studentID, marks) in belowThreshold {
        print("ID \(studentID): \(marks)")
    }
}

// Dictionary lookup is also safe when an ID is missing.
let lookupID = 999
if let marks = studentMarks[lookupID] {
    print("Marks for ID \(lookupID): \(marks)")
} else {
    print("No marks found for ID \(lookupID)")
}

// 4. Enum: use a fixed set of priority values.
print("\n4. ENUM")
enum TaskPriority {
    case low
    case medium
    case high
    case urgent
}

func priorityLabel(_ priority: TaskPriority) -> String {
    switch priority {
    case .low:
        return "Low priority - do it when there is time"
    case .medium:
        return "Medium priority - plan this task"
    case .high:
        return "High priority - complete it soon"
    case .urgent:
        return "Urgent - handle this first"
    }
}

let priorities: [TaskPriority] = [.low, .medium, .high, .urgent]
for priority in priorities {
    print(priorityLabel(priority))
}

// Optional extension: an enum can carry extra information.
print("\n5. ENUM WITH ASSOCIATED VALUES")
enum RequestResult {
    case success(data: String)
    case failure(message: String)
}

func showResult(_ result: RequestResult) {
    switch result {
    case .success(let data):
        print("Request completed: \(data)")
    case .failure(let message):
        print("Request failed: \(message)")
    }
}

showResult(.success(data: "Student list loaded"))
showResult(.failure(message: "Server is not responding"))
