import 'package:bookbloom/app.dart';
import 'package:bookbloom/core/data/data_providers.dart';
import 'package:bookbloom/core/theme/typography.dart';
import 'package:bookbloom/features/auth/auth_providers.dart';
import 'package:bookbloom/features/auth/auth_repository.dart';
import 'package:bookbloom/features/auth/user_profile_repository.dart';
import 'package:bookbloom/features/books/book_search_api.dart';
import 'package:bookbloom/features/help/tour/tour_controller.dart';
import 'package:bookbloom/features/settings/settings_notifier.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pumps the whole app with in-memory auth. [asGuest] starts signed in as a
/// guest so the main tabs are visible.
Future<LocalAuthRepository> pumpApp(
  WidgetTester tester, {
  Size size = const Size(400, 800),
  Map<String, Object> prefs = const {'settings.locale': 'en'},
  bool asGuest = true,
  LocalAuthRepository? auth,
  LocalUserProfileRepository? profiles,
  FakeFirebaseFirestore? firestore,
  BookSearchApi? search,
  double textScale = 1,
  bool tour = false,
  List<Override> overrides = const [],
}) async {
  useGoogleFonts = false;
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  if (textScale != 1) {
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  }
  // The welcome tour is tested on its own; skip it everywhere else.
  SharedPreferences.setMockInitialValues({'onboarding.done': true, ...prefs});
  final sp = await SharedPreferences.getInstance();
  final repo = auth ?? LocalAuthRepository();
  if (asGuest && repo.currentUser == null) await repo.continueAsGuest();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sp),
        authRepositoryProvider.overrideWithValue(repo),
        userProfileRepositoryProvider.overrideWithValue(
          profiles ?? LocalUserProfileRepository(),
        ),
        firestoreProvider.overrideWithValue(
          firestore ?? FakeFirebaseFirestore(),
        ),
        if (search != null) bookSearchApiProvider.overrideWithValue(search),
        if (!tour) tourAutoStartProvider.overrideWithValue(false),
        ...overrides,
      ],
      child: const BookbloomApp(),
    ),
  );
  await tester.pumpAndSettle();
  return repo;
}

/// Scrolls the page's main list until [finder] is built and visible
/// (long lists only build what's on screen).
Future<void> scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: find
        .descendant(
          of: find.byType(ListView).last,
          matching: find.byType(Scrollable),
        )
        .first,
  );
  await tester.pumpAndSettle();
}
