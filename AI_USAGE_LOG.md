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

---

## Entry #3 — Domain & Data Layer: 12 Mock Notices, Freezed Models, Mock Dio Adapter & Local Persistence

- **Date:** 2026-12-14
- **Phase / Task:** Phase 3 (Step 3) — Roadmap Update, Mock Dataset, Domain & Data Layer Implementation, Unit Tests & Git Push
- **AI Tool / Agent:** Antigravity Coding Agent
- **Prompt / Instruction Summary:**
  - Update `PROJECT_ROADMAP.md` to add lightweight Android Emulator setup before UI/UX (Step 5) and GitHub Actions CI/CD + version-tagged APK release workflow (`v1.0.0` debug & release APKs) + local APK build plan in Step 6.
  - Create `assets/mock/notices_mock.json` with 12 English & Bengali notices (preserving starter items `n_001`–`n_005` and adding 7 realistic EdTech/10MS notices `n_006`–`n_012`, balanced read/unread mix, ISO-8601 timestamps, and optional attachment metadata).
  - Build Domain layer (`Notice` Freezed entity with localization helpers, `NoticeFilter`, typed `NoticeException`, and `NoticeRepository` interface).
  - Build Data layer (`NoticeDto` + `NoticesResponseDto` with Freezed + `json_serializable`, `NoticeLocalDataSource` with `SharedPreferences`, `ConnectivityChecker`, custom `NoticeMockDioAdapter` supporting all 5 endpoints, `failNextRequestOnce` deterministic one-shot failure flag, offline detection, and `NoticeRepositoryImpl`).
  - Run `build_runner`, author unit tests for Domain, Mock Dio Adapter, one-shot rollback integrity, offline detection, and local storage persistence across restart, verify with `dart format .`, `flutter analyze`, and `flutter test`, commit, and push to `origin/main`.

- **AI Actions Performed:**
  1. Updated `PROJECT_ROADMAP.md` with Phase 5 lightweight AVD check/launch steps and Phase 6 GitHub Actions CI/CD + APK release strategy, and aligned `AppConstants.mockNoticesAssetPath` to `assets/mock/notices_mock.json`.
  2. Authored `assets/mock/notices_mock.json` with 12 bilingual notices (6 unread, 6 read; 4 `exams`, 4 `classes`, 4 `general`; 5 notices with attachment URLs and bilingual labels).
  3. Implemented Domain layer: `notice.dart` (`NoticeCategory`, `@freezed` `Notice`), `notice_filter.dart`, `notice_exception.dart`, and `notice_repository.dart`.
  4. Implemented Core network utilities (`connectivity_checker.dart`, `dio_factory.dart`) and Data layer (`notice_dto.dart`, `notice_local_datasource.dart`, `notice_mock_dio_adapter.dart`, `notice_repository_impl.dart`).
  5. Ran `dart run build_runner build` to generate Freezed and `json_serializable` files (`notice.freezed.dart`, `notice_dto.freezed.dart`, `notice_dto.g.dart`).
  6. Authored 13 new unit tests across `notice_entity_and_filter_test.dart` and `notice_repository_and_mock_adapter_test.dart`.
  7. Identified and fixed 8 analyzer findings on first pass: added exhaustive handling for `DioExceptionType.transformTimeout` (introduced in Dio `5.11.1`), adopted Dart `3.13` private named initializing formals (`required this._field`), removed a redundant `dart:typed_data` import, and simplified `simulateEmptyResponse` to a plain public field.
  8. Re-verified `dart format .`, `flutter analyze`, `flutter test`, ran hygiene check, committed, and pushed to `origin/main`.

- **Files Created / Modified:**
  - Modified `PROJECT_ROADMAP.md`, `AI_USAGE_LOG.md`, `lib/core/constants/app_constants.dart`.
  - Created `assets/mock/notices_mock.json`.
  - Created `lib/core/network/connectivity_checker.dart`, `lib/core/network/dio_factory.dart`.
  - Created `lib/features/notices/domain/entities/notice.dart` (+ `.freezed.dart`), `notice_filter.dart`, `notice_exception.dart`, and `lib/features/notices/domain/repositories/notice_repository.dart`.
  - Created `lib/features/notices/data/models/notice_dto.dart` (+ `.freezed.dart`, `.g.dart`).
  - Created `lib/features/notices/data/datasources/notice_local_datasource.dart`, `notice_mock_dio_adapter.dart`.
  - Created `lib/features/notices/data/repositories/notice_repository_impl.dart`.
  - Created `test/features/notices/domain/notice_entity_and_filter_test.dart` and `test/features/notices/data/notice_repository_and_mock_adapter_test.dart`.

