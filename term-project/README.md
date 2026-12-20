# Crop and Weather Advisor

An offline-first mobile app that helps small-scale farmers decide what to do in the field today, in plain Urdu with large icons.

## Why

Farmers in rural areas often have weak mobile data and little time to read long text. Most weather apps show numbers and need a connection. This app turns the weather into short advice, follows each crop from sowing to harvest, and keeps a photo log of field problems, all on the phone itself.

## Features

- **Today's weather and advice:** for example, "rain is likely today, delay irrigation".
- **7-day forecast** with large pictograms.
- **Crop calendar:** pick a crop and a sowing date; the app works out the stage, lists the upcoming tasks and reminds you on the day.
- **Problem log:** record a field problem by photo and category, with the weather of that day.
- **Urdu, right-to-left interface.**
- **Works offline:** every screen reads from a database on the phone.

The app never recommends chemicals, brands or doses. It refers farmers to their local agriculture officer.

> **In development.** Everything that runs on the phone works today: weather with an offline copy, GPS, crop calendar with reminders, and the photo log. Sign-in and cloud backup are being added. See the [status table](./REPORT.md#1-status).

## Built with

Flutter, Riverpod, GoRouter, Drift (SQLite), Freezed and get_it. Weather data by [Open-Meteo](https://open-meteo.com/). Firebase is next.

## Run it

You need Flutter 3.50 or newer and an Android phone or emulator.

```bash
git clone https://github.com/saqibbedar/mad.git
cd mad/term-project
flutter pub get
flutter run
```

Run the tests with `flutter test`.

## Documents

- [Project report](./REPORT.md): design, architecture, [data map](./REPORT.md#5-data), events, testing and status
- [Requirements (SRS)](./docs/software_requirements_specification_crop_and_weather_advisor.md)
- [Wireframes](./docs/Crop_and_Weather_Advisor_Wireframes.pdf)

## Team

Saqib Bedar, Muqadas Sabir, Fatima Anam
