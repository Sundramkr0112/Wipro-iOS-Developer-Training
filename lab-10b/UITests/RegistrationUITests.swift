import XCTest

final class RegistrationUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testRegistrationFlowShowsSuccess() {
        let app = XCUIApplication()
        app.launch()

        let nameField = app.textFields["registration.name"]
        XCTAssertTrue(nameField.waitForExistence(timeout: 5))
        nameField.tap()
        nameField.typeText("Sundram Kumar")

        let emailField = app.textFields["registration.email"]
        XCTAssertTrue(emailField.waitForExistence(timeout: 5))
        emailField.tap()
        emailField.typeText("student@example.com")

        app.buttons["register.submit"].tap()

        let successMessage = app.staticTexts["registration.success"]
        XCTAssertTrue(successMessage.waitForExistence(timeout: 5))
        XCTAssertEqual(successMessage.label, "Registration successful!")
    }

    func testInvalidEmailShowsValidationError() {
        let app = XCUIApplication()
        app.launch()

        let nameField = app.textFields["registration.name"]
        XCTAssertTrue(nameField.waitForExistence(timeout: 5))
        nameField.tap()
        nameField.typeText("Sundram Kumar")

        let emailField = app.textFields["registration.email"]
        XCTAssertTrue(emailField.waitForExistence(timeout: 5))
        emailField.tap()
        emailField.typeText("invalid-email")

        app.buttons["register.submit"].tap()

        let errorMessage = app.staticTexts["registration.error"]
        XCTAssertTrue(errorMessage.waitForExistence(timeout: 5))
        XCTAssertEqual(errorMessage.label, "Please enter a valid email address.")
    }

    func testEmptyNameShowsValidationError() {
        let app = XCUIApplication()
        app.launch()

        let submitButton = app.buttons["register.submit"]
        XCTAssertTrue(submitButton.waitForExistence(timeout: 5))
        submitButton.tap()

        let errorMessage = app.staticTexts["registration.error"]
        XCTAssertTrue(errorMessage.waitForExistence(timeout: 5))
        XCTAssertEqual(errorMessage.label, "Please enter your name.")
    }
}
