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
The app includes a global search bar, filterable photo gallery, short farming facts, an interactive 8-question multiple-choice quiz with a detailed score review, and a trackable activity checklist.
All data, quiz high scores, bookmarked traditions, and completed checklist items are stored locally using `SharedPreferences`, allowing the entire app to run 100% offline with bundled farming images.
Its clean, natural Material 3 interface uses a high-contrast green (`#2F6B3B`), white (`#FFFFFF`), and brown (`#6D4C32`) palette with full light and dark mode support for easy reading.
No login, account creation, or external network permissions are required, making it safe, private, and student-friendly.
The current scope is a complete offline educational Android prototype with local content and persistence.

### Objectives
- Teach students and general users about traditional Indian farming methods in simple, clear English.
- Preserve cultural knowledge of village practices, traditional crops, and harvest festivals (including Tamil Nadu's Pongal festival).
- Provide an engaging, offline-first learning experience through real-style farming photos, fun facts, an interactive quiz, and a practical activity checklist.
- Encourage respect for farmers, soil health, rainwater conservation, and sustainable agriculture.

---

## Outcome

<!-- Summarize the concrete results achieved by this application in 3–5 lines or bullets. -->

- **User Impact:** Makes traditional farming methods, Tamil Nadu & Indian harvest culture, and sustainable practices easy to learn through simple English, real-style farming photos, facts, and interactive quizzes.
- **Functional Deliverable:** Structured Flutter Android app with 13 active screens, 5-tab navigation (`Home`, `Traditions`, `Culture`, `Quiz`, `About`), 9 bundled farming images, global search, and offline `SharedPreferences` persistence.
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

- **Home Screen & Agrova Logo:** Displays the custom Agrova emblem (crops, leaves, and soil), time-of-day greeting, sunrise rice-terrace hero image, quick navigation buttons, 2×2 category grid (`Crops`, `Tools`, `Irrigation`, `Harvesting`), and featured highlights.
- **Farming Traditions & Core Methods:** Explains traditional Indian farming for students with simple examples, plus dedicated illustrated pages for **Ploughing**, **Sowing**, **Watering (Irrigation)**, and **Harvesting**.
- **Tamil Nadu Culture & Pongal Festival:** Highlights traditional crops, village tanks (*eris*), the importance of farming festivals in village culture, a dedicated 4-day **Pongal** guide, and major harvest festivals (Bihu, Onam, Lohri & Makar Sankranti, Nuakhai).
- **Photo Gallery & Global Search:** Features 8 filterable real-time-style photos across `Farmers`, `Fields`, `Crops`, and `Tools`, alongside a global search screen covering traditions, methods, and festivals.
- **Interactive Quiz & Score Review:** Includes 8 four-option multiple-choice questions with instant feedback, explanations, a total marks summary, full correct-answer review, retry option, and saved best score.
- **Farming Facts & Activity Checklist:** Offers 8 short, simple facts about agriculture and farmers, plus a persistent checklist where users can mark completed farming tradition activities.

### Application Modules

| Module | File(s) | Responsibility |
|---|---|---|
| **App Shell & Theme** | `lib/main.dart`, `lib/app.dart`, `lib/theme/app_theme.dart` | Entry point, 5-tab `NavigationBar`, `IndexedStack` state preservation, green/white/brown Material 3 themes |
| **Home & Branding** | `lib/screens/home_screen.dart`, `lib/widgets/agrova_logo.dart` | Welcome greeting, Agrova logo, hero banner, quick navigation, 2×2 categories, featured highlights |
| **Traditions & Methods** | `lib/screens/explore_screen.dart`, `tradition_detail_screen.dart`, `ploughing_screen.dart`, `sowing_screen.dart`, `irrigation_screen.dart`, `harvesting_screen.dart` | Curated farming practices, search & category filters, student guide, step-by-step illustrated method guides |
| **Culture & Festivals** | `lib/screens/culture_screen.dart`, `lib/screens/pongal_screen.dart` | Tamil Nadu culture spotlight, village festival importance, 5 harvest festivals, 4-day Pongal guide |
| **Gallery & Search** | `lib/screens/gallery_screen.dart`, `lib/screens/search_screen.dart` | Filterable photo gallery (`All`, `Farmers`, `Fields`, `Crops`, `Tools`) and global instant search |
| **Quiz, Facts & Checklist** | `lib/screens/quiz_screen.dart`, `facts_screen.dart`, `checklist_screen.dart` | 8-question MCQ quiz with score review, 8 short farming facts, persistent activity checklist |
| **About & Offline Storage** | `lib/screens/about_screen.dart`, `lib/services/bookmarks_service.dart`, `lib/data/agrova_data.dart`, `lib/models/tradition.dart` | Mission & project overview, saved offline traditions, `SharedPreferences` storage, static datasets & models |

### Application Workflow
1. **Launch & Home:** The app opens on **Home** showing the Agrova logo, time-of-day greeting, hero photo, quick navigation row, **Browse by Category** grid, and **Search** button.
2. **Explore Traditions:** Users switch to **Traditions** (or tap a category/method card) to read the student guide, filter practices by category, open **Ploughing / Sowing / Irrigation / Harvesting**, or bookmark practices for offline reading.
3. **Learn Local Culture:** In **Culture**, users read the **Tamil Nadu Farming Culture** spotlight, tap **Explore Pongal Festival** for the 4-day agricultural guide, and browse harvest festivals across India.
4. **Visual Learning & Search:** Users open **Photo gallery** from Home to filter images of farmers, fields, crops, and tools, or tap **Search** to jump directly to any matching tradition, method, or festival.
5. **Quiz, Score & Practice:** In **Quiz**, users answer 8 multiple-choice questions with instant explanations, view total marks and the full correct-answer review, and retry anytime. In **About**, users open **Farming Facts**, track progress in the **Activity Checklist**, and manage **Saved Traditions**.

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

### Usage Instructions
- Use the bottom navigation bar to switch between **Home**, **Traditions**, **Culture**, **Quiz**, and **About**.
- Tap the **Search** icon in the Home header to quickly locate any tradition, method, or festival.
- Tap the **Bookmark** icon on any tradition to save it offline inside the **About** tab under **Saved Traditions**.
- Use the **Activity Checklist** (under **About**) to check off completed farming tradition activities; progress is saved automatically on the device.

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
