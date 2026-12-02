# Milestone 2: Architecture and Concurrency

## Objective
Build a task-list screen using MVVM and demonstrate structured concurrency.

## Architecture

- Model: `TaskItem` and `UserProfile` represent application data.
- View: `AssessmentM2ViewController` displays the screen and handles button actions.
- ViewModel: `TaskListViewModel` manages loading, fetching, cancellation, and screen states.

## Requirements covered

1. The screen uses MVVM separation.
2. The ViewModel fetches tasks and user profile independently using `async let`.
3. Both requests execute concurrently and their results are combined.
4. The UI demonstrates loading, success, error, and cancellation states.
5. UIKit updates happen through the main-actor-isolated ViewModel callback.
6. The Cancel button requests task cancellation.

## Why use the main actor for UI?

UIKit interface elements should be accessed on the main thread. The main actor provides isolation for UI-related state and operations, helping prevent unsafe concurrent UI updates.

## Error and cancellation behavior

The two simulated data sources can throw errors. If either operation fails, the combined operation reports an error. If the parent task is cancelled, cancellation is checked and the screen displays the cancelled state.

## MVVM data flow

View -> ViewModel -> Data Sources
Data Sources -> ViewModel -> View

The View does not directly perform data fetching. It asks the ViewModel to load data and responds to state changes.

## Run in Xcode

1. Create a new iOS UIKit project.
2. Add `AssessmentM2ViewController.swift`.
3. Set `AssessmentM2ViewController` as the initial view controller.
4. Run on an iOS simulator.
5. Test Load Dashboard and Cancel.

Note: The data sources are simulated. This is a learning project, not a live API integration. Xcode on macOS is required to compile and run the app.