- **Technical Decisions & Rationale:**
  - Persisted both `read` and `unread` override sets in `SharedPreferences` so that both marking an unread notice read AND swiping a default-read notice back to unread survive full app restarts.
  - Updated local storage strictly **after** Dio mock mutations succeed (`HTTP 200`), guaranteeing that failed saves leave both in-memory and persisted states untouched for clean optimistic UI rollback.
  - Kept Mock Dio wire payloads strictly aligned with the brief's API contract (`{ server_time, notices }`, `{ id, is_read }`, `{ updated }`) while supporting ISO-8601 and legacy `HH:mm:ss` timestamp parsing in `NoticeDto.toDomain()`.
  - Abstracted `ConnectivityChecker` behind an interface with a `dart:io` DNS lookup implementation so real devices detect offline mode while tests remain 100% deterministic.

- **Verification Result:**
  - `dart run build_runner build`: **PASS** (`Exit code 0`, 8 outputs built cleanly).
  - `dart format .`: **PASS** (`Exit code 0`, 0 unformatted diffs remaining).
  - `flutter analyze`: **PASS** (`Exit code 0`, `No issues found!`).
  - `flutter test -r expanded`: **PASS** (`Exit code 0`, `15/15` tests passed: 10 Mock Adapter/Repository/Persistence/Offline/Rollback tests + 3 Domain/JSON tests + 2 Widget/Theme tests).

---

## Entry #4 — Google Drive Access Verification, Lightweight Android Emulator (`Notice101_Pixel_6a`) & GitHub Actions CI/CD

- **Date:** 2026-12-14
- **Phase / Task:** Phase 3.5 — Infrastructure & Automation Setup (Google Drive, Lightweight AVD, GitHub Actions CI/CD, README & Roadmap)
- **AI Tool / Agent:** Antigravity Coding Agent
- **Prompt / Instruction Summary:**
  - Verify Google Drive connection and upload permissions for target folder `https://drive.google.com/drive/folders/1cFLsj1eSVHCl5ASnhYrlH2yRC-OZXW7A?usp=sharing`, lock final-step-only APK upload (`Notice101-v1.0.0-release.apk` & `Notice101-v1.0.0-debug.apk`) in `PROJECT_ROADMAP.md`, and add a professional **Download APK (Google Drive & GitHub Releases)** section to `README.md`.
  - Inspect host PC RAM, CPU, and Hypervisor status; inspect existing AVDs; create a smooth lightweight Android Emulator (`2GB–3GB RAM`, hardware graphics acceleration) if none exists, and lock launching it at the start of Step 5 in `PROJECT_ROADMAP.md`.
  - Create `.github/workflows/flutter_ci_cd.yml` running CI (`flutter pub get`, `build_runner`, `dart format`, `flutter analyze`, `flutter test`) on every `main` push/PR and auto-building + uploading named Debug & Release APKs via `softprops/action-gh-release@v2` only on `v*` version tags.
  - Format, run security check, commit, push to `origin/main`, and verify the GitHub Actions CI job starts cleanly.

