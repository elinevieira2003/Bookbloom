import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_user.dart';
import 'auth_repository.dart';
import 'user_profile_repository.dart';

/// Overridden in main() with the Firebase (or demo) implementation.
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => throw UnimplementedError('Override in main()'),
);

/// Overridden in main() with the Firestore (or demo) implementation.
final userProfileRepositoryProvider = Provider<UserProfileRepository>(
  (ref) => throw UnimplementedError('Override in main()'),
);

/// True when Firebase is not configured yet: auth works in memory only.
final demoModeProvider = Provider<bool>((ref) => false);

/// Why Firebase could not start (shown on the login screen in debug builds
/// only, so the team can see what went wrong).
final demoReasonProvider = Provider<String?>((ref) => null);

/// The signed-in person (null = signed out). Drives the router redirect.
final authStateProvider = StreamProvider<AppUser?>(
  (ref) => ref.watch(authRepositoryProvider).authStateChanges(),
);

/// Whether a signed-in, non-guest user still has to pick a @username.
/// Loading while we check; false for guests and signed-out people.
final needsUsernameProvider = FutureProvider<bool>((ref) async {
  final user = await ref.watch(
    authStateProvider.selectAsync((u) => u == null ? null : (u.uid, u.isGuest)),
  );
  if (user == null || user.$2) return false;
  final username = await ref
      .watch(userProfileRepositoryProvider)
      .getUsername(user.$1);
  return username == null;
});
