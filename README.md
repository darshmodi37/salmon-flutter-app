# salmon-flutter-app

A Flutter mobile app targeting iOS and Android.

## Tech stack

| Concern | Library |
|---|---|
| UI | Flutter + `material_ui` (Material 3) |
| State management | `flutter_riverpod` |
| Navigation | `go_router` |

## Project structure

```
lib/
  core/
    constants/   # App-wide constants
    errors/      # Error types / failure models
    router/      # GoRouter configuration
    theme/       # AppTheme (light + dark)
    utils/       # Pure helpers
  features/      # One sub-folder per feature (added in later steps)
  shared/
    widgets/     # Reusable widgets shared across features
  main.dart      # App entry point; wraps tree in ProviderScope
assets/
  fonts/
  images/
```

## Getting started

```sh
# Install dependencies
flutter pub get

# Run on a connected device or emulator
flutter run

# Static analysis
flutter analyze

# Tests
flutter test
```

## Dependency notes (`flutter pub outdated` — 2026-12-22)

Direct dependencies are all up-to-date.

Three **transitive** packages have newer versions that are incompatible with
the current SDK constraints and cannot be upgraded without also bumping the
Flutter SDK pin:

| Package | Installed | Latest |
|---|---|---|
| `material_color_utilities` | 0.13.0 | 0.13.1 |
| `test_api` | 0.7.14 | 0.7.16 |
| `vector_math` | 2.4.3 | 2.4.4 |

These are minor patch releases and do not indicate a security or functional
issue. Re-run `flutter pub outdated` after the next Flutter SDK upgrade to
clear them.
