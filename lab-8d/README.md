# Lab 8D: SwiftUI Layout and Form Interaction

## Objective
Build an event registration form using SwiftUI layout and input controls.

## Features
- Form divided into logical Sections.
- Text fields for name and email.
- Picker for event selection.
- Toggle for event updates.
- Terms acceptance toggle.
- Input validation.
- Register button disabled until required inputs are valid.
- Success alert after submission.
- Registration preview updates as the user types.

## Layout concepts
- NavigationStack provides navigation structure.
- Form groups related controls.
- Section separates form areas.
- VStack and HStack can be used to arrange custom content.
- Padding and spacing improve readability.
- LabeledContent displays preview information.

## Validation rules
1. Name cannot be empty.
2. Email must contain an @ symbol and a domain with a dot.
3. Terms must be accepted.
4. The Register button remains disabled until all rules pass.
5. Invalid submission displays an error message.

Note: This is basic client-side email validation, not a complete email verification system.

## Testing in Xcode
1. Run on an iOS simulator.
2. Try submitting with empty fields.
3. Enter an invalid email.
4. Enter a valid name and email but leave terms unchecked.
5. Accept terms and verify the Register button becomes enabled.
6. Change the selected event and updates toggle.
7. Submit and verify the success alert.
8. Test long names and small simulator screens.

## Requirement mapping
- R1: Text fields, picker, toggles and submit button.
- R2: Form, Section and grouped layout.
- R3: Validation feedback.
- R4: Disabled submit button for incomplete input.
- R5: Success confirmation.
- R6: Dynamic registration preview.
