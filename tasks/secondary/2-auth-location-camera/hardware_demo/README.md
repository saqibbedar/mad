# hardware_demo (Chrome / Web)

Flutter hardware demos (Camera & Gallery, GPS Location, Biometrics, and Campus Check-in) configured and verified for **Google Chrome** only. Mobile-specific setup (Android/iOS manifests, Kotlin `FlutterFragmentActivity`, `Info.plist`, and product flavors) is intentionally omitted.

## Packages Installed

Added via `flutter pub add`:

- `image_picker` (`^1.2.4`) — Camera and gallery selection (opens Chrome's file chooser on web; renders images from bytes using `Image.memory` instead of `dart:io` `Image.file`).
- `geolocator` (`^14.1.2`) — GPS position, distance calculation, and live position stream using the browser Geolocation API.
- `local_auth` (`^3.0.2`) — Biometric / screen lock check (unsupported in browsers; handled gracefully in the demos).

## Project Structure

- `lib/main.dart` — Launcher screen (`HardwareDemoApp` / `DemoLauncherScreen`) that lets you open all 4 demos from one Chrome tab.
- `lib/camera_main.dart` — Demo 1: Camera and gallery picker (`PhotoScreen`).
- `lib/location_main.dart` — Demo 2: GPS position, spot marking, distance check, and live stream (`LocationScreen`).
- `lib/biometric_main.dart` — Demo 3: Biometric / device lock check (`LockScreen`).
- `lib/checkin_main.dart` — Demo 4: Combined Campus Check-in flow (`CheckInScreen`).
- `test/widget_test.dart` — Widget smoke test verifying the launcher lists all four demos.

## Running in Chrome

Run the unified launcher (all 4 demos in one app):

```bash
flutter run -d chrome
```

Or run any individual demo directly using `-t`:

```bash
flutter run -d chrome -t lib/camera_main.dart
flutter run -d chrome -t lib/location_main.dart
flutter run -d chrome -t lib/biometric_main.dart
flutter run -d chrome -t lib/checkin_main.dart
```

## Expected Behavior in Chrome

| Demo | File | Behavior in Chrome |
| --- | --- | --- |
| **1. Camera & Gallery** | `lib/camera_main.dart` | Both **Camera** and **Gallery** buttons open Chrome's file chooser. Cancelling shows `You cancelled` (expected). Images are loaded via `readAsBytes()` and `Image.memory(...)` since `dart:io` `File` is unavailable on web. |
| **2. GPS Location** | `lib/location_main.dart` | Chrome prompts for location permission on `localhost`. Click **Allow** when prompted. If blocked, click the location/site-settings icon in Chrome's address bar, set Location to **Allow**, and reload. |
| **3. Biometric Lock** | `lib/biometric_main.dart` | Browsers do not expose native biometrics via `local_auth`. Tapping **What can it do?** or **Unlock** reports `Not available here: MissingPluginException(...)`, which is expected in Chrome. |
| **4. Campus Check-in** | `lib/checkin_main.dart` | Step 1 (identity/biometrics) catches `MissingPluginException` and logs `1. Identity skipped`, then proceeds to Step 2 (GPS location) and Step 3 (file chooser for selfie). |

## Verification Commands

```bash
flutter analyze
flutter test
flutter build web
```

## Chrome Troubleshooting

- **GPS shows no position or permission error**: Chrome requires `localhost` (which `flutter run -d chrome` uses) and explicit location permission. Check the address bar permissions icon, allow Location, and reload.
- **Image fails to display on web**: Ensure `Image.memory(bytes)` is used instead of `Image.file(...)`, as `dart:io` is not supported in browsers.
- **Biometrics throws `MissingPluginException`**: Expected on Chrome/web; `local_auth` only supports Android, iOS, and Windows (Windows Hello).
