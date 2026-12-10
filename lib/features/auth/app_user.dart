import 'package:flutter/foundation.dart';

/// The signed-in person, independent of Firebase types.
@immutable
class AppUser {
  const AppUser({
    required this.uid,
    required this.isGuest,
    this.email,
    this.displayName,
    this.photoUrl,
  });

  final String uid;

  /// True for anonymous (guest) accounts.
  final bool isGuest;
  final String? email;
  final String? displayName;
  final String? photoUrl;

  /// Name to show: display name, else the part of the email before "@".
  String? get friendlyName {
    if (displayName != null && displayName!.trim().isNotEmpty) {
      return displayName!.trim();
    }
    final e = email;
    if (e == null || !e.contains('@')) return null;
    return e.substring(0, e.indexOf('@'));
  }

  /// One or two letters for the avatar circle.
  String get initials {
    final name = friendlyName;
    if (name == null || name.isEmpty) return '?';
    final parts = name
        .split(RegExp(r'[\s._-]+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.length >= 2) {
      return (parts[0][0] + parts[1][0]).toUpperCase();
    }
    return name[0].toUpperCase();
  }

  @override
  bool operator ==(Object other) =>
      other is AppUser &&
      other.uid == uid &&
      other.isGuest == isGuest &&
      other.email == email &&
      other.displayName == displayName &&
      other.photoUrl == photoUrl;

  @override
  int get hashCode => Object.hash(uid, isGuest, email, displayName, photoUrl);
}
