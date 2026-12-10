# Bookbloom

A cozy reading tracker made with Flutter: books on illustrated shelves, a focus
timer that grows plants into a garden, and a simple friends feed.
University project for Mobile Development. Full spec: [CLAUDE.md](CLAUDE.md).

> The name is a placeholder; change `kAppName` in `lib/core/constants.dart`.

## Status

- [x] Phase 0: project, theme, 5 tabs, responsive navigation, English + Portuguese
- [x] Phase 1 to 3: sign-in, data layer, shelves and books
- [ ] Phase 4 to 8: see `CLAUDE.md` §15

## Run it

```sh
flutter pub get
flutter run -d chrome --web-port 5000 --dart-define=BOOKS_API_KEY=<our Google Books key>
```

- **Always use port 5000.** The Google Books key only accepts
  `http://localhost:5000` and the GitHub Pages site. On another port, book
  search falls back to Open Library only.
- The key is not in the repository. Ask the team for it. Without it, search
  still works, but Google's shared free quota often runs out.
- VS Code: set an environment variable `BOOKS_API_KEY` with the key, then use
  the **Bookbloom (Chrome)** launch configuration. It already passes the port
  and the key.

Checks: `flutter analyze`, `flutter test`, `flutter build web`.

## Team

TODO: names (see `kGroupMembers` in `lib/core/constants.dart`).

English and Portuguese texts are reviewed by the team; other languages will be machine translated.
