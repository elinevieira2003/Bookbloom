import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_jv.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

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
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fil'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('jv'),
    Locale('ko'),
    Locale('ml'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('ta'),
    Locale('tr'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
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

  /// No description provided for @helpTitle.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get helpTitle;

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

  /// No description provided for @shelfWant.
  ///
  /// In en, this message translates to:
  /// **'Want to read'**
  String get shelfWant;

  /// No description provided for @shelfReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get shelfReading;

  /// No description provided for @shelfRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get shelfRead;

  /// No description provided for @unknownAuthor.
  ///
  /// In en, this message translates to:
  /// **'Unknown author'**
  String get unknownAuthor;

  /// No description provided for @spineSemantics.
  ///
  /// In en, this message translates to:
  /// **'{title} by {author}, {status}, {percent}%'**
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  );

  /// No description provided for @bookCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No books} =1{1 book} other{{count} books}}'**
  String bookCount(int count);

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @emptyReading.
  ///
  /// In en, this message translates to:
  /// **'Your shelf is empty — add the book you\'re reading now.'**
  String get emptyReading;

  /// No description provided for @emptyWant.
  ///
  /// In en, this message translates to:
  /// **'No books saved for later yet. Add one you\'d love to read.'**
  String get emptyWant;

  /// No description provided for @emptyRead.
  ///
  /// In en, this message translates to:
  /// **'Books you finish will rest here. You\'ve got this!'**
  String get emptyRead;

  /// No description provided for @emptyShelfGeneric.
  ///
  /// In en, this message translates to:
  /// **'This shelf is empty for now.'**
  String get emptyShelfGeneric;

  /// No description provided for @addBook.
  ///
  /// In en, this message translates to:
  /// **'Add book'**
  String get addBook;

  /// No description provided for @favorite.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get favorite;

  /// No description provided for @unfavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get unfavorite;

  /// No description provided for @ratingLabel.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get ratingLabel;

  /// No description provided for @notRated.
  ///
  /// In en, this message translates to:
  /// **'Not rated yet'**
  String get notRated;

  /// No description provided for @ratingValue.
  ///
  /// In en, this message translates to:
  /// **'{value} of 5 stars'**
  String ratingValue(String value);

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Title, author or ISBN'**
  String get searchHint;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @searchLangPt.
  ///
  /// In en, this message translates to:
  /// **'Português'**
  String get searchLangPt;

  /// No description provided for @searchLangEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get searchLangEn;

  /// No description provided for @searchLangAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get searchLangAll;

  /// No description provided for @addManually.
  ///
  /// In en, this message translates to:
  /// **'Can\'t find it? Add manually'**
  String get addManually;

  /// No description provided for @searchIntro.
  ///
  /// In en, this message translates to:
  /// **'Type a title, an author or an ISBN to find your book.'**
  String get searchIntro;

  /// No description provided for @searchError.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t search right now. Check your connection and try again.'**
  String get searchError;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No books found for \"{query}\".'**
  String searchNoResults(String query);

  /// No description provided for @pagesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 page} other{{count} pages}}'**
  String pagesCount(int count);

  /// No description provided for @addedToShelf.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" is on your {shelf} shelf.'**
  String addedToShelf(String title, String shelf);

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @saveError.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t save that. Please try again.'**
  String get saveError;

  /// No description provided for @addToShelfTitle.
  ///
  /// In en, this message translates to:
  /// **'Add to shelf'**
  String get addToShelfTitle;

  /// No description provided for @addOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional: rate it or mark as favorite'**
  String get addOptional;

  /// No description provided for @addManuallyTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a book manually'**
  String get addManuallyTitle;

  /// No description provided for @fieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get fieldTitle;

  /// No description provided for @validationTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter the title.'**
  String get validationTitle;

  /// No description provided for @fieldAuthorOptional.
  ///
  /// In en, this message translates to:
  /// **'Author (optional)'**
  String get fieldAuthorOptional;

  /// No description provided for @fieldPagesOptional.
  ///
  /// In en, this message translates to:
  /// **'Number of pages (optional)'**
  String get fieldPagesOptional;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @bookDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get bookDetailsTitle;

  /// No description provided for @bookNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find this book. It may have been removed.'**
  String get bookNotFound;

  /// No description provided for @backToShelves.
  ///
  /// In en, this message translates to:
  /// **'Back to my shelves'**
  String get backToShelves;

  /// No description provided for @movedToShelf.
  ///
  /// In en, this message translates to:
  /// **'Moved to {shelf}.'**
  String movedToShelf(String shelf);

  /// No description provided for @removedFavorite.
  ///
  /// In en, this message translates to:
  /// **'Removed from favorites.'**
  String get removedFavorite;

  /// No description provided for @deletedBook.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" was removed.'**
  String deletedBook(String title);

  /// No description provided for @shelfLabel.
  ///
  /// In en, this message translates to:
  /// **'Shelf'**
  String get shelfLabel;

  /// No description provided for @removeRating.
  ///
  /// In en, this message translates to:
  /// **'Remove rating'**
  String get removeRating;

  /// No description provided for @deleteBook.
  ///
  /// In en, this message translates to:
  /// **'Remove this book'**
  String get deleteBook;

  /// No description provided for @progressLabel.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressLabel;

  /// No description provided for @pageOnly.
  ///
  /// In en, this message translates to:
  /// **'Page {page}'**
  String pageOnly(int page);

  /// No description provided for @pageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String pageOf(int page, int total);

  /// No description provided for @editPage.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editPage;

  /// No description provided for @startFocus.
  ///
  /// In en, this message translates to:
  /// **'Start focus session'**
  String get startFocus;

  /// No description provided for @sessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading sessions'**
  String get sessionsTitle;

  /// No description provided for @sessionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No focus sessions for this book yet.'**
  String get sessionsEmpty;

  /// No description provided for @minutesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 min} other{{count} min}}'**
  String minutesCount(int count);

  /// No description provided for @pagesReadCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no pages} =1{1 page read} other{{count} pages read}}'**
  String pagesReadCount(int count);

  /// No description provided for @whichPage.
  ///
  /// In en, this message translates to:
  /// **'Which page are you on?'**
  String get whichPage;

  /// No description provided for @pageNumber.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get pageNumber;

  /// No description provided for @validationPage.
  ///
  /// In en, this message translates to:
  /// **'Please enter a page number.'**
  String get validationPage;

  /// No description provided for @validationPageMax.
  ///
  /// In en, this message translates to:
  /// **'This book has {max} pages.'**
  String validationPageMax(int max);

  /// No description provided for @helpAdding.
  ///
  /// In en, this message translates to:
  /// **'Adding books'**
  String get helpAdding;

  /// No description provided for @focusTimerTab.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get focusTimerTab;

  /// No description provided for @focusGardenTab.
  ///
  /// In en, this message translates to:
  /// **'My garden'**
  String get focusGardenTab;

  /// No description provided for @focusWhatReading.
  ///
  /// In en, this message translates to:
  /// **'What are you reading?'**
  String get focusWhatReading;

  /// No description provided for @focusNoReading.
  ///
  /// In en, this message translates to:
  /// **'Nothing on your Reading shelf yet. Pick a book you want to read and we\'ll move it there.'**
  String get focusNoReading;

  /// No description provided for @focusNoBooks.
  ///
  /// In en, this message translates to:
  /// **'Add a book first, then come back to grow a plant while you read.'**
  String get focusNoBooks;

  /// No description provided for @focusStartReading.
  ///
  /// In en, this message translates to:
  /// **'Start reading'**
  String get focusStartReading;

  /// No description provided for @focusStartPage.
  ///
  /// In en, this message translates to:
  /// **'Starting page'**
  String get focusStartPage;

  /// No description provided for @focusChoosePlant.
  ///
  /// In en, this message translates to:
  /// **'Choose your plant'**
  String get focusChoosePlant;

  /// No description provided for @plantFlower.
  ///
  /// In en, this message translates to:
  /// **'Flower'**
  String get plantFlower;

  /// No description provided for @plantBush.
  ///
  /// In en, this message translates to:
  /// **'Bush'**
  String get plantBush;

  /// No description provided for @plantTree.
  ///
  /// In en, this message translates to:
  /// **'Tree'**
  String get plantTree;

  /// No description provided for @focusStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get focusStart;

  /// No description provided for @focusPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get focusPause;

  /// No description provided for @focusResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get focusResume;

  /// No description provided for @focusFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get focusFinish;

  /// No description provided for @focusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get focusPaused;

  /// No description provided for @focusFullyGrown.
  ///
  /// In en, this message translates to:
  /// **'Fully grown! Keep reading as long as you like.'**
  String get focusFullyGrown;

  /// No description provided for @focusFinishTitle.
  ///
  /// In en, this message translates to:
  /// **'Which page did you stop on?'**
  String get focusFinishTitle;

  /// No description provided for @focusPlanted.
  ///
  /// In en, this message translates to:
  /// **'Planted in your garden!'**
  String get focusPlanted;

  /// No description provided for @focusMarkReadTitle.
  ///
  /// In en, this message translates to:
  /// **'You reached the last page!'**
  String get focusMarkReadTitle;

  /// No description provided for @focusMarkRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get focusMarkRead;

  /// No description provided for @focusNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get focusNotNow;

  /// No description provided for @focusRunningPill.
  ///
  /// In en, this message translates to:
  /// **'Focus running'**
  String get focusRunningPill;

  /// No description provided for @focusRunningTooltip.
  ///
  /// In en, this message translates to:
  /// **'Back to your focus timer'**
  String get focusRunningTooltip;

  /// No description provided for @gardenEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your garden is waiting. Finish a focus session to plant your first sprout.'**
  String get gardenEmpty;

  /// No description provided for @gardenThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get gardenThisWeek;

  /// No description provided for @gardenGrown.
  ///
  /// In en, this message translates to:
  /// **'Fully grown'**
  String get gardenGrown;

  /// No description provided for @plantComplete.
  ///
  /// In en, this message translates to:
  /// **'Fully grown'**
  String get plantComplete;

  /// No description provided for @plantPartial.
  ///
  /// In en, this message translates to:
  /// **'Still growing: a little sprout to be proud of'**
  String get plantPartial;

  /// No description provided for @plantGrowTime.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min to grow'**
  String plantGrowTime(int minutes);

  /// No description provided for @focusTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more minute to grow fully} other{{count} more minutes to grow fully}}'**
  String focusTimeLeft(int count);

  /// No description provided for @validationPageMin.
  ///
  /// In en, this message translates to:
  /// **'Please enter page {min} or later.'**
  String validationPageMin(int min);

  /// No description provided for @focusMarkReadMessage.
  ///
  /// In en, this message translates to:
  /// **'Move “{title}” to your Read shelf?'**
  String focusMarkReadMessage(String title);

  /// No description provided for @plantSemantic.
  ///
  /// In en, this message translates to:
  /// **'{plant}, {percent}% grown'**
  String plantSemantic(String plant, int percent);

  /// No description provided for @focusTimerSemantic.
  ///
  /// In en, this message translates to:
  /// **'Reading time {time}'**
  String focusTimerSemantic(String time);

  /// No description provided for @gardenPlantLabel.
  ///
  /// In en, this message translates to:
  /// **'{plant} from {date}, {book}'**
  String gardenPlantLabel(String plant, String date, String book);

  /// No description provided for @gardenPlantsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No plants yet} =1{1 plant} other{{count} plants}}'**
  String gardenPlantsCount(int count);

  /// No description provided for @profileReadThisYear.
  ///
  /// In en, this message translates to:
  /// **'Read this year'**
  String get profileReadThisYear;

  /// No description provided for @profileTotalRead.
  ///
  /// In en, this message translates to:
  /// **'Books read'**
  String get profileTotalRead;

  /// No description provided for @profileHoursFocused.
  ///
  /// In en, this message translates to:
  /// **'Hours focused'**
  String get profileHoursFocused;

  /// No description provided for @profileFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorite books'**
  String get profileFavorites;

  /// No description provided for @profileEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get profileEdit;

  /// No description provided for @profileAddFavorite.
  ///
  /// In en, this message translates to:
  /// **'Add a favorite book'**
  String get profileAddFavorite;

  /// No description provided for @profileEmptySlot.
  ///
  /// In en, this message translates to:
  /// **'Empty spot'**
  String get profileEmptySlot;

  /// No description provided for @profileRecentlyRead.
  ///
  /// In en, this message translates to:
  /// **'Recently read'**
  String get profileRecentlyRead;

  /// No description provided for @profileNoRecent.
  ///
  /// In en, this message translates to:
  /// **'No finished books yet.'**
  String get profileNoRecent;

  /// No description provided for @profileNoFavoritesOther.
  ///
  /// In en, this message translates to:
  /// **'No favorites picked yet.'**
  String get profileNoFavoritesOther;

  /// No description provided for @profileGuestCard.
  ///
  /// In en, this message translates to:
  /// **'Create an account to get a public profile, follow friends and show off your favorite books. Your books come with you.'**
  String get profileGuestCard;

  /// No description provided for @createAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccountButton;

  /// No description provided for @favoritesEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'Your 4 favorite books'**
  String get favoritesEditorTitle;

  /// No description provided for @favoritesEditorHint.
  ///
  /// In en, this message translates to:
  /// **'Drag or use the arrows to change the order.'**
  String get favoritesEditorHint;

  /// No description provided for @favoritesPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a favorite'**
  String get favoritesPickTitle;

  /// No description provided for @favoritesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search your books'**
  String get favoritesSearchHint;

  /// No description provided for @favoritesNoBooks.
  ///
  /// In en, this message translates to:
  /// **'Add books to your shelves first, then pick your favorites here.'**
  String get favoritesNoBooks;

  /// No description provided for @favoritesNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No book matches that.'**
  String get favoritesNoMatch;

  /// No description provided for @favoritesAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a book'**
  String get favoritesAdd;

  /// No description provided for @favoritesSaved.
  ///
  /// In en, this message translates to:
  /// **'Favorites saved'**
  String get favoritesSaved;

  /// No description provided for @moveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get moveUp;

  /// No description provided for @moveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get moveDown;

  /// No description provided for @removeFavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get removeFavorite;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @followingButton.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get followingButton;

  /// No description provided for @friendsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Find friends by @username or name'**
  String get friendsSearchHint;

  /// No description provided for @friendsNoResults.
  ///
  /// In en, this message translates to:
  /// **'No one found. Check the @username and try again.'**
  String get friendsNoResults;

  /// No description provided for @friendsFollowingEmpty.
  ///
  /// In en, this message translates to:
  /// **'You don\'t follow anyone yet.'**
  String get friendsFollowingEmpty;

  /// No description provided for @friendsFeedTitle.
  ///
  /// In en, this message translates to:
  /// **'What your friends are reading'**
  String get friendsFeedTitle;

  /// No description provided for @friendsFeedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Follow friends to see what they\'re reading.'**
  String get friendsFeedEmpty;

  /// No description provided for @friendsFeedQuiet.
  ///
  /// In en, this message translates to:
  /// **'Your friends haven\'t shared anything yet. Come back soon!'**
  String get friendsFeedQuiet;

  /// No description provided for @friendsFind.
  ///
  /// In en, this message translates to:
  /// **'Find friends'**
  String get friendsFind;

  /// No description provided for @friendsGuestTitle.
  ///
  /// In en, this message translates to:
  /// **'Friends need an account'**
  String get friendsGuestTitle;

  /// No description provided for @friendsGuestBody.
  ///
  /// In en, this message translates to:
  /// **'To follow friends and share what you read, you need a public profile. Create an account and your guest books come with you.'**
  String get friendsGuestBody;

  /// No description provided for @friendsYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get friendsYou;

  /// No description provided for @timeJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get timeJustNow;

  /// No description provided for @timeYesterday.
  ///
  /// In en, this message translates to:
  /// **'yesterday'**
  String get timeYesterday;

  /// No description provided for @profileNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find @{username}.'**
  String profileNotFound(String username);

  /// No description provided for @followedMessage.
  ///
  /// In en, this message translates to:
  /// **'You\'re following {name}.'**
  String followedMessage(String name);

  /// No description provided for @unfollowedMessage.
  ///
  /// In en, this message translates to:
  /// **'You unfollowed {name}.'**
  String unfollowedMessage(String name);

  /// No description provided for @friendsFollowingCount.
  ///
  /// In en, this message translates to:
  /// **'Following ({count})'**
  String friendsFollowingCount(int count);

  /// No description provided for @activityStarted.
  ///
  /// In en, this message translates to:
  /// **'{name} started reading {title}'**
  String activityStarted(String name, String title);

  /// No description provided for @activityFinished.
  ///
  /// In en, this message translates to:
  /// **'{name} finished {title}'**
  String activityFinished(String name, String title);

  /// No description provided for @activityFavorited.
  ///
  /// In en, this message translates to:
  /// **'{name} favorited {title}'**
  String activityFavorited(String name, String title);

  /// No description provided for @activityRated.
  ///
  /// In en, this message translates to:
  /// **'{name} rated {title}'**
  String activityRated(String name, String title);

  /// No description provided for @activitySession.
  ///
  /// In en, this message translates to:
  /// **'{name} read {title} for {minutes} min'**
  String activitySession(String name, String title, int minutes);

  /// No description provided for @timeMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String timeMinutesAgo(int count);

  /// No description provided for @timeHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} h ago'**
  String timeHoursAgo(int count);

  /// No description provided for @timeDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String timeDaysAgo(int count);

  /// No description provided for @favoriteSlotLabel.
  ///
  /// In en, this message translates to:
  /// **'Favorite {position}: {title}'**
  String favoriteSlotLabel(int position, String title);

  /// No description provided for @hoursValue.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String hoursValue(String hours);

  /// No description provided for @shelfOrderSaved.
  ///
  /// In en, this message translates to:
  /// **'New order saved.'**
  String get shelfOrderSaved;

  /// No description provided for @moveLeft.
  ///
  /// In en, this message translates to:
  /// **'Move left'**
  String get moveLeft;

  /// No description provided for @moveRight.
  ///
  /// In en, this message translates to:
  /// **'Move right'**
  String get moveRight;

  /// No description provided for @reorderHint.
  ///
  /// In en, this message translates to:
  /// **'Long-press a book and drag it to change its place, or use the arrows.'**
  String get reorderHint;

  /// No description provided for @addConfirm.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addConfirm;

  /// No description provided for @friendsFollowersCount.
  ///
  /// In en, this message translates to:
  /// **'Followers ({count})'**
  String friendsFollowersCount(int count);

  /// No description provided for @friendsFollowersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No one follows you yet. Share your @username with your friends!'**
  String get friendsFollowersEmpty;

  /// No description provided for @newFollowersTitle.
  ///
  /// In en, this message translates to:
  /// **'New followers'**
  String get newFollowersTitle;

  /// No description provided for @followBack.
  ///
  /// In en, this message translates to:
  /// **'Follow back'**
  String get followBack;

  /// No description provided for @newFollowersSeen.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get newFollowersSeen;

  /// No description provided for @followedYouWhen.
  ///
  /// In en, this message translates to:
  /// **'Started following you · {when}'**
  String followedYouWhen(String when);

  /// No description provided for @settingsFont.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get settingsFont;

  /// Badge next to the default font
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get fontDefault;

  /// No description provided for @settingsTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get settingsTextSize;

  /// No description provided for @settingsTextSizeValue.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String settingsTextSizeValue(int percent);

  /// Live sample sentence under the text size slider
  ///
  /// In en, this message translates to:
  /// **'The best stories grow one page at a time.'**
  String get settingsTextSample;

  /// No description provided for @settingsTextSmaller.
  ///
  /// In en, this message translates to:
  /// **'Smaller text'**
  String get settingsTextSmaller;

  /// No description provided for @settingsTextLarger.
  ///
  /// In en, this message translates to:
  /// **'Larger text'**
  String get settingsTextLarger;

  /// No description provided for @settingsResetAppearance.
  ///
  /// In en, this message translates to:
  /// **'Reset appearance to default'**
  String get settingsResetAppearance;

  /// No description provided for @settingsResetDone.
  ///
  /// In en, this message translates to:
  /// **'Appearance is back to default.'**
  String get settingsResetDone;

  /// No description provided for @settingsDefaultPlant.
  ///
  /// In en, this message translates to:
  /// **'Default plant'**
  String get settingsDefaultPlant;

  /// No description provided for @settingsDefaultPlantHint.
  ///
  /// In en, this message translates to:
  /// **'Already picked when you open the timer.'**
  String get settingsDefaultPlantHint;

  /// No description provided for @settingsFinishAlert.
  ///
  /// In en, this message translates to:
  /// **'Sound and vibration'**
  String get settingsFinishAlert;

  /// No description provided for @settingsFinishAlertHint.
  ///
  /// In en, this message translates to:
  /// **'A soft chime when your plant is fully grown.'**
  String get settingsFinishAlertHint;

  /// No description provided for @settingsHelpAbout.
  ///
  /// In en, this message translates to:
  /// **'Help & about'**
  String get settingsHelpAbout;

  /// No description provided for @settingsReplayTutorial.
  ///
  /// In en, this message translates to:
  /// **'Replay tutorial'**
  String get settingsReplayTutorial;

  /// No description provided for @settingsHelpHint.
  ///
  /// In en, this message translates to:
  /// **'Short answers to common questions'**
  String get settingsHelpHint;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About {appName}'**
  String settingsAbout(String appName);

  /// No description provided for @aboutVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String aboutVersion(String version);

  /// No description provided for @aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'A cozy reading tracker: shelves for your books, a garden that grows while you read, and friends to share it with.'**
  String get aboutDescription;

  /// No description provided for @aboutCourse.
  ///
  /// In en, this message translates to:
  /// **'Made for the Mobile Development course.'**
  String get aboutCourse;

  /// No description provided for @aboutMembers.
  ///
  /// In en, this message translates to:
  /// **'Group members'**
  String get aboutMembers;

  /// No description provided for @helpIntro.
  ///
  /// In en, this message translates to:
  /// **'Short answers to common questions. Tap a topic to open it.'**
  String get helpIntro;

  /// No description provided for @helpFocusGarden.
  ///
  /// In en, this message translates to:
  /// **'Focus & garden'**
  String get helpFocusGarden;

  /// No description provided for @helpStillStuck.
  ///
  /// In en, this message translates to:
  /// **'Want to see the welcome tour again?'**
  String get helpStillStuck;

  /// No description provided for @helpShelvesQ1.
  ///
  /// In en, this message translates to:
  /// **'What are the three shelves?'**
  String get helpShelvesQ1;

  /// No description provided for @helpShelvesA1.
  ///
  /// In en, this message translates to:
  /// **'Reading is what you have open now, Want to read is your wish list, and Read is everything you finished.'**
  String get helpShelvesA1;

  /// No description provided for @helpShelvesQ2.
  ///
  /// In en, this message translates to:
  /// **'How do I move a book to another shelf?'**
  String get helpShelvesQ2;

  /// No description provided for @helpShelvesA2.
  ///
  /// In en, this message translates to:
  /// **'Tap the book, then pick Want to read, Reading or Read at the top. You can undo it right away.'**
  String get helpShelvesA2;

  /// No description provided for @helpShelvesQ3.
  ///
  /// In en, this message translates to:
  /// **'Can I change the order of my books?'**
  String get helpShelvesQ3;

  /// No description provided for @helpShelvesA3.
  ///
  /// In en, this message translates to:
  /// **'Yes. Long-press a book and drag it (or just drag with a mouse). The arrows in \"See all\" work too.'**
  String get helpShelvesA3;

  /// No description provided for @helpAddingQ1.
  ///
  /// In en, this message translates to:
  /// **'How do I add a book?'**
  String get helpAddingQ1;

  /// No description provided for @helpAddingA1.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Add book\", type a title, author or ISBN, tap the result, pick a shelf and tap Add.'**
  String get helpAddingA1;

  /// No description provided for @helpAddingQ2.
  ///
  /// In en, this message translates to:
  /// **'My book isn\'t in the search.'**
  String get helpAddingQ2;

  /// No description provided for @helpAddingA2.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Can\'t find it? Add manually\" and type the title. Author and pages are optional.'**
  String get helpAddingA2;

  /// No description provided for @helpAddingQ3.
  ///
  /// In en, this message translates to:
  /// **'How do I rate or favorite a book?'**
  String get helpAddingQ3;

  /// No description provided for @helpAddingA3.
  ///
  /// In en, this message translates to:
  /// **'Open the book and tap the stars (tap the left half for half a star) or the heart.'**
  String get helpAddingA3;

  /// No description provided for @helpFocusQ1.
  ///
  /// In en, this message translates to:
  /// **'How does the focus timer work?'**
  String get helpFocusQ1;

  /// No description provided for @helpFocusA1.
  ///
  /// In en, this message translates to:
  /// **'Pick a book from Reading, your starting page and a plant, then tap Start. The plant grows while you read.'**
  String get helpFocusA1;

  /// No description provided for @helpFocusQ2.
  ///
  /// In en, this message translates to:
  /// **'What if I stop early?'**
  String get helpFocusQ2;

  /// No description provided for @helpFocusA2.
  ///
  /// In en, this message translates to:
  /// **'Nothing bad happens. Your plant goes to the garden at the size it reached, and your page is saved.'**
  String get helpFocusA2;

  /// No description provided for @helpFocusQ3.
  ///
  /// In en, this message translates to:
  /// **'Does the timer keep going if I leave?'**
  String get helpFocusQ3;

  /// No description provided for @helpFocusA3.
  ///
  /// In en, this message translates to:
  /// **'Yes, even if you close the page. A \"Focus running\" button at the top brings you back.'**
  String get helpFocusA3;

  /// No description provided for @helpProfileQ1.
  ///
  /// In en, this message translates to:
  /// **'How do I choose my 4 favorite books?'**
  String get helpProfileQ1;

  /// No description provided for @helpProfileA1.
  ///
  /// In en, this message translates to:
  /// **'On your profile, tap an empty slot or Edit, pick books and drag them into order.'**
  String get helpProfileA1;

  /// No description provided for @helpProfileQ2.
  ///
  /// In en, this message translates to:
  /// **'What is \"Recently read\"?'**
  String get helpProfileQ2;

  /// No description provided for @helpProfileA2.
  ///
  /// In en, this message translates to:
  /// **'The last 4 books you moved to Read, with your stars.'**
  String get helpProfileA2;

  /// No description provided for @helpFriendsQ1.
  ///
  /// In en, this message translates to:
  /// **'How do I find a friend?'**
  String get helpFriendsQ1;

  /// No description provided for @helpFriendsA1.
  ///
  /// In en, this message translates to:
  /// **'Type their @username (or just its first letters) in \"Find friends\" and tap Follow.'**
  String get helpFriendsA1;

  /// No description provided for @helpFriendsQ2.
  ///
  /// In en, this message translates to:
  /// **'What shows up in the feed?'**
  String get helpFriendsQ2;

  /// No description provided for @helpFriendsA2.
  ///
  /// In en, this message translates to:
  /// **'When people you follow start or finish a book, rate or favorite one, or read for 5 minutes or more.'**
  String get helpFriendsA2;

  /// No description provided for @helpFriendsQ3.
  ///
  /// In en, this message translates to:
  /// **'Why can\'t I use Friends as a guest?'**
  String get helpFriendsQ3;

  /// No description provided for @helpFriendsA3.
  ///
  /// In en, this message translates to:
  /// **'Friends need a real profile to find you. Create an account and your books come with you.'**
  String get helpFriendsA3;

  /// No description provided for @helpSettingsQ1.
  ///
  /// In en, this message translates to:
  /// **'Can I make the text bigger?'**
  String get helpSettingsQ1;

  /// No description provided for @helpSettingsA1.
  ///
  /// In en, this message translates to:
  /// **'Yes. In Settings, move the Text size slider. The sample sentence shows the new size right away.'**
  String get helpSettingsA1;

  /// No description provided for @helpSettingsQ2.
  ///
  /// In en, this message translates to:
  /// **'How do I change the language?'**
  String get helpSettingsQ2;

  /// No description provided for @helpSettingsA2.
  ///
  /// In en, this message translates to:
  /// **'Tap the flag in Settings or on the sign-in page and pick your language.'**
  String get helpSettingsA2;

  /// No description provided for @helpAccountQ1.
  ///
  /// In en, this message translates to:
  /// **'What happens to my books as a guest?'**
  String get helpAccountQ1;

  /// No description provided for @helpAccountA1.
  ///
  /// In en, this message translates to:
  /// **'They are saved online, but only on this browser\'s guest account. Create an account to keep them safe.'**
  String get helpAccountA1;

  /// No description provided for @helpAccountQ2.
  ///
  /// In en, this message translates to:
  /// **'How do I log out?'**
  String get helpAccountQ2;

  /// No description provided for @helpAccountA2.
  ///
  /// In en, this message translates to:
  /// **'Tap your avatar at the top right, then Log out.'**
  String get helpAccountA2;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingStart;

  /// No description provided for @onboardingStep.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String onboardingStep(int current, int total);

  /// No description provided for @onboarding1Title.
  ///
  /// In en, this message translates to:
  /// **'Your books, on shelves'**
  String get onboarding1Title;

  /// No description provided for @onboarding1Body.
  ///
  /// In en, this message translates to:
  /// **'Add a book in a few taps and see it stand on your Reading, Want to read or Read shelf.'**
  String get onboarding1Body;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Grow plants while you read'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Body.
  ///
  /// In en, this message translates to:
  /// **'Start the focus timer, pick a flower, bush or tree, and watch it grow. Every plant goes to your garden.'**
  String get onboarding2Body;

  /// No description provided for @onboarding3Title.
  ///
  /// In en, this message translates to:
  /// **'Follow your friends'**
  String get onboarding3Title;

  /// No description provided for @onboarding3Body.
  ///
  /// In en, this message translates to:
  /// **'See what your friends start, finish and love, and share your own reading.'**
  String get onboarding3Body;

  /// Step counter in the guided tour bubble
  ///
  /// In en, this message translates to:
  /// **'{current} of {total}'**
  String tourProgress(int current, int total);

  /// No description provided for @tourBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get tourBack;

  /// No description provided for @tourDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get tourDone;

  /// No description provided for @tourAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a book'**
  String get tourAddTitle;

  /// No description provided for @tourAddBody.
  ///
  /// In en, this message translates to:
  /// **'Start here: search by title, author or ISBN and put the book on a shelf.'**
  String get tourAddBody;

  /// No description provided for @tourShelvesTitle.
  ///
  /// In en, this message translates to:
  /// **'Your shelves'**
  String get tourShelvesTitle;

  /// No description provided for @tourShelvesBody.
  ///
  /// In en, this message translates to:
  /// **'Reading, Want to read and Read. Tap a book to open it, rate it or move it.'**
  String get tourShelvesBody;

  /// No description provided for @tourHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Help on every screen'**
  String get tourHelpTitle;

  /// No description provided for @tourHelpBody.
  ///
  /// In en, this message translates to:
  /// **'Stuck? The ? button explains the screen you\'re on.'**
  String get tourHelpBody;

  /// No description provided for @tourAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Your account'**
  String get tourAccountTitle;

  /// No description provided for @tourAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Tap your picture to see your account, create one or log out.'**
  String get tourAccountBody;

  /// No description provided for @tourFocusTitle.
  ///
  /// In en, this message translates to:
  /// **'Read and grow a plant'**
  String get tourFocusTitle;

  /// No description provided for @tourFocusBody.
  ///
  /// In en, this message translates to:
  /// **'Pick a book and a plant, then tap Start. The plant grows while you read.'**
  String get tourFocusBody;

  /// No description provided for @tourGardenTitle.
  ///
  /// In en, this message translates to:
  /// **'Your garden'**
  String get tourGardenTitle;

  /// No description provided for @tourGardenBody.
  ///
  /// In en, this message translates to:
  /// **'Every reading session leaves a plant here, with your minutes of the week.'**
  String get tourGardenBody;

  /// No description provided for @tourFriendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get tourFriendsTitle;

  /// No description provided for @tourFriendsBody.
  ///
  /// In en, this message translates to:
  /// **'Find friends by @username, follow them and see what they\'re reading.'**
  String get tourFriendsBody;

  /// No description provided for @tourFriendsGuestBody.
  ///
  /// In en, this message translates to:
  /// **'Friends need an account. Create one here, and your books come with you.'**
  String get tourFriendsGuestBody;

  /// No description provided for @tourProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get tourProfileTitle;

  /// No description provided for @tourProfileBody.
  ///
  /// In en, this message translates to:
  /// **'Pick your 4 favorite books and see what you read lately.'**
  String get tourProfileBody;

  /// No description provided for @tourSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get tourSettingsTitle;

  /// No description provided for @tourSettingsBody.
  ///
  /// In en, this message translates to:
  /// **'Change the theme, colors, font and text size.'**
  String get tourSettingsBody;

  /// No description provided for @tourReplayTitle.
  ///
  /// In en, this message translates to:
  /// **'See this again'**
  String get tourReplayTitle;

  /// No description provided for @tourReplayBody.
  ///
  /// In en, this message translates to:
  /// **'You can replay this tour any time from here. Happy reading!'**
  String get tourReplayBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fil',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'jv',
    'ko',
    'ml',
    'pa',
    'pl',
    'pt',
    'ru',
    'ta',
    'tr',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'jv':
      return AppLocalizationsJv();
    case 'ko':
      return AppLocalizationsKo();
    case 'ml':
      return AppLocalizationsMl();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'ta':
      return AppLocalizationsTa();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
