import 'package:bookbloom/core/theme/palette.dart';
import 'package:bookbloom/features/auth/auth_repository.dart';
import 'package:bookbloom/features/settings/settings_notifier.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  late FakeFirebaseFirestore db;
  late LocalAuthRepository auth;

  setUp(() async {
    db = FakeFirebaseFirestore();
    auth = LocalAuthRepository();
    await auth.continueAsGuest();
  });

  ProviderContainer containerOf(WidgetTester tester) =>
      ProviderScope.containerOf(tester.element(find.byType(Scaffold).first));

  testWidgets('settings saved on the account come back on a new browser', (
    tester,
  ) async {
    await db.doc('users/${auth.currentUser!.uid}').set({
      'settings': {
        'locale': 'pt',
        'seed': 'wine',
        'themeMode': 'dark',
        'font': 'nunito',
        'changedAt': Timestamp.fromDate(DateTime(2026, 12, 1)),
      },
    });
    // A fresh browser: nothing changed on this device yet.
    await pumpApp(tester, auth: auth, firestore: db, prefs: const {});
    await tester.pumpAndSettle();
    final s = containerOf(tester).read(settingsProvider);
    expect(s.locale, const Locale('pt'));
    expect(s.seed, SeedPreset.wine);
    expect(s.themeMode, ThemeMode.dark);
    expect(find.text('Estantes'), findsWidgets);
  });

  testWidgets('a change is saved on the account', (tester) async {
    await pumpApp(tester, auth: auth, firestore: db);
    containerOf(tester)
        .read(settingsProvider.notifier)
        .setSeed(SeedPreset.petrol);
    await tester.pumpAndSettle();
    final doc = await db.doc('users/${auth.currentUser!.uid}').get();
    expect(doc.data()?['settings']['seed'], 'petrol');
    expect(doc.data()?['settings']['changedAt']['seed'], isA<Timestamp>());
  });

  testWidgets('a newer choice on this device beats the account', (
    tester,
  ) async {
    await db.doc('users/${auth.currentUser!.uid}').set({
      'settings': {
        'locale': 'pt',
        'changedAt': Timestamp.fromDate(DateTime(2020)),
      },
    });
    await pumpApp(
      tester,
      auth: auth,
      firestore: db,
      prefs: {
        'settings.locale': 'en',
        'settings.changedAt': DateTime(2026).millisecondsSinceEpoch,
      },
    );
    await tester.pumpAndSettle();
    expect(
      containerOf(tester).read(settingsProvider).locale,
      const Locale('en'),
    );
    final doc = await db.doc('users/${auth.currentUser!.uid}').get();
    expect(doc.data()?['settings']['locale'], 'en');
  });

  testWidgets(
    'a language picked on the login page keeps the theme from the account',
    (tester) async {
      await db.doc('users/${auth.currentUser!.uid}').set({
        'settings': {
          'themeMode': 'dark',
          'seed': 'wine',
          'locale': 'en',
          'changedAt': {
            'themeMode': Timestamp.fromDate(DateTime(2026, 12, 1)),
            'seed': Timestamp.fromDate(DateTime(2026, 12, 1)),
            'locale': Timestamp.fromDate(DateTime(2026, 12, 1)),
          },
        },
      });
      // New browser: only the language was chosen (on the login page).
      await pumpApp(
        tester,
        auth: auth,
        firestore: db,
        prefs: {
          'settings.locale': 'pt',
          'settings.at.locale': DateTime(2026, 12, 10).millisecondsSinceEpoch,
        },
      );
      await tester.pumpAndSettle();
      final s = containerOf(tester).read(settingsProvider);
      expect(s.seed, SeedPreset.wine);
      expect(s.themeMode, ThemeMode.dark);
      expect(s.locale, const Locale('pt'));
      final doc = await db.doc('users/${auth.currentUser!.uid}').get();
      expect(doc.data()?['settings']['locale'], 'pt');
      expect(doc.data()?['settings']['seed'], 'wine');
    },
  );
}
