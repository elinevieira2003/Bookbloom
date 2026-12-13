# Decisions

Small choices made where the spec was open. Newest last.

## Phase 0

- **App name.** `kAppName = 'Bookbloom'` in `lib/core/constants.dart`
  (the spec's working title was "Shelf & Sprout"; the team confirmed Bookbloom in Phase 8). Also change it in `web/index.html`,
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

## Phase 2 (data layer)

- **Repositories talk to Firestore directly** (`BookRepository`,
  `SessionRepository`, `ProfileRepository`, `FollowRepository`,
  `ActivityRepository`), one-shot `.get()` reads only. Tests use
  `fake_cloud_firestore`. There is no in-memory copy for demo mode: data
  screens need the real Firebase project.
- **Spines use a stable FNV-1a hash** of the lowercased title (`String.hashCode`
  differs between platforms). The style is still stored with the book, so
  changing the algorithm later never changes existing spines. `leaf_vine` is
  stored with an underscore, as in the spec.
- **Spine width**: 100 pages → 28 px, 800+ pages → 56 px, unknown → 36 px.
- **Moving to Read** sets `currentPage` to the page count (100% progress).
  Moving back to Reading clears `finishedAt` but keeps `startedAt`.
- **Book search**: Google Books first; Open Library is used when Google fails
  *or* finds nothing. Only when both fail does the UI show an error. ISBNs
  (with or without dashes) are searched as `isbn:` on Google and `isbn=` on
  Open Library. Subtitles are appended to the title ("Dune: Deluxe").
- **"Find friends" search** uses a lowercase `searchName` field on
  `users/{uid}` (prefix search) plus an exact `@username` lookup. Only people
  with a username are listed.
- **Per-book session history is sorted in the app**, so it needs no extra
  Firestore index. Two composite indexes are needed and are in
  `firestore.indexes.json`: feed (`actorUid` + `createdAt`) and recently read
  (`status` + `finishedAt`).
- **Feed**: following ids are split into chunks of 30 (`whereIn` limit), each
  chunk returns its newest 50, then they're merged and cut to 50.
- **Activities**: focus sessions under 5 minutes are not posted; activity
  `createdAt` is a server timestamp (the rules check it).
- **Books of other people** are readable only if read, favorite, or in their
  top 4 (rules use a `get()` of the profile for the top 4).
- **`DataFutureBuilder`** is the one FutureBuilder helper: the future is made
  in `initState`, remade only when its refresh counter bumps or on Retry, and
  old data stays on screen while a refresh loads.

## Phase 3 (shelves & books)

- **Delete uses Undo, no confirmation dialog.** §8.3 mentions a
  confirmation, but §10.4 says reversible actions (including deleting a book)
  get Undo instead of "Are you sure?". Undo is simpler, so we went with it.
  Moving a book and unfavoriting also show Undo.
- **Search and Book details are full-screen pages** (`/search`,
  `/book/:id`) with a back arrow; "See all" (`/shelves/<status>`) stays inside
  the Shelves tab.
- **Add sheet**: bottom sheet on phones, dialog on wider screens. Tapping a
  star again clears the rating there. After adding, the app returns to the
  shelves, the spine drops onto its plank and a snackbar offers Undo.
- **Feed events** are posted by `BookActions` for real accounts only:
  started / finished / favorited / rated (one event per change). A feed
  failure never blocks the book change.
- **Spines** draw the title in the theme's serif font and repaint once web
  fonts finish loading. Width 28–56 px from page count; on phones a shelf
  scrolls sideways, on tablets/desktop it wraps onto more planks.
- **Details on desktop** use two columns (info left, sessions right).

## Google Books key

- The key is restricted in Google Cloud to the Books API and to `http://localhost:5000/*` and the published site (now the Vercel domain). Google doesn't accept a wildcard port, so local runs use `--web-port 5000` (see README).
- The team chose to keep the key in the code (`book_search_api.dart`), so nobody needs extra flags. It is a browser key that ships in the web app anyway, and the restrictions above protect it. `--dart-define=BOOKS_API_KEY=...` still overrides it.

## Settings follow the account

- Theme mode, color, font and language are saved on the device and in `users/{uid}.settings` (with `changedAt`). When someone signs in, the newest copy wins. This matters because `flutter run -d chrome` opens a fresh browser profile every time, so device storage starts empty.

## Phase 4: Focus and garden

- The timer counts **up** (reading time) and shows how many minutes are left until the plant is fully grown. People can keep reading after the plant is grown; the plant just stays full.
- Growth stage = `floor(elapsed / growTime × 4)`, so stage 4 (full) is reached exactly at 15/30/60 min. Pauses don't count.
- The running timer is stored in `shared_preferences` (`focus.running`: book, start page, plant, start time, pause info). After a reload the elapsed time is recalculated from the start time, so nothing is lost.
- If the Reading shelf is empty, the setup lists *Want to read* books with a "Start reading" button that moves the book to Reading (spec §8.4).
- After Finish the session is saved, the book's bookmark moves to the page entered, members get a "read for N min" feed event (≥ 5 min), and the Garden tab opens with the new plant popping in. If the page equals the book's page count, we ask "Mark as read?".
- Partial plants are shown as healthy smaller plants (never withered). Fully grown ones get a soft mustard halo and a star.
- "This week" in the garden starts on Monday.
- On phones the "Focus running" pill is an icon button (with tooltip) to keep the app bar from overflowing at 320 px; wider screens show icon + text.
- Debug builds show the Firebase start-up error under the demo-mode notice, so the team can see why Firebase didn't connect.

## Phase 5: Profile and friends

- **Hours focused on someone else's profile**: sessions are private (rules), so each profile keeps a public total `focusMinutes` on `users/{uid}`. It goes up with `FieldValue.increment` when a session finishes. Your own profile recalculates the exact total from your sessions and corrects the public copy, so sessions from before Phase 5 count too.
- **Read counts** ("read this year", "total read") come from the person's Read shelf, which friends may read under the rules. They are counted on the device, so no new Firestore index is needed.
- Public profiles live at `/u/:username` inside the Friends tab, so the navigation bar stays and Back returns to the feed. Your own @username opens your own profile.
- Favorites: an empty slot opens the picker directly, and "Edit" opens an editor where you drag **or** use ↑/↓ buttons (keyboard and screen readers), remove books, then Save. Tapping your own favorite or recent book opens it. Other people's books open nothing, because their book pages are private.
- Unfollow shows Undo instead of "Are you sure?" (§10.4). Following someone shows a short confirmation.
- Friend search: an exact `@username` match through `usernames/`, plus a name-prefix search on `searchName`. People without a username (guests) never appear. Search waits 500 ms after typing stops.
- The feed is one `DataFutureBuilder`. Pull-to-refresh bumps `friendsRefreshProvider`, and so do follow and unfollow. With no follows it says "Follow friends…" and focuses the search field. If you follow people but they haven't posted yet, it says so.
- Relative times are "just now", "5 min ago", "3 h ago", "yesterday", "4 days ago", then a date.
- Guests keep their own profile (stats and favorites) with a card that explains how to get a public profile. Friends shows only the explanation card with "Create account".
- Rules: `focusMinutes` must be an int ≥ 0. No new index is needed (the feed and recently-read indexes already exist).

## Reordering books on a shelf
- Each book stores `shelfOrder` (0 = first). Dragging saves the whole shelf's order in one batch, with an Undo snackbar.
- Books without a place yet (just added, or just moved from another shelf) stand first, newest first, so a new book is easy to find.
- Phones: long-press a spine, then drag (a plain drag would fight with the sideways scroll). Wide screens: a plain mouse drag.
- Accessible alternatives: screen readers get "Move left / Move right" actions on each spine, and "See all" lists have up/down arrow buttons plus long-press drag.
- No Firestore rule change was needed (the rules don't restrict extra fields).

## Settings sync per setting (fix)

- Each setting (theme mode, color, font, language) now has its own "changed at" time, on the device (`settings.at.<field>`) and on the account (`settings.changedAt.<field>`). On sign-in the newer choice wins **per setting**. Before, one time covered everything, so picking a language on the login page of a fresh browser made the device "newer" and replaced the theme saved on the account with defaults. Older single-time copies are still read.

## Only the @username is public; followers and new-follower notices
- Profiles, search results, follow lists and the feed show only the **@username**. Before, the public name came from the start of the email. New accounts store the username as `displayName`; older profiles are fixed the next time their owner opens Profile. Old feed items show the actor's @username too.
- Followers: following someone also writes `users/{them}/followers/{me}` (same batch), so each person can list who follows them. Only the owner reads that list. Follows made before this change get their follower document once per device when the follower opens Friends.
- "New followers": a card on Friends lists people who followed you since you last looked, with **Follow back** and **Got it**. Opening the Followers list also marks them as seen. "Last seen" is kept on the device (no extra field on the public profile).
- Rules: new `followers/{followerUid}` match (create/update only by that follower, only `followedAt` timestamp; delete by the follower or the owner).

## Add sheet: pick a shelf, then "Add"
- The three shelves in "Add to shelf" are now options (radio style) instead of buttons that save at once. Nothing is saved until **Add**, so a wrong tap is harmless.
- *Want to read* is picked already, so adding still takes 3 taps (Add book → result → Add), as §7.3 asks.

## Phase 6: Settings, help, onboarding, polish

- **Settings** now has font (each name shown in its own font), text size (85%–140% in 5% steps, with A−/A+ buttons and a live sample), Focus (default plant, sound and vibration), Help & about (replay tutorial, help, About with version and group members) and "Reset appearance to default" with Undo. The 4 app colors stay as approved (no "device color").
- **Text size multiplies the device's own size**, capped at 200% in total. While dragging the slider only the sample sentence changes; the whole app changes when the finger lifts, so the page doesn't jump under it.
- **Reset appearance** puts back theme mode, color, font and text size. Language and the Focus options are not "appearance", so they stay. Reset uses Undo instead of a confirmation (§10.4).
- All new settings sync with the account like the others (per-setting times). Text size, plant and the sound switch are stored as strings, like the rest.
- **Sound and vibration** fire when the plant becomes fully grown (the moment a reader may have missed), not when Finish is tapped (they are already looking then). On the web the sound is two soft notes made with the browser's Web Audio, so no audio files or new package; on Android it is the system alert sound plus a vibration. With the switch off there is only a light haptic.
- **Version** comes from `kAppVersion` in `constants.dart` (no `package_info_plus`, to avoid a new dependency). Keep it in step with `pubspec.yaml`.
- **Help**: one expandable card per topic (Shelves, Adding books, Focus & garden, Profile, Friends, Settings, Account) with 2–3 short Q&As. Each "?" opens its topic already expanded and scrolled into view. The small pictures reuse the app's own painters (spines, plants, avatars), so they always match.
- **Onboarding** shows once per device (`onboarding.done` in `shared_preferences`), before sign-in, because it explains the app to someone who hasn't decided to sign up yet. Skip and Get started both end it. Replay (Settings or Help) opens `/onboarding?replay=1` and returns to where the person was.
- **Tab changes fade through** (300 ms fade + tiny rise), off when reduce motion is on.
- **Empty and error states scroll** when space is short (320 px, 140% text, keyboard open) instead of overflowing. A new test found the search screen's empty state overflowing at 320 px / 140%.
- The "Choose your @username" step got the Help button too, so every screen has one.

## Phase 7: Translations

- **All 23 languages are in.** One ARB file per language in `lib/l10n/`, each with every key of `app_en.arb`. English and Portuguese are reviewed by the team; the other 21 are machine translated (said in the README). Proper names stay as they are: the search filter chips keep "Português" and "English", and the font names keep their own names.
- **Plurals follow each language.** Polish and Russian use `few`/`many`, Arabic uses one/two/few/many; languages without plural forms (Chinese, Japanese, Korean, Indonesian, Javanese, Vietnamese, Bengali) use one form.
- **Locale codes.** Mandarin is the `zh` file (Simplified Chinese text) and Western Panjabi is the `pa` file written in Shahmukhi (Arabic script). Settings already store only the language code, so `zh` and `pa` match the flags' `zh_Hans` and `pa_Arab`.
- **Fallbacks for Flutter's own strings** (`lib/core/l10n/fallback_localizations.dart`): Flutter has no built-in strings for Javanese, so system texts like "Cancel" and date names use **Indonesian**. Flutter's Panjabi is Gurmukhi script and left to right, so Western Panjabi uses **Urdu** for those texts, which also makes the whole layout right to left. Our own texts are fully translated in both.
- **Dates and numbers** use the same fallback (`intlLocaleOf(context)`), because `intl` has no Javanese data and would throw.
- **Fonts for other scripts.** The four app fonts are made for Latin letters (Atkinson Hyperlegible has no Cyrillic or Vietnamese), so the theme adds a Noto fallback for the current language: Noto Naskh Arabic (Arabic, Urdu, Panjabi), Noto Sans Bengali, Devanagari, Malayalam, Tamil, SC, JP, KR, and Noto Sans for Russian and Vietnamese. Only the current language's Noto font is downloaded.
- **Right to left.** Arabic, Urdu and Western Panjabi mirror the whole app (shelves start on the right, arrows flip). A book spine's title direction now follows the title itself, so an Arabic title reads correctly even when the app is in English.
- **Long words.** "See all" on a shelf may now wrap (it overflowed at 320 px / 140% in Polish and Tamil).
- **Tests.** `test/translations_test.dart` checks keys and placeholders in every file, the fallbacks, RTL, the language picker, and opens every main tab, Help and Account in each of the 23 languages on a 320 px phone at 140% text. Two older friends tests used "2 h ago", which becomes "yesterday" just after midnight and failed at night; they now use minutes.

## Guided tour (click by click)

- After the 3 intro pages, a **guided tour** points at the real screens: the screen dims, the widget of each step stays lit, and a bubble explains it with Back, Next and Skip (Esc also skips). 10 steps: Add book, the shelves, Help (?), Account, Focus plants, the garden, Friends (guests are told it needs an account), favorites on Profile, Appearance and "Replay tutorial" in Settings. The tour switches tabs by itself.
- **When:** once per account on each device (`tour.done.<uid>` in `shared_preferences`), right after the first sign-in (guest or account) once a main tab opens. Guests who later create an account keep their uid, so they don't see it twice. "Replay tutorial" (Settings or Help) shows the 3 pages and then the tour.
- **Built in the app, no package.** Widgets are marked with `TourAnchor(id: …)`; the tour finds the one that is on screen (tabs kept alive in the background are skipped), scrolls it into view and measures it. If a widget doesn't exist yet (e.g. no books on the Reading shelf, so no plant cards) the bubble waits in the middle of the screen, and the spotlight moves there once the widget appears.
- The bubble goes below the lit widget, or above it when there is more room, and stays on screen; buttons stack on narrow screens / large text. Taps outside the bubble are blocked so the tour can't be lost halfway. Reduce motion turns its animations off.
- Settings builds its whole list up front (`scrollCacheExtent`) so the tour can reach "Replay tutorial" at the bottom.
- Tests turn the automatic start off (`tourAutoStartProvider`) except in `test/tour_test.dart`.
- Strings are in all 23 languages; besides en and pt they are machine translations, like the rest.

## Phase 8: Deploy and docs

- **The deploy itself was already done** (PR 6): every push to `main` builds and publishes the site. Phase 8 adds `flutter analyze` to it, so a warning stops a deploy the same way a failing test does.
- **New "Checks" workflow on pull requests** runs analyze, tests and a release web build without publishing, so the team sees a problem before merging instead of after.
- **Flutter version in CI is "stable"**, not pinned, like the spec asks. If a future stable release breaks the build, pin `flutter-version` in both workflows.
- **No `BOOKS_API_KEY` secret.** The team chose to keep the Google Books key in the code (public repo), restricted to `localhost:5000` and the published site, so the build doesn't need a `--dart-define`.
- **Names filled in:** `kGroupMembers` = Camila Martins, Eline Vieira; the app name stays Bookbloom.
- **Manual steps live in `docs/MANUAL_STEPS.md`**, in Portuguese because it is for the team, with what is already done and step-by-step instructions for the rest (checking the deploy and rules, the two-account test, Android fingerprints).
- **README rewritten** for people seeing the project for the first time: features with screenshots, live link, how to run, Firebase, deploy, languages, team.

## Hosting moved to Vercel

- **GitHub Pages → Vercel.** Vercel connects to the GitHub repository: every push to `main` is a production deploy and every pull request gets a preview URL, so the team can try a change before merging. `.github/workflows/deploy.yml` was removed.
- **Flutter is downloaded during the build.** Vercel's build image has no Flutter, so `vercel.json`'s install step clones Flutter stable (shallow) into `.flutter-sdk/`, which is in `.gitignore` and excluded from `flutter analyze`. Like CI, it isn't pinned; if a future stable breaks the build, change `-b stable` to a version tag.
- **Served from the root.** The build uses `--base-href /`, and a rewrite sends every path to `index.html`. The app uses go_router's default hash URLs, no asset or link names `/Bookbloom/`, and Firebase Auth uses the popup on web, so nothing depended on the old base path.
- **`flutter gen-l10n` runs in the build** even though the generated files are committed, so an edited ARB file can't ship stale texts.
- **`BOOKS_API_KEY` is passed through** (`--dart-define=BOOKS_API_KEY=$BOOKS_API_KEY`). Unset in Vercel it is empty and the app keeps the team key in the code, so nothing has to be configured.
- **Checks stay in GitHub Actions.** Vercel only builds; analyze and tests keep running in `checks.yml` on every pull request.
