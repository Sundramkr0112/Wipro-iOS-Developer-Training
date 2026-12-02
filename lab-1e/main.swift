import Foundation

// R1: Struct and class definitions

struct Course {
    var name: String
    var duration: Int
}

class CourseManager {
    var courseName: String

    init(courseName: String) {
        self.courseName = courseName
    }
}

print("STRUCT VALUE SEMANTICS")

// R2: Struct creates an independent copy
var originalCourse = Course(name: "Swift", duration: 30)
var copiedCourse = originalCourse

copiedCourse.name = "iOS Development"
copiedCourse.duration = 45

print("Original:", originalCourse.name, originalCourse.duration)
print("Copy:", copiedCourse.name, copiedCourse.duration)

// R2: Class copies share the same instance
print("\nCLASS REFERENCE SEMANTICS")

let originalManager = CourseManager(courseName: "Swift")
let copiedManager = originalManager

copiedManager.courseName = "Advanced Swift"

print("Original manager:", originalManager.courseName)
print("Copied manager:", copiedManager.courseName)

// R3: Related reference types using weak references
class Teacher {
    let name: String
    weak var classroom: Classroom?

    init(name: String) {
        self.name = name
    }

    deinit {
        print("Teacher deallocated:", name)
    }
}

class Classroom {
    let roomName: String
    var teacher: Teacher?

    init(roomName: String) {
        self.roomName = roomName
    }

    deinit {
        print("Classroom deallocated:", roomName)
    }
}

print("\nWEAK REFERENCE EXAMPLE")

var classroom: Classroom? = Classroom(roomName: "Room A")
var teacher: Teacher? = Teacher(name: "Mr. Vishal")

classroom?.teacher = teacher
teacher?.classroom = classroom

print("Classroom:", classroom?.roomName ?? "Unavailable")
print("Teacher:", classroom?.teacher?.name ?? "Unavailable")

teacher = nil
classroom = nil

// R4: Strong reference cycle using a closure
class ClosureOwner {
    let name: String
    var onAction: (() -> Void)?

    init(name: String) {
        self.name = name
        print("Created:", name)
    }

    func createStrongCycle() {
        onAction = {
            print("Strong closure:", self.name)
        }
    }

    func createWeakCapture() {
        onAction = { [weak self] in
            guard let self = self else {
                print("Owner no longer exists")
                return
            }

            print("Weak closure:", self.name)
        }
    }

    deinit {
        print("Deallocated:", name)
    }
}

print("\nSTRONG REFERENCE CYCLE EXAMPLE")

var strongOwner: ClosureOwner? = ClosureOwner(name: "StrongOwner")
strongOwner?.createStrongCycle()

// The closure strongly retains the owner.
// Clear the closure to break the cycle.
strongOwner?.onAction = nil
strongOwner = nil

print("\nWEAK CAPTURE EXAMPLE")

var weakOwner: ClosureOwner? = ClosureOwner(name: "WeakOwner")
weakOwner?.createWeakCapture()
weakOwner = nil

// R5: ARC explanation
print("\nMEMORY MANAGEMENT")
print("ARC manages the lifetime of class instances.")
print("Strong references keep instances alive.")
print("Weak references do not keep instances alive.")
print("Capture lists can prevent closure reference cycles.")
