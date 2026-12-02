# Lab 5D: Concurrency Safety

## Files

- UnsafeCounter.swift
- SafeCounter.swift
- ConcurrencySafety.md
- README.md

## Features

- Demonstrates an unsafe shared counter.
- Explains how concurrent writes can cause a data race.
- Fixes shared mutable state using a Swift actor.
- Explains Sendable using beginner-friendly examples.
- Documents expected compiler warnings.

## Run

Run UnsafeCounter.swift and SafeCounter.swift separately.

The unsafe example is intentionally incorrect and is for learning only.

The safe example should finish with a value of 10,000.

## Learning Outcome

Understand shared mutable state, data races, actor isolation and Sendable.
