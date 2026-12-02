# Lab 11 Performance Profiling Report

## Application
Instruments Performance Demo

## Profiling Objectives
1. Identify CPU-intensive operations.
2. Observe memory allocation during data generation.
3. Check for memory leaks.
4. Apply a performance improvement.

## Tools Used

| Instrument | Purpose |
|---|---|
| Time Profiler | CPU usage and expensive functions |
| Allocations | Memory allocation tracking |
| Leaks | Memory leak detection |

## Optimization
The expensive calculation is moved to a background task using Task.detached. This helps prevent long-running computation from blocking the UI thread.

## Results

Actual CPU and memory measurements must be entered after running Instruments on macOS.

| Metric | Before | After |
|---|---|---|
| CPU usage | To be measured | To be measured |
| Memory usage | To be measured | To be measured |
| Detected leaks | To be measured | To be measured |

## Evidence
Add the following screenshots after profiling:
- Time_Profiler.png
- Allocations.png
- Leaks.png

## Execution Status
Source code and profiling documentation prepared.
Actual Instruments profiling and evidence remain pending on macOS.
