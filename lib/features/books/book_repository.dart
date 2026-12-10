import 'package:cloud_firestore/cloud_firestore.dart';

import 'book.dart';

/// The signed-in person's books: `users/{uid}/books` (spec §6).
/// One-shot `.get()` reads only; screens show them with FutureBuilder.
class BookRepository {
  BookRepository(this._db, this.uid);

  final FirebaseFirestore _db;
  final String uid;

  CollectionReference<Map<String, dynamic>> get _books =>
      _db.collection('users').doc(uid).collection('books');

  /// All books, newest first.
  Future<List<Book>> listBooks() async {
    final snap = await _books.orderBy('addedAt', descending: true).get();
    return snap.docs.map(Book.fromDoc).toList();
  }

  Future<Book?> getBook(String id) async {
    final doc = await _books.doc(id).get();
    return doc.exists ? Book.fromDoc(doc) : null;
  }

  /// Puts a new book on a shelf. Its spine is generated once, here.
  Future<Book> addBook(
    BookInfo info,
    BookStatus status, {
    double? rating,
    bool favorite = false,
  }) async {
    final ref = _books.doc();
    final book = Book.create(
      id: ref.id,
      info: info,
      status: status,
      rating: rating,
      favorite: favorite,
    );
    await ref.set(book.toMap());
    return book;
  }

  /// Writes the whole book. Also used to undo a change or a delete.
  Future<void> saveBook(Book book) => _books.doc(book.id).set(book.toMap());

  Future<Book> changeStatus(Book book, BookStatus status) async {
    final updated = book.withStatus(status);
    await saveBook(updated);
    return updated;
  }

  Future<Book> setRating(Book book, double? rating) async {
    final updated = book.copyWith(
      rating: () => rating,
      updatedAt: DateTime.now(),
    );
    await saveBook(updated);
    return updated;
  }

  Future<Book> setFavorite(Book book, bool favorite) async {
    final updated = book.copyWith(
      favorite: favorite,
      updatedAt: DateTime.now(),
    );
    await saveBook(updated);
    return updated;
  }

  Future<Book> setCurrentPage(Book book, int page) async {
    final total = book.pageCount;
    final clamped = total == null
        ? page.clamp(0, 100000)
        : page.clamp(0, total);
    final updated = book.copyWith(
      currentPage: clamped,
      updatedAt: DateTime.now(),
    );
    await saveBook(updated);
    return updated;
  }

  /// Saves the order of one shelf: each book gets its place (0 = first).
  Future<void> reorderShelf(List<Book> ordered) async {
    final batch = _db.batch();
    for (var i = 0; i < ordered.length; i++) {
      batch.update(_books.doc(ordered[i].id), {'shelfOrder': i});
    }
    await batch.commit();
  }

  Future<void> deleteBook(String id) => _books.doc(id).delete();
}
