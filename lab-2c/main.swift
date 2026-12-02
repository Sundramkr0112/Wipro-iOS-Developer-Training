import Foundation

protocol Displayable {
    func display() -> String
}

struct Student: Displayable {
    let name: String
    let marks: Double

    func display() -> String {
        return "Student: \(name), Marks: \(marks)"
    }
}

struct Course: Displayable {
    let title: String
    let duration: Int

    func display() -> String {
        return "Course: \(title), Duration: \(duration) weeks"
    }
}

extension String {
    var wordCount: Int {
        return split(separator: " ").count
    }

    func containsWord(_ word: String) -> Bool {
        return split(separator: " ").contains {
            $0.lowercased() == word.lowercased()
        }
    }
}

struct Stack<Element> {
    private var elements: [Element] = []

    var isEmpty: Bool {
        return elements.isEmpty
    }

    var count: Int {
        return elements.count
    }

    mutating func push(_ value: Element) {
        elements.append(value)
    }

    mutating func pop() -> Element? {
        return elements.popLast()
    }

    func peek() -> Element? {
        return elements.last
    }
}

protocol StackReadable {
    var count: Int { get }
}

extension Stack: StackReadable {}

func printDisplayable<T: Displayable>(_ item: T) {
    print(item.display())
}

func runChecks() {
    var passed = 0

    func check(_ condition: Bool, _ message: String) {
        if condition {
            passed += 1
            print("PASS: \(message)")
        } else {
            print("FAIL: \(message)")
        }
    }

    let student = Student(name: "Sundram", marks: 95)
    let course = Course(title: "Swift Programming", duration: 6)

    print("1. Protocol Conformance")
    printDisplayable(student)
    printDisplayable(course)

    print("\n2. String Extension")
    let sentence = "Swift makes programming interesting"
    print("Word count: \(sentence.wordCount)")
    print("Contains Swift: \(sentence.containsWord("Swift"))")

    check(sentence.wordCount == 4, "String word count")
    check(sentence.containsWord("Swift"), "String contains word")

    print("\n3. Generic Integer Stack")
    var intStack = Stack<Int>()
    intStack.push(10)
    intStack.push(20)
    intStack.push(30)

    check(intStack.count == 3, "Integer stack count")
    check(intStack.peek() == 30, "Integer stack peek")
    check(intStack.pop() == 30, "Integer stack pop")
    check(intStack.count == 2, "Integer stack count after pop")

    print("Remaining integer stack count: \(intStack.count)")

    print("\n4. Generic String Stack")
    var stringStack = Stack<String>()
    stringStack.push("Apple")
    stringStack.push("Banana")

    check(stringStack.peek() == "Banana", "String stack peek")
    check(stringStack.pop() == "Banana", "String stack pop")
    check(!stringStack.isEmpty, "String stack is not empty")

    print("\n5. Protocol-Constrained Generic Function")
    printDisplayable(student)
    printDisplayable(course)

    // This is intentionally invalid because Int does not conform to Displayable.
    // printDisplayable(42)

    print("\n6. StackReadable Protocol")
    check(intStack.count == 2, "Stack conforms to StackReadable")

    print("\nTests passed: \(passed)/10")
}

runChecks()
print("\nProgram completed.")


