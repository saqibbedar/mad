# Crop And Weather Advisor | Term Project

**Crop and Weather Advisor** is an offline-first mobile application built using **Flutter** and **Firebase**, integrated with the **Open-Meteo REST API** and native smartphone hardware (**GPS** and **Camera**). The application empowers small-scale, low-literacy farmers with hyper-local weather forecasts, plain-language agricultural advice, a stage-based crop calendar, and a visual photo log of field/crop problems.

# Docs

Please refer to docs for detailed information on project implementation.

- [**Wireframes**](./docs/Crop_and_Weather_Advisor_Wireframes.pdf)
- [**SRS**](./docs/software_requirements_specification_crop_and_weather_advisor.md)
- [**`/tasks`** directory](./docs/tasks/): All tasks for term project.

# Project Folder Structure

```bash
lib/
├── main.dart
├── app/
│   ├── router.dart                 # GoRouter routes for all 13 screens
│   ├── sample_data.dart            # Immutable models & Urdu/English fixtures
│   ├── spacing.dart                # Gap spacing constants (8, 16, 24)
│   └── theme.dart                  # Material 3 light & dark themes
├── data/
│   └── app_providers.dart          # Riverpod Notifiers (single source of truth)
└── presentation/
    ├── screens/                    # One file per wireframe screen (13 screens)
    │   ├── splash_screen.dart
    │   ├── farm_location_screen.dart
    │   ├── district_picker_screen.dart
    │   ├── home_screen.dart
    │   ├── forecast_screen.dart
    │   ├── my_crops_screen.dart
    │   ├── add_crop_screen.dart
    │   ├── crop_detail_screen.dart
    │   ├── camera_capture_screen.dart
    │   ├── tag_problem_screen.dart
    │   ├── problem_log_screen.dart
    │   ├── problem_detail_screen.dart
    │   └── settings_screen.dart
    └── widgets/                    # Shared reusable UI components
        ├── app_card.dart
        ├── primary_button.dart
        ├── screen_body.dart
        └── shared_components.dart
```

# Screens (Lab 1: Sketch to Screens)

All 13 screens from [Crop_and_Weather_Advisor_Wireframes.pdf](./docs/Crop_and_Weather_Advisor_Wireframes.pdf) are implemented and connected with `GoRouter`.

## Feature Map

| # | Screen | Route | Feature that Plugs In | When |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Splash** | `/splash` | Firebase Anonymous Auth (`signInAnonymously`) | Firebase Lab |
| 2 | **Farm Location** | `/location` | GPS (`geolocator`) + Firestore `/users/{uid}` | Hardware / Firebase Lab |
| 3 | **District Picker** | `/districts` | Offline pre-bundled district coordinates + SQLite cache | Local Storage Lab |
| 4 | **Home / Today** | `/` | Open-Meteo REST API + rule-based Urdu advice + local cache | REST API / Drift Lab |
| 5 | **7-Day Forecast** | `/forecast` | Open-Meteo daily forecast + local cache | REST API / Drift Lab |
| 6 | **My Crops** | `/crops` | Drift/SQLite local-first + Firestore `/users/{uid}/crops` | Drift / Firebase Lab |
| 7 | **Add Crop** | `/crops/add` | Drift insert (`syncStatus = PENDING`) | Drift / Firebase Lab |
| 8 | **Crop Detail** | `/crops/:id` | Growth stage calculation + `flutter_local_notifications` | Local Notifications Lab |
| 9 | **Camera Capture** | `/camera` | Rear Camera (`camera` / `image_picker`) + JPEG compression | Hardware Lab |
| 10 | **Tag Problem** | `/problems/tag` | Drift insert + Firebase Storage upload queue | Hardware / Firebase Lab |
| 11 | **Problem Log** | `/problems` | Drift stream + sync status badges + Firestore sync | Drift / Firebase Lab |
| 12 | **Problem Detail** | `/problems/:id` | Recorded weather context + field hygiene tips | Drift / Firebase Lab |
| 13 | **Settings** | `/settings` | Phone OTP / Google Sign-In (`linkWithCredential`) + manual sync | Firebase Auth Lab |

# Events (Lab 2: Events and Layout Polish)

All mutable state lives in Riverpod `Notifier`s inside `lib/data/app_providers.dart`. Screens read state with `ref.watch(...)` in `build()` and mutate state via `ref.read(...notifier)` in event handlers.

## Event Map

