# Lab 5A: GCD, Queues, and Main-Thread UI

## Objective
Demonstrate Grand Central Dispatch (GCD), background work, delayed execution, and safe UIKit updates.

## Files
- `Lab5AViewController.swift`: UIKit screen with a loading indicator and Start button.
- `Expected_Output.txt`: Example event log.

## Requirements covered

1. A simulated three-second operation runs asynchronously.
2. `DispatchQueue.global(qos: .userInitiated)` performs background work.
3. `DispatchQueue.main.async` schedules the UI update on the main queue.
4. `DispatchQueue.global().asyncAfter` simulates a delayed response.
5. The activity indicator shows loading, and the button is disabled to prevent duplicate submissions.
6. `Thread.isMainThread` logging identifies where each operation runs.

## Why must UI updates run on the main thread?

UIKit views are expected to be accessed from the main thread. The main thread handles user interaction and screen rendering. Updating labels, buttons, or activity indicators from a background queue can cause unpredictable behavior, visual glitches, or crashes.

## Run in Xcode

1. Create a new iOS UIKit project in Xcode.
2. Add `Lab5AViewController.swift` to the project.
3. Set `Lab5AViewController` as the initial view controller in the app's startup flow.
4. Run on an iOS simulator.
5. Open the Xcode debug console to inspect queue logs.

## Duplicate submission protection

The button is disabled while the operation is running. The activity indicator is also checked before starting another operation.

## Testing notes

Tap Start Operation:
- The label changes to Loading.
- The spinner starts.
- The button becomes disabled.
- After approximately three seconds, the success message appears.
- The spinner stops and the button becomes enabled again.
- The console identifies background and main-thread execution.

Note: This source is intended for an iOS UIKit project. It must be built and tested with Xcode on macOS.
