import Foundation

struct Transaction {
    let category: String
    let amount: Double
    let isExpense: Bool
}

struct Student {
    let name: String
    let marks: Double
}

func calculateMean(of numbers: [Double]) -> Double? {
    guard !numbers.isEmpty else { return nil }
    return numbers.reduce(0, +) / Double(numbers.count)
}

func findMaximum(in numbers: [Double]) -> Double? {
    return numbers.max()
}

func isValidEmail(_ email: String) -> Bool {
    let parts = email.split(separator: "@")
    guard parts.count == 2 else { return false }
    return !parts[0].isEmpty &&
        parts[1].contains(".") &&
        !parts[1].hasPrefix(".") &&
        !parts[1].hasSuffix(".") &&
        !email.contains(" ")
}

func formatDisplayName(firstName: String, lastName: String) -> String {
    let first = firstName.trimmingCharacters(in: .whitespacesAndNewlines)
    let last = lastName.trimmingCharacters(in: .whitespacesAndNewlines)
    return "\(first.capitalized) \(last.capitalized)"
        .trimmingCharacters(in: .whitespaces)
}

func totalExpenses(from transactions: [Transaction]) -> Double {
    transactions
        .filter { $0.isExpense }
        .map { $0.amount }
        .reduce(0, +)
}

func totalExpensesUsingLoop(from transactions: [Transaction]) -> Double {
    var total = 0.0
    for transaction in transactions {
        if transaction.isExpense {
            total += transaction.amount
        }
    }
    return total
}

func spendingByCategory(from transactions: [Transaction]) -> [String: Double] {
    transactions.filter { $0.isExpense }.reduce(into: [String: Double]()) {
        result, transaction in
        result[transaction.category, default: 0] += transaction.amount
    }
}

func sortStudents(_ students: [Student]) -> [Student] {
    students.sorted {
        if $0.marks == $1.marks {
            return $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending
        }
        return $0.marks > $1.marks
    }
}

func printTest(_ name: String, _ passed: Bool) {
    print("\(passed ? "PASS" : "FAIL") - \(name)")
}

print("LAB 2A: FUNCTIONS AND HIGHER-ORDER FUNCTIONS")

let marks = [82.0, 91.0, 76.0, 91.0, 88.0]

print("\n1. Reusable Functions")
print("Mean: \(calculateMean(of: marks) ?? 0)")
print("Maximum: \(findMaximum(in: marks) ?? 0)")
print("Valid email: \(isValidEmail("student@example.com"))")
print("Invalid email: \(isValidEmail("studentexample.com"))")
print("Display name: \(formatDisplayName(firstName: "sundram", lastName: "KUMAR"))")

let transactions = [
    Transaction(category: "Food", amount: 250, isExpense: true),
    Transaction(category: "Travel", amount: 120, isExpense: true),
    Transaction(category: "Food", amount: 180, isExpense: true),
    Transaction(category: "Salary", amount: 5000, isExpense: false),
    Transaction(category: "Books", amount: 300, isExpense: true)
]

print("\n2. Higher-Order Functions")
let expenses = transactions.filter { $0.isExpense }
let amounts = expenses.map { $0.amount }
print("Expense count: \(expenses.count)")
print("Expense amounts: \(amounts)")
print("Total using filter, map and reduce: \(totalExpenses(from: transactions))")
print("Total using loop: \(totalExpensesUsingLoop(from: transactions))")

print("\n3. Spending by Category")
for category in spendingByCategory(from: transactions).keys.sorted() {
    print("\(category): \(spendingByCategory(from: transactions)[category] ?? 0)")
}

let students = [
    Student(name: "Ravi", marks: 85),
    Student(name: "Aman", marks: 92),
    Student(name: "Karan", marks: 85),
    Student(name: "Priya", marks: 96),
    Student(name: "Neha", marks: 92)
]

print("\n4. Students Sorted by Marks and Name")
for student in sortStudents(students) {
    print("\(student.name): \(student.marks)")
}

print("\n5. Test Table")
printTest("Mean calculation", calculateMean(of: [10, 20, 30]) == 20)
printTest("Empty mean", calculateMean(of: []) == nil)
printTest("Maximum calculation", findMaximum(in: [4, 9, 2]) == 9)
printTest("Empty maximum", findMaximum(in: []) == nil)
printTest("Valid email", isValidEmail("user@example.com"))
printTest("Invalid email", !isValidEmail("userexample.com"))
printTest("Display name", formatDisplayName(firstName: "john", lastName: "DOE") == "John Doe")
printTest("Expense total", totalExpenses(from: transactions) == 850)
printTest("Loop and functional totals match", totalExpenses(from: transactions) == totalExpensesUsingLoop(from: transactions))
printTest("Student sorting", sortStudents(students).map { $0.name } == ["Priya", "Aman", "Neha", "Karan", "Ravi"])

print("\nProgram completed.")
