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
  String get helpTitle => 'Help';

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

  @override
  String get settingsFont => 'Font';

  @override
  String get fontDefault => 'Default';

  @override
  String get settingsTextSize => 'Text size';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample => 'The best stories grow one page at a time.';

  @override
  String get settingsTextSmaller => 'Smaller text';

  @override
  String get settingsTextLarger => 'Larger text';

  @override
  String get settingsResetAppearance => 'Reset appearance to default';

  @override
  String get settingsResetDone => 'Appearance is back to default.';

  @override
  String get settingsDefaultPlant => 'Default plant';

  @override
  String get settingsDefaultPlantHint =>
      'Already picked when you open the timer.';

  @override
  String get settingsFinishAlert => 'Sound and vibration';

  @override
  String get settingsFinishAlertHint =>
      'A soft chime when your plant is fully grown.';

  @override
  String get settingsHelpAbout => 'Help & about';

  @override
  String get settingsReplayTutorial => 'Replay tutorial';

  @override
  String get settingsHelpHint => 'Short answers to common questions';

  @override
  String settingsAbout(String appName) {
    return 'About $appName';
  }

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutDescription =>
      'A cozy reading tracker: shelves for your books, a garden that grows while you read, and friends to share it with.';

  @override
  String get aboutCourse => 'Made for the Mobile Development course.';

  @override
  String get aboutMembers => 'Group members';

  @override
  String get helpIntro =>
      'Short answers to common questions. Tap a topic to open it.';

  @override
  String get helpFocusGarden => 'Focus & garden';

  @override
  String get helpStillStuck => 'Want to see the welcome tour again?';

  @override
  String get helpShelvesQ1 => 'What are the three shelves?';

  @override
  String get helpShelvesA1 =>
      'Reading is what you have open now, Want to read is your wish list, and Read is everything you finished.';

  @override
  String get helpShelvesQ2 => 'How do I move a book to another shelf?';

  @override
  String get helpShelvesA2 =>
      'Tap the book, then pick Want to read, Reading or Read at the top. You can undo it right away.';

  @override
  String get helpShelvesQ3 => 'Can I change the order of my books?';

  @override
  String get helpShelvesA3 =>
      'Yes. Long-press a book and drag it (or just drag with a mouse). The arrows in \"See all\" work too.';

  @override
  String get helpAddingQ1 => 'How do I add a book?';

  @override
  String get helpAddingA1 =>
      'Tap \"Add book\", type a title, author or ISBN, tap the result, pick a shelf and tap Add.';

  @override
  String get helpAddingQ2 => 'My book isn\'t in the search.';

  @override
  String get helpAddingA2 =>
      'Tap \"Can\'t find it? Add manually\" and type the title. Author and pages are optional.';

  @override
  String get helpAddingQ3 => 'How do I rate or favorite a book?';

  @override
  String get helpAddingA3 =>
      'Open the book and tap the stars (tap the left half for half a star) or the heart.';

  @override
  String get helpFocusQ1 => 'How does the focus timer work?';

  @override
  String get helpFocusA1 =>
      'Pick a book from Reading, your starting page and a plant, then tap Start. The plant grows while you read.';

  @override
  String get helpFocusQ2 => 'What if I stop early?';

  @override
  String get helpFocusA2 =>
      'Nothing bad happens. Your plant goes to the garden at the size it reached, and your page is saved.';

  @override
  String get helpFocusQ3 => 'Does the timer keep going if I leave?';

  @override
  String get helpFocusA3 =>
      'Yes, even if you close the page. A \"Focus running\" button at the top brings you back.';

  @override
  String get helpProfileQ1 => 'How do I choose my 4 favorite books?';

  @override
  String get helpProfileA1 =>
      'On your profile, tap an empty slot or Edit, pick books and drag them into order.';

  @override
  String get helpProfileQ2 => 'What is \"Recently read\"?';

  @override
  String get helpProfileA2 =>
      'The last 4 books you moved to Read, with your stars.';

  @override
  String get helpFriendsQ1 => 'How do I find a friend?';

  @override
  String get helpFriendsA1 =>
      'Type their @username (or just its first letters) in \"Find friends\" and tap Follow.';

  @override
  String get helpFriendsQ2 => 'What shows up in the feed?';

  @override
  String get helpFriendsA2 =>
      'When people you follow start or finish a book, rate or favorite one, or read for 5 minutes or more.';

  @override
  String get helpFriendsQ3 => 'Why can\'t I use Friends as a guest?';

  @override
  String get helpFriendsA3 =>
      'Friends need a real profile to find you. Create an account and your books come with you.';

  @override
  String get helpSettingsQ1 => 'Can I make the text bigger?';

  @override
  String get helpSettingsA1 =>
      'Yes. In Settings, move the Text size slider. The sample sentence shows the new size right away.';

  @override
  String get helpSettingsQ2 => 'How do I change the language?';

  @override
  String get helpSettingsA2 =>
      'Tap the flag in Settings or on the sign-in page and pick your language.';

  @override
  String get helpAccountQ1 => 'What happens to my books as a guest?';

  @override
  String get helpAccountA1 =>
      'They are saved online, but only on this browser\'s guest account. Create an account to keep them safe.';

  @override
  String get helpAccountQ2 => 'How do I log out?';

  @override
  String get helpAccountA2 => 'Tap your avatar at the top right, then Log out.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingStart => 'Get started';

  @override
  String onboardingStep(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get onboarding1Title => 'Your books, on shelves';

  @override
  String get onboarding1Body =>
      'Add a book in a few taps and see it stand on your Reading, Want to read or Read shelf.';

  @override
  String get onboarding2Title => 'Grow plants while you read';

  @override
  String get onboarding2Body =>
      'Start the focus timer, pick a flower, bush or tree, and watch it grow. Every plant goes to your garden.';

  @override
  String get onboarding3Title => 'Follow your friends';

  @override
  String get onboarding3Body =>
      'See what your friends start, finish and love, and share your own reading.';

  @override
  String tourProgress(int current, int total) {
    return '$current of $total';
  }

  @override
  String get tourBack => 'Back';

  @override
  String get tourDone => 'Done';

  @override
  String get tourAddTitle => 'Add a book';

  @override
  String get tourAddBody =>
      'Start here: search by title, author or ISBN and put the book on a shelf.';

  @override
  String get tourShelvesTitle => 'Your shelves';

  @override
  String get tourShelvesBody =>
      'Reading, Want to read and Read. Tap a book to open it, rate it or move it.';

  @override
  String get tourHelpTitle => 'Help on every screen';

  @override
  String get tourHelpBody =>
      'Stuck? The ? button explains the screen you\'re on.';

  @override
  String get tourAccountTitle => 'Your account';

  @override
  String get tourAccountBody =>
      'Tap your picture to see your account, create one or log out.';

  @override
  String get tourFocusTitle => 'Read and grow a plant';

  @override
  String get tourFocusBody =>
      'Pick a book and a plant, then tap Start. The plant grows while you read.';

  @override
  String get tourGardenTitle => 'Your garden';

  @override
  String get tourGardenBody =>
      'Every reading session leaves a plant here, with your minutes of the week.';

  @override
  String get tourFriendsTitle => 'Friends';

  @override
  String get tourFriendsBody =>
      'Find friends by @username, follow them and see what they\'re reading.';

  @override
  String get tourFriendsGuestBody =>
      'Friends need an account. Create one here, and your books come with you.';

  @override
  String get tourProfileTitle => 'Your profile';

  @override
  String get tourProfileBody =>
      'Pick your 4 favorite books and see what you read lately.';

  @override
  String get tourSettingsTitle => 'Make it yours';

  @override
  String get tourSettingsBody =>
      'Change the theme, colors, font and text size.';

  @override
  String get tourReplayTitle => 'See this again';

  @override
  String get tourReplayBody =>
      'You can replay this tour any time from here. Happy reading!';
}
