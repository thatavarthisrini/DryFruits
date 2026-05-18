# DryFruit Marketplace - Project Structure

## Directory Overview

```
dryfruit_marketplace/
│
├── lib/                          # Dart source code
│   └── main.dart                 # App entry point
│
├── test/                         # Unit and widget tests
│   └── widget_test.dart          # Example widget test
│
├── android/                      # Android platform code (auto-generated)
│   ├── app/
│   └── gradle/
│
├── ios/                          # iOS platform code (auto-generated)
│   ├── Runner/
│   └── Podfile
│
├── web/                          # Web platform code (auto-generated)
│   ├── index.html
│   └── main.dart (web entry point)
│
├── windows/                      # Windows platform code (auto-generated)
├── macos/                        # macOS platform code (auto-generated)
├── linux/                        # Linux platform code (auto-generated)
│
├── assets/                       # Static assets (images, data, icons)
│   ├── images/
│   ├── icons/
│   └── data/
│
├── docs/                         # Documentation
│   ├── GIT_WORKFLOW.md          # Git contribution guide
│   ├── TESTING_GUIDE.md         # Testing documentation
│   ├── TROUBLESHOOTING.md       # Troubleshooting guide
│   └── PROJECT_STRUCTURE.md     # This file
│
├── .github/                      # GitHub configuration
│   └── workflows/
│       └── flutter_analyze_test.yml  # CI/CD workflow
│
├── .vscode/                      # VS Code configuration
│   ├── launch.json              # Debug configurations
│   ├── settings.json            # IDE settings
│   └── extensions.json          # Recommended extensions
│
├── pubspec.yaml                  # Flutter/Dart dependencies and config
├── analysis_options.yaml         # Linter rules
│
├── README.md                     # Main documentation
├── QUICKSTART.md                 # Quick start guide
├── ENVIRONMENT_SETUP.md          # Detailed setup instructions
├── DEVELOPMENT_CHECKLIST.md      # Step-by-step checklist
│
├── verify_environment.sh         # Environment verification (macOS/Linux)
├── verify_environment.bat        # Environment verification (Windows)
│
└── .gitignore                    # Git ignore rules
```

## Key Directories

### `/lib/` - Application Source Code
The main Dart code for the Flutter application. Start here when adding features.

**Structure**:
```
lib/
├── main.dart                    # App entry point
├── screens/                     # Full page screens
│   ├── home_screen.dart
│   ├── product_list_screen.dart
│   └── product_detail_screen.dart
├── widgets/                     # Reusable widgets
│   ├── product_card.dart
│   ├── custom_button.dart
│   └── app_bar.dart
├── models/                      # Data models
│   ├── product.dart
│   ├── user.dart
│   └── order.dart
├── services/                    # API and data services
│   ├── api_service.dart
│   ├── auth_service.dart
│   └── product_service.dart
├── providers/                   # State management (Provider)
│   ├── product_provider.dart
│   ├── user_provider.dart
│   └── auth_provider.dart
├── utils/                       # Helper functions
│   ├── constants.dart
│   ├── validators.dart
│   └── formatters.dart
└── config/                      # Configuration
    ├── theme.dart              # App theme
    ├── routes.dart             # Route definitions
    └── app_config.dart         # App configuration
```

### `/test/` - Automated Tests
Unit tests, widget tests, and integration tests go here.

**Structure**:
```
test/
├── widget_test.dart             # Widget tests
├── unit/
│   ├── models/                 # Model tests
│   ├── services/               # Service tests
│   └── providers/              # Provider tests
├── widget/
│   ├── screens/                # Screen tests
│   └── widgets/                # Widget tests
├── integration/                 # Integration tests
└── fixtures/                    # Mock data and fixtures
```

### `/android/` - Android Platform Code
Auto-generated Android project. Modify for native Android features or configuration.

**Key files**:
- `android/app/build.gradle` - App build configuration
- `android/app/src/AndroidManifest.xml` - App manifest
- `android/gradle/wrapper/gradle-wrapper.properties` - Gradle version

### `/ios/` - iOS Platform Code
Auto-generated iOS project. Modify for native iOS features or configuration.

**Key files**:
- `ios/Podfile` - CocoaPods dependencies
- `ios/Runner/Info.plist` - iOS app configuration
- `ios/Runner.xcworkspace/` - Xcode workspace (use this, not .xcodeproj)

