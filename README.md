# Agrova – Farming Traditions

> **Chest No:** `230`  
> **Platform:** Android (Flutter)  
> **Latest Release:** `v1.0.0` — `apk/Agrova-Farming-Traditions-1.0.0.apk`  
> **Status:** `Completed (Ready for local APK build)`

---

## Description

<!-- Write a clear, engaging 6–8 line description covering:
  1. What the app is and the real-world problem it solves.
  2. Who the target users are.
  3. Core workflows (what a user can actually do end-to-end).
  4. What makes the experience smooth, safe, or practical.
  5. Whether it runs offline/locally or connects to a backend.
  6. The overall design approach (e.g., accessible Material 3 UI). -->

Agrova – Farming Traditions is an educational Android application designed to preserve and share traditional farming wisdom and local agricultural culture that are gradually being forgotten by younger generations.
It is built primarily for students, families, and curious readers who want to understand how farmers cultivate crops sustainably in harmony with nature.
Users can explore traditional Indian farming methods end-to-end—from land preparation (ploughing) and seed selection (sowing) to water conservation (irrigation) and safe crop storage (harvesting)—alongside Tamil Nadu culture, the Pongal festival, and harvest celebrations across India.
The app includes a global search bar, filterable photo gallery, farming facts, an interactive 8-question multiple-choice quiz with a detailed score review, and a trackable activity checklist.
All data, quiz high scores, bookmarked traditions, and completed checklist items are stored locally using `SharedPreferences`, allowing the entire app to run 100% offline with bundled high-resolution farming images.
Its clean, natural Material 3 interface uses a high-contrast green (`#2F6B3B`), white (`#FFFFFF`), and brown (`#6D4C32`) palette with full light and dark mode support for easy reading.
No login, account creation, or external network permissions are required, making it completely safe, private, and student-friendly.
The current scope is a complete offline educational Android prototype with local content and persistence.

---

## Outcome

<!-- Summarize the concrete results achieved by this application in 3–5 lines or bullets. -->

- **User Impact:** Makes traditional farming methods, Tamil Nadu & Indian harvest culture, and sustainable practices easy to learn through simple English, real-style farming photos, facts, and interactive quizzes.
- **Functional Deliverable:** Fully structured Flutter Android app with 13+ active screens, 5-tab navigation (`Home`, `Traditions`, `Culture`, `Quiz`, `About`), 9 bundled farming images, global search, and offline `SharedPreferences` persistence.
- **Quality & Reliability:** Statically audited all screens, navigation links, and 9/9 bundled asset paths in `Source-Code/assets/images/`; ready for local `flutter analyze`, `flutter test`, and release APK compilation.

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`ThemeData`, green/white/brown light & dark themes, responsive layout) |
| **State Management** | `StatefulWidget`, `IndexedStack` (preserves tab state) |
| **Local Storage / DB** | `SharedPreferences` (bookmarks, best quiz score, completed activity checklist) |
| **Media & Device APIs** | Bundled local image assets (`Source-Code/assets/images/`), `flutter_launcher_icons` |
| **Testing & Quality** | `flutter_test`, `flutter analyze` |
| **Version Control** | Git, GitHub (`commit-progression-changelog-builder` workflow) |

---

## Key Features

- **Attractive Home Screen & Agrova Logo:** Displays the custom Agrova emblem (crops, leaves, and soil), time-of-day greeting, sunrise rice-terrace hero image, quick navigation buttons, 2×2 category grid (`Crops`, `Tools`, `Irrigation`, `Harvesting`), and featured highlights.
- **Farming Traditions & Core Methods:** Explains traditional Indian farming for students with simple examples, plus dedicated illustrated pages for **Ploughing**, **Sowing**, **Watering (Irrigation)**, and **Harvesting**.
- **Tamil Nadu Culture & Pongal Festival:** Highlights traditional crops, village tanks (*eris*), the importance of farming festivals in village culture, a dedicated 4-day **Pongal** guide, and major harvest festivals (Bihu, Onam, Lohri & Makar Sankranti, Nuakhai).
- **Photo Gallery & Global Search:** Features 8 filterable real-time-style photos across `Farmers`, `Fields`, `Crops`, and `Tools`, alongside a global search screen covering traditions, methods, and festivals.
- **Interactive Quiz & Score Review:** Includes 8 four-option multiple-choice questions with instant feedback, explanations, a total marks summary, full correct-answer review, retry option, and saved best score.
- **Farming Facts & Activity Checklist:** Offers 8 short, simple facts about agriculture and farmers, plus a persistent checklist where users can mark completed farming tradition activities.

