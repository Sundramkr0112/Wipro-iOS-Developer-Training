import Foundation

// R1: Gradebook using arrays, dictionaries and safe optionals

struct Gradebook {
    var students: [String] = []
    var marks: [String: Int] = [:]

    mutating func addStudent(name: String, mark: Int) {
        students.append(name)
        marks[name] = mark
    }

    func getMark(for name: String) -> Int? {
        return marks[name]
    }

    func calculateAverage() -> Double? {
        guard !marks.isEmpty else {
            return nil
        }

        let total = marks.values.reduce(0, +)
        return Double(total) / Double(marks.count)
    }

    func displayResults() {
        for student in students {
            if let mark = getMark(for: student) {
                print("\(student): \(mark)")
            } else {
                print("\(student): Marks unavailable")
            }
        }

        if let average = calculateAverage() {
            print("Class Average: \(average)")
        } else {
            print("No marks available.")
        }
    }
}

print("========== R1: GRADEBOOK ==========")

var gradebook = Gradebook()
gradebook.addStudent(name: "Aman", mark: 85)
gradebook.addStudent(name: "Riya", mark: 92)
gradebook.addStudent(name: "Rahul", mark: 76)
gradebook.displayResults()

if let missingMark = gradebook.getMark(for: "Sundram") {
    print("Sundram's mark: \(missingMark)")
} else {
    print("Sundram's marks are not available.")
}


// R2: Generic Stack demonstrated with two element types

struct Stack<Element> {
    private var items: [Element] = []

    mutating func push(_ item: Element) {
        items.append(item)
    }

    mutating func pop() -> Element? {
        return items.popLast()
    }

    func peek() -> Element? {
        return items.last
    }

    var count: Int {
        return items.count
    }

    var isEmpty: Bool {
        return items.isEmpty
    }
}

print("\n========== R2: GENERIC STACK ==========")

var numberStack = Stack<Int>()
numberStack.push(10)
numberStack.push(20)
numberStack.push(30)

print("Integer stack top: \(numberStack.peek() ?? 0)")
print("Popped integer: \(numberStack.pop() ?? 0)")
print("Integer stack count: \(numberStack.count)")

var nameStack = Stack<String>()
nameStack.push("Aman")
nameStack.push("Riya")
nameStack.push("Rahul")

print("String stack top: \(nameStack.peek() ?? "Empty")")
print("Popped name: \(nameStack.pop() ?? "Empty")")
print("String stack count: \(nameStack.count)")


// R3: Retain cycle and its solution using weak self

class Course {
    let title: String
    var completion: (() -> Void)?

    init(title: String) {
        self.title = title
    }

    func start() {
        completion = { [weak self] in
            guard let self = self else {
                return
            }
            print("Completed course: \(self.title)")
        }
    }

    deinit {
        print("Course object released: \(title)")
    }
}

print("\n========== R3: RETAIN CYCLE FIX ==========")

var course: Course? = Course(title: "Swift Foundations")
course?.start()
course?.completion?()
course = nil

print("Course reference released.")


// R4: Throwing validation function with two distinct errors

enum StudentValidationError: Error {
    case emptyName
    case invalidMarks
}

func validateStudent(name: String, marks: Int) throws -> String {
    guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
        throw StudentValidationError.emptyName
    }

    guard marks >= 0 && marks <= 100 else {
        throw StudentValidationError.invalidMarks
    }

    return "\(name) is valid with \(marks) marks."
}

func checkStudent(name: String, marks: Int) {
    do {
        let message = try validateStudent(name: name, marks: marks)
        print(message)
    } catch StudentValidationError.emptyName {
        print("Error: Student name cannot be empty.")
    } catch StudentValidationError.invalidMarks {
        print("Error: Marks must be between 0 and 100.")
    } catch {
        print("Unexpected error.")
    }
}

print("\n========== R4: ERROR HANDLING ==========")

checkStudent(name: "Sundram", marks: 90)
checkStudent(name: "", marks: 85)
checkStudent(name: "Aman", marks: 120)


// R1: Demonstrate map, filter and reduce

print("\n========== HIGHER-ORDER FUNCTIONS ==========")

let numbers = [1, 2, 3, 4, 5]

let doubled = numbers.map { $0 * 2 }
let evenNumbers = numbers.filter { $0 % 2 == 0 }
let total = numbers.reduce(0, +)

print("Original numbers: \(numbers)")
print("Doubled numbers: \(doubled)")
print("Even numbers: \(evenNumbers)")
print("Sum: \(total)")
