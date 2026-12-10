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

  test(
    'few filtered results: asks Google again without the language',
    () async {
      final urls = <Uri>[];
      final api = BookSearchApi(
        client: MockClient((req) async {
          urls.add(req.url);
          return req.url.host == 'openlibrary.org'
              ? jsonResponse(openLibraryJson)
              : jsonResponse(googleJson);
        }),
      );
      final books = await api.search(
        'dom',
        language: SearchLanguage.portuguese,
      );
      expect(books.first.title, 'Dom Casmurro');
      expect(books.where((b) => b.title == 'Dom Casmurro'), hasLength(1));
      final google = urls.where((u) => u.host == 'www.googleapis.com').toList();
      expect(google, hasLength(2));
      expect(urls.where((u) => u.host == 'openlibrary.org'), hasLength(1));
      expect(google[0].queryParameters['langRestrict'], 'pt');
      expect(google[1].queryParameters.containsKey('langRestrict'), isFalse);
    },
  );

  test('the team key is sent by default', () {
    final uri = BookSearchApi().googleUri('dune', SearchLanguage.english);
    expect(uri.queryParameters['key'], BookSearchApi.teamApiKey);
    expect(uri.queryParameters['country'], 'US');
  });

  test('a Google failure (429) is not retried without the language', () async {
    final urls = <Uri>[];
    final api = BookSearchApi(
      client: MockClient((req) async {
        urls.add(req.url);
        return req.url.host == 'openlibrary.org'
            ? jsonResponse(openLibraryJson)
            : jsonResponse({'error': 'quota'}, 429);
      }),
    );
    await api.search('little women', language: SearchLanguage.portuguese);
    expect(urls.where((u) => u.host == 'www.googleapis.com'), hasLength(1));
  });

  test('enough filtered results: Google is asked only once', () async {
    final many = {
      'items': [
        for (var i = 0; i < 6; i++)
          {
            'id': 'g$i',
            'volumeInfo': {'title': 'Dom Casmurro $i', 'language': 'pt-BR'},
          },
      ],
    };
    final urls = <Uri>[];
    final api = BookSearchApi(
      client: MockClient((req) async {
        urls.add(req.url);
        return req.url.host == 'openlibrary.org'
            ? jsonResponse({'docs': []})
            : jsonResponse(many);
      }),
    );
    final books = await api.search('dom', language: SearchLanguage.portuguese);
    expect(books, hasLength(6));
    expect(urls.where((u) => u.host == 'www.googleapis.com'), hasLength(1));
  });

  test('unrelated results are dropped and real matches come first', () {
    BookInfo b(String t, [String a = 'X', String? lang]) => BookInfo(
      source: BookSource.google,
      title: t,
      authors: [a],
      language: lang,
    );
    final ranked = BookSearchApi.rankResults('Palco para vilões', [
      b('Cristão Mudo sob a Vara de Provação', 'Thomas Brooks', 'pt'),
      b('Vilões da história'),
      b('Palco para Vilões', 'Autora', 'pt'),
      b('Palco para vilões', 'Autora'), // same book again
      b('Tecendo Limites no Alto Rio Juruá', 'Y', 'pt'),
    ], language: SearchLanguage.portuguese);
    expect(ranked.map((x) => x.title), [
      'Palco para Vilões',
      'Vilões da história',
    ]);
  });

  test('accents and case do not matter', () {
    expect(
      BookSearchApi.normalizeText('Nadando no ESCURO, Vilões'),
      'nadando no escuro, viloes',
    );
    expect(BookSearchApi.searchWords('Nadando no escuro'), [
      'nadando',
      'escuro',
    ]);
    final ranked = BookSearchApi.rankResults('nadando no escuro', [
      const BookInfo(
        source: BookSource.openlibrary,
        title: 'Nadando no Escuro',
      ),
    ]);
    expect(ranked, hasLength(1));
  });

  test('an ISBN search keeps whatever the sources return', () {
    final ranked = BookSearchApi.rankResults('978-85-359-0277-8', [
      const BookInfo(source: BookSource.google, title: 'Dom Casmurro'),
    ]);
    expect(ranked, hasLength(1));
  });

  test('Open Library still answers when Google fails or is empty', () async {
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
