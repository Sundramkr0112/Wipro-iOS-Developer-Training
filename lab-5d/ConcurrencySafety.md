# Lab 5D: Concurrency Safety

## R1: Unsafe shared counter

UnsafeCounter.swift uses a shared mutable integer.

Multiple concurrent operations execute:

    value += 1

This operation is not atomic. Two operations can read the same old value and overwrite each other's updates.

This is a data race.

The actual result may differ from 10,000. It can also appear correct in an individual run, so one successful output does not prove thread safety.

## R2: Actor-based solution

SafeCounter.swift uses a Swift actor.

Actors protect their isolated mutable state. Calls to increment and getValue are made with await from outside the actor.

The final value should be exactly 10,000 after the task group completes.

## R3: Sendable explained

Sendable is a Swift concurrency concept.

It indicates that a value can safely cross concurrency boundaries.

Examples include:
- Value types whose stored properties are also Sendable.
- Immutable data.
- Actor references.

A normal class containing mutable shared state is not automatically safe to send between concurrent tasks.

The safe implementation shares an actor reference instead of sharing an unprotected mutable integer.

## R4: Compiler warnings

The unsafe example intentionally shares a mutable class instance between concurrent execution.

With Swift 6 strict concurrency checking, the compiler may warn about sending or capturing a non-Sendable value across concurrency boundaries.

The warning is intentional in this demonstration.

The actor-based implementation is the safe alternative.

## Before and after

| Unsafe implementation | Safe implementation |
|---|---|
| Shared mutable integer | Actor-isolated integer |
| Concurrent unsynchronised writes | Actor serialises access to its isolated state |
| Data race possible | Protected mutable state |
| Result not guaranteed | Expected result is 10,000 |

## Run

Run the two files separately on a Mac with Swift installed:

    swift UnsafeCounter.swift

    swift SafeCounter.swift

Do not use the unsafe implementation in production code.
