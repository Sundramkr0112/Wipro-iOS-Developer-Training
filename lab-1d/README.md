# Lab 1D: Optionals and Safe Unwrapping

## Objective
Handle missing values safely in Swift without unnecessary force unwrapping.

## R1: Optional Return Value

The function findMarks(studentID:) returns Int?.

It returns:
- An integer when the student ID exists.
- nil when the student ID is missing.

## R2: Optional Handling Techniques

### if let
Safely unwraps an optional when a value exists.

### guard let
Checks that an optional contains a value and exits early when it does not.

### Optional Chaining
Uses ?. to access a property of an optional object safely.

### Nil-Coalescing
Uses ?? to provide a default value when an optional is nil.

## R3: Missing Values

The program handles:
- A missing student ID.
- An empty or whitespace-only name.
- A missing address.
- A missing phone number.

It displays readable messages instead of crashing.

## R4: Force Unwrapping

No force unwrap operator (!) is used to extract optional values.

The program uses:
- if let
- guard let
- Optional chaining
- Nil-coalescing

## Extension: Student Profile

StudentProfile contains:
- Required name.
- Optional address.
- Optional phone number.

## Expected Output

STUDENT MARKS LOOKUP
Student 102 Marks: 92
Student 999 not found

IF LET EXAMPLE
Marks found: 85

GUARD LET EXAMPLE
GUARD LET: Student marks = 76
GUARD LET: Student not found

OPTIONAL CHAINING: Mathura
NIL COALESCING: Phone number not provided

MISSING DICTIONARY KEY
No record exists for student ID 500

EMPTY TEXT FIELD
Name cannot be empty
Welcome, Sundram

SAFE AVERAGE
Average: 90.0
Cannot calculate average for empty marks

## How to Run

Run with Swift installed:

swift main.swift

## Conclusion

Swift optionals help represent missing data safely. Optional binding, chaining and nil-coalescing prevent unexpected crashes and make code easier to maintain.
