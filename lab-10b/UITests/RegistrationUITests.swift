import XCTest

final class RegistrationUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testRegistrationSuccessfullySubmitsForm() {
        let app = XCUIApplication()
        app.launch()

        let nameField = app.textFields["registration.name"]
        let emailField = app.textFields["registration.email"]

        XCTAssertTrue(nameField.waitForExistence(timeout: 5))
        nameField.tap()
        nameField.typeText("Sundram Kumar")

        emailField.tap()
        emailField.typeText("student@example.com")

        app.buttons["register.submit"].tap()

        let successMessage = app.staticTexts["registration.success"]
        XCTAssertTrue(successMessage.waitForExistence(timeout: 5))
        XCTAssertTrue(successMessage.label.contains("Registration successful"))
    }

    func testRegistrationShowsErrorForEmptyName() {
        let app = XCUIApplication()
        app.launch()

        let emailField = app.textFields["registration.email"]
        XCTAssertTrue(emailField.waitForExistence(timeout: 5))

        emailField.tap()
        emailField.typeText("student@example.com")

        app.buttons["register.submit"].tap()

        let errorMessage = app.staticTexts["registration.error"]
        XCTAssertTrue(errorMessage.waitForExistence(timeout: 5))
        XCTAssertEqual(errorMessage.label, "Name is required.")
    }

    func testRegistrationShowsErrorForInvalidEmail() {
        let app = XCUIApplication()
        app.launch()

        let nameField = app.textFields["registration.name"]
        let emailField = app.textFields["registration.email"]

        XCTAssertTrue(nameField.waitForExistence(timeout: 5))

        nameField.tap()
        nameField.typeText("Sundram")

        emailField.tap()
        emailField.typeText("invalid-email")

        app.buttons["register.submit"].tap()

        let errorMessage = app.staticTexts["registration.error"]
        XCTAssertTrue(errorMessage.waitForExistence(timeout: 5))
        XCTAssertEqual(errorMessage.label, "Enter a valid email address.")
    }
}
