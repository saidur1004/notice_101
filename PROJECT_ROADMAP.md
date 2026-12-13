# PROJECT ROADMAP — Notice 101

> **Role:** Junior Product Engineer (Flutter) — 10 Minute School  
> **Project Name:** `notice_101` (Display Name: **Notice 101**)  
> **Package Organization:** `com.saidur.notice101`  
> **Source of Truth:** `Draft/jobdetails.txt` and `Draft/Assessment Brief.pdf`

---

## 1. Project Overview

**Notice 101** is a single-screen student notice board built with Flutter. Students can scan notices at a glance, distinguish unread notices without relying on color alone, filter notices (`All`, `Unread`, and category filters), expand a notice **in place** to read the full content, and immediately mark it as read with **optimistic UI updates and graceful rollback** on save failure. Read states persist locally across app restarts, and the app supports **English & Bengali (`easy_localization`)** as well as **Light & Dark themes**.

---

## 2. Assessment Requirements Summary

### 2.1 Core (Must Have)
- **Single-Screen Notice Board:** No separate detail screen. Tapping a notice expands the card in place to reveal the full body text.
- **Mock API via Repository:** Fetch notices through a repository backed by a mock API (local JSON asset + Dio mock adapter).
- **Filtering & Unread Badge:** `All` and `Unread` filter chips, plus an unread count badge that updates immediately.
- **Pull to Refresh:** Reload notices cleanly.
- **Optimistic UI & Rollback:**
  - Opening an unread notice marks it read immediately and decrements the unread count at once.
  - **Mark all read** marks all unread notices read optimistically.
  - On simulated save failure, state rolls back cleanly (unread status & count restored) and shows a friendly snackbar with a **Retry** action (no raw exception strings).
  - **Double-tap protection** to prevent duplicate in-flight mutations on the same notice or repeated `Mark all read` taps.
- **Local Persistence:** Read flags persist in `shared_preferences` so they survive app restarts, and stay synced with the in-memory mock API state.
- **Required Screen States:**
  1. **Loading State:** Shimmer skeleton placeholders visible while fetching.
  2. **Empty State:** Friendly empty view for empty feed (`No notices yet` / `New notices from your school show up here`) and for empty `Unread` filter (`You're all caught up`).
  3. **Error State:** Friendly error view (`Couldn't load notices` / `Check your connection and try again.`) with a **Retry** button.

### 2.2 UI/UX & Design Direction
- **Mood:** Calm, clear, and scannable.
- **Visual Hierarchy:** Unread notices stand out without relying on color alone (e.g., bold title, `New` indicator, stronger contrast/elevation); read notices visually fade back.
- **Suggested Color Palette:**
  - Primary Accent: `#0891B2`
  - Soft Accent / Tint Surface: `#E6F6FA`
  - Deep Slate / Dark Text & Dark Surface: `#0F2530`
  - Error / Alert Red: `#E5484D`
- **Theming:** All colors and spacing sourced from `ThemeData` / `ThemeExtension` (Light & Dark modes).
- **Localization:** English (`en`) and Bengali (`bn`) via `easy_localization`. Zero hard-coded user-facing strings.

### 2.3 Bonus Features (Planned)
1. **Category Filter Chips:** Filter by `Exams`, `Classes`, `General` alongside `All` and `Unread`.
2. **Swipe to Mark Read / Unread with Undo:** `Dismissible` / swipe gesture toggling read state with a snackbar Undo action.
3. **Attachment Chip:** Display a clickable attachment chip on notices containing a link, opening via `url_launcher`.

### 2.4 Confirmed Architectural Decisions (Resolving Brief Ambiguities)
The following decisions are confirmed and locked in for implementation:
1. **Mock API Delays (`initialLoadDelay = 5s`, `mutationDelay = 500ms`):**
   - Initial `GET` notice fetches use a **5-second delay** (configurable constant `AppConstants.initialLoadDelay`) so the shimmer skeleton loading state is clearly verifiable as required in the brief.
   - Mutation `POST` calls (`mark as read`, `mark all read`, swipe toggle) use a **~500ms delay** (`AppConstants.mutationDelay`) for realistic optimistic UI feedback and rollback testing.
