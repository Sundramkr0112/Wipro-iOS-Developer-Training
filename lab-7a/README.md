# Lab 7A: UIKit Profile Form

## Objective
Create a student profile form using UIKit and Auto Layout.

## Form fields
- Name
- Email
- Course
- Submit button

## Requirements covered

1. Uses UIViewController and UIKit controls.
2. Uses Auto Layout constraints rather than fixed screen coordinates.
3. Validates required fields.
4. Performs basic email format validation.
5. Shows validation errors inline.
6. Displays a success alert after valid submission.
7. Configures email keyboard and text content type.
8. Adds accessibility labels to input fields.
9. Supports keyboard navigation using the Return key.
10. Dismisses the keyboard when tapping outside the fields.

## Layout

The form uses a vertical UIStackView and safe-area constraints. It does not depend on a fixed screen width or fixed screen coordinates.

## Test cases

| Test | Expected result |
|---|---|
| All fields empty | Required fields error |
| Name missing | Required fields error |
| Invalid email | Email validation error |
| Valid name, email and course | Success alert |
| Tap outside keyboard | Keyboard dismissed |
| Press Return in name field | Focus moves to email |
| Press Return in email field | Focus moves to course |

## Run in Xcode

1. Create a new iOS UIKit project.
2. Add `ProfileFormViewController.swift`.
3. Set `ProfileFormViewController` as the initial view controller.
4. Run the project in an iOS simulator.
5. Test in two simulator sizes, such as a standard iPhone and a smaller iPhone.
6. Capture screenshots in portrait orientation.

## Screenshots required

Save actual simulator screenshots in a `Screenshots` folder:
- `profile-form-large.png`
- `profile-form-small.png`
- `profile-form-validation.png`

Do not submit fabricated screenshots. These must be captured from the running Xcode simulator.

Note: Xcode and the iOS simulator require macOS.
