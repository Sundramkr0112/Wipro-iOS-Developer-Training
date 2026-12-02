import XCTest
@testable import Lab10ACore

private enum MockServiceError: Error, LocalizedError, Sendable {
    case unavailable

    var errorDescription: String? {
        "Mock service unavailable"
    }
}

private struct MockTaskService: TaskService {
    let shouldFail: Bool

    func fetchTasks() async throws -> [TaskItem] {
        if shouldFail {
            throw MockServiceError.unavailable
        }

        return [
            TaskItem(id: 10, title: "Mock task one", isCompleted: false),
            TaskItem(id: 20, title: "Mock task two", isCompleted: true)
        ]
    }
}

final class GradeCalculatorTests: XCTestCase {

    func testGradeAAtNinetyMarks() {
        XCTAssertEqual(GradeCalculator.grade(for: 90), .A)
    }

    func testGradeBAtEightyMarks() {
        XCTAssertEqual(GradeCalculator.grade(for: 80), .B)
    }

    func testGradeCAtSeventyMarks() {
        XCTAssertEqual(GradeCalculator.grade(for: 70), .C)
    }

    func testGradeDAtSixtyMarks() {
        XCTAssertEqual(GradeCalculator.grade(for: 60), .D)
    }

    func testZeroMarksReceivesGradeF() {
        XCTAssertEqual(GradeCalculator.grade(for: 0), .F)
    }

    func testMarksAboveOneHundredAreRejected() {
        XCTAssertNil(GradeCalculator.grade(for: 101))
    }

    func testNegativeMarksAreRejected() {
        XCTAssertNil(GradeCalculator.grade(for: -1))
    }

    func testValidRegistrationForm() {
        XCTAssertEqual(
            FormValidator.validate(name: "Sundram", email: "student@example.com"),
            .valid
        )
    }

    func testEmptyNameIsRejected() {
        XCTAssertEqual(
            FormValidator.validate(name: "   ", email: "student@example.com"),
            .emptyName
        )
    }

    func testInvalidEmailIsRejected() {
        XCTAssertEqual(
            FormValidator.validate(name: "Student", email: "invalid-email"),
            .invalidEmail
        )
    }

    @MainActor
    func testViewModelAddsTask() {
        let viewModel = TaskViewModel(service: MockTaskService(shouldFail: false))

        let result = viewModel.addTask(title: "  Study Swift  ")

        XCTAssertTrue(result)
        XCTAssertEqual(viewModel.tasks.count, 1)
        XCTAssertEqual(viewModel.tasks.first?.title, "Study Swift")
    }

    @MainActor
    func testViewModelRejectsEmptyTask() {
        let viewModel = TaskViewModel(service: MockTaskService(shouldFail: false))

        let result = viewModel.addTask(title: "   ")

        XCTAssertFalse(result)
        XCTAssertTrue(viewModel.tasks.isEmpty)
    }

    @MainActor
    func testViewModelTogglesTaskCompletion() {
        let viewModel = TaskViewModel(service: MockTaskService(shouldFail: false))
        _ = viewModel.addTask(title: "Test task")

        viewModel.toggleTask(id: 1)

        XCTAssertEqual(viewModel.tasks.first?.isCompleted, true)
    }

    @MainActor
    func testViewModelLoadsMockTasks() async {
        let viewModel = TaskViewModel(service: MockTaskService(shouldFail: false))

        await viewModel.loadTasks()

        XCTAssertEqual(viewModel.tasks.count, 2)
        XCTAssertEqual(viewModel.tasks.first?.title, "Mock task one")
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.errorMessage)
    }

    @MainActor
    func testViewModelHandlesServiceFailure() async {
        let viewModel = TaskViewModel(service: MockTaskService(shouldFail: true))

        await viewModel.loadTasks()

        XCTAssertTrue(viewModel.tasks.isEmpty)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertEqual(viewModel.errorMessage, "Mock service unavailable")
    }
}
