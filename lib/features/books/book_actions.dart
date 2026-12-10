import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/data/data_providers.dart';
import '../auth/auth_providers.dart';
import '../friends/activity.dart';
import '../friends/activity_repository.dart';
import 'book.dart';

/// The id of a book that just landed on a shelf (added or moved), so its
/// spine can play the "drop onto the shelf" animation once.
class LandingBook extends Notifier<String?> {
  @override
  String? build() => null;

  void set(String? id) => state = id;
}

final landingBookProvider = NotifierProvider<LandingBook, String?>(
  LandingBook.new,
);

/// Everything that changes a book, in one place: saves it, posts the
/// friends-feed event (for real accounts only, spec §6) and bumps the books
/// refresh counter so every FutureBuilder showing books reloads once.
class BookActions {
  BookActions(this._ref);

  final Ref _ref;

  Future<Book> add(
    BookInfo info,
    BookStatus status, {
    double? rating,
    bool favorite = false,
  }) async {
    final book = await _ref
        .read(bookRepositoryProvider)
        .addBook(info, status, rating: rating, favorite: favorite);
    final blank = Book.create(id: book.id, info: info, status: BookStatus.want);
    await _post(blank, book);
    _landed(book.id);
    return book;
  }

  Future<Book> changeStatus(Book book, BookStatus status) async {
    final updated = await _ref
        .read(bookRepositoryProvider)
        .changeStatus(book, status);
    await _post(book, updated);
    _landed(book.id);
    return updated;
  }

  Future<Book> setRating(Book book, double? rating) async {
    final updated = await _ref
        .read(bookRepositoryProvider)
        .setRating(book, rating);
    await _post(book, updated);
    _bump();
    return updated;
  }

  Future<Book> setFavorite(Book book, bool favorite) async {
    final updated = await _ref
        .read(bookRepositoryProvider)
        .setFavorite(book, favorite);
    await _post(book, updated);
    _bump();
    return updated;
  }

  Future<Book> setCurrentPage(Book book, int page) async {
    final updated = await _ref
        .read(bookRepositoryProvider)
        .setCurrentPage(book, page);
    _bump();
    return updated;
  }

  /// Saves a new order for one shelf (drag and drop, or move buttons).
  Future<void> reorderShelf(List<Book> ordered) async {
    await _ref.read(bookRepositoryProvider).reorderShelf(ordered);
    _bump();
  }

  Future<void> delete(Book book) async {
    await _ref.read(bookRepositoryProvider).deleteBook(book.id);
    _bump();
  }

  /// Puts a book back exactly as it was (Undo for move/delete/unfavorite).
  Future<void> restore(Book book) async {
    await _ref.read(bookRepositoryProvider).saveBook(book);
    _landed(book.id);
  }

  void _bump() => _ref.read(booksRefreshProvider.notifier).bump();

  void _landed(String id) {
    _ref.read(landingBookProvider.notifier).set(id);
    _bump();
  }

  /// Posts a feed event for the change, if there is one and the person has a
  /// real account. A failure here never blocks the change itself.
  Future<void> _post(Book before, Book after) async {
    final type = ActivityRepository.typeForChange(before, after);
    if (type == null) return;
    await _record(
      type: type,
      bookTitle: after.title,
      bookCoverUrl: after.info.coverUrl,
      rating: type == ActivityType.rated || type == ActivityType.finished
          ? after.rating
          : null,
    );
  }

  /// Posts "read for N min" to the friends feed (members only, ≥ 5 min).
  Future<void> postSession({
    required String bookTitle,
    String? bookCoverUrl,
    required int minutes,
  }) => _record(
    type: ActivityType.session,
    bookTitle: bookTitle,
    bookCoverUrl: bookCoverUrl,
    minutes: minutes,
  );

  Future<void> _record({
    required ActivityType type,
    required String bookTitle,
    String? bookCoverUrl,
    double? rating,
    int? minutes,
  }) async {
    final user = _ref.read(authStateProvider).value;
    if (user == null || user.isGuest) return;
    try {
      final username = await _ref
          .read(userProfileRepositoryProvider)
          .getUsername(user.uid);
      await _ref
          .read(activityRepositoryProvider)
          .record(
            actor: (
              uid: user.uid,
              name: user.friendlyName ?? username ?? '',
              username: username,
            ),
            type: type,
            bookTitle: bookTitle,
            bookCoverUrl: bookCoverUrl,
            rating: rating,
            minutes: minutes,
          );
    } catch (_) {
      // The feed is a nice extra; the change itself already succeeded.
    }
  }
}

final bookActionsProvider = Provider<BookActions>(BookActions.new);
