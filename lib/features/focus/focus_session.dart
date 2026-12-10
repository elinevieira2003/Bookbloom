import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../../core/data/firestore_convert.dart';

/// The plant grown during a focus session, and how long it takes to grow
/// fully (spec §8.4).
enum PlantType {
  flower(Duration(minutes: 15)),
  bush(Duration(minutes: 30)),
  tree(Duration(minutes: 60));

  const PlantType(this.growTime);
  final Duration growTime;

  /// Growth stage 0–4 (seed → sprout → small → medium → full) after
  /// [elapsed] time.
  int stageAfter(Duration elapsed) {
    if (elapsed <= Duration.zero) return 0;
    final fraction = elapsed.inMilliseconds / growTime.inMilliseconds;
    return (fraction * 4).floor().clamp(0, 4);
  }
}

/// A finished reading timer: `users/{uid}/sessions/{id}`.
@immutable
class FocusSession {
  const FocusSession({
    required this.id,
    required this.bookId,
    required this.bookTitle,
    required this.startPage,
    required this.endPage,
    required this.minutes,
    required this.plantType,
    required this.plantStage,
    required this.startedAt,
    required this.endedAt,
  });

  final String id;
  final String bookId;
  final String bookTitle;
  final int startPage;
  final int endPage;
  final int minutes;
  final PlantType plantType;

  /// 0–4; 4 means fully grown.
  final int plantStage;
  final DateTime startedAt;
  final DateTime endedAt;

  bool get completed => plantStage >= 4;
  int get pagesRead => (endPage - startPage).clamp(0, 1 << 30);

  Map<String, Object?> toMap() => {
    'bookId': bookId,
    'bookTitle': bookTitle,
    'startPage': startPage,
    'endPage': endPage,
    'minutes': minutes,
    'plantType': plantType.name,
    'plantStage': plantStage,
    'completed': completed,
    'startedAt': writeDate(startedAt),
    'endedAt': writeDate(endedAt),
  };

  factory FocusSession.fromMap(String id, Map<String, dynamic> map) {
    final ended = readDate(map['endedAt']) ?? DateTime.now();
    return FocusSession(
      id: id,
      bookId: map['bookId'] as String? ?? '',
      bookTitle: map['bookTitle'] as String? ?? '',
      startPage: readInt(map['startPage']) ?? 0,
      endPage: readInt(map['endPage']) ?? 0,
      minutes: readInt(map['minutes']) ?? 0,
      plantType: readEnum(PlantType.values, map['plantType'], PlantType.flower),
      plantStage: (readInt(map['plantStage']) ?? 0).clamp(0, 4),
      startedAt: readDate(map['startedAt']) ?? ended,
      endedAt: ended,
    );
  }

  factory FocusSession.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) =>
      FocusSession.fromMap(doc.id, doc.data() ?? const {});
}