2. **Error State Triggers (Dual Support — Debug Switch + Offline Detection):**
   - Error state supports **both** a clean UI **Debug Fail Switch** (deterministic one-shot toggle that fails the next load or save once, with zero random errors) **and** real **offline connectivity detection** so turning off the internet triggers the error state and Retry recovers on reconnection.
3. **Dataset Expansion (12 Bilingual Notices):**
   - Preserve all 5 starter notices (`n_001`–`n_005`) verbatim (with proper Unicode Bengali text) and author 7 additional realistic student notices (`n_006`–`n_012`), including attachment URLs on select notices for the bonus feature.

---

## 3. Technical Architecture

We follow **Clean Architecture** with a **feature-first** structure and strict unidirectional dependency flow:

```text
Presentation (Screens, Widgets, Riverpod Providers)
        │
        ▼
Domain (Entities, Repository Interfaces)
        ▲
        │
Data (Freezed DTO Models, Dio Mock DataSource, Local DataSource, Repository Impl)
```

### Architectural Rules
- **Screens never import the `data/` layer.** UI interacts strictly with `presentation/providers/` and `domain/entities/`.
- **Immutability everywhere:** Domain entities and data models use `freezed` (with `json_serializable` in the data layer).
- **Separation of Concerns:** UI handles rendering & user intent; Riverpod Notifiers orchestrate state, optimistic updates, double-tap locks, and rollback; Repository coordinates Remote (Mock API) + Local (`SharedPreferences`) sources.

---

## 4. Technology Stack (Installed & Verified)

| Category | Package | Version | Purpose |
| :--- | :--- | :--- | :--- |
| Framework | Flutter / Dart | `3.47.4` / `3.13.3` | Latest stable SDK |
| State Management | `flutter_riverpod` | `^3.5.0` | Reactive state management |
| Riverpod Codegen | `riverpod_annotation` / `riverpod_generator` | `^4.0.8` / `^4.0.10` | Type-safe provider generation |
| Immutability & JSON | `freezed_annotation` / `freezed` | `^3.1.0` / `^4.0.3` | Immutable models & union states |
| JSON Serialization | `json_annotation` / `json_serializable` | `^4.12.0` / `^6.15.2` | Code-generated JSON parsing |
| Build Tooling | `build_runner` | `^2.17.1` | Code generation runner |
| Networking | `dio` | `^5.11.1` | HTTP client + custom Mock `HttpClientAdapter` |
| Local Storage | `shared_preferences` | `^2.5.6` | Persisting read flags, theme, locale |
| Routing | `go_router` | `^18.2.0` | Declarative routing |
| Localization | `easy_localization` | `^3.0.8` | English & Bengali localization |
| Skeleton UI | `shimmer` | `^4.0.0` | Shimmer loading placeholders |
| External Links | `url_launcher` | `^6.3.3` | Opening notice attachment URLs |

---

## 5. Folder Structure

```text
notice_101/
├── assets/
│   ├── icon/                         # app_icon.png (custom launcher icon)
│   ├── mock/                         # notices_mock.json (12 bilingual notices)
│   └── translations/                 # en.json, bn.json
├── lib/
│   ├── core/
│   │   ├── constants/                # API paths, delays, storage keys, spacing tokens
│   │   ├── network/                  # Dio client & Mock HttpClientAdapter + debug failure switches
│   │   ├── router/                   # GoRouter configuration
│   │   └── theme/                    # Light & Dark ThemeData + color palette & spacing extensions
│   └── features/
│       └── notices/
│           ├── domain/
│           │   ├── entities/         # Notice entity, NoticeCategory, NoticeFilter
│           │   └── repositories/     # Abstract NoticeRepository interface
│           ├── data/
│           │   ├── models/           # Freezed NoticeModel + JSON serialization + mappers
│           │   ├── datasources/      # Mock remote datasource (Dio) + Local datasource (SharedPreferences)
│           │   └── repositories/     # NoticeRepositoryImpl
│           └── presentation/
│               ├── providers/        # Riverpod codegen providers (NoticeListNotifier, Filter, Debug, Theme)
│               ├── screens/          # NoticesScreen (single screen)
│               └── widgets/          # NoticeCard (expand-in-place), FilterChips, SkeletonList, EmptyView, ErrorView
├── PROJECT_ROADMAP.md
├── AI_USAGE_LOG.md
└── README.md
```

