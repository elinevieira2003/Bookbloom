import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/data/data_providers.dart';
import '../auth/auth_providers.dart';
import 'settings_notifier.dart';

/// Keeps theme, color, font and language with the account, in
/// `users/{uid}.settings`, so they come back after signing in on another
/// browser (or in the fresh browser `flutter run` opens every time).
///
/// Every change is saved on the device and on the account. When someone
/// signs in, the newest copy wins: the account's, or this device's if it
/// was changed more recently (e.g. the language picked on the login page).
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

  Future<void> upload(AppSettings settings, DateTime changedAt) async {
    final doc = userDoc();
    if (doc == null) return;
    try {
      await doc.set({
        'settings': {
          ...SettingsNotifier.toMap(settings),
          'changedAt': Timestamp.fromDate(changedAt),
        },
      }, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Could not save settings to the account: $e');
    }
  }

  notifier.onChanged = upload;
  ref.onDispose(() => notifier.onChanged = null);

  Future<void> restore() async {
    final doc = userDoc();
    if (doc == null) return;
    try {
      final snap = await doc.get();
      final remote = snap.data()?['settings'];
      final local = notifier.changedAt;
      if (remote is Map<String, dynamic>) {
        final at = remote['changedAt'];
        final remoteAt = at is Timestamp ? at.toDate() : DateTime(2000);
        if (local == null || remoteAt.isAfter(local)) {
          notifier.applyFromAccount(SettingsNotifier.fromMap(remote), remoteAt);
          return;
        }
      }
      // Nothing on the account yet, or this device is newer.
      if (local != null) await upload(ref.read(settingsProvider), local);
    } catch (e) {
      debugPrint('Could not load settings from the account: $e');
    }
  }

  ref.listen<String?>(authStateProvider.select((a) => a.value?.uid), (_, uid) {
    if (uid != null) restore();
  }, fireImmediately: true);
});
