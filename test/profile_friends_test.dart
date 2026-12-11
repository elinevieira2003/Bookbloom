import 'package:bookbloom/core/utils/relative_time.dart';
import 'package:bookbloom/features/auth/auth_repository.dart';
import 'package:bookbloom/features/auth/user_profile_repository.dart';
import 'package:bookbloom/features/books/book.dart';
import 'package:bookbloom/features/books/book_repository.dart';
import 'package:bookbloom/features/friends/activity_repository.dart';
import 'package:bookbloom/features/friends/follow_repository.dart';
import 'package:bookbloom/features/profile/profile_repository.dart';
import 'package:bookbloom/l10n/generated/app_localizations_en.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// Pumps a few frames (settle can hang on spinners).
Future<void> frames(WidgetTester tester, [int ms = 800]) async {
  for (var i = 0; i < ms ~/ 100; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

const leoUid = 'leo-uid';

/// Leo: a friend with one finished favorite book and 90 focus minutes.
Future<void> seedLeo(FakeFirebaseFirestore db) async {
  await db.doc('users/$leoUid').set({
    'displayName': 'Leo Lima',
    'searchName': 'leo lima',
    'username': 'leo_reads',
    'topFavorites': ['b1'],
    'focusMinutes': 90,
  });
  await db.doc('usernames/leo_reads').set({'uid': leoUid});
  final dune = Book.create(
    id: 'b1',
    info: const BookInfo(
      source: BookSource.manual,
      title: 'Dune',
      authors: ['Frank Herbert'],
    ),
    status: BookStatus.read,
    rating: 4.5,
  );
  await db.doc('users/$leoUid/books/b1').set(dune.toMap());
  await db.collection('activities').add({
    'actorUid': leoUid,
    'actorName': 'Leo Lima',
    'actorUsername': 'leo_reads',
    'type': 'finished',
    'bookTitle': 'Dune',
    'rating': 4.5,
    'createdAt': Timestamp.fromDate(
      // Minutes, not hours: "2 h ago" turns into "yesterday" just after
      // midnight and made this test fail at night.
      DateTime.now().subtract(const Duration(minutes: 20)),
    ),
  });
}

void main() {
  late FakeFirebaseFirestore db;
  late LocalAuthRepository auth;
  late LocalUserProfileRepository profiles;

  /// Signs in Ana, a member with the username "ana".
  Future<void> signInAna() async {
    await auth.createAccount('ana@example.com', 'secret1');
    final me = auth.currentUser!;
    await profiles.claimUsername(me, 'ana');
    await db.doc('users/${me.uid}').set({
      'displayName': 'Ana',
      'searchName': 'ana',
      'username': 'ana',
      'topFavorites': <String>[],
    });
    await db.doc('usernames/ana').set({'uid': me.uid});
  }

  Future<void> open(WidgetTester tester, String tab, {Size? size}) async {
    await pumpApp(
      tester,
      auth: auth,
      profiles: profiles,
      firestore: db,
      size: size ?? const Size(400, 900),
    );
    await tester.tap(find.text(tab).last);
    await frames(tester);
  }

  setUp(() {
    db = FakeFirebaseFirestore();
    auth = LocalAuthRepository();
    profiles = LocalUserProfileRepository();
  });

  group('repositories', () {
    test('find friends by @username or name prefix', () async {
      await seedLeo(db);
      final repo = ProfileRepository(db);
      expect((await repo.search('@leo_reads')).single.uid, leoUid);
      expect((await repo.search('Leo')).single.uid, leoUid);
      expect((await repo.search('leo l')).single.uid, leoUid);
      expect(await repo.search('zed'), isEmpty);
    });

    test('read counts and focus minutes', () async {
      await seedLeo(db);
      final repo = ProfileRepository(db);
      final c = await repo.readCounts(leoUid, now: DateTime.now());
      expect(c.total, 1);
      expect(c.thisYear, 1);
      await repo.addFocusMinutes(leoUid, 30);
      expect((await repo.getProfile(leoUid))!.focusMinutes, 120);
    });

    test('the feed reads more than 30 friends in chunks', () async {
      final repo = ActivityRepository(db);
      final uids = [for (var i = 0; i < 35; i++) 'u$i'];
      for (final uid in ['u0', 'u34']) {
        await db.collection('activities').add({
          'actorUid': uid,
          'actorName': uid,
          'type': 'started',
          'bookTitle': 'Book of $uid',
          'createdAt': Timestamp.fromDate(
            uid == 'u0' ? DateTime(2026, 1, 1) : DateTime(2026, 2, 1),
          ),
        });
      }
      final feed = await repo.feed(uids);
      expect(feed.map((a) => a.actorUid), ['u34', 'u0']); // newest first
    });

    test('relative times', () async {
      await initializeDateFormatting('en');
      final l10n = AppLocalizationsEn();
      final now = DateTime(2026, 12, 10, 15);
      String rel(DateTime t) => relativeTime(l10n, t, now, 'en');
      expect(rel(now), 'just now');
      expect(rel(now.subtract(const Duration(minutes: 5))), '5 min ago');
      expect(rel(now.subtract(const Duration(hours: 3))), '3 h ago');
      expect(rel(DateTime(2026, 12, 9, 20)), 'yesterday');
      expect(rel(DateTime(2026, 12, 6)), '4 days ago');
      expect(rel(DateTime(2026, 10, 1)), 'Oct 1, 2026');
    });
  });

  testWidgets('find Leo, follow him, see his activity, open his profile', (
    tester,
  ) async {
    await seedLeo(db);
    await signInAna();
    await open(tester, 'Friends');
    expect(
      find.text('Follow friends to see what they\'re reading.'),
      findsOneWidget,
    );
    expect(find.text('Following (0)'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'leo');
    await frames(tester, 1000);
    // Only the @username is shown, never the stored name.
    expect(find.text('@leo_reads'), findsOneWidget);
    expect(find.text('Leo Lima'), findsNothing);
    await tester.tap(find.text('Follow'));
    await frames(tester, 1000);
    final me = auth.currentUser!.uid;
    expect((await db.doc('users/$me/following/$leoUid').get()).exists, isTrue);
    // Leo can now see Ana among his followers.
    expect((await db.doc('users/$leoUid/followers/$me').get()).exists, isTrue);
    expect(find.text('Following (1)'), findsOneWidget);
    expect(find.text("You're following @leo_reads."), findsOneWidget);

    // The feed shows Leo's activity.
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is RichText && w.text.toPlainText() == '@leo_reads finished Dune',
      ),
      findsOneWidget,
    );
    expect(find.text('20 min ago'), findsOneWidget);

    // Clear the search, then tap the feed row → Leo's profile.
    await tester.tap(find.byTooltip('Clear search'));
    await frames(tester);
    await tester.tap(find.text('20 min ago'));
    await frames(tester, 1200);
    expect(find.text('@leo_reads'), findsWidgets);
    expect(find.text('Following'), findsOneWidget);
    expect(find.text('1.5 h'), findsOneWidget);
    expect(find.bySemanticsLabel('Favorite 1: Dune'), findsOneWidget);
    expect(find.bySemanticsLabel('Read this year: 1'), findsOneWidget);
    expect(find.bySemanticsLabel('Books read: 1'), findsOneWidget);

    // Unfollow, then Undo.
    await tester.tap(find.text('Following'));
    await frames(tester);
    expect((await db.doc('users/$me/following/$leoUid').get()).exists, isFalse);
    expect((await db.doc('users/$leoUid/followers/$me').get()).exists, isFalse);
    expect(find.text('Follow'), findsOneWidget);
    await tester.tap(find.text('Undo'));
    await frames(tester);
    expect((await db.doc('users/$me/following/$leoUid').get()).exists, isTrue);
  });

  testWidgets('an unknown @username shows a friendly message', (tester) async {
    await signInAna();
    await open(tester, 'Friends');
    await tester.enterText(find.byType(TextField), '@nobody_here');
    await frames(tester, 1000);
    expect(
      find.text('No one found. Check the @username and try again.'),
      findsOneWidget,
    );
  });

  testWidgets('own profile: pick favorites, reorder, stats', (tester) async {
    await signInAna();
    final me = auth.currentUser!.uid;
    final books = BookRepository(db, me);
    for (final t in ['Emma', 'Circe']) {
      await books.addBook(
        BookInfo(source: BookSource.manual, title: t),
        BookStatus.read,
        rating: 4,
      );
    }
    await open(tester, 'Profile');
    // Only "@ana": the name stays hidden and is replaced on the account.
    expect(find.text('Ana'), findsNothing);
    expect(find.text('@ana'), findsOneWidget);
    expect((await db.doc('users/$me').get()).data()!['displayName'], 'ana');
    expect(find.bySemanticsLabel('Books read: 2'), findsOneWidget);
    expect(find.bySemanticsLabel('Add a favorite book'), findsNWidgets(4));

    // Empty slot → picker → Emma.
    await tester.tap(find.bySemanticsLabel('Add a favorite book').first);
    await frames(tester);
    expect(find.text('Pick a favorite'), findsOneWidget);
    await tester.tap(find.text('Emma').last);
    await frames(tester, 1000);
    expect(find.bySemanticsLabel('Favorite 1: Emma'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Add a favorite book').first);
    await frames(tester);
    await tester.tap(find.text('Circe').last);
    await frames(tester, 1000);
    expect(find.bySemanticsLabel('Favorite 2: Circe'), findsOneWidget);

    // Edit: move Circe up with the button (no dragging needed), save.
    await tester.tap(find.text('Edit'));
    await frames(tester);
    await tester.tap(find.byTooltip('Move up').last);
    await frames(tester);
    await tester.tap(find.text('Save'));
    await frames(tester, 1000);
    expect(find.text('Favorites saved'), findsOneWidget);
    final doc = await db.doc('users/$me').get();
    final ids = (doc.data()!['topFavorites'] as List).cast<String>();
    final titles = [for (final id in ids) (await books.getBook(id))!.title];
    expect(titles, ['Circe', 'Emma']);
    expect(find.bySemanticsLabel('Favorite 1: Circe'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('guests see why Friends needs an account', (tester) async {
    await auth.continueAsGuest();
    await open(tester, 'Friends');
    expect(find.text('Friends need an account'), findsOneWidget);
    await tester.tap(find.text('Profile').last);
    await frames(tester);
    expect(
      find.textContaining('Create an account to get a public profile'),
      findsOneWidget,
    );
    await tester.tap(find.text('Create account').first);
    await frames(tester, 1000);
    expect(find.text('Continue without account'), findsNothing);
    expect(find.byType(TextFormField), findsWidgets); // the login form
  });

  testWidgets('fits a 320 px phone at 140% text', (tester) async {
    await seedLeo(db);
    await signInAna();
    await db.doc('users/${auth.currentUser!.uid}/following/$leoUid').set({
      'followedAt': Timestamp.now(),
    });
    await pumpApp(
      tester,
      auth: auth,
      profiles: profiles,
      firestore: db,
      size: const Size(320, 700),
      textScale: 1.4,
    );
    await tester.tap(find.text('Friends').last);
    await frames(tester, 1000);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Profile').last);
    await frames(tester, 1000);
    expect(tester.takeException(), isNull);
  });

  testWidgets('wide screens: profile and friends in two columns', (
    tester,
  ) async {
    await seedLeo(db);
    await signInAna();
    await open(tester, 'Friends', size: const Size(1300, 900));
    expect(find.text('What your friends are reading'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('followers list and "new follower" notice', (tester) async {
    await seedLeo(db);
    await signInAna();
    final me = auth.currentUser!.uid;
    // Leo follows Ana (as his app would write it).
    await db.doc('users/$leoUid/following/$me').set({
      'followedAt': Timestamp.fromDate(
        DateTime.now().subtract(const Duration(minutes: 30)),
      ),
    });
    await db.doc('users/$me/followers/$leoUid').set({
      'followedAt': Timestamp.fromDate(
        DateTime.now().subtract(const Duration(minutes: 30)),
      ),
    });
    await open(tester, 'Friends');

    expect(find.text('New followers'), findsOneWidget);
    expect(find.text('@leo_reads'), findsOneWidget);
    expect(find.text('Started following you · 30 min ago'), findsOneWidget);
    expect(find.text('Followers (1)'), findsOneWidget);
    expect(find.text('Following (0)'), findsOneWidget);

    // Follow back from the notice.
    await tester.tap(find.text('Follow back'));
    await frames(tester, 1000);
    expect((await db.doc('users/$me/following/$leoUid').get()).exists, isTrue);
    expect(find.text('Following (1)'), findsOneWidget);

    // "Got it" hides the notice; the followers list still has Leo.
    await tester.tap(find.text('Got it'));
    await frames(tester);
    expect(find.text('New followers'), findsNothing);
    await tester.tap(find.text('Followers (1)'));
    await frames(tester);
    expect(find.text('@leo_reads'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  test('older follows get their follower document', () async {
    await db.doc('users/me/following/$leoUid').set({
      'followedAt': Timestamp.fromDate(DateTime(2026, 5, 1)),
    });
    final repo = FollowRepository(db, 'me');
    await repo.addMissingFollowerDocs();
    final doc = await db.doc('users/$leoUid/followers/me').get();
    expect(
      (doc.data()!['followedAt'] as Timestamp).toDate(),
      DateTime(2026, 5, 1),
    );
    expect(await FollowRepository(db, leoUid).followers(), [
      (uid: 'me', followedAt: DateTime(2026, 5, 1)),
    ]);
  });
}