| Screen | What the user does | What the app does | Done |
| :--- | :--- | :--- | :---: |
| **Splash** | Taps `شروع کریں · Get Started` | Navigates to `/location` | [x] |
| **Splash** | Taps `Returning user? Go to Home` | Navigates to `/` | [x] |
| **Farm Location** | Taps `میرا کھیت یہیں ہے` | Pins mock GPS coordinates in `locationProvider` and navigates to `/` | [x] |
| **Farm Location** | Taps `ضلع منتخب کریں` | Opens `/districts` | [x] |
| **District Picker** | Types in search box | Filters `sampleDistricts` in real time | [x] |
| **District Picker** | Taps a district card, then `تصدیق کریں` | Updates `locationProvider` and navigates to `/` | [x] |
| **Home / Today** | Taps Refresh icon | Shows 1s loading indicator, then updates banner to `ابھی` | [x] |
| **Home / Today** | Taps District title or Settings gear | Opens `/districts` or `/settings` | [x] |
| **Home / Today** | Taps `سات دن کا موسم` | Opens `/forecast` | [x] |
| **My Crops** | Taps `+` FAB | Opens `/crops/add` | [x] |
| **My Crops** | Taps a crop card | Opens `/crops/:id` for that specific crop | [x] |
| **My Crops** | Swipes a crop card left | Removes crop and shows `Undo` SnackBar to restore it | [x] |
| **Add Crop** | Taps `محفوظ کریں` without selecting a crop | Shows `"Please select a crop"` error and stays on screen | [x] |
| **Add Crop** | Selects crop + sowing date, taps `محفوظ کریں` | Adds crop to `cropsProvider`, shows `"Saved"`, pops back | [x] |
| **Crop Detail** | Taps `اگلا مرحلہ · Advance stage` | Advances crop growth stage in `cropsProvider` | [x] |
| **Crop Detail** | Taps Delete icon and confirms | Pops back before calling `cropsProvider.notifier.remove(id)` | [x] |
| **Camera Capture** | Taps shutter button | Navigates to `/problems/tag` | [x] |
| **Tag Problem** | Taps `محفوظ کریں` without category | Shows `"Please select a problem category"` and stays on screen | [x] |
| **Tag Problem** | Selects category (+ optional note), taps `محفوظ کریں` | Adds `PENDING` problem to `problemsProvider`, shows `"Saved"`, goes to `/problems` | [x] |
| **Problem Log** | Types in search box | Filters problem cards by category, crop, or note | [x] |
| **Problem Log** | Taps a problem card | Opens `/problems/:id` for that specific problem | [x] |
| **Problem Log** | Swipes a problem card left | Removes problem and shows `Undo` SnackBar to restore it | [x] |
| **Problem Detail** | Taps Delete icon and confirms | Pops back before calling `problemsProvider.notifier.remove(id)` | [x] |
| **Problem Detail** | Taps `رابطہ کریں` | Shows Extension Officer helpline dialog | [x] |
| **Settings** | Taps Phone OTP or Google Sign-In | Opens validated dialog (`@` / 10+ digits) and links account | [x] |
| **Settings** | Taps `ابھی سنک کریں` | Marks all `PENDING` problems as `SYNCED` | [x] |
| **Settings** | Toggles `یاد دہانیاں` or `ڈارک تھیم` switch | Updates notifications or switches app `ThemeMode` | [x] |

# Layout

Every screen uses `ScreenBody` (`maxWidth: 600` for forms/details, `960` for responsive grids), `Gap` (`8`, `16`, `24`), `Theme.of(context).textTheme`, and `LayoutBuilder` grids on wide screens (`>600px` 2 columns, `>900px` 3 columns).

## Layout Checklist

- [x] Consistent `AppBar` across all 13 screens
- [x] `Gap` spacing (`8.0`, `16.0`, `24.0`) used throughout
- [x] Theme text styles (`Theme.of(context).textTheme`) used instead of hardcoded font sizes
- [x] Zero overflow at `360px`, `600px`, and `1000px` (verified in `test/widget_test.dart`)
- [x] Forms wrapped in `ListView` so on-screen keyboard never hides inputs
- [x] Tap targets >= 48px high
- [x] Readable text on all colored backgrounds (light & dark themes)
- [x] Shared `AppCard`, `PrimaryButton`, and `ScreenBody` widgets reused
- [x] Empty states & loading progress indicators implemented

> **Screenshots (360px & 1000px):** Run `flutter run -d chrome` and capture screenshots in Chrome DevTools (`Ctrl+Shift+M`) at `360px` and `1000px` before pushing `"lab-events"`.

# Get Started

```bash
# clone and cd to term-project
git clone https://github.com/saqibbedar/mad.git && cd mad/term-project

# install dependencies
flutter pub get

# run app
flutter run -d chrome
```

# Project Metadata

- **Group Members**:
    - **Saqib Bedar**
    - **Muqadas Sabir**
    - **Fatima Anam**
