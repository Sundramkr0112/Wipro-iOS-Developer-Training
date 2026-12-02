# Lab 2C: Protocols, Extensions and Generics

## Objective
Learn protocol conformance, extensions, generic types, and constrained generic functions.

## Requirements Covered

1. Displayable protocol is implemented by Student and Course.
2. String extension provides wordCount and containsWord helpers.
3. Generic Stack<Element> supports push, pop, peek, count, and isEmpty.
4. A protocol-constrained generic function accepts only Displayable values.
5. An extension cannot add stored properties. A new type is needed when independent stored state is required.
6. Stack conforms to StackReadable and works with both Int and String.

## Tests
The program includes eight assertions covering string extensions, integer and string stacks, and protocol conformance.

## Important Concepts

- Protocols define requirements that conforming types must implement.
- Extensions add functionality to existing types.
- Generics allow reusable code with different data types.
- A constrained generic function accepts only types satisfying its protocol constraint.
- Extensions cannot add stored instance properties.

## Platform
Swift