### `/web/` - Web Platform Code
Web-specific code and assets.

**Key files**:
- `web/index.html` - HTML entry point
- `web/main.dart` - Web app entry (different from lib/main.dart for some apps)

### `/assets/` - Static Assets
Images, data files, and other static resources.

**Structure**:
```
assets/
├── images/
│   ├── splash.png
│   ├── logo.png
│   └── products/
├── icons/
│   ├── ic_home.svg
│   ├── ic_search.svg
│   └── ic_profile.svg
└── data/
    ├── products.json
    └── categories.json
```

### `/docs/` - Documentation
Project-specific documentation (not auto-generated API docs).

**Contents**:
- Architecture decisions
- Setup guides
- Contributing guidelines
- Troubleshooting
- API documentation

### `/.github/workflows/` - CI/CD Configuration
GitHub Actions workflows for continuous integration.

**Current workflows**:
- `flutter_analyze_test.yml` - Analyze code and run tests on PR/push

## Important Files

### `pubspec.yaml`
Defines Flutter project metadata, dependencies, and asset declarations.

**Key sections**:
- `name`, `description`, `version` - Project metadata
- `environment` - Required Dart SDK version
- `dependencies` - Production dependencies
- `dev_dependencies` - Development-only dependencies
- `flutter` - Flutter-specific config (assets, fonts)

### `analysis_options.yaml`
Dart linter configuration. Defines code quality rules.

**Usage**:
```bash
flutter analyze  # Runs linter rules defined here
```

### `.vscode/settings.json`
VS Code editor configuration for this project.

**Configured**:
- Dart formatter
- Format on save
- Ruler at 80/120 characters
- Excluded folders

### `.github/workflows/*.yml`
GitHub Actions workflows. Run automatically on push/PR.

**Current workflows**:
- Code analysis with `flutter analyze`
- Tests with `flutter test`
- Coverage reporting

## Asset References

Reference assets in code using `pubspec.yaml` declarations:

```dart
// Image from assets
Image.asset('assets/images/logo.png')

// Using AssetImage
decoration: BoxDecoration(
  image: DecorationImage(
    image: AssetImage('assets/images/background.png'),
  ),
)

// SVG using flutter_svg
SvgPicture.asset('assets/icons/ic_home.svg')
```

## Platform-Specific Files

### Modify App Icon
- **Android**: `android/app/src/main/res/` (all drawable-* folders)
- **iOS**: `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
- **Web**: `web/favicon.png` and `web/icons/`
- **macOS**: `macos/Runner/Assets.xcassets/AppIcon.appiconset/`

### App Name
- **Android**: `android/app/src/main/AndroidManifest.xml` - `android:label`
- **iOS**: `ios/Runner/Info.plist` - `CFBundleName`
- **Web**: `web/index.html` - `<title>`
- **macOS**: `macos/Runner/Info.plist` - `CFBundleName`

### App Permissions
- **Android**: `android/app/src/main/AndroidManifest.xml`
- **iOS**: `ios/Runner/Info.plist` (add keys as needed)

## Generated Directories (Do Not Commit)

These are auto-generated and should be in `.gitignore`:

- `.dart_tool/` - Dart tool cache
- `build/` - Build output
- `.packages` - Dependency package mappings
- `.flutter-plugins` - Plugin manifest
- `coverage/` - Test coverage reports

## Adding New Directories

When adding new feature areas:

1. Create feature directory under `lib/`
   ```bash
   mkdir lib/features/shopping_cart
   ```

2. Create test parallel structure
   ```bash
   mkdir test/features/shopping_cart
   ```

3. Keep tests near code being tested

4. Use meaningful directory names (not "utils", "common", etc.)

## Best Practices

1. **Organization**: Keep related code together (screens, widgets, services)
2. **Separation**: Separate concerns (UI, logic, data)
3. **Testing**: Mirror test structure to source structure
4. **Assets**: Organize assets by type (images, icons, data)
5. **Documentation**: Keep README and docs in sync with code

---

For more information, see:
- [README.md](../README.md)
- [DEVELOPMENT_CHECKLIST.md](../DEVELOPMENT_CHECKLIST.md)
- [ENVIRONMENT_SETUP.md](../ENVIRONMENT_SETUP.md)