- **AI Actions Performed:**
  1. Checked Google Drive plugin auth (`list_plugin_accounts`) confirming active OAuth connection as `saidurworkplace2@gmail.com` with full Drive scope.
  2. Verified target folder `1cFLsj1eSVHCl5ASnhYrlH2yRC-OZXW7A` via `gdrive readonly info --json`: confirmed folder name **`notice_101 App 10MS`**, user role **`owner`** (`writer` upload permission), and `anyoneWithLink` public `reader` sharing.
  3. Audited host hardware specs: `AMD Ryzen 5 PRO 5650GE with Radeon Graphics` (6 cores / 12 logical threads), `13.9 GB` usable RAM (`6.88 GB` free), `WHPX(10.0.26300)` hardware acceleration verified usable, Android SDK at `C:\Users\saidu\AppData\Local\Android\Sdk`, Emulator `37.1.11.0`, system image `android-37.1\google_apis_ps16k\x86_64`, and `pixel_6a` skin installed.
  4. Created optimized lightweight AVD **`Notice101_Pixel_6a`** (`hw.ramSize=2048`, `vm.heapSize=256`, `hw.cpu.ncore=4`, `hw.gpu.enabled=yes`, `hw.gpu.mode=auto`, 1080×2400 @ 420 dpi, `fastboot.forceFastBoot=yes`) and verified recognition via both `emulator.exe -list-avds` and `flutter emulators`.
  5. Authored `.github/workflows/flutter_ci_cd.yml` with two jobs (`ci` with `contents: read` on all `main` pushes/PRs/tags; `release_apk` with `contents: write` gated strictly by `startsWith(github.ref, 'refs/tags/v')` using `softprops/action-gh-release@v2`).
  6. Updated `README.md` with CI status badge, architecture summary, **Download APK (Google Drive & GitHub Releases)** table, run/test commands, and links to `PROJECT_ROADMAP.md` & `AI_USAGE_LOG.md`.
  7. Updated `PROJECT_ROADMAP.md` locking Step 5 live emulator launch (`Notice101_Pixel_6a`) and Step 6 final-only Google Drive + GitHub Releases APK publishing.

- **Files Created / Modified:**
  - Created `.github/workflows/flutter_ci_cd.yml`.
  - Updated `README.md`, `PROJECT_ROADMAP.md`, and `AI_USAGE_LOG.md`.
  - Created local Android AVD configuration outside repository: `%USERPROFILE%\.android\avd\Notice101_Pixel_6a.ini` and `Notice101_Pixel_6a.avd\config.ini`.

- **Technical Decisions & Rationale:**
  - Configured `Notice101_Pixel_6a` with `2048 MB` RAM and `4` of `12` logical threads + WHPX hardware GPU acceleration (`auto`), leaving ~4.8 GB free host RAM so Windows, IDE, and Flutter stay lag-free while running a crisp 1080×2400 Pixel 6a display.
  - Scoped GitHub Actions permissions strictly per job (`contents: read` for CI, `contents: write` only for `release_apk`) and gated APK builds to `refs/tags/v*` so everyday commits remain fast and lightweight.
  - Kept Google Drive CLI operations strictly `readonly` during verification; actual APK upload (`gdrive mutate upload`) is deferred to Step 6 after final verification.

- **Verification Result:**
  - Google Drive Folder Verification: **PASS** (`notice_101 App 10MS`, `owner`/`writer` confirmed, `anyoneWithLink` reader active).
  - Lightweight Emulator Verification: **PASS** (`Notice101_Pixel_6a` listed by `emulator.exe -list-avds` and `flutter emulators`; `WHPX(10.0.26300)` verified usable).
  - `dart format --output=none --set-exit-if-changed .`, `flutter analyze`, `flutter test`, hygiene check, Git push, and GitHub Actions CI trigger: **Verified in commit step below**.

---

## Entry #5 — Riverpod State Management, Optimistic UI, Rollback, Double-Tap Protection & State Tests

