# Quick Start Guide

This is a quick reference for getting started with the DryFruit Marketplace project.

## 🚀 5-Minute Setup (if already have Flutter)

```bash
# Clone and setup
git clone <your-repo-url>
cd dryfruit_marketplace
flutter pub get

# Verify installation
flutter doctor

# Run the app
flutter run  # Select device when prompted
```

## 📱 Running on Different Platforms

### Android Emulator
```bash
emulator -avd Flutter_Emulator &  # Start emulator in background
flutter run -d emulator-5554
```

### iOS Simulator (macOS)
```bash
open -a Simulator                 # Start simulator
flutter run -d ios
```

### Web Browser
```bash
flutter run -d chrome
```

## 🔍 Common Commands

```bash
# Check everything is installed correctly
flutter doctor -v

# Get dependencies
flutter pub get

# Check code quality
flutter analyze

# Run unit tests
flutter test

# Build release APK (Android)
flutter build apk --release

# Build App Bundle (Google Play)
flutter build appbundle --release

# Build for iOS
flutter build ios --release
```

## 🐛 Quick Fixes

**Emulator won't start?**
```bash
emulator -avd Flutter_Emulator -no-snapshot-load
```

**iOS build fails?**
```bash
cd ios && pod install --repo-update && cd ..
flutter clean && flutter pub get
```

**Dependencies error?**
```bash
flutter clean
flutter pub get
```

## 📖 Full Documentation

- **Complete Setup**: See [ENVIRONMENT_SETUP.md](ENVIRONMENT_SETUP.md)
- **Full Checklist**: See [DEVELOPMENT_CHECKLIST.md](DEVELOPMENT_CHECKLIST.md)
- **Main README**: See [README.md](README.md)

---

**Questions?** Check the [README.md](README.md) troubleshooting section.
