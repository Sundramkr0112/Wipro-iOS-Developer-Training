import Foundation

// R1: Student marks lookup returns an optional value
let studentMarks: [Int: Int] = [
    101: 85,
    102: 92,
    103: 76,
    104: 68
]

func findMarks(studentID: Int) -> Int? {
    return studentMarks[studentID]
}

print("STUDENT MARKS LOOKUP")

if let marks = findMarks(studentID: 102) {
    print("Student 102 Marks:", marks)
} else {
    print("Student not found")
}

if let marks = findMarks(studentID: 999) {
    print("Student 999 Marks:", marks)
} else {
    print("Student 999 not found")
}

// R2: if let
print("\nIF LET EXAMPLE")

if let marks = findMarks(studentID: 101) {
    print("Marks found:", marks)
}

// R2: guard let
func displayStudentMarks(studentID: Int) {
    guard let marks = findMarks(studentID: studentID) else {
        print("GUARD LET: Student not found")
        return
    }

    print("GUARD LET: Student marks =", marks)
}

print("\nGUARD LET EXAMPLE")
displayStudentMarks(studentID: 103)
displayStudentMarks(studentID: 999)

// R2: Optional chaining
struct Address {
    var city: String
}

struct StudentProfile {
    var name: String
    var address: Address?
    var phone: String?
}

let profile = StudentProfile(
    name: "Sundram",
    address: Address(city: "Mathura"),
    phone: nil
)

let city = profile.address?.city
print("\nOPTIONAL CHAINING:", city ?? "Address unavailable")

// R2: Nil-coalescing operator
let phone = profile.phone ?? "Phone number not provided"
print("NIL COALESCING:", phone)

// R3: Missing dictionary key
print("\nMISSING DICTIONARY KEY")

if let marks = findMarks(studentID: 500) {
    print("Marks:", marks)
} else {
    print("No record exists for student ID 500")
}

// R3: Empty text field handling
func validateName(_ name: String?) -> String {
    guard let name = name,
          !name.trimmingCharacters(in: .whitespaces).isEmpty else {
        return "Name cannot be empty"
    }

    return "Welcome, \(name)"
}

print("\nEMPTY TEXT FIELD")
print(validateName(""))
print(validateName("Sundram"))

// R4: Safe optional handling
func safeAverage(_ marks: [Int]) -> Double? {
    guard !marks.isEmpty else {
        return nil
    }

    let total = marks.reduce(0, +)
    return Double(total) / Double(marks.count)
}

print("\nSAFE AVERAGE")

if let average = safeAverage([80, 90, 100]) {
    print("Average:", average)
} else {
    print("No marks available")
}

if let average = safeAverage([]) {
    print("Average:", average)
} else {
    print("Cannot calculate average for empty marks")
}
