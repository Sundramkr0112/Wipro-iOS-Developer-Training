# Milestone 2 Viva Questions

## 1. What is MVVM?
MVVM means Model-View-ViewModel. Model stores data, View displays the interface, and ViewModel handles presentation logic.

## 2. What is GCD?
Grand Central Dispatch is Apple's API for managing work using queues.

## 3. What is async/await?
It is Swift syntax for writing asynchronous operations in a readable way.

## 4. What is a Task?
A Task represents an asynchronous unit of work that can be started, cancelled, and awaited.

## 5. What is a task group?
A task group manages multiple child tasks within a structured concurrency scope.

## 6. What is async let?
It starts independent asynchronous operations that can run concurrently. Their results can later be awaited together.

## 7. Why should UI updates run on the main actor?
UIKit is designed for main-thread UI access. Main-actor isolation helps keep UI operations safe.

## 8. Difference between GCD and async/await?
GCD uses queues and dispatch closures. Async/await provides structured, readable asynchronous code with task cancellation and error handling.

## 9. What is cancellation?
Cancellation is a cooperative request to stop an asynchronous task. Code should check for cancellation and respond appropriately.

## 10. Why use a ViewModel?
It separates screen logic from the view, making code easier to maintain and test.
