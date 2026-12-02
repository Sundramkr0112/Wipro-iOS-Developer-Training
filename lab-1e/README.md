# Lab 1E: Classes, Structs, ARC and Memory Management

## Objective
Understand Swift value types, reference types and automatic reference counting.

## R1: Struct and Class
- Course is a struct.
- CourseManager is a class.

## R2: Value and Reference Semantics

### Struct
A struct is a value type. Assigning it to another variable creates an independent value copy.

Changing the copy does not change the original.

### Class
A class is a reference type. Assigning it to another variable copies the reference to the same instance.

Changing the object through one reference is visible through the other.

## R3: Weak References

Teacher and Classroom are related reference types.

- Classroom strongly retains its Teacher.
- Teacher weakly references its Classroom.
- The weak reference prevents a strong reference cycle.

## R4: Strong Reference Cycle and Closure Capture

A closure that captures self strongly can keep its owner alive.

The example creates this situation and then clears the closure to break the cycle.

The weak capture example uses [weak self] so the closure does not strongly retain its owner.

## R5: ARC and Memory

ARC means Automatic Reference Counting.

- Strong references retain class instances.
- An instance is deallocated when its strong reference count reaches zero.
- Weak references do not increase the strong reference count.
- Unowned references are also non-owning, but should only be used when the referenced object is guaranteed to remain alive.
- deinit runs when a class instance is deallocated.

Structs and classes are value and reference types respectively. It is incorrect to assume that every struct always lives on the stack or every class always lives on the heap. Storage depends on compiler optimizations and context.

## Extension: Deinitialization

The Teacher, Classroom and ClosureOwner classes use deinit to log when instances are released.

## Expected Output

STRUCT VALUE SEMANTICS
Original: Swift 30
Copy: iOS Development 45

CLASS REFERENCE SEMANTICS
Original manager: Advanced Swift
Copied manager: Advanced Swift

WEAK REFERENCE EXAMPLE
Classroom: Room A
Teacher: Mr. Vishal
Teacher deallocated: Mr. Vishal
Classroom deallocated: Room A

STRONG REFERENCE CYCLE EXAMPLE
Created: StrongOwner
Deallocated: StrongOwner

WEAK CAPTURE EXAMPLE
Created: WeakOwner
Deallocated: WeakOwner

MEMORY MANAGEMENT
ARC manages the lifetime of class instances.
Strong references keep instances alive.
Weak references do not keep instances alive.
Capture lists can prevent closure reference cycles.

## How to Run

Run with Swift installed:

swift main.swift

Note: The expected output is illustrative. Verify actual output on a Mac with Swift installed.

## Conclusion

Structs provide value semantics, classes provide reference semantics, and ARC manages class instance memory. Weak references and closure capture lists help prevent memory leaks.
