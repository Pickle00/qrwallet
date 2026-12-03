# QR Wallet

An offline Flutter app (Android first) that keeps all your payment QRs and share links in one place and shows any of them full-screen in one tap.

People juggle eSewa, Khalti, Fonepay and bank QRs, then dig through the gallery while someone waits at the counter. QR Wallet stores each code once, shows it cleanly, and puts your favorites on the home screen. The same screen also holds social profile QRs (Instagram, TikTok, WhatsApp, LinkedIn).

There is no backend and no account. Everything stays on the device.

## Screenshots

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/home.png" width="200" alt="Home screen with pinned and saved entries"><br><sub>Home</sub></td>
    <td align="center"><img src="docs/screenshots/add-method.png" width="200" alt="Sheet with the ways to add a QR"><br><sub>Add a QR</sub></td>
    <td align="center"><img src="docs/screenshots/save-qr.png" width="200" alt="Save QR form"><br><sub>Save QR</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/display-qr.png" width="200" alt="QR card shown over the home screen"><br><sub>Full-screen QR</sub></td>
    <td align="center"><img src="docs/screenshots/display-link.png" width="200" alt="Link entry shown as a card"><br><sub>Link entry</sub></td>
    <td align="center"><img src="docs/screenshots/settings.png" width="200" alt="Settings screen"><br><sub>Settings</sub></td>
  </tr>
</table>

## Features

- **Add an entry** by scanning with the camera, importing a QR image from the gallery, pasting a link, or typing text details.
- **Full-screen display** with a QR regenerated from the saved payload, so it stays crisp at any size. Link and text entries also get copy and share actions.
- **Organize** entries into Pay, Social and Other tabs. Pin favorites, search, rename and reorder.
- **Quick access** from outside the app:
  - Home-screen widgets: square, wide, large, list and cycling layouts.
  - Long-press app icon shortcuts for the first pinned entries, plus "Add new QR".
- **Screen handling** while a QR is shown: optional max brightness and keep-screen-on, both restored on exit.
- **Privacy**
  - Saved payloads are encrypted (AES-256-GCM) with a key held in Android secure storage.
  - Optional biometric lock for the app and for individual entries.
  - Protected entries never reach widgets or shortcuts.
- **Backup and restore** to a local file.
- **Themes:** light, dark, or follow the system.

## Tech stack

| Area | Choice |
| --- | --- |
| Framework | Flutter (Dart `^3.11.4`), Material 3 |
| State management | `bloc` / `flutter_bloc` with `freezed` |
| Local storage | Drift (SQLite) |
| Dependency injection | `get_it` |
| Routing | `go_router` |
| Scanning and import | `mobile_scanner`, `image_picker`, `file_picker` |
| QR generation | `qr_flutter` in the app; the Android widgets draw their own QR in Kotlin |
| Security | `cryptography`, `flutter_secure_storage`, `local_auth` |
| Display | `screen_brightness`, `wakelock_plus` |
| Sharing | `share_plus` |

The widgets and shortcuts are native Android code (Kotlin) under `android/app/src/main/kotlin/com/callmepickle/qrwallet/`. Flutter keeps them in sync with the saved entries through a method channel.

## Project structure

```
lib/
  blocs/          one BLoC per feature (state, events, Freezed)
  core/
    database/     Drift database, tables, DAOs, migrations
    di/           get_it setup (injection.dart)
    errors/       typed exceptions and ErrorHandler
    router/       go_router config and AppRoutes
    services/     app-wide logic (encryption, biometrics, quick-access sync, ...)
    theme/        design tokens: colors, typography, spacing, radii, motion
    utils/        presentation helpers
  models/         pure data shapes
  repositories/   the only layer that talks to the database
  screens/        one folder per screen, each with a widgets/ subfolder
  widgets/        shared widgets
docs/             product notes
```

Repositories are called only from BLoCs and services, never from screens. Visual values come from `core/theme/` tokens rather than being hardcoded in widgets.

## Getting started

Requirements: Flutter with Dart `^3.11.4` and an Android device or emulator.

```
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Run the build_runner step again after changing any Freezed model, event, state or Drift table. The generated `*.freezed.dart` and `*.g.dart` files should not be edited by hand.

Check the code with:

```
dart analyze
```

## Notes

- A QR in a widget can be too small to scan reliably, so tapping it opens the full-screen view.
- The original product idea is in `docs/QR Wallet Flutter App Project Idea.md`. It lists Riverpod as the state manager, but the app uses BLoC.
