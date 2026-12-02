# Lab 10B: XCUITest UI Automation

## Objective
Automate the student registration journey and verify visible application behaviour.

## Application files
- `Sources/Lab10BApp.swift`: SwiftUI application entry point.
- `Sources/RegistrationView.swift`: Registration form, validation, and success state.
- `UITests/RegistrationUITests.swift`: Automated UI tests.

## Requirements covered
1. Enter valid form data and verify the success message.
2. Use accessibility identifiers to locate form controls.
3. Verify invalid email validation.
4. Verify empty-name validation.
5. Use `waitForExistence(timeout:)` instead of fixed delays.

## Run in Xcode
1. Open Xcode on a Mac and create a new iOS App project named `Lab10B`.
2. Select SwiftUI for the interface and Swift for the language.
3. Add `Lab10BApp.swift` and `RegistrationView.swift` to the application target.
4. If the project already has an `@main` app file, keep only one app entry point.
5. Add a **UI Testing Bundle** target from File > New > Target.
6. Add `RegistrationUITests.swift` to the UI test target.
7. Select an iPhone simulator and run the UI test target with Product > Test (Command+U).

## Expected results
- Valid name and email: registration success message appears.
- Invalid email: email validation message appears.
- Empty name: name validation message appears.

## Unit test vs UI test
A unit test checks a small part of the code independently, such as a function or validation rule.

A UI test launches the application and interacts with visible controls like a real user. It checks whether the complete user journey works.

## Evidence
After running tests in Xcode:
1. Open the Test navigator.
2. Confirm all three UI tests pass.
3. Capture a screenshot showing the passing tests.
4. Save the genuine screenshot as `Documentation/XCTest_Passing_Results.png`.

No test screenshot is included because successful execution must be verified in Xcode.
