<p align="center">
  <img src="assets/icon/app_icon.png" alt="Notice 101 App Icon" width="96" />
</p>

<h1 align="center">Notice 101</h1>

<p align="center">
  Calm, scannable, single-screen student notice board built with Flutter for the <strong>10 Minute School — Junior Product Engineer (Flutter)</strong> assessment.
</p>

<p align="center">
  <a href="https://github.com/saidur1004/notice_101/actions/workflows/flutter_ci_cd.yml">
    <img src="https://github.com/saidur1004/notice_101/actions/workflows/flutter_ci_cd.yml/badge.svg" alt="Notice 101 CI/CD" />
  </a>
  <img src="https://img.shields.io/badge/Flutter-3.47.4%20(Dart%203.13)-0891B2?logo=flutter&logoColor=white" alt="Flutter 3.47.4" />
  <img src="https://img.shields.io/badge/State-Riverpod%20Codegen-0F2530" alt="Riverpod Codegen" />
  <img src="https://img.shields.io/badge/Architecture-Clean%20Architecture-0891B2" alt="Clean Architecture" />
  <img src="https://img.shields.io/badge/Languages-English%20%7C%20%E0%A6%AC%E0%A6%BE%E0%A6%82%E0%A6%B2%E0%A6%BE-E5484D" alt="EN and BN" />
</p>

---

## Download APK (Google Drive & GitHub Releases)

Ready-to-install Android APKs (`v1.0.0`, package ID `com.saidur.notice101`):

