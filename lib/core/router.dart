import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/app_user.dart';
import '../features/auth/auth_providers.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/splash_screen.dart';
import '../features/auth/username_screen.dart';
import '../features/books/book.dart';
import '../features/books/book_details_screen.dart';
import '../features/books/search_screen.dart';
import '../features/shelves/shelf_list_screen.dart';

import '../features/focus/focus_screen.dart';
import '../features/friends/friends_screen.dart';
import '../features/help/help_screen.dart';
import '../features/help/onboarding.dart';
import '../features/help/onboarding_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/shelves/shelves_screen.dart';
import 'widgets/app_shell.dart';

/// Where to send someone, given who is signed in (null = stay).
///
/// - First run on this device → the welcome tour (`/onboarding`).
/// - Still finding out who is signed in → splash (`/`).
/// - Signed out → `/login` (Help stays reachable).
/// - Guest → the app; may also open `/login` to create an account.
/// - Account without a @username yet → `/welcome`.
/// - Signed in → never sees `/`, `/login` or `/welcome`.
@visibleForTesting
String? authRedirect({
  required AsyncValue<AppUser?> auth,
  required AsyncValue<bool> needsUsername,
  required String location,
  bool onboardingDone = true,
}) {
  const home = '/shelves';
  final isHelp = location.startsWith('/help');
  // The tour can always be (re)played; on first run it comes first.
  if (location == '/onboarding') return null;
  if (!onboardingDone && !isHelp) return '/onboarding';
  if (auth.isLoading && !auth.hasValue) return location == '/' ? null : '/';

  final user = auth.hasValue ? auth.value : null;
  if (user == null) {
    return location == '/login' || isHelp ? null : '/login';
  }
  if (user.isGuest) {
    return location == '/' || location == '/welcome' ? home : null;
  }
  if (needsUsername.isLoading && !needsUsername.hasValue) {
    return location == '/' ? null : '/';
  }
  // If the check failed (e.g. offline), let the person in rather than block.
  final needs = needsUsername.hasValue && needsUsername.value == true;
  if (needs) return location == '/welcome' || isHelp ? null : '/welcome';
  if (location == '/' || location == '/login' || location == '/welcome') {
    return home;
  }
  return null;
}

/// App routes. The 5 main tabs keep their own state (indexedStack).
final routerProvider = Provider<GoRouter>((ref) {
  // Re-run the redirect whenever the auth state or username check changes.
  final refresh = ValueNotifier<int>(0);
  ref.listen(authStateProvider, (_, _) => refresh.value++);
  ref.listen(needsUsernameProvider, (_, _) => refresh.value++);
  ref.listen(onboardingDoneProvider, (_, _) => refresh.value++);

  final router = GoRouter(
    initialLocation: '/shelves',
    refreshListenable: refresh,
    redirect: (context, state) => authRedirect(
      auth: ref.read(authStateProvider),
      needsUsername: ref.read(needsUsernameProvider),
      location: state.matchedLocation,
      onboardingDone: ref.read(onboardingDoneProvider),
    ),
    routes: [
      GoRoute(path: '/', builder: (_, _) => const SplashScreen()),
      GoRoute(
        path: '/onboarding',
        builder: (_, state) => OnboardingScreen(
          replay: state.uri.queryParameters['replay'] == '1',
        ),
      ),
      GoRoute(
        path: '/login',
        builder: (_, state) => LoginScreen(
          initialMode: state.uri.queryParameters['mode'] == 'create'
              ? LoginMode.create
              : LoginMode.signIn,
        ),
      ),
      GoRoute(path: '/welcome', builder: (_, _) => const UsernameScreen()),
      GoRoute(path: '/search', builder: (_, _) => const SearchScreen()),
      GoRoute(
        path: '/book/:id',
        builder: (_, state) =>
            BookDetailsScreen(bookId: state.pathParameters['id']!),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/shelves',
                builder: (_, _) => const ShelvesScreen(),
                routes: [
                  GoRoute(
                    path: ':status',
                    builder: (_, state) => ShelfListScreen(
                      status: BookStatus.values.firstWhere(
                        (s) => s.name == state.pathParameters['status'],
                        orElse: () => BookStatus.reading,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/focus',
                builder: (_, state) =>
                    FocusScreen(bookId: state.uri.queryParameters['book']),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/friends',
                builder: (_, _) => const FriendsScreen(),
              ),
              GoRoute(
                path: '/u/:username',
                builder: (_, state) => PublicProfileScreen(
                  username: state.pathParameters['username']!,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (_, _) => const ProfileScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (_, _) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/help',
        builder: (_, _) => const HelpScreen(),
        routes: [
          GoRoute(
            path: ':section',
            builder: (_, state) =>
                HelpScreen(section: state.pathParameters['section']),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});
