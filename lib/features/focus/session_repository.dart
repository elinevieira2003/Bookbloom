import 'package:cloud_firestore/cloud_firestore.dart';

import 'focus_session.dart';

/// Focus sessions (the garden): `users/{uid}/sessions`. Owner only.
class SessionRepository {
  SessionRepository(this._db, this.uid);

  final FirebaseFirestore _db;
  final String uid;

  CollectionReference<Map<String, dynamic>> get _sessions =>
      _db.collection('users').doc(uid).collection('sessions');

  /// Saves a finished session and returns it with its new id.
  Future<FocusSession> addSession(FocusSession session) async {
    final ref = _sessions.doc();
    await ref.set(session.toMap());
    return FocusSession.fromMap(ref.id, session.toMap());
  }

  /// All sessions, newest first (the garden).
  Future<List<FocusSession>> listSessions() async {
    final snap = await _sessions.orderBy('endedAt', descending: true).get();
    return snap.docs.map(FocusSession.fromDoc).toList();
  }

  /// Sessions for one book, newest first. Sorted here so no extra
  /// Firestore index is needed.
  Future<List<FocusSession>> sessionsForBook(String bookId) async {
    final snap = await _sessions.where('bookId', isEqualTo: bookId).get();
    final list = snap.docs.map(FocusSession.fromDoc).toList()
      ..sort((a, b) => b.endedAt.compareTo(a.endedAt));
    return list;
  }
}
