import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../settings/settings_notifier.dart';

/// One stop of the guided tour: the tab it happens on, the widget it points
/// at (a [TourAnchor] id) and its text.
class TourStep {
  const TourStep(this.route, this.anchor, this.title, this.body);

  final String route;
  final String anchor;
  final String Function(AppLocalizations l) title;
  final String Function(AppLocalizations l, {required bool guest}) body;
}

/// The tour, in order (shelves → focus → friends → profile → settings).
final tourSteps = <TourStep>[
  TourStep(
    '/shelves',
    'shelves.add',
    (l) => l.tourAddTitle,
    (l, {required guest}) => l.tourAddBody,
  ),
  TourStep(
    '/shelves',
    'shelves.shelves',
    (l) => l.tourShelvesTitle,
    (l, {required guest}) => l.tourShelvesBody,
  ),
  TourStep(
    '/shelves',
    'help.shelves',
    (l) => l.tourHelpTitle,
    (l, {required guest}) => l.tourHelpBody,
  ),
  TourStep(
    '/shelves',
    'account.shelves',
    (l) => l.tourAccountTitle,
    (l, {required guest}) => l.tourAccountBody,
  ),
  TourStep(
    '/focus',
    'focus.plants',
    (l) => l.tourFocusTitle,
    (l, {required guest}) => l.tourFocusBody,
  ),
  TourStep(
    '/focus',
    'focus.garden',
    (l) => l.tourGardenTitle,
    (l, {required guest}) => l.tourGardenBody,
  ),
  TourStep(
    '/friends',
    'friends.main',
    (l) => l.tourFriendsTitle,
    (l, {required guest}) => guest ? l.tourFriendsGuestBody : l.tourFriendsBody,
  ),
  TourStep(
    '/profile',
    'profile.favorites',
    (l) => l.tourProfileTitle,
    (l, {required guest}) => l.tourProfileBody,
  ),
  TourStep(
    '/settings',
    'settings.appearance',
    (l) => l.tourSettingsTitle,
    (l, {required guest}) => l.tourSettingsBody,
  ),
  TourStep(
    '/settings',
    'settings.replay',
    (l) => l.tourReplayTitle,
    (l, {required guest}) => l.tourReplayBody,
  ),
];

/// Starts the tour by itself after someone's first sign-in. Tests turn it
/// off so the bubbles don't cover every other test.
final tourAutoStartProvider = Provider<bool>((ref) => true);

/// The current tour step (index into [tourSteps]), or null when no tour is
/// running. "Seen" is remembered per account on this device.
class TourController extends Notifier<int?> {
  static String _key(String uid) => 'tour.done.$uid';

  @override
  int? build() => null;

  bool seenBy(String uid) =>
      ref.read(sharedPreferencesProvider).getBool(_key(uid)) ?? false;

  void start() => state = 0;

  void next() {
    final i = state;
    if (i == null) return;
    state = i + 1 < tourSteps.length ? i + 1 : null;
  }

  void back() {
    final i = state;
    if (i != null && i > 0) state = i - 1;
  }

  /// Ends the tour (finished or skipped) and remembers it for [uid].
  void end(String? uid) {
    state = null;
    if (uid != null) {
      ref.read(sharedPreferencesProvider).setBool(_key(uid), true);
    }
  }
}

final tourProvider = NotifierProvider<TourController, int?>(TourController.new);
