# Lab 2B: Closures

## Objective
Understand Swift closures, trailing closure syntax, captured values, and memory management.

## Requirements Covered

1. Students are sorted using a closure. Marks are sorted in descending order and names alphabetically when marks are equal.
2. A completion closure runs after a simulated loading operation.
3. Trailing closure syntax and shorthand argument names are demonstrated. An explicit parameter example is also included.
4. A counter closure captures and maintains its own count variable between calls.
5. A weak self capture list is used to avoid a strong reference cycle.
6. A retry helper accepts a throwing operation closure and retries it a limited number of times.

## Key Concepts

- A closure is a self-contained block of functionality.
- Trailing closure syntax places the closure outside the function parentheses.
- `$0` represents the first shorthand closure argument.
- Capturing allows a closure to use variables from its surrounding scope.
- `[weak self]` prevents a closure from strongly retaining its owning object.

## Expected Result

- Students appear in descending marks order.
- Completion message is printed.
- Doubled numbers are displayed.
- Counter prints 1, 2, and 3.
- Weak capture example completes.
- Retry succeeds on the second attempt.

## Platform
Swift
