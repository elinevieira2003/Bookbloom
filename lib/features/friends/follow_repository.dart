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

  Future<List<String>> followingIds() async {
    final snap = await _following.get();
    return snap.docs.map((d) => d.id).toList();
  }
}
