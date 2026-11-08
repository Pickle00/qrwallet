# QR Wallet: Flutter App Project Idea

Nov 3, 2026 · @Bikal Rumba (updated Nov 7, 2026)

## Overview

QR Wallet is an offline mobile app (built with Flutter, Android first) that keeps all your payment QRs and share-links in one place and shows any of them full-screen in one tap.

Today, people in Nepal juggle eSewa, Khalti, Fonepay and bank QRs, and dig through their gallery while someone waits at the counter. The app solves this by storing each code once, showing it cleanly on screen, and putting your favorites on a home-screen widget.

The app is deliberately simple. It does not try to understand or support every payment system. It saves what the user gives it, lets the user name it and pick an icon, and shows it fast. Beyond payments, the same screen holds social profile QRs (Instagram, TikTok, WhatsApp, LinkedIn), so the app becomes "all my QR codes, one tap away".

## Target users and use cases

The first users are everyday smartphone owners in Nepal who receive money through several wallets and bank apps.

| User | Typical need |
| --- | --- |
| Shopkeepers and small sellers | Show the right receive QR (Fonepay, eSewa, Khalti, bank) fast, without searching |
| Freelancers | Share PayPal.me, Wise or Payoneer links with foreign clients |
| Travellers | Pull up a local QR for the country they are in |
| Creators and students | Show Instagram, TikTok or WhatsApp QRs when meeting someone |

## Core features

Every saved item is a single kind of entry, so no service needs special handling.

**Entry:** a name, an icon, and a payload (the text decoded from a QR, a pasted link, or typed details).

**Ways to add an entry:**
- Scan with the camera
- Import a QR image from the gallery
- Paste a link
- Type text details (for example a PayPal email or an account number)

**What the app shows:** a QR regenerated from the saved payload, so it stays crisp at any size. Link and text entries also get copy and share buttons.

**Shared across all entries:**
- Rename, reorder, and group into Pay, Social and Other tabs
- Pin favorites so they appear first and drive the widget
- Search for when the list grows
- Local backup and restore (export to a file)

## Icons

The user picks an icon when saving an entry. There is no auto-detection.

- A bundled set of SVG icons lives in `assets/icons/` and is rendered with `flutter_svg`.
- The database stores only an icon key (for example `"esewa"`), not the image.
- The add/edit screen has a small icon picker grid.
- A few generic fallbacks are included (wallet, bank, person, link, QR) for anything without its own icon.
- Brand logos are used only as a label for the user's own saved codes. Before publishing, check each logo's usage terms, or fall back to neutral icons with text labels.

## Quick access

Speed is the whole product: a pinned QR should be on screen within one or two taps from anywhere.

- **Home-screen widget** (native Android widget fed by the Flutter app). Two layouts, chosen by widget size:
  - **Small:** one large QR with previous/next buttons to cycle through pinned favorites. This is the most scannable layout and the simplest to build.
  - **Tall:** a vertically scrollable list of pinned favorites. Tapping an item opens it full-screen in the app.
- **Long-press app shortcuts** for the top pinned entries
- **Quick-settings tile** for one-swipe access from the notification shade (Android only; needs a small native Kotlin piece)
- **Auto max brightness and screen-on** while a QR is displayed, restored on exit
- **Optional biometric lock** on the app or on selected entries, since a payment QR identifies your account even though it grants no access to it

**Widget notes.** Widgets are drawn by the home screen, not by Flutter, so they support vertical scrolling and button taps but not a horizontal swipe carousel. The widget is written in Kotlin. Flutter saves the pinned entries to shared storage, and Kotlin generates small QR bitmaps (about 300 px) from the saved payloads, so the widget keeps working when the app is not running. A QR in a widget can be too small to scan reliably, so tapping it should always open the full-screen view.

## Screens and user flow

The app has three screens, and the main flow is two taps from the home list to a full-screen code.

