import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pt'),
  ];

  /// One-line tagline under the app name
  ///
  /// In en, this message translates to:
  /// **'Grow your reading, one page at a time.'**
  String get appTagline;

  /// Bottom navigation label for the shelves (home) tab
  ///
  /// In en, this message translates to:
  /// **'Shelves'**
  String get navShelves;

  /// Navigation label for the focus timer and garden tab
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get navFocus;

  /// Navigation label for the friends tab
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get navFriends;

  /// Navigation label for the profile tab
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// Navigation label for the settings tab
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// Tooltip on the ? button in the app bar
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get helpTooltip;

  /// Tooltip on the avatar button in the app bar
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTooltip;

  /// Title on placeholder screens
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoonTitle;

  /// No description provided for @shelvesPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your three shelves will live here: Reading, Want to read and Read.'**
  String get shelvesPlaceholder;

  /// No description provided for @focusPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Start a reading timer and grow a little plant for your garden.'**
  String get focusPlaceholder;

  /// No description provided for @friendsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Follow friends and see what they are reading.'**
  String get friendsPlaceholder;

  /// No description provided for @profilePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your favorite books and what you finished lately.'**
  String get profilePlaceholder;

  /// No description provided for @helpTitle.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get helpTitle;

  /// No description provided for @helpPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Short answers to common questions will appear here.'**
  String get helpPlaceholder;

  /// No description provided for @helpSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'You came from: {section}'**
  String helpSectionLabel(String section);

  /// No description provided for @accountGuest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get accountGuest;

  /// No description provided for @accountGuestInfo.
  ///
  /// In en, this message translates to:
  /// **'Guest — your data is saved on this device\'s account only. Create an account to keep it safe.'**
  String get accountGuestInfo;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsThemeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeMode;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @settingsColorTheme.
  ///
  /// In en, this message translates to:
  /// **'App colors'**
  String get settingsColorTheme;

  /// No description provided for @colorBrown.
  ///
  /// In en, this message translates to:
  /// **'Brown'**
  String get colorBrown;

  /// No description provided for @colorWine.
  ///
  /// In en, this message translates to:
  /// **'Wine'**
  String get colorWine;

  /// No description provided for @colorPetrol.
  ///
  /// In en, this message translates to:
  /// **'Petrol blue'**
  String get colorPetrol;

  /// No description provided for @colorRust.
  ///
  /// In en, this message translates to:
  /// **'Rust'**
  String get colorRust;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @backTooltip.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backTooltip;

  /// No description provided for @loginModeSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginModeSignIn;

  /// No description provided for @loginModeCreate.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get loginModeCreate;

  /// No description provided for @loginEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get loginEmail;

  /// No description provided for @loginPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPassword;

  /// No description provided for @loginConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get loginConfirmPassword;

  /// No description provided for @loginShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get loginShowPassword;

  /// No description provided for @loginHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get loginHidePassword;

  /// No description provided for @loginForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get loginForgotPassword;

  /// No description provided for @loginGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get loginGoogle;

  /// No description provided for @loginGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue without account'**
  String get loginGuest;

  /// No description provided for @loginOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get loginOr;

  /// No description provided for @loginMadeBy.
  ///
  /// In en, this message translates to:
  /// **'Made by: {members}'**
  String loginMadeBy(String members);

  /// No description provided for @loginBackToApp.
  ///
  /// In en, this message translates to:
  /// **'Back to the app'**
  String get loginBackToApp;

  /// No description provided for @loginUpgradeHint.
  ///
  /// In en, this message translates to:
  /// **'Create an account to keep your books safe. Everything you added as a guest comes with you.'**
  String get loginUpgradeHint;

  /// No description provided for @loginDemoMode.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: Firebase isn\'t connected yet, so accounts only last until you reload the page.'**
  String get loginDemoMode;

  /// No description provided for @loginSignInInstead.
  ///
  /// In en, this message translates to:
  /// **'Sign in instead'**
  String get loginSignInInstead;

  /// No description provided for @validationEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email, like name@example.com.'**
  String get validationEmail;

  /// No description provided for @validationPasswordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your password.'**
  String get validationPasswordEmpty;

  /// No description provided for @validationPasswordShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 6 characters.'**
  String get validationPasswordShort;

  /// No description provided for @validationPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'The passwords don\'t match.'**
  String get validationPasswordMismatch;

  /// No description provided for @errInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'That email doesn\'t look right. Check for typos.'**
  String get errInvalidEmail;

  /// No description provided for @errWrongCredentials.
  ///
  /// In en, this message translates to:
  /// **'Email or password is incorrect.'**
  String get errWrongCredentials;

  /// No description provided for @errEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'There\'s already an account with this email.'**
  String get errEmailInUse;

  /// No description provided for @errWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Pick a stronger password (at least 6 characters).'**
  String get errWeakPassword;

  /// No description provided for @errNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check it and try again.'**
  String get errNetwork;

  /// No description provided for @errTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many tries. Please wait a minute and try again.'**
  String get errTooManyRequests;

  /// No description provided for @errUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been turned off.'**
  String get errUserDisabled;

  /// No description provided for @errPopupBlocked.
  ///
  /// In en, this message translates to:
  /// **'Your browser blocked the Google window. Allow pop-ups and try again.'**
  String get errPopupBlocked;

  /// No description provided for @errProviderDisabled.
  ///
  /// In en, this message translates to:
  /// **'This way of signing in isn\'t available right now.'**
  String get errProviderDisabled;

  /// No description provided for @errUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errUnknown;

  /// No description provided for @resetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get resetTitle;

  /// No description provided for @resetBody.
  ///
  /// In en, this message translates to:
  /// **'We\'ll email you a link to choose a new password.'**
  String get resetBody;

  /// No description provided for @resetSend.
  ///
  /// In en, this message translates to:
  /// **'Send link'**
  String get resetSend;

  /// No description provided for @resetSent.
  ///
  /// In en, this message translates to:
  /// **'Check your inbox: we sent a link to {email}.'**
  String resetSent(String email);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @welcomeSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Welcome! You\'re signed in.'**
  String get welcomeSignedIn;

  /// No description provided for @guestLinkedMessage.
  ///
  /// In en, this message translates to:
  /// **'Account created. Your guest books are safe in it.'**
  String get guestLinkedMessage;

  /// No description provided for @guestNotMergedMessage.
  ///
  /// In en, this message translates to:
  /// **'You\'re in your existing account. Books added as a guest were not moved into it.'**
  String get guestNotMergedMessage;

  /// No description provided for @usernameTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your @username'**
  String get usernameTitle;

  /// No description provided for @usernameBody.
  ///
  /// In en, this message translates to:
  /// **'This is how friends will find you. Use 3–20 lowercase letters, numbers or _.'**
  String get usernameBody;

  /// No description provided for @usernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameLabel;

  /// No description provided for @usernameChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get usernameChecking;

  /// No description provided for @usernameAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available!'**
  String get usernameAvailable;

  /// No description provided for @usernameTaken.
  ///
  /// In en, this message translates to:
  /// **'Already taken. Try another one.'**
  String get usernameTaken;

  /// No description provided for @usernameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use 3–20 lowercase letters, numbers or _.'**
  String get usernameInvalid;

  /// No description provided for @usernameCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t check right now. Try again.'**
  String get usernameCheckFailed;

  /// No description provided for @usernameContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get usernameContinue;

  /// No description provided for @accountSignInOrCreate.
  ///
  /// In en, this message translates to:
  /// **'Create account / Sign in'**
  String get accountSignInOrCreate;

  /// No description provided for @accountLogOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get accountLogOut;

  /// No description provided for @logoutGuestTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out of the guest account?'**
  String get logoutGuestTitle;

  /// No description provided for @logoutGuestBody.
  ///
  /// In en, this message translates to:
  /// **'Guest books can\'t be recovered after you log out. Create an account first to keep them.'**
  String get logoutGuestBody;

  /// No description provided for @logoutGuestConfirm.
  ///
  /// In en, this message translates to:
  /// **'Log out and lose data'**
  String get logoutGuestConfirm;

  /// No description provided for @languagePickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get languagePickerTitle;

  /// No description provided for @languageSearch.
  ///
  /// In en, this message translates to:
  /// **'Search languages'**
  String get languageSearch;

  /// No description provided for @languageNoResults.
  ///
  /// In en, this message translates to:
  /// **'No language found.'**
  String get languageNoResults;

  /// No description provided for @languageButtonTooltip.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get languageButtonTooltip;

  /// No description provided for @loadingLabel.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loadingLabel;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @loadError.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load this right now. Check your connection and try again.'**
  String get loadError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
