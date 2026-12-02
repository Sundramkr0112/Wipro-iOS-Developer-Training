# Lab 3: Compare UIKit and SwiftUI

## Objective

Understand the differences between imperative UI construction in UIKit and declarative UI construction in SwiftUI.

## Application

This lab implements the same Student Greeting screen using both frameworks.

The screen contains:
1. A title label.
2. A name text field.
3. A Submit button.
4. A result label.

## Files

- `SwiftUIImplementation.swift`: SwiftUI implementation using @State.
- `UIKitImplementation.swift`: UIKit implementation using UILabel, UITextField, UIButton, UIStackView and Auto Layout.
- `Comparison.md`: Framework comparison and recommendation.
- `README.md`: Project documentation.

## Requirements Covered

### R1: Same screen in both frameworks
Both implementations provide a title, text field, button and result label.

### R2: SwiftUI state management
The SwiftUI implementation uses @State to store the name and result. Pressing Submit updates the result automatically.

### R3: UIKit action handling
The UIKit implementation connects the button using addTarget and updates the result label inside an action method.

### R4: Comparison
Comparison.md explains code size, state updates, layout, previews and interoperability.

### R5: Recommendation
The comparison includes recommendations for choosing UIKit or SwiftUI.

## Expected Behaviour

Initial screen:
- Title: Student Greeting App
- Placeholder: Enter your name
- Button: Submit
- Result: Your result will appear here

After entering Sundram and pressing Submit:

SwiftUI:
Hello, Sundram! Welcome to SwiftUI.

UIKit:
Hello, Sundram! Welcome to UIKit.

If the field is empty, both implementations display a validation message.

## Screenshots

Capture these screenshots after running the two implementations in Xcode:

1. `screenshots/swiftui-screen.png`
2. `screenshots/uikit-screen.png`

The screenshots should show the initial screen and the result after submitting a name.

## How to Run

These are separate Swift source implementations intended for an iOS app project.

1. Open an iOS project in Xcode on macOS.
2. Add SwiftUIImplementation.swift to the project.
3. Add UIKitImplementation.swift to the project.
4. Set the SwiftUI app entry point to display SwiftUIScreen for the SwiftUI version.
5. For the UIKit version, configure UIKitScreenViewController as the initial view controller.
6. Run each implementation in the iOS Simulator.

## Learning Outcome

This lab demonstrates the difference between imperative and declarative UI programming and explains when each framework is appropriate.
