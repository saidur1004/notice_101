# Notice 101

[![Notice 101 CI/CD](https://github.com/saidur1004/notice_101/actions/workflows/flutter_ci_cd.yml/badge.svg)](https://github.com/saidur1004/notice_101/actions/workflows/flutter_ci_cd.yml)

**Notice 101** is a calm, scannable, single-screen student notice board built with Flutter for the **10 Minute School — Junior Product Engineer (Flutter)** assessment.

- **Package / Application ID:** `com.saidur.notice101`
- **Architecture:** Clean Architecture (Feature-First: `domain` / `data` / `presentation`)
- **State Management:** Riverpod (`flutter_riverpod` + `riverpod_annotation` codegen)
- **Models & Networking:** `freezed`, `json_serializable`, `dio` (custom Mock `HttpClientAdapter`), `shared_preferences`
- **Navigation, Localization & Theme:** `go_router`, `easy_localization` (English & Bengali), Light & Dark themes (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`)

---

## Download APK (Google Drive & GitHub Releases)

> **Status:** Final signed/verified builds (`Notice101-v1.0.0-release.apk` and `Notice101-v1.0.0-debug.apk`) will be published automatically upon tagging `v1.0.0` in the final delivery phase (Step 6).

| Channel | Link | Artifacts |
| :--- | :--- | :--- |
| **Google Drive Folder** | [Open Notice 101 APK Folder](https://drive.google.com/drive/folders/1cFLsj1eSVHCl5ASnhYrlH2yRC-OZXW7A?usp=sharing) | `Notice101-v1.0.0-release.apk`, `Notice101-v1.0.0-debug.apk` *(uploaded at Step 6)* |
| **GitHub Releases** | [View GitHub Releases](https://github.com/saidur1004/notice_101/releases) | Auto-built & attached via GitHub Actions on `v*` release tags |

---

## Getting Started

### Prerequisites
- Flutter SDK (latest stable, Dart 3)
- Android Studio / Android Emulator or a connected device

### Run Locally
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

### Verification Commands
```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

---

## Documentation & AI Transparency

- **Development Roadmap & Architecture Plan:** [`PROJECT_ROADMAP.md`](PROJECT_ROADMAP.md)
- **Chronological AI Usage Log (All Prompts & Decisions):** [`AI_USAGE_LOG.md`](AI_USAGE_LOG.md)
