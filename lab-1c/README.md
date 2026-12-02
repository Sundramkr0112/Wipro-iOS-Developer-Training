# Lab 1C: Collections and Enums

## Objective
Use Swift Array, Set, Dictionary, and Enum to manage related data.

## R1: Array
The program:
- Adds a new course using append().
- Removes UIKit using removeAll().
- Sorts courses using sort().
- Filters courses using filter().
- Searches for Java using first(where:).

An Array is best when:
- Order matters.
- Duplicate values are allowed.
- Elements need to be added, removed, or modified.

## R2: Set
The program stores student IDs in a Set.

A Set automatically removes duplicate values.

A Set is best when:
- Every value must be unique.
- Fast membership checking is important.
- Order is not important.

## R3: Dictionary
The program maps student IDs to marks.

It finds:
- The student with the highest marks.
- Students scoring below 50.

A Dictionary is best when:
- Data is stored as key-value pairs.
- Values need to be retrieved using a unique key.
- Fast lookup by key is required.

## R4: Enum
TaskPriority contains:
- low
- medium
- high
- critical

A switch statement converts each case into a readable label.

An enum is best when a value must be selected from a fixed set of options.

## Extension: Associated Values
APIResult has two cases:
- success(data:)
- failure(message:)

Associated values allow each enum case to carry additional information.

## Expected Output

INITIAL COURSES: ["Swift", "Java", "Python", "UIKit", "SwiftUI"]

AFTER ADD: ["Swift", "Java", "Python", "UIKit", "SwiftUI", "iOS Development"]

AFTER REMOVE: ["Swift", "Java", "Python", "SwiftUI", "iOS Development"]

SORTED COURSES: ["Java", "Python", "Swift", "SwiftUI", "iOS Development"]

SWIFT COURSES: ["Swift", "SwiftUI"]

SEARCH RESULT: Java

ORIGINAL STUDENT IDs: [101, 102, 103, 101, 104, 102, 105]

UNIQUE STUDENT IDs: [101, 102, 103, 104, 105]

UNIQUE COUNT: 5

TOPPER: Student 105, Marks: 95

STUDENTS BELOW 50:
Student 106: 42

TASK PRIORITIES:
Low Priority
Medium Priority
High Priority
Critical: Immediate Attention Required

API SUCCESS: Courses loaded successfully
API ERROR: Network unavailable

## How to Run

On macOS with Swift installed:

swift main.swift

On Windows, Swift CLI execution may not be available. The source is prepared for execution on a Swift-supported environment.
