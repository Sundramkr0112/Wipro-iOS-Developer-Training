# Lab 5B: async/await and Task

## Objective

Write readable asynchronous code and handle success, failure and cancellation.

## R1: Async function

ProductService.fetchProducts(mode:) is an async throwing function that simulates a delayed product request.

## R2: Task

ProductViewModel.load creates a Task and calls the asynchronous service. The UI state changes after the awaited operation returns.

## R3: Four states

The application represents:
- Loading
- Success
- Empty
- Failure

It also displays cancellation separately.

## R4: Cancellation

The Cancel button cancels the stored Task. The service checks cancellation after its simulated delay, and the view model handles CancellationError.

## R5: Task versus async function

Declaring an async function only defines work that can suspend.

Calling it with await executes it from an asynchronous context.

Creating a Task schedules an asynchronous unit of work. It can be stored and cancelled.

## Run

Add AsyncProductsView.swift to a SwiftUI iOS project and use AsyncProductsView as the root view.

Test all four states using the buttons.

## Screenshots

Capture loading, success, empty and failure states from the iOS Simulator.
