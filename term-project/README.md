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
│   ├── sample_data.dart            # Fake data models & Urdu/English fixtures
│   └── theme.dart                  # Material 3 light & dark themes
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
