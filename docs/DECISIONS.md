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
