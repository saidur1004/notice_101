# AI USAGE LOG — Notice 101

> This document maintains a transparent, chronological log of all AI-assisted development activities for the **Notice 101** Flutter assessment (10 Minute School — Junior Product Engineer, Flutter). Every entry reflects actual executed work, decisions made, files created/modified, and verified results.

---

## Entry #1 — Source Analysis, Project Setup, Architecture Scaffold & Roadmap

- **Date:** 2026-12-14
- **Phase / Task:** Phase 1 (Step 1) — Source Files Analysis & Initial Project Setup
- **AI Tool / Agent:** Antigravity Coding Agent
- **Prompt / Instruction Summary:**
  - Read and analyze `Draft/jobdetails.txt` and `Draft/Assessment Brief.pdf` as the primary source of truth without altering brief requirements or making unverified assumptions.
  - Create Flutter project `notice_101` (Display Name: `Notice 101`, Organization: `com.saidur.notice101`) at `Ten10MS/notice_101/`.
  - Configure all required dependencies (`flutter_riverpod`, `riverpod_annotation`, `build_runner`, `riverpod_generator`, `freezed_annotation`, `freezed`, `json_annotation`, `json_serializable`, `dio`, `shared_preferences`, `go_router`, `easy_localization`, `shimmer`, `url_launcher`) and run `flutter pub get`.
  - Create the Clean Architecture folder structure (`lib/core/...`, `lib/features/notices/{domain,data,presentation}/...`) and register `assets/translations/` and `assets/mock/` in `pubspec.yaml`.
  - Create `PROJECT_ROADMAP.md` and `AI_USAGE_LOG.md` (with this prompt as Entry #1).
  - Strictly do **not** implement any feature code, models, providers, routing, or UI in Step 1.
  - Verify setup with `flutter pub get` and `flutter analyze`.

- **AI Actions Performed:**
  1. Read and analyzed `Draft/jobdetails.txt`, all 4 pages (text + wireframes) of `Draft/Assessment Brief.pdf`, and the two reference design screenshots.
  2. Verified environment tooling (`Flutter 3.47.4` stable, `Dart 3.13.3`) and confirmed `Ten10MS/notice_101` did not already exist.
  3. Created the Flutter project using `flutter create --org com.saidur.notice101 --project-name notice_101 notice_101`.
  4. Updated Android app display label in `android/app/src/main/AndroidManifest.xml` to `Notice 101` (matching iOS `CFBundleDisplayName`).
  5. Installed all 10 runtime dependencies and 4 dev dependencies via `flutter pub add` to guarantee latest compatible versions for Dart `3.13.3` / Flutter `3.47.4`.
  6. Updated `pubspec.yaml` description and registered `assets/translations/` and `assets/mock/`.
  7. Created all 14 Clean Architecture and asset directories under `lib/` and `assets/`.
  8. Authored `PROJECT_ROADMAP.md` covering all assessment requirements, architecture, strategies, identified brief ambiguities, bonus feature plan, and submission checklist.
  9. Executed `flutter pub get` and `flutter analyze` to verify baseline project health.

- **Files Created / Modified:**
  - Created Flutter project scaffold at `Ten10MS/notice_101/` (116 initial files).
  - Modified `notice_101/android/app/src/main/AndroidManifest.xml` (`android:label="Notice 101"`).
  - Modified `notice_101/pubspec.yaml` (dependencies, dev_dependencies, project description, asset directories).
  - Created Clean Architecture & asset directories:
    - `lib/core/{theme,router,network,constants}/`
    - `lib/features/notices/domain/{entities,repositories}/`
    - `lib/features/notices/data/{models,datasources,repositories}/`
    - `lib/features/notices/presentation/{providers,screens,widgets}/`
    - `assets/{translations,mock}/`
  - Created `notice_101/PROJECT_ROADMAP.md`.
  - Created `notice_101/AI_USAGE_LOG.md`.

- **Technical Decisions & Rationale:**
  - Used `flutter pub add` instead of manually guessing version pins so `pub` resolved the latest mutually compatible stable versions (`flutter_riverpod ^3.5.0`, `riverpod_annotation ^4.0.8`, `freezed ^4.0.3`, `go_router ^18.2.0`, `dio ^5.11.1`, etc.) with zero dependency conflicts.
  - Flagged two internal ambiguities from `Assessment Brief.pdf` in `PROJECT_ROADMAP.md` (5-second vs 0.5-second mock delay; offline internet toggle vs deterministic debug switch for Error state) so they can be explicitly confirmed with the developer before Phase 3 implementation.
  - Kept `lib/main.dart` untouched as the default Flutter starter template to strictly honor the Step 1 constraint of zero premature feature code.

- **Issues / Notes Encountered:**
  - During `flutter pub add`, Flutter emitted a Windows-specific notice: *"Building with plugins requires symlink support. Please enable Developer Mode in your system settings."* (`start ms-settings:developers`). This only affects Windows desktop plugin builds; subsequent `flutter pub get` and `flutter analyze` both succeeded with exit code `0`. Logged for manual developer awareness if Windows desktop target is used.

- **Manual Actions / Reviews:**
  - None required yet for Step 1 (optional: enabling Windows Developer Mode if planning to run the app on Windows desktop; Android/iOS emulator/device builds are unaffected).

- **Verification Result:**
  - `flutter pub get`: **PASS** (Exit code `0`, `Got dependencies!`, all 14 requested packages resolved cleanly).
  - `flutter analyze`: **PASS** (Exit code `0`, `No issues found!`).
  - Folder structure & asset directories verified on disk; zero feature code written.

---

## Entry #2 — App Icon, Strict Application IDs, Core Theme, Localization, Router & Initial Git Commit

- **Date:** 2026-12-14
- **Phase / Task:** Phase 2 (Step 2) — Documentation Confirmation, Custom Launcher Icons, Core Infrastructure & Initial GitHub Commit
- **AI Tool / Agent:** Antigravity Coding Agent
- **Prompt / Instruction Summary:**
  - Confirm in `PROJECT_ROADMAP.md` that initial Mock API fetch uses a `5s` delay while mutations (`POST`) use `~500ms`, and that Error State supports both a UI Debug Fail Switch and offline detection.
  - Copy the custom icon from `Draft/app_icon.png` to `notice_101/assets/icon/app_icon.png` (without touching or including any other `Draft` files), add `flutter_launcher_icons`, and generate Android & iOS native launcher icons.
  - Verify and enforce strict application/bundle ID `com.saidur.notice101` across Android and iOS with zero `com.example` references anywhere.
  - Implement Core Infrastructure under `lib/core/`:
    - `app_constants.dart` (delays, endpoints, storage keys, categories, responsive bounds)
    - Light & Dark `ThemeData` strictly using `#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D` plus custom `ThemeExtension`s (`AppSpacingTheme` and `AppSemanticColors`) and persisted `ThemeModeController` (`@riverpod`)
    - `assets/translations/en.json`, `assets/translations/bn.json`, `app_locales.dart`, and typed `locale_keys.dart`
    - `go_router` (`/`) pointing to a clean placeholder `NoticesScreen` wrapped in `EasyLocalization` + Riverpod `ProviderScope` in `lib/main.dart`
  - Run security/hygiene scan, verify `.gitignore` excludes build artifacts & `.env`, run `dart format .`, `flutter analyze`, `flutter test`, initialize Git on `main`, commit, and push to `https://github.com/saidur1004/notice_101.git`.

- **AI Actions Performed:**
  1. Updated `PROJECT_ROADMAP.md` with confirmed dual-delay and dual-error-trigger architectural decisions.
  2. Copied `Draft/app_icon.png` to `notice_101/assets/icon/app_icon.png`, added `flutter_launcher_icons ^0.14.4` to `dev_dependencies`, configured Android (including adaptive icon) & iOS icons in `pubspec.yaml`, and executed `dart run flutter_launcher_icons`.
  3. Audited and unified bundle/application identifiers across Android (`build.gradle.kts`, moved `MainActivity.kt` from `com/saidur/notice101/notice_101/` to `com/saidur/notice101/`), iOS (`project.pbxproj`), macOS (`AppInfo.xcconfig`, `project.pbxproj`), and Linux (`CMakeLists.txt`) strictly to `com.saidur.notice101`. Confirmed zero `com.example` references in code/config.
  4. Hardened `.gitignore` with `.env`, `.env.*`, `*.jks`, `*.keystore`, and `key.properties`.
  5. Created `lib/core/constants/app_constants.dart`, `lib/core/theme/{app_colors,app_theme_extensions,app_theme,theme_mode_provider}.dart`, `assets/translations/{en,bn}.json`, `lib/core/localization/{app_locales,locale_keys}.dart`, `lib/core/router/app_router.dart`, placeholder `lib/features/notices/presentation/screens/notices_screen.dart`, wired `lib/main.dart`, and updated `test/widget_test.dart`.
  6. Ran `dart run build_runner build` to generate `app_router.g.dart` and `theme_mode_provider.g.dart`.
  7. Executed `dart format .`, `flutter analyze`, `flutter test`, and a full repository security/hygiene scan.
  8. Initialized Git repository on `main`, configured remote `origin`, and prepared the initial commit.

- **Files Created / Modified:**
  - Modified `PROJECT_ROADMAP.md`, `AI_USAGE_LOG.md`, `pubspec.yaml`, `.gitignore`.
  - Added `assets/icon/app_icon.png` and generated native Android & iOS launcher icons.
  - Modified `android/app/build.gradle.kts`, `ios/Runner.xcodeproj/project.pbxproj`, `macos/Runner/Configs/AppInfo.xcconfig`, `macos/Runner.xcodeproj/project.pbxproj`, `linux/CMakeLists.txt`; moved `MainActivity.kt` to `android/app/src/main/kotlin/com/saidur/notice101/MainActivity.kt`.
  - Created `lib/core/constants/app_constants.dart`.
  - Created `lib/core/theme/app_colors.dart`, `lib/core/theme/app_theme_extensions.dart`, `lib/core/theme/app_theme.dart`, `lib/core/theme/theme_mode_provider.dart` (+ `.g.dart`).
  - Created `assets/translations/en.json`, `assets/translations/bn.json`, `lib/core/localization/app_locales.dart`, `lib/core/localization/locale_keys.dart`.
  - Created `lib/core/router/app_router.dart` (+ `.g.dart`).
  - Created `lib/features/notices/presentation/screens/notices_screen.dart`.
  - Updated `lib/main.dart` and `test/widget_test.dart`.

- **Technical Decisions & Rationale:**
  - Fixed Flutter's default `--org` + `--project-name` concatenation (`com.saidur.notice101.notice_101`) to strictly `com.saidur.notice101` across all native platform targets so Android package, iOS bundle ID, and Kotlin source package match cleanly.
  - Attached both `AppSpacingTheme` and `AppSemanticColors` as Material `ThemeExtension`s with `BuildContext` accessors (`context.spacing`, `context.semanticColors`) to prevent hard-coded colors or magic numbers anywhere in presentation widgets.
  - Clamped `MediaQuery.textScaler` between `0.85` and `1.35` in `MaterialApp.router`'s `builder` and constrained centered body width to `680px` to guarantee overflow-free rendering from `320px` compact phones to large screens.
  - Used strongly-typed `LocaleKeys` constants paired with `en.json` and `bn.json` to eliminate string-literal typos and hard-coded user copy.
  - Verified `@Riverpod(keepAlive: true)` code generation early in Phase 2 via `build_runner` before building feature notifiers.

- **Verification Result:**
  - `dart run flutter_launcher_icons`: **PASS** (Android default + adaptive icons and iOS icons generated).
  - `dart run build_runner build`: **PASS** (`Exit code 0`, generated `app_router.g.dart` and `theme_mode_provider.g.dart`).
  - `dart format .`: **PASS** (`Exit code 0`).
  - `flutter analyze`: **PASS** (`Exit code 0`, `No issues found!`).
  - `flutter test`: **PASS** (`Exit code 0`, 2/2 tests passed — including 320x568 compact-screen render test and Light/Dark `ThemeExtension` verification).
  - Security & Hygiene Scan: **PASS** (0 leaked secrets, 0 `Draft` files included, 0 `com.example` references in code/config).
