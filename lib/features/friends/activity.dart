import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../../core/data/firestore_convert.dart';

/// What happened, for the friends feed (spec §6, §8.6).
enum ActivityType { started, finished, favorited, rated, session }

/// One public feed event: `activities/{id}`.
@immutable
class Activity {
  const Activity({
    required this.id,
    required this.actorUid,
    required this.actorName,
    required this.type,
    required this.bookTitle,
    required this.createdAt,
    this.actorUsername,
    this.bookCoverUrl,
    this.rating,
    this.minutes,
  });

  final String id;
  final String actorUid;
  final String actorName;
  final String? actorUsername;
  final ActivityType type;
  final String bookTitle;
  final String? bookCoverUrl;
  final double? rating;
  final int? minutes;
  final DateTime createdAt;

  Map<String, Object?> toMap() => {
    'actorUid': actorUid,
    'actorName': actorName,
    'actorUsername': actorUsername,
    'type': type.name,
    'bookTitle': bookTitle,
    'bookCoverUrl': bookCoverUrl,
    'rating': rating,
    'minutes': minutes,
    'createdAt': writeDate(createdAt),
  };

  factory Activity.fromMap(String id, Map<String, dynamic> map) => Activity(
    id: id,
    actorUid: map['actorUid'] as String? ?? '',
    actorName: map['actorName'] as String? ?? '',
    actorUsername: map['actorUsername'] as String?,
    type: readEnum(ActivityType.values, map['type'], ActivityType.started),
    bookTitle: map['bookTitle'] as String? ?? '',
    bookCoverUrl: map['bookCoverUrl'] as String?,
    rating: readDouble(map['rating']),
    minutes: readInt(map['minutes']),
    createdAt: readDate(map['createdAt']) ?? DateTime.now(),
  );

  factory Activity.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) =>
      Activity.fromMap(doc.id, doc.data() ?? const {});
}
