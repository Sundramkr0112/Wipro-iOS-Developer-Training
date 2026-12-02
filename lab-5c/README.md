# Lab 5C: Task Groups and Structured Concurrency

## Objective
Fetch multiple course details concurrently using Swift task groups and compare the result with sequential fetching.

## Requirements covered

1. Four course IDs are fetched independently.
2. `withTaskGroup` launches the operations concurrently.
3. Sequential and concurrent execution times are measured.
4. Course ID 3 simulates a failed request. Successful results are retained.
5. Results are sorted by course ID for predictable display.

## Failure behavior

This lab uses partial-results behavior. If one course request fails, the other successful course details are still returned. The failed course ID is displayed separately.

An all-or-nothing design could instead use `withThrowingTaskGroup` and propagate an error to the parent task.

## Sequential vs concurrent

Sequential execution waits for each request before starting the next one.

Concurrent execution starts independent child tasks together and collects their results as they finish.

Each simulated request takes approximately one second. Sequential fetching should take around four seconds. Concurrent fetching should take around one second, depending on device scheduling.

## Structured concurrency and task lifetime

Child tasks created inside a task group belong to the parent task's scope. The task group waits for its child tasks to finish before returning. Cancellation of the parent task is propagated to its children.

## Test cases

| Test | Expected behavior |
|---|---|
| Fetch IDs 1 to 4 | Four results returned |
| Course 3 | Failure recorded |
| Courses 1, 2 and 4 | Successful details displayed |
| Sequential timing | Approximately 4 seconds |
| Concurrent timing | Approximately 1 second |
| Result ordering | Course IDs displayed in ascending order |

## Run in Xcode

Create a UIKit iOS project, add `Lab5CViewController.swift`, set it as the initial view controller, and run in the iOS simulator.

Note: This exercise uses simulated requests, not a live API. Actual compilation and simulator testing require Xcode on macOS.
