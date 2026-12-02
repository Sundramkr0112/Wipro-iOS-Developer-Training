# Lab 2D: Error Handling in Swift

## Objective
Learn how to handle errors safely using Swift error-handling techniques.

## Concepts Covered

1. Custom errors using an enum conforming to Error.
2. Throwing functions using throws and throw.
3. Handling errors using do-catch.
4. Optional-based error handling.
5. Result-based error handling.
6. Handling simulated network failures.
7. Preventing invalid input from crashing the program.

## Implementation

The student registration function validates the student's name, marks, and ID.

Invalid inputs generate meaningful errors. The program handles these errors using do-catch instead of terminating unexpectedly.

The program also demonstrates Optional and Result approaches to validation.

## Expected Behaviour

- Valid student details should register successfully.
- Empty names should generate an error.
- Marks outside 0 to 100 should generate an error.
- Non-positive IDs should generate an error.
- Invalid marks should be handled safely.
- Network failures should display a user-friendly message.

## How to Run

If Swift is installed:

swift main.swift
