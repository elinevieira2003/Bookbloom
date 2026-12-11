// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTagline => 'পাতায় পাতায় আপনার পড়াকে বাড়িয়ে তুলুন।';

  @override
  String get navShelves => 'তাক';

  @override
  String get navFocus => 'মনোযোগ';

  @override
  String get navFriends => 'বন্ধুরা';

  @override
  String get navProfile => 'প্রোফাইল';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get helpTooltip => 'সাহায্য';

  @override
  String get accountTooltip => 'অ্যাকাউন্ট';

  @override
  String get helpTitle => 'সাহায্য';

  @override
  String get accountGuest => 'অতিথি';

  @override
  String get accountGuestInfo =>
      'অতিথি: আপনার তথ্য শুধু এই ডিভাইসের অ্যাকাউন্টে রাখা আছে। নিরাপদ রাখতে একটি অ্যাকাউন্ট খুলুন।';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get settingsAppearance => 'চেহারা';

  @override
  String get settingsThemeMode => 'থিম';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get themeLight => 'হালকা';

  @override
  String get themeDark => 'গাঢ়';

  @override
  String get settingsColorTheme => 'অ্যাপের রং';

  @override
  String get colorBrown => 'বাদামি';

  @override
  String get colorWine => 'ওয়াইন';

  @override
  String get colorPetrol => 'পেট্রোল নীল';

  @override
  String get colorRust => 'মরচে';

  @override
  String get settingsLanguage => 'ভাষা';

  @override
  String get backTooltip => 'ফিরে যান';

  @override
  String get loginModeSignIn => 'সাইন ইন';

  @override
  String get loginModeCreate => 'অ্যাকাউন্ট খুলুন';

  @override
  String get loginEmail => 'ইমেল';

  @override
  String get loginPassword => 'পাসওয়ার্ড';

  @override
  String get loginConfirmPassword => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get loginShowPassword => 'পাসওয়ার্ড দেখান';

  @override
  String get loginHidePassword => 'পাসওয়ার্ড লুকান';

  @override
  String get loginForgotPassword => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get loginGoogle => 'Google দিয়ে চালিয়ে যান';

  @override
  String get loginGuest => 'অ্যাকাউন্ট ছাড়া চালিয়ে যান';

  @override
  String get loginOr => 'অথবা';

  @override
  String loginMadeBy(String members) {
    return 'তৈরি করেছেন: $members';
  }

  @override
  String get loginBackToApp => 'অ্যাপে ফিরে যান';

  @override
  String get loginUpgradeHint =>
      'বইগুলো নিরাপদ রাখতে অ্যাকাউন্ট খুলুন। অতিথি হিসেবে যা যোগ করেছেন সবই সঙ্গে থাকবে।';

  @override
  String get loginDemoMode =>
      'ডেমো মোড: Firebase এখনও যুক্ত হয়নি, তাই পেজ রিলোড না করা পর্যন্তই অ্যাকাউন্ট থাকে।';

  @override
  String get loginSignInInstead => 'বরং সাইন ইন করুন';

  @override
  String get validationEmail => 'সঠিক ইমেল লিখুন, যেমন name@example.com।';

  @override
  String get validationPasswordEmpty => 'আপনার পাসওয়ার্ড লিখুন।';

  @override
  String get validationPasswordShort => 'কমপক্ষে ৬টি অক্ষর দিন।';

  @override
  String get validationPasswordMismatch => 'পাসওয়ার্ড মিলছে না।';

  @override
  String get errInvalidEmail => 'ইমেলটি ঠিক মনে হচ্ছে না। বানান দেখে নিন।';

  @override
  String get errWrongCredentials => 'ইমেল বা পাসওয়ার্ড ভুল।';

  @override
  String get errEmailInUse => 'এই ইমেলে আগে থেকেই একটি অ্যাকাউন্ট আছে।';

  @override
  String get errWeakPassword => 'আরও শক্ত পাসওয়ার্ড দিন (কমপক্ষে ৬টি অক্ষর)।';

  @override
  String get errNetwork => 'ইন্টারনেট নেই। সংযোগ দেখে আবার চেষ্টা করুন।';

  @override
  String get errTooManyRequests =>
      'অনেকবার চেষ্টা হয়েছে। এক মিনিট অপেক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get errUserDisabled => 'এই অ্যাকাউন্টটি বন্ধ করা হয়েছে।';

  @override
  String get errPopupBlocked =>
      'ব্রাউজার Google-এর উইন্ডো আটকে দিয়েছে। পপ-আপ চালু করে আবার চেষ্টা করুন।';

  @override
  String get errProviderDisabled => 'এই উপায়ে সাইন ইন এখন উপলব্ধ নয়।';

  @override
  String get errUnknown => 'কিছু একটা ভুল হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get resetTitle => 'পাসওয়ার্ড রিসেট করুন';

  @override
  String get resetBody =>
      'নতুন পাসওয়ার্ড বেছে নিতে আমরা আপনাকে ইমেলে একটি লিংক পাঠাব।';

  @override
  String get resetSend => 'লিংক পাঠান';

  @override
  String resetSent(String email) {
    return 'ইনবক্স দেখুন: আমরা $email-এ একটি লিংক পাঠিয়েছি।';
  }

  @override
  String get cancel => 'বাতিল';

  @override
  String get welcomeSignedIn => 'স্বাগতম! আপনি সাইন ইন করেছেন।';

  @override
  String get guestLinkedMessage =>
      'অ্যাকাউন্ট খোলা হয়েছে। আপনার অতিথি বইগুলো এতে নিরাপদে আছে।';

  @override
  String get guestNotMergedMessage =>
      'আপনি আপনার পুরোনো অ্যাকাউন্টে আছেন। অতিথি হিসেবে যোগ করা বইগুলো এতে আনা হয়নি।';

  @override
  String get usernameTitle => 'আপনার @ইউজারনেম বেছে নিন';

  @override
  String get usernameBody =>
      'বন্ধুরা এটা দিয়েই আপনাকে খুঁজবে। ৩–২০টি ছোট ইংরেজি অক্ষর, সংখ্যা বা _ ব্যবহার করুন।';

  @override
  String get usernameLabel => 'ইউজারনেম';

  @override
  String get usernameChecking => 'যাচাই হচ্ছে…';

  @override
  String get usernameAvailable => 'পাওয়া যাচ্ছে!';

  @override
  String get usernameTaken => 'আগেই নেওয়া। অন্য একটি চেষ্টা করুন।';

  @override
  String get usernameInvalid =>
      '৩–২০টি ছোট ইংরেজি অক্ষর, সংখ্যা বা _ ব্যবহার করুন।';

  @override
  String get usernameCheckFailed => 'এখন যাচাই করা গেল না। আবার চেষ্টা করুন।';

  @override
  String get usernameContinue => 'চালিয়ে যান';

  @override
  String get accountSignInOrCreate => 'অ্যাকাউন্ট খুলুন / সাইন ইন';

  @override
  String get accountLogOut => 'লগ আউট';

  @override
  String get logoutGuestTitle => 'অতিথি অ্যাকাউন্ট থেকে লগ আউট করবেন?';

  @override
  String get logoutGuestBody =>
      'লগ আউটের পর অতিথি বইগুলো ফেরত পাওয়া যাবে না। রাখতে চাইলে আগে অ্যাকাউন্ট খুলুন।';

  @override
  String get logoutGuestConfirm => 'লগ আউট করে তথ্য হারান';

  @override
  String get languagePickerTitle => 'আপনার ভাষা বেছে নিন';

  @override
  String get languageSearch => 'ভাষা খুঁজুন';

  @override
  String get languageNoResults => 'কোনো ভাষা পাওয়া যায়নি।';

  @override
  String get languageButtonTooltip => 'ভাষা বদলান';

  @override
  String get loadingLabel => 'লোড হচ্ছে…';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get loadError =>
      'এখন এটি লোড করা গেল না। সংযোগ দেখে আবার চেষ্টা করুন।';

  @override
  String get shelfWant => 'পড়তে চাই';

  @override
  String get shelfReading => 'পড়ছি';

  @override
  String get shelfRead => 'পড়া হয়েছে';

  @override
  String get unknownAuthor => 'অজানা লেখক';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title, লেখক $author, $status, $percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি বই',
      zero: 'কোনো বই নেই',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'সব দেখুন';

  @override
  String get emptyReading =>
      'আপনার তাক খালি — এখন যে বইটি পড়ছেন সেটি যোগ করুন।';

  @override
  String get emptyWant =>
      'পরে পড়ার জন্য এখনও কোনো বই নেই। পড়তে চান এমন একটি যোগ করুন।';

  @override
  String get emptyRead => 'শেষ করা বইগুলো এখানে বিশ্রাম নেবে। আপনি পারবেন!';

  @override
  String get emptyShelfGeneric => 'এই তাকটি এখন খালি।';

  @override
  String get addBook => 'বই যোগ করুন';

  @override
  String get favorite => 'প্রিয়তে যোগ করুন';

  @override
  String get unfavorite => 'প্রিয় থেকে সরান';

  @override
  String get ratingLabel => 'আপনার রেটিং';

  @override
  String get notRated => 'এখনও রেটিং দেওয়া হয়নি';

  @override
  String ratingValue(String value) {
    return '৫-এর মধ্যে $value তারা';
  }

  @override
  String get searchHint => 'শিরোনাম, লেখক বা ISBN';

  @override
  String get clearSearch => 'খোঁজ মুছুন';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'সব';

  @override
  String get addManually => 'খুঁজে পাচ্ছেন না? নিজে যোগ করুন';

  @override
  String get searchIntro => 'বই খুঁজতে শিরোনাম, লেখক বা ISBN লিখুন।';

  @override
  String get searchError => 'এখন খোঁজা গেল না। সংযোগ দেখে আবার চেষ্টা করুন।';

  @override
  String searchNoResults(String query) {
    return '\"$query\"-এর জন্য কোনো বই পাওয়া যায়নি।';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count পৃষ্ঠা',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '\"$title\" এখন আপনার $shelf তাকে।';
  }

  @override
  String get undo => 'আগের মতো করুন';

  @override
  String get saveError => 'সংরক্ষণ করা গেল না। আবার চেষ্টা করুন।';

  @override
  String get addToShelfTitle => 'তাকে যোগ করুন';

  @override
  String get addOptional => 'ঐচ্ছিক: রেটিং দিন বা প্রিয় করুন';

  @override
  String get addManuallyTitle => 'নিজে বই যোগ করুন';

  @override
  String get fieldTitle => 'শিরোনাম';

  @override
  String get validationTitle => 'শিরোনাম লিখুন।';

  @override
  String get fieldAuthorOptional => 'লেখক (ঐচ্ছিক)';

  @override
  String get fieldPagesOptional => 'পৃষ্ঠা সংখ্যা (ঐচ্ছিক)';

  @override
  String get next => 'পরবর্তী';

  @override
  String get save => 'সংরক্ষণ';

  @override
  String get bookDetailsTitle => 'বই';

  @override
  String get bookNotFound => 'বইটি পাওয়া যায়নি। হয়তো এটি সরানো হয়েছে।';

  @override
  String get backToShelves => 'আমার তাকে ফিরে যান';

  @override
  String movedToShelf(String shelf) {
    return '$shelf-এ সরানো হয়েছে।';
  }

  @override
  String get removedFavorite => 'প্রিয় থেকে সরানো হয়েছে।';

  @override
  String deletedBook(String title) {
    return '\"$title\" সরানো হয়েছে।';
  }

  @override
  String get shelfLabel => 'তাক';

  @override
  String get removeRating => 'রেটিং সরান';

  @override
  String get deleteBook => 'এই বইটি সরান';

  @override
  String get progressLabel => 'অগ্রগতি';

  @override
  String pageOnly(int page) {
    return 'পৃষ্ঠা $page';
  }

  @override
  String pageOf(int page, int total) {
    return '$total-এর মধ্যে পৃষ্ঠা $page';
  }

  @override
  String get editPage => 'সম্পাদনা';

  @override
  String get startFocus => 'মনোযোগ সেশন শুরু করুন';

  @override
  String get sessionsTitle => 'পড়ার সেশন';

  @override
  String get sessionsEmpty => 'এই বইয়ের এখনও কোনো মনোযোগ সেশন নেই।';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মিনিট',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count পৃষ্ঠা পড়া হয়েছে',
      zero: 'কোনো পৃষ্ঠা নয়',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'আপনি কোন পৃষ্ঠায় আছেন?';

  @override
  String get pageNumber => 'পৃষ্ঠা';

  @override
  String get validationPage => 'পৃষ্ঠা নম্বর লিখুন।';

  @override
  String validationPageMax(int max) {
    return 'এই বইটিতে $max পৃষ্ঠা আছে।';
  }

  @override
  String get helpAdding => 'বই যোগ করা';

  @override
  String get focusTimerTab => 'টাইমার';

  @override
  String get focusGardenTab => 'আমার বাগান';

  @override
  String get focusWhatReading => 'আপনি কী পড়ছেন?';

  @override
  String get focusNoReading =>
      '\"পড়ছি\" তাক এখনও খালি। পড়তে চান এমন একটি বই বেছে নিন, আমরা সেটি সেখানে রেখে দেব।';

  @override
  String get focusNoBooks =>
      'আগে একটি বই যোগ করুন, তারপর পড়তে পড়তে গাছ বাড়াতে ফিরে আসুন।';

  @override
  String get focusStartReading => 'পড়া শুরু করুন';

  @override
  String get focusStartPage => 'শুরুর পৃষ্ঠা';

  @override
  String get focusChoosePlant => 'আপনার গাছ বেছে নিন';

  @override
  String get plantFlower => 'ফুল';

  @override
  String get plantBush => 'ঝোপ';

  @override
  String get plantTree => 'গাছ';

  @override
  String get focusStart => 'শুরু';

  @override
  String get focusPause => 'বিরতি';

  @override
  String get focusResume => 'আবার শুরু';

  @override
  String get focusFinish => 'শেষ';

  @override
  String get focusPaused => 'বিরতিতে';

  @override
  String get focusFullyGrown => 'পুরোপুরি বড় হয়েছে! যতক্ষণ চান পড়তে থাকুন।';

  @override
  String get focusFinishTitle => 'কোন পৃষ্ঠায় থামলেন?';

  @override
  String get focusPlanted => 'আপনার বাগানে লাগানো হয়েছে!';

  @override
  String get focusMarkReadTitle => 'আপনি শেষ পৃষ্ঠায় পৌঁছেছেন!';

  @override
  String get focusMarkRead => 'পড়া হয়েছে চিহ্নিত করুন';

  @override
  String get focusNotNow => 'এখন নয়';

  @override
  String get focusRunningPill => 'মনোযোগ চলছে';

  @override
  String get focusRunningTooltip => 'মনোযোগ টাইমারে ফিরে যান';

  @override
  String get gardenEmpty =>
      'আপনার বাগান অপেক্ষা করছে। প্রথম চারা লাগাতে একটি মনোযোগ সেশন শেষ করুন।';

  @override
  String get gardenThisWeek => 'এই সপ্তাহে';

  @override
  String get gardenGrown => 'বড় হয়েছে';

  @override
  String get plantComplete => 'পুরোপুরি বড়';

  @override
  String get plantPartial => 'এখনও বাড়ছে: গর্ব করার মতো একটি ছোট চারা';

  @override
  String plantGrowTime(int minutes) {
    return 'বড় হতে $minutes মিনিট';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'পুরো বড় হতে আর $count মিনিট',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'পৃষ্ঠা $min বা তার পরের পৃষ্ঠা লিখুন।';
  }

  @override
  String focusMarkReadMessage(String title) {
    return '“$title” কি \"পড়া হয়েছে\" তাকে রাখবেন?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, $percent% বড় হয়েছে';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'পড়ার সময় $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant, $date, $book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি গাছ',
      zero: 'এখনও কোনো গাছ নেই',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'এ বছর পড়া';

  @override
  String get profileTotalRead => 'পড়া বই';

  @override
  String get profileHoursFocused => 'মনোযোগের ঘণ্টা';

  @override
  String get profileFavorites => 'প্রিয় বই';

  @override
  String get profileEdit => 'সম্পাদনা';

  @override
  String get profileAddFavorite => 'প্রিয় বই যোগ করুন';

  @override
  String get profileEmptySlot => 'খালি জায়গা';

  @override
  String get profileRecentlyRead => 'সম্প্রতি পড়া';

  @override
  String get profileNoRecent => 'এখনও কোনো বই শেষ হয়নি।';

  @override
  String get profileNoFavoritesOther => 'এখনও কোনো প্রিয় বই বাছা হয়নি।';

  @override
  String get profileGuestCard =>
      'পাবলিক প্রোফাইল পেতে, বন্ধুদের ফলো করতে আর প্রিয় বই দেখাতে অ্যাকাউন্ট খুলুন। আপনার বইগুলো সঙ্গে থাকবে।';

  @override
  String get createAccountButton => 'অ্যাকাউন্ট খুলুন';

  @override
  String get favoritesEditorTitle => 'আপনার ৪টি প্রিয় বই';

  @override
  String get favoritesEditorHint =>
      'ক্রম বদলাতে টেনে আনুন বা তীর ব্যবহার করুন।';

  @override
  String get favoritesPickTitle => 'প্রিয় বই বাছুন';

  @override
  String get favoritesSearchHint => 'আপনার বই খুঁজুন';

  @override
  String get favoritesNoBooks =>
      'আগে তাকে বই যোগ করুন, তারপর এখানে প্রিয় বাছুন।';

  @override
  String get favoritesNoMatch => 'কোনো বই মেলেনি।';

  @override
  String get favoritesAdd => 'বই যোগ করুন';

  @override
  String get favoritesSaved => 'প্রিয় বই সংরক্ষিত';

  @override
  String get moveUp => 'উপরে সরান';

  @override
  String get moveDown => 'নিচে সরান';

  @override
  String get removeFavorite => 'প্রিয় থেকে সরান';

  @override
  String get follow => 'ফলো';

  @override
  String get followingButton => 'ফলো করছেন';

  @override
  String get friendsSearchHint => '@ইউজারনেম বা নাম দিয়ে বন্ধু খুঁজুন';

  @override
  String get friendsNoResults =>
      'কাউকে পাওয়া যায়নি। @ইউজারনেম দেখে আবার চেষ্টা করুন।';

  @override
  String get friendsFollowingEmpty => 'আপনি এখনও কাউকে ফলো করেন না।';

  @override
  String get friendsFeedTitle => 'বন্ধুরা কী পড়ছে';

  @override
  String get friendsFeedEmpty => 'বন্ধুরা কী পড়ছে দেখতে তাদের ফলো করুন।';

  @override
  String get friendsFeedQuiet =>
      'বন্ধুরা এখনও কিছু শেয়ার করেনি। শিগগিরই আবার আসুন!';

  @override
  String get friendsFind => 'বন্ধু খুঁজুন';

  @override
  String get friendsGuestTitle => 'বন্ধুদের জন্য অ্যাকাউন্ট লাগবে';

  @override
  String get friendsGuestBody =>
      'বন্ধুদের ফলো করতে আর আপনার পড়া শেয়ার করতে একটি পাবলিক প্রোফাইল লাগবে। অ্যাকাউন্ট খুলুন, অতিথি বইগুলো সঙ্গে থাকবে।';

  @override
  String get friendsYou => 'আপনি';

  @override
  String get timeJustNow => 'এইমাত্র';

  @override
  String get timeYesterday => 'গতকাল';

  @override
  String profileNotFound(String username) {
    return '@$username খুঁজে পাওয়া যায়নি।';
  }

  @override
  String followedMessage(String name) {
    return 'আপনি $name-কে ফলো করছেন।';
  }

  @override
  String unfollowedMessage(String name) {
    return 'আপনি $name-কে আনফলো করেছেন।';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'ফলো করছেন ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name $title পড়া শুরু করেছেন';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name $title শেষ করেছেন';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name $title প্রিয় করেছেন';
  }

  @override
  String activityRated(String name, String title) {
    return '$name $title-কে রেটিং দিয়েছেন';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name $minutes মিনিট $title পড়েছেন';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count মিনিট আগে';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count ঘণ্টা আগে';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন আগে',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'প্রিয় $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours ঘণ্টা';
  }

  @override
  String get shelfOrderSaved => 'নতুন ক্রম সংরক্ষিত।';

  @override
  String get moveLeft => 'বাঁয়ে সরান';

  @override
  String get moveRight => 'ডানে সরান';

  @override
  String get reorderHint =>
      'জায়গা বদলাতে বইটি চেপে ধরে টানুন, বা তীর ব্যবহার করুন।';

  @override
  String get addConfirm => 'যোগ করুন';

  @override
  String friendsFollowersCount(int count) {
    return 'ফলোয়ার ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'এখনও কেউ আপনাকে ফলো করে না। বন্ধুদের সঙ্গে আপনার @ইউজারনেম শেয়ার করুন!';

  @override
  String get newFollowersTitle => 'নতুন ফলোয়ার';

  @override
  String get followBack => 'ফিরতি ফলো';

  @override
  String get newFollowersSeen => 'বুঝেছি';

  @override
  String followedYouWhen(String when) {
    return 'আপনাকে ফলো করেছেন · $when';
  }

  @override
  String get settingsFont => 'ফন্ট';

  @override
  String get fontDefault => 'ডিফল্ট';

  @override
  String get settingsTextSize => 'লেখার আকার';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample => 'সেরা গল্পগুলো পাতায় পাতায় বেড়ে ওঠে।';

  @override
  String get settingsTextSmaller => 'ছোট লেখা';

  @override
  String get settingsTextLarger => 'বড় লেখা';

  @override
  String get settingsResetAppearance => 'চেহারা ডিফল্টে ফেরান';

  @override
  String get settingsResetDone => 'চেহারা ডিফল্টে ফিরেছে।';

  @override
  String get settingsDefaultPlant => 'ডিফল্ট গাছ';

  @override
  String get settingsDefaultPlantHint => 'টাইমার খুললেই আগে থেকে বাছা থাকে।';

  @override
  String get settingsFinishAlert => 'শব্দ ও কম্পন';

  @override
  String get settingsFinishAlertHint => 'গাছ পুরো বড় হলে একটি নরম ঘণ্টাধ্বনি।';

  @override
  String get settingsHelpAbout => 'সাহায্য ও পরিচিতি';

  @override
  String get settingsReplayTutorial => 'টিউটোরিয়াল আবার দেখুন';

  @override
  String get settingsHelpHint => 'সাধারণ প্রশ্নের ছোট উত্তর';

  @override
  String settingsAbout(String appName) {
    return '$appName সম্পর্কে';
  }

  @override
  String aboutVersion(String version) {
    return 'সংস্করণ $version';
  }

  @override
  String get aboutDescription =>
      'একটি আরামদায়ক পড়ার সঙ্গী: বইয়ের জন্য তাক, পড়তে পড়তে বেড়ে ওঠা বাগান, আর ভাগ করে নেওয়ার বন্ধু।';

  @override
  String get aboutCourse => 'মোবাইল ডেভেলপমেন্ট কোর্সের জন্য তৈরি।';

  @override
  String get aboutMembers => 'দলের সদস্য';

  @override
  String get helpIntro =>
      'সাধারণ প্রশ্নের ছোট উত্তর। খুলতে একটি বিষয়ে ট্যাপ করুন।';

  @override
  String get helpFocusGarden => 'মনোযোগ ও বাগান';

  @override
  String get helpStillStuck => 'স্বাগত ট্যুর আবার দেখতে চান?';

  @override
  String get helpShelvesQ1 => 'তিনটি তাক কী?';

  @override
  String get helpShelvesA1 =>
      '\"পড়ছি\" মানে এখন যা পড়ছেন, \"পড়তে চাই\" আপনার ইচ্ছার তালিকা, আর \"পড়া হয়েছে\" মানে যা শেষ করেছেন।';

  @override
  String get helpShelvesQ2 => 'বই অন্য তাকে কীভাবে সরাব?';

  @override
  String get helpShelvesA2 =>
      'বইটিতে ট্যাপ করে উপরে \"পড়তে চাই\", \"পড়ছি\" বা \"পড়া হয়েছে\" বাছুন। সঙ্গে সঙ্গে আগের মতো করতে পারবেন।';

  @override
  String get helpShelvesQ3 => 'বইয়ের ক্রম কি বদলাতে পারি?';

  @override
  String get helpShelvesA3 =>
      'হ্যাঁ। বই চেপে ধরে টানুন (বা মাউস দিয়ে টানুন)। \"সব দেখুন\"-এর তীরও কাজ করে।';

  @override
  String get helpAddingQ1 => 'বই কীভাবে যোগ করব?';

  @override
  String get helpAddingA1 =>
      '\"বই যোগ করুন\"-এ ট্যাপ করে শিরোনাম, লেখক বা ISBN লিখুন, ফলাফলে ট্যাপ করুন, তাক বাছুন এবং \"যোগ করুন\"-এ ট্যাপ করুন।';

  @override
  String get helpAddingQ2 => 'আমার বই খোঁজে আসছে না।';

  @override
  String get helpAddingA2 =>
      '\"খুঁজে পাচ্ছেন না? নিজে যোগ করুন\"-এ ট্যাপ করে শিরোনাম লিখুন। লেখক ও পৃষ্ঠা ঐচ্ছিক।';

  @override
  String get helpAddingQ3 => 'বইকে রেটিং বা প্রিয় কীভাবে করব?';

  @override
  String get helpAddingA3 =>
      'বইটি খুলে তারায় (অর্ধেক তারার জন্য বাঁ দিকের অর্ধেক) বা হৃদয়ে ট্যাপ করুন।';

  @override
  String get helpFocusQ1 => 'মনোযোগ টাইমার কীভাবে কাজ করে?';

  @override
  String get helpFocusA1 =>
      '\"পড়ছি\" থেকে বই, শুরুর পৃষ্ঠা আর গাছ বাছুন, তারপর \"শুরু\"-তে ট্যাপ করুন। পড়ার সময় গাছ বাড়ে।';

  @override
  String get helpFocusQ2 => 'আগে থেমে গেলে কী হবে?';

  @override
  String get helpFocusA2 =>
      'খারাপ কিছু হবে না। গাছ যতটা বেড়েছে সেই আকারে বাগানে যাবে, আর আপনার পৃষ্ঠা সংরক্ষিত হবে।';

  @override
  String get helpFocusQ3 => 'চলে গেলেও কি টাইমার চলে?';

  @override
  String get helpFocusA3 =>
      'হ্যাঁ, পেজ বন্ধ করলেও। উপরের \"মনোযোগ চলছে\" বোতাম আপনাকে ফিরিয়ে আনবে।';

  @override
  String get helpProfileQ1 => '৪টি প্রিয় বই কীভাবে বাছব?';

  @override
  String get helpProfileA1 =>
      'প্রোফাইলে খালি জায়গা বা \"সম্পাদনা\"-য় ট্যাপ করুন, বই বাছুন এবং টেনে সাজান।';

  @override
  String get helpProfileQ2 => '\"সম্প্রতি পড়া\" কী?';

  @override
  String get helpProfileA2 =>
      'শেষ ৪টি বই যা আপনি \"পড়া হয়েছে\"-তে সরিয়েছেন, আপনার তারাসহ।';

  @override
  String get helpFriendsQ1 => 'বন্ধু কীভাবে খুঁজব?';

  @override
  String get helpFriendsA1 =>
      '\"বন্ধু খুঁজুন\"-এ তার @ইউজারনেম (বা প্রথম কয়েকটি অক্ষর) লিখে \"ফলো\"-তে ট্যাপ করুন।';

  @override
  String get helpFriendsQ2 => 'ফিডে কী দেখা যায়?';

  @override
  String get helpFriendsA2 =>
      'যাদের ফলো করেন তারা বই শুরু বা শেষ করলে, রেটিং দিলে বা প্রিয় করলে, কিংবা ৫ মিনিট বা বেশি পড়লে।';

  @override
  String get helpFriendsQ3 => 'অতিথি হিসেবে বন্ধুরা কেন ব্যবহার করতে পারি না?';

  @override
  String get helpFriendsA3 =>
      'বন্ধুদের আপনাকে খুঁজতে একটি আসল প্রোফাইল লাগে। অ্যাকাউন্ট খুলুন, বইগুলো সঙ্গে থাকবে।';

  @override
  String get helpSettingsQ1 => 'লেখা কি বড় করা যায়?';

  @override
  String get helpSettingsA1 =>
      'হ্যাঁ। সেটিংসে \"লেখার আকার\" স্লাইডার সরান। নমুনা বাক্যে সঙ্গে সঙ্গে নতুন আকার দেখা যাবে।';

  @override
  String get helpSettingsQ2 => 'ভাষা কীভাবে বদলাব?';

  @override
  String get helpSettingsA2 =>
      'সেটিংস বা সাইন-ইন পেজে পতাকায় ট্যাপ করে আপনার ভাষা বাছুন।';

  @override
  String get helpAccountQ1 => 'অতিথি হিসেবে আমার বইয়ের কী হবে?';

  @override
  String get helpAccountA1 =>
      'এগুলো অনলাইনে রাখা থাকে, তবে শুধু এই ব্রাউজারের অতিথি অ্যাকাউন্টে। নিরাপদ রাখতে অ্যাকাউন্ট খুলুন।';

  @override
  String get helpAccountQ2 => 'লগ আউট কীভাবে করব?';

  @override
  String get helpAccountA2 =>
      'উপরে ডান দিকে আপনার অবতারে ট্যাপ করুন, তারপর \"লগ আউট\"।';

  @override
  String get onboardingSkip => 'এড়িয়ে যান';

  @override
  String get onboardingStart => 'শুরু করুন';

  @override
  String onboardingStep(int current, int total) {
    return '$total-এর মধ্যে ধাপ $current';
  }

  @override
  String get onboarding1Title => 'আপনার বই, তাকে সাজানো';

  @override
  String get onboarding1Body =>
      'কয়েকটি ট্যাপে বই যোগ করুন এবং সেটিকে \"পড়ছি\", \"পড়তে চাই\" বা \"পড়া হয়েছে\" তাকে দাঁড়িয়ে থাকতে দেখুন।';

  @override
  String get onboarding2Title => 'পড়তে পড়তে গাছ বাড়ান';

  @override
  String get onboarding2Body =>
      'মনোযোগ টাইমার চালু করুন, ফুল, ঝোপ বা গাছ বাছুন এবং বেড়ে উঠতে দেখুন। প্রতিটি গাছ আপনার বাগানে যায়।';

  @override
  String get onboarding3Title => 'বন্ধুদের ফলো করুন';

  @override
  String get onboarding3Body =>
      'বন্ধুরা কী শুরু করছে, শেষ করছে আর ভালোবাসছে দেখুন, এবং নিজের পড়া শেয়ার করুন।';

  @override
  String tourProgress(int current, int total) {
    return '$total-এর মধ্যে $current';
  }

  @override
  String get tourBack => 'পেছনে';

  @override
  String get tourDone => 'শেষ';

  @override
  String get tourAddTitle => 'বই যোগ করুন';

  @override
  String get tourAddBody =>
      'এখান থেকে শুরু করুন: নাম, লেখক বা ISBN দিয়ে খুঁজে বইটি তাকে রাখুন।';

  @override
  String get tourShelvesTitle => 'আপনার তাক';

  @override
  String get tourShelvesBody =>
      'পড়ছি, পড়তে চাই আর পড়া শেষ। বইয়ে ট্যাপ করে খুলুন, রেটিং দিন বা সরান।';

  @override
  String get tourHelpTitle => 'প্রতিটি স্ক্রিনে সাহায্য';

  @override
  String get tourHelpBody => 'দ্বিধা? ? বোতাম বর্তমান স্ক্রিন বুঝিয়ে দেয়।';

  @override
  String get tourAccountTitle => 'আপনার অ্যাকাউন্ট';

  @override
  String get tourAccountBody =>
      'ছবিতে ট্যাপ করে অ্যাকাউন্ট দেখুন, নতুন খুলুন বা লগ আউট করুন।';

  @override
  String get tourFocusTitle => 'পড়ুন আর গাছ লাগান';

  @override
  String get tourFocusBody =>
      'একটি বই আর গাছ বেছে শুরু করুন-এ ট্যাপ করুন। পড়ার সময় গাছ বড় হয়।';

  @override
  String get tourGardenTitle => 'আপনার বাগান';

  @override
  String get tourGardenBody =>
      'প্রতিবার পড়ায় এখানে একটি গাছ জমে, সঙ্গে এই সপ্তাহের মিনিটও।';

  @override
  String get tourFriendsTitle => 'বন্ধুরা';

  @override
  String get tourFriendsBody =>
      '@ইউজারনেম দিয়ে বন্ধু খুঁজুন, ফলো করুন আর দেখুন তারা কী পড়ছে।';

  @override
  String get tourFriendsGuestBody =>
      'বন্ধুদের জন্য অ্যাকাউন্ট লাগে। এখানে খুলুন, আপনার বই সঙ্গেই থাকবে।';

  @override
  String get tourProfileTitle => 'আপনার প্রোফাইল';

  @override
  String get tourProfileBody =>
      'আপনার প্রিয় ৪টি বই বাছুন আর সম্প্রতি পড়া বই দেখুন।';

  @override
  String get tourSettingsTitle => 'নিজের মতো করে';

  @override
  String get tourSettingsBody => 'থিম, রং, ফন্ট আর লেখার আকার বদলান।';

  @override
  String get tourReplayTitle => 'আবার দেখুন';

  @override
  String get tourReplayBody =>
      'এই ট্যুর যেকোনো সময় এখান থেকে আবার দেখতে পারেন। শুভ পাঠ!';
}
