# Campus Circle - AI Coding Instructions

## Project Overview
Campus Circle is a Flutter application targeting multiple platforms (iOS, Android, Web, Desktop). This is currently a fresh Flutter project with minimal custom code.

## Architecture & Structure
- **Entry Point**: `lib/main.dart` - Standard Flutter app structure with `MyApp` and `MyHomePage`
- **Testing**: Widget tests in `test/` directory using `flutter_test` package
- **Platform Support**: Configured for iOS, Android, Web, Linux, macOS, and Windows
- **State Management**: Currently using built-in StatefulWidget (consider this pattern for new features)

## Development Workflow

### Essential Commands
```bash
# Development
flutter run                    # Run on connected device/simulator
flutter run -d chrome         # Run on web browser
flutter hot-reload            # Triggered automatically on save

# Testing & Quality
flutter test                  # Run all tests
flutter analyze              # Static analysis using rules from analysis_options.yaml
flutter pub get              # Install dependencies after pubspec.yaml changes
```

### Key Files to Update Together
- `pubspec.yaml` + `flutter pub get` - Always run pub get after dependency changes
- `lib/main.dart` + `test/widget_test.dart` - Keep tests in sync with main app changes
- Platform-specific configs (when adding features):
  - `android/app/build.gradle.kts` - Android settings
  - `ios/Runner/Info.plist` - iOS settings

## Code Patterns & Conventions

### Widget Structure
Follow the established pattern in `main.dart`:
```dart
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Widget();
  }
}
```

### State Management
- Use StatefulWidget for local component state (see `_MyHomePageState`)
- Call `setState(() {})` to trigger rebuilds
- Consider extracting complex widgets into separate files as the app grows

### Testing Patterns
- Follow the pattern in `test/widget_test.dart`
- Use `WidgetTester` for widget testing
- Test widget interactions with `tester.tap()` and verify with `expect(find.text())`

## Dependencies & Configuration
- **Linting**: Uses `flutter_lints ^5.0.0` with rules in `analysis_options.yaml`
- **Icons**: Material and Cupertino icons available
- **SDK**: Dart ^3.9.2
- **Build**: Gradle Kotlin DSL for Android builds

## Development Guidelines
- Hot reload is your friend - save files to see changes instantly
- Follow Material Design patterns (already configured)
- Add new screens as separate StatefulWidget/StatelessWidget classes
- Place shared widgets in `lib/widgets/` (create as needed)
- Use meaningful widget names and maintain the `const` constructor pattern
- Test widget interactions and state changes, not just static rendering

## Platform-Specific Notes
- Android: Uses Gradle with Kotlin DSL (`.kts` files)
- iOS: Standard Xcode project structure in `ios/`
- Web: Basic HTML setup in `web/index.html`
- Desktop: CMake build system for Linux/Windows, Xcode for macOS

When adding new features, create appropriate directory structure (e.g., `lib/screens/`, `lib/services/`, `lib/models/`) and maintain consistency with Flutter conventions.