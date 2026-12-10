import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../../core/data/firestore_convert.dart';

/// Public profile: `users/{uid}` root document (spec §6).
@immutable
class UserProfile {
  const UserProfile({
    required this.uid,
    required this.displayName,
    this.username,
    this.photoUrl,
    this.topFavorites = const [],
    this.focusMinutes = 0,
    this.createdAt,
    this.updatedAt,
  });

  static const maxFavorites = 4;

  final String uid;
  final String displayName;

  /// null for guests and for people who haven't picked one yet.
  final String? username;
  final String? photoUrl;

  /// Book ids, in the order the person chose. At most 4.
  final List<String> topFavorites;

  /// Total focus time, kept on the profile so friends can see
  /// "hours focused" (sessions themselves are private).
  final int focusMinutes;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory UserProfile.fromMap(String uid, Map<String, dynamic> map) {
    final favorites = readStringList(map['topFavorites']);
    return UserProfile(
      uid: uid,
      displayName: (map['displayName'] as String?)?.trim().isNotEmpty == true
          ? (map['displayName'] as String).trim()
          : (map['username'] as String? ?? ''),
      username: map['username'] as String?,
      photoUrl: map['photoUrl'] as String?,
      topFavorites: favorites.take(maxFavorites).toList(),
      focusMinutes: readInt(map['focusMinutes']) ?? 0,
      createdAt: readDate(map['createdAt']),
      updatedAt: readDate(map['updatedAt']),
    );
  }

  /// "@ana", or null without a username.
  String? get handle => username == null ? null : '@$username';

  /// What other people see: only the @username (never a name taken from
  /// the email). Falls back to the stored name for older profiles.
  String get publicName => handle ?? displayName;

  factory UserProfile.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) =>
      UserProfile.fromMap(doc.id, doc.data() ?? const {});
}
