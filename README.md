# 💧 Water Intake Tracker

A comprehensive, production-ready mobile application built with Flutter to help users monitor their daily water consumption, set hydration goals, receive reminders, and maintain healthy drinking habits with detailed analytics and gamification features.

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue)
![Dart](https://img.shields.io/badge/Dart-3.x-blue)
![License](https://img.shields.io/badge/license-MIT-green)

## ✨ Features

### 🎯 Core Features
- **Water Intake Tracking**: Log water consumption with predefined or custom amounts
- **Multiple Drink Types**: Track water, tea, coffee, juice, milk, and sports drinks
- **Daily Goals**: Set and customize your daily hydration goals
- **Progress Visualization**: Beautiful circular progress ring and water wave animations
- **Quick Add Buttons**: Fast logging with preset amounts (100ml, 200ml, 250ml, etc.)

### 📊 Analytics & Statistics
- **Weekly Charts**: Visual representation of your hydration trends
- **Statistics Dashboard**: Average intake, best days, goal achievement rate
- **Historical Data**: View past entries and edit or delete them
- **Progress Tracking**: Track your hydration journey over time

### 🏆 Gamification
- **Achievements System**: Unlock badges for reaching milestones
- **Streak Tracking**: Maintain your hydration streak
- **Multiple Achievement Categories**:
  - Daily goal achievements
  - Streak milestones
  - Special badges (Early Bird, Night Owl)
  - Volume milestones

### ⚙️ Customization
- **Personalized Goals**: Calculate recommended intake based on weight and activity level
- **Theme Support**: Light, Dark, and System themes
- **Reminder System**: Smart notifications to keep you hydrated
- **Unit Preferences**: Support for ml, L, oz, and cups

## 📱 Screenshots

[Screenshots will be added here]

## 🏗️ Architecture

This application follows **Clean Architecture** principles with **MVVM pattern**:

```
┌─────────────────────────────────────────┐
│         Presentation Layer              │
│  ┌──────────────────────────────────┐   │
│  │  UI (Screens & Widgets)          │   │
│  │  State Management (Riverpod)     │   │
│  └──────────────────────────────────┘   │
└─────────────────────────────────────────┘
                   ↕
┌─────────────────────────────────────────┐
│           Domain Layer                   │
│  ┌──────────────────────────────────┐   │
│  │  Entities (Business Objects)     │   │
│  │  Repository Interfaces           │   │
│  └──────────────────────────────────┘   │
└─────────────────────────────────────────┘
                   ↕
┌─────────────────────────────────────────┐
│            Data Layer                    │
│  ┌──────────────────────────────────┐   │
│  │  Repository Implementations      │   │
│  │  Data Sources (Hive)             │   │
│  │  Models (DTOs)                   │   │
│  └──────────────────────────────────┘   │
└─────────────────────────────────────────┘
```

For detailed architecture information, see [ARCHITECTURE.md](ARCHITECTURE.md).

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.x or higher
- Dart SDK 3.x or higher
- Android Studio / VS Code with Flutter extensions
- Android SDK / Xcode (for iOS)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/water-intake-tracker.git
   cd water-intake-tracker
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code (Hive adapters, etc.)**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Quick Setup Script

For convenience, you can use the provided setup script:

```bash
chmod +x setup.sh
./setup.sh
```

## 📦 Dependencies

### Core Dependencies
- `flutter_riverpod: ^2.5.1` - State management
- `hive: ^2.2.3` - Local database
- `hive_flutter: ^1.1.0` - Hive Flutter integration
- `flutter_local_notifications: ^17.2.2` - Push notifications
- `fl_chart: ^0.68.0` - Data visualization

### Utility Dependencies
- `google_fonts: ^6.2.1` - Custom fonts
- `intl: ^0.19.0` - Internationalization
- `uuid: ^4.4.2` - Unique ID generation
- `equatable: ^2.0.5` - Value comparison

For a complete list, see [pubspec.yaml](pubspec.yaml).

## 🏃 Running the App

### Development Mode
```bash
flutter run
```

### Release Mode (Android)
```bash
flutter build apk --release
```

### Release Mode (iOS)
```bash
flutter build ios --release
```

## 🧪 Testing

### Run Unit Tests
```bash
flutter test
```

### Run Integration Tests
```bash
flutter test integration_test
```

### Test Coverage
```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

## 📁 Project Structure

```
lib/
├── core/                       # Core functionality
│   ├── constants/             # App constants
│   ├── theme/                 # Theme configuration
│   ├── utils/                 # Utility functions
│   ├── widgets/               # Reusable widgets
│   ├── database/              # Database initialization
│   └── providers/             # Global providers
│
├── features/                   # Feature modules
│   ├── home/                  # Home & water tracking
│   │   ├── data/             # Data layer
│   │   ├── domain/           # Domain layer
│   │   └── presentation/     # UI layer
│   │
│   ├── statistics/            # Statistics & analytics
│   ├── achievements/          # Achievements & gamification
│   └── settings/              # Settings & preferences
│
├── app.dart                    # App widget
└── main.dart                   # Entry point
```

## 🎨 Design System

### Color Palette
- **Primary**: Water Blue (#2196F3)
- **Secondary**: Light Blue (#64B5F6)
- **Accent**: Cyan (#00BCD4)
- **Success**: Green (#4CAF50)
- **Warning**: Orange (#FF9800)
- **Error**: Red (#F44336)

### Typography
- Font Family: Poppins (via Google Fonts)
- Headlines: 600-700 weight
- Body: 400 weight
- Labels: 500-600 weight

## 🔧 Configuration

### Setting Up Notifications (Android)

Add to `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM"/>
```

### Setting Up Notifications (iOS)

Notifications are configured automatically. Permissions are requested on first launch.

## 📝 Code Generation

This project uses code generation for Hive type adapters. After modifying any `@HiveType` annotated classes, run:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Or watch for changes:
```bash
flutter pub run build_runner watch
```

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Style
- Follow Dart style guide
- Use `dartfmt` for formatting
- Ensure no linting errors
- Write meaningful commit messages

## 🐛 Troubleshooting

### Common Issues

**Issue**: Build runner fails
```bash
# Solution: Clean and rebuild
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

**Issue**: Hive box not found
```bash
# Solution: Initialize Hive properly in main.dart
# Check that HiveInit.initialize() is called before runApp()
```

**Issue**: Notifications not working
```bash
# Solution: Check permissions in AndroidManifest.xml and Info.plist
# Request permissions in app initialization
```

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Your Name**
- GitHub: [@yourusername](https://github.com/yourusername)
- Email: your.email@example.com

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Riverpod for excellent state management
- Hive for fast local storage
- All open-source contributors

## 📚 Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Riverpod Documentation](https://riverpod.dev/)
- [Hive Documentation](https://docs.hivedb.dev/)
- [Material Design 3](https://m3.material.io/)

## 🗺️ Roadmap

- [ ] Cloud sync functionality
- [ ] Apple Watch / Wear OS support
- [ ] Voice commands integration
- [ ] Weather-based goal adjustment
- [ ] Social features (compete with friends)
- [ ] Export reports as PDF
- [ ] Multi-language support
- [ ] Health app integration (HealthKit/Google Fit)

## ⭐ Star History

If you find this project helpful, please consider giving it a star!

---

Made with ❤️ and Flutter
