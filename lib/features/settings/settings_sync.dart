import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/data/data_providers.dart';
import '../auth/auth_providers.dart';
import 'settings_notifier.dart';

/// Keeps theme, color, font and language with the account, in
/// `users/{uid}.settings`, so they come back after signing in on another
/// browser (e.g. the live site, or the fresh browser `flutter run` opens).
///
/// Each setting carries its own "changed at" time (`settings.changedAt`).
/// On sign-in the two copies are merged **per setting**: the newer choice
/// wins, and whatever the device has that the account lacks is uploaded.
final settingsSyncProvider = Provider<void>((ref) {
  final notifier = ref.read(settingsProvider.notifier);

  DocumentReference<Map<String, dynamic>>? userDoc() {
    final uid = ref.read(authStateProvider).value?.uid;
    if (uid == null) return null;
    try {
      return ref.read(firestoreProvider).collection('users').doc(uid);
    } catch (_) {
      return null; // demo mode: no Firestore
    }
  }

  Future<void> upload(AppSettings s, Map<String, DateTime> at) async {
    final doc = userDoc();
    if (doc == null || at.isEmpty) return;
    final values = SettingsNotifier.toMap(s);
    try {
      await doc.set({
        'settings': {
          for (final f in at.keys) f: values[f],
          'changedAt': {
            for (final e in at.entries) e.key: Timestamp.fromDate(e.value),
          },
        },
      }, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Could not save settings to the account: $e');
    }
  }

  notifier.onChanged = (s, field, at) => upload(s, {field: at});
  ref.onDispose(() => notifier.onChanged = null);

  Future<void> restore() async {
    final doc = userDoc();
    if (doc == null) return;
    try {
      final snap = await doc.get();
      final remote = snap.data()?['settings'];
      final remoteValues = remote is Map<String, dynamic>
          ? remote
          : const <String, dynamic>{};
      // Per-setting times; older copies had one time for everything.
      final rawAt = remoteValues['changedAt'];
      final remoteAt = <String, DateTime>{
        for (final f in SettingsNotifier.fields)
          if (rawAt is Map && rawAt[f] is Timestamp)
            f: (rawAt[f] as Timestamp).toDate()
          else if (rawAt is Timestamp && remoteValues.containsKey(f))
            f: rawAt.toDate(),
      };
      final localAt = notifier.changedAt;
      final local = SettingsNotifier.toMap(ref.read(settingsProvider));

      final merged = <String, Object?>{...local};
      final mergedAt = <String, DateTime>{...localAt};
      final toUpload = <String, DateTime>{};
      for (final f in SettingsNotifier.fields) {
        final r = remoteAt[f];
        final l = localAt[f];
        if (r != null && (l == null || r.isAfter(l))) {
          merged[f] = remoteValues[f];
          mergedAt[f] = r;
        } else if (l != null && (r == null || l.isAfter(r))) {
          toUpload[f] = l;
        }
      }
      final settings = SettingsNotifier.fromMap(merged);
      notifier.applyMerged(settings, mergedAt);
      await upload(settings, toUpload);
    } catch (e) {
      debugPrint('Could not load settings from the account: $e');
    }
  }

  ref.listen<String?>(authStateProvider.select((a) => a.value?.uid), (_, uid) {
    if (uid != null) restore();
  }, fireImmediately: true);
});
