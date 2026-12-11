# Bookbloom

A cozy reading tracker made with Flutter: books on illustrated shelves, a focus
timer that grows plants into a garden, and a simple friends feed.
University project for Mobile Development. Full spec: [CLAUDE.md](CLAUDE.md).

> The name is a placeholder; change `kAppName` in `lib/core/constants.dart`.

## Status

- [x] Phase 0: project, theme, 5 tabs, responsive navigation, English + Portuguese
- [x] Phase 1 to 3: sign-in, data layer, shelves and books
- [ ] Phase 4 to 8: see `CLAUDE.md` §15

## Live app

https://elinevieira2003.github.io/Bookbloom/ (published automatically by GitHub Actions on every push to `main`).

## Run it

```sh
flutter pub get
flutter run -d chrome --web-port 5000
```

- **Always use port 5000.** Our Google Books key (in
  `lib/features/books/book_search_api.dart`) only accepts
  `http://localhost:5000` and the GitHub Pages site. On another port, book
  search falls back to Open Library only.
- VS Code: use the **Bookbloom (Chrome)** launch configuration, which already
  sets the port.

Checks: `flutter analyze`, `flutter test`, `flutter build web`.

## Team

TODO: names (see `kGroupMembers` in `lib/core/constants.dart`).

The app is in 23 languages (pick one with the flag button on the sign-in page or in Settings). English and Portuguese texts are reviewed by the team; the other 21 languages are machine translated, so they may sound a bit stiff in places. Fixes are welcome: edit `lib/l10n/app_<code>.arb` and run `flutter gen-l10n`.
