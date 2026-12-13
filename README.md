# Bookbloom

A cozy reading tracker made with Flutter. Your books stand as illustrated
spines on three shelves, a focus timer grows a little plant while you read, and
you can follow friends to see what they are reading.

University project for the Mobile Development course (Computer Science).
Made by **Camila Martins** and **Eline Vieira**.

**Live app:** https://bookbloom.vercel.app (placeholder until the final Vercel URL is confirmed)

| Shelves | Focus | Friends |
|---|---|---|
| ![Shelves on a phone](docs/screenshots/tour/2-shelves-phone.png) | ![Focus timer on a phone](docs/screenshots/phase4/focus-running-phone.png) | ![Friends feed on a phone](docs/screenshots/phase5/friends-feed-phone.png) |

![Shelves on a desktop](docs/screenshots/phase3/2-shelves-desktop.png)

## Features

- **Sign in your way**: email and password, Google, or "Continue without
  account" (a guest account in the cloud). Signing in and creating an account
  use the same screen. A guest who creates an account later keeps their books.
- **Shelves**: *Reading*, *Want to read* and *Read*, with hand-drawn book
  spines generated from each title. Drag books to reorder them.
- **Add a book in 3 taps**: search Google Books (Open Library as a fallback) by
  title, author or ISBN, filter Português / English, or add one by hand.
- **Book page**: status, half-star rating, favorite heart, page progress, focus
  sessions, delete with Undo.
- **Focus and garden**: pick a book and a plant (flower 15 min, bush 30 min,
  tree 60 min), read, and the plant grows through 5 stages. It survives a page
  reload. Every session plants something in your garden.
- **Profile**: 4 favorite books you pick, the 4 books you finished last, and
  small stats.
- **Friends**: find people by @username, follow them, see their activity feed
  and who follows you. Only the @username is public.
- **Settings**: light / dark / system theme, 4 app colors, 4 fonts, text size
  85%–140%, language, focus options.
- **23 languages** with flag picker on the sign-in page and in Settings,
  including right-to-left Arabic, Urdu and Western Panjabi.
- **Help everywhere**: the **?** button opens help for the current screen,
  plus 3 intro pages and a guided tour after the first sign-in.
- **Works on any screen**: bottom bar on phones, side rail on tablets and
  desktops, down to 320 px wide and 140% text.

## Course requirements

Every requirement is mapped to the code in
[docs/REQUIREMENTS_CHECKLIST.md](docs/REQUIREMENTS_CHECKLIST.md). Design
choices are explained in [docs/DECISIONS.md](docs/DECISIONS.md).

## Tech

Flutter (Material 3) for web and Android · Firebase Authentication · Cloud
Firestore (screens read data with `FutureBuilder`) · Riverpod · go_router ·
`flutter_localizations` + `intl` with ARB files · Google Books and Open
Library APIs · GitHub Actions (checks) + Vercel (hosting).

```
lib/
  core/        constants, router, theme, shared widgets, l10n helpers
  features/    auth, books, shelves, focus, profile, friends, settings, help
  l10n/        app_<code>.arb for all 23 languages (app_en.arb is the template)
test/          widget and unit tests
docs/          decisions, requirements checklist, screenshots, design references
```

## Run it

You need Flutter stable and Chrome.

```sh
flutter pub get
flutter run -d chrome --web-port 5000
```

- **Always use port 5000.** The Google Books key (in
  `lib/features/books/book_search_api.dart`) only accepts
  `http://localhost:5000` and the published site. On another port, book
  search uses Open Library only.
- Google sign-in doesn't open inside the Chrome window that `flutter run`
  starts. To test it, run `flutter run -d web-server --web-port 5000` and open
  http://localhost:5000 in your normal Chrome.
- VS Code: use the **Bookbloom (Chrome)** launch configuration, which already
  sets the port.

Checks (the same ones GitHub runs):

```sh
flutter analyze
flutter test
flutter build web
```

If Firebase can't start (for example, no `lib/firebase_options.dart`), the app
runs in **demo mode**: everything works, but data is kept only in memory.

## Firebase

The app uses the Firebase project `bookbloom-bfcb9`. Its web config in
`lib/firebase_options.dart` is public by design. Firebase needs:

- Sign-in methods **Email/Password**, **Google** and **Anonymous** turned on.
- The Vercel domain (e.g. `bookbloom.vercel.app`) in **Authentication →
  Settings → Authorized domains**.
- The rules in [`firestore.rules`](firestore.rules) and the indexes in
  [`firestore.indexes.json`](firestore.indexes.json). Publish them with
  `firebase deploy --only firestore`, or paste the rules in the console
  (Firestore → Rules → Publish).

Step-by-step instructions for everything that must be done by hand are in
[docs/MANUAL_STEPS.md](docs/MANUAL_STEPS.md).

## Deploy

The web app is hosted on **Vercel**, connected to this GitHub repository:

- Every push to `main` (each merged pull request) is a **production deploy**
  to https://bookbloom.vercel.app.
- Every pull request gets a **preview deploy** with its own URL, posted by
  Vercel on the pull request.

Vercel's build image has no Flutter, so [`vercel.json`](vercel.json) makes the
build download it: the install step clones Flutter stable into `.flutter-sdk/`
(ignored by git and by `flutter analyze`), and the build step runs
`flutter pub get`, `flutter gen-l10n` and
`flutter build web --release --base-href /`. Vercel serves `build/web` and
sends every path to `index.html`, so deep links and refreshes work. An optional
`BOOKS_API_KEY` environment variable in Vercel overrides the Google Books key
in the code; leave it unset to use the team key.

The **Checks** workflow (`.github/workflows/checks.yml`) still runs on every
pull request: analyze, tests and a web build, so problems show up before the
merge. Vercel doesn't run the tests, it only builds.

### Vercel setup

Done once, by hand:

1. On https://vercel.com, **Add New → Project**, import
   `elinevieira2003/Bookbloom`, choose **Framework Preset: Other** and leave
   the build settings empty (they come from `vercel.json`). Click **Deploy**.
   The first build takes a few minutes because it downloads Flutter.
2. Firebase console → **Authentication → Settings → Authorized domains** →
   add the Vercel domain (e.g. `bookbloom.vercel.app`). Without it Google
   sign-in closes without signing in.
3. Google Cloud console → **APIs & Services → Credentials** → the Books API
   key → **Website restrictions** → add `https://bookbloom.vercel.app/*`
   (the real domain). Without it book search falls back to Open Library.
4. GitHub → repository **Settings → Pages** → turn GitHub Pages off.
5. Replace the placeholder URL in this README with the final one.

## Languages

English and Portuguese texts are reviewed by the team; the other 21 languages
are machine translated, so they may sound a bit stiff in places. To fix one,
edit `lib/l10n/app_<code>.arb` and run `flutter gen-l10n`.

## Team

- Camila Martins
- Eline Vieira

The names live in `kGroupMembers` (`lib/core/constants.dart`) and appear on
the sign-in page and in Settings → About.
