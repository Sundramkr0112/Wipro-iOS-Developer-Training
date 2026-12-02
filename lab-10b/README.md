# Lab 10B: XCUITest UI Automation

## Objective
Automate the student registration journey and verify visible application results.

## Application
The sample SwiftUI application contains:
- Student name field
- Email field
- Register button
- Successful registration message
- Input validation messages

## Accessibility Identifiers

| Element | Identifier |
|---|---|
| Name field | registration.name |
| Email field | registration.email |
| Register button | register.submit |
| Success message | registration.success |
| Error message | registration.error |

## UI Test Cases

1. testRegistrationSuccessfullySubmitsForm
   - Launches the app.
   - Enters a valid name and email.
   - Taps Register.
   - Verifies the success message.

2. testRegistrationShowsErrorForEmptyName
   - Leaves the name empty.
   - Enters a valid email.
   - Taps Register.
   - Verifies the name validation error.

3. testRegistrationShowsErrorForInvalidEmail
   - Enters a name and invalid email.
   - Taps Register.
   - Verifies the email validation error.

## Unit Testing vs UI Testing

| Unit Testing | UI Testing |
|---|---|
| Tests individual functions or components | Tests complete user interactions |
| Usually runs quickly | Usually takes longer |
| Tests logic and calculations | Tests screens, buttons and navigation |
| Often uses isolated test data | Interacts with the running application |

## Execution in Xcode

1. Open the iOS project in Xcode on macOS.
2. Add the files in the App folder to the application target.
3. Ensure Lab10BApp.swift is the only @main entry point for this sample app.
4. Create an iOS UI Testing Bundle target.
5. Add RegistrationUITests.swift to that UI test target.
6. Set the UI test target's Target Application to the app.
7. Select an iPhone simulator.
8. Press Command + U to run the tests.

## Expected Result

All three UI tests should pass:
- Valid registration displays a success message.
- Empty name displays a validation error.
- Invalid email displays a validation error.

The tests use waitForExistence rather than fixed sleep delays.
