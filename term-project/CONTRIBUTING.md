# Contributing to Crop Advisor

## Set up

You need Flutter 3.50.0, Java 21, Python 3.11 or newer, and [just](https://just.systems).

```bash
git clone https://github.com/saqibbedar/mad.git
cd mad/term-project
just setup
just run
```

Run `just` to see every command. Java 17 is enough for `just run`, but Android's release check crashes with it.

Google sign-in works only when your computer's debug key is registered in the Firebase project. Send the SHA-1 and SHA-256 from this command to the owner. The rest of the app works without it.

```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android
```

## Make a change

1. Create a branch: `git switch -c feat/short-name`. Nobody pushes to `main` directly.
2. Make the change, with a test for new behaviour.
3. Run `just cq` often. It takes a few seconds.
4. Run `just prepush` before you push. It runs everything that GitHub runs.
5. Push the branch, open a pull request and fill in the template.

| Command | What it checks | Repair |
| :--- | :--- | :--- |
| `just cq` | Format, analyzer, secrets, version | `just fix` |
| `just test` | All tests, and at least 60% line coverage | |
| `just build` | The Android app builds | |
| `just prepush` | All of the above, and that generated code is up to date | `just gen` |

**When a check fails on GitHub,** the pull request cannot be merged. Fix it on the same branch, push again and fill in "Resubmission note" in the pull request. Pull requests that stay red without a note are closed, and can be opened again after the fix.

## Releases

This part is for the owner. A release is published when a new `version` in [`.github/release.toml`](../.github/release.toml) reaches `main`:

1. Create a branch and run `just bump 1.1.0`. It sets the version in `release.toml`, `pubspec.yaml` and the app, and raises the Android build number.
2. Write `heading`, `description` and `changes` in `release.toml`. Preview the page with `just release-plan`.
3. Open a pull request and merge it when it is green.

GitHub then runs the checks again, builds the signed app, creates the tag `v1.1.0` and publishes the page with the APK. Do not create `v` tags by hand: an existing tag means "already released", so nothing would be published. Other changes to `release.toml` do nothing.

| Version | When | Example |
| :--- | :--- | :--- |
| Last number | Only fixes | 1.0.0 to 1.0.1 |
| Middle number | New features | 1.0.1 to 1.1.0 |
| First number | A large change for users | 1.1.0 to 2.0.0 |

### Once, before the first release

1. Create the signing key, outside the repository. Use the same password if it asks for a key password.

   ```bash
   mkdir -p ~/keys
   keytool -genkeypair -v -keystore ~/keys/crop-advisor.jks -alias crop-advisor -keyalg RSA -keysize 2048 -validity 10000
   ```

   **Keep a copy of this file and its password in a safe place.** Phones accept updates only from the same key. If it is lost, users have to uninstall the app first.

2. On GitHub, open Settings > Secrets and variables > Actions and add three repository secrets:

   | Secret | Value |
   | :--- | :--- |
   | `KEYSTORE_BASE64` | Output of `base64 -w0 ~/keys/crop-advisor.jks` |
   | `KEYSTORE_PASSWORD` | The password you chose |
   | `KEY_ALIAS` | `crop-advisor` |

3. Add the key's SHA-1 and SHA-256 to the Android app in Firebase (Project settings > Your apps). Without them, Google sign-in fails in the released app.

   ```bash
   keytool -list -v -keystore ~/keys/crop-advisor.jks -alias crop-advisor
   ```

4. If `release.toml` reached `main` before the secrets existed, nothing was published. Open Actions > Release > Run workflow.

To build a signed app on your own computer, create `android/key.properties` and run `just release-build`. Git ignores this file.

```properties
storeFile=/home/you/keys/crop-advisor.jks
storePassword=your password
keyAlias=crop-advisor
keyPassword=your password
```

### Protect main

Open Settings > Rules > Rulesets > New branch ruleset:

- Enforcement: Active. Target: the default branch.
- Require a pull request before merging. Keep 0 approvals if you merge your own, because GitHub does not let you approve them.
- Require status checks to pass: `CI passed`. It can be chosen after the first pull request has run.
- Block force pushes.
