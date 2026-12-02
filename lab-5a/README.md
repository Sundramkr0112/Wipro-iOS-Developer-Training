# Lab 5A: GCD, Queues and Main-Thread UI

## Files

- GCDViewController.swift
- EventLog.md
- README.md

## Features

- Simulates slow work without blocking the main thread.
- Uses DispatchQueue.global for background work.
- Uses DispatchQueue.main for UIKit updates.
- Uses asyncAfter for a delayed response.
- Shows a loading indicator.
- Prevents duplicate submissions.
- Logs thread information.

## Run

Add the source file to a UIKit iOS project in Xcode and use GCDViewController as the initial view controller.

## Evidence

Capture a screenshot of the loading state, completed state and Xcode console output.
