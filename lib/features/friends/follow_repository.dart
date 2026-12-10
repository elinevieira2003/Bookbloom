import 'package:cloud_firestore/cloud_firestore.dart';

/// Who the signed-in person follows: `users/{uid}/following/{otherUid}`.
class FollowRepository {
  FollowRepository(this._db, this.uid);

  final FirebaseFirestore _db;
  final String uid;

  CollectionReference<Map<String, dynamic>> get _following =>
      _db.collection('users').doc(uid).collection('following');

  Future<void> follow(String otherUid) {
    if (otherUid == uid) return Future.value();
    return _following.doc(otherUid).set({
      'followedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> unfollow(String otherUid) => _following.doc(otherUid).delete();

  Future<bool> isFollowing(String otherUid) async =>
      (await _following.doc(otherUid).get()).exists;

  /// Newest follows first.
  Future<List<String>> followingIds() async {
    final snap = await _following.get();
    final docs = snap.docs.toList()
      ..sort((a, b) {
        final x = a.data()['followedAt'];
        final y = b.data()['followedAt'];
        if (x is Timestamp && y is Timestamp) return y.compareTo(x);
        return 0;
      });
    return docs.map((d) => d.id).toList();
  }
}
