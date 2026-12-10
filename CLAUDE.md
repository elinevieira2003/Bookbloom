# CLAUDE.md — Reading Tracker App (Flutter) — Full Project Spec

> **For Claude Code:** This file is the single source of truth for this project. Read it fully before every task.
> Work **one phase at a time** (see §15). Start each phase in plan mode and wait for approval before editing files. At the end of each phase: run `flutter analyze` (zero errors/warnings),
> run `flutter test`, make sure `flutter build web` succeeds, and summarize what you did and what the human must do next.
> Never invent requirements that contradict this file. When something is ambiguous, choose the option that is
> **simplest for the end user** and note the decision in `docs/DECISIONS.md`.

---

## 1. Project context

- University course project (Mobile Development, Computer Science). Built by a group of students.
- Grading puts **heavy weight on usability**: the app must be easy, intuitive, friendly and consistent.
  Every screen must be understandable by a first-time user without explanation.
- Working title: **"Shelf & Sprout"** — keep it in ONE constant (`lib/core/constants.dart → kAppName`) so the team can rename it.
- Group member names: keep them in ONE constant list (`kGroupMembers`) with placeholders
  `['TODO Member 1', 'TODO Member 2']` — the humans will fill them in.

## 2. Product overview

A cozy reading tracker that combines ideas from several apps:

| Inspiration | What we take from it |
|---|---|
| Skoob (Brazilian book app) | Logging books with status, **star rating** and **favorite** flag. Only the basics — no reviews feed, no stats pages, no challenges. |
| A real bookshelf | Books are shown as **illustrated spines on 3 visual shelves**: *Want to read*, *Reading*, *Read*. |
| Forest (focus app) | **Focus mode**: a reading timer that grows a plant you chose (flower / bush / tree). Grown plants go into a personal **mini garden**. |
| Letterboxd | **Profile** with *4 favorite books* (user-picked) + *4 most recently finished books*. **Follow friends** and see a simple **activity feed** (no chat, no comments, no likes). |

### Main navigation (5 destinations)
1. **Shelves** (home)
2. **Focus** (timer + garden)
3. **Friends** (activity feed + follow)
4. **Profile**
5. **Settings**

Plus secondary screens: Login, Account, Help, Book search/add, Book details, Onboarding.

---

## 3. Mandatory course requirements (must ALL be met — checklist)

Each item must be clearly visible/demonstrable. Keep `docs/REQUIREMENTS_CHECKLIST.md` updated mapping each item to files.

1. **Auth**: email+password AND Google sign-in, managed by **Firebase Authentication**.
   - The **same screen** is used to sign in and to create an account (a segmented toggle "Sign in | Create account" on one form — NOT a separate page).
   - It must be possible to **use the app without logging in** ("Continue without account"). Implement it with **Firebase Anonymous Auth** so guest data still lives in the cloud. When a guest later creates an account / signs in with Google, **link** the credential (`linkWithCredential` / `linkWithPopup`) so their books are kept. If linking fails because the account already exists, sign into the existing account and tell the user clearly that guest data was not merged.
   - Guests cannot use the **Friends** features (a social profile needs a real account). Show a friendly card explaining why, with a "Create account" button.
2. **Login page shows the group members' names** (small footer "Made by …" from `kGroupMembers`).
3. **Language selection on the login page using flags**, and also in Settings. Supported languages (all 23 required):
   Standard Arabic, Bengali, Mandarin, German, English, Filipino, French, Hindi, Indonesian, Italian, Javanese, Japanese, Korean, Malayalam, Western Panjabi, Polish, Portuguese, Russian, Spanish, Tamil, Turkish, Urdu, Vietnamese. See §11.
   **Must use an internationalization package** — use `flutter_localizations` + `intl` with ARB files and `flutter gen-l10n`. No hard-coded UI strings anywhere.
