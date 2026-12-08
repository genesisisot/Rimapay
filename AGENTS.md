# AGENTS.md - RimaPay

Flutter mobile wallet app (Riverpod, go_router, clean architecture).

## Run Commands

```bash
# Dev (default)
flutter run

# Staging / Production (requires flavor)
flutter run -t lib/mainStaging.dart --flavor staging --debug
flutter run -t lib/mainProd.dart --flavor production --debug

# List available devices
flutter devices
```

## Build Commands

```bash
# Debug APK
flutter build apk --debug

# Release APK (flavor required for staging/prod)
flutter build apk --release --flavor production -t lib/mainProd.dart --no-tree-shake-icons
flutter build apk --release --flavor staging -t lib/mainStaging.dart

# Web release
flutter build web --release
```

**Important**: `--no-tree-shake-icons` is required for release builds (preserves icon font).

**Credentials**: production builds must inject the OAuth client, which is never committed
(public repo) — add `--dart-define=CLIENT_ID=... --dart-define=CLIENT_SECRET=...` to any
release/web build. CI reads them from the `RIMAPAY_CLIENT_ID` / `RIMAPAY_CLIENT_SECRET`
repo secrets; without them the app falls back to the placeholder test client and login 500s.

## Test & Lint

```bash
flutter test                 # all tests
flutter test -n "test_name"  # single test by name
flutter test test/widget_test.dart  # single file
flutter analyze
flutter analyze --fix
```

## Code Generation

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

## CI/CD

- Workflow: `.github/workflows/build.yml`
- Flutter: 3.41.2, Java: 17
- Branches: `dev` (integration; CI tests + staging build), `prod` (release;
  CI tests + signed, obfuscated production AAB artifact), `main` (CI tests +
  production compile check). Work lands on `dev`, then is merged to `prod`.
- Signing: `android/key.properties` locally (never committed), or CI secrets
  `RIMA_UPLOAD_KEYSTORE_BASE64`, `RIMA_UPLOAD_STORE_PASSWORD`,
  `RIMA_UPLOAD_KEY_ALIAS`, `RIMA_UPLOAD_KEY_PASSWORD`. Google Places key:
  `--dart-define=GOOGLE_API_KEY=...` (secret `RIMAPAY_GOOGLE_API_KEY`).
- Play package name: `ng.rimabank.rimamfb` (staging `.stag`). Never change it.
- iOS: bundle ID `ng.rimabank.rimamfb` (same as Play; never change it), display
  name "Rima MFB", iOS 13+, CocoaPods (Swift Package Manager disabled in
  pubspec so the Podfile's `permission_handler` macros apply; only
  `PERMISSION_CAMERA` is enabled). The `ios` CI job (macOS, `prod` and manual
  runs) builds `lib/mainProd.dart`, archives with cloud-managed signing and
  uploads to TestFlight. Secrets: `APPLE_TEAM_ID`, `ASC_KEY_ID`,
  `ASC_ISSUER_ID`, `ASC_KEY_P8_BASE64` (App Store Connect API key, Admin role).
  Without them the job only does an unsigned compile check. iOS can't be built
  on Windows; use CI.

## Project Structure

```
lib/
├── core/           # theme, providers, services, router
├── features/       # auth/, home/, bills/, wallet/, etc.
├── shared/         # reusable widgets
├── Services/       # legacy (migrating to features/)
├── Models/         # data models
└── main*.dart      # entry points
```

## Entry Points

- `main.dart` - dev (default)
- `mainStaging.dart` - staging
- `mainProd.dart` - production

Uses `AppInitializer` from `lib/Utils/MyFlavorsConfig.dart`.

## Key Dependencies

- State: `flutter_riverpod ^2.4.9`, `provider ^6.1.1`
- Router: `go_router ^16.2.1`
- HTTP: `dio ^5.3.3`, `retrofit ^4.0.3`
- Storage: `hive`, `hive_flutter`, `shared_preferences`

## Conventions

- Files: `snake_case.dart`, Classes: `PascalCase`
- Private: `_leadingUnderscore`
- Import order: Dart core → Flutter → third-party → project (relative)

## Theme Files

- Colors: `core/theme/app_colors.dart`
- Text: `core/theme/app_text_styles.dart`
- Spacing: `core/theme/app_spacing.dart`

## Navigation

GoRouter: `context.push('/home')` or `context.push('/user/${user.id}')`