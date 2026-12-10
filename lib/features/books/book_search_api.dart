import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'book.dart';

/// Language filter chips on the search screen (spec §7.1).
enum SearchLanguage {
  portuguese('pt', 'por'),
  english('en', 'eng'),
  all(null, null);

  const SearchLanguage(this.googleCode, this.openLibraryCode);
  final String? googleCode;
  final String? openLibraryCode;

  /// Default follows the app language: pt → Portuguese, others → English.
  static SearchLanguage forAppLanguage(String languageCode) =>
      languageCode == 'pt' ? portuguese : english;
}

/// Search failed on both sources (e.g. offline). The UI shows a friendly
/// message and a Retry button.
class BookSearchException implements Exception {
  const BookSearchException();
}

/// Always load covers over https (spec §7.1).
String? secureUrl(String? url) {
  if (url == null || url.trim().isEmpty) return null;
  final u = url.trim();
  return u.startsWith('http://') ? 'https://${u.substring(7)}' : u;
}

int? _year(Object? value) {
  if (value is int) return value;
  if (value is String) {
    final m = RegExp(r'\d{4}').firstMatch(value);
    return m == null ? null : int.parse(m.group(0)!);
  }
  return null;
}

/// Parses a Google Books `volumes` response.
List<BookInfo> parseGoogleBooks(Map<String, dynamic> json) {
  final items = json['items'];
  if (items is! List) return const [];
  final results = <BookInfo>[];
  for (final item in items.whereType<Map<String, dynamic>>()) {
    final v = item['volumeInfo'];
    if (v is! Map<String, dynamic>) continue;
    final title = (v['title'] as String?)?.trim();
    if (title == null || title.isEmpty) continue;
    final subtitle = (v['subtitle'] as String?)?.trim();
    final images = v['imageLinks'];
    String? cover;
    if (images is Map<String, dynamic>) {
      cover = (images['thumbnail'] ?? images['smallThumbnail']) as String?;
    }
    String? isbn;
    final ids = v['industryIdentifiers'];
    if (ids is List) {
      final byType = {
        for (final id in ids.whereType<Map<String, dynamic>>())
          id['type']: id['identifier'] as String?,
      };
      isbn = byType['ISBN_13'] ?? byType['ISBN_10'];
    }
    final pages = v['pageCount'];
    results.add(
      BookInfo(
        source: BookSource.google,
        externalId: item['id'] as String?,
        title: subtitle == null || subtitle.isEmpty
            ? title
            : '$title: $subtitle',
        authors: (v['authors'] is List)
            ? (v['authors'] as List).whereType<String>().toList()
            : const [],
        coverUrl: secureUrl(cover),
        pageCount: pages is int && pages > 0 ? pages : null,
        language: v['language'] as String?,
        isbn: isbn,
        year: _year(v['publishedDate']),
      ),
    );
  }
  return results;
}

/// Parses an Open Library `search.json` response.
List<BookInfo> parseOpenLibrary(Map<String, dynamic> json) {
  final docs = json['docs'];
  if (docs is! List) return const [];
  final results = <BookInfo>[];
  for (final d in docs.whereType<Map<String, dynamic>>()) {
    final title = (d['title'] as String?)?.trim();
    if (title == null || title.isEmpty) continue;
    final coverId = d['cover_i'];
    final isbns = d['isbn'];
    final languages = d['language'];
    final pages = d['number_of_pages_median'];
    results.add(
      BookInfo(
        source: BookSource.openlibrary,
        externalId: d['key'] as String?,
        title: title,
        authors: (d['author_name'] is List)
            ? (d['author_name'] as List).whereType<String>().toList()
            : const [],
        coverUrl: coverId is int
            ? 'https://covers.openlibrary.org/b/id/$coverId-M.jpg'
            : null,
        pageCount: pages is int && pages > 0 ? pages : null,
        language: languages is List && languages.isNotEmpty
            ? languages.first as String?
            : null,
        isbn: isbns is List && isbns.isNotEmpty ? isbns.first as String? : null,
        year: _year(d['first_publish_year']),
      ),
    );
  }
  return results;
}

/// Book search: Google Books first, Open Library if Google fails or finds
/// nothing (spec §7.1). One field for title, author or ISBN.
class BookSearchApi {
  BookSearchApi({http.Client? client, String? googleApiKey})
    : _client = client ?? http.Client(),
      _apiKey = googleApiKey ?? const String.fromEnvironment('BOOKS_API_KEY');

  final http.Client _client;
  final String _apiKey;

  static const maxResults = 20;
  static const timeout = Duration(seconds: 10);

  static final _isbnPattern = RegExp(r'^(97[89])?\d{9}[\dXx]$');

  /// "978-85-359-0277-2" → "9788535902772" when the text is an ISBN.
  static String? asIsbn(String query) {
    final digits = query.replaceAll(RegExp(r'[\s-]'), '');
    return _isbnPattern.hasMatch(digits) ? digits.toUpperCase() : null;
  }

  @visibleForTesting
  Uri googleUri(String query, SearchLanguage language) {
    final isbn = asIsbn(query);
    return Uri.https('www.googleapis.com', '/books/v1/volumes', {
      'q': isbn != null ? 'isbn:$isbn' : query,
      'langRestrict': ?language.googleCode,
      'maxResults': '$maxResults',
      'printType': 'books',
      if (_apiKey.isNotEmpty) 'key': _apiKey,
    });
  }

  @visibleForTesting
  Uri openLibraryUri(String query, SearchLanguage language) {
    final isbn = asIsbn(query);
    return Uri.https('openlibrary.org', '/search.json', {
      if (isbn != null) 'isbn': isbn else 'q': query,
      'language': ?language.openLibraryCode,
      'limit': '$maxResults',
      'fields':
          'key,title,author_name,cover_i,number_of_pages_median,language,'
          'isbn,first_publish_year',
    });
  }

  Future<Map<String, dynamic>> _getJson(Uri uri) async {
    final res = await _client.get(uri).timeout(timeout);
    if (res.statusCode != 200) throw http.ClientException('${res.statusCode}');
    final body = jsonDecode(utf8.decode(res.bodyBytes));
    if (body is! Map<String, dynamic>) throw const FormatException();
    return body;
  }

  Future<List<BookInfo>> search(
    String query, {
    SearchLanguage language = SearchLanguage.english,
  }) async {
    final q = query.trim();
    if (q.isEmpty) return const [];

    var googleFailed = false;
    try {
      final found = parseGoogleBooks(await _getJson(googleUri(q, language)));
      if (found.isNotEmpty) return found;
    } catch (e) {
      debugPrint('Google Books search failed: $e');
      googleFailed = true;
    }

    try {
      return parseOpenLibrary(await _getJson(openLibraryUri(q, language)));
    } catch (e) {
      debugPrint('Open Library search failed: $e');
      // Both failed: tell the UI. If Google simply found nothing, that's an
      // empty result, not an error.
      if (googleFailed) throw const BookSearchException();
      return const [];
    }
  }

  void close() => _client.close();
}
