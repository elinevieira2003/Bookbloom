import 'package:bookbloom/core/router.dart';
import 'package:bookbloom/features/auth/app_user.dart';
import 'package:bookbloom/features/auth/auth_repository.dart';
import 'package:bookbloom/features/auth/login_screen.dart';
import 'package:bookbloom/features/auth/user_profile_repository.dart';
import 'package:bookbloom/features/auth/username_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Finder field(String label) => find.widgetWithText(TextFormField, label);

/// The submit button (not the segmented toggle with the same text).
Finder submit(String label) => find.widgetWithText(FilledButton, label);

Future<void> settle(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pumpAndSettle();
}

void main() {
  group('authRedirect', () {
    const guest = AppUser(uid: 'g', isGuest: true);
    const member = AppUser(uid: 'm', isGuest: false, email: 'a@b.co');

    String? go(
      AsyncValue<AppUser?> auth,
      String location, {
      AsyncValue<bool> needs = const AsyncData(false),
    }) => authRedirect(auth: auth, needsUsername: needs, location: location);

    test('waits on the splash while auth is loading', () {
      expect(go(const AsyncLoading(), '/shelves'), '/');
      expect(go(const AsyncLoading(), '/'), isNull);
    });

    test('signed out goes to login but may open help', () {
      expect(go(const AsyncData(null), '/shelves'), '/login');
      expect(go(const AsyncData(null), '/login'), isNull);
      expect(go(const AsyncData(null), '/help/account'), isNull);
    });

    test('guest uses the app and may open login to upgrade', () {
      expect(go(const AsyncData(guest), '/'), '/shelves');
      expect(go(const AsyncData(guest), '/focus'), isNull);
      expect(go(const AsyncData(guest), '/login'), isNull);
    });

    test('member without username must pick one first', () {
      expect(
        go(const AsyncData(member), '/shelves', needs: const AsyncData(true)),
        '/welcome',
      );
      expect(
        go(const AsyncData(member), '/welcome', needs: const AsyncData(true)),
        isNull,
      );
      expect(
        go(const AsyncData(member), '/login', needs: const AsyncLoading()),
        '/',
      );
    });

    test('member with username never sees login or welcome', () {
      expect(go(const AsyncData(member), '/login'), '/shelves');
      expect(go(const AsyncData(member), '/welcome'), '/shelves');
      expect(go(const AsyncData(member), '/profile'), isNull);
    });
  });

  group('helpers', () {
    test('suggestUsername makes valid names', () {
      expect(suggestUsername('Ana.Souza@mail.com'), 'ana_souza');
      expect(suggestUsername('jo@x.io'), 'joreader');
      expect(suggestUsername(null), 'reader');
      expect(
        suggestUsername('a_very_long_name_that_goes_on@x.io').length,
        lessThanOrEqualTo(20),
      );
      for (final s in ['Ana.Souza@mail.com', 'jo@x.io', 'ÉLINE@x.com']) {
        expect(kUsernamePattern.hasMatch(suggestUsername(s)), isTrue);
      }
    });

    test('Firebase codes map to friendly failures', () {
      expect(failureFromCode('wrong-password'), AuthFailure.wrongCredentials);
      expect(
        failureFromCode('invalid-credential'),
        AuthFailure.wrongCredentials,
      );
      expect(failureFromCode('email-already-in-use'), AuthFailure.emailInUse);
      expect(failureFromCode('network-request-failed'), AuthFailure.network);
      expect(failureFromCode('popup-closed-by-user'), AuthFailure.cancelled);
      expect(failureFromCode('something-new'), AuthFailure.unknown);
    });
  });

  group('login screen', () {
    testWidgets('signed out shows login with members footer', (tester) async {
      await pumpApp(tester, asGuest: false);
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.textContaining('Made by:'), findsOneWidget);
      expect(find.text('Continue without account'), findsOneWidget);
      expect(field('Confirm password'), findsNothing);

      await tester.tap(find.text('Create account').first);
      await tester.pumpAndSettle();
      expect(field('Confirm password'), findsOneWidget);
    });

    testWidgets('shows inline validation, never raw errors', (tester) async {
      await pumpApp(tester, asGuest: false);
      await tester.tap(submit('Sign in'));
      await tester.pumpAndSettle();
      expect(
        find.text('Enter a valid email, like name@example.com.'),
        findsOneWidget,
      );
      expect(find.text('Enter your password.'), findsOneWidget);

      await tester.enterText(field('Email'), 'nobody@example.com');
      await tester.enterText(field('Password'), 'secret1');
      await tester.tap(submit('Sign in'));
      await tester.pumpAndSettle();
      expect(find.text('Email or password is incorrect.'), findsOneWidget);
    });

    testWidgets('create account → choose username → shelves', (tester) async {
      await pumpApp(
        tester,
        asGuest: false,
        profiles: LocalUserProfileRepository(takenUsernames: ['ana']),
      );
      await tester.tap(find.text('Create account').first);
      await tester.pumpAndSettle();
      await tester.enterText(field('Email'), 'ana@example.com');
      await tester.enterText(field('Password'), 'secret1');
      await tester.enterText(field('Confirm password'), 'secret2');
      await tester.tap(submit('Create account'));
      await tester.pumpAndSettle();
      expect(find.text("The passwords don't match."), findsOneWidget);

      await tester.enterText(field('Confirm password'), 'secret1');
      await tester.tap(submit('Create account'));
      await settle(tester);

      expect(find.byType(UsernameScreen), findsOneWidget);
      // Suggested from the email, but someone already has it.
      expect(find.text('ana'), findsOneWidget);
      expect(find.text('Already taken. Try another one.'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Ana_Reads');
      await settle(tester);
      expect(find.text('ana_reads'), findsOneWidget);
      expect(find.text('Available!'), findsOneWidget);

      await tester.tap(find.text('Continue'));
      await settle(tester);
      expect(find.byType(NavigationBar), findsOneWidget);

      // The account sheet shows the chosen @username, not the email prefix.
      await tester.tap(find.byTooltip('Account'));
      await settle(tester);
      expect(find.text('@ana_reads'), findsOneWidget);
    });

    testWidgets('guest can upgrade and keeps the same account', (tester) async {
      final auth = await pumpApp(tester, asGuest: false);
      await tester.tap(find.text('Continue without account'));
      await tester.pumpAndSettle();
      expect(find.byType(NavigationBar), findsOneWidget);
      final guestUid = auth.currentUser!.uid;

      await tester.tap(find.byTooltip('Account'));
      await tester.pumpAndSettle();
      expect(find.text('Guest'), findsOneWidget);
      await tester.tap(find.text('Create account / Sign in'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.text('Continue without account'), findsNothing);

      await tester.tap(find.text('Create account').first);
      await tester.pumpAndSettle();
      await tester.enterText(field('Email'), 'leo@example.com');
      await tester.enterText(field('Password'), 'secret1');
      await tester.enterText(field('Confirm password'), 'secret1');
      await tester.tap(submit('Create account'));
      await settle(tester);

      expect(auth.currentUser!.uid, guestUid);
      expect(auth.currentUser!.isGuest, isFalse);
      expect(
        find.text('Account created. Your guest books are safe in it.'),
        findsOneWidget,
      );
      expect(find.byType(UsernameScreen), findsOneWidget);
    });

    testWidgets('guest signing into an existing account is told', (
      tester,
    ) async {
      final auth = LocalAuthRepository();
      await auth.createAccount('mia@example.com', 'secret1');
      await auth.signOut();
      await auth.continueAsGuest();
      final profiles = LocalUserProfileRepository();
      await profiles.claimUsername(
        const AppUser(uid: 'local-1', isGuest: false),
        'mia',
      );
      await pumpApp(tester, auth: auth, profiles: profiles);

      await tester.tap(find.byTooltip('Account'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Create account / Sign in'));
      await tester.pumpAndSettle();
      await tester.enterText(field('Email'), 'mia@example.com');
      await tester.enterText(field('Password'), 'secret1');
      await tester.tap(submit('Sign in'));
      await settle(tester);

      expect(find.textContaining('were not moved into it'), findsOneWidget);
      expect(find.byType(NavigationBar), findsOneWidget);
    });

    testWidgets('guest log out asks first, then returns to login', (
      tester,
    ) async {
      await pumpApp(tester);
      await tester.tap(find.byTooltip('Account'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Log out'));
      await tester.pumpAndSettle();
      expect(find.text('Log out of the guest account?'), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsNothing);

      await tester.tap(find.text('Log out'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Log out and lose data'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('account shows the email for members', (tester) async {
      final auth = LocalAuthRepository();
      await auth.createAccount('noa@example.com', 'secret1');
      final profiles = LocalUserProfileRepository();
      await profiles.claimUsername(auth.currentUser!, 'noa');
      await pumpApp(tester, auth: auth, profiles: profiles);

      await tester.tap(find.byTooltip('Account'));
      await tester.pumpAndSettle();
      expect(find.text('noa@example.com'), findsOneWidget);
      await tester.tap(find.text('Log out'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('flag picker on login switches the language', (tester) async {
      await pumpApp(tester, asGuest: false);
      await tester.tap(find.byTooltip('Change language'));
      await tester.pumpAndSettle();
      expect(find.text('Choose your language'), findsOneWidget);

      await tester.enterText(find.byType(TextField).last, 'portug');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Português').last);
      await tester.pumpAndSettle();
      expect(find.text('Continuar sem conta'), findsOneWidget);
    });

    testWidgets('forgot password sends a reset link', (tester) async {
      await pumpApp(tester, asGuest: false);
      await tester.enterText(field('Email'), 'ana@example.com');
      await tester.tap(find.text('Forgot password?'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send link'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('we sent a link to ana@example.com'),
        findsOneWidget,
      );
    });

    testWidgets('login fits a 320 px phone at 140% text', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.4;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpApp(tester, asGuest: false, size: const Size(320, 640));
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Create account').first);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
