# Development Checklist

Complete ordered checklist for setting up the DryFruit Marketplace development environment. ✅ Check off each item as completed.

---

## Phase 1: System Prerequisites

### macOS (for iOS builds)

- [ ] **1.1** Download Xcode from App Store (15GB+, allow 30-60 minutes)
- [ ] **1.2** Open Xcode → Accept license agreement
- [ ] **1.3** Run `sudo xcode-select --install` in Terminal
- [ ] **1.4** Verify: `xcode-select --print-path` outputs `/Applications/Xcode.app/Contents/Developer`
- [ ] **1.5** Run `sudo xcodebuild -license accept` to accept license

### Windows/Linux/All Platforms

- [ ] **1.6** Install Git from [git-scm.com](https://git-scm.com) or `apt-get install git`
- [ ] **1.7** Verify Git: `git --version`
- [ ] **1.8** Configure Git name: `git config --global user.name "Your Name"`
- [ ] **1.9** Configure Git email: `git config --global user.email "your@email.com"`
- [ ] **1.10** Verify config: `git config --global --list`

**Status**: ☐ Phase 1 Complete

---

## Phase 2: Flutter SDK Installation

- [ ] **2.1** Download Flutter SDK (Stable) from [flutter.dev/docs/get-started/install](https://flutter.dev/docs/get-started/install)
- [ ] **2.2** Extract to `C:\flutter` (Windows) or `~/flutter` (macOS/Linux)
- [ ] **2.3** Add Flutter to PATH:
  - **Windows**: Environment Variables → Add `C:\flutter\bin`
  - **macOS/Linux**: `echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.zshrc && source ~/.zshrc`
- [ ] **2.4** Verify Flutter: `flutter --version` (should show 3.19.0+)
- [ ] **2.5** Run full health check: `flutter doctor`
- [ ] **2.6** Accept Android licenses: `flutter doctor --android-licenses`
- [ ] **2.7** Verify output shows all ✓ checks (no red X marks)

**Status**: ☐ Phase 2 Complete

---

## Phase 3: Android Development Setup

- [ ] **3.1** Download Android Studio from [developer.android.com/studio](https://developer.android.com/studio)
- [ ] **3.2** Run installer → Select "Standard" installation
- [ ] **3.3** Open Android Studio
- [ ] **3.4** Configure → SDK Manager
- [ ] **3.5** Install Android SDK:
  - [ ] Android API Level 33 or latest stable
  - [ ] Android SDK Platform-Tools
  - [ ] Google Play services
- [ ] **3.6** Wait for installation to complete (~5-10 GB)
- [ ] **3.7** Close SDK Manager
- [ ] **3.8** Create Android Virtual Device (AVD):
  - [ ] Tools → Device Manager
  - [ ] Create Device
  - [ ] Select "Pixel 6 Pro" or similar
  - [ ] Select API Level 33
  - [ ] Name it "Flutter_Emulator"
- [ ] **3.9** Click "Finish"
- [ ] **3.10** Start emulator: `emulator -avd Flutter_Emulator &`
- [ ] **3.11** Verify: `flutter devices` shows `emulator-5554`

**Status**: ☐ Phase 3 Complete

---

## Phase 4: iOS Development Setup (macOS Only)

- [ ] **4.1** Install CocoaPods: `sudo gem install cocoapods`
- [ ] **4.2** Update Pod repository: `pod repo update`
- [ ] **4.3** Verify Xcode CLI: `xcode-select --print-path`
- [ ] **4.4** Set Xcode path: `sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer`
- [ ] **4.5** Accept Xcode license: `sudo xcodebuild -license accept`
- [ ] **4.6** Start iOS Simulator: `open -a Simulator`
- [ ] **4.7** Verify simulator is running (watch for icon in dock)
- [ ] **4.8** List simulators: `xcrun simctl list devices`

**Status**: ☐ Phase 4 Complete

---

## Phase 5: VS Code Configuration

- [ ] **5.1** Open VS Code
- [ ] **5.2** Open Extensions (Ctrl+Shift+X / Cmd+Shift+X)
- [ ] **5.3** Install **Flutter** extension (Dart Code)
- [ ] **5.4** Install **Dart** extension (Dart Code)
- [ ] **5.5** Install **GitLens** extension (eamodio)
- [ ] **5.6** Install **Prettier** extension (esbenp)
- [ ] **5.7** Open Settings (Ctrl+, / Cmd+,)
- [ ] **5.8** Configure format on save:
  ```json
  {
    "editor.formatOnSave": true,
    "editor.defaultFormatter": "Dart-Code.dart-code"
  }
  ```
- [ ] **5.9** Verify `.vscode/launch.json` exists in project
- [ ] **5.10** Verify `.vscode/settings.json` configured correctly

**Status**: ☐ Phase 5 Complete

---

## Phase 6: GitHub Repository Setup

- [ ] **6.1** Log in to [github.com](https://github.com)
- [ ] **6.2** Click **New** repository
- [ ] **6.3** Name: `dryfruit_marketplace`
- [ ] **6.4** Set to **Private**
- [ ] **6.5** Add `.gitignore`: **Dart**
- [ ] **6.6** Click **Create repository**
- [ ] **6.7** Copy HTTPS clone URL
- [ ] **6.8** Clone locally: `git clone <URL>`
- [ ] **6.9** Navigate to project: `cd dryfruit_marketplace`
- [ ] **6.10** Create Flutter project: `flutter create .` (or manually create files)
- [ ] **6.11** Stage files: `git add .`
- [ ] **6.12** Commit: `git commit -m "Initial Flutter starter project"`
- [ ] **6.13** Create main branch: `git branch -M main`
- [ ] **6.14** Add remote: `git remote add origin <URL>`
- [ ] **6.15** Push to GitHub: `git push -u origin main`

**Status**: ☐ Phase 6 Complete

---

## Phase 7: Environment Verification

### Flutter Health Check
- [ ] **7.1** Run: `flutter doctor -v`
- [ ] **7.2** Verify all items show ✓ (green checkmarks)
- [ ] **7.3** No red X marks or warnings

### Project Setup
- [ ] **7.4** Navigate to project: `cd dryfruit_marketplace`
- [ ] **7.5** Get dependencies: `flutter pub get`
- [ ] **7.6** Verify: Command completes without errors

### Code Quality
- [ ] **7.7** Run analyzer: `flutter analyze`
- [ ] **7.8** Result: "No issues found!" or similar

### Testing
- [ ] **7.9** Run tests: `flutter test`
- [ ] **7.10** Verify: All tests pass (or show in output)

**Status**: ☐ Phase 7 Complete

---

## Phase 8: Run & Verify on All Platforms

### Android Emulator
- [ ] **8.1** Start Android emulator: `emulator -avd Flutter_Emulator &`
- [ ] **8.2** Wait for emulator boot (2-5 minutes)
- [ ] **8.3** Run app: `flutter run -d emulator-5554`
- [ ] **8.4** App should launch with brown/tan color scheme
- [ ] **8.5** Tap "Increment Counter" button
- [ ] **8.6** Verify counter increments on screen
- [ ] **8.7** Hot reload (R in terminal) works
- [ ] **8.8** Hot restart (Shift+R in terminal) works
- [ ] **8.9** Stop emulator: `flutter run -d emulator-5554` then `Q`

### iOS Simulator (macOS)
- [ ] **8.10** Start iOS Simulator: `open -a Simulator`
- [ ] **8.11** Run app: `flutter run -d ios`
- [ ] **8.12** App should launch in simulator
- [ ] **8.13** Tap "Increment Counter" button
- [ ] **8.14** Verify counter increments
- [ ] **8.15** Hot reload (R) works
- [ ] **8.16** Hot restart (Shift+R) works
- [ ] **8.17** Stop app: Q in terminal

### Web (Chrome)
- [ ] **8.18** Run web: `flutter run -d chrome`
- [ ] **8.19** Chrome browser opens automatically
- [ ] **8.20** App displays in browser at `localhost:xxxxx`
- [ ] **8.21** Tap "Increment Counter" button
- [ ] **8.22** Verify counter increments
- [ ] **8.23** Hot reload (R) works
- [ ] **8.24** Responsive design works on resize
- [ ] **8.25** Stop app: Q in terminal

**Status**: ☐ Phase 8 Complete

---

## Phase 9: CI/CD Skeleton Setup

- [ ] **9.1** Verify `.github/workflows/flutter_analyze_test.yml` exists
- [ ] **9.2** Check file contains:
  - [ ] `flutter analyze` step
  - [ ] `flutter test` step
  - [ ] Triggers on push and PR
- [ ] **9.3** Push to GitHub: `git add .` → `git commit -m "Add CI workflow"` → `git push`
- [ ] **9.4** Go to GitHub repository
- [ ] **9.5** Click **Actions** tab
- [ ] **9.6** Verify workflow runs on latest commit
- [ ] **9.7** Check that "Flutter Analyze" and "Flutter Test" jobs show ✓

**Status**: ☐ Phase 9 Complete

---

## Phase 10: Documentation

- [ ] **10.1** Verify `README.md` exists in project root
- [ ] **10.2** Verify `ENVIRONMENT_SETUP.md` exists
- [ ] **10.3** Verify `DEVELOPMENT_CHECKLIST.md` (this file) exists
- [ ] **10.4** README includes:
  - [ ] Quick start section
  - [ ] Running instructions (Android, iOS, Web)
  - [ ] Project structure
  - [ ] Testing commands
  - [ ] Build commands
- [ ] **10.5** ENVIRONMENT_SETUP includes all installation steps
- [ ] **10.6** All links are relative and work correctly
- [ ] **10.7** Commit documentation: `git add .` → `git commit -m "Add documentation"` → `git push`

**Status**: ☐ Phase 10 Complete

---

## Phase 11: Final Verification

- [ ] **11.1** Run `flutter clean`
- [ ] **11.2** Run `flutter pub get`
- [ ] **11.3** Run `flutter analyze` → No issues
- [ ] **11.4** Run `flutter test` → All pass
- [ ] **11.5** Run on Android → App launches and works
- [ ] **11.6** Run on iOS → App launches and works (macOS)
- [ ] **11.7** Run on Web → App launches and works
- [ ] **11.8** All GitHub commits are pushed
- [ ] **11.9** GitHub Actions workflow has run successfully
- [ ] **11.10** Repository is accessible and private

**Status**: ☐ Phase 11 Complete

---

## ✅ Setup Complete!

**All phases complete?** You now have a fully functional development environment for DryFruit Marketplace!

### Next Steps:
1. Start building features on `develop` branch: `git checkout -b develop`
2. Create feature branches: `git checkout -b feature/your-feature-name`
3. Make changes, test locally, then push and create PRs
4. CI workflow automatically runs `flutter analyze` and `flutter test`

### Useful Commands Reference:

```bash
# Development
flutter run                      # Run with selected device
flutter run -d <device-id>     # Run on specific device
flutter pub get                 # Get dependencies
flutter clean                   # Clean build artifacts

# Testing & Analysis
flutter analyze                 # Check code quality
flutter test                    # Run unit tests
flutter test --coverage         # Run with coverage report

# Building
flutter build apk               # Build Android APK
flutter build appbundle         # Build Android App Bundle
flutter build ios               # Build iOS app
flutter build web               # Build Web app

# Git Workflow
git checkout -b feature/name    # Create feature branch
git add .                       # Stage changes
git commit -m "message"         # Commit
git push origin feature/name    # Push to GitHub
# Create PR on GitHub for review
```

---

**Setup Completed On**: _____________________
**Developer Name**: _____________________
**Date**: May 17, 2026
