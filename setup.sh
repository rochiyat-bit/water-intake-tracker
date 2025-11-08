#!/bin/bash

echo "🚀 Setting up Water Intake Tracker App..."
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null
then
    echo "❌ Flutter is not installed. Please install Flutter first."
    echo "Visit: https://docs.flutter.dev/get-started/install"
    exit 1
fi

echo "✅ Flutter is installed"
flutter --version
echo ""

# Clean previous builds
echo "🧹 Cleaning previous builds..."
flutter clean
echo ""

# Get dependencies
echo "📦 Getting dependencies..."
flutter pub get
echo ""

# Generate code (Hive adapters)
echo "⚙️  Generating code (Hive adapters, etc.)..."
flutter pub run build_runner build --delete-conflicting-outputs
echo ""

# Check for errors
if [ $? -eq 0 ]; then
    echo "✅ Code generation successful"
else
    echo "⚠️  Code generation had warnings, but continuing..."
fi

# Analyze code
echo "🔍 Analyzing code..."
flutter analyze
echo ""

# Run tests
echo "🧪 Running tests..."
flutter test
echo ""

# Check devices
echo "📱 Available devices:"
flutter devices
echo ""

echo "✅ Setup complete!"
echo ""
echo "To run the app:"
echo "  flutter run"
echo ""
echo "To build for release:"
echo "  flutter build apk --release  (Android)"
echo "  flutter build ios --release  (iOS)"
echo ""
echo "Happy coding! 💧"
