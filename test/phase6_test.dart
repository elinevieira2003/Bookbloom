import 'package:bookbloom/core/theme/typography.dart';
import 'package:bookbloom/features/focus/focus_session.dart';
import 'package:bookbloom/features/settings/settings_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

Future<void> openSettings(WidgetTester tester) async {
  await tester.tap(find.text('Settings').last);
  await tester.pumpAndSettle();
}

double appTextScale(WidgetTester tester) =>
    MediaQuery.textScalerOf(tester.element(find.byType(NavigationBar)))
        .scale(10) /
    10;

void main() {
  group('settings', () {
    test('new settings survive a save and load', () {
      const s = AppSettings(
        font: AppFont.nunito,
        textScale: 1.25,
        defaultPlant: PlantType.tree,
        finishAlert: false,
      );
      final back = SettingsNotifier.fromMap(SettingsNotifier.toMap(s));
      expect(back.font, AppFont.nunito);
      expect(back.textScale, 1.25);
      expect(back.defaultPlant, PlantType.tree);
      expect(back.finishAlert, isFalse);
      // Bad or missing values fall back to safe defaults.
      final odd = SettingsNotifier.fromMap({
        'textScale': '9',
        'finishAlert': 1,
      });
      expect(odd.textScale, AppSettings.maxTextScale);
      expect(odd.finishAlert, isTrue);
      expect(SettingsNotifier.fromMap({}).textScale, 1.0);
    });

    testWidgets('font, text size, plant and sound are applied and saved', (
      tester,
    ) async {
      await pumpApp(tester);
      await openSettings(tester);
      expect(appTextScale(tester), 1.0);

      await scrollTo(tester, find.text('Nunito'));
      await tester.tap(find.text('Nunito'));
      await tester.pumpAndSettle();

      await scrollTo(tester, find.byTooltip('Larger text'));
      await tester.tap(find.byTooltip('Larger text'));
      await tester.pumpAndSettle();
      expect(find.text('105%'), findsOneWidget);
      expect(appTextScale(tester), closeTo(1.05, 0.001));

      await scrollTo(tester, find.text('Tree'));
      await tester.tap(find.text('Tree'));
      await tester.pumpAndSettle();
      await scrollTo(tester, find.text('Sound and vibration'));
      await tester.tap(find.text('Sound and vibration'));
      await tester.pumpAndSettle();

      final sp = await SharedPreferences.getInstance();
      expect(sp.getString('settings.font'), 'nunito');
      expect(sp.getString('settings.textScale'), '1.05');
      expect(sp.getString('settings.defaultPlant'), 'tree');
      expect(sp.getString('settings.finishAlert'), 'false');
    });

    testWidgets('reset appearance, then undo', (tester) async {
      await pumpApp(
        tester,
        prefs: const {
          'settings.locale': 'en',
          'settings.themeMode': 'dark',
          'settings.font': 'merriweather',
          'settings.textScale': '1.20',
          'settings.defaultPlant': 'tree',
        },
      );
      await openSettings(tester);
      final reset = find.text('Reset appearance to default');
      await scrollTo(tester, reset);
      await tester.tap(reset);
      await tester.pumpAndSettle();
      expect(find.text('Appearance is back to default.'), findsOneWidget);

      final sp = await SharedPreferences.getInstance();
      expect(sp.getString('settings.themeMode'), 'system');
      expect(sp.getString('settings.font'), 'lora');
      expect(sp.getString('settings.textScale'), '1.00');
      // Not part of the appearance: kept.
      expect(sp.getString('settings.defaultPlant'), 'tree');

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(sp.getString('settings.themeMode'), 'dark');
      expect(sp.getString('settings.font'), 'merriweather');
      expect(sp.getString('settings.textScale'), '1.20');
    });

    testWidgets('About shows the app name, version and group', (tester) async {
      await pumpApp(tester);
      await openSettings(tester);
      final about = find.text('About Bookbloom');
      await scrollTo(tester, about);
      await tester.tap(about);
      await tester.pumpAndSettle();
      expect(find.text('Version 1.0.0'), findsWidgets);
      expect(find.text('Group members'), findsOneWidget);
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(find.text('Group members'), findsNothing);
    });
  });

  group('help', () {
    testWidgets('each screen opens its own topic', (tester) async {
      await pumpApp(tester);
      await tester.tap(find.text('Focus').last);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Help'));
      await tester.pumpAndSettle();
      expect(find.text('How does the focus timer work?'), findsOneWidget);
      expect(find.text('What are the three shelves?'), findsNothing);

      // Other topics open on tap.
      await tester.scrollUntilVisible(
        find.text('Shelves'),
        -200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Shelves'));
      await tester.pumpAndSettle();
      expect(find.text('What are the three shelves?'), findsOneWidget);
    });

    testWidgets('help works in Portuguese', (tester) async {
      await pumpApp(tester, prefs: const {'settings.locale': 'pt'});
      await tester.tap(find.byTooltip('Ajuda'));
      await tester.pumpAndSettle();
      expect(find.text('O que são as três estantes?'), findsOneWidget);
    });
  });

  group('onboarding', () {
    testWidgets('first run shows the tour, then sign in', (tester) async {
      await pumpApp(
        tester,
        asGuest: false,
        prefs: const {'settings.locale': 'en', 'onboarding.done': false},
      );
      expect(find.text('Your books, on shelves'), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Grow plants while you read'), findsOneWidget);
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Follow your friends'), findsOneWidget);
      await tester.tap(find.text('Get started'));
      await tester.pumpAndSettle();

      expect(find.text('Continue without account'), findsOneWidget);
      final sp = await SharedPreferences.getInstance();
      expect(sp.getBool('onboarding.done'), isTrue);
    });

    testWidgets('Skip ends the tour at once', (tester) async {
      await pumpApp(
        tester,
        prefs: const {'settings.locale': 'en', 'onboarding.done': false},
      );
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();
      // A guest goes straight to the shelves.
      expect(find.text('Add book'), findsWidgets);
    });

    testWidgets('replay from Settings returns to Settings', (tester) async {
      await pumpApp(tester);
      await openSettings(tester);
      final replay = find.text('Replay tutorial');
      await scrollTo(tester, replay);
      await tester.tap(replay);
      await tester.pumpAndSettle();
      expect(find.text('Your books, on shelves'), findsOneWidget);
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();
      expect(find.text('Replay tutorial'), findsOneWidget);
    });
  });

  group('fits a 320 px phone at 140% text', () {
    testWidgets('settings', (tester) async {
      await pumpApp(tester, size: const Size(320, 640), textScale: 1.4);
      await openSettings(tester);
      final list = find.byType(Scrollable).first;
      for (var i = 0; i < 12; i++) {
        await tester.drag(list, const Offset(0, -300));
        await tester.pumpAndSettle();
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets('settings at the largest app text size', (tester) async {
      await pumpApp(
        tester,
        size: const Size(320, 640),
        textScale: 1.4,
        prefs: const {'settings.locale': 'pt', 'settings.textScale': '1.40'},
      );
      await tester.tap(find.text('Ajustes').last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('help, all topics open', (tester) async {
      await pumpApp(tester, size: const Size(320, 640), textScale: 1.4);
      await tester.tap(find.byTooltip('Help'));
      await tester.pumpAndSettle();
      for (final t in ['Adding books', 'Focus & garden', 'Friends']) {
        await scrollTo(tester, find.text(t));
        await tester.tap(find.text(t));
        await tester.pumpAndSettle();
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets('onboarding', (tester) async {
      await pumpApp(
        tester,
        size: const Size(320, 560),
        textScale: 1.4,
        prefs: const {'settings.locale': 'pt', 'onboarding.done': false},
      );
      for (var i = 0; i < 2; i++) {
        await tester.tap(find.text('Próximo'));
        await tester.pumpAndSettle();
      }
      expect(find.text('Começar'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
