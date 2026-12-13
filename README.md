<p align="center">
  <img src="assets/icon/app_icon.png" alt="Notice 101 App Icon" width="96" />
</p>

<h1 align="center">Notice 101</h1>

<p align="center">
  A calm, clear, scannable single-screen student notice board built with Flutter for the <strong>10 Minute School — Junior Product Engineer (Flutter)</strong> assessment.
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

## Download APKs & Live 30-Second Demo Video

Every required assessment deliverable is immediately accessible from the links below (all Google Drive links are publicly viewable with link sharing enabled):

| Deliverable | Direct Link | Details |
| :--- | :--- | :--- |
| **Android APKs (Google Drive)** | [Open `notice_101 App 10MS` Folder](https://drive.google.com/drive/folders/1cFLsj1eSVHCl5ASnhYrlH2yRC-OZXW7A?usp=sharing) | `Notice101-v1.0.0-release.apk` (`51.6 MB`) & `Notice101-v1.0.0-debug.apk` (`184.1 MB`) |
| **GitHub Releases (`v1.0.0`)** | [Download from GitHub Releases](https://github.com/saidur1004/notice_101/releases/tag/v1.0.0) | Auto-built & published via GitHub Actions CI/CD on tag `v1.0.0` |
| **30-Second Screen Recording (Watch Online)** | [Watch `notice_101_demo_30s.mp4` on Google Drive](https://drive.google.com/file/d/1GEDCDYuRWwAvmUejaD1DGPM2c97EiZCx/view?usp=sharing) | Full HD 30s walkthrough (5s skeleton, feed, in-place expand + attachment, filters, swipe undo, debug rollback + retry, Bangla & Dark mode) |
| **Screen Record Folder (Google Drive)** | [Open `Screen Record` Folder](https://drive.google.com/drive/folders/1Suyi-tIMuW2Hn2xD66bnc6QMdd5C8-Yf) | Dedicated Drive folder for the demo recording (`5.41 MB`) |
| **In-Repo Demo Copy** | [`docs/demo/notice_101_demo_30s.mp4`](docs/demo/notice_101_demo_30s.mp4) | Direct repository copy (`5.41 MB`, under 10 MB) |

---

## App Screenshots (Captured on One Phone)

All screenshots below were captured directly from a single Android phone (`Notice101_Pixel_6a`, 1080×2400) running the verified `v1.0.0` release APK (`com.saidur.notice101`):

| 1. Loading Skeleton (5s Delay) | 2. Notices Feed (Light Mode) | 3. Notice Opened (In-Place) + Attachment | 4. Save Failed (Rollback + Retry) |
| :---: | :---: | :---: | :---: |
| ![Loading Skeleton](docs/screenshots/01_loading_skeleton.png) | ![Notices Feed Light](docs/screenshots/02_notices_feed_light.png) | ![Expanded In Place](docs/screenshots/03_notice_expanded_inplace.png) | ![Save Failed Rollback](docs/screenshots/04_save_failed_rollback.png) |

| 5. Unread Empty ("You're all caught up") | 6. Error State + Retry | 7. Dark Mode + বাংলা + Category Filter |
| :---: | :---: | :---: |
| ![Unread Caught Up](docs/screenshots/05_unread_caught_up_empty.png) | ![Error State Retry](docs/screenshots/06_error_state_retry.png) | ![Dark Mode Bangla](docs/screenshots/07_dark_mode_bangla.png) |

> **Note on Empty State:** Both empty states required by the brief are implemented and covered by widget tests — `"No notices yet"` (when the notice feed is empty) and `"You're all caught up"` (when the `Unread` filter has zero unread notices, shown in Screenshot #5).

---

## Assessment Requirements & Bonus Checklist

### Core Requirements (Must Have)
- **Single-Screen Notice Board:** Zero separate detail screen — tapping any notice smoothly expands it **in place** (`AnimatedSize` + `AnimatedCrossFade`).
- **Unread Obvious Without Color Alone:** Unread cards combine `#E6F6FA` soft ice-blue tint (deep slate-teal in Dark Mode), a `#0891B2` left accent strip, a `#E5484D` coral unread dot, bold `#0F2530` title weight, and a crisp `New` badge; read items calmly fade back.
- **Repository + Custom Dio Mock Adapter:** Serves 12 bilingual notices (`assets/mock/notices_mock.json`, preserving all 5 starter notices `n_001`–`n_005` + 7 EdTech notices) across:
  - `GET /notices` (`5s` initial load delay, `800ms` refresh delay)
  - `GET /notices?filter=unread`
  - `POST /notices/{id}/read` (`500ms` mutation delay)
  - `POST /notices/{id}/unread` (`500ms` mutation delay for swipe undo/toggle)
  - `POST /notices/read-all`
- **Optimistic UI, Double-Tap Protection & Rollback:**
  - Tapping an unread notice marks it read **immediately** and counts down the unread badge at once, locking `inFlightNoticeIds` to prevent duplicate requests on double taps.
  - **Mark all read** marks all unread notices read optimistically and executes a **partial rollback** (restoring only previously unread items) on failure.
  - Failed saves show a friendly dark snackbar (`Couldn't mark as read` + `RETRY`) — zero raw error messages.
- **Persistent Read State Across App Restarts:** Bidirectional read/unread overrides stored in `SharedPreferences` and merged into the in-memory mock adapter on cold launch.
- **All Required States:** Loading (`Shimmer` skeletons for 5s), Empty (`No notices yet` & `You're all caught up`), and Error (`Couldn't load notices` + `Retry` triggered by both the one-shot Debug Fail Switch and real offline detection).
- **Pull-to-Refresh, Light & Dark Themes, English & Bengali (`easy_localization`):** Zero hard-coded user strings, zero hard-coded widget colors, and native Bengali numeral formatting (`০–৯`).

### Bonus Features Implemented
- **Category Filter Chips:** `All`, `Unread` (with live unread badge), `Exams`, `Classes`, and `General`.
- **Swipe to Mark Read / Unread with Undo:** Horizontal `Dismissible` (`confirmDismiss -> false`) toggling read status optimistically with an `UNDO` snackbar.
- **Attachment Chip:** Clickable attachment chip on notices carrying a link, opening safely via `url_launcher`.

---

## How to Run

### Prerequisites
- Flutter `3.47.4` (stable channel, Dart `3.13.3`)
- Android Studio / Android Emulator or a connected physical phone

### Run Locally
```bash
# 1. Install dependencies
flutter pub get

# 2. Run Riverpod, Freezed & JSON code generation
dart run build_runner build --delete-conflicting-outputs

# 3. Launch the app
flutter run
```

### Static Analysis, Formatting & Automated Tests (32/32 Passing)
```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test --reporter expanded
```

### Step-by-Step Verification Guide Inside the App
1. **Loading State (5s Skeleton):** Cold-launch the app and observe the `Shimmer` skeleton cards for 5 seconds before the 12 notices appear.
2. **In-Place Expand & Optimistic Read:** Tap any `New` notice — it expands in place (showing full text and attachment chip if present), removes `New`, and decrements the unread badge immediately.
3. **Deterministic Rollback (`Save Failed`):** Tap the **Bug icon** in the top AppBar (a subtle red debug banner appears confirming the next call will fail once), then tap an unread notice. After `500ms`, the card rolls back to unread and displays `Couldn't mark as read | RETRY`. Tapping `RETRY` succeeds immediately (the flag auto-resets after firing once).
4. **Error State + Retry:** Arm the **Bug icon** and pull down to refresh (or disable Wi-Fi/Mobile Data and pull to refresh) to see `Couldn't load notices` + `Retry`. Reconnect and tap `Retry` to recover.
5. **Unread Caught-Up Empty State:** Tap `Mark all read`, then tap the `Unread` chip to see `"You're all caught up"`.
6. **App Restart Persistence:** Mark/swipe notices, force-close the app completely, and reopen — your read/unread states persist.
7. **Localization & Dark Mode:** Tap `বাং` / `EN` and the Moon/Sun icon in the AppBar.

---

## Architecture & Key Decisions

```text
lib/
├── main.dart                                 # EasyLocalization + ProviderScope + clamped responsive TextScaler
├── core/
│   ├── constants/app_constants.dart          # Delays (5s / 800ms / 500ms), endpoints, keys, layout bounds
│   ├── di/app_dependencies.dart              # Composition Root wiring Data -> Domain Riverpod overrides
│   ├── localization/                         # Supported locales + strongly-typed LocaleKeys
│   ├── network/                              # DioFactory + injectable DartIoConnectivityChecker
│   ├── router/app_router.dart                # GoRouter single-screen configuration ('/')
│   └── theme/                                # Light/Dark ThemeData + AppSpacingTheme & AppSemanticColors
└── features/notices/
    ├── domain/                               # Pure entities (@freezed Notice, NoticeFilter, NoticeException) & contracts
    ├── data/                                 # @freezed NoticeDto, SharedPreferences store, NoticeMockDioAdapter, RepoImpl
    └── presentation/                         # Riverpod codegen controllers, NoticesScreen, modular widgets (0 data imports)
```

### Key Technical Decisions
1. **Strict Clean Architecture (`0` Data Imports in `presentation/`):** Concrete data implementations are wired once inside a Composition Root (`lib/core/di/app_dependencies.dart`) and injected via `ProviderScope(overrides: ...)` in `main.dart`. Even the Debug Fail Switch communicates strictly through a domain interface (`NoticeDebugControls`).
2. **Intentional Riverpod 3 Auto-Retry Override:** Riverpod 3 retries failed `AsyncNotifier.build()` calls automatically with exponential backoff by default. Setting `@Riverpod(retry: _disableAutoRetry)` on `NoticesController` keeps deterministic offline/debug Error States visible until the user explicitly taps `Retry`.
3. **Concurrency-Safe Optimistic Updates & Partial Rollback:** Single-notice mutations track `inFlightNoticeIds` for double-tap protection and always read fresh `state.value` (guarded by `ref.mounted`) after `await` so concurrent taps never overwrite each other. `markAllAsRead` records `previouslyUnreadIds` so failures roll back only previously unread items.
4. **Bidirectional Local Persistence:** `SharedPreferencesNoticeLocalDataSource` persists both `read` and `unread` override sets strictly **after** HTTP 200 confirmation, ensuring failed saves never corrupt storage and swipe-to-unread overrides survive restarts.
5. **Theme-Only Visual Tokens & 320px Overflow Protection:** All spacing, radii, and semantic read/unread colors are delivered through `AppSpacingTheme` and `AppSemanticColors` `ThemeExtension`s. Clamped text scaling (`0.85`–`1.35`) and `Flexible` headers are verified by an automated `320×568` + `1.3x` Bengali widget test.
6. **Production Release Verification & CI/CD:** GitHub Actions (`.github/workflows/flutter_ci_cd.yml`) pins Flutter `3.47.4` to run formatting, `flutter analyze`, and all 32 tests on every push/PR, and publishes named Debug & Release APKs to GitHub Releases on `v*` version tags. Installing and verifying the actual Release APK caught a missing release-only Android `INTERNET` permission and `url_launcher` `<queries>` before submission.

---

## What Was Cut

Following the brief's principle (*"Finishing the core well beats starting everything"*), the following extras were intentionally kept out of scope:
- **Search bar / full-text search:** Omitted to keep the single-screen notice board calm, scannable, and faithful to the wireframe.
- **Remote backend / push notifications:** Strictly mock-only per brief rules (zero real API keys).
- **Pagination / infinite scroll:** Unnecessary for 12 notices, though the repository contract is cleanly structured for cursor pagination later.
- **Embedded WebView / in-app PDF viewer:** Attachment chips launch natively via `url_launcher` to keep APK size lean and rely on the OS browser/PDF reader.

---

## What I Would Do With More Time

- **Offline Write-Ahead Queue:** Persist pending read/unread mutations locally (Drift/SQLite) while offline and flush them automatically upon reconnection instead of immediate rollback.
- **Golden Screenshot Regression Tests in CI:** Automated pixel-diff goldens across Light/Dark × English/Bengali × Compact (`320px`) & Standard phone sizes.
- **In-App Empty-State Debug Toggle:** Expose the adapter's existing `simulateEmptyResponse` flag alongside the Debug Fail Switch inside a debug menu so reviewers can preview `"No notices yet"` without modifying JSON.
- **Play Store Signing & Split-ABI `.aab` Builds:** Configure release keystore secrets and split-per-ABI packaging in GitHub Actions to cut per-device download size from ~51 MB universal APK down to ~18 MB.

---

## AI Usage Log (All Prompts One by One)

This project was developed transparently step-by-step with **Antigravity Coding Agent**, with every prompt, technical decision, bug caught during review/testing, and verification outcome documented chronologically.

> **Complete Detailed Log (All Prompts, Files Changed, Decisions & Verification Results):** **[`AI_USAGE_LOG.md`](AI_USAGE_LOG.md)**

| # | Phase / Milestone | Prompt Focus | Key AI Output & Real Issues Caught/Fixed | Commit |
| :-: | :--- | :--- | :--- | :---: |
| **1** | Source Analysis & Setup | Analyze `Assessment Brief.pdf` & `jobdetails.txt`, scaffold `notice_101` (`com.saidur.notice101`), configure dependencies, Clean Architecture folders, Roadmap & AI Log | Identified 2 brief ambiguities (`5s` vs `0.5s` delay; offline vs debug switch) before writing code; `flutter analyze` clean | `821a8be` |
| **2** | App Icon, Theme, Localization & Router | Configure custom app icon (`flutter_launcher_icons`), enforce strict `com.saidur.notice101` IDs across Android/iOS, build `AppTheme` (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`) + `ThemeExtension`s, `en.json`/`bn.json`, `go_router`, initial Git push | Fixed Flutter's default `.notice_101` bundle ID suffix across all native targets; hardened `.gitignore`; verified 320px render test | `821a8be` |
| **3** | Domain & Data Layer | Create 12 bilingual mock notices (`notices_mock.json`), Freezed `Notice` & `NoticeDto`, `SharedPreferences` local overrides, custom `NoticeMockDioAdapter` (5 endpoints, `5s`/`800ms`/`500ms`, one-shot debug fail, real offline check), unit tests | Caught & handled Dio `5.11.1` `transformTimeout` enum and Dart `3.13` initializing formal lints; 15/15 unit tests passing | `4885ab4` |
| **4** | DevOps, Lightweight AVD & CI/CD | Verify Google Drive upload access, audit host RAM/CPU & create lightweight `Notice101_Pixel_6a` AVD (`2GB` RAM, WHPX), set up `.github/workflows/flutter_ci_cd.yml` (CI + tag-only Release APKs) | Verified Drive owner/public access; configured lag-free AVD; built automated CI + release APK workflow | `676c742` |
| **5** | State Management (Riverpod Codegen) | Build zero-data-import providers (`AppDependencies` Composition Root + `NoticeDebugControls`), `@freezed` `NoticeBoardState`, `NoticesController` (optimistic read, double-tap protection, single & partial rollback, swipe undo), state tests | Verified `0` data imports in `presentation/`; pinned Flutter `3.47.4` in CI + added Freezed `invalid_annotation_target: ignore` fixing CI parity; 24/24 tests passing | `734ceea`, `c906013` |
| **6** | Live Emulator & Presentation UI/UX | Launch `Notice101_Pixel_6a`, build complete single-screen UI, in-place expand `NoticeCard`, all required states (5s Shimmer, Empty, Unread Empty, Error + Retry), Rollback Snackbar, bonus features & UI tests | Caught & fixed 3 real bugs: Riverpod 3 silent auto-retry (`@Riverpod(retry: _disableAutoRetry)`), 59px Bengali overflow on `320px` + `1.3x` scale, and Windows cross-drive Kotlin cache crash (`kotlin.incremental=false`); 32/32 tests passing | `788adda` |
| **7** | Final Deliverables, Release APK Fix & `v1.0.0` | Capture 7 verified screenshots + 30s HD demo video, build Debug & Release APKs, upload APKs & video to Google Drive, finalize `README.md`, push `v1.0.0` tag for GitHub Releases | Live Release APK testing caught missing release-mode Android `INTERNET` permission & `url_launcher` `<queries>` before submission; verified live APKs on both Google Drive and GitHub Releases `v1.0.0` | `7dd4fcd` |
| **8** | Screen Record Drive Upload & README Polish | Upload `notice_101_demo_30s.mp4` into dedicated Google Drive `Screen Record` folder + `docs/demo/`, embed prompt-by-prompt AI summary & demo video links in `README.md`, prepare submission checklist | Verified public viewer access on `Screen Record` folder, uploaded 30s video (`5.41 MB`), finalized submission-ready `README.md` | *(this commit)* |
