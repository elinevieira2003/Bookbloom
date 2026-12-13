# Requirements checklist

Final review in Phase 8: every file below exists on `main`, and the "Tests"
column names the test files that check the requirement. All tests run on every
pull request (Checks workflow).

| # | Requirement | Where | Tests | Status |
|---|---|---|---|---|
| 1 | Auth: email + password and Google, Firebase Authentication; one screen for sign in / create account; use without login (anonymous) with linking; guests can't use Friends | `lib/features/auth/login_screen.dart`, `auth_repository.dart` (Google: popup on web, provider on Android; guest linking), `guest_card.dart`, `lib/features/friends/friends_screen.dart` | `auth_test.dart`, `profile_friends_test.dart` | Done (Phases 1, 5) |
| 2 | Login page shows group members | Footer in `lib/features/auth/login_screen.dart`, `kGroupMembers` in `lib/core/constants.dart` (Camila Martins, Eline Vieira), also in Settings → About | `auth_test.dart`, `phase6_test.dart` | Done (names filled in Phase 8) |
| 3 | Language selection with flags on login and in Settings; i18n package (gen-l10n, ARB) | `lib/core/widgets/language_picker.dart`, `lib/l10n/*.arb` (23 files), `l10n.yaml`, `lib/core/l10n/fallback_localizations.dart` | `translations_test.dart` (every key, every language, RTL, 320 px / 140% text) | Done (Phase 7) |
| 4 | Account button → email or "Guest" + Log out | `lib/core/widgets/account_button.dart`, `lib/features/auth/account_sheet.dart` | `auth_test.dart` | Done |
| 5 | Settings: theme mode, font size, font family, theme color | `lib/features/settings/settings_screen.dart`, `settings_notifier.dart`, text size applied in `lib/app.dart` | `phase6_test.dart`, `settings_sync_test.dart` | Done (Phase 6) |
| 6 | State management with Riverpod | `lib/features/auth/auth_providers.dart`, `lib/features/settings/settings_notifier.dart`, `lib/features/focus/focus_session_notifier.dart`, refresh counters in `lib/core/data/data_providers.dart` | `focus_test.dart`, `settings_sync_test.dart` | Done |
| 7 | Routing with go_router (StatefulShellRoute, auth redirect) | `lib/core/router.dart` | `widget_test.dart`, `auth_test.dart` | Done |
| 8 | Animations | Spine pull-out Hero and drop (`lib/features/shelves/book_spine.dart`), heart pop and star bounce (`lib/features/books/rating_widgets.dart`), plant growth, sway and leaf burst (`lib/features/focus/`), tab fade-through, onboarding and guided tour transitions; all respect reduce motion | `shelves_test.dart`, `focus_test.dart`, `tour_test.dart` | Done |
| 9 | Cloud Firestore; reads shown with FutureBuilder | `lib/core/widgets/data_future_builder.dart` used by shelves, book details, garden, profile, friends feed; rules in `firestore.rules`, indexes in `firestore.indexes.json` | `repositories_test.dart`, `shelves_test.dart`, `profile_friends_test.dart` | Done |
| 10 | Help button on every main screen | `lib/core/widgets/help_button.dart` in `AppScaffold`, `lib/features/help/help_screen.dart` (opens at the current screen's topic), `onboarding_screen.dart`, guided tour in `lib/features/help/tour/` | `phase6_test.dart`, `tour_test.dart` | Done |
| 11 | Responsive (phone, desktop, resized window) | `lib/core/widgets/app_shell.dart`, `lib/core/utils/breakpoints.dart`; two columns in Focus, Profile and Friends | `widget_test.dart`, `phase6_test.dart`, `translations_test.dart` (320 px / 140% text) | Done |
| 12 | Code on GitHub | https://github.com/elinevieira2003/Bookbloom | n/a | Done |
| 13 | Published on the web (Vercel) | `vercel.json` (Vercel builds with Flutter stable; every push to `main` is a production deploy, every pull request a preview), `.github/workflows/checks.yml` (analyze, tests and build on every pull request); live at https://bookbloom.vercel.app (placeholder) | n/a | Done (moved from GitHub Pages to Vercel) |
| 14 | Usability first | §10 rules: Undo instead of "Are you sure?", empty/loading/error states with a next step, ≥ 48 px targets, tooltips on icon buttons, Help everywhere, reduce motion | `phase6_test.dart`, `translations_test.dart` | Reviewed in Phase 6 |

Steps that only the team can do (Firebase console, Android fingerprints, the
two-account test on the live site) are in [MANUAL_STEPS.md](MANUAL_STEPS.md).
