# Statux Home Diagnostic - Setup Guide

## Quick Start Guide

### Option 1: Create New Xcode Project (Recommended)

1. **Open Xcode**
2. **Create a new project:**
   - File → New → Project
   - Select "iOS" → "App"
   - Click "Next"

3. **Configure your project:**
   - Product Name: `StatuxHomeDiagnostic`
   - Team: Select your team (or leave as None for simulator only)
   - Organization Identifier: `com.yourcompany` (or your preference)
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Storage: **None**
   - Click "Next" and choose a save location

4. **Add the source files:**
   - Delete the default `ContentView.swift` file that Xcode created
   - In Finder, navigate to the `StatuxHomeDiagnostic/StatuxHomeDiagnostic/` folder
   - Drag all `.swift` files into your Xcode project
   - Make sure "Copy items if needed" is checked
   - Replace the `Info.plist` if you want custom settings

5. **Build and Run:**
   - Select an iPhone simulator (iPhone 15 Pro recommended)
   - Press `Cmd + R` or click the Play button
   - The app should launch in the simulator

### Option 2: Command Line Setup

If you want to create an Xcode project from the command line:

```bash
# Navigate to the project directory
cd StatuxHomeDiagnostic

# Open Xcode and follow Option 1 above
open -a Xcode
```

## File Overview

### Core Files (Required)

| File | Purpose |
|------|---------|
| `StatuxHomeDiagnosticApp.swift` | App entry point with @main |
| `ContentView.swift` | Navigation container |
| `LandingView.swift` | First screen (landing page) |
| `IssueSelectionView.swift` | Second screen (issue picker) |
| `Models.swift` | Data models (HVACIssue enum) |
| `ViewModifiers.swift` | Custom button styles and modifiers |
| `ColorExtensions.swift` | App color scheme |

### Configuration Files

| File | Purpose |
|------|---------|
| `Info.plist` | App metadata and configuration |

## Minimum Requirements

- **Xcode**: 15.0 or later
- **iOS Deployment Target**: 17.0 or later
- **macOS**: Ventura (13.0) or later

## Testing Checklist

Once the app is running, verify these features:

### Screen 1 (Landing Page)
- [ ] Light gray/white background displays correctly
- [ ] Title "Tell me your issue." is bold and prominent
- [ ] Subtitle "Statux Home Diagnostic" is gray and smaller
- [ ] Blue "START DIAGNOSTIC" button with sparkles icon
- [ ] Button has haptic feedback when tapped
- [ ] Footer shows "CREATED WITH ADALO" with rainbow bars
- [ ] Navigation to Screen 2 works smoothly

### Screen 2 (Issue Selection)
- [ ] Back button navigates to Screen 1
- [ ] Title "Whats going on with your system?" displays
- [ ] Dropdown menu shows all 9 HVAC issues
- [ ] Picker has blue border styling
- [ ] "VIEW DIAGNOSTIC" button is disabled initially
- [ ] Button enables after selecting an issue
- [ ] Button has lock icon
- [ ] Haptic feedback on interactions
- [ ] Alert shows when tapping "VIEW DIAGNOSTIC"

### General
- [ ] App works on different iPhone sizes (test in multiple simulators)
- [ ] Safe areas are respected (no content behind notch)
- [ ] Smooth transitions between screens
- [ ] Button states animate correctly (press effect)
- [ ] All text uses SF Pro font (iOS system default)

## Troubleshooting

### Build Errors

**Problem**: "Cannot find type 'HVACIssue' in scope"
- **Solution**: Make sure all `.swift` files are added to your Xcode project target

**Problem**: "No such module 'SwiftUI'"
- **Solution**: Ensure your project's deployment target is set to iOS 17.0 or later

**Problem**: "Command CompileSwiftSources failed"
- **Solution**: Clean build folder (`Cmd + Shift + K`) and rebuild

### Runtime Issues

**Problem**: Navigation doesn't work
- **Solution**: Verify you're using `NavigationStack` (not `NavigationView`) in `ContentView.swift`

**Problem**: Colors look wrong
- **Solution**: Check that `ColorExtensions.swift` is included in the project

**Problem**: Icons don't appear
- **Solution**: SF Symbols require iOS 17+. Check your deployment target.

## Development Tips

### Preview in Xcode
Each view has a `#Preview` macro. Click the preview button in Xcode to see live previews while developing.

### Simulator Shortcuts
- `Cmd + R`: Build and run
- `Cmd + Shift + H`: Go to home screen
- `Cmd + Shift + K`: Clean build folder
- `Cmd + K`: Toggle keyboard

### Debugging
- Add breakpoints by clicking the line numbers in Xcode
- Use `print()` statements to debug state changes
- Check the console for any runtime errors

## Next Steps

After successfully running the app:

1. **Customize Colors**: Edit `ColorExtensions.swift` to match your brand
2. **Add App Icon**: Create an app icon in Assets.xcassets
3. **Implement Diagnostics**: Expand the diagnostic logic in `IssueSelectionView.swift`
4. **Add More Screens**: Create additional views for detailed diagnostics
5. **Connect to Backend**: Integrate with an API for real diagnostic data

## Support

If you encounter issues:
1. Check the troubleshooting section above
2. Review the README.md for feature details
3. Verify all files are properly added to your Xcode project
4. Ensure you're using the correct iOS and Xcode versions

---

**Happy Coding! 🚀**
