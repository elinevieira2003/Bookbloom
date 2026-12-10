import 'package:cloud_firestore/cloud_firestore.dart';

import '../books/book.dart';
import 'activity.dart';

/// Who did something, as shown in the feed.
typedef Actor = ({String uid, String name, String? username});

/// Public feed events in `activities` (spec §6).
class ActivityRepository {
  ActivityRepository(this._db);

  final FirebaseFirestore _db;

  /// Firestore `whereIn` accepts at most 30 values.
  static const whereInLimit = 30;
  static const feedLimit = 50;

  /// Focus sessions shorter than this don't appear in the feed.
  static const minSessionMinutes = 5;

  CollectionReference<Map<String, dynamic>> get _activities =>
      _db.collection('activities');

  /// Records an event. Callers skip this for guests (no social profile).
  Future<void> record({
    required Actor actor,
    required ActivityType type,
    required String bookTitle,
    String? bookCoverUrl,
    double? rating,
    int? minutes,
  }) async {
    if (type == ActivityType.session &&
        (minutes == null || minutes < minSessionMinutes)) {
      return;
    }
    await _activities.add({
      ...Activity(
        id: '',
        actorUid: actor.uid,
        actorName: actor.name,
        actorUsername: actor.username,
        type: type,
        bookTitle: bookTitle,
        bookCoverUrl: bookCoverUrl,
        rating: rating,
        minutes: minutes,
        createdAt: DateTime.now(),
      ).toMap(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// Which event (if any) a book change should create (spec §6).
  static ActivityType? typeForChange(Book before, Book after) {
    if (before.status != after.status) {
      if (after.status == BookStatus.reading) return ActivityType.started;
      if (after.status == BookStatus.read) return ActivityType.finished;
    }
    if (!before.favorite && after.favorite) return ActivityType.favorited;
    if (after.rating != null && after.rating != before.rating) {
      return ActivityType.rated;
    }
    return null;
  }

  /// Newest events from the people in [uids], at most [feedLimit].
  /// Splits into chunks of 30 because of the `whereIn` limit.
  Future<List<Activity>> feed(List<String> uids) async {
    if (uids.isEmpty) return const [];
    final chunks = <List<String>>[
      for (var i = 0; i < uids.length; i += whereInLimit)
        uids.sublist(i, (i + whereInLimit).clamp(0, uids.length)),
    ];
    final results = await Future.wait(
      chunks.map(
        (chunk) => _activities
            .where('actorUid', whereIn: chunk)
            .orderBy('createdAt', descending: true)
            .limit(feedLimit)
            .get(),
      ),
    );
    final all = [for (final snap in results) ...snap.docs.map(Activity.fromDoc)]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return all.take(feedLimit).toList();
  }
}
