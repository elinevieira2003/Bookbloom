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

/// Book search on Google Books and Open Library (spec §7.1). One field for
/// title, author or ISBN.
class BookSearchApi {
  BookSearchApi({http.Client? client, String? googleApiKey})
    : _client = client ?? http.Client(),
      _apiKey = googleApiKey ?? _defaultApiKey;

  /// The team's Google Books key, kept in the code at the team's request.
  /// It is a browser key that ships in the web app anyway, and it is
  /// restricted in Google Cloud to the Books API, http://localhost:5000 and
  /// the published site (Vercel).
  static const teamApiKey = 'AIzaSyAf_5WEsGPWnUWDUibtmHufyaMnUwLhgjI';

  /// `--dart-define=BOOKS_API_KEY=...` overrides the team key. An empty
  /// value (e.g. an unset variable in a run config) keeps the team key.
  static const _envApiKey = String.fromEnvironment('BOOKS_API_KEY');
  static String get _defaultApiKey =>
      _envApiKey.isNotEmpty ? _envApiKey : teamApiKey;

  final http.Client _client;
  final String _apiKey;

  static const maxResults = 20;

  /// Below this many filtered results, Google is also asked without the
  /// language filter.
  static const fewResults = 5;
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
      // Google refuses requests when it can't tell the reader's country
      // (some networks and VPNs), so we always say which store to use.
      'country': language == SearchLanguage.english ? 'US' : 'BR',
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

  /// Searches Google Books and Open Library at the same time, merges the
  /// results, drops duplicates and anything that doesn't match the words
  /// typed, and puts the best matches first.
  ///
  /// With a language filter, Google is also asked without it, because many
  /// books have no language set; books in the chosen language still come
  /// first. Only when every source fails is it an error.
  Future<List<BookInfo>> search(
    String query, {
    SearchLanguage language = SearchLanguage.english,
  }) async {
    final q = query.trim();
    if (q.isEmpty) return const [];

    Future<List<BookInfo>?> attempt(
      String name,
      Uri uri,
      List<BookInfo> Function(Map<String, dynamic>) parse,
    ) async {
      try {
        return parse(await _getJson(uri));
      } catch (e) {
        debugPrint('$name search failed: $e');
        return null;
      }
    }

    final googleCall = attempt(
      'Google Books',
      googleUri(q, language),
      parseGoogleBooks,
    );
    final openLibraryCall = attempt(
      'Open Library',
      openLibraryUri(q, language),
      parseOpenLibrary,
    );
    final lists = <List<BookInfo>?>[await googleCall];
    // Ask Google again without the language filter only when the filtered
    // search found little (many books have no language set).
    // (Not after a failure such as 429 "too many requests": that would only
    // spend more of the quota.)
    final first = lists.first;
    if (language != SearchLanguage.all &&
        first != null &&
        first.length < fewResults) {
      lists.add(
        await attempt(
          'Google Books (any language)',
          googleUri(q, SearchLanguage.all),
          parseGoogleBooks,
        ),
      );
    }
    lists.add(await openLibraryCall);
    if (lists.every((l) => l == null)) throw const BookSearchException();

    return rankResults(q, [for (final l in lists) ...?l], language: language);
  }

  /// Merges, de-duplicates, filters and sorts search results.
  @visibleForTesting
  static List<BookInfo> rankResults(
    String query,
    List<BookInfo> results, {
    SearchLanguage language = SearchLanguage.all,
  }) {
    final isbn = asIsbn(query);
    final words = searchWords(query);
    final scored = <({BookInfo book, double score, int order})>[];
    final seen = <String>{};
    var order = 0;
    for (final b in results) {
      final key =
          '${normalizeText(b.title)}|${normalizeText(b.authors.firstOrNull ?? '')}';
      if (!seen.add(key)) continue;
      double score;
      if (isbn != null || words.isEmpty) {
        score = 1;
      } else {
        final title = searchWords(b.title).toSet();
        final authors = searchWords(b.authors.join(' ')).toSet();
        final inTitle = words.where(title.contains).length;
        final inAny = words
            .where((w) => title.contains(w) || authors.contains(w))
            .length;
        if (inAny == 0) continue; // nothing in common with what was typed
        score = inTitle / words.length * 2 + inAny / words.length;
        if (inTitle == words.length) score += 1;
      }
      final lang = language.googleCode;
      if (lang != null && b.language != null) {
        final l = b.language!.toLowerCase();
        if (l.startsWith(lang) || l == language.openLibraryCode) score += 0.5;
      }
      if (b.coverUrl != null) score += 0.1;
      scored.add((book: b, score: score, order: order++));
    }
    scored.sort((a, b) {
      final c = b.score.compareTo(a.score);
      return c != 0 ? c : a.order.compareTo(b.order);
    });
    return [for (final s in scored.take(30)) s.book];
  }

  /// Lowercase without accents: "Vilões" → "viloes".
  static String normalizeText(String text) {
    const from = 'áàâãäåéèêëíìîïóòôõöúùûüçñýÿ';
    const to = 'aaaaaaeeeeiiiiooooouuuucnyy';
    final buf = StringBuffer();
    for (final ch in text.toLowerCase().split('')) {
      final i = from.indexOf(ch);
      buf.write(i >= 0 ? to[i] : ch);
    }
    return buf.toString();
  }

  static const _stopWords = {
    'a',
    'o',
    'e',
    'as',
    'os',
    'de',
    'da',
    'do',
    'das',
    'dos',
    'em',
    'no',
    'na',
    'nos',
    'nas',
    'um',
    'uma',
    'para',
    'por',
    'com',
    'the',
    'of',
    'and',
    'an',
    'to',
    'in',
    'on',
    'for',
  };

  /// The meaningful words of a text, normalized.
  static List<String> searchWords(String text) =>
      normalizeText(text)
          .split(RegExp(r'[^\p{L}\p{N}]+', unicode: true))
          .where((w) => w.isNotEmpty && !_stopWords.contains(w))
          .toList();

  void close() => _client.close();
}
