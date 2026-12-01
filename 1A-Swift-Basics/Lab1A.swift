import Foundation

// LAB 1A: Swift Basics, Variables, Types, and Operators

struct StudentResult {
    let total: Int
    let average: Double
    let percentage: Double
    let isPassed: Bool
    let grade: String
    let isValid: Bool
}

// Reusable function for calculating the student's result.
func calculateResult(marks: [Int], attendance: Double) -> StudentResult {
    // A student must have exactly five subject marks.
    // Every subject mark and attendance value must be between 0 and 100.
    let marksAreValid = marks.count == 5 && marks.allSatisfy { $0 >= 0 && $0 <= 100 }
    let attendanceIsValid = attendance >= 0 && attendance <= 100

    guard marksAreValid && attendanceIsValid else {
        return StudentResult(
            total: 0,
            average: 0,
            percentage: 0,
            isPassed: false,
            grade: "INVALID INPUT",
            isValid: false
        )
    }

    var total = 0
    for mark in marks {
        total += mark
    }

    let average = Double(total) / Double(marks.count)
    let percentage = average

    // Passing requires at least 33 marks in every subject.
    let isPassed = marks.allSatisfy { $0 >= 33 }

    let grade: String
    if !isPassed {
        grade = "F"
    } else if average >= 90 {
        grade = "A+"
    } else if average >= 80 {
        grade = "A"
    } else if average >= 70 {
        grade = "B"
    } else if average >= 60 {
        grade = "C"
    } else if average >= 50 {
        grade = "D"
    } else {
        grade = "E"
    }

    return StudentResult(
        total: total,
        average: average,
        percentage: percentage,
        isPassed: isPassed,
        grade: grade,
        isValid: true
    )
}

// MARK: - Task 1: Store student information

let studentName: String = "Rahul Sharma"
let rollNumber: Int = 101
let subjectNames: [String] = ["English", "Mathematics", "Science", "Computer", "Social Studies"]
let marks: [Int] = [85, 90, 78, 88, 92]
let attendance: Double = 95.0

// MARK: - Task 2: Calculate total, average, percentage, and pass/fail

let result = calculateResult(marks: marks, attendance: attendance)

print("========== STUDENT REPORT ==========")
print("Name: \(studentName)")
print("Roll Number: \(rollNumber)")
print("Attendance: \(attendance)%")
print("------------------------------------")

if result.isValid {
    print("Subject Marks:")
    for index in 0..<subjectNames.count {
        print("\(subjectNames[index]): \(marks[index])")
    }

    print("------------------------------------")
    print("Total Marks: \(result.total) / 500")
    print("Average: \(String(format: "%.2f", result.average))")
    print("Percentage: \(String(format: "%.2f", result.percentage))%")
    print("Result: \(result.isPassed ? "PASS" : "FAIL")")
    print("Grade: \(result.grade)")
} else {
    print("Invalid marks or attendance. Please enter values from 0 to 100.")
}

// MARK: - Task 3: Demonstrate Swift operators

let firstNumber: Int = 20
let secondNumber: Int = 10

print("\n========== OPERATOR DEMONSTRATION ==========")

// Arithmetic operators
print("Addition: \(firstNumber + secondNumber)")
print("Subtraction: \(firstNumber - secondNumber)")
print("Multiplication: \(firstNumber * secondNumber)")
print("Division: \(firstNumber / secondNumber)")
print("Remainder: \(firstNumber % secondNumber)")

// Comparison operators
print("20 is greater than 10: \(firstNumber > secondNumber)")
print("20 is equal to 10: \(firstNumber == secondNumber)")

// Logical operators
let hasPassed = true
let attendanceIsSufficient = attendance >= 75
print("Passed AND attendance at least 75%: \(hasPassed && attendanceIsSufficient)")
print("Passed OR attendance at least 75%: \(hasPassed || attendanceIsSufficient)")
print("NOT passed: \(!hasPassed)")

// Compound assignment operators
var score = 50
score += 10
print("After += 10: \(score)")
score -= 5
print("After -= 5: \(score)")
score *= 2
print("After *= 2: \(score)")

// Nil-coalescing operator
let optionalNickname: String? = nil
let displayName = optionalNickname ?? studentName
print("Display name using ?? : \(displayName)")

// MARK: - Task 4: if/else and switch

let gradeForSwitch: String
if result.isValid {
    gradeForSwitch = result.grade
} else {
    gradeForSwitch = "INVALID INPUT"
}

switch gradeForSwitch {
case "A+":
    print("Grade description: Outstanding")
case "A":
    print("Grade description: Excellent")
case "B":
    print("Grade description: Very Good")
case "C":
    print("Grade description: Good")
case "D":
    print("Grade description: Satisfactory")
case "E":
    print("Grade description: Pass")
case "F":
    print("Grade description: Needs Improvement")
default:
    print("Grade description: Cannot be calculated")
}

// MARK: - Task 5: Boundary-value validation and test cases

let testCases: [(name: String, marks: [Int], attendance: Double)] = [
    ("Normal marks", [85, 90, 78, 88, 92], 95),
    ("All marks at 100", [100, 100, 100, 100, 100], 100),
    ("All marks at 0", [0, 0, 0, 0, 0], 80),
    ("One subject below passing mark", [80, 75, 32, 90, 85], 90),
    ("Minimum passing marks", [33, 33, 33, 33, 33], 75),
    ("Attendance above 100", [80, 80, 80, 80, 80], 101),
    ("Negative attendance", [80, 80, 80, 80, 80], -1),
    ("Subject mark above 100", [80, 80, 101, 80, 80], 90),
    ("Incorrect number of subjects", [80, 80, 80, 80], 90)
]

print("\n========== TEST CASES ==========")
for (index, test) in testCases.enumerated() {
    let testResult = calculateResult(marks: test.marks, attendance: test.attendance)

    if testResult.isValid {
        print("\(index + 1). \(test.name) | Total: \(testResult.total) | Average: \(String(format: "%.2f", testResult.average)) | Result: \(testResult.isPassed ? "PASS" : "FAIL") | Grade: \(testResult.grade) | VALID")
    } else {
        print("\(index + 1). \(test.name) | INVALID INPUT")
    }
}
