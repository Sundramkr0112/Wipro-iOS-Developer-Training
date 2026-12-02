import Foundation

enum ValidationError: Error {
    case emptyName
    case invalidMark
    case invalidID
}

struct Student {
    let name: String
    let mark: Double
    let id: Int
}

func registerStudent(name: String, mark: Double, id: Int) throws -> Student {
    guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
        throw ValidationError.emptyName
    }

    guard mark >= 0 && mark <= 100 else {
        throw ValidationError.invalidMark
    }

    guard id > 0 else {
        throw ValidationError.invalidID
    }

    return Student(name: name, mark: mark, id: id)
}

func showRegistration(name: String, mark: Double, id: Int) {
    do {
        let student = try registerStudent(name: name, mark: mark, id: id)
        print("Registration successful: \(student.name), Mark: \(student.mark), ID: \(student.id)")
    } catch ValidationError.emptyName {
        print("Error: Student name cannot be empty.")
    } catch ValidationError.invalidMark {
        print("Error: Marks must be between 0 and 100.")
    } catch ValidationError.invalidID {
        print("Error: Student ID must be positive.")
    } catch {
        print("Unknown registration error.")
    }
}

func validateMarkOptional(_ mark: Double) -> Bool? {
    guard mark >= 0 && mark <= 100 else {
        return nil
    }
    return true
}

func validateMarkResult(_ mark: Double) -> Result<Double, ValidationError> {
    guard mark >= 0 && mark <= 100 else {
        return .failure(.invalidMark)
    }
    return .success(mark)
}

enum NetworkError: Error {
    case serverUnavailable
}

func fetchStudentData() -> Result<String, NetworkError> {
    return .failure(.serverUnavailable)
}

func networkMessage() -> String {
    switch fetchStudentData() {
    case .success(let data):
        return "Data received: \(data)"
    case .failure:
        return "Unable to connect. Please try again later."
    }
}

var passed = 0

func check(_ condition: Bool, _ message: String) {
    if condition {
        passed += 1
        print("PASS: \(message)")
    } else {
        print("FAIL: \(message)")
    }
}

print("STUDENT REGISTRATION")

showRegistration(name: "Rahul", mark: 85, id: 101)
showRegistration(name: "", mark: 85, id: 102)
showRegistration(name: "Aman", mark: 120, id: 103)
showRegistration(name: "Ravi", mark: 75, id: -1)

print("\nOPTIONAL ERROR HANDLING")

check(validateMarkOptional(85) == true, "Valid mark returns true")
check(validateMarkOptional(120) == nil, "Invalid mark returns nil")

print("\nRESULT ERROR HANDLING")

let validResult = validateMarkResult(90)
let invalidResult = validateMarkResult(150)

check(validResult == .success(90), "Valid mark returns success")
check(invalidResult == .failure(.invalidMark), "Invalid mark returns failure")

print("\nNETWORK ERROR HANDLING")
print(networkMessage())

print("\nTEST SUMMARY")
print("Tests passed: \(passed)/4")
