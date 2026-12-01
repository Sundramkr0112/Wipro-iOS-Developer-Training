# Lab 1C - Collections and Enums

## Files
- `main.swift` contains the complete Swift program.
- `Expected_Output.txt` shows a sample run.
- `Collection_Notes.md` explains the collection choices.

## What the program does
1. Uses an Array to add, remove, sort, filter and search course names.
2. Uses a Set to remove repeated student IDs and count the unique IDs.
3. Uses a Dictionary to connect student IDs with marks, find the highest mark and list students below 70.
4. Uses a `TaskPriority` enum and `switch` to print a readable message for each priority.
5. Includes an optional enum example with associated values for success and failure.

## Why each collection fits
- **Array:** Use it when order matters or when items may repeat. It is useful for a course list.
- **Set:** Use it when each value should appear only once. It is useful for unique student IDs.
- **Dictionary:** Use it when each key points to a value. It is useful for looking up marks using a student ID.

## Enum
An enum represents a small, fixed group of related choices. Here, a task can have one of four priorities. The `switch` handles each case.

The `RequestResult` enum uses associated values. A success case carries data, while a failure case carries an error message.

## Small implementation choices
- `firstIndex(of:)` is checked with `if let` before removing an item.
- Dictionary lookup uses optional binding, because the requested key might not exist.
- Dictionary results are sorted by student ID before printing so the output is consistent.
