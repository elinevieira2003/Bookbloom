import 'package:bookbloom/features/auth/auth_repository.dart';
import 'package:bookbloom/features/books/book.dart';
import 'package:bookbloom/features/books/book_repository.dart';
import 'package:bookbloom/features/shelves/book_spine.dart';
import 'package:bookbloom/features/shelves/shelf_list_screen.dart';
import 'package:bookbloom/features/shelves/spine_style.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Book _book(String id, {int? order, int day = 1}) => Book(
  id: id,
  info: BookInfo(source: BookSource.manual, title: id),
  status: BookStatus.want,
  spine: SpineStyle.fromTitle(id),
  addedAt: DateTime(2026, 1, day),
  shelfOrder: order,
);

Future<void> frames(WidgetTester tester, [int ms = 600]) async {
  for (var i = 0; i < ms ~/ 100; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Three books on "Want to read", in the order A, B, C.
Future<(FakeFirebaseFirestore, LocalAuthRepository, BookRepository)>
_seed() async {
  final db = FakeFirebaseFirestore();
  final auth = LocalAuthRepository();
  await auth.continueAsGuest();
  final repo = BookRepository(db, auth.currentUser!.uid);
  final books = <Book>[];
  for (final t in ['A', 'B', 'C']) {
    books.add(
      await repo.addBook(
        BookInfo(source: BookSource.manual, title: t, pageCount: 300),
        BookStatus.want,
      ),
    );
  }
  await repo.reorderShelf(books);
  return (db, auth, repo);
}

Future<List<String>> _order(BookRepository repo) async => sortForShelf(
  (await repo.listBooks()).where((b) => b.status == BookStatus.want),
).map((b) => b.title).toList();

List<String> _spineTitles(WidgetTester tester) => tester
    .widgetList<BookSpine>(find.byType(BookSpine))
    .map((s) => s.book.title)
    .toList();

void main() {
  group('shelf order', () {
    test('new books first (newest first), then the saved order', () {
      final sorted = sortForShelf([
        _book('b', order: 1),
        _book('old', day: 1),
        _book('a', order: 0),
        _book('new', day: 5),
      ]);
      expect(sorted.map((b) => b.id), ['new', 'old', 'a', 'b']);
    });

    test('moveInShelf takes a book out and puts it back', () {
      final list = [_book('a'), _book('b'), _book('c')];
      expect(moveInShelf(list, list[0], 2).map((b) => b.id), ['b', 'c', 'a']);
      expect(moveInShelf(list, list[2], 0).map((b) => b.id), ['c', 'a', 'b']);
    });

    test('order is saved, and a book moved to another shelf goes first', () {
      final b = _book('a', order: 3);
      expect(Book.fromMap('a', b.toMap()).shelfOrder, 3);
      expect(b.withStatus(BookStatus.reading).shelfOrder, isNull);
      expect(b.withStatus(BookStatus.want).shelfOrder, 3);
      expect(b.copyWith(favorite: true).shelfOrder, 3);
    });
  });

  testWidgets('drag a book to a new place on a wide shelf, then undo', (
    tester,
  ) async {
    final (db, auth, repo) = await _seed();
    await pumpApp(
      tester,
      auth: auth,
      firestore: db,
      size: const Size(1200, 800),
    );
    expect(_spineTitles(tester), ['A', 'B', 'C']);

    Finder spine(String t) =>
        find.byWidgetPredicate((w) => w is BookSpine && w.book.title == t);
    final from = tester.getCenter(spine('C'));
    final to = tester.getCenter(spine('A'));
    final gesture = await tester.startGesture(from);
    await tester.pump();
    for (var i = 1; i <= 10; i++) {
      await gesture.moveTo(Offset.lerp(from, to, i / 10)!);
      await tester.pump(const Duration(milliseconds: 30));
    }
    await frames(tester, 300);
    await gesture.up();
    await frames(tester);

    expect(_spineTitles(tester), ['C', 'A', 'B']);
    expect(await _order(repo), ['C', 'A', 'B']);
    expect(find.text('New order saved.'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await frames(tester);
    expect(_spineTitles(tester), ['A', 'B', 'C']);
    expect(await _order(repo), ['A', 'B', 'C']);
  });

  testWidgets('screen readers can move a book left and right', (tester) async {
    final (db, auth, repo) = await _seed();
    await pumpApp(tester, auth: auth, firestore: db);

    Map<CustomSemanticsAction, VoidCallback> actionsOf(String t) => tester
        .widgetList<BookSpine>(find.byType(BookSpine))
        .firstWhere((s) => s.book.title == t)
        .customActions!;
    String labels(String t) =>
        actionsOf(t).keys.map((a) => a.label).join(' / ');

    expect(labels('A'), 'Move right');
    expect(labels('B'), 'Move left / Move right');
    expect(labels('C'), 'Move left');

    actionsOf('A').entries.single.value();
    await frames(tester);
    expect(_spineTitles(tester), ['B', 'A', 'C']);
    expect(await _order(repo), ['B', 'A', 'C']);
  });

  testWidgets('"See all" list moves books with the arrows', (tester) async {
    final (db, auth, repo) = await _seed();
    await pumpApp(tester, auth: auth, firestore: db);
    GoRouter.of(tester.element(find.byType(BookSpine).first))
        .push('/shelves/want');
    await frames(tester);
    expect(find.byType(ShelfListScreen), findsOneWidget);
    expect(
      find.text(
        'Long-press a book and drag it to change its place, '
        'or use the arrows.',
      ),
      findsOneWidget,
    );

    // C up twice → C, A, B.
    final ups = find.byTooltip('Move up');
    await tester.tap(ups.at(2));
    await frames(tester);
    await tester.tap(ups.at(1));
    await frames(tester);
    expect(await _order(repo), ['C', 'A', 'B']);

    // A down once → C, B, A.
    await tester.tap(find.byTooltip('Move down').at(1));
    await frames(tester);
    expect(await _order(repo), ['C', 'B', 'A']);
    expect(tester.takeException(), isNull);
  });
}
