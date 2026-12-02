import Foundation

struct Student {
    let name: String
    let marks: Double
}

let students = [
    Student(name: "Ravi", marks: 85),
    Student(name: "Priya", marks: 96),
    Student(name: "Aman", marks: 92),
    Student(name: "Neha", marks: 92),
    Student(name: "Karan", marks: 85)
]

print("1. Students Sorted by Marks and Name")

let sortedStudents = students.sorted {
    if $0.marks == $1.marks {
        return $0.name < $1.name
    }
    return $0.marks > $1.marks
}

for student in sortedStudents {
    print("\(student.name): \(student.marks)")
}

print("\n2. Completion Closure")

func loadStudent(completion: () -> Void) {
    print("Loading student data...")
    completion()
}

loadStudent {
    print("Student data loaded successfully.")
}

print("\n3. Trailing Closure and Shorthand Arguments")

let numbers = [1, 2, 3, 4, 5]

let doubled = numbers.map { $0 * 2 }
print("Doubled numbers: \(doubled)")

let explicitDoubled = numbers.map { number in
    number * 2
}
print("Using explicit parameter: \(explicitDoubled)")

print("\n4. Counter Closure")

func makeCounter() -> () -> Int {
    var count = 0

    return {
        count += 1
        return count
    }
}

let counter = makeCounter()
print("Counter: \(counter())")
print("Counter: \(counter())")
print("Counter: \(counter())")

print("The closure captures and retains its own count variable.")

print("\n5. Avoiding Retain Cycles")

class DownloadManager {
    var onCompletion: (() -> Void)?

    func startDownload() {
        onCompletion = { [weak self] in
            guard let self = self else {
                print("Download manager no longer exists.")
                return
            }

            print("Download completed for \(type(of: self)).")
        }

        onCompletion?()
    }
}

let manager = DownloadManager()
manager.startDownload()

print("\n6. Retry Helper")

enum DemoError: Error {
    case failed
}

func retry(
    attempts: Int,
    operation: () throws -> Bool
) -> Bool {
    for _ in 0..<attempts {
        do {
            if try operation() {
                return true
            }
        } catch {
            continue
        }
    }

    return false
}

var attemptCount = 0

let success = retry(attempts: 3) {
    attemptCount += 1
    return attemptCount == 2
}

print("Retry successful: \(success)")
print("Attempts used: \(attemptCount)")

print("\nProgram completed.")
