# Decisions

Small choices made where the spec was open. Newest last.

## Phase 0

- **App name is a placeholder.** `kAppName = 'Bookbloom'` in `lib/core/constants.dart`
  (the spec's working title is "Shelf & Sprout"). Also change it in `web/index.html`,
  `web/manifest.json` and `android/app/src/main/AndroidManifest.xml` if renamed.
- **Flutter 3.50 uses `package:material_ui`.** Material was moved out of the core
  framework into the `material_ui` package, so the code imports
  `package:material_ui/material_ui.dart` instead of `package:flutter/material.dart`.
  `flutter_localizations` is still listed (spec requirement) but the generated
  localizations use `material_ui`'s `GlobalMaterialLocalizations`.
- **ARB files live in `lib/l10n/`** (Flutter's default) and generated code in
  `lib/l10n/generated/` (committed, so the app builds without running `flutter gen-l10n`).
- **Help sections are route parameters**: `/help/shelves`, `/help/focus`, etc.
- **Account opens as a bottom sheet on phones, a dialog on wider screens.**
  It shows "Guest" until Phase 1 adds sign-in.
- **Settings in Phase 0** only has theme mode and language so the Riverpod
  `SettingsNotifier` (saved with `shared_preferences`) can be tried. Seed color
  and font are already in the notifier and theme; their controls come in Phase 6.
- **Language list** shows only languages that have an ARB file (en, pt for now).
  All 23 are described in `lib/core/l10n/supported_locales.dart`.
- **Device language**: if the device language has no translation yet, English is used.

## App colors

- **Four color themes in Settings → Appearance → App colors**: Brown (the
  original look, default), Wine `#720404`, Petrol blue `#203F44` and Rust
  `#B35227`, in that order. Saved with `shared_preferences` (`settings.seed`).
- **The new colors are used exactly** as the light-mode primary; dark mode uses
  lighter tints of them so text stays readable.
- **No "device color" option.** Android's dynamic color would replace the brown,
  so the earlier `device` preset was removed and Brown is always the default.
  The `dynamic_color` package is still listed but no longer used.

## Phase 1 (auth & login)

- **Demo mode until Firebase is set up.** `lib/firebase_options.dart` is a
  placeholder that `flutterfire configure` replaces. While it is the
  placeholder, the app runs with in-memory sign-in (`LocalAuthRepository`)
  and the login card says so. Google sign-in is not available in demo mode.
- **Routes:** `/` is a short splash while we find out who is signed in,
  `/login` is the sign-in/create form, `/welcome` is the "Choose your
  @username" step. Help stays reachable while signed out (`/help/account`).
- **Guests may open `/login`** (from Account → "Create account / Sign in")
  to upgrade. Creating an account or using Google links the guest account,
  so the uid and all books stay. Signing into an existing account with email
  cannot merge, so we sign in and say that guest books were not moved.
- **Username step only for real accounts**, once, when `users/{uid}` has no
  `username`. If the check fails (e.g. offline) the person is let in rather
  than blocked; they'll be asked again next time.
- **Username is reserved in a transaction** (`usernames/{name}` + `users/{uid}`).
  A starter `firestore.rules` covers just these two collections; Phase 2
  extends it.
- **Language picker shows only translated languages** (en, pt for now), as a
  searchable grid of SVG flags. It is the same picker on the login page and in
  Settings. The search also matches English names ("Portuguese").
- **Log out**: guests get a confirmation (their data can't be recovered);
  members log out directly.
