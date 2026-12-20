# Contributing to Crop Advisor

Thank you for helping. Bug reports, fixes, better Urdu wording and new features are all welcome.

For a bug or an idea, [open an issue](https://github.com/saqibbedar/mad/issues). For a large change, open the issue first, so that we can agree on it before you spend time on it.

## Set up

You need:

- Flutter 3.50.0
- Java 21
- Python 3.11 or newer, for the check scripts
- [just](https://just.systems), which runs the project's commands
- An Android phone or emulator with Android 7.0 or newer

Fork the repository on GitHub, then:

```bash
git clone https://github.com/<your-name>/mad.git
cd mad/term-project
just setup
just run
```

The app starts as a guest, so you can use every screen without an account. Linking a Google account works only in builds signed with a key that the project knows, so it fails in your own build. The tests cover it without a real account.

## Make a change

1. Create a branch, for example `git switch -c fix/forecast-date`.
2. Make the change, and add a test for new behaviour.
3. Run `just cq` while you work. It takes a few seconds.
4. Run `just prepush` before you push. It runs the same checks as GitHub.
5. Open a pull request to `main` and fill in the template.

| Command | What it does |
| :--- | :--- |
| `just cq` | Checks format, analyzer warnings, leaked secrets and the version |
| `just fix` | Repairs the format and simple warnings |
| `just test` | Runs all tests. At least 60% of the lines must be covered |
| `just build` | Builds the Android app |
| `just gen` | Generates the Drift and Freezed code again |
| `just prepush` | Runs all the checks, and confirms that generated code is up to date |

Run `just` to see the full list.

## Rules for the code

- **Offline first.** Screens read from and write to the database on the phone. They never wait for the network.
- **Layers.** `lib/domain` is plain Dart. Screens never call Drift, HTTP or Firebase directly. See [Architecture](./REPORT.md#4-architecture).
- **Database.** After changing a table in `lib/data/local/tables.dart`, raise `schemaVersion`, add a migration and a test for it, then run `just gen`. If the field is also stored in the cloud, add it to `firestore.rules`.
- **Text.** The interface is in short, simple Urdu, from right to left. Check your screen at a large text size.
- **Safety.** Never add pesticide names, brands, doses or mixing ratios. Wrong advice can harm people and crops.
- **Secrets.** Never commit keys, keystores or passwords.

## Review

A pull request can be merged when the `CI passed` check is green and a maintainer has approved it. If a check fails, push the fix to the same branch and fill in "Resubmission note" in the pull request.

Please leave the version number alone. Maintainers change it when they publish a release.