- **Date:** 2026-12-14
- **Phase / Task:** Phase 4 (Step 4) — Riverpod Codegen State Management, Clean DI Wiring & Comprehensive Controller Unit Tests
- **AI Tool / Agent:** Antigravity Coding Agent
- **Prompt / Instruction Summary:**
  - Implement Riverpod codegen providers under `lib/features/notices/presentation/providers/` with zero direct imports from the `data/` layer (strictly depending only on `domain/` interfaces):
    - `notice_providers.dart`: `@Riverpod(keepAlive: true)` `noticeRepository` and `DebugFailureController` synced with one-shot failure auto-reset.
    - `notice_board_state.dart`: `@freezed` immutable `NoticeBoardState` (`allNotices`, `selectedFilter`, `expandedNoticeIds`, `inFlightNoticeIds`, `isMarkingAllRead`, `isRefreshing`, `feedbackEvent`) + computed `filteredNotices`, `unreadCount`, `hasUnread`.
    - `notice_board_controller.dart`: `@riverpod` `NoticesController` supporting initial 5s load, smooth pull-to-refresh, filter switching, `toggleNoticeExpandAndRead` (optimistic read + double-tap protection + rollback + Retry), `markAllAsRead` (optimistic + partial rollback on failure), and `toggleReadWithUndo` + Undo (bonus swipe).
  - Run `build_runner`, write thorough unit tests in `test/features/notices/presentation/notice_board_controller_test.dart`, update `PROJECT_ROADMAP.md` & `AI_USAGE_LOG.md`, verify `dart format`, `flutter analyze`, and `flutter test`, commit, and push to `origin/main`.

- **AI Actions Performed:**
  1. Added `NoticeDebugControls` interface in `domain/repositories/` and updated `NoticeMockDioAdapter` to implement it, allowing `DebugFailureController` to observe one-shot auto-resets cleanly without touching the data layer.
  2. Created Composition Root `lib/core/di/app_dependencies.dart` and wired `AppDependencies.createOverrides(prefs)` into `ProviderScope` in `lib/main.dart`, keeping `presentation/` 100% decoupled from `data/`.
  3. Implemented `notice_providers.dart`, `notice_board_state.dart` (with sealed `@freezed` `NoticeFeedbackEvent` carrying monotonic `eventId`s), and `notice_board_controller.dart` (`NoticesController` with `ref.mounted` guards after async gaps and latest-state reads during concurrent mutations).
  4. Executed `dart run build_runner build` generating `notice_providers.g.dart`, `notice_board_state.freezed.dart`, and `notice_board_controller.g.dart`.
  5. Authored 9 deterministic unit tests in `test/features/notices/presentation/notice_board_controller_test.dart` using `Completer`s to assert immediate optimistic states before API completion, double-tap blocking, exact single & partial rollbacks, Retry & Undo flows, smooth refresh, and Debug Switch auto-reset.
  6. Verified `0` `data/` imports anywhere in `lib/features/notices/presentation/`, `dart format .`, `flutter analyze`, and `flutter test -r expanded`.

- **Files Created / Modified:**
  - Created `lib/features/notices/domain/repositories/notice_debug_controls.dart`.
  - Created `lib/core/di/app_dependencies.dart`.
  - Created `lib/features/notices/presentation/providers/notice_providers.dart` (+ `.g.dart`).
  - Created `lib/features/notices/presentation/providers/notice_board_state.dart` (+ `.freezed.dart`).
  - Created `lib/features/notices/presentation/providers/notice_board_controller.dart` (+ `.g.dart`).
  - Modified `lib/features/notices/data/datasources/notice_mock_dio_adapter.dart` and `lib/main.dart`.
  - Created `test/features/notices/presentation/notice_board_controller_test.dart`.
  - Updated `PROJECT_ROADMAP.md` and `AI_USAGE_LOG.md`.

- **Technical Decisions & Rationale:**
  - Used a Composition Root (`AppDependencies.createOverrides`) in `lib/core/di/` combined with a Domain `NoticeDebugControls` interface so **zero** files inside `lib/features/notices/presentation/` ever import `lib/features/notices/data/`.
  - Read `state.value` freshly after every `await` (guarded by `ref.mounted`) during optimistic persistence and rollback so concurrent actions on different notices never clobber each other's state.
  - Modeled `NoticeFeedbackEvent` as a sealed Freezed union with a monotonically increasing `eventId` so repeated identical failures reliably trigger one-shot UI SnackBars via `ref.listen`.
  - Preserved existing notices (`isRefreshing: true`) during pull-to-refresh while transitioning to `AsyncError` on refresh failure so evaluators can verify the full Error State + Retry flow via the Debug Fail Switch or offline toggle.

