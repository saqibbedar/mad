<div align="center">

# MAD: Mobile Application Development

**Tasks, labs, exam preparation and the term project for CS 442 Mobile Application Development (Fall 2026), built with Dart and Flutter.**

[![CI](https://github.com/saqibbedar/mad/actions/workflows/ci.yaml/badge.svg)](https://github.com/saqibbedar/mad/actions/workflows/ci.yaml)
[![Release](https://img.shields.io/github/v/release/saqibbedar/mad?label=release&color=2e7d32)](https://github.com/saqibbedar/mad/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/saqibbedar/mad/total?color=2e7d32)](https://github.com/saqibbedar/mad/releases)
[![License: MIT](https://img.shields.io/github/license/saqibbedar/mad?color=blue)](./LICENSE)

[![Flutter](https://img.shields.io/badge/Flutter-3.50-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.14-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore-DD2C00?logo=firebase&logoColor=white)](https://firebase.google.com)
[![Android](https://img.shields.io/badge/Android-7.0%2B-34A853?logo=android&logoColor=white)](https://github.com/saqibbedar/mad/releases/latest)

[![Last commit](https://img.shields.io/github/last-commit/saqibbedar/mad)](https://github.com/saqibbedar/mad/commits/main)
[![Top language](https://img.shields.io/github/languages/top/saqibbedar/mad)](https://github.com/saqibbedar/mad)
[![Repo size](https://img.shields.io/github/repo-size/saqibbedar/mad)](https://github.com/saqibbedar/mad)
[![Stars](https://img.shields.io/github/stars/saqibbedar/mad?style=social)](https://github.com/saqibbedar/mad/stargazers)

</div>

## Term project: Crop Advisor

> [!NOTE]
> **Crop Advisor has moved to its own repository: [saqibbedar/crop-advisor](https://github.com/saqibbedar/crop-advisor).** New versions are developed and released there. The `term-project` folder and the [v1.0.0 release](https://github.com/saqibbedar/mad/releases/tag/v1.0.0) stay here as the course submission.

<table>
<tr>
<td width="290" align="center">
<a href="./term-project"><img src="./term-project/docs/screenshots/demo.gif" alt="Crop Advisor demo: today's weather, the weekly forecast and adding a wheat crop" width="260"></a>
</td>
<td>

<a href="./term-project"><img src="./term-project/assets/logo.png" alt="Crop Advisor logo" width="72" align="right"></a>

### [Crop Advisor](./term-project)

**What to do in the field today, in plain Urdu, even without internet.**

An Android app for small-scale farmers in Pakistan. It turns the weather into short advice, follows each crop from sowing to harvest and keeps a photo log of field problems, all on the phone itself.

- Today's weather with advice, and a 7-day forecast
- Crop calendar with growth stages and reminders
- Photo log of field problems, with the weather of that day
- Farm by GPS or from 353 places in all of Pakistan
- Works offline, with Google backup to the cloud
- Urdu, right-to-left interface with large icons

**Built with** Flutter, Riverpod, SQLite (Drift), Firebase and Open-Meteo, in Clean Architecture. 167 tests, CI on every pull request and a signed release.

**Team:** Saqib Bedar, Fatima Anam, Muqadas Sabir

[**Open the project →**](./term-project) · [Download the APK](https://github.com/saqibbedar/mad/releases/latest) · [Report](./term-project/REPORT.md) · [Presentation](./term-project/docs/presentation)

</td>
</tr>
</table>

<p align="center">
  <a href="./term-project#screenshots"><img src="./term-project/docs/screenshots/home.png" alt="Home screen with weather and advice" width="160"></a>
  <a href="./term-project#screenshots"><img src="./term-project/docs/screenshots/forecast.png" alt="Seven day forecast" width="160"></a>
  <a href="./term-project#screenshots"><img src="./term-project/docs/screenshots/crop_detail.png" alt="Details of a wheat crop" width="160"></a>
  <a href="./term-project#screenshots"><img src="./term-project/docs/screenshots/problem_log.png" alt="List of logged problems" width="160"></a>
  <a href="./term-project#screenshots"><img src="./term-project/docs/screenshots/places.png" alt="List of places with a GPS button" width="160"></a>
</p>

## Repository structure

| Folder | What it holds | Link |
| --- | --- | --- |
| `term-project` | Crop Advisor, the term project: app, tests, docs and presentation | [view](./term-project) |
| `tasks` | Weekly Dart tasks with their reports | [view](./tasks) |
| `flutter-lab` | Weekly Flutter labs: widgets, state management and REST | [view](./flutter-lab) |
| `exam-prep` | Midterm practice by topic, with slides, past papers and snippets | [view](./exam-prep) |
| `.github` | CI and release workflows, pull request template | [view](./.github) |
| `.gists` | Short notes on Flutter, Firebase and device commands | [view](./.gists) |

```text
mad/
├── term-project/              Crop Advisor (Flutter app)
│   ├── lib/
│   │   ├── app/               router, theme, dependency setup
│   │   ├── domain/            entities, use cases, repository contracts
│   │   ├── data/              SQLite (Drift), Firestore, Open-Meteo, GPS
│   │   └── presentation/      screens, widgets, Riverpod providers
│   ├── test/                  unit and widget tests
│   ├── integration_test/      whole-app test on a phone
│   ├── docs/                  SRS, wireframes, screenshots, presentation
│   ├── README.md              install and run
│   └── REPORT.md              design, testing and decisions
├── tasks/                     weekly Dart tasks
│   ├── 1-task-11-09-26/ … 5-task-12-10-26/
│   └── secondary/
├── flutter-lab/               weekly Flutter labs
│   └── 1-lab-19-10-26/ … 3-lab-10-11-26/
├── exam-prep/
│   ├── mid/                   practice by topic (OOP, async, lists, …)
│   └── resources/             slides, past papers, snippets
├── .github/
│   ├── workflows/             ci.yaml, release.yaml
│   └── release.toml           version of the next app release
├── .gists/                    command notes
└── LICENSE
```

## Getting started

```bash
git clone https://github.com/saqibbedar/mad.git && cd mad
```

To run the term project, follow [term-project/README.md](./term-project#run-from-source).

### Contributing

1. Fork this repository and clone your fork.
2. Add this repository as `upstream` and pull the latest `main`.
3. Create a feature branch, make your changes and push it to your fork.
4. Open a pull request to `main`. CI runs the checks, and the pull request is merged if it fits the code base.

For the term project, see [term-project/CONTRIBUTING.md](./term-project/CONTRIBUTING.md).

## License

All code and work is free under the [MIT License](./LICENSE).

### Course instructor

[**Dr. Muddassar Azam Sindhu**](https://cs.qau.edu.pk/profiles/muddassar.htm)
