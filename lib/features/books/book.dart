import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../../core/data/firestore_convert.dart';
import '../shelves/spine_style.dart';

/// The three shelves. Stored as 'want' | 'reading' | 'read'.
enum BookStatus { want, reading, read }

/// Where the book's details came from.
enum BookSource { google, openlibrary, manual }

/// Book details found by search, before the book is on a shelf.
@immutable
class BookInfo {
  const BookInfo({
    required this.source,
    required this.title,
    this.externalId,
    this.authors = const [],
    this.coverUrl,
    this.pageCount,
    this.language,
    this.isbn,
    this.year,
  });

  final BookSource source;
  final String? externalId;
  final String title;
  final List<String> authors;
  final String? coverUrl;
  final int? pageCount;
  final String? language;
  final String? isbn;

  /// Publication year, shown in search results only (not stored).
  final int? year;

  String get authorsLabel => authors.join(', ');

  @override
  bool operator ==(Object other) =>
      other is BookInfo &&
      other.source == source &&
      other.externalId == externalId &&
      other.title == title &&
      listEquals(other.authors, authors) &&
      other.coverUrl == coverUrl &&
      other.pageCount == pageCount &&
      other.language == language &&
      other.isbn == isbn &&
      other.year == year;

  @override
  int get hashCode => Object.hash(
    source,
    externalId,
    title,
    Object.hashAll(authors),
    coverUrl,
    pageCount,
    language,
    isbn,
    year,
  );
}

/// A book on one of the user's shelves: `users/{uid}/books/{id}` (spec §6).
@immutable
class Book {
  const Book({
    required this.id,
    required this.info,
    required this.status,
    required this.spine,
    this.rating,
    this.favorite = false,
    this.currentPage = 0,
    this.startedAt,
    this.finishedAt,
    this.addedAt,
    this.updatedAt,
    this.shelfOrder,
  });

  final String id;
  final BookInfo info;
  final BookStatus status;

  /// 0.5–5.0 in steps of 0.5, or null when not rated.
  final double? rating;
  final bool favorite;
  final int currentPage;
  final DateTime? startedAt;
  final DateTime? finishedAt;
  final SpineStyle spine;
  final DateTime? addedAt;
  final DateTime? updatedAt;

  /// Place on its shelf, set when the person drags books around (0 = first).
  /// Null for books that just arrived on the shelf: they come first.
  final int? shelfOrder;

  String get title => info.title;
  List<String> get authors => info.authors;
  int? get pageCount => info.pageCount;

  /// Reading progress 0–100, or null if the page count is unknown.
  int? get progressPercent {
    final total = info.pageCount;
    if (total == null || total <= 0) return null;
    return (currentPage * 100 / total).clamp(0, 100).round();
  }

  /// Rounds to the nearest half star and keeps it within 0.5–5.0.
  static double? normalizeRating(double? value) {
    if (value == null || value <= 0) return null;
    return ((value * 2).round() / 2).clamp(0.5, 5.0);
  }

  /// A brand-new shelf entry for [info]. The spine is generated here, once.
  factory Book.create({
    required String id,
    required BookInfo info,
    required BookStatus status,
    double? rating,
    bool favorite = false,
    DateTime? now,
  }) {
    final t = now ?? DateTime.now();
    return Book(
      id: id,
      info: info,
      status: status,
      spine: SpineStyle.fromTitle(info.title),
      rating: normalizeRating(rating),
      favorite: favorite,
      currentPage: status == BookStatus.read ? (info.pageCount ?? 0) : 0,
      startedAt: status == BookStatus.want ? null : t,
      finishedAt: status == BookStatus.read ? t : null,
      addedAt: t,
      updatedAt: t,
    );
  }

  /// Moving between shelves fills in the dates automatically (spec §8.3).
  Book withStatus(BookStatus next, {DateTime? now}) {
    final t = now ?? DateTime.now();
    return copyWith(
      status: next,
      startedAt: () => next == BookStatus.want ? startedAt : (startedAt ?? t),
      finishedAt: () => next == BookStatus.read ? (finishedAt ?? t) : null,
      currentPage: next == BookStatus.read && info.pageCount != null
          ? info.pageCount
          : currentPage,
      // A book moved to another shelf lands at the front of it.
      shelfOrder: next == status ? null : () => null,
      updatedAt: t,
    );
  }