| Channel | Link | Artifacts |
| :--- | :--- | :--- |
| **Google Drive Folder** | [Open Notice 101 APK Folder](https://drive.google.com/drive/folders/1cFLsj1eSVHCl5ASnhYrlH2yRC-OZXW7A?usp=sharing) | `Notice101-v1.0.0-release.apk` (51.6 MB), `Notice101-v1.0.0-debug.apk` (184.1 MB) |
| **GitHub Releases** | [View GitHub Releases (`v1.0.0`)](https://github.com/saidur1004/notice_101/releases) | Auto-built & published via GitHub Actions on `v1.0.0` release tag |

---

## Screenshots

Captured directly from a single Android phone (`Notice101_Pixel_6a`, 1080×2400) running the signed release APK:

| Loading Skeleton (5s) | Notices Feed (Light) | Notice Expanded In-Place | Save Failed (Rollback) |
| :---: | :---: | :---: | :---: |
| ![Loading Skeleton](docs/screenshots/01_loading_skeleton.png) | ![Notices Feed Light](docs/screenshots/02_notices_feed_light.png) | ![Expanded In Place](docs/screenshots/03_notice_expanded_inplace.png) | ![Save Failed Rollback](docs/screenshots/04_save_failed_rollback.png) |

| Unread Empty ("Caught Up") | Error State + Retry | Dark Mode + বাংলা + Category |
| :---: | :---: | :---: |
| ![Unread Caught Up](docs/screenshots/05_unread_caught_up_empty.png) | ![Error State Retry](docs/screenshots/06_error_state_retry.png) | ![Dark Mode Bangla](docs/screenshots/07_dark_mode_bangla.png) |

---

## Implemented Features

### Core Requirements
- **Single-Screen Notice Board:** No separate detail screen — tapping any notice smoothly expands the card **in place** (`AnimatedSize` + `AnimatedCrossFade`).
- **Accessible Unread Hierarchy (Not Color Alone):** Unread notices stand out via `#E6F6FA` soft tint surface (deep slate-teal in Dark Mode), left accent strip (`#0891B2`), coral unread dot (`#E5484D`), bold `#0F2530` title, and crisp `New` badge; read notices fade calmly into the background.
- **Mock API via Custom Dio `HttpClientAdapter`:** Serves 12 bilingual notices from `assets/mock/notices_mock.json` (preserving starter items `n_001`–`n_005` + 7 EdTech notices) across `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, and `POST /notices/read-all`.
- **Optimistic UI, Double-Tap Protection & Rollback:**
  - Opening an unread notice immediately marks it read and decrements the unread badge (`inFlightNoticeIds` blocks duplicate API calls on rapid double taps).
  - **Mark all read** optimistically clears all unread notices and performs an exact **partial rollback** (restoring only previously unread items) if the save fails.
  - Failed saves display a calm dark floating snackbar (`Couldn't mark as read` + `RETRY`) — never raw exception strings.
- **Persistent Read State Across Restarts:** Bidirectional read/unread overrides saved in `SharedPreferences` and hydrated into the mock adapter on cold start.
- **All Required Fetch States:** 5-second `Shimmer` skeleton loading, Empty (`No notices yet`), Unread Empty (`You're all caught up`), and Error (`Couldn't load notices` + `Retry` for both real offline mode and one-shot Debug Fail Switch).
- **Pull-to-Refresh, Light/Dark Themes & Full Localization (`en` / `bn`):** Zero hard-coded user strings, zero hard-coded widget colors, and Bengali numeral formatting (`০–৯`).

### Bonus Features
- **Category Filter Chips:** `All`, `Unread` (with live count badge), `Exams`, `Classes`, and `General`.
- **Swipe to Mark Read / Unread with Undo:** Horizontal `Dismissible` (`confirmDismiss -> false`) toggling read state optimistically with a snackbar `UNDO` action.
- **Attachment Chip:** Clickable attachment chip on notices containing a link, opening safely via `url_launcher`.

---

## How to Run

### Prerequisites
- Flutter `3.47.4` (stable channel, Dart `3.13.3`)
- Android SDK / Emulator or a physical device

### Local Setup & Run
```bash
# 1. Install dependencies
flutter pub get

# 2. Generate Riverpod, Freezed, and JSON serialization code
dart run build_runner build --delete-conflicting-outputs

# 3. Launch the app
flutter run
```

### Verification Commands
```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test --reporter expanded
```

### How to Test Every Assessment Scenario in the App
1. **5-Second Skeleton Loading:** Launch the app fresh — the `Shimmer` skeleton stays visible for 5 seconds (`AppConstants.initialLoadDelay`) before rendering the 12 notices.
2. **In-Place Expand & Optimistic Read:** Tap any `New` notice — it expands smoothly in place, removes the `New` badge, and decrements the unread badge immediately.
3. **Deterministic Rollback (`Save Failed`):** Tap the **Bug icon** in the AppBar (red banner confirms the next call will fail once), then tap an unread notice — after `500ms`, the notice rolls back to unread and shows `Couldn't mark as read | RETRY`. Tapping `RETRY` succeeds cleanly (the debug flag auto-resets after firing once).
4. **Error State + Retry:** Either arm the **Bug icon** and pull down to refresh, or turn off Wi-Fi/Mobile Data and pull down to refresh — `Couldn't load notices` appears with a working `Retry` button.
5. **Unread Empty State:** Tap `Mark all read`, then select the `Unread` chip — displays `"You're all caught up"`.
6. **Restart Persistence:** Mark/swipe notices, force-close the app, and reopen — read & unread states survive restarts.
7. **Localization & Dark Mode:** Toggle `বাং` / `EN` and the Sun/Moon icon in the AppBar.

---

## Architecture & Key Decisions

```text
lib/
├── main.dart                                 # EasyLocalization + ProviderScope + responsive TextScaler
├── core/
│   ├── constants/app_constants.dart          # Delays (5s / 800ms / 500ms), endpoints, keys, layout bounds
│   ├── di/app_dependencies.dart              # Composition Root wiring Data -> Domain Riverpod overrides
│   ├── localization/                         # Supported locales + strongly-typed LocaleKeys
│   ├── network/                              # DioFactory + injectable DartIoConnectivityChecker
│   ├── router/app_router.dart                # GoRouter single-screen configuration ('/')
│   └── theme/                                # Light/Dark ThemeData + AppSpacingTheme & AppSemanticColors
└── features/notices/
    ├── domain/                               # Pure entities (@freezed Notice, NoticeFilter, NoticeException) & contracts
    ├── data/                                 # @freezed NoticeDto, SharedPreferences local store, NoticeMockDioAdapter, RepoImpl
    └── presentation/                         # Riverpod codegen controllers, NoticesScreen, modular widgets (0 data imports)
```

### Key Architectural Decisions
1. **Strict Clean Architecture Boundary (`0` Data Imports in Presentation):** Instead of letting presentation providers import `data/` implementations directly, concrete data classes are wired once in a Composition Root (`lib/core/di/app_dependencies.dart`) and injected via `ProviderScope(overrides: ...)` in `main.dart`. Even debug toggles talk to a domain interface (`NoticeDebugControls`).
2. **Riverpod 3 Auto-Retry Disabled Intentionally:** Riverpod 3 retries failed `AsyncNotifier.build()` calls automatically with exponential backoff by default. We configured `@Riverpod(retry: _disableAutoRetry)` on `NoticesController` so deterministic Error States remain clearly visible until the user explicitly taps **Retry**.
3. **Concurrency-Safe Optimistic Updates & Partial Rollback:** Mutations update `inFlightNoticeIds` before `await`, read the latest `state.value` (guarded by `ref.mounted`) upon resolution so concurrent actions on different cards never overwrite each other, and `markAllAsRead` captures `previouslyUnreadIds` so failures roll back only previously unread notices.
4. **Bidirectional Local Storage Sync:** `SharedPreferencesNoticeLocalDataSource` stores both read and unread override sets, updating local storage strictly **after** mock API `HTTP 200` confirmation so failed saves never pollute persisted state and swipe-to-unread overrides survive restarts.
5. **Theme-Only Visual Tokens & Overflow-Proof 320px Layout:** All spacing, radii, and read/unread semantic colors come from `AppSpacingTheme` and `AppSemanticColors` `ThemeExtension`s. Clamped `MediaQuery.textScaler` (`0.85`–`1.35`) and `Flexible` headers are verified via a `320×568` + `1.3x` Bengali widget test.
6. **Automated CI/CD:** [`.github/workflows/flutter_ci_cd.yml`](.github/workflows/flutter_ci_cd.yml) pins Flutter `3.47.4` for deterministic parity, running `build_runner`, `dart format`, `flutter analyze`, and `flutter test` on every push/PR, and builds + publishes named Debug & Release APKs to GitHub Releases only on `v*` version tags.

---

## What Was Cut

To stay disciplined around the brief's guidance (*"Finishing the core well beats starting everything"*), the following non-essential scope was intentionally excluded:
- **Search bar / keyword filtering:** Kept filtering focused on `All`, `Unread`, and Category chips to preserve the calm, uncluttered single-screen design.
- **Push notifications / remote backend sync:** Strictly mock-only per brief rules (no real API keys or server dependency).
- **Pagination / infinite scroll:** Unnecessary for the 12-notice mock dataset; kept the repository contract clean for future cursor pagination.
- **In-app PDF/WebView viewer:** Attachment chips delegate cleanly to the system browser/viewer via `url_launcher` rather than bloating APK size with an embedded WebView.

---

## What I Would Do With More Time

- **Real-time WebSocket / Push Updates:** Subscribe to live school announcements with subtle "New notices available" pull banners instead of manual refresh only.
- **Offline Mutation Queue (Write-Ahead Log):** Queue read/unread mutations in Drift/SQLite when offline and replay them automatically upon reconnection instead of rolling back immediately.
- **Golden Visual Regression Tests:** Add pixel-diff golden tests for Light/Dark × English/Bengali × Compact/Standard phone sizes inside GitHub Actions CI.
- **In-App Empty-State Debug Toggle:** Expose `simulateEmptyResponse` alongside the Debug Fail Switch inside a compact debug bottom sheet so reviewers can trigger the general `"No notices yet"` screen without editing JSON.
- **Signed Release Keystore & App Bundle (`.aab`):** Configure Play Store signing secrets and split-per-ABI builds in CI to shrink per-device download size from ~51 MB universal APK down to ~18 MB.

---

## AI Usage Transparency & Log

AI assistance (Antigravity Coding Agent) was used transparently across architecture planning, boilerplate/codegen, testing, CI/CD, and emulator verification, with every generated file reviewed, tested, and verified on a live Android emulator.

- **Full Chronological Prompt & Action Log (Entries #1 – #7):** [`AI_USAGE_LOG.md`](AI_USAGE_LOG.md)
- **Step-by-Step Development Plan:** [`PROJECT_ROADMAP.md`](PROJECT_ROADMAP.md)
