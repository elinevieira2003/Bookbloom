// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTagline => 'Grow your reading, one page at a time.';

  @override
  String get navShelves => 'Shelves';

  @override
  String get navFocus => 'Focus';

  @override
  String get navFriends => 'Friends';

  @override
  String get navProfile => 'Profile';

  @override
  String get navSettings => 'Settings';

  @override
  String get helpTooltip => 'Help';

  @override
  String get accountTooltip => 'Account';

  @override
  String get comingSoonTitle => 'Coming soon';

  @override
  String get shelvesPlaceholder =>
      'Your three shelves will live here: Reading, Want to read and Read.';

  @override
  String get focusPlaceholder =>
      'Start a reading timer and grow a little plant for your garden.';

  @override
  String get friendsPlaceholder =>
      'Follow friends and see what they are reading.';

  @override
  String get profilePlaceholder =>
      'Your favorite books and what you finished lately.';

  @override
  String get helpTitle => 'Help';

  @override
  String get helpPlaceholder =>
      'Short answers to common questions will appear here.';

  @override
  String helpSectionLabel(String section) {
    return 'You came from: $section';
  }

  @override
  String get accountGuest => 'Guest';

  @override
  String get accountGuestInfo =>
      'Sign in will arrive soon. For now you are browsing as a guest.';

  @override
  String get close => 'Close';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsThemeMode => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsColorTheme => 'App colors';

  @override
  String get colorBrown => 'Brown';

  @override
  String get colorWine => 'Wine';

  @override
  String get colorPetrol => 'Petrol blue';

  @override
  String get colorRust => 'Rust';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get backTooltip => 'Back';
}