- **Verification Result:**
  - Presentation-to-Data Import Audit: **PASS** (`0` imports from `data/` in `lib/features/notices/presentation/`).
  - `dart run build_runner build`: **PASS** (`Exit code 0`, 5 outputs generated cleanly).
  - `dart format .`: **PASS** (`Exit code 0`).
  - `flutter analyze`: **PASS** (`Exit code 0`, `No issues found!`).
  - `flutter test -r expanded`: **PASS** (`Exit code 0`, `24/24` tests passed — 9 new controller/state tests + 15 existing tests).
  - **CI Parity Fix:** Observed that GitHub Actions' unpinned `channel: stable` ran a newer Flutter SDK than local `3.47.4` and failed on `flutter analyze`. Pinned `flutter-version: '3.47.4'` in `.github/workflows/flutter_ci_cd.yml` and added `invalid_annotation_target: ignore` (standard Freezed + `json_serializable` rule) in `analysis_options.yaml` for deterministic local/CI parity.

---

## Entry #6 — Live Emulator Launch, Complete Single-Screen Notice Board UI, Bonus Features & Widget Tests

- **Date:** 2026-12-14
- **Phase / Task:** Phase 5 (Step 5) — Requirements Sync, Lightweight Emulator Launch, Full Presentation UI/UX, Widget Tests & Live Verification
- **AI Tool / Agent:** Antigravity Coding Agent
- **Prompt / Instruction Summary:**
  - Re-verify all requirements against `Draft/Assessment Brief.pdf`, both design wireframe PNGs, and `PROJECT_ROADMAP.md`.
  - Launch the pre-configured lightweight Android Emulator (`Notice101_Pixel_6a`) and keep it running for live verification.
  - Build the complete responsive, overflow-free (320px compact to large phones) Presentation UI with zero `data/` imports, zero hard-coded text, and zero hard-coded colors:
    - AppBar (`Notices` / `নোটিশসমূহ`, `Mark all read`, Language Toggle `EN`/`বাং`, Light/Dark Theme Toggle, compact Debug Fail Switch)
    - Filter Chips (`All`, `Unread` with live unread count badge, `Exams`, `Classes`, `General`)
    - `NoticeCard` (non-color unread cues: `#E6F6FA` / dark tint surface, left accent strip, coral dot, bold title, `New` badge vs faded read card; smooth `AnimatedSize`/`AnimatedCrossFade` in-place expansion; bonus Attachment Chip via `url_launcher`; bonus Swipe-to-toggle via `Dismissible` with `Undo` snackbar)
    - All required states: 5s Shimmer Skeleton, Empty (`No notices yet`), Unread Empty (`You're all caught up`), Error + Retry, Pull-to-Refresh, and Rollback Snackbar (`Couldn't mark as read` + `RETRY`).
  - Verify live on emulator (`flutter run`), write thorough widget tests covering every state and 320px compact Bengali/Dark mode, update roadmap & AI log, verify `dart format`, `flutter analyze`, `flutter test`, commit, and push to `origin/main`.

