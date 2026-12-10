import 'dart:convert';

import 'package:bookbloom/features/books/book.dart';
import 'package:bookbloom/features/books/book_search_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

const googleJson = {
  'items': [
    {
      'id': 'g1',
      'volumeInfo': {
        'title': 'Dom Casmurro',
        'authors': ['Machado de Assis'],
        'publishedDate': '1899-01-01',
        'pageCount': 256,
        'language': 'pt',
        'imageLinks': {'thumbnail': 'http://books.google.com/x.jpg'},
        'industryIdentifiers': [
          {'type': 'ISBN_10', 'identifier': '8535902775'},
          {'type': 'ISBN_13', 'identifier': '9788535902778'},
        ],
      },
    },
    {
      'id': 'g2',
      'volumeInfo': {'title': 'Dune', 'subtitle': 'Deluxe', 'pageCount': 0},
    },
    {
      'id': 'g3',
      'volumeInfo': {
        'authors': ['No title'],
      },
    },
  ],
};

const openLibraryJson = {
  'docs': [
    {
      'key': '/works/OL1W',
      'title': 'Little Women',
      'author_name': ['Louisa May Alcott'],
      'cover_i': 12345,
      'number_of_pages_median': 449,
      'language': ['eng'],
      'isbn': ['9780147514011'],
      'first_publish_year': 1868,
    },
    {'key': '/works/OL2W', 'title': 'No cover'},
  ],
};

http.Response jsonResponse(Object body, [int status = 200]) => http.Response(
  jsonEncode(body),
  status,
  headers: {'content-type': 'application/json; charset=utf-8'},
);

void main() {
  test('secureUrl upgrades http and drops blanks', () {
    expect(secureUrl('http://a.com/x.jpg'), 'https://a.com/x.jpg');
    expect(secureUrl('https://a.com/x.jpg'), 'https://a.com/x.jpg');
    expect(secureUrl(' '), isNull);
    expect(secureUrl(null), isNull);
  });

  test('parses Google Books', () {
    final books = parseGoogleBooks(googleJson);
    expect(books, hasLength(2)); // the one without a title is skipped
    final dom = books.first;
    expect(dom.source, BookSource.google);
    expect(dom.externalId, 'g1');
    expect(dom.title, 'Dom Casmurro');
    expect(dom.authors, ['Machado de Assis']);
    expect(dom.coverUrl, 'https://books.google.com/x.jpg');
    expect(dom.pageCount, 256);
    expect(dom.isbn, '9788535902778');
    expect(dom.year, 1899);
    expect(books[1].title, 'Dune: Deluxe');
    expect(books[1].pageCount, isNull);
    expect(parseGoogleBooks({'totalItems': 0}), isEmpty);
  });

  test('parses Open Library', () {
    final books = parseOpenLibrary(openLibraryJson);
    expect(books, hasLength(2));
    final lw = books.first;
    expect(lw.source, BookSource.openlibrary);
    expect(lw.coverUrl, 'https://covers.openlibrary.org/b/id/12345-M.jpg');
    expect(lw.pageCount, 449);
    expect(lw.language, 'eng');
    expect(lw.year, 1868);
    expect(books[1].coverUrl, isNull);
    expect(books[1].authors, isEmpty);
  });

  test('builds URLs with language filter and ISBN', () {
    final api = BookSearchApi(
      client: MockClient((_) async => jsonResponse({})),
    );
    final g = api.googleUri('dom casmurro', SearchLanguage.portuguese);
    expect(g.host, 'www.googleapis.com');
    expect(g.queryParameters['q'], 'dom casmurro');
    expect(g.queryParameters['langRestrict'], 'pt');
    expect(g.queryParameters['maxResults'], '20');
    expect(g.queryParameters['printType'], 'books');

    final all = api.googleUri('978-85-359-0277-8', SearchLanguage.all);
    expect(all.queryParameters['q'], 'isbn:9788535902778');
    expect(all.queryParameters.containsKey('langRestrict'), isFalse);

    final ol = api.openLibraryUri('dune', SearchLanguage.english);
    expect(ol.queryParameters['language'], 'eng');
    expect(ol.queryParameters['limit'], '20');
  });

  test('default language follows the app language', () {
    expect(SearchLanguage.forAppLanguage('pt'), SearchLanguage.portuguese);
    expect(SearchLanguage.forAppLanguage('ja'), SearchLanguage.english);
  });

  test('uses Google when it finds books', () async {
    final hosts = <String>[];
    final api = BookSearchApi(
      client: MockClient((req) async {
        hosts.add(req.url.host);
        return jsonResponse(googleJson);
      }),
    );
    final books = await api.search('dom');
    expect(books.first.title, 'Dom Casmurro');
    expect(hosts, ['www.googleapis.com']);
  });

  test('falls back to Open Library when Google fails or is empty', () async {
    for (final google in [
      jsonResponse({'error': 'quota'}, 429),
      jsonResponse({'totalItems': 0}),
    ]) {
      final api = BookSearchApi(
        client: MockClient(
          (req) async => req.url.host == 'openlibrary.org'
              ? jsonResponse(openLibraryJson)
              : google,
        ),
      );
      final books = await api.search('little women');
      expect(books.first.title, 'Little Women');
    }
  });

  test('both failing is a friendly error, both empty is just empty', () async {
    final failing = BookSearchApi(
      client: MockClient((_) async => http.Response('oops', 500)),
    );
    expect(failing.search('x'), throwsA(isA<BookSearchException>()));

    final empty = BookSearchApi(
      client: MockClient((_) async => jsonResponse({'docs': []})),
    );
    expect(await empty.search('zzzz'), isEmpty);
    expect(await empty.search('   '), isEmpty);
  });
}
