# Crop and Weather Advisor: Project Report

CS 442, Mobile Application Development, Fall 2026. Saqib Bedar, Muqadas Sabir, Fatima Anam.

Last updated: 20 December 2026.

## 1. Status

| Part | State |
| :--- | :--- |
| 13 screens and navigation (Lab 1) | Done |
| Events and responsive layout (Lab 2) | Done |
| Local database: crops, problems, farm location, settings (Lab 3) | Done |
| Urdu right-to-left layout | Done |
| Weather, forecast and advice from Open-Meteo, with offline copy | Done |
| GPS, with district list as fallback | Done |
| Camera, photos up to 500 KB on the phone | Done |
| Reminders and phone dialler | Done |
| Firebase sign-in, Firestore sync, account linking and deletion | Done, Google only |
| CI for pull requests, release workflow, local checks | Done. Runs are on the [Actions page](https://github.com/saqibbedar/mad/actions) |
| Signed releases | Published on the [Releases page](https://github.com/saqibbedar/mad/releases) |
| Screenshots and demo GIF | Done, in the [README](./README.md#screenshots) |
| Integration test | Done, runs on a phone or emulator |

## 2. Requirements

**Problem:** farmers with weak mobile data and low literacy cannot easily turn a weather forecast into a decision for their field.

**User:** a small-scale farmer in Pakistan with an entry-level Android phone.

**Pitch:** open the app and see, in one short Urdu sentence, whether to irrigate or spray today, even without internet.

**Chosen not to build:** pesticide and dosage advice. Wrong advice could harm people and crops, so the app gives field hygiene tips only and points to an agriculture officer (SRS FR-6.1, FR-6.2).

**Competitors:**

| App | What it offers | How Crop Advisor differs |
| :--- | :--- | :--- |
| [Bakhabar Kissan](https://bkk.ag/about-us) | Pakistan's largest farming platform: forecasts from 300+ own weather stations, satellite crop monitoring, expert advice and a shop for seeds, fertilizer and crop protection | Does one job on one screen, sells nothing, and keeps the farmer's own crops and problems on the phone |
| [Plantix](https://play.google.com/store/apps/details?id=com.peat.GartenBank) | Names 780+ kinds of crop damage from a photo and suggests treatments, in 19 languages. Also a farmer community and a farming weather forecast | Does not diagnose or suggest treatments. It records the problem with that day's weather, to show to an agriculture officer |
| [Fasal360](https://apps.apple.com/us/app/fasal360/id6748749929) | Weather and an AI chat that detects diseases from photos and suggests treatments, in English and Urdu | Uses fixed, tested weather rules instead of AI answers, so the advice is predictable and works offline |

The descriptions come from the apps' own pages, read on 20 December 2026. All three offer more than we do. Our place is the farmer with weak internet who needs one clear sentence. Judging field problems is left to people who can see the field.

The full requirements are in the [SRS](./docs/software_requirements_specification_crop_and_weather_advisor.md). Section 5 there lists what we changed during implementation, and why.

## 3. Design and navigation

The design follows the [wireframes](./docs/Crop_and_Weather_Advisor_Wireframes.pdf).

| # | Screen | Route | Purpose |
| :--- | :--- | :--- | :--- |
| 1 | Splash | `/splash` | Opens Home or the first-run location screen |
| 2 | Farm Location | `/location` | Saves the farm by GPS or district |
| 3 | District Picker | `/districts` | Offline list of 353 places in all provinces, with search, province filter and GPS |
| 4 | Home / Today | `/` | Today's weather and advice |
| 5 | 7-Day Forecast | `/forecast` | The week ahead |
| 6 | My Crops | `/crops` | Active crops and their stage |
| 7 | Add Crop | `/crops/add` | Crop and sowing date |
| 8 | Crop Detail | `/crops/:id` | Stage, upcoming tasks, edit, delete |
| 9 | Camera Capture | `/camera` | Photo of the problem |
| 10 | Tag Problem | `/problems/tag` | Category, crop and note |
| 11 | Problem Log | `/problems` | All problems, with search |
| 12 | Problem Detail | `/problems/:id` | One problem and its weather |
| 13 | Settings | `/settings` | Account, farm, sync, reminders, theme |

```mermaid
flowchart LR
  S[Splash] -->|no farm saved| L[Farm Location]
  S -->|farm saved| H[Home]
  L --> D[District Picker]
  L --> H
  D --> H
  H --> F[7-Day Forecast]
  H --> D
  H <--> C[My Crops]
  H <--> P[Problem Log]
  C --> AC[Add Crop]
  C --> CD[Crop Detail]
  H --> CAM[Camera]
  CAM --> T[Tag Problem] --> P
  P --> PD[Problem Detail]
  H & C & P --> SET[Settings] --> L
```

**Route guard:** a GoRouter `redirect` sends anyone without a saved farm back to Splash, which opens Farm Location. Only Splash, Farm Location and District Picker work before that. There is no login screen: the app signs in as a guest in the background. A sign-in guard would lock out a farmer who opens the app for the first time without internet.

**Changes from the wireframes**

| Screen | Wireframe | Final app | Why |
| :--- | :--- | :--- | :--- |
| District Picker | One short list of districts with search | 353 places in every province, with search, a province filter and a GPS button. Opens at the saved place | The app is for all of Pakistan. After the first run, this list is where a farmer changes the farm |
| Settings | Secure the account by phone number or Google | Google only, with the account's photo, and a button that deletes the account | SMS codes need a paid Firebase plan. Farmers must be able to remove their data |
| Farm Location | Shows latitude and longitude | Shows the name of the nearest town above the coordinates | Farmers know the name of a town, not coordinates |
| Add Crop | "Other" is only a label | "Other" has a field for the crop's name | Two crops called "Other" cannot be told apart |
| Crop Detail | Read only | The sowing date, and the name of an "Other" crop, can be edited | The stage is calculated from the date, so correcting it corrects everything |
| Tag Problem | Asks only for the category | Also asks for the crop when there is more than one | A problem without its crop says little later |
| All | English dates | Urdu month names | Mixed English dates were shown in the wrong order in right-to-left text |

## 4. Architecture

The code follows Clean Architecture. `domain` is plain Dart and does not import Flutter, Drift or Firebase.

```
lib/
├── main.dart
├── app/            # Router, theme, spacing, dependency setup (get_it)
├── domain/
│   ├── entities/       # Crop, ProblemLog, Weather, UserProfile, ...
│   ├── repositories/   # Contracts for stored and downloaded data
│   ├── services/       # Contracts for sign-in, network, GPS, photos, reminders, dialler
│   └── usecases/       # WatchCrops, GetFarmingAdvice, LogProblem, ...
├── data/
│   ├── device/         # GPS, photo files, notifications, dialler, network state
│   ├── local/          # Drift tables, database, seed data
│   ├── remote/         # Open-Meteo client and Freezed models, Firebase Auth, Firestore
│   └── repositories/   # Implementations of the contracts
└── presentation/
    ├── providers.dart  # Riverpod providers
    ├── weather_provider.dart  # Weather Notifier: saved first, then refresh
    ├── reminders_provider.dart  # Keeps reminders in step with the crops
    ├── cloud_sync_provider.dart  # Decides when to sync
    ├── camera/         # Rear camera behind a small interface
    ├── catalog.dart    # Urdu names, icons and colours for stored ids
    ├── screens/        # One file per screen
    └── widgets/        # Shared components
```

How the crop list reaches the screen, and how a new crop is saved:

```mermaid
flowchart LR
  UI[MyCropsScreen] -->|watches| PR[cropsProvider]
  PR --> UC[WatchCrops]
  UC --> RC[CropsRepository]
  RC --> DR[DriftCropsRepository]
  DR --> DB[(SQLite)]
  ADD[AddCropScreen] -->|add| RC
  DB -.->|emits after every change| UI
```

How the weather reaches Home:

```mermaid
flowchart LR
  H[HomeScreen] -->|watches| N[WeatherNotifier]
  N --> R[WeatherRepository]
  R --> C[CachedWeatherRepository]
  C -->|1. saved copy| DB[(SQLite)]
  C -->|2. when older than 3 hours| API[Open-Meteo]
  API -->|checked, then saved| DB
  H --> A[GetFarmingAdvice]
```

How records reach the cloud:

```mermaid
flowchart LR
  T[Change, internet back, app opened] --> S[CloudSync]
  S --> U[SyncRecords]
  U -->|1. guest or secured account| AU[AuthService]
  U -->|2. newer records| R[CloudSyncRepository]
  R <--> DB[(SQLite)]
  R <-->|users/uid| FS[(Firestore)]
```

Screens never call Drift, HTTP or Firebase. To change the data source, only the registration in `lib/app/di.dart` changes.

**State management: Riverpod.**

1. A `StreamProvider` gives loading, error and data states, so every list handles all three the same way.
2. Database streams update the screens by themselves. No screen refreshes a list after a write.

## 5. Data

**Path:** Mixed. Drift (Path A) is the main source and Open-Meteo (Path C) is the second. Firestore (Path B) holds a copy of the farmer's records.

### Data map

| Screen | Data | Source | Operations | Status |
| :--- | :--- | :--- | :--- | :--- |
| Splash | Saved farm | Drift | Read | Done |
| Farm Location | Coordinates | Drift, GPS | Read, Update | Done |
| District Picker | Districts, chosen district | Drift | Read, Update | Done |
| Home | Weather, advice | Open-Meteo, cached in Drift | Read | Done |
| 7-Day Forecast | Daily weather | Same cache as Home | Read | Done |
| My Crops | Crops, stage | Drift | Read, Delete, Undo | Done |
| Add Crop | New crop | Drift | Add | Done |
| Crop Detail | One crop, tasks | Drift | Read, Update, Delete | Done |
| Camera | Photo | Rear camera | Add | Done |
| Tag Problem | New problem and photo | Drift, phone storage | Add | Done |
| Problem Log | Problems | Drift | Read, Search, Delete, Undo | Done |
| Problem Detail | One problem and photo | Drift, phone storage | Read, Delete | Done |
| Settings | Farm, theme, reminders, sync counts | Drift, Firebase | Read, Update | Done |

### Tables

| Table | Holds | Main columns |
| :--- | :--- | :--- |
| `user_profile` | The one user of this phone | `uid`, `lat`, `lng`, `regionId`, `isAnonymous`, `notificationsEnabled`, `darkModeEnabled` |
| `regions` | Bundled district headquarters and main towns of Pakistan | `id`, `province`, `urduName`, `englishName`, `lat`, `lng` |
| `crops` | Sown crops | `id`, `cropType`, `cropName`, `sowingDate`, `deletedAt` |
| `crop_lifecycle` | Days on which each stage starts and ends | `cropType`, `stage`, `startDay`, `endDay` |
| `crop_milestones` | Care tasks per crop | `cropType`, `kind`, `day`, `repeatEveryDays` |
| `problem_logs` | Logged problems | `id`, `category`, `cropId`, `cropType`, `cropName`, `note`, `photoPath`, `remoteUrl`, `weatherSnapshot`, `loggedAt`, `deletedAt` |
| `weather_cache` | Last forecast per location | `lat`, `lng`, `payloadJson`, `lastUpdated` |

`user_profile`, `crops` and `problem_logs` also have `updatedAt` and `syncStatus`.

### Decisions

- **The crop stage is never stored.** It is calculated from the sowing date, so it cannot become out of date.
- **`cropName` is the farmer's own name** for a crop of type `other`. A problem keeps a copy of the crop's type and name, so it still reads well after the crop is renamed or deleted.
- **A sowing date can be up to one year back,** never in the future. The longest crop, sugarcane, is harvested after 365 days. Last year cannot be closed completely: wheat sown in November is still growing in spring.
- **Ids are UUIDs made on the phone.** Records can be created offline and keep the same id in Firestore.
- **Deleting sets `deletedAt`.** This makes Undo simple and lets a delete made offline reach the cloud later.
- **Every change sets `syncStatus` back to pending,** so the sync step knows what to upload.
- **Photos stay on the phone.** Firebase Storage is not part of the free plan. Photos will not be restored on a new phone.

The stage and task days in `lib/data/local/seed_data.dart` are approximate. They still need to be checked with an agriculture officer.

Places are in `lib/data/local/seed_regions.dart`. Coordinates come from [GeoNames](https://www.geonames.org) (CC BY 4.0, credited in Settings). A GPS farm keeps its exact position and is named after the nearest bundled place within 100 km, which needs no internet. Near a district border this can be a town of the neighbouring district. The name is only a label: weather always uses the exact position.

### Cloud copy

| Document | Holds |
| :--- | :--- |
| `users/{uid}` | Farm location, reminder and theme settings |
| `users/{uid}/crops/{id}` | Crop type, own name if given, sowing date, `updatedAt`, `deletedAt` |
| `users/{uid}/problem_logs/{id}` | Category, crop, note, weather, dates. No photo |

- **When:** two seconds after a change, when the internet returns, when the app is opened, and from the button in Settings. No screen waits for it.
- **How:** newer records are downloaded first, then the waiting ones are uploaded. The newest change of a record wins. This trusts the clocks of the phones.
- **Failures:** a record is marked as synced only after Firestore accepts it, and only if it was not edited during the upload. One refused record does not hold back the others.
- **Securing the account** with Google keeps the same user id, so nothing has to move. If the Google account already belongs to another account, the app asks first, then opens that account and adds this phone's records to it. This is also how records return on a new phone.
- **Security:** `firestore.rules` lets a user reach only `users/{own id}`, and checks the fields and types. We checked the published rules with two temporary guest accounts (20 December 2026): neither could read, write or delete the other's records.
- **Deleting the account** removes the records in the cloud, then the Firebase account, then everything on the phone. It needs internet, except for a guest who was never online. Google users pick their account again first, because Firebase asks for a recent sign-in. If it stops halfway in the cloud, the phone keeps its records and uploads them again. A second phone with the same account keeps its own copy.
- **Cost:** each sync reads all records of the user. This is fine for tens of records. With thousands it should download only what changed.

### Weather rules

- The saved forecast is shown at once. The app asks Open-Meteo again only when it is 3 hours old, also when the user taps refresh.
- A request is given up after 8 seconds. An answer is checked before it is saved, so a bad one never replaces a good forecast.
- Offline, the saved forecast stays on screen with its age. The "current" temperature and humidity are hidden after 6 hours, because they no longer describe now.
- The offline message appears only when there is no connection and no saved forecast for today.

| Condition today | Advice |
| :--- | :--- |
| Rain chance 60% or more | Delay irrigation |
| Wind 20 km/h or more | Do not spray |
| 40°C or more, and rain is not likely | Irrigate |
| None of these | No particular weather risk |

The SRS asks for the first three rules. We added "rain is not likely" to the heat rule, so the app never says "irrigate" and "delay irrigation" on the same day.

### Hardware

| Feature | How it works | Without it |
| :--- | :--- | :--- |
| GPS | Asked for on the location button. Gives up after 20 seconds. Rounded to about 10 metres | Explains why and opens the district list |
| Camera | Live rear camera without sound. Photos above 500 KB are made smaller in the background | The problem can be logged without a photo |
| Notifications | Android shows a reminder at about 7:00 on the day of a task, offline and after a restart | Tasks are still listed in Crop Detail |
| Dialler | Opens with the helpline number filled in. The user decides to call | The number is shown on screen |

Each permission is requested only when its feature is first used. The app removes the microphone permission that the camera plugin would add.

### Loading, empty and error states

| State | What the user sees |
| :--- | :--- |
| Loading | A progress indicator, or grey placeholder blocks for weather |
| Empty | An icon and what to do next |
| Read failed | A message and a Retry button |
| Write failed | "Could not save", and the form stays open |

## 6. Events

| Screen | What the user does | What the app does |
| :--- | :--- | :--- |
| Splash | Opens the app | Goes to Home, or to Farm Location on first run |
| Farm Location | Taps the GPS button | Finds and saves the location, shows the name of the nearest town, then goes to Home (or back to Settings) |
| Farm Location | Refuses permission, or GPS fails | Says why and opens District Picker |
| Farm Location | Taps "pick district" | Opens District Picker |
| District Picker | Opens it with a farm saved | Shows that province, with the saved place first |
| District Picker | Taps the GPS card | Saves the location and returns. Without permission, says why and stays |
| District Picker | Taps a province | Shows only its places |
| District Picker | Types in the search box | Searches all of Pakistan, or only the province that was tapped |
| District Picker | Selects a district and confirms | Saves it and returns |
| Home | Taps refresh | Fetches new weather, or says it is up to date or offline |
| Home | Returns to the app | Refreshes weather older than 3 hours |
| Home | Taps the place name, gear or weekly forecast button | Opens District Picker, Settings or Forecast |
| My Crops | Taps + or a card | Opens Add Crop or that crop |
| My Crops | Swipes a card | Deletes it and offers Undo |
| Add Crop | Chooses "Other" | Shows a field for the crop's name, which can be left empty |
| Add Crop | Saves without a crop | Shows an error and stays |
| Add Crop | Saves with a crop and date | Stores it, schedules reminders, shows "Saved", goes back |
| Crop Detail | Changes the sowing date | Recalculates the stage and tasks |
| Crop Detail | Changes the name of an "Other" crop | Shows the new name on the crop and in its reminders. Older problems keep the name they were saved with |
| Crop Detail | Taps delete and confirms | Deletes the crop and goes back |
| Camera | Taps the shutter | Takes a photo and opens Tag Problem |
| Camera | Refuses permission | Offers to continue without a photo, or to open the phone's settings |
| Tag Problem | Saves without a category | Shows an error and stays |
| Tag Problem | Saves with a category | Stores it and opens Problem Log |
| Problem Log | Types in the search box | Filters by category, crop or note |
| Problem Log | Taps or swipes a card | Opens it, or deletes it with Undo |
| Problem Detail | Taps delete and confirms | Deletes the problem and goes back |
| Problem Detail | Taps the helpline | Opens the dialler |
| Settings | Taps Google and picks an account | Secures the account |
| Settings | Picks an account that already has records | Asks before bringing them to this phone |
| Settings | Taps "delete account" and confirms | Deletes everything in the cloud and on the phone, then starts again at Farm Location |
| Settings | Taps "sync now" | Syncs and says whether it worked |
| Settings | Changes a switch | Saves it; the dark theme applies at once |

## 7. Layout

- Content is at most 600px wide on forms and 960px on lists. Lists use one column on phones, two above 600px and three above 900px.
- Spacing comes from three sizes: 8, 16 and 24. Text uses the theme styles.
- Every screen after Splash is tested for overflow at 360, 600 and 1000px, and at 360px with text enlarged to 130%.

## 8. Quality

`flutter test` runs 166 unit and widget tests, and `flutter test integration_test` runs 1 integration test. Line coverage is 88.2%, not counting generated code (20 December 2026).

| Tests | Count | What they cover |
| :--- | ---: | :--- |
| Unit: crop stage and tasks | 5 | Stage boundaries, due tasks, dates in the future |
| Unit: advice rules | 3 | Each limit, and rules that apply together |
| Unit: reminders | 3 | Right day and hour, past tasks left out |
| Unit: logging a problem | 3 | Photo handling when saving works and when it fails |
| Unit: naming a GPS farm | 3 | Known positions in seven regions, positions far from any town, list checks |
| Unit: photo files | 4 | Size limit, rotation, deleting |
| Unit: weather | 10 | Reading a real answer, bad answers, age, cache, timeout |
| Unit: database repositories | 14 | Add, edit, name, delete, undo, sync flags, data after reopening the database and after an update |
| Unit: cloud sync | 12 | Upload, restore on a new phone, deletes, newest change wins, offline, refused records, switching accounts |
| Widget: user flows | 16 | First run, route guard, add, name, delete, range of the calendar, failures with Retry, settings |
| Widget: account and sync | 13 | Google linking, photo and initials, existing accounts, deleting the account, automatic and manual sync |
| Widget: weather | 9 | Online, offline, old forecast, retry, moving the farm |
| Widget: hardware | 23 | GPS, camera, reminders and dialler, with permission and without, using fakes |
| Widget: layout | 48 | 12 screens in 4 sizes |
| Integration | 1 | The whole app on a phone: first start, a crop, a problem, a restart |

The thin classes that call the GPS, camera, notification, dialler, Firebase and network plugins are not covered by these tests. They are checked by hand on a real phone.

**Accessibility:** the camera shutter was a plain shape with no label, so a screen reader could not announce it. It is now a labelled button. Icon buttons have Urdu tooltips.

**CI:** every pull request to `main` runs three jobs: code quality, tests with at least 60% coverage, and an Android build. The job `CI passed` sums them up. `just prepush` runs the same script (`scripts/check.py`) on a developer's computer, so the two cannot disagree.

**Release:** a new version in `.github/release.toml` on `main` builds the signed app, creates the tag and publishes the release page. The signing key is never in the repository, and the build stops if the app is signed with any other key.

## 9. What went wrong and what we learned

**The red screen in Settings.** Tapping Cancel in the phone or Google dialog crashed the app with `_dependents.isEmpty`. The code disposed the text controller as soon as `showDialog` returned, but the dialog was still on screen playing its closing animation. The fix was to make the dialog a widget that owns its controller, so Flutter disposes it at the right time. Phone sign-in, and that dialog with it, was later removed because real SMS codes need a paid Firebase plan.

**A default value that SQLite ignored.** The profile table has one row with id 1, set as a default. SQLite counts up such a key by itself and ignores the default, so the first sign-in added a second profile row. The sync tests found it before any user did. The id is now written explicitly.

**A phone number that turned around.** In right-to-left text, the helpline 0800-17000 was shown as 17000-0800. No test failed, because the stored text was correct. We saw it only while taking screenshots on a phone. The number is now marked as left-to-right.

**Urdu needs more height than English.** The Home tiles had a fixed height and fitted English text. They overflowed as soon as the app used Urdu typography. Fixed heights now scale with the text size.

## 10. Next steps

1. Run the integration test in CI on an emulator
2. AI help that answers farmers' questions in Urdu, within the same safety rules
3. A lighter app: the APK is 71 MB because it carries code for every phone type. One APK per phone type and a Play Store bundle are much smaller
4. A review of the stage and task days by an agriculture officer
5. Voice notes for problems, which the SRS lists as postponed
6. A sync that downloads only what changed

## 11. Developer notes

How to set up the project and make a change is in [CONTRIBUTING.md](./CONTRIBUTING.md).

Firebase settings are in `lib/firebase_options.dart`, which is not a secret. `google-services.json` is not needed and is ignored by git. Google sign-in works only in builds signed with a key that is registered in the Firebase project.

The logo is drawn by `tool/make_logo.py`, which writes the launcher icon, notification icon, `assets/logo.png` and the Play Store icon in `docs/branding/`.
