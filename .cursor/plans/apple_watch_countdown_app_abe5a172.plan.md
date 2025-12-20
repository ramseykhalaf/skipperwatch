---
name: Apple Watch Countdown App
overview: Create a SwiftUI Apple Watch app with a time picker screen (using Digital Crown) and a countdown screen showing hours/minutes/seconds plus current time. The selected time will be persisted.
todos:
  - id: setup_project
    content: Update existing ContentView.swift and create TimePickerView.swift and CountdownView.swift in "skipperwatch Watch App" directory at project root
    status: pending
  - id: time_picker
    content: Implement TimePickerView with DatePicker (wheel style) restricted to today, defaulting to 10 minutes in the future, with AppStorage persistence
    status: pending
    dependencies:
      - setup_project
  - id: countdown_view
    content: Implement CountdownView with Timer (1-second updates), displaying countdown before start, switching to count-up after start, plus current time
    status: pending
    dependencies:
      - setup_project
  - id: navigation
    content: Implement Digital Crown button toggle in ContentView to switch between TimePickerView and CountdownView modes
    status: pending
    dependencies:
      - time_picker
      - countdown_view
  - id: edge_cases
    content: "Handle edge cases: countdown reaching zero (switch to count-up), timer cleanup on view dismissal"
    status: pending
    dependencies:
      - countdown_view
---

# Apple Watch Countdown App for Sailing Races

## Overview

Build a native WatchOS app using SwiftUI with two screens: a time picker and a countdown display. The app will persist the selected start time.

## Project Structure

Xcode has generated a WatchOS app structure at the project root. Files are located in:

- `skipperwatch Watch App/` - Main app target directory
  - `skipperwatchApp.swift` - Main app entry point (already exists, no changes needed)
  - `ContentView.swift` - Root view (already exists with template code, needs replacement)
  - `TimePickerView.swift` - First screen for selecting start time (needs to be created)
  - `CountdownView.swift` - Second screen displaying countdown and current time (needs to be created)
  - `Assets.xcassets/` - Asset catalog (already exists)

- `skipperwatch Watch AppTests/` - Test target directory
  - `skipperwatch_Watch_AppTests.swift` - Unit tests using Swift Testing framework (already exists)

- `skipperwatch Watch AppUITests/` - UI test target directory
  - UI test files (already exist)

## Implementation Details

### 1. App Entry Point (`skipperwatchApp.swift`)

- File already exists at `skipperwatch Watch App/skipperwatchApp.swift`
- App struct is named `skipperwatch_Watch_AppApp`
- Already has `@main` attribute and WindowGroup setup
- No changes needed - it already calls `ContentView()`

### 2. Content View (`ContentView.swift`)

- File already exists at `skipperwatch/skipperwatch Watch App/ContentView.swift` with template code
- Replace template content with:
- Manage app mode state (time selection vs countdown) using `@State` variable (enum: `.timeSelection` or `.countdown`)
- Handle mode switching via tap gesture (most reliable on WatchOS)
- Conditionally display `TimePickerView` or `CountdownView` based on current mode using `switch`
- Default to time selection mode (`.timeSelection`) on app launch
- Use `@AppStorage` to persist selected start time
- Ensure timer in CountdownView pauses/resumes appropriately when switching modes (handled by `onAppear`/`onDisappear`)

### 3. Time Picker View (`TimePickerView.swift`)

- Create new file at `skipperwatch Watch App/TimePickerView.swift`
- Use `DatePicker` with `.wheel` style (supports Digital Crown scrolling)
- Restrict selection to today's date only using `in:` parameter with date range
- Default to 10 minutes into the future from current time
- Accept `@Binding` for selected time (managed by ContentView with `@AppStorage`)
- Display when in time selection mode

### 4. Countdown View (`CountdownView.swift`)

- Display countdown timer showing:
- Before start time: Count down (time remaining, e.g., "5:00", "4:59")
- After start time: Count up (elapsed time with "+" prefix, e.g., "+0:01", "+0:02")
- Current time (HH:MM:SS format) displayed below countdown
- Use `Timer` with 1-second interval to update countdown
- Calculate time difference between selected start time and current time
- Handle transition at zero: When countdown reaches 00:00:00, automatically switch to count-up mode
- Display current time prominently
- Display when in countdown mode

### 5. Data Flow

```javascript
App launches → ContentView shows TimePickerView (default mode) → 
User selects time → Stored in AppStorage → 
User presses Digital Crown button → Toggle to CountdownView → 
Timer updates every second → Calculate remaining time → Display countdown →
User presses Digital Crown button again → Toggle back to TimePickerView
```

### 6. UI/UX Considerations

- Use WatchOS native design patterns (large, readable text)
- Ensure countdown text is prominent and easy to read
- Current time displayed in smaller text below countdown
- Use appropriate WatchOS colors and fonts
- Support both watch sizes (40mm/44mm, 41mm/45mm, 49mm)

## Files to Modify/Create

1. `skipperwatch/skipperwatch Watch App/skipperwatchApp.swift` - Already exists, no changes needed
2. `skipperwatch/skipperwatch Watch App/ContentView.swift` - Already exists, replace template code
3. `skipperwatch/skipperwatch Watch App/TimePickerView.swift` - **Create new file**
4. `skipperwatch/skipperwatch Watch App/CountdownView.swift` - **Create new file**

## Technical Stack

- SwiftUI for UI
- WatchOS 9.0+ (or latest stable)
- `@AppStorage` for persistence
- `Timer` for countdown updates
- Swift Testing framework (already configured in test target)

## Project Structure Notes

- Project root: `/Users/ramseykhalaf/Projects/ramseykhalaf/skipperwatch/`
- Main app target: `skipperwatch Watch App` (directory at root level)
- Test target: `skipperwatch Watch AppTests` (Swift Testing)
- UI Test target: `skipperwatch Watch AppUITests` (XCTest)
- All source files should be added to the `skipperwatch Watch App` target in Xcode
- File paths in plan are relative to project root