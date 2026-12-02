# Lab 5B: async/await and Task

## Objective
Demonstrate asynchronous functions, Task creation, loading states, success, empty results, errors, and cancellation.

## Files
- `Lab5BViewController.swift`: UIKit interface and asynchronous product fetch.
- `Expected_Output.txt`: Expected results for each state.

## Requirements covered

1. `fetchProducts(mode:)` is an async function that simulates fetching products.
2. A `Task` calls the async function and updates the UI.
3. The screen demonstrates loading, success, empty, and failure states.
4. The Cancel button cancels the active task.
5. `Task.checkCancellation()` checks whether cancellation was requested.
6. The optional retry is performed by tapping Load Products again.

## Task vs async function

Declaring an async function only defines work that can suspend and resume asynchronously. It does not automatically execute that function.

A Task creates an asynchronous unit of work. Inside the Task, we use `await` to call the async function.

Example:

`func fetchProducts() async { }`

This only declares the function.

`Task { await fetchProducts() }`

This creates a task and executes the function.

## Test cases

| Selection | Expected result |
|---|---|
| Success | Three products displayed |
| Empty | No products found |
| Failure | Unable to fetch products |
| Cancel | Cancelled by user |
| Retry | A new request starts |

## Run in Xcode

1. Create a new iOS UIKit project.
2. Add `Lab5BViewController.swift`.
3. Set `Lab5BViewController` as the initial view controller.
4. Run using an iOS simulator.
5. Test all three selections and the Cancel button.

Note: The data is simulated locally for this concurrency exercise. This is not a real network request. Build and test with Xcode on macOS.
