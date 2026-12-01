import Foundation

// Lab 1D: Optionals and Safe Unwrapping

let marksByStudentID: [Int: Int] = [
    101: 86,
    102: 74,
    103: 92,
    104: 58
]

// 1. A student may or may not have a marks entry.
func marks(for studentID: Int) -> Int? {
    return marksByStudentID[studentID]
}

print("1. LOOK UP MARKS")
if let marks = marks(for: 103) {
    print("Student 103 scored \(marks) marks.")
} else {
    print("Marks are not available for this student.")
}

// A missing ID returns nil, not a crash.
if let marks = marks(for: 999) {
    print("Student 999 scored \(marks) marks.")
} else {
    print("No marks record found for student 999.")
}

// 2. if let: use the value only when it exists.
print("\n2. IF LET")
let selectedStudentID = 102
if let selectedMarks = marks(for: selectedStudentID) {
    print("Marks found using if let: \(selectedMarks)")
}

// guard let: leave a function early if a value is missing.
func printStudentResult(studentID: Int) {
    guard let studentMarks = marks(for: studentID) else {
        print("guard let: cannot show result; student ID \(studentID) was not found.")
        return
    }

    print("guard let: student \(studentID) has \(studentMarks) marks.")
}

print("\n3. GUARD LET")
printStudentResult(studentID: 101)
printStudentResult(studentID: 500)

// 3. Optional chaining: safely read a property from an optional object.
struct StudentProfile {
    let name: String
    let contact: ContactDetails?
}

struct ContactDetails {
    let city: String
}

let profileWithAddress = StudentProfile(
    name: "Aarav",
    contact: ContactDetails(city: "Mathura")
)
let profileWithoutAddress = StudentProfile(name: "Riya", contact: nil)

print("\n4. OPTIONAL CHAINING")
let city = profileWithAddress.contact?.city
print("Aarav's city: \(city ?? "Not provided")")

let missingCity = profileWithoutAddress.contact?.city
print("Riya's city: \(missingCity ?? "Not provided")")

// 4. Nil-coalescing: provide a fallback when an optional is nil.
print("\n5. NIL-COALESCING")
let optionalPhoneNumber: String? = nil
let phoneNumber = optionalPhoneNumber ?? "Phone number not added"
print(phoneNumber)

// An empty text field should also be handled without force-unwrapping.
let enteredName = "   "
let cleanedName = enteredName.trimmingCharacters(in: .whitespacesAndNewlines)

if cleanedName.isEmpty {
    print("Name field is empty. Please enter your name.")
} else {
    print("Entered name: \(cleanedName)")
}

// A non-empty value is handled normally.
let anotherName = "Sundram"
let trimmedName = anotherName.trimmingCharacters(in: .whitespacesAndNewlines)
if trimmedName.isEmpty {
    print("Name field is empty.")
} else {
    print("Name entered: \(trimmedName)")
}
