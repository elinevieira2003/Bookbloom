import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../settings/settings_notifier.dart';
import 'focus_session.dart';

/// "Now", injectable so tests can move time forward.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

/// A focus timer that is running (or paused). Saved on the device so it
/// survives a page reload or app restart (spec §8.4).
@immutable
class RunningFocus {
  const RunningFocus({
    required this.bookId,
    required this.bookTitle,
    required this.startPage,
    required this.plant,
    required this.startedAt,
    this.pageCount,
    this.pausedAt,
    this.pausedTotal = Duration.zero,
  });

  final String bookId;
  final String bookTitle;
  final int startPage;
  final int? pageCount;
  final PlantType plant;
  final DateTime startedAt;

  /// Set while paused.
  final DateTime? pausedAt;

  /// Time spent paused before the current pause.
  final Duration pausedTotal;

  bool get isPaused => pausedAt != null;

  /// Reading time so far (pauses don't count).
  Duration elapsed(DateTime now) {
    final end = pausedAt ?? now;
    final d = end.difference(startedAt) - pausedTotal;
    return d.isNegative ? Duration.zero : d;
  }

  int stage(DateTime now) => plant.stageAfter(elapsed(now));

  /// 0–1 towards a fully grown plant.
  double growth(DateTime now) =>
      (elapsed(now).inMilliseconds / plant.growTime.inMilliseconds).clamp(
        0.0,
        1.0,
      );

  RunningFocus copyWith({
    DateTime? Function()? pausedAt,
    Duration? pausedTotal,
  }) => RunningFocus(
    bookId: bookId,
    bookTitle: bookTitle,
    startPage: startPage,
    pageCount: pageCount,
    plant: plant,
    startedAt: startedAt,
    pausedAt: pausedAt != null ? pausedAt() : this.pausedAt,
    pausedTotal: pausedTotal ?? this.pausedTotal,
  );

  Map<String, Object?> toJson() => {
    'bookId': bookId,
    'bookTitle': bookTitle,
    'startPage': startPage,
    'pageCount': pageCount,
    'plant': plant.name,
    'startedAt': startedAt.millisecondsSinceEpoch,
    'pausedAt': pausedAt?.millisecondsSinceEpoch,
    'pausedTotalMs': pausedTotal.inMilliseconds,
  };

  static RunningFocus? fromJson(Map<String, dynamic> j) {
    final started = j['startedAt'];
    final bookId = j['bookId'];
    if (started is! int || bookId is! String) return null;
    final paused = j['pausedAt'];
    return RunningFocus(
      bookId: bookId,
      bookTitle: j['bookTitle'] as String? ?? '',
      startPage: j['startPage'] as int? ?? 0,
      pageCount: j['pageCount'] as int?,
      plant:
          PlantType.values.where((p) => p.name == j['plant']).firstOrNull ??
          PlantType.flower,
      startedAt: DateTime.fromMillisecondsSinceEpoch(started),
      pausedAt: paused is int
          ? DateTime.fromMillisecondsSinceEpoch(paused)
          : null,
      pausedTotal: Duration(milliseconds: j['pausedTotalMs'] as int? ?? 0),
    );
  }
}

/// The focus timer. Keeps running when you leave the screen, and is
/// restored from `shared_preferences` after a reload (spec §8.4).
class FocusSessionNotifier extends Notifier<RunningFocus?> {
  static const _key = 'focus.running';

  DateTime _now() => ref.read(clockProvider)();

  @override
  RunningFocus? build() {
    final raw = ref.read(sharedPreferencesProvider).getString(_key);
    if (raw == null) return null;
    try {
      return RunningFocus.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  void _save(RunningFocus? value) {
    state = value;
    final prefs = ref.read(sharedPreferencesProvider);
    if (value == null) {
      prefs.remove(_key);
    } else {
      prefs.setString(_key, jsonEncode(value.toJson()));
    }
  }

  void start({
    required String bookId,
    required String bookTitle,
    required int startPage,
    required PlantType plant,
    int? pageCount,
  }) => _save(
    RunningFocus(
      bookId: bookId,
      bookTitle: bookTitle,
      startPage: startPage,
      pageCount: pageCount,
      plant: plant,
      startedAt: _now(),
    ),
  );

  void pause() {
    final s = state;
    if (s == null || s.isPaused) return;
    _save(s.copyWith(pausedAt: _now));
  }

  void resume() {
    final s = state;
    if (s == null || !s.isPaused) return;
    final pausedFor = _now().difference(s.pausedAt!);
    _save(
      s.copyWith(pausedAt: () => null, pausedTotal: s.pausedTotal + pausedFor),
    );
  }

  /// Stops the timer and forgets it (after the session was saved).
  void clear() => _save(null);
}

final focusSessionProvider =
    NotifierProvider<FocusSessionNotifier, RunningFocus?>(
      FocusSessionNotifier.new,
    );
