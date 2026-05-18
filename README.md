# DryFruit Marketplace

A modern, cross-platform Flutter application for managing and browsing dry fruit products. Built for Android, iOS, and Web.

## 🎯 Project Overview

**DryFruit Marketplace** is a Flutter-based e-commerce platform that enables users to browse, search, and purchase premium dry fruit products across Android, iOS, and web platforms.

- **Single Codebase**: Flutter enables one codebase for all platforms
- **Cross-Platform**: Android, iOS, and Web support
- **State Management**: Provider + GetX patterns
- **Modern UI**: Material Design 3 with custom theming

## 📋 Quick Start

### Prerequisites

Before you begin, ensure you have:
- **VS Code** installed
- **Git** configured with name and email
- **Internet connection** for SDK downloads

### Installation Steps

1. **Install Flutter SDK**
   ```bash
   # Download and extract Flutter (stable channel)
   # Add flutter/bin to your PATH
   flutter --version
   ```

2. **Install Android Studio & SDK**
   ```bash
   # Download from: https://developer.android.com/studio
   # Install Android SDK 33+ and create AVD
   ```

3. **Install Xcode (macOS only)**
   ```bash
   # Download from App Store or:
   xcode-select --install
   ```

4. **Verify Installation**
   ```bash
   flutter doctor
   ```
   All checks should show green ✓

5. **Clone & Setup Project**
   ```bash
   git clone <your-repo-url>
   cd dryfruit_marketplace
   flutter pub get
   ```

## 🚀 Running the App

### Android Emulator
```bash
flutter run -d emulator-5554
# or use VS Code: Press F5 → Select Android Emulator
```

### iOS Simulator (macOS)
```bash
flutter run -d ios
# or use VS Code: Press F5 → Select iPhone Simulator
```

### Web (Chrome)
```bash
flutter run -d chrome
# or use VS Code: Press F5 → Select Chrome
```

## 📁 Project Structure

```
dryfruit_marketplace/
├── lib/
│   └── main.dart              # App entry point
├── test/
│   └── widget_test.dart       # Widget tests
├── android/                   # Android native code
├── ios/                       # iOS native code
├── web/                       # Web platform code
├── pubspec.yaml               # Dependencies & configuration
├── README.md                  # This file
├── ENVIRONMENT_SETUP.md       # Detailed setup guide
├── DEVELOPMENT_CHECKLIST.md   # Step-by-step checklist
└── .github/workflows/         # CI/CD workflows
```

## 🔧 Environment Variables

Create a `.env` file in the project root (if needed):

```
FLUTTER_VERSION=3.19.0
ANDROID_SDK_VERSION=33
MIN_IOS_VERSION=12.0
DART_VERSION=3.1.0
```

## ✅ Verification Steps

Run the following commands to verify your setup:

```bash
# Check all prerequisites
flutter doctor -v

# Get dependencies
flutter pub get

# Analyze code
flutter analyze

# Run tests
flutter test

# Build and run
flutter run
```

## 🧪 Testing

Run unit and widget tests:

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart

# Run with coverage
flutter test --coverage
```

## 📦 Build & Release

### Android
```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# App Bundle (Play Store)
flutter build appbundle --release
```

### iOS
```bash
# Development build
flutter build ios --debug

# Release build
flutter build ios --release
```

### Web
```bash
# Build for web
flutter build web --release
```

## 📚 Documentation

- [ENVIRONMENT_SETUP.md](ENVIRONMENT_SETUP.md) - Detailed setup instructions per OS
- [DEVELOPMENT_CHECKLIST.md](DEVELOPMENT_CHECKLIST.md) - Step-by-step verification
- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)

## 🤝 Contributing

1. Create a feature branch: `git checkout -b feature/your-feature`
2. Commit changes: `git commit -am 'Add feature'`
3. Push to branch: `git push origin feature/your-feature`
4. Open a Pull Request

All PRs trigger CI workflow: `flutter analyze` and `flutter test`

## 🔄 CI/CD Pipeline

GitHub Actions runs on every push and PR:
- **Analyze**: Code quality checks with `flutter analyze`
- **Test**: Unit and widget tests with `flutter test`
- **Coverage**: Code coverage uploaded to Codecov

See [.github/workflows/flutter_analyze_test.yml](.github/workflows/flutter_analyze_test.yml)

## 📝 License

Private repository - All rights reserved.

## ❓ Troubleshooting

### Flutter Doctor Issues
If `flutter doctor` shows warnings, follow the suggested fixes:

```bash
flutter doctor -v
```

### Android Emulator Won't Start
- Check Android SDK version compatibility
- Increase allocated RAM in AVD settings
- Enable virtualization in BIOS

### iOS Build Failures (macOS)
```bash
cd ios
pod install --repo-update
cd ..
flutter clean
flutter pub get
```

### Web Build Issues
```bash
flutter clean
flutter pub get
flutter run -d chrome --web-renderer html
```

## 📞 Support

For questions or issues:
1. Check [ENVIRONMENT_SETUP.md](ENVIRONMENT_SETUP.md)
2. Review [DEVELOPMENT_CHECKLIST.md](DEVELOPMENT_CHECKLIST.md)
3. Check Flutter [GitHub Issues](https://github.com/flutter/flutter/issues)

---

**Last Updated**: May 17, 2026
**Flutter Version**: 3.19.0 (Stable)
**Dart Version**: 3.1.0+
