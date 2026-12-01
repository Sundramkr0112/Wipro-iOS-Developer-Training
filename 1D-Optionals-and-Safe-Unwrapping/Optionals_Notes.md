# Lab 1D - Optionals and Safe Unwrapping

## Files
- `main.swift` contains the examples and program output logic.
- `Expected_Output.txt` contains a sample run.
- `Optionals_Notes.md` explains the techniques used.

## 1. Optional return value
The `marks(for:)` function returns `Int?`. It returns a mark when the student ID exists and `nil` when there is no matching record. This makes a missing result part of the function's return type.

## 2. if let
`if let` unwraps an optional only when it contains a value. The value is available inside the `if` block. The program uses it when displaying a student's marks.

## 3. guard let
`guard let` checks that a value exists before the rest of a function continues. If the value is missing, the `else` block runs and exits the function with `return`.

## 4. Optional chaining
The `?.` operator safely accesses a property through an optional value. If the optional contact details are missing, the result is `nil` instead of causing a crash.

## 5. Nil-coalescing
The `??` operator supplies a fallback value when an optional is `nil`. The phone number example uses a readable default message.

## Missing keys and empty text
A dictionary lookup returns an optional, so the missing student ID is handled with `if let`. Text input is trimmed and checked with `isEmpty`, so a blank or whitespace-only name gets a useful message.

## Force unwrap review
There are no force unwrap operators (`!`) in this source file. Optional values are handled using optional binding, optional chaining, or a fallback value.
