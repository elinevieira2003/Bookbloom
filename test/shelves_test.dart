import 'dart:convert';

import 'package:bookbloom/features/auth/auth_repository.dart';
import 'package:bookbloom/features/auth/user_profile_repository.dart';
import 'package:bookbloom/features/books/book.dart';
import 'package:bookbloom/features/books/book_details_screen.dart';
import 'package:bookbloom/features/books/book_repository.dart';
import 'package:bookbloom/features/books/book_search_api.dart';
import 'package:bookbloom/features/books/rating_widgets.dart';
import 'package:bookbloom/features/books/search_screen.dart';
import 'package:bookbloom/features/shelves/book_spine.dart';
import 'package:bookbloom/features/shelves/spine_painter.dart';
import 'package:bookbloom/features/shelves/spine_style.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

BookSearchApi fakeSearch() => BookSearchApi(
  client: MockClient(
    (req) async => http.Response(
      jsonEncode({
        'items': [
          {
            'id': 'g1',
            'volumeInfo': {
              'title': 'Dom Casmurro',
              'authors': ['Machado de Assis'],
              'pageCount': 256,
              'publishedDate': '1899',
            },
          },
        ],
      }),
      200,
      headers: {'content-type': 'application/json; charset=utf-8'},
    ),
  ),
);

