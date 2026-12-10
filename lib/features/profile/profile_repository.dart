import 'package:cloud_firestore/cloud_firestore.dart';

import '../books/book.dart';
import 'user_profile.dart';

/// Reads of public profiles and the "top 4 favorites" (spec §6, §8.5).
class ProfileRepository {
  ProfileRepository(this._db);

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _users =>
      _db.collection('users');

  Future<UserProfile?> getProfile(String uid) async {
    final doc = await _users.doc(uid).get();
    return doc.exists ? UserProfile.fromDoc(doc) : null;
  }

  /// Exact @username lookup through the `usernames` reservation.
  Future<UserProfile?> findByUsername(String username) async {
    final name = username.trim().toLowerCase().replaceFirst('@', '');
    if (name.isEmpty) return null;
    final reservation = await _db.collection('usernames').doc(name).get();
    final uid = reservation.data()?['uid'] as String?;
    return uid == null ? null : getProfile(uid);
  }

  /// "Find friends": exact @username or display-name prefix (spec §8.6).
  Future<List<UserProfile>> search(String query, {int limit = 20}) async {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    final byUsername = await findByUsername(q);
    final prefix = q.replaceFirst('@', '');
    final snap = await _users
        .where('searchName', isGreaterThanOrEqualTo: prefix)
        .where('searchName', isLessThan: '$prefix\uf8ff')
        .limit(limit)
        .get();
    final results = <String, UserProfile>{};
    if (byUsername != null) results[byUsername.uid] = byUsername;
    for (final doc in snap.docs) {
      final profile = UserProfile.fromDoc(doc);
      // Only people with a @username have a social profile.
      if (profile.username != null) results.putIfAbsent(doc.id, () => profile);
    }
    return results.values.toList();
  }

  /// Read counts for the stats row: this year and in total. Reads only
  /// books on the Read shelf, which friends are allowed to see.
  Future<({int thisYear, int total})> readCounts(
    String uid, {
    required DateTime now,
  }) async {
    final snap = await _users
        .doc(uid)
        .collection('books')
        .where('status', isEqualTo: BookStatus.read.name)
        .get();
    final books = snap.docs.map(Book.fromDoc);
    final thisYear = books
        .where((b) => (b.finishedAt ?? b.updatedAt)?.year == now.year)
        .length;
    return (thisYear: thisYear, total: snap.size);
  }

  /// Adds focus time to the public total (after a session).
  Future<void> addFocusMinutes(String uid, int minutes) => _users.doc(uid).set({
    'focusMinutes': FieldValue.increment(minutes),
  }, SetOptions(merge: true));

  /// Corrects the public total (own profile, computed from the sessions).
  /// Profiles made before only the @username was public stored a name taken
  /// from the email. This replaces it with the username.
  Future<void> usePublicHandle(String uid, String username) =>
      _users.doc(uid).set({
        'displayName': username,
        'searchName': username,
      }, SetOptions(merge: true));

  Future<void> setFocusMinutes(String uid, int minutes) =>
      _users.doc(uid).set({'focusMinutes': minutes}, SetOptions(merge: true));

  /// Saves the ordered top favorites (max 4) for the signed-in person.
  Future<void> setTopFavorites(String uid, List<String> bookIds) =>
      _users.doc(uid).set({
        'topFavorites': bookIds.take(UserProfile.maxFavorites).toList(),
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

  /// The favorite books, in the chosen order. Missing books are skipped.
  Future<List<Book>> getTopFavoriteBooks(UserProfile profile) async {
    final books = _users.doc(profile.uid).collection('books');
    final docs = await Future.wait(
      profile.topFavorites.map((id) => books.doc(id).get()),
    );
    return [
      for (final d in docs)
        if (d.exists) Book.fromDoc(d),
    ];
  }

  /// The most recently finished books (status 'read', by finishedAt).
  Future<List<Book>> recentlyRead(String uid, {int limit = 4}) async {
    final snap = await _users
        .doc(uid)
        .collection('books')
        .where('status', isEqualTo: BookStatus.read.name)
        .orderBy('finishedAt', descending: true)
        .limit(limit)
        .get();
    return snap.docs.map(Book.fromDoc).toList();
  }
}
