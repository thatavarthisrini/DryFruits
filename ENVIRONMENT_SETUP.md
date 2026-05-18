# Environment Setup Guide

Complete step-by-step instructions to set up the DryFruit Marketplace development environment for Android, iOS, and Web platforms.

## Table of Contents

1. [System Prerequisites](#system-prerequisites)
2. [Flutter SDK Installation](#flutter-sdk-installation)
3. [Android Development Setup](#android-development-setup)
4. [iOS Development Setup](#ios-development-setup)
5. [VS Code Configuration](#vs-code-configuration)
6. [GitHub Setup](#github-setup)
7. [Environment Verification](#environment-verification)

---

## System Prerequisites

### macOS (for iOS builds)

1. **Install Xcode from App Store**
   - Open App Store
   - Search for "Xcode"
   - Click Install (or wait for update)
   - This is a large download (~12GB) - ensure stable connection

2. **Accept Xcode License & Install Components**
   ```bash
   sudo xcode-select --install
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   sudo xcodebuild -runFirstLaunch
   ```

3. **Verify Xcode Installation**
   ```bash
   xcode-select --print-path
   # Should output: /Applications/Xcode.app/Contents/Developer
   ```

4. **Configure Command Line Tools**
   ```bash
   # Open Xcode once manually to accept license
   open /Applications/Xcode.app
   ```

### Windows & Linux

1. **Install Git**
   - **Windows**: Download from [git-scm.com](https://git-scm.com)
   - **Linux**: `sudo apt-get install git`

2. **Configure Git**
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "your.email@example.com"
   ```

### All Platforms

1. **Install Git**
   ```bash
   # Verify installation
   git --version
   ```

2. **Configure Git Globally**
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "your.email@example.com"
   
   # Verify
   git config --global --list
   ```

---

## Flutter SDK Installation

### Step 1: Download Flutter

Visit [flutter.dev/docs/get-started/install](https://flutter.dev/docs/get-started/install) and download the **Stable Channel** release for your OS.

**Recommended:**
- Extract to: `C:\flutter` (Windows) or `~/flutter` (macOS/Linux)
- Use stable channel (not beta/dev)

### Step 2: Add Flutter to PATH

#### Windows
1. Press `Win + X` → System
2. Click "Advanced system settings"
3. Click "Environment Variables"
4. Under "User variables", click "New"
   - Variable name: `PATH`
   - Variable value: `C:\flutter\bin`
5. Click OK and restart terminal

#### macOS/Linux
```bash
export PATH="$PATH:`pwd`/flutter/bin"
```

Add to `~/.zshrc` or `~/.bashrc`:
```bash
echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.zshrc
source ~/.zshrc
```

### Step 3: Run Flutter Doctor

```bash
flutter --version
flutter doctor
```

**Expected Output** (✓ = green check):
```
[✓] Flutter (Channel stable, 3.19.0, on macOS 14.2, locale en-US)
[✓] Android toolchain - develop for Android devices
[✓] Xcode - develop for iOS (iOS 17.2)
[✓] VS Code (version 1.87)
[✓] Connected device (3 available)
```

Fix any issues shown in red with:
```bash
flutter doctor --android-licenses
flutter doctor --verbose
```

---

## Android Development Setup

### Step 1: Install Android Studio

1. Download from [developer.android.com/studio](https://developer.android.com/studio)
2. Run installer and complete setup wizard
3. Choose "Standard" installation
4. Accept Android SDK licenses

### Step 2: Install Android SDK

1. Open Android Studio
2. **Configure** → **SDK Manager**
3. Under "SDK Platforms" tab:
   - Enable **Android API 33** or latest stable
   - Install **Android SDK Platform-Tools**
   - Install **Google Play services**
4. Click "Apply" and wait for downloads (~5-10 GB)

### Step 3: Create Android Virtual Device (AVD)

1. In Android Studio: **Tools** → **Device Manager**
2. Click **"Create Device"**
3. Select device (e.g., Pixel 6 Pro) → Next
4. Select API Level 33 (or latest) → Next
5. Name: `Flutter_Emulator` or similar
6. Click **Finish**

### Step 4: Start Android Emulator

```bash
# List available AVDs
emulator -list-avds

# Start emulator (background)
emulator -avd Flutter_Emulator &

# Or use Android Studio: Tools → Device Manager → Play button

# Verify device is connected
flutter devices
```

**Expected Output:**
```
emulator-5554 • Android SDK built for x86 • android-x86    • Android 13 (API 33)
```

---

## iOS Development Setup (macOS only)

### Step 1: Install CocoaPods

```bash
sudo gem install cocoapods
pod repo update
```

### Step 2: Verify Xcode Command Line Tools

```bash
xcode-select --print-path
# Should show: /Applications/Xcode.app/Contents/Developer

# If not, set it:
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
```

### Step 3: Accept Xcode License

```bash
sudo xcodebuild -license accept
```

### Step 4: Start iOS Simulator

```bash
# List available simulators
xcrun simctl list devices

# Start simulator (macOS 13+ iPhone 15, for example)
open -a Simulator

# Or from Xcode: Xcode → Open Developer Tool → Simulator
```

### Step 5: Verify Flutter iOS Setup

```bash
cd <project-root>
flutter doctor -v
# Check for [✓] Xcode - develop for iOS
```

---

## VS Code Configuration

### Step 1: Install Required Extensions

1. Open VS Code
2. Go to **Extensions** (Ctrl+Shift+X / Cmd+Shift+X)
3. Install:
   - **Flutter** (Dart Code)
   - **Dart** (Dart Code)
   - **GitLens** (eamodio)
   - **Prettier** (esbenp) - or your preferred formatter

### Step 2: Configure Settings

1. **File** → **Preferences** → **Settings**
2. Set:
   ```json
   {
     "editor.formatOnSave": true,
     "editor.defaultFormatter": "Dart-Code.dart-code",
     "[dart]": {
       "editor.formatOnSave": true,
       "editor.rulers": [80, 120]
     },
     "dart.lintProblems": true,
     "dart.flutterSdkPath": "/path/to/flutter"
   }
   ```

### Step 3: Configure Launch Debugger

1. **Run** → **Open Configurations**
2. Select **Flutter** from dropdown
3. Configure for Android, iOS, and Web (see `.vscode/launch.json`)

---

## GitHub Setup

### Step 1: Create Private Repository

1. Go to [github.com](https://github.com)
2. Click **New** → Create repository
3. Name: `dryfruit_marketplace`
4. Privacy: **Private**
5. Add `.gitignore`: Select **Dart**
6. Click **Create repository**

### Step 2: Clone Repository Locally

```bash
git clone https://github.com/<your-username>/dryfruit_marketplace.git
cd dryfruit_marketplace
```

### Step 3: Initialize Flutter Project

```bash
# Create Flutter starter app (or use existing)
flutter create .

# Or if starting fresh:
flutter create dryfruit_marketplace
cd dryfruit_marketplace
```

### Step 4: First Commit & Push

```bash
git add .
git commit -m "Initial Flutter starter project"
git branch -M main
git remote add origin https://github.com/<your-username>/dryfruit_marketplace.git
git push -u origin main
```

### Step 5: Enable GitHub Actions

1. Push code to GitHub
2. Go to **Settings** → **Actions** → **General**
3. Enable **Allow all actions and reusable workflows**
4. Workflow file automatically runs on push/PR

---

## Environment Verification

### Complete Verification Checklist

Run all commands below and verify output:

```bash
# 1. Check Flutter version
flutter --version
# Expected: Flutter 3.19.0 or higher

# 2. Complete health check
flutter doctor -v
# Expected: All [✓] checks pass

# 3. List connected devices
flutter devices
# Expected: At least Android emulator or iOS simulator

# 4. Get project dependencies
cd /path/to/dryfruit_marketplace
flutter pub get
# Expected: 0 errors, no warnings

# 5. Analyze code quality
flutter analyze
# Expected: No errors

# 6. Run tests
flutter test
# Expected: All tests pass

# 7. Run on Android
flutter run -d emulator-5554
# Expected: App launches on emulator

# 8. Run on iOS (macOS)
flutter run -d ios
# Expected: App launches on simulator

# 9. Run on Web
flutter run -d chrome
# Expected: App launches in Chrome browser
```

### Environment Variables (Optional)

Create `.env` file in project root:

```
# Flutter
FLUTTER_SDK_PATH=/path/to/flutter
FLUTTER_VERSION=3.19.0
FLUTTER_CHANNEL=stable

# Android
ANDROID_SDK_ROOT=/path/to/android/sdk
ANDROID_HOME=/path/to/android/sdk
ANDROID_SDK_VERSION=33
ANDROID_MIN_API=21

# iOS
XCODE_VERSION=15.0
MIN_IOS_VERSION=12.0

# Dart
DART_VERSION=3.1.0
```

### Troubleshooting

#### Flutter Doctor Shows Warnings

```bash
# Fix Android licenses
flutter doctor --android-licenses

# Fix Xcode issues
sudo xcode-select --reset
sudo xcode-select --install

# Verbose output for debugging
flutter doctor -v
```

#### Emulator Won't Start

```bash
# Kill any running emulator
adb kill-server

# Restart ADB
adb start-server

# Start emulator with verbose output
emulator -avd Flutter_Emulator -verbose
```

#### iOS Simulator Issues

```bash
# Reset simulator
xcrun simctl erase all

# Restart Simulator daemon
killall "Simulator"
open -a Simulator
```

#### Dependencies Issues

```bash
# Clean and reinstall
flutter clean
flutter pub get

# Or for iOS:
cd ios
rm -rf Pods Podfile.lock
pod install --repo-update
cd ..
flutter clean
flutter pub get
```

---

**Environment Setup Status**: ✅ Complete when all verification steps pass
**Last Updated**: May 17, 2026
