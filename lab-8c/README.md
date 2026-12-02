# Lab 8C: State Management

## Objective
Understand local state, bindings, and shared observable data in SwiftUI.

## Features
- @State stores local search and filter values.
- CourseStore is a shared observable model.
- @Observable publishes changes to the courses collection.
- Child views receive shared store data.
- Favourite status can be changed from both list and detail screens.
- Search and favourite filtering work together.
- Empty state appears when no courses match.

## State concepts

### @State
Used for values owned by a view, such as search text and a toggle.

### @Binding
A reference to state owned by another view. It allows a child view to read and update the parent's value. This project uses $showFavouritesOnly as a binding for Toggle.

### Shared observable model
CourseStore is created once by the root view and passed to child views. Changes to its observable properties update dependent UI.

## Data flow
1. CourseStateRootView creates CourseStore.
2. The course list reads the shared courses.
3. A favourite button calls toggleFavourite.
4. CourseStore updates the selected course.
5. SwiftUI refreshes views observing the store.
6. The detail screen displays the same updated favourite status.

## Testing in Xcode
1. Run the app in an iOS 17 or later simulator.
2. Toggle a course favourite from the list.
3. Open the course detail and verify its status.
4. Change the status from the detail screen.
5. Return to the list and verify synchronization.
6. Test search and Show favourites only together.
7. Verify the empty state.

## Requirement mapping
- R1: Local state with @State.
- R2: Shared observable CourseStore.
- R3: Binding used by Toggle.
- R4: Add and remove favourites.
- R5: List and detail remain synchronized.
- R6: Empty state and filtering.
