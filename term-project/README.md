# Crop and Weather Advisor

[![CI](https://github.com/saqibbedar/mad/actions/workflows/ci.yaml/badge.svg?event=pull_request)](https://github.com/saqibbedar/mad/actions/workflows/ci.yaml)

An offline-first mobile app that helps small-scale farmers decide what to do in the field today, in plain Urdu with large icons.

## Why

Farmers in rural areas often have weak mobile data and little time to read long text. Most weather apps show numbers and need a connection. This app turns the weather into short advice, follows each crop from sowing to harvest, and keeps a photo log of field problems, all on the phone itself.

## Features

- **Today's weather and advice:** for example, "rain is likely today, delay irrigation".
- **7-day forecast** with large pictograms.
- **Crop calendar:** pick a crop and a sowing date; the app works out the stage, lists the upcoming tasks and reminds you on the day.
- **Problem log:** record a field problem by photo and category, with the weather of that day.
- **Backup:** records are copied to the cloud when there is internet, and return on a new phone after securing the account with Google. Photos stay on the phone.
- **Urdu, right-to-left interface.**
- **Works offline:** every screen reads from a database on the phone.

The app never recommends chemicals, brands or doses. It refers farmers to their local agriculture officer.

> **In development.** Weather with an offline copy, GPS, crop calendar with reminders, and the photo log work today. Cloud backup is being tested. See the [status table](./REPORT.md#1-status).

## Built with

Flutter, Riverpod, GoRouter, Drift (SQLite), Freezed, get_it and Firebase (Auth, Firestore). Weather data by [Open-Meteo](https://open-meteo.com/).

## Run it

You need Flutter 3.50 or newer and an Android phone or emulator.

```bash
git clone https://github.com/saqibbedar/mad.git
cd mad/term-project
flutter pub get
flutter run
```

If `lib/firebase_options.dart` is missing, run `flutterfire configure` to create it.

To contribute, read [CONTRIBUTING.md](./CONTRIBUTING.md). `just prepush` runs every check.

## Documents

- [Project report](./REPORT.md): design, architecture, [data map](./REPORT.md#5-data), events, testing and status
- [Requirements (SRS)](./docs/software_requirements_specification_crop_and_weather_advisor.md)
- [Wireframes](./docs/Crop_and_Weather_Advisor_Wireframes.pdf)

## Team

Saqib Bedar, Muqadas Sabir, Fatima Anam
