# ✅ CheckMate – Premium To-Do App

A modern, production-ready checklist & task management app built with Flutter.
Designed with a premium dark theme and gold accents, focused on performance, usability, and smooth UX.

**Dark theme with gold accents** | **Offline-first** | **Cross-platform**

---

## ✨ Features

- ✅ Add, edit, and delete tasks
- ✅ Date and time picker for each task
- ✅ Mark tasks as completed (with strike-through animation)
- ✅ Animated progress bar with percentage
- ✅ Confetti celebration when all tasks are completed
- ✅ Swipe right to edit, swipe left to delete
- ✅ Sort by date (ascending/descending) or recently added
- ✅ Local storage using Hive (fully offline)
- ✅ Premium black + gold theme
- ✅ No authentication required

---

## 🛠️ Prerequisites

1. **Flutter SDK** (3.0+): [Install Flutter](https://flutter.dev/docs/get-started/install)
2. **Android Studio** or **VS Code** with Flutter extensions
3. **Android SDK** (for Android builds)
4. **Xcode** (for iOS builds, macOS only)

---

## 🚀 Setup & Run

### 1. Create the Flutter project scaffold

```bash
# Navigate to Desktop (or wherever you want the project)
cd ~/Desktop

# Create a new Flutter project (this generates platform-specific files)
flutter create checkmate

# The lib/ folder and pubspec.yaml are already provided,
# so the create command above generates android/, ios/, web/, etc.
```

> **Important:** If you cloned this repo or already have the `checkmate/` folder,
> run `flutter create .` inside it to generate the missing platform folders.

### 2. Install dependencies

```bash
cd checkmate
flutter pub get
```

### 3. Run the app

```bash
# On connected device or emulator
flutter run

# Run on Chrome (web)
flutter run -d chrome
```

---

## 📦 Build APK (Android)

```bash
# Debug APK
flutter build apk --debug

# Release APK (optimized, smaller)
flutter build apk --release

# Split per ABI for smaller file sizes
flutter build apk --split-per-abi --release
```

The APK will be at:
```
build/app/outputs/flutter-apk/app-release.apk
```

### Install on device:
```bash
flutter install
# Or manually: adb install build/app/outputs/flutter-apk/app-release.apk
```

---

## 🍎 Build iOS (IPA)

> Requires **macOS** with **Xcode** installed.

```bash
# Open iOS project in Xcode first to set signing
open ios/Runner.xcworkspace

# Build
flutter build ios --release

# For App Store archive
flutter build ipa
```

The IPA will be at:
```
build/ios/ipa/checkmate.ipa
```

---

## 📁 Project Structure

```
checkmate/
├── lib/
│   ├── main.dart                    # App entry, theme, Hive init
│   ├── models/
│   │   └── task.dart                # Task model + Hive adapter
│   ├── providers/
│   │   └── task_provider.dart       # State management (Provider)
│   ├── screens/
│   │   └── home_screen.dart         # Main screen
│   ├── widgets/
│   │   ├── add_task_dialog.dart     # Add/Edit task bottom sheet
│   │   ├── celebration_overlay.dart # Confetti celebration
│   │   ├── empty_state.dart         # Empty list placeholder
│   │   ├── progress_bar.dart        # Animated progress bar
│   │   └── task_card.dart           # Individual task card
│   └── utils/
│       └── constants.dart           # Colors, sizes, strings
└── pubspec.yaml                     # Dependencies
```

---

## 🎨 Tech Stack

| Component | Technology |
|-----------|------------|
| Framework | Flutter 3.0+ |
| Language | Dart |
| State Mgmt | Provider |
| Local DB | Hive |
| Fonts | Google Fonts (Poppins) |
| Animations | Confetti, AnimatedContainer |
| Swipe Actions | flutter_slidable |

---

## 📸 Screenshots

![Home](assets/screenshots/home.jpeg)
![Tasks](assets/screenshots/tasks.jpeg)
![Complete](assets/screenshots/complete.jpeg)


## 👤 Author

**Made by Mahesh Kadam**
