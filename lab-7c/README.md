# Lab 7C: UI Controls and View Lifecycle

## Objective
Demonstrate UIKit controls, update a live summary, and observe the UIViewController lifecycle.

## Controls used

1. UITextField: student name.
2. UISwitch: notifications enabled or disabled.
3. UISegmentedControl: course level.
4. UISlider: progress percentage.
5. UIDatePicker: completion date.

## Requirements covered

- Five interactive controls.
- Summary panel updates when a control changes.
- Lifecycle methods log their execution.
- `viewDidLoad` performs initial setup.
- `viewWillAppear` refreshes summary data.
- Scroll view and Auto Layout support smaller screens.
- Accessibility labels are configured.
- Tapping outside the text field dismisses the keyboard.

## View lifecycle explanation

### viewDidLoad
Called after the view is loaded into memory. Use it for one-time UI setup.

### viewWillAppear
Called before the view becomes visible. Use it to refresh data.

### viewDidAppear
Called after the view appears. Useful for actions that require a visible screen.

### viewWillDisappear
Called before the view disappears.

### viewDidDisappear
Called after the view has disappeared.

## Test cases

| Action | Expected result |
|---|---|
| Enter student name | Summary shows name |
| Toggle notifications | Summary changes |
| Select Advanced | Summary shows Advanced |
| Move slider to 80 | Summary shows 80% |
| Change date | Summary displays selected date |
| Navigate away | Disappearance lifecycle logs appear |
| Return to screen | Appearance lifecycle logs appear |

## Run in Xcode

1. Create a UIKit iOS project.
2. Add `ControlsViewController.swift`.
3. Set `ControlsViewController` as the initial view controller.
4. Run in the iOS simulator.
5. Change each control and inspect the summary.
6. Open the Xcode debug console to inspect lifecycle messages.

## Keyboard and layout testing

Test the screen on a smaller and larger simulator. The scroll view allows the controls to remain accessible when the keyboard is visible.

## Lifecycle observation report

Expected order on initial launch:

1. viewDidLoad
2. viewWillAppear
3. viewDidAppear

When navigating away:

1. viewWillDisappear
2. viewDidDisappear

When returning:

1. viewWillAppear
2. viewDidAppear

Note: Exact lifecycle callbacks depend on navigation and presentation behavior. Actual simulator testing requires Xcode on macOS.