---

## 6. Development Phases & Tasks

### Phase 1: Project Setup & Architecture Foundation *(Current — Step 1)*
- [x] Analyze `Draft/jobdetails.txt` and `Draft/Assessment Brief.pdf`.
- [x] Create Flutter project `notice_101` with org `com.saidur.notice101` and display name `Notice 101`.
- [x] Configure all required packages in `pubspec.yaml` and register asset folders.
- [x] Create Clean Architecture folder structure and asset directories.
- [x] Author `PROJECT_ROADMAP.md` and `AI_USAGE_LOG.md` (Entry #1).
- [x] Verify `flutter pub get` and `flutter analyze`.

### Phase 2: Core Infrastructure, App Icon & Initial Git Setup *(Completed — Step 2)*
- [x] Confirm dual error strategy (Debug Fail Switch + Offline detection) and dual mock delays (`5s` load / `500ms` mutation).
- [x] Copy custom app icon (`assets/icon/app_icon.png`) and generate Android & iOS native launcher icons with `flutter_launcher_icons`.
- [x] Enforce strict application/bundle ID `com.saidur.notice101` across Android & iOS with zero `com.example` references.
- [x] Create `lib/core/constants/app_constants.dart`.
- [x] Implement Light & Dark `ThemeData` with exact brief palette (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`) and custom `ThemeExtension`s (`AppSpacingTheme`, `AppSemanticColors`).
- [x] Create `assets/translations/en.json`, `assets/translations/bn.json`, and typed localization keys (`lib/core/localization/`).
- [x] Configure `go_router` (`/`) pointing to placeholder `NoticesScreen` and wrap `lib/main.dart` with `EasyLocalization` + `ProviderScope`.
- [x] Run security/hygiene check, `.gitignore` verification, `dart format`, `flutter analyze`, `flutter test`, and initial Git commit.

### Phase 3: Domain & Data Layer (Models, Mock API, Local Persistence) *(Completed — Step 3)*
- [x] Create `assets/mock/notices_mock.json` with 12 English & Bengali notices (preserving the 5 starter notices `n_001`–`n_005` + adding 7 realistic EdTech/10MS notices `n_006`–`n_012` with balanced read/unread flags and optional attachment links).
- [x] Implement Domain layer (`Notice` Freezed entity with locale helpers, `NoticeFilter` enum, `NoticeException`, and `NoticeRepository` interface).
- [x] Implement Data layer (`NoticeDto` Freezed + `json_serializable` model with `toDomain()` mapper, `NoticeLocalDataSource` using `SharedPreferences`, `ConnectivityChecker`, and custom `NoticeMockDioAdapter` supporting `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, `POST /notices/read-all`, `failNextRequestOnce` one-shot debug flag, offline detection, and `5s` initial / `500ms` mutation delays).
- [x] Implement `NoticeRepositoryImpl` syncing Mock Dio API with local storage.
- [x] Run `dart run build_runner build`, write comprehensive unit tests, verify with `dart format`, `flutter analyze`, and `flutter test`, and commit to `origin/main`.

### Phase 3.5: DevOps, CI/CD, Lightweight Emulator & Google Drive Setup *(Completed)*
- [x] Verified Google Drive plugin authentication (`saidurworkplace2@gmail.com`) and confirmed `owner` / `writer` upload access + `anyoneWithLink` public reader sharing on target folder **`notice_101 App 10MS`** (`https://drive.google.com/drive/folders/1cFLsj1eSVHCl5ASnhYrlH2yRC-OZXW7A?usp=sharing`).
- [x] Audited host PC hardware (`AMD Ryzen 5 PRO 5650GE` 6C/12T, `13.9 GB` usable RAM / `6.88 GB` free, `WHPX 10.0.26300` hardware acceleration enabled).
- [x] Created optimized lightweight AVD **`Notice101_Pixel_6a`** (`Notice101 Pixel 6a (Lightweight)`: 2 GB RAM, 4 vCPU cores, `hw.gpu.mode=auto`, 1080×2400 @ 420 dpi, `android-37.1` `google_apis_ps16k` `x86_64`, fast boot enabled) — verified via `flutter emulators`.
- [x] Created production-grade GitHub Actions workflow `.github/workflows/flutter_ci_cd.yml` (CI on every `main` push/PR + automated `Notice101-<tag>-debug.apk` & `Notice101-<tag>-release.apk` GitHub Releases upload **only** on `v*` version tags).
- [x] Added **Download APK (Google Drive & GitHub Releases)** section to `README.md`.

### Phase 4: State Management (Riverpod Codegen + Optimistic UI & Rollback) *(Completed — Step 4)*
- [x] Defined Domain-level `NoticeDebugControls` contract and Composition Root `lib/core/di/app_dependencies.dart` wired in `lib/main.dart`, keeping **0** `data/` imports across the entire `presentation/` layer.
- [x] Implemented `noticeRepositoryProvider`, `noticeDebugControlsProvider`, and `DebugFailureController` (`@Riverpod(keepAlive: true)`) with automatic UI reset after one-shot failures.
- [x] Built immutable `@freezed` `NoticeBoardState` & `NoticeFeedbackEvent` with computed `filteredNotices`, `unreadCount`, `hasUnread`, `isExpanded`, and `isInFlight`.
- [x] Built `NoticesController` (`@riverpod` `AsyncNotifier`) supporting initial `5s` load, smooth pull-to-refresh (`800ms`), filter switching, expand-in-place + optimistic mark-as-read with double-tap protection & rollback, optimistic `markAllAsRead` with partial rollback, and bonus swipe `toggleReadWithUndo` + `undoReadToggle`.
- [x] Generated all Riverpod & Freezed files via `build_runner`, added 9 comprehensive state unit tests (`24/24` total tests passing), verified `flutter analyze` clean, and pushed to `origin/main`.

### Phase 5: Live Emulator Launch & Presentation Layer (Core UI + Bonus Features) *(Completed — Step 5)*
- [x] Synced requirements against `Assessment Brief.pdf`, both wireframe PNGs, and `PROJECT_ROADMAP.md`.
- [x] Launched lightweight emulator **`Notice101_Pixel_6a`** (`emulator-5554`, ~800 MB RAM) and verified live rendering via `flutter run -d emulator-5554` with zero runtime exceptions or RenderFlex overflows.
- [x] Implemented `NoticesScreen` matching the wireframe layout: AppBar (`Notices`, compact Debug Fail Switch with active banner, `EN`/`বাং` language toggle, Light/Dark theme toggle), unread summary + `Mark all read` button, wrapping `NoticeFilterBar` (`All`, `Unread` with live count badge, `Exams`, `Classes`, `General`), and `RefreshIndicator` pull-to-refresh.
- [x] Implemented `NoticeCard` with non-color unread cues (`#E6F6FA` / dark tint surface, left accent strip, coral dot, bold title, `New` badge), faded read state, smooth in-place expansion (`AnimatedSize` + `AnimatedCrossFade`), clickable Attachment Chip (`url_launcher`), and horizontal Swipe-to-toggle (`Dismissible` with `confirmDismiss`) + Undo snackbar.
- [x] Implemented all required fetch & feedback states: `NoticeSkeletonList` (5s `Shimmer`), `NoticeEmptyState` (`No notices yet` & `You're all caught up`), `NoticeErrorState` (`Couldn't load notices` + `Retry` for offline & debug failure), and dark floating rollback snackbar (`Couldn't mark as read` + `RETRY`).
- [x] Resolved Riverpod 3 silent auto-retry (`@Riverpod(retry: _disableAutoRetry)`), 320px Bengali text-scale overflow (`Flexible`), and Windows cross-drive Kotlin incremental cache crash (`kotlin.incremental=false`).
- [x] Added 8 comprehensive UI widget tests (`32/32` total tests passing), verified `0` data imports & `0` hardcoded colors in `presentation/`, `dart format`, `flutter analyze`, and pushed to `origin/main`.

### Phase 6: Final Delivery, Testing, CI/CD & Releases *(Completed — Step 6)*
- [x] Verified `Notice101_Pixel_6a` emulator health (`2048 MB` RAM, `4.3 GB` free storage, zero lag).
- [x] Caught and fixed missing Release-mode Android `<uses-permission android:name="android.permission.INTERNET"/>` and Android 11+ `<queries>` for `url_launcher` in `android/app/src/main/AndroidManifest.xml`.
- [x] Captured and visually verified all 7 state screenshots in `docs/screenshots/` and `Draft/deliverables/screenshots/`, plus recorded a 30-second demo video (`Draft/deliverables/notice_101_demo_30s.mp4`).
- [x] Built `Notice101-v1.0.0-release.apk` (51.6 MB) and `Notice101-v1.0.0-debug.apk` (184.1 MB), archived locally in `Draft/deliverables/`, and uploaded both directly to Google Drive folder **`notice_101 App 10MS`** (`1cFLsj1eSVHCl5ASnhYrlH2yRC-OZXW7A`), plus uploaded `notice_101_demo_30s.mp4` (`5.41 MB`) to the dedicated **`Screen Record`** Drive folder (`1Suyi-tIMuW2Hn2xD66bnc6QMdd5C8-Yf`) and `docs/demo/notice_101_demo_30s.mp4`.
- [x] Finalized production-grade `README.md`, `PROJECT_ROADMAP.md`, and `AI_USAGE_LOG.md` (Entry #7).
- [x] Executed final quality gate (`dart format`, `flutter analyze`, `flutter test` — 32/32 passed, security/secret scan clean), pushed final commit and annotated tag `v1.0.0` to trigger automated GitHub Release APKs.

---

## 7. Strategy Details

### 7.1 State Management Strategy
- Use `@riverpod` code generation (`AsyncNotifier` / `Notifier`) with `flutter_riverpod`.
- Keep UI state (selected filter, expanded notice IDs, in-flight mutation IDs) cleanly separated from domain data.
- Prevent race conditions and double taps using an in-flight `Set<String>` for single-item mutations and a `bool` guard for `markAllAsRead`.

### 7.2 API & Mock Data Strategy
- Single `Dio` instance configured with a custom `NoticeMockAdapter` (`HttpClientAdapter`).
- Initial load reads `assets/mock/notices.json`, merges persisted read flags from `SharedPreferences`, and caches the mutable notice states in memory so subsequent `GET /notices` calls reflect updates.
- Deterministic error simulation via explicit debug flags (`failNextLoad`, `failNextSave`) — zero random errors.

### 7.3 Local Persistence Strategy
- Store read notice IDs (and optionally unread overrides) in `SharedPreferences` under a versioned key.
- Persist user preferences (`theme_mode`, locale via `easy_localization`).
- Ensure read state survives full app restart.

### 7.4 Localization Strategy
- `easy_localization` with JSON assets at `assets/translations/en.json` and `assets/translations/bn.json`.
- Notice content (`title_en`/`title_bn`, `body_en`/`body_bn`) dynamically selects based on current `context.locale.languageCode`.
- Every label, filter chip, snackbar, empty/error copy, and relative timestamp is localized.

### 7.5 Theme Strategy
- Custom `AppTheme` providing Light and Dark `ThemeData` derived from `#0891B2`, `#E6F6FA`, `#0F2530`, and `#E5484D`.
- Custom `ThemeExtension` for semantic colors (unread badge surface, read faded text, shimmer base/highlight) and spacing constants so widgets never hard-code hex colors or magic padding values.

---

## 8. Verification & Submission Checklist

- [x] `flutter analyze` passes with 0 issues.
- [x] `dart format` produces no diffs.
- [x] All unit & widget tests pass (`flutter test` — 32/32).
- [x] Screens never import from `data/` layer (`0` imports verified).
- [x] Zero hard-coded user-facing strings (full EN & BN support).
- [x] Light & Dark mode verified across all states.
- [x] Loading (5s skeleton), Empty, Unread-Empty, Error + Retry, Expand-in-place, Optimistic Read, Mark All Read, and Rollback Snackbar visually verified.
- [x] Read state survives full app restart.
- [x] `README.md` completed with run instructions, key decisions, trade-offs, future improvements, screenshots gallery, APK links, and AI usage log.
- [x] `AI_USAGE_LOG.md` updated chronologically with all prompts and actions (Entries #1–#7).
- [x] Screenshots of every state + 30-second screen recording captured.
- [x] Public GitHub repo `notice_101` pushed with meaningful commits, `v1.0.0` release tag, and zero sensitive credentials.
