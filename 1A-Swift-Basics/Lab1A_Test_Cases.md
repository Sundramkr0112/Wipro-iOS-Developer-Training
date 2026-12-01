# Wipro iOS Developer Training
## Lab 1A: Swift Basics, Variables, Types, and Operators

### Test table

| No. | Input marks (5 subjects) | Attendance | Expected output |
|---:|---|---:|---|
| 1 | 85, 90, 78, 88, 92 | 95% | Total 433, average 86.60, 86.60%, PASS, Grade A |
| 2 | 100, 100, 100, 100, 100 | 100% | Total 500, average 100.00, PASS, Grade A+ |
| 3 | 0, 0, 0, 0, 0 | 80% | Total 0, average 0.00, FAIL, Grade F |
| 4 | 80, 75, 32, 90, 85 | 90% | Total 362, average 72.40, FAIL, Grade F |
| 5 | 33, 33, 33, 33, 33 | 75% | Total 165, average 33.00, PASS, Grade E |
| 6 | 80, 80, 80, 80, 80 | 101% | INVALID INPUT |
| 7 | 80, 80, 80, 80, 80 | -1% | INVALID INPUT |
| 8 | 80, 80, 101, 80, 80 | 90% | INVALID INPUT |
| 9 | 80, 80, 80, 80 (only 4 subjects) | 90% | INVALID INPUT |

### Grading rules used

- A student passes when every subject mark is at least 33.
- A+: average 90–100
- A: average 80–89.99
- B: average 70–79.99
- C: average 60–69.99
- D: average 50–59.99
- E: average 33–49.99
- F: at least one subject mark is below 33.
- Marks and attendance must be between 0 and 100.
- The lab brief does not specify a minimum attendance requirement, so attendance is validated but is not used to decide academic pass/fail.

### Explanation of variables and constants

- `let` declares a constant. Use it for values that should not change, such as the student's name and roll number.
- `var` declares a variable. Use it for values that may change, such as the running total.
- `String` stores text.
- `Int` stores whole numbers.
- `Double` stores decimal numbers, such as attendance and average.
- `[Int]` stores a collection of integer marks.
- `Bool` stores `true` or `false`.
- `String?` is an optional string, which may contain text or `nil`.
- `??` supplies a default value when an optional is `nil`.

### Task completion checklist

- [x] Task 1: Store name, roll number, five subject marks, and attendance.
- [x] Task 2: Calculate total, average, percentage, and pass/fail.
- [x] Task 3: Demonstrate arithmetic, comparison, logical, compound-assignment, and nil-coalescing operators.
- [x] Task 4: Use `if/else` and `switch` for grade and formatted output.
- [x] Task 5: Validate 0, 100, failing marks, invalid attendance, invalid marks, and incorrect subject count.
- [x] Optional extension: Reusable `calculateResult` function and variable explanation.

### Submission

Submit:
1. `Lab1A.swift`
2. `Lab1A_Test_Cases.md`

The code uses a sample student record. You can replace the name, roll number, marks, and attendance with your own practice data before running it.
