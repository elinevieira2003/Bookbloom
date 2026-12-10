import 'package:cloud_firestore/cloud_firestore.dart';

import 'app_user.dart';

/// Rules for @usernames (spec §6): 3–20 chars, lowercase a–z, 0–9 and _.
final RegExp kUsernamePattern = RegExp(r'^[a-z0-9_]{3,20}$');

/// Suggests a valid username from an email or name, e.g.
/// "Ana.Souza@mail.com" → "ana_souza".
String suggestUsername(String? emailOrName) {
  var base = (emailOrName ?? '').split('@').first.toLowerCase();
  base = base.replaceAll(RegExp(r'[^a-z0-9_]+'), '_');
  base = base.replaceAll(RegExp(r'_+'), '_');
  base = base.replaceAll(RegExp(r'^_+|_+$'), '');
  if (base.length > 20) base = base.substring(0, 20);
  if (base.length < 3) base = '${base}reader';
  return base;
}

/// Thrown by [UserProfileRepository.claimUsername] when someone else got it.
class UsernameTakenException implements Exception {
  const UsernameTakenException();
}

/// The `users/{uid}` root document and `usernames/{name}` reservations.
abstract class UserProfileRepository {
  /// The user's @username, or null if they have not picked one yet.
  Future<String?> getUsername(String uid);

  Future<bool> isUsernameAvailable(String username);

  /// Reserves [username] and creates/updates `users/{uid}` atomically.
  /// Throws [UsernameTakenException] if it is already taken.
  Future<void> claimUsername(AppUser user, String username);
}

class FirestoreUserProfileRepository implements UserProfileRepository {
  FirestoreUserProfileRepository(this._db);
  final FirebaseFirestore _db;

  DocumentReference<Map<String, dynamic>> _user(String uid) =>
      _db.collection('users').doc(uid);
  DocumentReference<Map<String, dynamic>> _name(String username) =>
      _db.collection('usernames').doc(username);

  @override
  Future<String?> getUsername(String uid) async {
    final snap = await _user(uid).get();
    return snap.data()?['username'] as String?;
  }

  @override
  Future<bool> isUsernameAvailable(String username) async {
    final snap = await _name(username).get();
    return !snap.exists;
  }

  @override
  Future<void> claimUsername(AppUser user, String username) {
    return _db.runTransaction((tx) async {
      final reservation = await tx.get(_name(username));
      if (reservation.exists && reservation.data()?['uid'] != user.uid) {
        throw const UsernameTakenException();
      }
      final userSnap = await tx.get(_user(user.uid));
      if (!reservation.exists) tx.set(_name(username), {'uid': user.uid});
      tx.set(_user(user.uid), {
        // Only the @username is public, never a name taken from the email.
        'displayName': username,
        // Lowercase copy for "find friends" prefix search.
        'searchName': username,
        'username': username,
        'photoUrl': user.photoUrl,
        if (!userSnap.exists) 'topFavorites': <String>[],
        if (!userSnap.exists) 'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    });
  }
}

/// In-memory version for demo mode and tests.
class LocalUserProfileRepository implements UserProfileRepository {
  LocalUserProfileRepository({Iterable<String> takenUsernames = const []}) {
    for (final name in takenUsernames) {
      _owners[name] = 'someone-else';
    }
  }

  final _owners = <String, String>{};
  final _usernames = <String, String>{};

  @override
  Future<String?> getUsername(String uid) async => _usernames[uid];

  @override
  Future<bool> isUsernameAvailable(String username) async =>
      !_owners.containsKey(username);

  @override
  Future<void> claimUsername(AppUser user, String username) async {
    final owner = _owners[username];
    if (owner != null && owner != user.uid) {
      throw const UsernameTakenException();
    }
    _owners[username] = user.uid;
    _usernames[user.uid] = username;
  }
}
