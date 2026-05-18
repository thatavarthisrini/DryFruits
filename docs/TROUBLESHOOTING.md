# Troubleshooting Guide

Common issues and solutions for the DryFruit Marketplace development environment.

## Table of Contents

1. [Flutter Doctor Issues](#flutter-doctor-issues)
2. [Android Development](#android-development)
3. [iOS Development (macOS)](#ios-development-macos)
4. [Dependency Issues](#dependency-issues)
5. [Runtime Errors](#runtime-errors)
6. [Performance Issues](#performance-issues)

---

## Flutter Doctor Issues

### Missing Android SDK

**Error**: `Android SDK not found`

**Solution**:
```bash
# Check Android SDK location
flutter config --android-sdk-path

# Set Android SDK path if not found
flutter config --android-sdk-path /path/to/android/sdk

# Or set environment variable
export ANDROID_HOME=/path/to/android/sdk
export PATH=$PATH:$ANDROID_HOME/tools:$ANDROID_HOME/platform-tools
```

### Android Licenses Not Accepted

**Error**: `Android licenses not accepted`

**Solution**:
```bash
flutter doctor --android-licenses
# Accept all licenses by typing 'y' and pressing Enter
```

### Xcode Issues (macOS)

**Error**: `Xcode not found` or `Xcode version too old`

**Solution**:
```bash
# Reset Xcode path
sudo xcode-select --reset

# Or set manually
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer

# Verify
xcode-select --print-path
```

### Java/JDK Not Found

**Error**: `Java not found` or `JDK not compatible`

**Solution**:
```bash
# Check if Java is installed
java -version

# On macOS, install via Homebrew
brew install openjdk@11

# Set JAVA_HOME
export JAVA_HOME=$(/usr/libexec/java_home)
```

---

## Android Development

### Emulator Won't Start

**Error**: Emulator crashes or won't boot

**Solution**:
```bash
# Kill any running emulator
adb kill-server

# Restart ADB daemon
adb start-server

# Start emulator without snapshot (slower but more stable)
emulator -avd Flutter_Emulator -no-snapshot-load

# Or with more RAM allocated
emulator -avd Flutter_Emulator -memory 2048
```

### AVD Creation Failed

**Error**: `Cannot create Android Virtual Device`

**Solution**:
```bash
# Verify SDK is properly installed
Android Studio → SDK Manager → Verify Android API installed

# Create AVD from command line
avdmanager create avd -n Flutter_Emulator -k "system-images;android-33;google_apis;x86_64"
```

### `flutter run` Can't Find Device

**Error**: `No supported devices found`

**Solution**:
```bash
# List available devices
flutter devices

# Start emulator explicitly
emulator -avd Flutter_Emulator &

# Wait a few seconds, then try again
sleep 5
flutter devices
```

### Build Cache Corrupted

**Error**: Random build errors, package conflicts

**Solution**:
```bash
# Complete clean
flutter clean
rm -rf pubspec.lock
flutter pub get

# Rebuild
flutter run
```

---

## iOS Development (macOS)

### CocoaPods Issues

**Error**: `Pod install failed` or `Podfile lock mismatch`

**Solution**:
```bash
cd ios
rm -rf Pods Podfile.lock
pod install --repo-update
cd ..
flutter clean
flutter pub get
flutter run -d ios
```

### iOS Build Fails with "Module not found"

**Error**: `Cannot import Flutter module`

**Solution**:
```bash
# Reset Xcode build cache
rm -rf ~/Library/Developer/Xcode/DerivedData/*
rm -rf ios/Pods
rm -f ios/Podfile.lock

# Reinstall pods
cd ios
pod install --repo-update
cd ..
flutter run -d ios
```

### Simulator Very Slow

**Error**: Simulator is laggy, unresponsive

**Solution**:
```bash
# Kill simulator and restart
killall "Simulator"

# Start fresh
open -a Simulator

# Or use a faster device
xcrun simctl list devices | grep -i iphone
```

### iOS Build Hangs

**Error**: Build takes very long, appears stuck

**Solution**:
```bash
# Add verbose output
flutter run -d ios -v

# Kill any hung Xcode processes
killall xcodebuild

# Try with fresh build
flutter clean
flutter run -d ios
```

---

## Dependency Issues

### Pub Get Fails

**Error**: `Failed to resolve dependency`

**Solution**:
```bash
# Clear pub cache
flutter pub cache clean

# Update pub
flutter pub upgrade

# Get dependencies
flutter pub get

# Or upgrade dependencies
flutter pub upgrade --major-versions
```

### Version Conflict

**Error**: `Version conflict in pubspec.yaml`

**Solution**:
```bash
# Update all dependencies to compatible versions
flutter pub upgrade

# Or check specific package
flutter pub outdated
```

### Dart SDK Version Mismatch

**Error**: `Dart SDK version too old`

**Solution**:
```bash
# Update Flutter (which includes Dart)
flutter upgrade

# Check versions
flutter --version
dart --version
```

---

## Runtime Errors

### "Package not found" Error

**Error**: `Failed to load platform channel`

**Solution**:
```bash
# Verify dependencies are installed
flutter pub get

# Rebuild app
flutter clean
flutter run

# Or check for typos in pubspec.yaml
flutter pub get --dry-run
```

### State Management Issues

**Error**: `Provider not found` or `State not updating`

**Solution**:
```dart
// Ensure MultiProvider wraps your MaterialApp
MaterialApp(
  home: MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => MyProvider()),
    ],
    child: HomePage(),
  ),
)
```

### Hot Reload Not Working

**Error**: Changes don't appear after hot reload

**Solution**:
```bash
# Use hot restart instead
# Press Shift+R in terminal running flutter run
# Or just stop and restart

# Or check for errors in console
# Errors prevent hot reload from working

# Full restart
flutter run  # Stop current instance first
```

### App Crashes on Startup

**Error**: `NoSuchMethodError` or `Exception in main.dart`

**Solution**:
1. Check terminal output for full error
2. Add error handling:
```dart
void main() {
  runZonedGuarded(
    () {
      runApp(const DryFruitApp());
    },
    (error, stackTrace) {
      print('Error: $error');
      print('Stack trace: $stackTrace');
    },
  );
}
```

---

## Performance Issues

### App Is Slow/Laggy

**Solution**:
```bash
# Run in release mode (not debug)
flutter run --release

# Check for heavy operations on UI thread
# Use Flutter DevTools to profile
flutter pub global activate devtools
devtools
```

### High Memory Usage

**Solution**:
```dart
// Dispose resources properly
@override
void dispose() {
  _controller.dispose();
  _listener.cancel();
  super.dispose();
}

// Use const constructors
const SizedBox(height: 16)  // Not SizedBox(height: 16)
```

### Build Takes Too Long

**Solution**:
```bash
# Enable incremental builds
flutter run --incremental

# Check for heavy dependencies in pubspec.yaml
# Consider lazy loading large packages

# Use compilation mode
flutter run --profile  # Better than release for testing
```

---

## Network/API Issues

### HTTP Request Fails

**Error**: `Failed to connect` or `Certificate error`

**Solution**:
```dart
// Add error handling
try {
  final response = await http.get(url);
  // Handle response
} on SocketException {
  print('Network error');
} catch (e) {
  print('Error: $e');
}

// For development, disable SSL (not for production!)
var client = HttpClient();
client.badCertificateCallback = (cert, host, port) => true;
```

### CORS Errors (Web)

**Error**: `Cross-Origin Request Blocked`

**Solution**:
```bash
# Run Flutter web with web-renderer
flutter run -d chrome --web-renderer html

# Or use web-socket for local testing
flutter run -d chrome --dart-observe-logging
```

---

## General Debugging Tips

1. **Check Flutter Doctor**
   ```bash
   flutter doctor -v
   ```

2. **Enable Verbose Logging**
   ```bash
   flutter run -v
   ```

3. **Use DevTools**
   ```bash
   flutter pub global activate devtools
   flutter pub global run devtools
   ```

4. **Check Console Output**
   - Look for error messages and stack traces
   - Use `print()` for debugging

5. **Search GitHub Issues**
   - [flutter/flutter issues](https://github.com/flutter/flutter/issues)
   - [Your repository issues](https://github.com/your-repo/issues)

---

## Still Stuck?

If you can't find a solution:

1. **Search**: GitHub issues and Stack Overflow
2. **Ask**: Flutter community Discord or subreddit
3. **Report**: Open an issue on the Flutter repository
4. **Share**: Full error output and `flutter doctor -v` info

---

**Last Updated**: May 17, 2026