  Book copyWith({
    BookInfo? info,
    BookStatus? status,
    double? Function()? rating,
    bool? favorite,
    int? currentPage,
    DateTime? Function()? startedAt,
    DateTime? Function()? finishedAt,
    DateTime? updatedAt,
    int? Function()? shelfOrder,
  }) => Book(
    id: id,
    info: info ?? this.info,
    status: status ?? this.status,
    spine: spine,
    rating: rating != null ? normalizeRating(rating()) : this.rating,
    favorite: favorite ?? this.favorite,
    currentPage: currentPage ?? this.currentPage,
    startedAt: startedAt != null ? startedAt() : this.startedAt,
    finishedAt: finishedAt != null ? finishedAt() : this.finishedAt,
    addedAt: addedAt,
    updatedAt: updatedAt ?? this.updatedAt,
    shelfOrder: shelfOrder != null ? shelfOrder() : this.shelfOrder,
  );

  Map<String, Object?> toMap() => {
    'source': info.source.name,
    'externalId': info.externalId,
    'title': info.title,
    'authors': info.authors,
    'coverUrl': info.coverUrl,
    'pageCount': info.pageCount,
    'language': info.language,
    'isbn': info.isbn,
    'status': status.name,
    'rating': rating,
    'favorite': favorite,
    'currentPage': currentPage,
    'startedAt': writeDate(startedAt),
    'finishedAt': writeDate(finishedAt),
    'spine': spine.toMap(),
    'addedAt': writeDate(addedAt),
    'updatedAt': writeDate(updatedAt),
    'shelfOrder': shelfOrder,
  };

  factory Book.fromMap(String id, Map<String, dynamic> map) {
    final title = (map['title'] as String?)?.trim();
    final safeTitle = title == null || title.isEmpty ? '?' : title;
    final spine = map['spine'];
    return Book(
      id: id,
      info: BookInfo(
        source: readEnum(BookSource.values, map['source'], BookSource.manual),
        externalId: map['externalId'] as String?,
        title: safeTitle,
        authors: readStringList(map['authors']),
        coverUrl: map['coverUrl'] as String?,
        pageCount: readInt(map['pageCount']),
        language: map['language'] as String?,
        isbn: map['isbn'] as String?,
      ),
      status: readEnum(BookStatus.values, map['status'], BookStatus.want),
      rating: normalizeRating(readDouble(map['rating'])),
      favorite: map['favorite'] == true,
      currentPage: readInt(map['currentPage']) ?? 0,
      startedAt: readDate(map['startedAt']),
      finishedAt: readDate(map['finishedAt']),
      spine: SpineStyle.fromMap(
        spine is Map ? Map<String, dynamic>.from(spine) : null,
        safeTitle,
      ),
      addedAt: readDate(map['addedAt']),
      updatedAt: readDate(map['updatedAt']),
      shelfOrder: readInt(map['shelfOrder']),
    );
  }

  factory Book.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) =>
      Book.fromMap(doc.id, doc.data() ?? const {});
}

/// The books of one shelf in the order the person arranged them. Books
/// without a place yet (just added or moved here) come first, newest first.
List<Book> sortForShelf(Iterable<Book> books) {
  final list = books.toList();
  list.sort((a, b) {
    final ao = a.shelfOrder;
    final bo = b.shelfOrder;
    if (ao == null && bo != null) return -1;
    if (ao != null && bo == null) return 1;
    if (ao != null && bo != null && ao != bo) return ao.compareTo(bo);
    final at = a.addedAt;
    final bt = b.addedAt;
    final byDate = at == null || bt == null ? 0 : bt.compareTo(at);
    return byDate != 0 ? byDate : a.id.compareTo(b.id);
  });
  return list;
}

/// [books] with [book] taken out and put back at [index].
List<Book> moveInShelf(List<Book> books, Book book, int index) {
  final next = [...books]..removeWhere((b) => b.id == book.id);
  next.insert(index.clamp(0, next.length), book);
  return next;
}