4. **Account button** (avatar icon in the app bar) → Account screen/sheet showing the signed-in email (or "Guest"), and **Log out**.
5. **Settings**: light/dark/system theme, **font size**, **font family**, **theme seed color** (default = device theme, see §9.3).
6. **State management with `flutter_riverpod`** used for something meaningful (auth state, settings, focus timer session, data refresh, current locale).
7. **Routing with `go_router`** (use `StatefulShellRoute.indexedStack` for the 5 main tabs; redirect logic for auth).
8. **Animations** (several, purposeful — see §12).
9. **Cloud database: Cloud Firestore**, and Firestore reads displayed in the UI **must use `FutureBuilder`** (see §7.4). All user data stored in the cloud.
10. **Help button** available on every main screen (see §10.9).
11. **Responsive**: phone, desktop, and resized web browser window (see §13).
12. Code hosted on **GitHub**.
13. App **published on the web** (GitHub Pages via GitHub Actions — see §14).
14. **Usability is the top priority** (see §10). When in doubt, simplify.

---

## 4. Tech stack & packages

- Flutter **stable** (latest), Dart 3, **Material 3**. Null-safe, `flutter_lints` (or `very_good_analysis` light).
- Targets: **Web (primary, deployed)** and **Android**. Desktop users are served by the responsive web build.
- Packages (use latest stable versions compatible with each other; verify on pub.dev):
  - `firebase_core`, `firebase_auth`, `cloud_firestore`
  - `flutter_riverpod` (use `Notifier` / `AsyncNotifier` / `Provider`; **no code generation**, keep it simple)
  - `go_router`
  - `flutter_localizations` (SDK) + `intl` (gen-l10n with ARB)
  - `shared_preferences` (local settings + running timer recovery)
  - `google_fonts` (font family setting)
  - `dynamic_color` (device seed color where available)
  - `country_flags` (SVG flags — do **not** rely on emoji flags; they don't render on Windows browsers)
  - `http` (book APIs)
  - `uuid` (ids, if needed)
- Google sign-in: use **`FirebaseAuth.instance.signInWithPopup(GoogleAuthProvider())` on web** and
  **`signInWithProvider(GoogleAuthProvider())` on Android**. Avoid the `google_sign_in` package unless strictly necessary.
- Do NOT add heavy dependencies (no Bloc, no GetX, no freezed/build_runner, no Lottie files unless trivial).

## 5. Architecture & folder structure

Feature-first, simple layers: `data` (repositories, API clients, models) → `providers` (Riverpod) → `ui` (screens/widgets).

```
lib/
  main.dart
  app.dart                      # MaterialApp.router, theme, locale
  firebase_options.dart         # generated by flutterfire (human runs it)
  core/
    constants.dart              # kAppName, kGroupMembers, palettes, limits
    router.dart                 # go_router config + auth redirect
    theme/                      # app_theme.dart, palette.dart, typography.dart
    l10n/                       # supported_locales.dart (code, flag country, native name, isRtl)
    widgets/                    # shared widgets: AppScaffold, HelpButton, AccountButton, EmptyState, ErrorState, LoadingSkeleton
    utils/                      # hashing, date formatting, responsive breakpoints
  features/
    auth/          (login_screen.dart, account_sheet.dart, auth_repository.dart, auth_providers.dart)
    books/         (book.dart, book_repository.dart, book_search_api.dart, search_screen.dart, book_details_screen.dart)
    shelves/       (shelves_screen.dart, shelf_widget.dart, book_spine.dart, spine_painter.dart, spine_style.dart)
    focus/         (focus_screen.dart, focus_session_notifier.dart, plant_painter.dart, garden_view.dart, session_repository.dart)
    profile/       (profile_screen.dart, favorites_picker.dart, profile_repository.dart)
    friends/       (friends_screen.dart, find_friends_sheet.dart, activity_repository.dart, follow_repository.dart)
    settings/      (settings_screen.dart, settings_notifier.dart)
    help/          (help_screen.dart, onboarding_screen.dart)
l10n/
  app_en.arb (template), app_pt.arb, … (all 23)
test/
docs/
  DECISIONS.md, REQUIREMENTS_CHECKLIST.md, design-references/ (images provided by the team)
firestore.rules
firestore.indexes.json
.github/workflows/deploy.yml
```

---

## 6. Data model (Cloud Firestore)

```
users/{uid}
  displayName: string
  username: string (unique, lowercase, 3–20 chars [a-z0-9_]) — null for guests
  photoUrl: string?
  topFavorites: [bookId, bookId, bookId, bookId]   # user-picked, max 4, ordered
  createdAt, updatedAt: timestamp

usernames/{username}          # uniqueness reservation
  uid: string

users/{uid}/books/{bookId}
  source: 'google' | 'openlibrary' | 'manual'
  externalId: string?
  title, authors: [string], coverUrl: string?, pageCount: int?, language: string?, isbn: string?
  status: 'want' | 'reading' | 'read'
  rating: number? (0.5–5.0, steps of 0.5)
  favorite: bool
  currentPage: int (default 0)
  startedAt, finishedAt: timestamp?
  spine: { colorIndex: int, motif: string, heightFactor: double }   # generated once, stored so it never changes
  addedAt, updatedAt: timestamp

users/{uid}/sessions/{sessionId}          # focus sessions
  bookId, bookTitle, startPage, endPage, minutes, plantType: 'flower'|'bush'|'tree',
  plantStage: int (0–4), completed: bool, startedAt, endedAt

users/{uid}/following/{otherUid}
  followedAt: timestamp

activities/{activityId}                   # public feed events (only for non-guest users)
  actorUid, actorName, actorUsername
  type: 'started' | 'finished' | 'favorited' | 'rated' | 'session'
  bookTitle, bookCoverUrl?, rating?, minutes?
  createdAt: timestamp
```

- Store a **snapshot** of book metadata in the user's book doc (no global catalog).
- Write an `activity` doc whenever a non-guest user: moves a book to *Reading* (started), to *Read* (finished), favorites a book, rates a book, or finishes a focus session (≥ 5 min).
- **Feed query**: read the user's `following` ids (Firestore `whereIn` max 30 → chunk if needed), query `activities` where `actorUid in [...]`, `orderBy createdAt desc`, `limit 50`. Add the composite index to `firestore.indexes.json`.

### 6.1 Security rules (`firestore.rules`)
- `users/{uid}` and all subcollections: write only by `request.auth.uid == uid`. Read of `users/{uid}` root doc and of `books` with status `read`/favorites: allowed for any **signed-in non-anonymous** user (profiles are public to logged-in users, like Letterboxd). Sessions and `following`: owner only (following readable by owner).
- `usernames/{name}`: create only if not exists and `uid == request.auth.uid`; delete only by owner.
- `activities`: create only if `actorUid == request.auth.uid` and user is not anonymous; read by any signed-in non-anonymous user; no update; delete by owner.
- Validate basic field types and sizes in rules.

---

## 7. Book search integration

### 7.1 Sources
- **Primary: Google Books API** — `GET https://www.googleapis.com/books/v1/volumes?q={query}&langRestrict={pt|en}&maxResults=20&printType=books`. Optional API key via `--dart-define=BOOKS_API_KEY=...` (works without a key at low volume). Never commit keys.
- **Fallback: Open Library Search API** — `https://openlibrary.org/search.json?q={query}&language={por|eng}&limit=20`, covers from `https://covers.openlibrary.org/b/id/{cover_i}-M.jpg`.
- Language filter chips on the search screen: **Português | English | All** — default follows the app language (pt → Português, everything else → English).
- Search by title, author or ISBN in one field. Debounce 400 ms. Show cover, title, author, year, pages.
- Always convert `http://` cover URLs to `https://`.
- **Manual add**: if the book isn't found, a clear "Can't find it? Add manually" button (title required; author, pages optional).

### 7.2 Covers on web
Flutter web may fail to load cross-origin images. Use `Image.network(..., webHtmlElementStrategy: WebHtmlElementStrategy.prefer)` (or the current equivalent) and **always** provide an `errorBuilder` that falls back to the generated spine/cover illustration. A missing cover must never look broken.

### 7.3 Add flow (≤ 3 taps)
Search → tap result → bottom sheet "Add to shelf": three big buttons (*Want to read* / *Reading* / *Read*) + optional stars + heart. Then the book **animates onto the shelf** and a snackbar confirms with **Undo**.

### 7.4 FutureBuilder rule (mandatory)
- Every screen that displays Firestore data (shelves, book details, garden, profile, friends feed) uses **`FutureBuilder`** with one-shot `.get()` reads from repositories.
- **Never create the future inside `build()`**. Hold the future in state; Riverpod provides a per-collection **refresh counter** (`NotifierProvider<int>`) that is bumped after any mutation, so the widget creates a new future only when data actually changed.
- Each FutureBuilder handles: loading (skeleton shimmer in the shelf style, not a bare spinner), error (friendly message + Retry button), empty (illustrated empty state + call-to-action), data.
- Do not convert these to StreamBuilder or Riverpod `AsyncValue` widgets — FutureBuilder is a grading requirement.

---

## 8. Screens (detailed behavior)

### 8.1 Login (`/login`)
- Top bar: language button showing the current flag + language name → opens the **language picker** (grid of flags with native names, searchable, current one checked). Changing it updates the UI instantly.
- Center card: app logo/illustration (stack of books with a sprout), app name, one-line tagline.
- Segmented toggle **Sign in | Create account** (same form). Fields: email, password (show/hide), and confirm password only in "Create account" mode. "Forgot password?" link (sends reset email).
- Buttons: primary "Sign in"/"Create account", "Continue with Google", text button **"Continue without account"**.
- Inline, human-friendly error messages mapped from Firebase error codes (wrong password, email in use, weak password, network error…) — never show raw exception text.
- Enter key submits on web. Disable buttons + show progress while loading.
- Footer: "Made by: {members}".
- After first login of a non-guest user without `username`: small step "Choose your @username" (suggest one from the email; check availability live).

### 8.2 Shelves (home, `/shelves`)
- Three stacked shelves (vertical scroll): **Reading** first (most used), then **Want to read**, then **Read**. Each shelf: title + count + "See all" (grid/list view of that shelf).
- Each shelf is a wooden plank with books standing on it as **spines** (horizontal scroll if they overflow; on wide screens, wrap into multiple planks).
- **Spine generation** (`spine_painter.dart`, CustomPainter), deterministic from a hash of the title (generated once and stored in `spine`):
  - Width proportional to `pageCount` (clamp 28–56 logical px; default 36).
  - Height factor 0.82–1.0 of shelf height.
  - Background color from the brand spine palette (§9.2), subtle paper texture/noise and 1–2 horizontal band lines near top and bottom.
  - Motif (light ink, hand-drawn look): `fern`, `poppy`, `stars`, `leaf_vine`, `dots`, `stripes`.
  - Title in vertical text (rotated, serif, ellipsized), author's last name small at the bottom.
  - **Reading** books show a small bookmark ribbon at the top whose length reflects progress %.
  - **Favorite** books show a tiny heart on the spine.
  - Semantics label: "{title} by {author}, {status}, {progress}%".
- Tap a spine → spine **pulls out** (Hero) into Book details.
- FAB **"Add book"** (icon + label, always visible) → search screen.
- Empty shelf: friendly illustration + text ("Your shelf is empty — add the book you're reading now") + button.

### 8.3 Book details (`/book/:id`)
- Cover (or generated cover), title, authors, pages.
- **Status** segmented button (Want / Reading / Read) — changing it moves the book (with animation) and sets `startedAt`/`finishedAt` automatically.
- **Rating**: 5 stars with half-star support (tap/drag), clear "Remove rating".
- **Favorite** heart toggle (pop animation).
- If Reading: progress "Page X of Y" with a slider/number field + "Start focus session" button (goes to Focus with this book preselected).
- Sessions history for this book (date, minutes, pages read).
- Delete (with confirmation) — then snackbar with Undo.

### 8.4 Focus (`/focus`)
Two tabs/segments: **Timer** and **My garden**.

**Timer flow (must be dead simple):**
1. "What are you reading?" → dropdown/card list of books on the **Reading** shelf (if none: explain and offer to pick from *Want to read*, which moves it to Reading).
2. "Starting page" → prefilled with the book's `currentPage` (editable).
3. "Choose your plant" → 3 large cards: **Flower 🌼 (15 min)**, **Bush 🌿 (30 min)**, **Tree 🌳 (60 min)** — the duration is the time to fully grow. (Use custom illustrations, not emoji, in the final UI.)
4. Big **Start** button.
- While running: large timer (mm:ss), the plant **grows through 5 stages** (seed → sprout → small → medium → full) with smooth animation and a gentle sway; progress ring around the plant; book title shown. Buttons: **Pause/Resume** and **Finish**.
- **Finish** → dialog "Which page did you stop on?" (number field prefilled with start page, validation: ≥ start page, ≤ pageCount if known). Save: session doc, update book `currentPage` (+ if `currentPage == pageCount`, offer "Mark as read?"), add activity.
- The plant is added to the garden at the stage it reached. Full-grown plants are highlighted; partial ones appear as small sprouts — **no punishment/withered trees** (keep it encouraging).
- The timer survives page reload / app restart: store `startedAt`, paused duration, book and plant in `shared_preferences` and restore via the Riverpod `FocusSessionNotifier`.
- Leaving the screen while running keeps the timer running; show a small "Focus running" pill in the app bar on other tabs that returns to Focus.

**My garden:** grid of planted plants (newest first) on a soft ground illustration; tap a plant → tooltip/sheet with date, book, minutes. Header stats: total minutes read this week, plants grown.

### 8.5 Profile (`/profile` and `/u/:username` for others)
Letterboxd-style, clean:
- Avatar (Google photo or initials on colored circle), display name, @username, small stats row: books read this year · total read · hours focused.
- **Favorite books** — 4 slots shown as covers (or generated covers). On own profile: tap an empty slot or "Edit" → picker of the user's books. Drag to reorder (or up/down buttons on web for accessibility).
- **Recently read** — 4 most recently finished books (by `finishedAt`), with stars.
- Others' profiles: same layout + **Follow / Following** button.

### 8.6 Friends (`/friends`)
- Top: "Find friends" search field (by exact @username or name prefix) → result list with Follow buttons. Also "Following (n)" list with Unfollow.
- **Activity feed** (newest first): compact rows with avatar, one sentence, small cover and relative time, e.g.:
  - "**Ana** started reading *Dom Casmurro*"
  - "**Ana** read for 45 min yesterday"
  - "**Leo** finished *Dune* ★★★★½"
  - "**Leo** favorited *Little Women*"
- Tap a row → that friend's profile. Pull-to-refresh (bumps the refresh counter → new FutureBuilder future).
- Empty state: "Follow friends to see what they're reading" + Find friends button.
- Guest users: explanation card + "Create account".

### 8.7 Settings (`/settings`)
- **Appearance**: Theme mode (System / Light / Dark) segmented; **Theme color** (chips: *Device default*, Terracotta, Olive, Mustard, Dusty rose, Ink blue) with live preview; **Font** (Lora – default, Nunito, Atkinson Hyperlegible, Merriweather) each displayed in its own font; **Text size** slider (85%–140%) with a live sample sentence.
- **Language** (same flag picker).
- **Focus**: default plant, sound/vibration on finish (toggle).
- **Help & about**: replay tutorial, help, about (app name, version, group members).
- "Reset appearance to default" button.
- Persist in `shared_preferences`; apply immediately via Riverpod `SettingsNotifier`.

### 8.8 Account (avatar button in the app bar → bottom sheet on phone / popover on desktop)
- Shows avatar, name, **email** (or "Guest — your data is saved on this device's account only. Create an account to keep it safe."), buttons: "Create account / Sign in" (guests), **Log out** (confirmation dialog for guests: warn that guest data will be lost).

### 8.9 Help (`/help`, `/help/:section`)
- "?" button in the app bar of every main screen opens Help **at the section of the current screen**.
- Short FAQ with expandable tiles per section (Shelves, Adding books, Focus & garden, Profile, Friends, Settings, Account), each with a tiny illustration. Plain language, 1–3 sentences each.
- "Replay tutorial" button.

### 8.10 Onboarding (first run only, skippable)
3 short slides: (1) your shelves, (2) grow plants while you read, (3) follow friends. "Skip" always visible, "Get started" on last slide.

---

## 9. Visual identity

Reference images are in `docs/design-references/` — **look at them before designing any UI**. The mood is **cozy library / cottagecore**: hand-drawn, warm, slightly textured illustrations of book spines with botanical motifs (ferns, poppies, little stars, vines), a teddy bear / mouse level of cuteness, flat shapes with soft grain, rounded but not childish.

### 9.1 Brand palette (extracted from the references)
| Token | Hex | Use |
|---|---|---|
| cream | `#F3E6D3` | light background |
| parchment | `#F1D0A5` | cards, surfaces |
| paper | `#FEF3DD` | elevated surfaces |
| terracotta | `#C86734` | primary / brand seed |
| rust | `#8D4A29` | secondary, wood shelf |
| espresso | `#592B14` | text on light, dark-mode background base |
| mocha | `#935D4B` | accents |
| dusty rose | `#D8B4A4` | soft accents |
| taupe | `#AD937C` | outlines, muted |
| mustard | `#D4A362` | highlights, stars |
| olive | `#5E6B45` | success, plants, leaves |
| sage | `#9AA594` | soft green |
| ink blue | `#2F3A4A` | occasional spine / contrast |

### 9.2 Spine palette
Spines pick from: terracotta, rust, espresso, mocha, dusty rose, mustard, olive, sage, ink blue, taupe — motif ink is cream/paper on dark spines and espresso on light spines (ensure readable contrast).

### 9.3 Theme rules
- `ColorScheme.fromSeed` with the chosen seed. **Default seed = device dynamic color** (via `dynamic_color`) when the platform provides one; when it doesn't (e.g., web), fall back to **terracotta**. Users can switch to any preset.
- Illustrations (spines, plants, shelves, empty states) keep the brand palette regardless of seed, but adapt brightness in dark mode (dark mode = warm espresso/brown surfaces, never pure black).
- Typography: headings in a serif (Lora by default), body in the selected font. Generous line height. Rounded corners 16–20 px, soft shadows, subtle paper grain on backgrounds (very low opacity).
- Icons: Material Symbols Rounded.
- Meet **WCAG AA contrast** in both themes.

### 9.4 Illustrations
Draw everything with `CustomPainter` or small hand-written SVG assets in the same hand-drawn style: book spines, wooden shelf plank, plants at 5 stages × 3 types, garden ground, empty-state scenes (e.g., a small mouse sitting on a stack of books), logo (stack of books with a sprout growing from the top). Do not copy the reference images; create original artwork inspired by their style.

---

## 10. Usability guidelines (highest priority)

1. **Key tasks in ≤ 3 taps**: add a book, start a focus session, change a book's status, rate a book.
2. Navigation labels always **icon + text**. Current location always obvious.
3. **Primary action is visually obvious** on every screen (one filled button/FAB).
4. **Undo** instead of "Are you sure?" for reversible actions (move, unfavorite, delete book). Confirmation dialogs only for irreversible ones (log out as guest, delete account data).
5. **Every list has empty, loading and error states** with a helpful message and a next action.
6. Inline form validation with clear human messages; never raw errors.
7. Touch targets ≥ 48×48; text ≥ 14 sp at 100% scale; works at 140% text scale without overflow.
8. Feedback for every action (snackbar, animation, haptic on Android).
9. Consistent placement: Help (?) and Account (avatar) always in the top-right of the app bar.
10. Accessibility: Semantics labels on spines, plants, stars, flags; keyboard navigation and visible focus on web; tooltips on icon buttons; respect `MediaQuery.disableAnimations` (reduce motion).
11. Write copy in a warm, short, friendly tone. Avoid jargon ("sync", "document", "session id").
12. No dead ends: every screen has a way back and a next step.

## 11. Internationalization

- `l10n.yaml` + ARB files; template `app_en.arb`. All strings via `AppLocalizations.of(context)`. Use ICU plurals/placeholders (e.g., `{count, plural, =0{No books} =1{1 book} other{{count} books}}`), and `intl` for dates/relative times.
- Locales, flag (country code for `country_flags`), native name, direction:

| Language | Locale | Flag | Native name | Dir |
|---|---|---|---|---|
| Standard Arabic | `ar` | SA | العربية | RTL |
| Bengali | `bn` | BD | বাংলা | LTR |
| Mandarin | `zh` (Hans) | CN | 中文（简体） | LTR |
| German | `de` | DE | Deutsch | LTR |
| English | `en` | US | English | LTR |
| Filipino | `fil` | PH | Filipino | LTR |
| French | `fr` | FR | Français | LTR |
| Hindi | `hi` | IN | हिन्दी | LTR |
| Indonesian | `id` | ID | Bahasa Indonesia | LTR |
| Italian | `it` | IT | Italiano | LTR |
| Javanese | `jv` | ID | Basa Jawa | LTR |
| Japanese | `ja` | JP | 日本語 | LTR |
| Korean | `ko` | KR | 한국어 | LTR |
| Malayalam | `ml` | IN | മലയാളം | LTR |
| Western Panjabi | `pa` (Arab script, `pa_Arab`) | PK | پنجابی | RTL |
| Polish | `pl` | PL | Polski | LTR |
| Portuguese | `pt` (Brazil) | BR | Português | LTR |
| Russian | `ru` | RU | Русский | LTR |
| Spanish | `es` | ES | Español | LTR |
| Tamil | `ta` | IN | தமிழ் | LTR |
| Turkish | `tr` | TR | Türkçe | LTR |
| Urdu | `ur` | PK | اردو | RTL |
| Vietnamese | `vi` | VN | Tiếng Việt | LTR |

- Languages sharing a flag (ID, IN, PK) are distinguished by the native-name label shown next to the flag.
- Some locales (e.g., `jv`, `pa_Arab`) may not be supported by `GlobalMaterialLocalizations`/`GlobalCupertinoLocalizations`. Add **fallback delegates** that load English (or the closest supported language) for Material/Cupertino strings so the app never crashes; our own `AppLocalizations` must still be fully translated.
- RTL languages must mirror layouts correctly (use `EdgeInsetsDirectional`, `AlignmentDirectional`; shelves scroll start from the right in RTL).
- Make sure fonts render all scripts (Arabic, Bengali, Devanagari, Malayalam, Tamil, CJK): fall back to `Noto Sans` families via `google_fonts` when the selected font lacks glyphs.
- Default locale: device locale if supported, else English. Persist the choice.
- English and Portuguese will be reviewed by humans; other translations are machine-generated — keep them short and natural, and note this in the README.

## 12. Animations (purposeful, 150–400 ms, respect reduce-motion)

- Spine **pull-out** Hero transition into book details.
- New book **slides/drops onto the shelf**; moving a book between shelves animates.
- **Plant growth** between stages (`TweenAnimationBuilder`/`AnimatedSwitcher` + scale/opacity) and gentle idle sway while the timer runs; small confetti of leaves when fully grown.
- Heart **pop** on favorite; star **bounce** on rating.
- Bookmark ribbon length animates with progress.
- Shared-axis/fade-through page transitions between tabs; skeleton shimmer while loading.

## 13. Responsive layout

Breakpoints (logical width): **compact < 600**, **medium 600–1024**, **expanded > 1024**.
- Compact: bottom `NavigationBar`; single column; bottom sheets.
- Medium: `NavigationRail` (with labels); shelves show more spines; dialogs instead of full screens where sensible.
- Expanded: `NavigationRail` extended (or a side drawer) + content max width ~1200 centered; Focus shows timer and garden side by side; Book details may open as a side panel next to the shelves; Profile in two columns.
- Must work when resizing the browser window live, with no overflow errors at 320 px width and at 140% text scale. Test with Chrome device toolbar.

## 14. Hosting & deployment

- GitHub repository with a clear `README.md` (features, screenshots placeholder, how to run, live URL, group members, requirements checklist link).
- **GitHub Pages** via GitHub Actions (`.github/workflows/deploy.yml`): on push to `main` → set up Flutter stable → `flutter pub get` → `flutter gen-l10n` → `flutter test` → `flutter build web --release --base-href "/<REPO_NAME>/"` → deploy `build/web` with `actions/deploy-pages`.
- Keep go_router's default **hash URL strategy** (avoids 404 on refresh in GitHub Pages) — or, if path URLs are used, copy `index.html` to `404.html` in the workflow.
- `firebase_options.dart` web config is public by design and may be committed; never commit service-account keys or API secrets. `BOOKS_API_KEY` (optional) comes from a GitHub Actions secret via `--dart-define`.

---

## 15. Implementation phases

Do them **in order**, one per task. Each phase ends with: analyze clean, tests pass, web build OK, short summary + list of manual steps for the humans.

| Phase | Scope | Acceptance criteria |
|---|---|---|
| 0. Scaffold | Project, folder structure, packages, lints, theme (palette, fonts, dark/light), go_router shell with 5 tabs + placeholder screens, Riverpod setup, l10n setup with `en` + `pt`, AppScaffold with Help + Account buttons, responsive navigation. | App runs on web; tabs navigate; resizing switches bar/rail; strings come from ARB. |
| 1. Auth & login | Firebase init, login screen (toggle sign-in/create, Google, guest/anonymous, forgot password), language flag picker, members footer, auth redirect, account sheet with email + logout, guest→account linking, username step. | All 3 auth paths work; guest data kept after linking; friendly errors. |
| 2. Data layer | Models, repositories, Firestore rules + indexes, book search API client (Google Books + Open Library fallback, pt/en filter), refresh-counter providers, FutureBuilder pattern helpers. | Unit tests for parsing and spine hashing; rules file present. |
| 3. Shelves & books | Shelves screen, spine painter, search/add flow, book details (status, rating, favorite, progress, delete+undo), activities on changes, animations. | Add a book in ≤ 3 taps; spines look like the references' style; all states handled. |
| 4. Focus & garden | Focus flow, plant painters (3 types × 5 stages), timer notifier with persistence, finish dialog → session + progress update, garden view. | Timer survives reload; progress saved to the Reading book; garden shows plants. |
| 5. Profile & friends | Profile (top 4 favorites picker, recent 4, stats), public profiles, follow/unfollow, find friends, activity feed with FutureBuilder + pull-to-refresh, guest gating. | Two test accounts can follow each other and see each other's activity. |
| 6. Settings, help, onboarding, polish | Settings (theme mode, seed incl. device default, font, size, language), help with per-screen sections, onboarding, empty/error states review, accessibility pass, responsive pass. | All §10 guidelines verified; no overflow at 320 px / 140% text. |
| 7. Translations | Translate all ARB keys into the remaining 21 locales; fallback delegates; RTL check. | Every locale selectable from flags; no missing keys (`flutter gen-l10n` no warnings). |
| 8. Deploy & docs | GitHub Actions deploy to GitHub Pages, README, REQUIREMENTS_CHECKLIST, DECISIONS. | Live URL works incl. Google sign-in (authorized domain added by humans). |

## 16. Things only the humans can do (list them back when relevant)

- Create the Firebase project; enable **Email/Password**, **Google** and **Anonymous** sign-in providers; create Firestore (production mode); deploy `firestore.rules` and indexes (`firebase deploy --only firestore`).
- Run `flutterfire configure` to generate `lib/firebase_options.dart` (web + Android).
- Add the GitHub Pages domain (`<user>.github.io`) to **Firebase Auth → Authorized domains**.
- Android Google sign-in: add SHA-1/SHA-256 fingerprints in Firebase.
- Enable GitHub Pages (Source: GitHub Actions); optionally add `BOOKS_API_KEY` secret.
- Fill in `kGroupMembers` and, if desired, rename `kAppName`.
- Put the reference images in `docs/design-references/`.

## 17. Out of scope (do NOT build)

Chat or comments, likes, reading challenges/goals, statistics dashboards, reviews longer than a short optional note, push notifications, book recommendations, Goodreads import, offline-first sync logic beyond Firestore's default cache, in-app purchases.
