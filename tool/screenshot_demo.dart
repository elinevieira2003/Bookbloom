// Demo build used only to take screenshots (not shipped):
//   flutter build web -t tool/screenshot_demo.dart --no-web-resources-cdn
// Runs with in-memory sign-in, a fake Firestore filled with sample books and
// canned search results, so every screen can be shown without Firebase.
import 'dart:convert';

import 'package:bookbloom/app.dart';
import 'package:bookbloom/core/data/data_providers.dart';
import 'package:bookbloom/features/auth/auth_providers.dart';
import 'package:bookbloom/features/auth/auth_repository.dart';
import 'package:bookbloom/features/auth/user_profile_repository.dart';
import 'package:bookbloom/features/books/book.dart';
import 'package:bookbloom/features/books/book_repository.dart';
import 'package:bookbloom/features/books/book_search_api.dart';
import 'package:bookbloom/features/focus/focus_session.dart';
import 'package:bookbloom/features/focus/focus_session_notifier.dart';
import 'package:bookbloom/features/focus/session_repository.dart';
import 'package:bookbloom/features/settings/settings_notifier.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _books = <(String, String, int, BookStatus, double?, bool, int)>[
  (
    'Dom Casmurro',
    'Machado de Assis',
    256,
    BookStatus.reading,
    null,
    false,
    112,
  ),
  (
    'The Little Prince',
    'Antoine de Saint-Exupéry',
    96,
    BookStatus.reading,
    null,
    true,
    70,
  ),
  ('Dune', 'Frank Herbert', 688, BookStatus.reading, null, false, 210),
  ('Little Women', 'Louisa May Alcott', 449, BookStatus.want, null, false, 0),
  ('The Hobbit', 'J. R. R. Tolkien', 310, BookStatus.want, null, false, 0),
  ('Circe', 'Madeline Miller', 393, BookStatus.want, null, false, 0),
  (
    'Anne of Green Gables',
    'L. M. Montgomery',
    320,
    BookStatus.want,
    null,
    false,
    0,
  ),
  (
    'The Secret Garden',
    'Frances Hodgson Burnett',
    280,
    BookStatus.read,
    5,
    true,
    280,
  ),
  ('Pride and Prejudice', 'Jane Austen', 432, BookStatus.read, 4.5, true, 432),
  (
    'Memórias Póstumas de Brás Cubas',
    'Machado de Assis',
    208,
    BookStatus.read,
    4,
    false,
    208,
  ),
  (
    'Howl\'s Moving Castle',
    'Diana Wynne Jones',
    336,
    BookStatus.read,
    4.5,
    false,
    336,
  ),
  (
    'The Wind in the Willows',
    'Kenneth Grahame',
    240,
    BookStatus.read,
    3.5,
    false,
    240,
  ),
];

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final params = Uri.base.queryParameters;
  final empty = Uri.base.fragment.contains('empty') || params['empty'] == '1';

  final auth = LocalAuthRepository();
  final profiles = LocalUserProfileRepository();
  final db = FakeFirebaseFirestore();
  await auth.createAccount('ana.souza@example.com', 'secret1');
  final user = auth.currentUser!;
  await profiles.claimUsername(user, 'ana_souza');

  await prefs.remove('focus.running');
  if (!empty) {
    Book? firstReading;
    final repo = BookRepository(db, user.uid);
    final sessions = SessionRepository(db, user.uid);
    for (final (title, author, pages, status, rating, fav, page) in _books) {
      var b = await repo.addBook(
        BookInfo(
          source: BookSource.manual,
          title: title,
          authors: [author],
          pageCount: pages,
        ),
        status,
        rating: rating,
        favorite: fav,
      );
      if (page > 0 && status == BookStatus.reading) {
        b = await repo.setCurrentPage(b, page);
        firstReading ??= b;
        for (var i = 0; i < 2; i++) {
          final end = DateTime.now().subtract(Duration(days: i * 2 + 1));
          await sessions.addSession(
            FocusSession(
              id: '',
              bookId: b.id,
              bookTitle: b.title,
              startPage: page - 30 - i * 20,
              endPage: page - i * 20,
              minutes: 30 - i * 10,
              plantType: PlantType.bush,
              plantStage: 4 - i,
              startedAt: end.subtract(const Duration(minutes: 30)),
              endedAt: end,
            ),
          );
        }
      }
    }
    final reading = firstReading;
    if (reading != null) {
      // A varied garden: full and partly grown plants of every kind.
      for (final (type, stage, mins, daysAgo) in const [
        (PlantType.flower, 4, 15, 0),
        (PlantType.tree, 3, 48, 3),
        (PlantType.flower, 1, 5, 4),
        (PlantType.tree, 4, 60, 6),
        (PlantType.flower, 4, 20, 8),
        (PlantType.bush, 2, 16, 10),
      ]) {
        final end = DateTime.now().subtract(Duration(days: daysAgo, hours: 1));
        await sessions.addSession(
          FocusSession(
            id: '',
            bookId: reading.id,
            bookTitle: reading.title,
            startPage: 10,
            endPage: 10 + mins,
            minutes: mins,
            plantType: type,
            plantStage: stage,
            startedAt: end.subtract(Duration(minutes: mins)),
            endedAt: end,
          ),
        );
      }
      if (params['focus'] == 'running') {
        await prefs.setString(
          'focus.running',
          jsonEncode(
            RunningFocus(
              bookId: reading.id,
              bookTitle: reading.title,
              startPage: reading.currentPage,
              pageCount: reading.pageCount,
              plant: PlantType.tree,
              startedAt: DateTime.now().subtract(
                const Duration(minutes: 33, seconds: 12),
              ),
            ).toJson(),
          ),
        );
      }
    }
  }

  final search = BookSearchApi(
    client: MockClient(
      (req) async => http.Response(
        jsonEncode({
          'items': [
            for (final (t, a, p, y) in const [
              ('Dom Casmurro', 'Machado de Assis', 256, 1899),
              ('Dom Casmurro: Edição Comentada', 'Machado de Assis', 320, 2016),
              ('Dom Casmurro em Quadrinhos', 'Ivan Jaf', 64, 2012),
              ('Contos de Machado de Assis', 'Machado de Assis', 412, 2008),
            ])
              {
                'id': t,
                'volumeInfo': {
                  'title': t,
                  'authors': [a],
                  'pageCount': p,
                  'publishedDate': '$y',
                },
              },
          ],
        }),
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      ),
    ),
  );

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        authRepositoryProvider.overrideWithValue(auth),
        userProfileRepositoryProvider.overrideWithValue(profiles),
        firestoreProvider.overrideWithValue(db),
        bookSearchApiProvider.overrideWithValue(search),
      ],
      child: const BookbloomApp(),
    ),
  );
}
