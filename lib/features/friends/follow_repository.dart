import 'package:cloud_firestore/cloud_firestore.dart';

/// Someone who follows the signed-in person, and since when.
typedef Follower = ({String uid, DateTime? followedAt});

/// Who the signed-in person follows (`users/{uid}/following/{otherUid}`) and
/// who follows them (`users/{uid}/followers/{followerUid}`). Following writes
/// both documents at once, so each person can list their own followers.
class FollowRepository {
  FollowRepository(this._db, this.uid);

  final FirebaseFirestore _db;
  final String uid;

  CollectionReference<Map<String, dynamic>> _sub(String owner, String name) =>
      _db.collection('users').doc(owner).collection(name);

  CollectionReference<Map<String, dynamic>> get _following =>
      _sub(uid, 'following');

  DocumentReference<Map<String, dynamic>> _followerDoc(String other) =>
      _sub(other, 'followers').doc(uid);

  Future<void> follow(String otherUid) {
    if (otherUid == uid) return Future.value();
    final batch = _db.batch()
      ..set(_following.doc(otherUid), {
        'followedAt': FieldValue.serverTimestamp(),
      })
      ..set(_followerDoc(otherUid), {
        'followedAt': FieldValue.serverTimestamp(),
      });
    return batch.commit();
  }

  Future<void> unfollow(String otherUid) {
    final batch = _db.batch()
      ..delete(_following.doc(otherUid))
      ..delete(_followerDoc(otherUid));
    return batch.commit();
  }

  Future<bool> isFollowing(String otherUid) async =>
      (await _following.doc(otherUid).get()).exists;

  /// Newest follows first.
  Future<List<String>> followingIds() async {
    final snap = await _following.get();
    return _newestFirst(snap.docs).map((d) => d.id).toList();
  }

  /// People who follow the signed-in person, newest first.
  Future<List<Follower>> followers() async {
    final snap = await _sub(uid, 'followers').get();
    return _newestFirst(snap.docs)
        .map((d) => (uid: d.id, followedAt: _date(d.data()['followedAt'])))
        .toList();
  }

  /// Follows made before followers were saved have no follower document.
  /// This adds the missing ones (keeping the original date), so those
  /// people see us in their "Followers" list too.
  Future<void> addMissingFollowerDocs() async {
    final snap = await _following.get();
    if (snap.docs.isEmpty) return;
    final batch = _db.batch();
    for (final d in snap.docs) {
      final at = d.data()['followedAt'];
      batch.set(_followerDoc(d.id), {
        'followedAt': at is Timestamp ? at : FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
  }

  static List<QueryDocumentSnapshot<Map<String, dynamic>>> _newestFirst(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> docs,
  ) => docs.toList()
    ..sort((a, b) {
      final x = a.data()['followedAt'];
      final y = b.data()['followedAt'];
      if (x is Timestamp && y is Timestamp) return y.compareTo(x);
      return 0;
    });

  static DateTime? _date(Object? v) => v is Timestamp ? v.toDate() : null;
}
