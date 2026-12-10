import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/auth_providers.dart';
import '../../features/books/book_repository.dart';
import '../../features/books/book_search_api.dart';
import '../../features/focus/session_repository.dart';
import '../../features/friends/activity_repository.dart';
import '../../features/friends/follow_repository.dart';
import '../../features/profile/profile_repository.dart';

/// Overridden in main() with `FirebaseFirestore.instance`, and in tests with
/// a fake. Not available in demo mode (no Firebase project yet).
final firestoreProvider = Provider<FirebaseFirestore>(
  (ref) => throw StateError('Firestore is not configured (demo mode).'),
);

/// The signed-in person's uid. Data screens are only shown when signed in.
final currentUidProvider = Provider<String>((ref) {
  final uid = ref.watch(authStateProvider.select((a) => a.value?.uid));
  if (uid == null) throw StateError('Not signed in.');
  return uid;
});

final bookRepositoryProvider = Provider<BookRepository>(
  (ref) => BookRepository(
    ref.watch(firestoreProvider),
    ref.watch(currentUidProvider),
  ),
);

final sessionRepositoryProvider = Provider<SessionRepository>(
  (ref) => SessionRepository(
    ref.watch(firestoreProvider),
    ref.watch(currentUidProvider),
  ),
);

final followRepositoryProvider = Provider<FollowRepository>(
  (ref) => FollowRepository(
    ref.watch(firestoreProvider),
    ref.watch(currentUidProvider),
  ),
);

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => ProfileRepository(ref.watch(firestoreProvider)),
);

final activityRepositoryProvider = Provider<ActivityRepository>(
  (ref) => ActivityRepository(ref.watch(firestoreProvider)),
);

final bookSearchApiProvider = Provider<BookSearchApi>((ref) {
  final api = BookSearchApi();
  ref.onDispose(api.close);
  return api;
});

/// A number that goes up after every change to one kind of data.
///
/// Screens hold their Firestore future in state and only create a new one
/// when this number changes (spec §7.4), so FutureBuilder never refetches
/// on a plain rebuild.
class RefreshCounter extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state++;
}

/// Shelves, book details, profile favorites/recent.
final booksRefreshProvider = NotifierProvider<RefreshCounter, int>(
  RefreshCounter.new,
);

/// Garden and per-book session history.
final sessionsRefreshProvider = NotifierProvider<RefreshCounter, int>(
  RefreshCounter.new,
);

/// Profile header (name, top favorites).
final profileRefreshProvider = NotifierProvider<RefreshCounter, int>(
  RefreshCounter.new,
);

/// Following list and the friends feed (pull-to-refresh bumps this).
final friendsRefreshProvider = NotifierProvider<RefreshCounter, int>(
  RefreshCounter.new,
);
