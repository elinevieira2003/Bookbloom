import 'package:bookbloom/core/utils/hashing.dart';
import 'package:bookbloom/features/books/book.dart';
import 'package:bookbloom/features/focus/focus_session.dart';
import 'package:bookbloom/features/friends/activity.dart';
import 'package:bookbloom/features/profile/user_profile.dart';
import 'package:bookbloom/features/shelves/spine_style.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('stableHash', () {
    test('matches the FNV-1a reference values', () {
      expect(stableHash(''), 0x811c9dc5);
      expect(stableHash('a'), 0xe40c292c);
      expect(stableHash('foobar'), 0xbf9cf968);
    });
  });

  group('SpineStyle', () {
    test('same title gives the same spine every time', () {
      final a = SpineStyle.fromTitle('Dom Casmurro');
      final b = SpineStyle.fromTitle('  dom casmurro ');
      expect(a, b);
    });

    test('values stay in range for many titles', () {
      final motifs = <SpineMotif>{};
      final colors = <int>{};
      for (var i = 0; i < 500; i++) {
        final s = SpineStyle.fromTitle('Book number $i');
        expect(s.colorIndex, inInclusiveRange(0, 9));
        expect(s.heightFactor, inInclusiveRange(0.82, 1.0));
        motifs.add(s.motif);
        colors.add(s.colorIndex);
      }
      // Titles spread over all motifs and colors.
      expect(motifs, SpineMotif.values.toSet());
      expect(colors.length, 10);
    });

    test('width follows page count within 28–56 px', () {
      expect(SpineStyle.widthFor(null), 36);
      expect(SpineStyle.widthFor(0), 36);
      expect(SpineStyle.widthFor(50), 28);
      expect(SpineStyle.widthFor(450), closeTo(42, 0.01));
      expect(SpineStyle.widthFor(2000), 56);
    });

    test('stored map round-trips, with leaf_vine spelled like the spec', () {
      const s = SpineStyle(
        colorIndex: 3,
        motif: SpineMotif.leafVine,
        heightFactor: 0.9,
      );
      expect(s.toMap()['motif'], 'leaf_vine');
      expect(SpineStyle.fromMap(s.toMap(), 'x'), s);
    });

    test('missing or broken stored spine falls back to the title', () {
      expect(SpineStyle.fromMap(null, 'Dune'), SpineStyle.fromTitle('Dune'));
      final fixed = SpineStyle.fromMap({
        'colorIndex': 23,
        'heightFactor': 3,
        'motif': 'unknown',
      }, 'Dune');
      expect(fixed.colorIndex, 3);
      expect(fixed.heightFactor, 1.0);
      expect(fixed.motif, SpineMotif.dots);
    });
  });

  group('Book', () {
    const info = BookInfo(
      source: BookSource.google,
      externalId: 'abc',
      title: 'Dune',
      authors: ['Frank Herbert'],
      pageCount: 400,
    );
    final t0 = DateTime(2026, 1, 1);
    final t1 = DateTime(2026, 2, 1);

    test('create sets dates and spine from the status', () {
      final want = Book.create(
        id: '1',
        info: info,
        status: BookStatus.want,
        now: t0,
      );
      expect(want.startedAt, isNull);
      expect(want.finishedAt, isNull);
      expect(want.spine, SpineStyle.fromTitle('Dune'));

      final read = Book.create(
        id: '2',
        info: info,
        status: BookStatus.read,
        rating: 4.3,
        now: t0,
      );
      expect(read.startedAt, t0);
      expect(read.finishedAt, t0);
      expect(read.currentPage, 400);
      expect(read.rating, 4.5);
    });

    test('moving between shelves fills startedAt / finishedAt', () {
      final b = Book.create(
        id: '1',
        info: info,
        status: BookStatus.want,
        now: t0,
      );
      final reading = b.withStatus(BookStatus.reading, now: t0);
      expect(reading.startedAt, t0);
      expect(reading.finishedAt, isNull);
      final read = reading.withStatus(BookStatus.read, now: t1);
      expect(read.startedAt, t0);
      expect(read.finishedAt, t1);
      expect(read.progressPercent, 100);
      final again = read.withStatus(BookStatus.reading, now: t1);
      expect(again.finishedAt, isNull);
    });

    test('ratings snap to half stars', () {
      expect(Book.normalizeRating(null), isNull);
      expect(Book.normalizeRating(0), isNull);
      expect(Book.normalizeRating(0.2), 0.5);
      expect(Book.normalizeRating(3.74), 3.5);
      expect(Book.normalizeRating(3.76), 4.0);
      expect(Book.normalizeRating(9), 5.0);
    });

    test('round-trips through a Firestore map', () {
      final b = Book.create(
        id: 'x',
        info: info,
        status: BookStatus.reading,
        favorite: true,
        now: t0,
      ).copyWith(currentPage: 100);
      final map = b.toMap();
      expect(map['status'], 'reading');
      expect(map['startedAt'], isA<Timestamp>());
      final back = Book.fromMap('x', map);
      expect(back.info, info);
      expect(back.status, BookStatus.reading);
      expect(back.favorite, isTrue);
      expect(back.currentPage, 100);
      expect(back.progressPercent, 25);
      expect(back.startedAt, t0);
      expect(back.spine, b.spine);
    });

    test('reading bad data never crashes', () {
      final b = Book.fromMap('y', {
        'title': '',
        'status': 'lost',
        'rating': 'abc',
        'authors': ['A', 3, ''],
        'pageCount': '120',
      });
      expect(b.title, '?');
      expect(b.status, BookStatus.want);
      expect(b.rating, isNull);
      expect(b.authors, ['A']);
      expect(b.pageCount, 120);
    });
  });

  group('other models', () {
    test('plant stage grows over its time and stops at full', () {
      expect(PlantType.flower.stageAfter(Duration.zero), 0);
      expect(PlantType.flower.stageAfter(const Duration(minutes: 4)), 1);
      expect(PlantType.flower.stageAfter(const Duration(minutes: 15)), 4);
      expect(PlantType.tree.stageAfter(const Duration(minutes: 15)), 1);
      expect(PlantType.tree.stageAfter(const Duration(hours: 3)), 4);
    });

    test('focus session round-trips', () {
      final s = FocusSession(
        id: 's',
        bookId: 'b',
        bookTitle: 'Dune',
        startPage: 10,
        endPage: 30,
        minutes: 25,
        plantType: PlantType.bush,
        plantStage: 3,
        startedAt: DateTime(2026, 1, 1, 10),
        endedAt: DateTime(2026, 1, 1, 10, 25),
      );
      final back = FocusSession.fromMap('s', s.toMap());
      expect(back.pagesRead, 20);
      expect(back.completed, isFalse);
      expect(back.plantType, PlantType.bush);
      expect(back.endedAt, s.endedAt);
    });

    test('profile keeps at most 4 favorites', () {
      final p = UserProfile.fromMap('u', {
        'username': 'ana',
        'topFavorites': ['1', '2', '3', '4', '5'],
      });
      expect(p.displayName, 'ana');
      expect(p.topFavorites, ['1', '2', '3', '4']);
    });

    test('activity round-trips', () {
      final a = Activity(
        id: 'a',
        actorUid: 'u',
        actorName: 'Ana',
        actorUsername: 'ana',
        type: ActivityType.finished,
        bookTitle: 'Dune',
        rating: 4.5,
        createdAt: DateTime(2026, 3, 1),
      );
      final back = Activity.fromMap('a', a.toMap());
      expect(back.type, ActivityType.finished);
      expect(back.rating, 4.5);
      expect(back.createdAt, a.createdAt);
    });
  });
}