- **AI Actions Performed:**
  1. Re-read `Assessment Brief.pdf`, `Design directionAssessment Brief 1.png`, `Design directionAssessment Brief 2.png`, and `PROJECT_ROADMAP.md`.
  2. Launched `Notice101_Pixel_6a` (`emulator-5554`, WHPX accelerated, ~800 MB RAM) and confirmed full boot (`sys.boot_completed=1`).
  3. Refined Light Mode `AppSemanticColors.unreadCardBackground` to `#E6F6FA` (exact brief tint) and added localized Debug banner/tooltip keys in `en.json`, `bn.json`, and `locale_keys.dart`.
  4. Built modular Presentation widgets: `notice_time_formatter.dart`, `notice_filter_bar.dart`, `notice_card.dart`, `notice_skeleton_list.dart`, `notice_empty_state.dart`, `notice_error_state.dart`, and full `notices_screen.dart`.
  5. Wrote 8 end-to-end UI widget tests in `test/features/notices/presentation/notices_screen_test.dart` (plus updated `test/widget_test.dart`).
  6. **Caught & Fixed 3 Real Issues During Testing & Live Emulator Build:**
     - **Riverpod 3 Silent Auto-Retry:** Riverpod 3's default exponential backoff auto-retried failed `NoticesController.build()` calls, hiding deterministic offline/debug Error States. Fixed with `@Riverpod(retry: _disableAutoRetry)` and regenerated `notice_board_controller.g.dart`.
     - **320px Compact Bengali Overflow (59px):** Caught by our `320x568` + `1.3x` text-scale widget test on `"সব পড়া চিহ্নিত করুন"`. Fixed by wrapping both sub-header row children in `Flexible` with `maxLines: 2` + `TextOverflow.ellipsis`.
     - **Windows Cross-Drive Kotlin Incremental Cache Crash:** `C:\` Pub Cache vs `D:\` workspace caused Gradle `:shared_preferences_android:compileDebugKotlin` failure. Fixed permanently in `android/gradle.properties` with `kotlin.incremental=false` and memory-friendly `-Xmx3G -XX:MaxMetaspaceSize=1G`.
  7. Ran `flutter run -d emulator-5554`, captured and visually inspected a live screenshot from `Notice101_Pixel_6a` confirming crisp unread/read visual hierarchy, zero runtime exceptions, and zero RenderFlex overflows.

- **Files Created / Modified:**
  - Created `lib/features/notices/presentation/widgets/notice_time_formatter.dart`, `notice_filter_bar.dart`, `notice_card.dart`, `notice_skeleton_list.dart`, `notice_empty_state.dart`, `notice_error_state.dart`.
  - Updated `lib/features/notices/presentation/screens/notices_screen.dart`.
  - Updated `lib/features/notices/presentation/providers/notice_board_controller.dart` (+ regenerated `.g.dart`).
  - Updated `lib/core/theme/app_theme_extensions.dart`, `lib/core/localization/locale_keys.dart`, `assets/translations/en.json`, `assets/translations/bn.json`.
  - Updated `android/gradle.properties`.
  - Created `test/features/notices/presentation/notices_screen_test.dart` and updated `test/widget_test.dart`.
  - Updated `PROJECT_ROADMAP.md` and `AI_USAGE_LOG.md`.

- **Technical Decisions & Rationale:**
  - Used `Dismissible` with `confirmDismiss` returning `false` so swipe gestures trigger optimistic read/unread toggles cleanly without removing cards from the tree prematurely or causing dismissed-widget crashes.
  - Used `AlwaysScrollableScrollPhysics()` inside `NoticeEmptyState` and `NoticeErrorState` so Pull-to-Refresh remains accessible even when no items are displayed.
  - Added localized Bengali digit conversion (`০–৯`) in `NoticeDisplayHelper` so relative times and unread count badges feel genuinely native in Bengali mode.
  - Disabled Riverpod 3's background auto-retry on `NoticesController` so deterministic Error States remain clearly visible until the user taps **Retry**.

- **Verification Result:**
  - Clean Architecture & Theme Audit: **PASS** (`0` `data/` imports and `0` hardcoded `Color(0x...)` values in `lib/features/notices/presentation/`).
  - `dart format --output=none --set-exit-if-changed .`: **PASS** (`0 changed`).
  - `flutter analyze`: **PASS** (`No issues found!`).
  - `flutter test -r expanded`: **PASS** (`32/32` tests passed — 10 Data/MockAdapter + 3 Domain/JSON + 9 Controller/State + 8 Full Screen Widget + 2 Smoke/Theme tests).
  - Live Emulator Run (`flutter run -d emulator-5554` on `Notice101_Pixel_6a`): **PASS** (APK built & installed cleanly, visually verified via live screenshot, 0 exceptions, 0 RenderFlex overflows; emulator kept running live).

---

## Entry #7 — Final Verification, Release APK Fix, 7 Screenshots, 30s Demo Video, Google Drive Upload, Final README & `v1.0.0` GitHub Release

- **Date:** 2026-12-14
- **Phase / Task:** Phase 6 (Step 6) — Final Deliverables, Live Release APK Verification, Media Capture, Google Drive Upload & `v1.0.0` Release
- **AI Tool / Agent:** Antigravity Coding Agent
- **Prompt / Instruction Summary:**
  - Verify lightweight emulator `Notice101_Pixel_6a` (`2048 MB` RAM, ample free storage) and ensure the latest app runs smoothly.
  - Capture 7 clean UI screenshots (`01_loading_skeleton.png` through `07_dark_mode_bangla.png`) saved to both `notice_101/docs/screenshots/` and `Draft/deliverables/screenshots/`, plus record a 30-second demo video (`Draft/deliverables/notice_101_demo_30s.mp4`).
  - Build `Notice101-v1.0.0-release.apk` and `Notice101-v1.0.0-debug.apk`, upload both directly to Google Drive folder `notice_101 App 10MS` (`1cFLsj1eSVHCl5ASnhYrlH2yRC-OZXW7A`), and archive locally in `Draft/deliverables/` (never committing `.apk` binaries to Git).
  - Finalize `README.md` (with APK links, screenshots gallery, How to Run, Architecture & Key Decisions, What Was Cut, What I Would Do With More Time, and AI Usage Log), `PROJECT_ROADMAP.md`, and `AI_USAGE_LOG.md` (Entry #7).
  - Run final quality & security gates (`dart format`, `flutter analyze`, `flutter test`, secret scan), commit, push `main`, push annotated tag `v1.0.0` to trigger GitHub Actions Release APKs, and keep the app ready on `Notice101_Pixel_6a`.

- **AI Actions Performed:**
  1. Verified `emulator-5554` (`Notice101_Pixel_6a`): `2048 MB` RAM, `4` vCPUs, WHPX GPU `auto`, `4.3 GB` free on `/data` (24% used).
  2. Built Debug & Release APKs and installed `Notice101-v1.0.0-release.apk` directly on `emulator-5554` to test the real production artifact before shipping.
  3. **Critical Release-Mode Catch & Fix:** Visual verification of the Release APK immediately caught that `android/app/src/main/AndroidManifest.xml` lacked `<uses-permission android:name="android.permission.INTERNET"/>` (present only in `debug/AndroidManifest.xml`), causing DNS connectivity checks in release mode to report offline, and lacked Android 11+ `<queries>` for `https`/`http` intents needed by `url_launcher`. Added both to `main/AndroidManifest.xml`, rebuilt Release & Debug APKs, and verified live on `emulator-5554`.
  4. Captured and visually inspected all 7 screenshots (`01`–`07`) across every state, re-capturing `#05` and `#06` cleanly so zero stray snackbars or mid-transition frames remained, and stored copies in both `notice_101/docs/screenshots/` and `Draft/deliverables/screenshots/`.
  5. Recorded a 30-second interactive demo video (`Draft/deliverables/notice_101_demo_30s.mp4`) covering 5s skeleton loading, feed, in-place expand + attachment chip, filter chips, swipe + Undo, Debug Fail Switch rollback + Retry, Bengali toggle, and Dark Mode.
  6. Uploaded both final APKs directly to Google Drive folder **`notice_101 App 10MS`** and verified via `gdrive readonly ls`:
     - `Notice101-v1.0.0-release.apk` (`51.6 MB`, Drive ID: `1ziWooNo4SX5PvRyrUqpxajramftkzDbm`)
     - `Notice101-v1.0.0-debug.apk` (`184.1 MB`, Drive ID: `1H6SvKQWqy1FMVS_DapF5wvIHYUrVu0Pp`)
  7. Authored the complete final `README.md`, completed all checklists in `PROJECT_ROADMAP.md`, and logged Entry #7 in `AI_USAGE_LOG.md`.