1. **Home list.** Tabs for Pay, Social and Other; pinned entries at the top; search; an add button.
2. **Add / edit.** Choose Scan, Import from gallery, Paste link or Type details. The user enters a name, picks an icon and a tab, then saves.
3. **Full-screen display.** A large, high-contrast QR with the entry name, brightness boosted and screen kept on, plus copy and share actions for link and text entries.

From outside the app, the widget, shortcut or quick-settings tile skips the home list and opens screen 3 directly.

## Tech stack and data model

The app is fully offline with no backend, which keeps it simple to build and ship as a solo project.

| Layer | Choice |
| --- | --- |
| Framework and UI | Flutter (Dart), Material 3 |
| State management | Riverpod |
| Local storage | Drift (SQLite) |
| Scanning and gallery import | mobile\_scanner, with image\_picker for gallery images |
| QR generation | qr\_flutter (in the app), ZXing (in the Android widget) |
| Icons | flutter\_svg |
| Brightness and screen-on | screen\_brightness, wakelock\_plus |
| App shortcuts | quick\_actions |
| Home-screen widget | home\_widget (Flutter feeds the data; the widget itself is native Android) |
| Share-sheet import | share\_handler or receive\_sharing\_intent |
| Biometric lock | local\_auth |

**Native pieces.** The home-screen widget and the quick-settings tile need a little native Android code (Kotlin) that talks to the Flutter app; everything else is pure Dart. Flutter also leaves the door open to an iOS version later, where the widget would use WidgetKit and the tile has no equivalent.

Package names are suggestions; check pub.dev for current maintenance and Android version support before committing.

**Entry record:** id, name, icon key, raw payload, group (Pay / Social / Other), pinned flag, sort order, created time.

Storing the decoded payload, not an image, keeps the QR crisp at any size and makes backup a simple text export.

## Limitations, risks and competition

The biggest risk is not the build but standing out: Google Wallet and Samsung Wallet can already hold generic QRs, so the app only wins if it is faster and simpler, with local Nepali payment apps in mind.

| Risk | Mitigation |
| --- | --- |
| Competes with built-in wallets and gallery shortcuts | Win on speed: widget, tile, auto-brightness |
| Dynamic or rotating QRs (for example Alipay, WeChat) stop working once saved | Add a short help note on the add screen that these cannot be saved |
| A payment QR identifies an account | Optional biometric lock and clear on-device-only storage |
| List clutter buries the payment QR | Pay tab by default, pinned favorites, search |
| Brand logo usage terms | Check terms before publishing, or use neutral icons |
| PayPal receiving is restricted for accounts registered in Nepal (checked November 2026; policy may change) | Treat PayPal as a plain link entry and do not promote it |

## MVP scope and roadmap

The MVP is the smallest version that already beats digging through the gallery: save, list, and show a QR full-screen with boosted brightness.

1. **MVP.** Scan or import a QR, paste a link, type text details; name and icon picker; grouped list with pinned favorites; full-screen display with auto-brightness; local storage.
2. **Quick access.** Home-screen widget (small and tall layouts), long-press shortcuts, quick-settings tile, biometric lock.
3. **Polish and sharing.** Backup and restore, share-sheet import, search.
4. **Launch.** Test with real Nepali wallet QRs, then publish on the Play Store.

Not planned for now: EMVCo parsing and checksum validation, auto-detection of scheme or country, and country-aware ordering. These can be added later if the simple version proves popular.

## Open questions and next steps

- [ ] Pick the app name and check that it is free on the Play Store
- [ ] Choose the starter icon set (which wallets, banks and social apps) and check logo usage terms
- [ ] Check that real Fonepay, NepalPay, eSewa and Khalti QRs scan and re-draw correctly
- [ ] Decide on a free-with-ads, one-time-purchase or free model
- [ ] Choose whether biometric lock is on by default
- [ ] Scaffold the MVP project (Flutter) once this scope is agreed
