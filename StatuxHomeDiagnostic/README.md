# Statux Home Diagnostic

A professional iOS app for diagnosing home HVAC system issues.

## Features

### Screen 1 - Landing Page
- Clean, minimal design with light gray/white background
- Large bold title: "Tell me your issue."
- Subtitle: "Statux Home Diagnostic"
- Blue rounded "START DIAGNOSTIC" button with diagnostic icon
- "CREATED WITH ADALO" footer with rainbow logo

### Screen 2 - Issue Selection
- Title: "Whats going on with your system?"
- Dropdown picker with HVAC issue options:
  - Unit does not turn on
  - Water leaking
  - Thermostat not working
  - Frozen lines/coils
  - No cooling
  - Weird Smells
  - Loud Noises
  - No heat
- Blue rounded "VIEW DIAGNOSTIC" button (enabled only when option selected)
- Back navigation button
- Same footer as screen 1

## Technical Details

### Technologies
- **SwiftUI** for modern, declarative UI
- **SF Pro** font family (iOS system font)
- **SF Symbols** for icons (sparkles for diagnostic, lock for view)
- **NavigationStack** for screen navigation

### Key Features
- ✅ Haptic feedback on button presses
- ✅ Interactive button states (darker on press)
- ✅ Smooth transitions between screens
- ✅ Safe area support for various iPhone sizes
- ✅ Disabled state for "VIEW DIAGNOSTIC" until option selected
- ✅ Custom blue border on picker
- ✅ Dark gray overlay menu for dropdown

## Project Structure

```
StatuxHomeDiagnostic/
├── StatuxHomeDiagnostic/
│   ├── StatuxHomeDiagnosticApp.swift    # Main app entry point
│   ├── ContentView.swift                # Navigation container
│   ├── LandingView.swift                # Screen 1
│   ├── IssueSelectionView.swift         # Screen 2
│   ├── Models.swift                     # Data models (HVACIssue enum)
│   ├── ViewModifiers.swift              # Reusable button styles
│   ├── ColorExtensions.swift            # App color scheme
│   └── Info.plist                       # App configuration
└── README.md
```

## How to Build

### Requirements
- Xcode 15.0 or later
- iOS 17.0 or later
- macOS Ventura or later

### Steps

1. **Open in Xcode**
   - Open Xcode
   - Select "Open a project or file"
   - Navigate to the `StatuxHomeDiagnostic` folder
   - Create a new iOS App project in Xcode if needed, or add these files to an existing project

2. **Add Files to Project**
   - Add all `.swift` files from `StatuxHomeDiagnostic/StatuxHomeDiagnostic/` to your Xcode project
   - Ensure `Info.plist` is included

3. **Configure Project Settings**
   - Set Bundle Identifier (e.g., `com.yourcompany.StatuxHomeDiagnostic`)
   - Set Deployment Target to iOS 17.0 or later
   - Ensure iPhone as the target device

4. **Build and Run**
   - Select an iPhone simulator or connected device
   - Press `Cmd + R` to build and run
   - Or click the Play button in Xcode

## Usage

1. Launch the app to see the landing page
2. Tap "START DIAGNOSTIC" to proceed
3. Select your HVAC issue from the dropdown menu
4. Tap "VIEW DIAGNOSTIC" to see the diagnostic information
5. Use the back button to return to the landing page

## Color Scheme

- **Background**: Light gray/white (#F2F2F7)
- **Primary Button**: Blue (#3380FF)
- **Primary Button Pressed**: Dark Blue (#2666D9)
- **Text**: Black (primary), Gray (secondary)
- **Picker Border**: Blue (#3380FF)

## Icons

- **START DIAGNOSTIC**: `sparkles` (SF Symbol)
- **VIEW DIAGNOSTIC**: `lock.fill` (SF Symbol)
- **Back Button**: `chevron.left` (SF Symbol)
- **Picker Indicator**: `chevron.up.chevron.down` (SF Symbol)

## License

This project is created for demonstration purposes.

---

**Created with ❤️ for Statux Home Diagnostic**