/// Pumps a few frames (settle can't be used while spinners animate).
Future<void> frames(WidgetTester tester, [int ms = 600]) async {
  for (var i = 0; i < ms ~/ 100; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Finder spineOf(String title) =>
    find.bySemanticsLabel(RegExp('^${RegExp.escape(title)}, '));

void main() {
  testWidgets('empty shelves explain what to do', (tester) async {
    await pumpApp(tester);
    expect(find.text('Reading'), findsOneWidget);
    expect(find.text('Want to read'), findsOneWidget);
    expect(find.text('Read'), findsOneWidget);
    expect(
      find.text("Your shelf is empty — add the book you're reading now."),
      findsOneWidget,
    );
    // FAB + one button per empty shelf.
    expect(find.text('Add book'), findsNWidgets(4));
  });

  testWidgets('books stand on the right shelves', (tester) async {
    final db = FakeFirebaseFirestore();
    final auth = LocalAuthRepository();
    await auth.continueAsGuest();
    final repo = BookRepository(db, auth.currentUser!.uid);
    await repo.addBook(
      const BookInfo(
        source: BookSource.manual,
        title: 'Dune',
        authors: ['Frank Herbert'],
      ),
      BookStatus.reading,
    );
    await repo.addBook(
      const BookInfo(source: BookSource.manual, title: 'Emma'),
      BookStatus.read,
    );
    await pumpApp(tester, auth: auth, firestore: db);
    expect(find.byType(BookSpine), findsNWidgets(2));
    expect(find.text('1 book'), findsNWidgets(2));
    expect(find.text('No books'), findsOneWidget);
    expect(
      find.bySemanticsLabel('Dune by Frank Herbert, Reading, 0%'),
      findsOneWidget,
    );
  });

  testWidgets('add a book in 3 taps (Want to read is preselected)', (
    tester,
  ) async {
    final db = FakeFirebaseFirestore();
    final auth = await pumpApp(tester, firestore: db, search: fakeSearch());
    await tester.tap(find.byType(FloatingActionButton)); // tap 1
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'dom casmurro');
    await frames(tester, 900);
    await tester.tap(find.text('Dom Casmurro').first); // tap 2
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Add')); // tap 3
    await tester.pumpAndSettle();
    final docs = await db
        .collection('users/${auth.currentUser!.uid}/books')
        .get();
    expect(docs.docs.single['status'], 'want');
  });

  testWidgets('pick a shelf, nothing is saved until Add, then undo', (
    tester,
  ) async {
    final db = FakeFirebaseFirestore();
    final auth = await pumpApp(tester, firestore: db, search: fakeSearch());

    await tester.tap(find.byType(FloatingActionButton)); // tap 1
    await tester.pumpAndSettle();
    expect(find.byType(SearchScreen), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'dom casmurro');
    await frames(tester, 900);
    expect(find.text('Dom Casmurro'), findsWidgets);
    expect(find.text('1899 · 256 pages'), findsOneWidget);

    await tester.tap(find.text('Dom Casmurro').first); // tap 2
    await tester.pumpAndSettle();
    expect(find.text('Add to shelf'), findsOneWidget);
    // Picking a shelf only selects it.
    await tester.tap(find.text('Reading').last);
    await tester.pumpAndSettle();
    expect(find.text('Add to shelf'), findsOneWidget);
    expect(
      (await db.collection('users/${auth.currentUser!.uid}/books').get()).docs,
      isEmpty,
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pumpAndSettle();

    expect(find.byType(BookSpine), findsOneWidget);
    expect(find.textContaining('is on your Reading shelf'), findsOneWidget);
    final docs = await db
        .collection('users/${auth.currentUser!.uid}/books')
        .get();
    expect(docs.docs.single['status'], 'reading');

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.byType(BookSpine), findsNothing);
  });

  testWidgets('manual add when the book is not found', (tester) async {
    await pumpApp(tester, search: fakeSearch());
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Can't find it? Add manually"));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter the title.'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Title'),
      'My Grandma\'s Recipes',
    );
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pumpAndSettle();
    expect(find.byType(BookSpine), findsOneWidget);
  });

  testWidgets('details: move, rate, favorite, delete with undo', (
    tester,
  ) async {
    final db = FakeFirebaseFirestore();
    final auth = LocalAuthRepository();
    await auth.createAccount('ana@example.com', 'secret1');
    final profiles = LocalUserProfileRepository();
    await profiles.claimUsername(auth.currentUser!, 'ana');
    final repo = BookRepository(db, auth.currentUser!.uid);
    await repo.addBook(
      const BookInfo(
        source: BookSource.manual,
        title: 'Dune',
        authors: ['Frank Herbert'],
        pageCount: 400,
      ),
      BookStatus.want,
    );
    await pumpApp(tester, auth: auth, profiles: profiles, firestore: db);

    await tester.tap(find.byType(BookSpine));
    await tester.pumpAndSettle();
    expect(find.byType(BookDetailsScreen), findsOneWidget);

    // Move to Reading → progress and focus button appear; event posted.
    await tester.tap(
      find.widgetWithText(SegmentedButton<BookStatus>, 'Reading'),
    );
    await tester.pumpAndSettle();
    expect(find.text('Moved to Reading.'), findsOneWidget);
    expect(find.text('Page 0 of 400'), findsOneWidget);
    expect(find.text('Start focus session'), findsOneWidget);

    // Rate 4 stars (tap the 4th star) and favorite.
    final stars = tester.getRect(find.byType(StarRating));
    await tester.tapAt(
      Offset(stars.left + stars.width * 0.75, stars.center.dy),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Add to favorites'));
    await tester.pumpAndSettle();

    final book = (await repo.listBooks()).single;
    expect(book.status, BookStatus.reading);
    expect(book.rating, 4.0);
    expect(book.favorite, isTrue);
    expect(book.startedAt, isNotNull);

    final events = (await db.collection('activities').get()).docs
        .map((d) => d['type'])
        .toList();
    expect(events, containsAll(['started', 'rated', 'favorited']));

    // Delete → back on the shelves → Undo brings it back.
    await tester.pump(const Duration(seconds: 5)); // let snackbars go away
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Remove this book'), 200);
    await tester.tap(find.text('Remove this book'));
    await tester.pumpAndSettle();
    expect(find.byType(BookSpine), findsNothing);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.byType(BookSpine), findsOneWidget);
  });

  testWidgets('guests never post to the friends feed', (tester) async {
    final db = FakeFirebaseFirestore();
    final auth = LocalAuthRepository();
    await auth.continueAsGuest();
    await BookRepository(db, auth.currentUser!.uid).addBook(
      const BookInfo(source: BookSource.manual, title: 'Emma'),
      BookStatus.want,
    );
    await pumpApp(tester, auth: auth, firestore: db);
    await tester.tap(find.byType(BookSpine));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(SegmentedButton<BookStatus>, 'Read'));
    await tester.pumpAndSettle();
    expect((await db.collection('activities').get()).docs, isEmpty);
  });

  testWidgets('shelves fit 320 px at 140% text', (tester) async {
    final db = FakeFirebaseFirestore();
    final auth = LocalAuthRepository();
    await auth.continueAsGuest();
    final repo = BookRepository(db, auth.currentUser!.uid);
    for (var i = 0; i < 8; i++) {
      await repo.addBook(
        BookInfo(
          source: BookSource.manual,
          title: 'A long book title $i',
          pageCount: 100 * i,
        ),
        BookStatus.values[i % 3],
      );
    }
    await pumpApp(
      tester,
      auth: auth,
      firestore: db,
      size: const Size(320, 640),
      textScale: 1.4,
    );
    expect(tester.takeException(), isNull);
    expect(find.byType(BookSpine), findsWidgets);

    // Book details and search fit too.
    await tester.tap(find.byType(BookSpine).first);
    await frames(tester);
    expect(find.byType(BookDetailsScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byTooltip('Back'));
    await frames(tester);
    await tester.tap(find.byType(FloatingActionButton));
    await frames(tester);
    expect(find.byType(SearchScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('every motif and color paints without errors', (tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Wrap(
          children: [
            for (final motif in SpineMotif.values)
              for (var c = 0; c < 10; c++)
                CustomPaint(
                  size: const Size(36, 140),
                  painter: SpinePainter(
                    style: SpineStyle(
                      colorIndex: c,
                      motif: motif,
                      heightFactor: 1,
                    ),
                    title: 'A very long title that must be cut',
                    author: 'Some Author',
                    progress: c / 10,
                    favorite: c.isEven,
                  ),
                ),
          ],
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
