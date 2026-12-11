# Requirements checklist (CLAUDE.md §3)

| # | Requirement | Where | Status |
|---|---|---|---|
| 1 | Auth: email + password and Google, Firebase Authentication; one screen for sign in / create account; use without login (anonymous) with linking; guests can't use Friends | `lib/features/auth/` (`login_screen.dart`, `auth_repository.dart`), `lib/features/auth/guest_card.dart`, `lib/features/friends/friends_screen.dart` | Done (Phases 1, 5) |
| 2 | Login page shows group members | `lib/features/auth/login_screen.dart` footer, `kGroupMembers` in `lib/core/constants.dart` | Done; names still TODO for the team |
| 3 | Language selection with flags on login and in Settings; i18n package (gen-l10n, ARB) | `lib/core/widgets/language_picker.dart`, `lib/l10n/*.arb` (23 files), `l10n.yaml`, fallbacks in `lib/core/l10n/fallback_localizations.dart` | Done (Phase 7): all 23 languages, RTL for Arabic, Urdu and Western Panjabi; `test/translations_test.dart` checks every key and opens every main screen in every language at 320 px / 140% text |
| 4 | Account button → email or "Guest" + Log out | `lib/core/widgets/account_button.dart`, `lib/features/auth/account_sheet.dart` | Done |
| 5 | Settings: theme mode, font size, font family, theme color | `lib/features/settings/settings_screen.dart`, `settings_notifier.dart`, text size applied in `lib/app.dart` | Done (Phase 6): theme mode, 4 colors, 4 fonts, text size 85–140%, focus options, reset |
| 6 | State management with Riverpod | `lib/features/auth/auth_providers.dart`, `lib/features/settings/settings_notifier.dart`, `lib/features/focus/focus_session_notifier.dart`, refresh counters in `lib/core/data/data_providers.dart` | Done |
| 7 | Routing with go_router (StatefulShellRoute, auth redirect) | `lib/core/router.dart` | Done |
| 8 | Animations | Spine pull-out Hero and drop (`lib/features/shelves/book_spine.dart`), heart/star (`rating_widgets.dart`), plant growth, sway and leaf burst (`lib/features/focus/`), follow button, favorite slots | Done; Phase 6 adds tab fade-through and onboarding page transitions |
| 9 | Cloud Firestore; reads shown with FutureBuilder | `lib/core/widgets/data_future_builder.dart` used by shelves, book details, garden, profile, friends feed | Done |
| 10 | Help button on every main screen | `lib/core/widgets/help_button.dart` in `AppScaffold`, `lib/features/help/help_screen.dart` (opens at the current screen's topic), onboarding in `onboarding_screen.dart`, guided tour in `lib/features/help/tour/` | Done (Phase 6 + guided tour) |
| 11 | Responsive (phone, desktop, resized window) | `lib/core/widgets/app_shell.dart`, `lib/core/utils/breakpoints.dart`; two-column Focus, Profile and Friends | Done; Phase 6 tests every main screen, search, details, help and onboarding at 320 px / 140% text |
| 12 | Code on GitHub | https://github.com/elinevieira2003/Bookbloom | Done |
| 13 | Published on the web (GitHub Pages) | `.github/workflows/deploy.yml`, live at https://elinevieira2003.github.io/Bookbloom/ | Done |
| 14 | Usability first | §10 rules: Undo, empty/loading/error states, ≥ 48 px targets, 320 px / 140% text tests | Reviewed in Phase 6: Help on every screen, scrolling empty/error states, tooltips on all icon buttons, reduce motion respected |
