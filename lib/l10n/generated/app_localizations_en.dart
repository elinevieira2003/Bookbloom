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
      'Guest — your data is saved on this device\'s account only. Create an account to keep it safe.';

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

  @override
  String get loginModeSignIn => 'Sign in';

  @override
  String get loginModeCreate => 'Create account';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginConfirmPassword => 'Confirm password';

  @override
  String get loginShowPassword => 'Show password';

  @override
  String get loginHidePassword => 'Hide password';

  @override
  String get loginForgotPassword => 'Forgot password?';

  @override
  String get loginGoogle => 'Continue with Google';

  @override
  String get loginGuest => 'Continue without account';

  @override
  String get loginOr => 'or';

  @override
  String loginMadeBy(String members) {
    return 'Made by: $members';
  }

  @override
  String get loginBackToApp => 'Back to the app';

  @override
  String get loginUpgradeHint =>
      'Create an account to keep your books safe. Everything you added as a guest comes with you.';

  @override
  String get loginDemoMode =>
      'Demo mode: Firebase isn\'t connected yet, so accounts only last until you reload the page.';

  @override
  String get loginSignInInstead => 'Sign in instead';

  @override
  String get validationEmail => 'Enter a valid email, like name@example.com.';

  @override
  String get validationPasswordEmpty => 'Enter your password.';

  @override
  String get validationPasswordShort => 'Use at least 6 characters.';

  @override
  String get validationPasswordMismatch => 'The passwords don\'t match.';

  @override
  String get errInvalidEmail =>
      'That email doesn\'t look right. Check for typos.';

  @override
  String get errWrongCredentials => 'Email or password is incorrect.';

  @override
  String get errEmailInUse => 'There\'s already an account with this email.';

  @override
  String get errWeakPassword =>
      'Pick a stronger password (at least 6 characters).';

  @override
  String get errNetwork => 'No internet connection. Check it and try again.';

  @override
  String get errTooManyRequests =>
      'Too many tries. Please wait a minute and try again.';

  @override
  String get errUserDisabled => 'This account has been turned off.';

  @override
  String get errPopupBlocked =>
      'Your browser blocked the Google window. Allow pop-ups and try again.';

  @override
  String get errProviderDisabled =>
      'This way of signing in isn\'t available right now.';

  @override
  String get errUnknown => 'Something went wrong. Please try again.';

  @override
  String get resetTitle => 'Reset your password';

  @override
  String get resetBody => 'We\'ll email you a link to choose a new password.';

  @override
  String get resetSend => 'Send link';

  @override
  String resetSent(String email) {
    return 'Check your inbox: we sent a link to $email.';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get welcomeSignedIn => 'Welcome! You\'re signed in.';

  @override
  String get guestLinkedMessage =>
      'Account created. Your guest books are safe in it.';

  @override
  String get guestNotMergedMessage =>
      'You\'re in your existing account. Books added as a guest were not moved into it.';

  @override
  String get usernameTitle => 'Choose your @username';

  @override
  String get usernameBody =>
      'This is how friends will find you. Use 3–20 lowercase letters, numbers or _.';

  @override
  String get usernameLabel => 'Username';

  @override
  String get usernameChecking => 'Checking…';

  @override
  String get usernameAvailable => 'Available!';

  @override
  String get usernameTaken => 'Already taken. Try another one.';

  @override
  String get usernameInvalid => 'Use 3–20 lowercase letters, numbers or _.';

  @override
  String get usernameCheckFailed => 'We couldn\'t check right now. Try again.';

  @override
  String get usernameContinue => 'Continue';

  @override
  String get accountSignInOrCreate => 'Create account / Sign in';

  @override
  String get accountLogOut => 'Log out';

  @override
  String get logoutGuestTitle => 'Log out of the guest account?';

  @override
  String get logoutGuestBody =>
      'Guest books can\'t be recovered after you log out. Create an account first to keep them.';

  @override
  String get logoutGuestConfirm => 'Log out and lose data';

  @override
  String get languagePickerTitle => 'Choose your language';

  @override
  String get languageSearch => 'Search languages';

  @override
  String get languageNoResults => 'No language found.';

  @override
  String get languageButtonTooltip => 'Change language';

  @override
  String get loadingLabel => 'Loading…';

  @override
  String get retry => 'Try again';

  @override
  String get loadError =>
      'We couldn\'t load this right now. Check your connection and try again.';
}
