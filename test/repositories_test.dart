import 'package:bookbloom/core/data/data_providers.dart';
import 'package:bookbloom/core/widgets/data_future_builder.dart';
import 'package:bookbloom/core/widgets/state_views.dart';
import 'package:bookbloom/features/books/book.dart';
import 'package:bookbloom/features/books/book_repository.dart';
import 'package:bookbloom/features/focus/focus_session.dart';
import 'package:bookbloom/features/focus/session_repository.dart';
import 'package:bookbloom/features/friends/activity.dart';
import 'package:bookbloom/features/friends/activity_repository.dart';
import 'package:bookbloom/features/friends/follow_repository.dart';
import 'package:bookbloom/features/profile/profile_repository.dart';
import 'package:bookbloom/l10n/generated/app_localizations.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const dune = BookInfo(
  source: BookSource.google,
  title: 'Dune',
  authors: ['Frank Herbert'],
  pageCount: 400,
);

void main() {
  late FakeFirebaseFirestore db;
  setUp(() => db = FakeFirebaseFirestore());

  group('BookRepository', () {
    test(
      'add, list, change status, rate, favorite, progress, delete',
      () async {
        final repo = BookRepository(db, 'u1');
        final added = await repo.addBook(dune, BookStatus.want);
        await repo.addBook(
          const BookInfo(source: BookSource.manual, title: 'Emma'),
          BookStatus.read,
          rating: 4,
        );
        final list = await repo.listBooks();
        expect(list.map((b) => b.title), containsAll(['Dune', 'Emma']));

        final stored = (await repo.getBook(added.id))!;
        expect(stored.spine, added.spine);

        var b = await repo.changeStatus(stored, BookStatus.reading);
        expect(b.startedAt, isNotNull);
        b = await repo.setCurrentPage(b, 999);
        expect(b.currentPage, 400);
        b = await repo.setRating(b, 3.6);
        b = await repo.setFavorite(b, true);

        final again = (await repo.getBook(added.id))!;
        expect(again.status, BookStatus.reading);
        expect(again.rating, 3.5);
        expect(again.favorite, isTrue);
        expect(again.currentPage, 400);

        await repo.deleteBook(added.id);
        expect(await repo.getBook(added.id), isNull);
        // Undo = save it back.
        await repo.saveBook(again);
        expect((await repo.getBook(added.id))!.title, 'Dune');
      },
    );
  });

  test('SessionRepository lists newest first and per book', () async {
    final repo = SessionRepository(db, 'u1');
    FocusSession s(String book, int minute) => FocusSession(
      id: '',
      bookId: book,
      bookTitle: book,
      startPage: 0,
      endPage: 10,
      minutes: 15,
      plantType: PlantType.flower,
      plantStage: 4,
      startedAt: DateTime(2026, 1, 1, 10, minute),
      endedAt: DateTime(2026, 1, 1, 11, minute),
    );
    await repo.addSession(s('a', 1));
    await repo.addSession(s('b', 2));
    final saved = await repo.addSession(s('a', 3));
    expect(saved.id, isNotEmpty);
    final all = await repo.listSessions();
    expect(all.map((x) => x.endedAt.minute), [3, 2, 1]);
    final forA = await repo.sessionsForBook('a');
    expect(forA.map((x) => x.endedAt.minute), [3, 1]);
  });

  test(
    'ProfileRepository: username lookup, search, favorites, recent',
    () async {
      await db.collection('users').doc('ana').set({
        'displayName': 'Ana Souza',
        'searchName': 'ana souza',
        'username': 'ana',
        'topFavorites': [],
      });
      await db.collection('usernames').doc('ana').set({'uid': 'ana'});
      await db.collection('users').doc('anon').set({
        'displayName': 'Annie',
        'searchName': 'annie',
      });
      final repo = ProfileRepository(db);
      expect((await repo.findByUsername('@Ana'))!.uid, 'ana');
      expect(await repo.findByUsername('nobody'), isNull);

      final found = await repo.search('an');
      expect(found.map((p) => p.uid), ['ana']); // no @username → not listed

      final books = BookRepository(db, 'ana');
      final ids = <String>[];
      for (final t in ['A', 'B', 'C']) {
        final b = await books.addBook(
          BookInfo(source: BookSource.manual, title: t),
          BookStatus.read,
        );
        ids.add(b.id);
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      await repo.setTopFavorites('ana', [ids[2], 'missing', ids[0]]);
      final profile = (await repo.getProfile('ana'))!;
      final favs = await repo.getTopFavoriteBooks(profile);
      expect(favs.map((b) => b.title), ['C', 'A']);

      final recent = await repo.recentlyRead('ana', limit: 2);
      expect(recent.map((b) => b.title), ['C', 'B']);
    },
  );

  test('FollowRepository follows, ignores self, unfollows', () async {
    final repo = FollowRepository(db, 'me');
    await repo.follow('ana');
    await repo.follow('me');
    expect(await repo.followingIds(), ['ana']);
    expect(await repo.isFollowing('ana'), isTrue);
    await repo.unfollow('ana');
    expect(await repo.followingIds(), isEmpty);
  });

  group('ActivityRepository', () {
    test('feed merges chunks of 30, newest first, max 50', () async {
      final uids = List.generate(65, (i) => 'u$i');
      for (var i = 0; i < 65; i++) {
        await db
            .collection('activities')
            .add(
              Activity(
                id: '',
                actorUid: uids[i],
                actorName: 'User $i',
                type: ActivityType.started,
                bookTitle: 'Book $i',
                createdAt: DateTime(2026, 1, 1).add(Duration(minutes: i)),
              ).toMap(),
            );
      }
      final feed = await ActivityRepository(db).feed(uids);
      expect(feed, hasLength(50));
      expect(feed.first.actorUid, 'u64');
      expect(feed.last.actorUid, 'u15');
      expect(await ActivityRepository(db).feed(const []), isEmpty);
    });

    test('short sessions are not posted', () async {
      final repo = ActivityRepository(db);
      const me = (uid: 'me', name: 'Me', username: 'me');
      await repo.record(
        actor: me,
        type: ActivityType.session,
        bookTitle: 'Dune',
        minutes: 3,
      );
      await repo.record(
        actor: me,
        type: ActivityType.session,
        bookTitle: 'Dune',
        minutes: 30,
      );
      final docs = (await db.collection('activities').get()).docs;
      expect(docs, hasLength(1));
      expect(docs.single['minutes'], 30);
    });

    test('typeForChange picks the right event', () {
      final b = Book.create(id: '1', info: dune, status: BookStatus.want);
      expect(
        ActivityRepository.typeForChange(b, b.withStatus(BookStatus.reading)),
        ActivityType.started,
      );
      expect(
        ActivityRepository.typeForChange(b, b.withStatus(BookStatus.read)),
        ActivityType.finished,
      );
      expect(
        ActivityRepository.typeForChange(b, b.copyWith(favorite: true)),
        ActivityType.favorited,
      );
      expect(
        ActivityRepository.typeForChange(b, b.copyWith(rating: () => 4)),
        ActivityType.rated,
      );
      expect(
        ActivityRepository.typeForChange(b, b.withStatus(BookStatus.want)),
        isNull,
      );
    });
  });

  group('DataFutureBuilder', () {
    Future<void> pump(
      WidgetTester tester,
      Future<List<String>> Function() load,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Consumer(
                builder: (context, ref, _) => Column(
                  children: [
                    TextButton(
                      onPressed: () =>
                          ref.read(booksRefreshProvider.notifier).bump(),
                      child: const Text('bump'),
                    ),
                    Expanded(
                      child: DataFutureBuilder<List<String>>(
                        load: load,
                        refresh: booksRefreshProvider,
                        isEmpty: (d) => d.isEmpty,
                        empty: (_) => const Text('nothing here'),
                        builder: (_, d) => Text(d.join(',')),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    testWidgets('loads once, reloads only when the counter bumps', (
      tester,
    ) async {
      var calls = 0;
      final data = <String>[];
      await pump(tester, () async {
        calls++;
        await Future<void>.delayed(const Duration(milliseconds: 50));
        return List.of(data);
      });
      expect(find.byType(LoadingSkeleton), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 60));
      expect(find.text('nothing here'), findsOneWidget);
      expect(calls, 1);

      // A plain rebuild does not refetch.
      await tester.pump();
      expect(calls, 1);

      data.add('Dune');
      await tester.tap(find.text('bump'));
      await tester.pump(); // builds with the new future
      await tester.pump(const Duration(milliseconds: 60));
      await tester.pump();
      expect(calls, 2);
      expect(find.text('Dune'), findsOneWidget);
    });

    testWidgets('error shows a friendly message and Retry works', (
      tester,
    ) async {
      var fail = true;
      await pump(tester, () async {
        if (fail) throw Exception('permission-denied');
        return ['ok'];
      });
      await tester.pumpAndSettle();
      expect(find.byType(ErrorState), findsOneWidget);
      expect(find.textContaining('permission'), findsNothing);

      fail = false;
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(find.text('ok'), findsOneWidget);
    });
  });
}