- **Files Created / Modified:**
  - Modified `android/app/src/main/AndroidManifest.xml` (`INTERNET` permission + `https`/`http` `<queries>`).
  - Created `docs/screenshots/01_loading_skeleton.png` through `07_dark_mode_bangla.png`.
  - Updated `README.md`, `PROJECT_ROADMAP.md`, and `AI_USAGE_LOG.md`.
  - Archived submission deliverables outside Git at `Draft/deliverables/` (`Notice101-v1.0.0-release.apk`, `Notice101-v1.0.0-debug.apk`, `notice_101_demo_30s.mp4`, and `screenshots/`).

- **Technical Decisions & Rationale:**
  - Always installing and visually inspecting the actual Release APK on a real emulator (rather than trusting Debug runs alone) caught the missing release-only `INTERNET` permission before submission.
  - Kept `.apk` and `.mp4` binaries strictly outside the Git repository (`Draft/deliverables/`, Google Drive, and GitHub Releases) to keep repository size lean and clean.

- **Verification Result:**
  - Google Drive APKs Verified: **PASS** (`Notice101-v1.0.0-release.apk` & `Notice101-v1.0.0-debug.apk` confirmed via `gdrive readonly ls`).
  - All 7 Screenshots Visually Verified: **PASS** (0 overlaps, 0 overflows, crisp Light/Dark & EN/BN rendering).
  - Final quality gate (`dart format`, `flutter analyze`, `flutter test`), security scan, `main` push, `v1.0.0` release tag, and live emulator readiness: **Verified in final step below**.

