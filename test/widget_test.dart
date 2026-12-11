import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

void main() {
  testWidgets('phone shows bottom bar and tabs navigate', (tester) async {
    await pumpApp(tester, prefs: {'settings.locale': 'en'});
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    await tester.tap(find.text('Focus'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Add a book first, then come back to grow a plant while you read.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);
  });

  testWidgets('wide window shows navigation rail', (tester) async {
    await pumpApp(tester, size: const Size(800, 800));
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    await pumpApp(tester, size: const Size(1400, 900));
    final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
    expect(rail.extended, isTrue);
  });

  testWidgets('Portuguese strings come from ARB', (tester) async {
    await pumpApp(tester, prefs: {'settings.locale': 'pt'});
    expect(find.text('Estantes'), findsWidgets);
    expect(find.text('Ajustes'), findsOneWidget);
  });

  testWidgets('switching language in settings updates the UI', (tester) async {
    await pumpApp(tester, prefs: {'settings.locale': 'en'});
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await scrollTo(tester, find.text('English'));
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    // 23 languages: search to bring Portuguese into view.
    await tester.enterText(find.byType(TextField).last, 'portu');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Português'));
    await tester.pumpAndSettle();
    expect(find.text('Ajustes'), findsWidgets);
  });

  testWidgets('help button opens help at the current section', (tester) async {
    await pumpApp(tester, prefs: {'settings.locale': 'en'});
    await tester.tap(find.byTooltip('Help'));
    await tester.pumpAndSettle();
    // The Shelves topic is open; the others stay closed.
    expect(find.text('What are the three shelves?'), findsOneWidget);
    expect(find.text('How does the focus timer work?'), findsNothing);
  });

  testWidgets('account button opens the account sheet', (tester) async {
    await pumpApp(tester, prefs: {'settings.locale': 'en'});
    await tester.tap(find.byTooltip('Account'));
    await tester.pumpAndSettle();
    expect(find.text('Guest'), findsOneWidget);
  });

  testWidgets('picking an app color changes the theme and is saved', (
    tester,
  ) async {
    await pumpApp(tester, prefs: {'settings.locale': 'pt'});
    await tester.tap(find.text('Ajustes'));
    await tester.pumpAndSettle();
    expect(find.text('Cores do app'), findsOneWidget);
    final before = Theme.of(tester.element(find.text('Marrom'))).colorScheme;

    await tester.tap(find.text('Vinho'));
    await tester.pumpAndSettle();
    final after = Theme.of(tester.element(find.text('Vinho'))).colorScheme;
    expect(after.primary, isNot(before.primary));

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('settings.seed'), 'wine');
  });

  testWidgets('saved app color is loaded on start', (tester) async {
    await pumpApp(
      tester,
      prefs: {'settings.locale': 'en', 'settings.seed': 'petrol'},
    );
    final ctx = tester.element(find.byType(NavigationBar));
    expect(Theme.of(ctx).colorScheme.primary, const Color(0xFF203F44));
  });
}
