# Lab 10B Test Plan

| Test ID | Scenario | Expected result |
|---|---|---|
| UI-01 | Submit valid name and email | Success message is visible |
| UI-02 | Submit an invalid email | Email validation error is visible |
| UI-03 | Submit with an empty name | Name validation error is visible |

## Test design
- Launch a fresh application instance for each test.
- Locate fields and buttons through accessibility identifiers.
- Wait for controls and messages using XCTest existence checks.
- Avoid fixed sleep calls.
- Stop the test after the first failure.

## Execution status
Source code and test cases are prepared. Execution is pending on macOS with Xcode.
