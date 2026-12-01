# Lab 1E: Classes, Structs, ARC, and Memory

## Objective
Compare value types and reference types and observe how ownership affects the lifetime of class instances.

## Tasks and observations

### 1. Course struct and CourseManager class
- `Course` is a struct, so it is a value type.
- `CourseManager` is a class, so it is a reference type.
- The manager stores a `Course` value.

### 2. Copy behaviour
- A `Course` value is copied when assigned to another variable. Changing the copy does not change the original.
- Assigning a class instance to another variable copies the reference, not the object. Both variables point to the same instance, so a change through one reference is visible through the other.

### 3. Teacher and Classroom
- `Classroom` strongly owns its `teacher` property.
- `Teacher` keeps a `weak` reference to its classroom.
- This avoids a strong ownership cycle. `weak` is appropriate because the classroom can be released while the teacher still exists, so the reference must be optional.

### 4. Strong reference cycle and fix
- In `createStrongCycle()`, the closure stored by `CourseReport` strongly captures `self`.
- The object owns the closure, and the closure owns the object. This creates a strong reference cycle, so setting the outside variable to `nil` does not release the instance.
- In `createSafeReport()`, `[weak self]` makes the closure's reference non-owning. The object can then be released when its external strong reference is removed.
- The example uses `weak` rather than `unowned` because the object may be gone when the closure runs. `unowned` would be unsafe if that happened.

### 5. Value/reference semantics and ARC
- Value semantics means working with an independent value after assignment. Structs and enums normally provide value semantics.
- Reference semantics means multiple variables can refer to the same class instance.
- Automatic Reference Counting (ARC) manages the lifetime of class instances by tracking strong references. When no strong references remain, the instance is deallocated.
- ARC does not mean every value is stored on the stack. Swift's value/reference distinction describes copying and identity behaviour, not a universal stack-versus-heap rule. The compiler decides storage details.

## Extension: deinit logging
The `Teacher`, `Classroom`, and `CourseReport` classes include `deinit` messages. These messages help observe when instances are released. The strong-cycle example intentionally does not print its `deinit` message, while the weak-capture example should print it when the scope ends.

## Expected observation
- The struct copy has a different title from the original.
- Both `CourseManager` variables show the modified course title and compare as the same instance.
- The weak Teacher/Classroom relationship allows both objects to be released when the `do` scope ends.
- The strong-cycle `CourseReport` remains retained by its closure.
- The weak-capture `CourseReport` is released after its last strong reference is removed.

## Running
Run this file in a Swift environment with:

```bash
swift main.swift
```

This source was prepared for the lab. It has not been compiled in this environment.
