import 'package:bookbloom/features/auth/auth_repository.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

/// Lets the tour find its next widget (it looks every 50 ms).
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.pumpAndSettle();
}

Future<void> next(WidgetTester tester) async {
  await tester.tap(find.text('Next'));
  await settle(tester);
}

void main() {
  testWidgets('starts after the first sign-in and walks every screen', (
    tester,
  ) async {
    final auth = await pumpApp(tester, tour: true);
    await settle(tester);
    expect(find.text('Add a book'), findsOneWidget);
    expect(find.text('1 of 10'), findsOneWidget);

    await next(tester);
    expect(find.text('Your shelves'), findsOneWidget);
    await next(tester);
    expect(find.text('Help on every screen'), findsOneWidget);
    await next(tester);
    expect(find.text('Your account'), findsOneWidget);
    await next(tester);
    expect(find.text('Read and grow a plant'), findsOneWidget);
    await next(tester);
    expect(find.text('Your garden'), findsOneWidget);
    await next(tester);
    // Guests are told why Friends needs an account.
    expect(
      find.text(
        'Friends need an account. Create one here, and your books come with you.',
      ),
      findsOneWidget,
    );

    // Back goes one step back.
    await tester.tap(find.text('Back'));
    await settle(tester);
    expect(find.text('Your garden'), findsOneWidget);
    await next(tester);

    await next(tester);
    expect(find.text('Your profile'), findsOneWidget);
    await next(tester);
    expect(find.text('Make it yours'), findsOneWidget);
    await next(tester);
    expect(find.text('See this again'), findsOneWidget);
    expect(find.text('10 of 10'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await settle(tester);

    expect(find.text('See this again'), findsNothing);
    final sp = await SharedPreferences.getInstance();
    expect(sp.getBool('tour.done.${auth.currentUser!.uid}'), isTrue);
    // Back on the shelves, nothing in the way.
    expect(find.text('Add book'), findsWidgets);
  });

  testWidgets('is shown only once per account', (tester) async {
    final auth = LocalAuthRepository();
    await auth.continueAsGuest();
    await pumpApp(
      tester,
      tour: true,
      auth: auth,
      prefs: {
        'settings.locale': 'en',
        'tour.done.${auth.currentUser!.uid}': true,
      },
    );
    await settle(tester);
    expect(find.text('Add a book'), findsNothing);
  });

  testWidgets('Skip and Esc end the tour', (tester) async {
    final auth = await pumpApp(tester, tour: true);
    await settle(tester);
    await tester.tap(find.text('Skip'));
    await settle(tester);
    expect(find.text('Add a book'), findsNothing);
    final sp = await SharedPreferences.getInstance();
    expect(sp.getBool('tour.done.${auth.currentUser!.uid}'), isTrue);
  });

  testWidgets('Esc on the keyboard skips', (tester) async {
    await pumpApp(tester, tour: true);
    await settle(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await settle(tester);
    expect(find.text('Add a book'), findsNothing);
  });

  testWidgets('Replay tutorial: the pages, then the tour', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Settings').last);
    await tester.pumpAndSettle();
    await scrollTo(tester, find.text('Replay tutorial'));
    await tester.tap(find.text('Replay tutorial'));
    await tester.pumpAndSettle();
    expect(find.text('Your books, on shelves'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await settle(tester);
    expect(find.text('Add a book'), findsOneWidget);
    expect(find.text('1 of 10'), findsOneWidget);
  });

  testWidgets('bubble fits a 320 px phone at 140% text', (tester) async {
    await pumpApp(
      tester,
      tour: true,
      size: const Size(320, 640),
      textScale: 1.4,
      prefs: const {'settings.locale': 'pt'},
    );
    await settle(tester);
    for (var i = 0; i < 9; i++) {
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Próximo'));
      await settle(tester);
    }
    expect(find.text('Concluir'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('works with the side rail on desktop', (tester) async {
    await pumpApp(tester, tour: true, size: const Size(1400, 900));
    await settle(tester);
    for (var i = 0; i < 9; i++) {
      await next(tester);
    }
    expect(find.text('See this again'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
