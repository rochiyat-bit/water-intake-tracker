# 🚀 Quick Setup Guide

## ⚡ Quick Start (Recommended)

Run the automated setup script:

```bash
chmod +x setup.sh
./setup.sh
```

Then run the app:

```bash
flutter run
```

**That's it!** 🎉

---

## 📋 Manual Setup (If Script Fails)

### Step 1: Prerequisites

Ensure you have Flutter installed:

```bash
flutter doctor
```

If Flutter is not installed, visit: https://docs.flutter.dev/get-started/install

### Step 2: Install Dependencies

```bash
flutter pub get
```

### Step 3: Generate Code (CRITICAL!)

This step is **REQUIRED** to generate Hive type adapters:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

**Why is this needed?**
- The project uses Hive for local database
- Hive requires generated adapter classes (`.g.dart` files)
- These files are NOT included in the repository
- They must be generated on your machine

### Step 4: Run the App

```bash
flutter run
```

---

## ⚠️ Important Notes

### Code Generation Files

The following files will be generated (they're in `.gitignore`):

```
lib/features/home/data/models/
├── water_intake_model.g.dart
└── daily_goal_model.g.dart

lib/features/settings/data/models/
└── user_settings_model.g.dart

lib/features/achievements/data/models/
└── achievement_model.g.dart
```

**If you see import errors**, it means you haven't run the code generation step!

### Common Errors and Solutions

#### Error: "MissingPluginException"

**Solution**: Run on a new emulator or restart existing one

```bash
flutter clean
flutter pub get
flutter run
```

#### Error: "No implementation found for method..."

**Solution**: Run code generation

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

#### Error: "Cannot find type adapter for..."

**Solution**: Ensure Hive initialization is complete

- Check `main.dart` has `await HiveInit.initialize()`
- Make sure all `.g.dart` files are generated

#### Error: "Failed to load dynamic library..."

**Solution**: Try different device/emulator

```bash
flutter devices
flutter run -d <device-id>
```

---

## 📱 Running on Devices

### Android Emulator

1. Open Android Studio
2. AVD Manager → Create Virtual Device
3. Run: `flutter run`

### iOS Simulator (macOS only)

1. Open Xcode
2. Open Simulator
3. Run: `flutter run`

### Physical Device

#### Android:
1. Enable Developer Options on your phone
2. Enable USB Debugging
3. Connect via USB
4. Run: `flutter run`

#### iOS:
1. Connect iPhone via USB
2. Trust the computer
3. Run: `flutter run`

---

## 🔄 Development Workflow

### Hot Reload

While the app is running:
- Press `r` for hot reload (quick UI changes)
- Press `R` for hot restart (full restart)
- Press `q` to quit

### Code Generation in Watch Mode

For automatic regeneration when you modify Hive models:

```bash
flutter pub run build_runner watch
```

Keep this running in a separate terminal while developing.

---

## 📂 Project Structure Overview

```
water-intake-tracker/
├── lib/
│   ├── core/              # Core utilities, themes, widgets
│   ├── features/          # Feature modules (home, statistics, etc.)
│   ├── app.dart           # Main app widget
│   └── main.dart          # Entry point
├── test/                  # Unit and widget tests
├── android/               # Android-specific code
├── ios/                   # iOS-specific code
├── assets/                # Images, icons, sounds
├── pubspec.yaml           # Dependencies
├── README.md              # Main documentation
├── ARCHITECTURE.md        # Architecture details
├── BUILD_GUIDE.md         # Build instructions
└── setup.sh               # Automated setup script
```

---

## 🎯 Next Steps

After successful setup:

1. **Explore the app**
   - Add water entries
   - View statistics
   - Check achievements
   - Customize settings

2. **Read the documentation**
   - [README.md](README.md) - Features and overview
   - [ARCHITECTURE.md](ARCHITECTURE.md) - Technical architecture
   - [BUILD_GUIDE.md](BUILD_GUIDE.md) - Build for release

3. **Run tests**
   ```bash
   flutter test
   ```

4. **Analyze code**
   ```bash
   flutter analyze
   ```

---

## 🆘 Need Help?

### Check Logs

```bash
flutter run --verbose
```

### Doctor Check

```bash
flutter doctor -v
```

### Clean Build

If all else fails:

```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

### Still Having Issues?

1. Check [BUILD_GUIDE.md](BUILD_GUIDE.md) troubleshooting section
2. Ensure Flutter is up to date: `flutter upgrade`
3. Check Flutter version: `flutter --version`
4. Verify all dependencies installed: `flutter doctor`

---

## ✅ Verification Checklist

Before reporting issues, verify:

- [ ] Flutter is installed (`flutter doctor`)
- [ ] Dependencies installed (`flutter pub get`)
- [ ] Code generated (`flutter pub run build_runner build`)
- [ ] Device/emulator is running (`flutter devices`)
- [ ] No linting errors (`flutter analyze`)
- [ ] Tests pass (`flutter test`)

---

## 🎓 Learn More

### Flutter Resources
- [Flutter Documentation](https://docs.flutter.dev/)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Flutter Samples](https://flutter.github.io/samples/)

### This Project
- Architecture: [ARCHITECTURE.md](ARCHITECTURE.md)
- Features: [README.md](README.md)
- Building: [BUILD_GUIDE.md](BUILD_GUIDE.md)

---

## 💡 Tips

1. **Use an IDE**
   - VS Code with Flutter extension
   - Android Studio with Flutter plugin
   - IntelliJ IDEA with Flutter plugin

2. **Enable Hot Reload**
   - Speeds up development significantly
   - Changes reflect instantly

3. **Use DevTools**
   ```bash
   flutter pub global activate devtools
   flutter pub global run devtools
   ```

4. **Keep Flutter Updated**
   ```bash
   flutter upgrade
   ```

---

**Happy Coding!** 💧✨

For detailed feature information, see [README.md](README.md)
