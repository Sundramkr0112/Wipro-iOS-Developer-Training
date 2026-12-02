# Milestone 1: Swift Foundations

## Objective

Demonstrate fundamental Swift programming concepts through a gradebook, generic data structure, memory management and error handling.

## R1: Gradebook

Implemented a Gradebook structure using:
- Arrays to store student names.
- Dictionaries to store student marks.
- Optional values to handle missing marks safely.
- Optional binding to safely display results.
- Reduce to calculate the class average.

## R2: Generic Stack

Created a reusable Stack<Element> structure.

Operations:
- push(): Adds an element.
- pop(): Removes and returns the top element.
- peek(): Returns the top element without removing it.
- count: Returns the number of elements.
- isEmpty: Checks whether the stack is empty.

Demonstrated the same generic Stack with Int and String.

## R3: Retain Cycle

Created a Course class containing a closure.

A strong reference from the closure back to the class could create a retain cycle.

Fixed it using [weak self] in the closure capture list. This prevents the closure from strongly retaining the Course instance.

The deinit method demonstrates when the object is released.

## R4: Error Handling

Created StudentValidationError with two cases:
- emptyName
- invalidMarks

The validateStudent function uses throws and throw to report invalid input.

The checkStudent function uses do-catch to handle both errors separately.

## R5: Viva Preparation

See VivaNotes.md for explanations of:
- Struct vs Class
- Protocol vs Inheritance
- map, filter and reduce

## How to Run

On a Mac with Swift installed:

swift main.swift

## Expected Learning Outcomes

- Work with arrays and dictionaries.
- Handle optional values safely.
- Understand generic data structures.
- Prevent retain cycles using weak references.
- Create and handle custom errors.
- Explain important Swift fundamentals.
