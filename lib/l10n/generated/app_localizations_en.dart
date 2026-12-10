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

  @override
  String get shelfWant => 'Want to read';

  @override
  String get shelfReading => 'Reading';

  @override
  String get shelfRead => 'Read';

  @override
  String get unknownAuthor => 'Unknown author';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title by $author, $status, $percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
      zero: 'No books',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'See all';

  @override
  String get emptyReading =>
      'Your shelf is empty — add the book you\'re reading now.';

  @override
  String get emptyWant =>
      'No books saved for later yet. Add one you\'d love to read.';

  @override
  String get emptyRead => 'Books you finish will rest here. You\'ve got this!';

  @override
  String get emptyShelfGeneric => 'This shelf is empty for now.';

  @override
  String get addBook => 'Add book';

  @override
  String get favorite => 'Add to favorites';

  @override
  String get unfavorite => 'Remove from favorites';

  @override
  String get ratingLabel => 'Your rating';

  @override
  String get notRated => 'Not rated yet';

  @override
  String ratingValue(String value) {
    return '$value of 5 stars';
  }

  @override
  String get searchHint => 'Title, author or ISBN';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'All';

  @override
  String get addManually => 'Can\'t find it? Add manually';

  @override
  String get searchIntro =>
      'Type a title, an author or an ISBN to find your book.';

  @override
  String get searchError =>
      'We couldn\'t search right now. Check your connection and try again.';

  @override
  String searchNoResults(String query) {
    return 'No books found for \"$query\".';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '\"$title\" is on your $shelf shelf.';
  }

  @override
  String get undo => 'Undo';

  @override
  String get saveError => 'We couldn\'t save that. Please try again.';

  @override
  String get addToShelfTitle => 'Add to shelf';

  @override
  String get addOptional => 'Optional: rate it or mark as favorite';

  @override
  String get addManuallyTitle => 'Add a book manually';

  @override
  String get fieldTitle => 'Title';

  @override
  String get validationTitle => 'Please enter the title.';

  @override
  String get fieldAuthorOptional => 'Author (optional)';

  @override
  String get fieldPagesOptional => 'Number of pages (optional)';

  @override
  String get next => 'Next';

  @override
  String get save => 'Save';

  @override
  String get bookDetailsTitle => 'Book';

  @override
  String get bookNotFound =>
      'We couldn\'t find this book. It may have been removed.';

  @override
  String get backToShelves => 'Back to my shelves';

  @override
  String movedToShelf(String shelf) {
    return 'Moved to $shelf.';
  }

  @override
  String get removedFavorite => 'Removed from favorites.';

  @override
  String deletedBook(String title) {
    return '\"$title\" was removed.';
  }

  @override
  String get shelfLabel => 'Shelf';

  @override
  String get removeRating => 'Remove rating';

  @override
  String get deleteBook => 'Remove this book';

  @override
  String get progressLabel => 'Progress';

  @override
  String pageOnly(int page) {
    return 'Page $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get editPage => 'Edit';

  @override
  String get startFocus => 'Start focus session';

  @override
  String get sessionsTitle => 'Reading sessions';

  @override
  String get sessionsEmpty => 'No focus sessions for this book yet.';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages read',
      one: '1 page read',
      zero: 'no pages',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'Which page are you on?';

  @override
  String get pageNumber => 'Page';

  @override
  String get validationPage => 'Please enter a page number.';

  @override
  String validationPageMax(int max) {
    return 'This book has $max pages.';
  }

  @override
  String get helpAdding => 'Adding books';

  @override
  String get focusTimerTab => 'Timer';

  @override
  String get focusGardenTab => 'My garden';

  @override
  String get focusWhatReading => 'What are you reading?';

  @override
  String get focusNoReading =>
      'Nothing on your Reading shelf yet. Pick a book you want to read and we\'ll move it there.';

  @override
  String get focusNoBooks =>
      'Add a book first, then come back to grow a plant while you read.';

  @override
  String get focusStartReading => 'Start reading';

  @override
  String get focusStartPage => 'Starting page';

  @override
  String get focusChoosePlant => 'Choose your plant';

  @override
  String get plantFlower => 'Flower';

  @override
  String get plantBush => 'Bush';

  @override
  String get plantTree => 'Tree';

  @override
  String get focusStart => 'Start';

  @override
  String get focusPause => 'Pause';

  @override
  String get focusResume => 'Resume';

  @override
  String get focusFinish => 'Finish';

  @override
  String get focusPaused => 'Paused';

  @override
  String get focusFullyGrown =>
      'Fully grown! Keep reading as long as you like.';

  @override
  String get focusFinishTitle => 'Which page did you stop on?';

  @override
  String get focusPlanted => 'Planted in your garden!';

  @override
  String get focusMarkReadTitle => 'You reached the last page!';

  @override
  String get focusMarkRead => 'Mark as read';

  @override
  String get focusNotNow => 'Not now';

  @override
  String get focusRunningPill => 'Focus running';

  @override
  String get focusRunningTooltip => 'Back to your focus timer';

  @override
  String get gardenEmpty =>
      'Your garden is waiting. Finish a focus session to plant your first sprout.';

  @override
  String get gardenThisWeek => 'This week';

  @override
  String get gardenGrown => 'Fully grown';

  @override
  String get plantComplete => 'Fully grown';

  @override
  String get plantPartial => 'Still growing: a little sprout to be proud of';

  @override
  String plantGrowTime(int minutes) {
    return '$minutes min to grow';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more minutes to grow fully',
      one: '1 more minute to grow fully',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'Please enter page $min or later.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return 'Move “$title” to your Read shelf?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, $percent% grown';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'Reading time $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant from $date, $book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plants',
      one: '1 plant',
      zero: 'No plants yet',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'Read this year';

  @override
  String get profileTotalRead => 'Books read';

  @override
  String get profileHoursFocused => 'Hours focused';

  @override
  String get profileFavorites => 'Favorite books';

  @override
  String get profileEdit => 'Edit';

  @override
  String get profileAddFavorite => 'Add a favorite book';

  @override
  String get profileEmptySlot => 'Empty spot';

  @override
  String get profileRecentlyRead => 'Recently read';

  @override
  String get profileNoRecent => 'No finished books yet.';

  @override
  String get profileNoFavoritesOther => 'No favorites picked yet.';

  @override
  String get profileGuestCard =>
      'Create an account to get a public profile, follow friends and show off your favorite books. Your books come with you.';

  @override
  String get createAccountButton => 'Create account';

  @override
  String get favoritesEditorTitle => 'Your 4 favorite books';

  @override
  String get favoritesEditorHint =>
      'Drag or use the arrows to change the order.';

  @override
  String get favoritesPickTitle => 'Pick a favorite';

  @override
  String get favoritesSearchHint => 'Search your books';

  @override
  String get favoritesNoBooks =>
      'Add books to your shelves first, then pick your favorites here.';

  @override
  String get favoritesNoMatch => 'No book matches that.';

  @override
  String get favoritesAdd => 'Add a book';

  @override
  String get favoritesSaved => 'Favorites saved';

  @override
  String get moveUp => 'Move up';

  @override
  String get moveDown => 'Move down';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get follow => 'Follow';

  @override
  String get followingButton => 'Following';

  @override
  String get friendsSearchHint => 'Find friends by @username or name';

  @override
  String get friendsNoResults =>
      'No one found. Check the @username and try again.';

  @override
  String get friendsFollowingEmpty => 'You don\'t follow anyone yet.';

  @override
  String get friendsFeedTitle => 'What your friends are reading';

  @override
  String get friendsFeedEmpty => 'Follow friends to see what they\'re reading.';

  @override
  String get friendsFeedQuiet =>
      'Your friends haven\'t shared anything yet. Come back soon!';

  @override
  String get friendsFind => 'Find friends';

  @override
  String get friendsGuestTitle => 'Friends need an account';

  @override
  String get friendsGuestBody =>
      'To follow friends and share what you read, you need a public profile. Create an account and your guest books come with you.';

  @override
  String get friendsYou => 'You';

  @override
  String get timeJustNow => 'just now';

  @override
  String get timeYesterday => 'yesterday';

  @override
  String profileNotFound(String username) {
    return 'We couldn\'t find @$username.';
  }

  @override
  String followedMessage(String name) {
    return 'You\'re following $name.';
  }

  @override
  String unfollowedMessage(String name) {
    return 'You unfollowed $name.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'Following ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name started reading $title';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name finished $title';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name favorited $title';
  }

  @override
  String activityRated(String name, String title) {
    return '$name rated $title';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name read $title for $minutes min';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count h ago';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'Favorite $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours h';
  }

  @override
  String get shelfOrderSaved => 'New order saved.';

  @override
  String get moveLeft => 'Move left';

  @override
  String get moveRight => 'Move right';

  @override
  String get reorderHint =>
      'Long-press a book and drag it to change its place, or use the arrows.';

  @override
  String get addConfirm => 'Add';

  @override
  String friendsFollowersCount(int count) {
    return 'Followers ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'No one follows you yet. Share your @username with your friends!';

  @override
  String get newFollowersTitle => 'New followers';

  @override
  String get followBack => 'Follow back';

  @override
  String get newFollowersSeen => 'Got it';

  @override
  String followedYouWhen(String when) {
    return 'Started following you · $when';
  }
}
