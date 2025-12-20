---
name: Apple Watch Countdown App
overview: Create a SwiftUI Apple Watch app with a time picker screen (using Digital Crown) and a countdown screen showing hours/minutes/seconds plus current time. The selected time will be persisted.
todos:
  - id: setup_project
    content: Create project structure with SkipperWatchApp.swift, ContentView.swift, TimePickerView.swift, and CountdownView.swift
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

Create a standard WatchOS app structure:

- `SkipperWatchApp.swift` - Main app entry point
- `TimePickerView.swift` - First screen for selecting start time
- `CountdownView.swift` - Second screen displaying countdown and current time
- `ContentView.swift` - Root view managing mode toggle between time selection and countdown

## Implementation Details

### 1. App Entry Point (`SkipperWatchApp.swift`)

- Initialize SwiftUI app with `@main` attribute
- Set up app lifecycle and navigation

### 2. Content View (`ContentView.swift`)

- Manage app mode state (time selection vs countdown) using `@State` variable (enum: `.timeSelection` or `.countdown`)
- Handle Digital Crown button press to toggle between modes
- Use `WKExtendedRuntimeSession` or focus-based approach to detect crown button press
- Alternatively, use a simple tap gesture on the view as a fallback for crown button detection
- Conditionally display `TimePickerView` or `CountdownView` based on current mode using `if-else` or `switch`
- Default to time selection mode (`.timeSelection`) on app launch
- Ensure timer in CountdownView pauses/resumes appropriately when switching modes

### 3. Time Picker View (`TimePickerView.swift`)

- Use `DatePicker` with `.wheel` style (supports Digital Crown scrolling)
- Restrict selection to today's date only
- Default to 10 minutes into the future from current time
- Store selected time using `@AppStorage` for persistence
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

## Files to Create

1. `SkipperWatchApp.swift` - App entry point
2. `ContentView.swift` - Root navigation view
3. `TimePickerView.swift` - Time selection screen
4. `CountdownView.swift` - Countdown display screen

## Technical Stack

- SwiftUI for UI
- WatchOS 9.0+ (or latest stable)
- `@AppStorage` for persistence