---

## Screenshots

<!-- Replace or add screenshots saved inside assets/screenshots/ -->

| App Shell | `Home Screen` | `Farming Gallery` |
| :---: | :---: | :---: |
| ![App Shell](assets/screenshots/01-app-shell.png) | `<!-- assets/screenshots/02-home-screen.png -->` | `<!-- assets/screenshots/03-farming-gallery.png -->` |

---

## App Icon (Optional)

To set a custom Android app icon:
1. Upload a square PNG image to `assets/icon.png` (recommended `1024×1024`).
2. Run inside `Source-Code/`:
   ```bash
   flutter pub get
   dart run flutter_launcher_icons
   ```
3. Rebuild the app/APK.

> **No image?** Just leave it — if `assets/icon.png` isn't added, the default Flutter icon stays as-is and nothing breaks.

---

## Latest Release & APK

- **Version:** `v1.0.0`
- **Build Command:** `flutter build apk --release`
- **APK File:** [`apk/`](apk/) → `apk/Agrova-Farming-Traditions-1.0.0.apk`
- **Changelog Entry:** See the top section of [CHANGELOG.md](CHANGELOG.md) for the latest release notes and commit progression.

---

## Project Structure

```text
.
├── Source-Code/        # Flutter application (lib/, android/, web/, test/, assets/images/, pubspec.yaml)
├── apk/                # Compiled release APK build output
├── assets/
│   └── screenshots/    # App screenshots embedded in README & documentation
├── .agents/            # Commit progression changelog builder skill
├── setup/              # Setup scripts (setup.ps1, setup.sh) & workflow instructions
├── CHANGELOG.md        # Two-commit progression log & release history
└── README.md           # Project overview & latest release documentation
```

---

## Getting Started (How to Run)

### Prerequisites
- Flutter SDK (latest stable)
- Android Studio / Android SDK & JDK (for Android builds)
- Git

### Run Locally
```bash
# 1. Clone the repository
git clone <your-repo-url>
cd <repo-folder>

# 2. Install Flutter dependencies
cd Source-Code
flutter pub get

# 3. Run the app
flutter run
```

### Build Release APK
```bash
cd Source-Code
flutter build apk --release
```
Copy the generated APK from `Source-Code/build/app/outputs/flutter-apk/app-release.apk` into `apk/Agrova-Farming-Traditions-1.0.0.apk`.

---

## Testing & Verification

| Check | Command | Result |
|---|---|---|
| Static Analysis | `flutter analyze` | `Pending local run (flutter not on PATH in sandbox)` |
| Unit & Widget Tests | `flutter test` | `Pending local run (widget_test.dart updated for all 5 tabs)` |
| Asset & Link Audit | PowerShell static audit | `PASS — 9/9 image assets and all screen routes verified` |
| Release Build | `flutter build apk --release` | `Pending local run` |
| Device / Emulator Test | `flutter run` | `Pending local run` |

---

## Limitations & Future Scope

- **Current Limitations:** Runs strictly offline with curated local content and no live cloud backend or multi-language toggle yet.
- **Future Enhancements:** Regional language support (including Tamil), audio storytelling for students, interactive crop calendars, and cloud-synced community farming stories.

---

## Changelog

Every milestone is tracked using a two-commit progression workflow.  
View the full history in [CHANGELOG.md](CHANGELOG.md).
