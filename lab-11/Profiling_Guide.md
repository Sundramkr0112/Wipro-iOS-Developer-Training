# Lab 11: Instruments Performance Profiling

## Objective
Measure application performance, diagnose bottlenecks, and document improvements.

## Sample Application
PerformanceDemoView provides:
- Generation of 100,000 integer values.
- A calculation over 5,000,000 values.
- A list displaying generated data.
- A background calculation using Task.detached.

## Instruments Tools

### 1. Time Profiler
Purpose:
- Identify functions consuming high CPU time.
- Find expensive calculations.
- Inspect the call tree.

Action:
1. Open the project in Xcode on macOS.
2. Select Product > Profile.
3. Choose Time Profiler.
4. Run the calculation button.
5. Inspect the call tree and identify expensive operations.

### 2. Allocations
Purpose:
- Inspect memory allocations.
- Observe memory growth.
- Identify objects that remain allocated unexpectedly.

Action:
1. Open Instruments.
2. Select Allocations.
3. Generate the 100,000 items.
4. Observe allocation changes.
5. Record memory usage.

### 3. Leaks
Purpose:
- Detect memory that is allocated but no longer reachable.
- Identify potential memory leaks.

Action:
1. Select the Leaks instrument.
2. Run the application.
3. Exercise the main screen.
4. Inspect reported leaks.

## Performance Improvement

The calculation is performed using Task.detached so the expensive operation does not run directly on the UI thread.

The result is returned to the view task and updates the UI state.

## Evidence Required

Save real Xcode Instruments screenshots in Profiling_Evidence:

- Time_Profiler.png
- Allocations.png
- Leaks.png

Record:
- CPU usage before and after optimization.
- Memory usage during item generation.
- Any detected leaks.
- The optimization applied.

## Important

The source demonstrates profiling scenarios. Actual performance values and leak results must be measured on a real Xcode run. No measurements are fabricated.