---

## Entry #8 — Dedicated Google Drive Screen Record Upload, In-Repo Demo Copy & Submission-Ready `README.md` Polish

- **Date:** 2026-12-14
- **Phase / Task:** Phase 6 Finalization — Demo Video Hosting (`Screen Record` Drive Folder + `docs/demo/`), Prompt-by-Prompt README Polish & Application Submission Readiness
- **AI Tool / Agent:** Antigravity Coding Agent
- **Prompt / Instruction Summary:**
  - Upload the 30-second demo video (`notice_101_demo_30s.mp4`) into the dedicated Google Drive `Screen Record` folder (`https://drive.google.com/drive/folders/1Suyi-tIMuW2Hn2xD66bnc6QMdd5C8-Yf`) and verify public viewer sharing, plus add an in-repo copy at `docs/demo/notice_101_demo_30s.mp4` since the file is under 10 MB (`5.41 MB`).
  - Ensure `README.md` fulfills every single deliverable requirement in `Assessment Brief.pdf` (including direct 30-second video watch link, APK download links, all 7 screenshots, How to Run, Architecture & Key Decisions, What Was Cut, What I Would Do With More Time, and a prompt-by-prompt AI Usage Log summary linking to `AI_USAGE_LOG.md`).
  - Review the user's resume and 10 Minute School application form screenshot to provide a clear Bengali manual testing checklist and form-submission guide without ever including `Draft/` files in Git.

- **AI Actions Performed:**
  1. Verified Google Drive folder **`Screen Record`** (`1Suyi-tIMuW2Hn2xD66bnc6QMdd5C8-Yf`): confirmed parent folder `notice_101 App 10MS`, `owner` permission, and inherited `anyoneWithLink` public `reader` sharing.
  2. Uploaded `notice_101_demo_30s.mp4` (`5.41 MB`) to `Screen Record` (`Drive ID: 1GEDCDYuRWwAvmUejaD1DGPM2c97EiZCx`, `UPLOAD_VIDEO_EXIT=0`).
  3. Copied `notice_101_demo_30s.mp4` to `notice_101/docs/demo/notice_101_demo_30s.mp4` (`5.41 MB`).
  4. Upgraded `README.md` with direct 30s Demo Video watch links, APK download links, 7-screenshot showcase, full verification guide, architecture summary, trade-offs, future roadmap, and an 8-entry prompt-by-prompt AI usage summary table linking to `AI_USAGE_LOG.md`.
  5. Updated `PROJECT_ROADMAP.md` and `AI_USAGE_LOG.md` (Entry #8).
  6. Verified `dart format`, `flutter analyze`, `flutter test`, hygiene/secret scan, committed cleanly, and pushed to `origin/main`.

- **Files Created / Modified:**
  - Created `docs/demo/notice_101_demo_30s.mp4` (`5.41 MB`).
  - Updated `README.md`, `PROJECT_ROADMAP.md`, and `AI_USAGE_LOG.md`.

- **Verification Result:**
  - Google Drive `Screen Record` Upload: **PASS** (`notice_101_demo_30s.mp4`, ID `1GEDCDYuRWwAvmUejaD1DGPM2c97EiZCx`, public link viewer enabled).
  - Live Emulator (`emulator-5554`): **PASS** (`com.saidur.notice101/.MainActivity` running in foreground).
  - Final `dart format`, `flutter analyze`, `flutter test`, hygiene check, and `origin/main` push verified clean.
