import 'dart:convert';

import 'package:bookbloom/features/auth/auth_repository.dart';
import 'package:bookbloom/features/books/book.dart';
import 'package:bookbloom/features/books/book_repository.dart';
import 'package:bookbloom/features/focus/focus_running_pill.dart';
import 'package:bookbloom/features/focus/focus_session.dart';
import 'package:bookbloom/features/focus/focus_session_notifier.dart';
import 'package:bookbloom/features/focus/plant_labels.dart';
import 'package:bookbloom/features/settings/settings_notifier.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

/// Pumps a few frames (settle can't be used while the plant sways).
Future<void> frames(WidgetTester tester, [int ms = 600]) async {
  for (var i = 0; i < ms ~/ 100; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

final t0 = DateTime(2026, 12, 10, 10);

void main() {
  group('RunningFocus', () {
    test('pauses do not count as reading time', () {
      final run = RunningFocus(
        bookId: 'b',
        bookTitle: 'Dune',
        startPage: 3,
        plant: PlantType.flower,
        startedAt: t0,
        pausedTotal: const Duration(minutes: 2),
      );
      final now = t0.add(const Duration(minutes: 10));
      expect(run.elapsed(now), const Duration(minutes: 8));
      expect(run.stage(now), 2); // 8 of 15 min
      expect(run.stage(t0.add(const Duration(hours: 1))), 4);
      final back = RunningFocus.fromJson(
        jsonDecode(jsonEncode(run.toJson())) as Map<String, dynamic>,
      )!;
      expect(back.elapsed(now), run.elapsed(now));
      expect(back.plant, PlantType.flower);
      expect(back.startPage, 3);
    });

    test('formatTimer', () {
      expect(formatTimer(const Duration(minutes: 4, seconds: 5)), '04:05');
      expect(formatTimer(const Duration(hours: 1, seconds: 9)), '1:00:09');
    });

    test('the notifier saves, pauses, resumes and restores', () async {
      SharedPreferences.setMockInitialValues({});
      final sp = await SharedPreferences.getInstance();
      var now = t0;
      ProviderContainer make() => ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(sp),
          clockProvider.overrideWithValue(() => now),
        ],
      );
      final c = make();
      final n = c.read(focusSessionProvider.notifier);
      n.start(
        bookId: 'b',
        bookTitle: 'Dune',
        startPage: 10,
        plant: PlantType.bush,
      );
      now = now.add(const Duration(minutes: 5));
      n.pause();
      now = now.add(const Duration(minutes: 20));
      n.resume();
      now = now.add(const Duration(minutes: 1));
      expect(c.read(focusSessionProvider)!.elapsed(now).inMinutes, 6);
      c.dispose();

      // "Reload": a new container reads the timer back from the device.
      final c2 = make();
      final restored = c2.read(focusSessionProvider)!;
      expect(restored.bookTitle, 'Dune');
      expect(restored.elapsed(now).inMinutes, 6);
      c2.read(focusSessionProvider.notifier).clear();
      expect(sp.getString('focus.running'), isNull);
      c2.dispose();
    });
  });

  group('Focus screen', () {
    late FakeFirebaseFirestore db;
    late LocalAuthRepository auth;
    late BookRepository books;
    late DateTime now;

    setUp(() async {
      db = FakeFirebaseFirestore();
      auth = LocalAuthRepository();
      await auth.continueAsGuest();
      books = BookRepository(db, auth.currentUser!.uid);
      now = t0;
    });

    Future<void> open(WidgetTester tester, {Map<String, Object>? prefs}) async {
      await pumpApp(
        tester,
        auth: auth,
        firestore: db,
        prefs: prefs ?? const {'settings.locale': 'en'},
        overrides: [clockProvider.overrideWithValue(() => now)],
      );
      await tester.tap(find.text('Focus').last);
      await frames(tester);
    }

    Future<Book> addDune({int? pages = 300, int page = 40}) async {
      final b = await books.addBook(
        BookInfo(
          source: BookSource.manual,
          title: 'Dune',
          authors: const ['Frank Herbert'],
          pageCount: pages,
        ),
        BookStatus.reading,
      );
      return books.setCurrentPage(b, page);
    }

    testWidgets('the default plant from Settings is already picked', (
      tester,
    ) async {
      await addDune();
      await open(
        tester,
        prefs: const {'settings.locale': 'en', 'settings.defaultPlant': 'bush'},
      );
      await tester.ensureVisible(find.text('Start'));
      await tester.tap(find.text('Start'));
      await frames(tester);
      final sp = await SharedPreferences.getInstance();
      final running = jsonDecode(sp.getString('focus.running')!) as Map;
      expect(running['plant'], 'bush');
    });

    testWidgets('start, pause, finish: session saved and page moved', (
      tester,
    ) async {
      await addDune();
      await open(tester);
      expect(find.text('What are you reading?'), findsOneWidget);
      expect(find.text('Dune'), findsWidgets);
      // Starting page comes from the book's bookmark.
      expect(find.widgetWithText(TextFormField, '40'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel(RegExp('^Tree, ')));
      await tester.pump();
      await tester.ensureVisible(find.text('Start'));
      await tester.tap(find.text('Start'));
      await frames(tester);
      expect(find.text('00:00'), findsOneWidget);

      now = now.add(const Duration(minutes: 31, seconds: 5));
      await frames(tester, 1200);
      expect(find.text('31:05'), findsOneWidget);
      expect(find.text('29 more minutes to grow fully'), findsOneWidget);

      await tester.tap(find.text('Pause'));
      await frames(tester);
      expect(find.text('Paused'), findsWidgets);
      now = now.add(const Duration(minutes: 10));
      await frames(tester, 1200);
      expect(find.text('31:05'), findsOneWidget);
      await tester.tap(find.text('Resume'));
      await frames(tester);

      await tester.tap(find.text('Finish'));
      await frames(tester);
      expect(find.text('Which page did you stop on?'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField), '12');
      await tester.tap(find.text('Save'));
      await frames(tester);
      expect(find.text('Please enter page 40 or later.'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField), '75');
      await tester.tap(find.text('Save'));
      await frames(tester, 1500);

      final sessions = await db
          .collection('users/${auth.currentUser!.uid}/sessions')
          .get();
      expect(sessions.docs, hasLength(1));
      final s = sessions.docs.single.data();
      expect(s['minutes'], 31);
      expect(s['plantType'], 'tree');
      expect(s['plantStage'], 2);
      expect(s['startPage'], 40);
      expect(s['endPage'], 75);
      expect((await books.listBooks()).single.currentPage, 75);
      // Public total for "hours focused" on the profile.
      final me = await db.doc('users/${auth.currentUser!.uid}').get();
      expect(me.data()?['focusMinutes'], 31);

      // The garden opens with the new plant; the timer is gone.
      expect(find.text('Planted in your garden!'), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp('^Tree from ')), findsOneWidget);
      expect(find.text('1 plant'), findsNothing); // none fully grown yet
      expect(find.text('No plants yet'), findsOneWidget);
      expect(find.text('31 min'), findsOneWidget);
    });

    testWidgets('reaching the last page offers to mark the book as read', (
      tester,
    ) async {
      await addDune(pages: 50, page: 45);
      await open(tester);
      await tester.ensureVisible(find.text('Start'));
      await tester.tap(find.text('Start'));
      await frames(tester);
      now = now.add(const Duration(minutes: 16));
      await frames(tester, 1200);
      expect(
        find.text('Fully grown! Keep reading as long as you like.'),
        findsOneWidget,
      );
      await tester.tap(find.text('Finish'));
      await frames(tester);
      await tester.enterText(find.byType(TextFormField), '51');
      await tester.tap(find.text('Save'));
      await frames(tester);
      expect(find.text('This book has 50 pages.'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField), '50');
      await tester.tap(find.text('Save'));
      await frames(tester, 1500);
      expect(find.text('You reached the last page!'), findsOneWidget);
      await tester.tap(find.text('Mark as read'));
      await frames(tester, 1000);
      expect((await books.listBooks()).single.status, BookStatus.read);
      expect(find.text('1 plant'), findsOneWidget); // fully grown
    });

    testWidgets('the timer survives a reload and shows a pill elsewhere', (
      tester,
    ) async {
      final book = await addDune();
      final running = RunningFocus(
        bookId: book.id,
        bookTitle: 'Dune',
        startPage: 40,
        plant: PlantType.flower,
        startedAt: t0.subtract(const Duration(minutes: 3)),
      );
      await open(
        tester,
        prefs: {
          'settings.locale': 'en',
          'focus.running': jsonEncode(running.toJson()),
        },
      );
      expect(find.text('03:00'), findsOneWidget);
      expect(find.byType(FocusRunningPill), findsNothing);

      await tester.tap(find.text('Shelves').last);
      await frames(tester);
      expect(find.byTooltip(RegExp('^Focus running')), findsOneWidget);
      await tester.tap(find.byTooltip(RegExp('^Focus running')));
      await frames(tester);
      expect(find.text('Finish'), findsOneWidget);
    });

    testWidgets('no Reading book: pick one from Want to read', (tester) async {
      await books.addBook(
        const BookInfo(source: BookSource.manual, title: 'Emma'),
        BookStatus.want,
      );
      await open(tester);
      expect(
        find.textContaining('Nothing on your Reading shelf yet'),
        findsOneWidget,
      );
      await tester.tap(find.text('Start reading'));
      await frames(tester, 1000);
      expect((await books.listBooks()).single.status, BookStatus.reading);
      expect(find.text('Choose your plant'), findsOneWidget);
    });

    testWidgets('empty garden invites a first session', (tester) async {
      await open(tester);
      expect(
        find.text(
          'Add a book first, then come back to grow a plant while you read.',
        ),
        findsOneWidget,
      );
      await tester.tap(find.text('My garden'));
      await frames(tester);
      expect(find.textContaining('Your garden is waiting'), findsOneWidget);
    });

    testWidgets('fits a 320 px phone at 140% text', (tester) async {
      await addDune();
      await pumpApp(
        tester,
        auth: auth,
        firestore: db,
        size: const Size(320, 640),
        textScale: 1.4,
        overrides: [clockProvider.overrideWithValue(() => now)],
      );
      await tester.tap(find.text('Focus').last);
      await frames(tester);
      await tester.scrollUntilVisible(
        find.text('Start'),
        200,
        scrollable: find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.tap(find.text('Start'));
      await frames(tester);
      expect(find.text('Finish'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('wide screens show timer and garden side by side', (
      tester,
    ) async {
      await pumpApp(
        tester,
        auth: auth,
        firestore: db,
        size: const Size(1300, 900),
        overrides: [clockProvider.overrideWithValue(() => now)],
      );
      await tester.tap(find.text('Focus').last);
      await frames(tester);
      expect(find.text('Timer'), findsOneWidget);
      expect(find.text('My garden'), findsOneWidget);
      expect(find.byType(SegmentedButton<int>), findsNothing);
    });
  });
}
