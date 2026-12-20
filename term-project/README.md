<div align="center">

<img src="./assets/logo.png" alt="Crop Advisor logo" width="140">

# Crop Advisor

**Crop and Weather Advisor: what to do in the field today, in plain Urdu, even without internet.**

[![CI](https://github.com/saqibbedar/mad/actions/workflows/ci.yaml/badge.svg)](https://github.com/saqibbedar/mad/actions/workflows/ci.yaml)
[![Release](https://img.shields.io/github/v/release/saqibbedar/mad?label=release&color=2e7d32)](https://github.com/saqibbedar/mad/releases/latest)
[![Android 7.0+](https://img.shields.io/badge/Android-7.0%2B-34A853?logo=android&logoColor=white)](#install)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](../LICENSE)

[![Flutter 3.50](https://img.shields.io/badge/Flutter-3.50-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart 3.14](https://img.shields.io/badge/Dart-3.14-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Riverpod 3](https://img.shields.io/badge/Riverpod-3-0553B1)](https://riverpod.dev)
[![SQLite with Drift](https://img.shields.io/badge/SQLite-Drift-003B57?logo=sqlite&logoColor=white)](https://drift.simonbinder.eu)
[![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore-DD2C00?logo=firebase&logoColor=white)](https://firebase.google.com)

[Install](#install) · [Screenshots](#screenshots) · [Features](#features) · [Run from source](#run-from-source) · [Report](./REPORT.md) · [Contribute](./CONTRIBUTING.md)

</div>

<p align="center">
  <img src="./docs/screenshots/demo.gif" alt="Demo: today's weather, the weekly forecast, and adding a wheat crop" width="270">
</p>

## Why

Farmers in rural areas often have weak mobile data and little time to read long text. Most weather apps show numbers and need a connection. Crop Advisor turns the weather into short advice, follows each crop from sowing to harvest, and keeps a photo log of field problems, all on the phone itself.

## Features

- **Today's weather and advice:** for example, "rain is likely today, delay irrigation".
- **7-day forecast** with large pictograms.
- **Crop calendar:** pick a crop, or name your own, and a sowing date. The app works out the stage, lists the upcoming tasks and reminds you on the day.
- **Problem log:** record a field problem by photo and category, with the weather of that day.
- **All of Pakistan:** set the farm by GPS, or pick from 353 places in every province.
- **Backup:** records are copied to the cloud when there is internet, and return on a new phone after securing the account with Google. Photos stay on the phone.
- **Your data is yours:** delete the account and all its records from Settings.
- **Urdu, right-to-left interface** with large icons.
- **Works offline:** every screen reads from a database on the phone.

The app never recommends chemicals, brands or doses. It refers farmers to their local agriculture officer.

## Screenshots

| Today's weather and advice | Weekly forecast | My crops | Stage and coming tasks |
| :---: | :---: | :---: | :---: |
| <img src="./docs/screenshots/home.png" alt="Home screen with weather and advice" width="190"> | <img src="./docs/screenshots/forecast.png" alt="Seven day forecast" width="190"> | <img src="./docs/screenshots/crops.png" alt="List of crops with their stage" width="190"> | <img src="./docs/screenshots/crop_detail.png" alt="Details of a wheat crop" width="190"> |

| Log a problem | Problem log | Farm by GPS or district | Settings |
| :---: | :---: | :---: | :---: |
| <img src="./docs/screenshots/tag_problem.png" alt="Choosing the kind of problem and the crop" width="190"> | <img src="./docs/screenshots/problem_log.png" alt="List of logged problems" width="190"> | <img src="./docs/screenshots/places.png" alt="List of places with a GPS button" width="190"> | <img src="./docs/screenshots/settings.png" alt="Settings with account, sync and theme" width="190"> |

## Install

Download the APK from the [latest release](https://github.com/saqibbedar/mad/releases/latest) and open it on a phone with Android 7.0 or newer. Android asks once for permission to install apps from outside the Play Store.

## Run from source

You need Flutter 3.50 and an Android phone or emulator.

```bash
git clone https://github.com/saqibbedar/mad.git
cd mad/term-project
flutter pub get
flutter run
```

## Built with

| Part | Technology | Version |
| :--- | :--- | :--- |
| App | Flutter, Dart | 3.50, 3.14 |
| State and navigation | Riverpod, GoRouter | 3.5, 18.1 |
| Database on the phone | Drift (SQLite) | 2.36 |
| Cloud | Firebase Auth, Cloud Firestore | 7.2, 7.3 |
| Models and dependencies | Freezed, get_it | 4.0, 9.3 |
| Weather | [Open-Meteo](https://open-meteo.com/) | v1 API |
| Place names | [GeoNames](https://www.geonames.org) (CC BY 4.0) | |

## Documents

- [Project report](./REPORT.md): design, architecture, [data map](./REPORT.md#5-data), events, testing and status
- [Requirements (SRS)](./docs/software_requirements_specification_crop_and_weather_advisor.md)
- [Wireframes](./docs/Crop_and_Weather_Advisor_Wireframes.pdf)
- [Contributing](./CONTRIBUTING.md)

## Team

Saqib Bedar, Muqadas Sabir, Fatima Anam

## License

[MIT](../LICENSE)
