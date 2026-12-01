import Foundation

// MARK: - 1. Struct (value type) and class (reference type)

struct Course {
    var title: String
    var durationInWeeks: Int
}

final class CourseManager {
    var course: Course

    init(course: Course) {
        self.course = course
    }
}

// MARK: - 2. Copy and modify each type

var originalCourse = Course(title: "Swift Foundations", durationInWeeks: 4)
var copiedCourse = originalCourse
copiedCourse.title = "Advanced Swift"

print("STRUCT COPY")
print("Original course: \(originalCourse.title)")
print("Copied course: \(copiedCourse.title)")

let originalManager = CourseManager(
    course: Course(title: "iOS Development", durationInWeeks: 6)
)
let copiedManager = originalManager
copiedManager.course.title = "Advanced iOS Development"

print("\nCLASS COPY")
print("Original manager course: \(originalManager.course.title)")
print("Copied manager course: \(copiedManager.course.title)")
print("Both manager variables refer to the same object: \(originalManager === copiedManager)")

// MARK: - 3. Teacher and Classroom ownership

final class Teacher {
    let name: String
    weak var classroom: Classroom?

    init(name: String) {
        self.name = name
    }

    deinit {
        print("Teacher \(name) released")
    }
}

final class Classroom {
    let roomName: String
    var teacher: Teacher?

    init(roomName: String) {
        self.roomName = roomName
    }

    deinit {
        print("Classroom \(roomName) released")
    }
}

print("\nWEAK REFERENCE DEMO")
do {
    let classroom = Classroom(roomName: "Room A")
    let teacher = Teacher(name: "Asha")
    classroom.teacher = teacher
    teacher.classroom = classroom

    print("Teacher's classroom: \(teacher.classroom?.roomName ?? "Not assigned")")
    print("Classroom's teacher: \(classroom.teacher?.name ?? "Not assigned")")
}

// MARK: - 4. Strong reference cycle with a closure, then fix it

final class CourseReport {
    let courseName: String
    var printReport: (() -> Void)?

    init(courseName: String) {
        self.courseName = courseName
    }

    func createStrongCycle() {
        // The closure strongly captures self, creating a retain cycle.
        printReport = {
            print("Report for \(self.courseName)")
        }
    }

    func createSafeReport() {
        // [weak self] prevents the closure from keeping this object alive.
        printReport = { [weak self] in
            guard let self = self else {
                print("The course report is no longer available")
                return
            }
            print("Report for \(self.courseName)")
        }
    }

    deinit {
        print("CourseReport for \(courseName) released")
    }
}

print("\nRETAIN CYCLE DEMO")
do {
    var report: CourseReport? = CourseReport(courseName: "Memory Management")
    report?.createStrongCycle()
    report = nil
    print("Strong-cycle object is still retained by its closure.")
}

print("\nWEAK CAPTURE FIX")
do {
    var report: CourseReport? = CourseReport(courseName: "Safe Closures")
    report?.createSafeReport()
    report?.printReport?()
    report = nil
    print("The weak-capture object can now be released.")
}

// MARK: - 5. Value semantics, reference semantics, and ARC

print("\nMEMORY NOTES")
print("Struct values have value semantics: assigning one creates an independent value.")
print("Class instances have reference semantics: assigning a class variable copies its reference.")
print("ARC tracks strong references to class instances and releases an instance when its strong reference count reaches zero.")
print("Value types are not guaranteed to live on the stack; storage depends on compiler and runtime implementation.")
