# Quick Start Guide - Statux Home Diagnostic

## 🚀 Get Running in 5 Minutes

### Prerequisites
- Mac with macOS Ventura or later
- Xcode 15.0 or later installed
- Basic familiarity with Xcode

### Steps

#### 1️⃣ Open Xcode
```bash
open -a Xcode
```

#### 2️⃣ Create New Project
- **File** → **New** → **Project**
- Choose: **iOS** → **App**
- Click **Next**

#### 3️⃣ Configure Project
```
Product Name:        StatuxHomeDiagnostic
Interface:          SwiftUI
Language:           Swift
```
Click **Next** and save anywhere you like.

#### 4️⃣ Add Source Files
- Delete the default `ContentView.swift` Xcode created
- In Finder, go to: `StatuxHomeDiagnostic/StatuxHomeDiagnostic/`
- Drag all `.swift` files into your Xcode project
- Check ☑️ "Copy items if needed"
- Click **Finish**

#### 5️⃣ Run!
- Select: **iPhone 15 Pro** simulator
- Press: **⌘ + R** (or click Play ▶️ button)
- Wait for build... 🔨
- App launches! 🎉

---

## 📱 What You'll See

### Screen 1 - Landing
```
┌─────────────────────────────┐
│                             │
│                             │
│   Tell me your issue.       │
│                             │
│ Statux Home Diagnostic      │
│                             │
│                             │
│  ┌───────────────────────┐  │
│  │ ✨ START DIAGNOSTIC  │  │
│  └───────────────────────┘  │
│                             │
│   CREATED WITH ADALO        │
│   🟥🟧🟨🟩🟦🟪            │
└─────────────────────────────┘
```

### Screen 2 - Issue Selection
```
┌─────────────────────────────┐
│ ← Back                      │
│                             │
│ Whats going on with        │
│ your system?               │
│                             │
│ ┌─────────────────────────┐ │
│ │ Select...            ⌄⌃ │ │
│ └─────────────────────────┘ │
│                             │
│                             │
│  ┌───────────────────────┐  │
│  │ 🔒 VIEW DIAGNOSTIC   │  │
│  └───────────────────────┘  │
│                             │
│   CREATED WITH ADALO        │
│   🟥🟧🟨🟩🟦🟪            │
└─────────────────────────────┘
```

---

## ✅ Features Checklist

Test these features after launch:

- [x] Light gray/white background
- [x] SF Pro font (iOS default)
- [x] Navigation: Landing → Issue Selection
- [x] Back button works
- [x] Haptic feedback on button taps (you'll feel it!)
- [x] Dropdown shows 9 HVAC issues
- [x] "VIEW DIAGNOSTIC" disabled until selection
- [x] Button states animate on press
- [x] Alert shows after "VIEW DIAGNOSTIC"
- [x] Works on all iPhone sizes

---

## 📂 Files You Added

| File | What It Does |
|------|--------------|
| `StatuxHomeDiagnosticApp.swift` | App starts here |
| `ContentView.swift` | Handles navigation |
| `LandingView.swift` | First screen |
| `IssueSelectionView.swift` | Second screen |
| `Models.swift` | HVAC issue types |
| `ViewModifiers.swift` | Button & picker styles |
| `ColorExtensions.swift` | App colors |

---

## 🎨 Customization Tips

### Change Button Color
Edit `ColorExtensions.swift`:
```swift
static let appBlue = Color(red: 0.2, green: 0.5, blue: 1.0)
//                         ↑ Change these values ↑
```

### Add More Issues
Edit `Models.swift`:
```swift
enum HVACIssue: String, CaseIterable {
    // Add here:
    case yourNewIssue = "Your New Issue"
}
```
UI updates automatically! ✨

### Change Text
Edit the view files:
- Landing title: `LandingView.swift` line 23
- Issue selection title: `IssueSelectionView.swift` line 45

---

## 🐛 Troubleshooting

| Problem | Solution |
|---------|----------|
| Can't find type `HVACIssue` | Make sure all files are added to target |
| Navigation doesn't work | Using iOS 17.0+ simulator? |
| Colors look wrong | Check `ColorExtensions.swift` is included |
| App crashes on launch | Clean build: ⌘ + Shift + K, then ⌘ + R |

---

## 🎯 Next Steps

1. ✅ Run the app
2. 📱 Test all features
3. 🎨 Customize colors/text
4. 🚀 Add more screens
5. 🔌 Connect to backend

---

## 💡 Pro Tips

### Xcode Shortcuts
- `⌘ + R` - Build and run
- `⌘ + .` - Stop running
- `⌘ + Shift + K` - Clean build
- `⌘ + B` - Build only

### Preview in Xcode
- Each view has `#Preview` at bottom
- Click **Resume** in canvas (right side)
- See live preview while coding! 👀

### Haptic Feedback
- Tap buttons on real iPhone to feel haptics
- Simulator doesn't support haptic feedback

---

## 📚 More Help?

- **Detailed Setup**: See `SETUP_GUIDE.md`
- **Architecture**: See `PROJECT_STRUCTURE.md`
- **Features**: See `README.md`

---

**Built with ❤️ using SwiftUI**

Happy Coding! 🎉
