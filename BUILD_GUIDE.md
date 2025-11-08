# 🔨 Build Guide

## Prerequisites

Before building the Water Intake Tracker app, ensure you have:

1. **Flutter SDK** (version 3.x or higher)
   ```bash
   flutter --version
   ```

2. **Dart SDK** (version 3.x or higher) - comes with Flutter

3. **Android Studio** or **VS Code** with Flutter extensions

4. **Platform-specific tools**:
   - **Android**: Android SDK, Android Studio
   - **iOS**: Xcode (macOS only), CocoaPods

## Step-by-Step Build Instructions

### 1. Clone and Setup

```bash
# Clone the repository (or download the source code)
cd water-intake-tracker

# Make setup script executable
chmod +x setup.sh

# Run setup script (recommended)
./setup.sh
```

**Or manually:**

```bash
# Clean previous builds
flutter clean

# Get dependencies
flutter pub get

# Generate code (IMPORTANT!)
flutter pub run build_runner build --delete-conflicting-outputs
```

### 2. Verify Setup

```bash
# Check Flutter doctor
flutter doctor

# Analyze code
flutter analyze

# Run tests
flutter test
```

### 3. Running the App

#### Development Mode

```bash
# List available devices
flutter devices

# Run on connected device/emulator
flutter run

# Run with hot reload
flutter run --hot
```

#### Debug Mode

```bash
# Build debug APK
flutter build apk --debug

# Install on device
flutter install
```

### 4. Building for Release

#### Android

```bash
# Build release APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release

# Find output:
# APK: build/app/outputs/flutter-apk/app-release.apk
# AAB: build/app/outputs/bundle/release/app-release.aab
```

#### iOS

```bash
# Build for iOS (macOS only)
flutter build ios --release

# Or build with Xcode
open ios/Runner.xcworkspace
# Then: Product > Archive
```

## Code Generation

This project uses code generation for Hive type adapters. You MUST run the build_runner after:

- Cloning the project
- Adding new `@HiveType` annotated classes
- Modifying existing Hive models

```bash
# One-time generation
flutter pub run build_runner build --delete-conflicting-outputs

# Watch mode (auto-regenerates on file changes)
flutter pub run build_runner watch --delete-conflicting-outputs
```

### Generated Files

The build_runner will generate `.g.dart` files:
- `lib/features/home/data/models/water_intake_model.g.dart`
- `lib/features/home/data/models/daily_goal_model.g.dart`
- `lib/features/settings/data/models/user_settings_model.g.dart`
- `lib/features/achievements/data/models/achievement_model.g.dart`

**Note**: These files are in `.gitignore` and must be generated locally.

## Troubleshooting

### Issue: "No implementation found for..."

**Solution**: Run code generation
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Issue: Build runner conflicts

**Solution**: Delete conflicting outputs
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Issue: Gradle build errors (Android)

**Solution**: Clean and rebuild
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter build apk
```

### Issue: Pod install errors (iOS)

**Solution**: Update CocoaPods
```bash
cd ios
rm -rf Pods
rm Podfile.lock
pod install
cd ..
flutter clean
flutter build ios
```

### Issue: Hive box not found errors

**Solution**: Ensure Hive is initialized before app runs
- Check `main.dart` has `await HiveInit.initialize()`
- Verify it's called before `runApp()`

### Issue: Notification permissions not working

**Solution**: Check platform-specific configurations
- **Android**: Verify `AndroidManifest.xml` has required permissions
- **iOS**: Check `Info.plist` has notification permissions

## Platform-Specific Configuration

### Android

#### Minimum SDK Version
Update `android/app/build.gradle`:
```gradle
android {
    defaultConfig {
        minSdkVersion 21
        targetSdkVersion 33
    }
}
```

#### ProGuard Rules (for release builds)
Create `android/app/proguard-rules.pro`:
```
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }
```

### iOS

#### Deployment Target
Update `ios/Podfile`:
```ruby
platform :ios, '12.0'
```

#### Permissions
Add to `ios/Runner/Info.plist`:
```xml
<key>NSUserNotificationAlertStyle</key>
<string>alert</string>
<key>UIBackgroundModes</key>
<array>
    <string>remote-notification</string>
</array>
```

## CI/CD Setup

### GitHub Actions Example

Create `.github/workflows/flutter.yml`:

```yaml
name: Flutter CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.x'
      - run: flutter pub get
      - run: flutter pub run build_runner build --delete-conflicting-outputs
      - run: flutter analyze
      - run: flutter test
      - run: flutter build apk --release
```

## Performance Optimization

### Release Build Optimizations

```bash
# Build with optimizations
flutter build apk --release --shrink --split-per-abi

# Analyze app size
flutter build apk --analyze-size

# Build with obfuscation (recommended for production)
flutter build apk --release --obfuscate --split-debug-info=build/app/outputs/symbols
```

### App Bundle (Recommended for Play Store)

```bash
# Build optimized App Bundle
flutter build appbundle --release --obfuscate --split-debug-info=build/app/outputs/symbols

# Upload to Play Store
# File: build/app/outputs/bundle/release/app-release.aab
```

## Versioning

Update version in `pubspec.yaml`:
```yaml
version: 1.0.0+1
#         ↑     ↑
#      version build number
```

## Signing (Android)

### Create keystore:
```bash
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

### Configure signing:
Create `android/key.properties`:
```properties
storePassword=<password>
keyPassword=<password>
keyAlias=upload
storeFile=<path-to-keystore>
```

### Update `android/app/build.gradle`:
```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

android {
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
        }
    }
}
```

## Final Checklist

Before releasing:

- [ ] Run `flutter analyze` - no errors
- [ ] Run `flutter test` - all tests pass
- [ ] Test on real devices (Android & iOS)
- [ ] Test notifications
- [ ] Test data persistence (close and reopen app)
- [ ] Test offline functionality
- [ ] Verify dark/light themes
- [ ] Check app icons and splash screen
- [ ] Update version number
- [ ] Create signed release build
- [ ] Test release build thoroughly

## Additional Resources

- [Flutter Build Documentation](https://docs.flutter.dev/deployment)
- [Android Deployment](https://docs.flutter.dev/deployment/android)
- [iOS Deployment](https://docs.flutter.dev/deployment/ios)
- [Code Generation](https://docs.flutter.dev/development/data-and-backend/json#code-generation)

---

For issues or questions, please open an issue on GitHub.

Good luck with your build! 💧🚀
