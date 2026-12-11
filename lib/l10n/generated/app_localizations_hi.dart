// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTagline => 'पन्ना दर पन्ना, अपनी पढ़ाई को बढ़ाइए।';

  @override
  String get navShelves => 'अलमारियाँ';

  @override
  String get navFocus => 'फ़ोकस';

  @override
  String get navFriends => 'दोस्त';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get helpTooltip => 'मदद';

  @override
  String get accountTooltip => 'खाता';

  @override
  String get helpTitle => 'मदद';

  @override
  String get accountGuest => 'मेहमान';

  @override
  String get accountGuestInfo =>
      'मेहमान: आपका डेटा सिर्फ़ इस डिवाइस के खाते में सहेजा गया है। इसे सुरक्षित रखने के लिए खाता बनाइए।';

  @override
  String get close => 'बंद करें';

  @override
  String get settingsAppearance => 'रूप';

  @override
  String get settingsThemeMode => 'थीम';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'हल्की';

  @override
  String get themeDark => 'गहरी';

  @override
  String get settingsColorTheme => 'ऐप के रंग';

  @override
  String get colorBrown => 'भूरा';

  @override
  String get colorWine => 'वाइन';

  @override
  String get colorPetrol => 'पेट्रोल नीला';

  @override
  String get colorRust => 'ज़ंग';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get backTooltip => 'वापस';

  @override
  String get loginModeSignIn => 'साइन इन';

  @override
  String get loginModeCreate => 'खाता बनाएँ';

  @override
  String get loginEmail => 'ईमेल';

  @override
  String get loginPassword => 'पासवर्ड';

  @override
  String get loginConfirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get loginShowPassword => 'पासवर्ड दिखाएँ';

  @override
  String get loginHidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get loginForgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get loginGoogle => 'Google के साथ जारी रखें';

  @override
  String get loginGuest => 'बिना खाते के जारी रखें';

  @override
  String get loginOr => 'या';

  @override
  String loginMadeBy(String members) {
    return 'बनाने वाले: $members';
  }

  @override
  String get loginBackToApp => 'ऐप पर वापस जाएँ';

  @override
  String get loginUpgradeHint =>
      'अपनी किताबें सुरक्षित रखने के लिए खाता बनाइए। मेहमान के रूप में जोड़ा गया सब कुछ आपके साथ रहेगा।';

  @override
  String get loginDemoMode =>
      'डेमो मोड: Firebase अभी जुड़ा नहीं है, इसलिए खाते सिर्फ़ पेज रीलोड होने तक रहते हैं।';

  @override
  String get loginSignInInstead => 'इसके बजाय साइन इन करें';

  @override
  String get validationEmail => 'सही ईमेल लिखें, जैसे name@example.com।';

  @override
  String get validationPasswordEmpty => 'अपना पासवर्ड लिखें।';

  @override
  String get validationPasswordShort => 'कम से कम 6 अक्षर रखें।';

  @override
  String get validationPasswordMismatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get errInvalidEmail => 'यह ईमेल सही नहीं लगता। टाइपिंग की गलती देखें।';

  @override
  String get errWrongCredentials => 'ईमेल या पासवर्ड गलत है।';

  @override
  String get errEmailInUse => 'इस ईमेल से पहले से एक खाता है।';

  @override
  String get errWeakPassword => 'मज़बूत पासवर्ड चुनें (कम से कम 6 अक्षर)।';

  @override
  String get errNetwork =>
      'इंटरनेट नहीं है। कनेक्शन देखें और फिर से कोशिश करें।';

  @override
  String get errTooManyRequests =>
      'बहुत ज़्यादा कोशिशें। एक मिनट रुककर फिर से कोशिश करें।';

  @override
  String get errUserDisabled => 'यह खाता बंद कर दिया गया है।';

  @override
  String get errPopupBlocked =>
      'ब्राउज़र ने Google की विंडो रोक दी। पॉप-अप की अनुमति दें और फिर से कोशिश करें।';

  @override
  String get errProviderDisabled => 'साइन इन का यह तरीका अभी उपलब्ध नहीं है।';

  @override
  String get errUnknown => 'कुछ गड़बड़ हो गई। फिर से कोशिश करें।';

  @override
  String get resetTitle => 'पासवर्ड रीसेट करें';

  @override
  String get resetBody =>
      'नया पासवर्ड चुनने के लिए हम आपको ईमेल पर एक लिंक भेजेंगे।';

  @override
  String get resetSend => 'लिंक भेजें';

  @override
  String resetSent(String email) {
    return 'अपना इनबॉक्स देखें: हमने $email पर लिंक भेजा है।';
  }

  @override
  String get cancel => 'रद्द करें';

  @override
  String get welcomeSignedIn => 'स्वागत है! आप साइन इन हो गए।';

  @override
  String get guestLinkedMessage =>
      'खाता बन गया। आपकी मेहमान वाली किताबें इसमें सुरक्षित हैं।';

  @override
  String get guestNotMergedMessage =>
      'आप अपने मौजूदा खाते में हैं। मेहमान के रूप में जोड़ी गई किताबें इसमें नहीं आईं।';

  @override
  String get usernameTitle => 'अपना @यूज़रनेम चुनें';

  @override
  String get usernameBody =>
      'दोस्त आपको इसी से ढूँढेंगे। 3–20 छोटे अंग्रेज़ी अक्षर, अंक या _ इस्तेमाल करें।';

  @override
  String get usernameLabel => 'यूज़रनेम';

  @override
  String get usernameChecking => 'जाँच हो रही है…';

  @override
  String get usernameAvailable => 'उपलब्ध है!';

  @override
  String get usernameTaken => 'पहले से लिया हुआ है। कोई और आज़माएँ।';

  @override
  String get usernameInvalid =>
      '3–20 छोटे अंग्रेज़ी अक्षर, अंक या _ इस्तेमाल करें।';

  @override
  String get usernameCheckFailed => 'अभी जाँच नहीं हो सकी। फिर से कोशिश करें।';

  @override
  String get usernameContinue => 'जारी रखें';

  @override
  String get accountSignInOrCreate => 'खाता बनाएँ / साइन इन';

  @override
  String get accountLogOut => 'लॉग आउट';

  @override
  String get logoutGuestTitle => 'मेहमान खाते से लॉग आउट करें?';

  @override
  String get logoutGuestBody =>
      'लॉग आउट के बाद मेहमान वाली किताबें वापस नहीं मिलेंगी। उन्हें रखने के लिए पहले खाता बनाएँ।';

  @override
  String get logoutGuestConfirm => 'लॉग आउट करें और डेटा खोएँ';

  @override
  String get languagePickerTitle => 'अपनी भाषा चुनें';

  @override
  String get languageSearch => 'भाषा खोजें';

  @override
  String get languageNoResults => 'कोई भाषा नहीं मिली।';

  @override
  String get languageButtonTooltip => 'भाषा बदलें';

  @override
  String get loadingLabel => 'लोड हो रहा है…';

  @override
  String get retry => 'फिर से कोशिश करें';

  @override
  String get loadError =>
      'अभी यह लोड नहीं हो सका। कनेक्शन देखें और फिर से कोशिश करें।';

  @override
  String get shelfWant => 'पढ़ना है';

  @override
  String get shelfReading => 'पढ़ रहे हैं';

  @override
  String get shelfRead => 'पढ़ ली';

  @override
  String get unknownAuthor => 'अज्ञात लेखक';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title, लेखक $author, $status, $percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count किताबें',
      one: '1 किताब',
      zero: 'कोई किताब नहीं',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'सभी देखें';

  @override
  String get emptyReading =>
      'आपकी अलमारी खाली है — जो किताब अभी पढ़ रहे हैं उसे जोड़ें।';

  @override
  String get emptyWant =>
      'बाद के लिए अभी कोई किताब नहीं। कोई ऐसी किताब जोड़ें जो आप पढ़ना चाहते हैं।';

  @override
  String get emptyRead =>
      'पूरी की हुई किताबें यहाँ आराम करेंगी। आप कर सकते हैं!';

  @override
  String get emptyShelfGeneric => 'यह अलमारी अभी खाली है।';

  @override
  String get addBook => 'किताब जोड़ें';

  @override
  String get favorite => 'पसंदीदा में जोड़ें';

  @override
  String get unfavorite => 'पसंदीदा से हटाएँ';

  @override
  String get ratingLabel => 'आपकी रेटिंग';

  @override
  String get notRated => 'अभी रेटिंग नहीं दी';

  @override
  String ratingValue(String value) {
    return '5 में से $value स्टार';
  }

  @override
  String get searchHint => 'शीर्षक, लेखक या ISBN';

  @override
  String get clearSearch => 'खोज साफ़ करें';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'सभी';

  @override
  String get addManually => 'नहीं मिली? खुद जोड़ें';

  @override
  String get searchIntro =>
      'अपनी किताब ढूँढने के लिए शीर्षक, लेखक या ISBN लिखें।';

  @override
  String get searchError =>
      'अभी खोज नहीं हो सकी। कनेक्शन देखें और फिर से कोशिश करें।';

  @override
  String searchNoResults(String query) {
    return '\"$query\" के लिए कोई किताब नहीं मिली।';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पन्ने',
      one: '1 पन्ना',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '\"$title\" आपकी $shelf अलमारी में है।';
  }

  @override
  String get undo => 'पहले जैसा करें';

  @override
  String get saveError => 'हम इसे सहेज नहीं सके। फिर से कोशिश करें।';

  @override
  String get addToShelfTitle => 'अलमारी में जोड़ें';

  @override
  String get addOptional => 'वैकल्पिक: रेटिंग दें या पसंदीदा बनाएँ';

  @override
  String get addManuallyTitle => 'किताब खुद जोड़ें';

  @override
  String get fieldTitle => 'शीर्षक';

  @override
  String get validationTitle => 'कृपया शीर्षक लिखें।';

  @override
  String get fieldAuthorOptional => 'लेखक (वैकल्पिक)';

  @override
  String get fieldPagesOptional => 'पन्नों की संख्या (वैकल्पिक)';

  @override
  String get next => 'आगे';

  @override
  String get save => 'सहेजें';

  @override
  String get bookDetailsTitle => 'किताब';

  @override
  String get bookNotFound => 'यह किताब नहीं मिली। शायद इसे हटा दिया गया है।';

  @override
  String get backToShelves => 'मेरी अलमारियों पर वापस';

  @override
  String movedToShelf(String shelf) {
    return '$shelf में भेजी गई।';
  }

  @override
  String get removedFavorite => 'पसंदीदा से हटाई गई।';

  @override
  String deletedBook(String title) {
    return '\"$title\" हटा दी गई।';
  }

  @override
  String get shelfLabel => 'अलमारी';

  @override
  String get removeRating => 'रेटिंग हटाएँ';

  @override
  String get deleteBook => 'यह किताब हटाएँ';

  @override
  String get progressLabel => 'प्रगति';

  @override
  String pageOnly(int page) {
    return 'पन्ना $page';
  }

  @override
  String pageOf(int page, int total) {
    return '$total में से पन्ना $page';
  }

  @override
  String get editPage => 'बदलें';

  @override
  String get startFocus => 'फ़ोकस सत्र शुरू करें';

  @override
  String get sessionsTitle => 'पढ़ाई के सत्र';

  @override
  String get sessionsEmpty => 'इस किताब के लिए अभी कोई फ़ोकस सत्र नहीं।';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट',
      one: '1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पन्ने पढ़े',
      one: '1 पन्ना पढ़ा',
      zero: 'कोई पन्ना नहीं',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'आप किस पन्ने पर हैं?';

  @override
  String get pageNumber => 'पन्ना';

  @override
  String get validationPage => 'कृपया पन्ना नंबर लिखें।';

  @override
  String validationPageMax(int max) {
    return 'इस किताब में $max पन्ने हैं।';
  }

  @override
  String get helpAdding => 'किताबें जोड़ना';

  @override
  String get focusTimerTab => 'टाइमर';

  @override
  String get focusGardenTab => 'मेरा बगीचा';

  @override
  String get focusWhatReading => 'आप क्या पढ़ रहे हैं?';

  @override
  String get focusNoReading =>
      '\"पढ़ रहे हैं\" अलमारी अभी खाली है। कोई किताब चुनें जो आप पढ़ना चाहते हैं, हम उसे वहाँ रख देंगे।';

  @override
  String get focusNoBooks =>
      'पहले एक किताब जोड़ें, फिर पढ़ते हुए पौधा उगाने वापस आएँ।';

  @override
  String get focusStartReading => 'पढ़ना शुरू करें';

  @override
  String get focusStartPage => 'शुरुआती पन्ना';

  @override
  String get focusChoosePlant => 'अपना पौधा चुनें';

  @override
  String get plantFlower => 'फूल';

  @override
  String get plantBush => 'झाड़ी';

  @override
  String get plantTree => 'पेड़';

  @override
  String get focusStart => 'शुरू करें';

  @override
  String get focusPause => 'रोकें';

  @override
  String get focusResume => 'फिर शुरू करें';

  @override
  String get focusFinish => 'खत्म करें';

  @override
  String get focusPaused => 'रुका हुआ';

  @override
  String get focusFullyGrown => 'पूरा उग गया! जितना चाहें पढ़ते रहें।';

  @override
  String get focusFinishTitle => 'आप किस पन्ने पर रुके?';

  @override
  String get focusPlanted => 'आपके बगीचे में लगा दिया!';

  @override
  String get focusMarkReadTitle => 'आप आख़िरी पन्ने तक पहुँच गए!';

  @override
  String get focusMarkRead => 'पढ़ ली के रूप में चिह्नित करें';

  @override
  String get focusNotNow => 'अभी नहीं';

  @override
  String get focusRunningPill => 'फ़ोकस चालू';

  @override
  String get focusRunningTooltip => 'फ़ोकस टाइमर पर वापस जाएँ';

  @override
  String get gardenEmpty =>
      'आपका बगीचा इंतज़ार कर रहा है। पहला अंकुर लगाने के लिए एक फ़ोकस सत्र पूरा करें।';

  @override
  String get gardenThisWeek => 'इस हफ़्ते';

  @override
  String get gardenGrown => 'पूरे उगे';

  @override
  String get plantComplete => 'पूरा उगा';

  @override
  String get plantPartial => 'अभी बढ़ रहा है: गर्व करने लायक एक छोटा अंकुर';

  @override
  String plantGrowTime(int minutes) {
    return 'उगने में $minutes मिनट';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पूरा उगने में $count मिनट बाकी',
      one: 'पूरा उगने में 1 मिनट बाकी',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'कृपया पन्ना $min या उसके बाद का लिखें।';
  }

  @override
  String focusMarkReadMessage(String title) {
    return '“$title” को \"पढ़ ली\" अलमारी में रखें?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, $percent% उगा';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'पढ़ने का समय $time';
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
      other: '$count पौधे',
      one: '1 पौधा',
      zero: 'अभी कोई पौधा नहीं',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'इस साल पढ़ीं';

  @override
  String get profileTotalRead => 'पढ़ी गई किताबें';

  @override
  String get profileHoursFocused => 'फ़ोकस के घंटे';

  @override
  String get profileFavorites => 'पसंदीदा किताबें';

  @override
  String get profileEdit => 'बदलें';

  @override
  String get profileAddFavorite => 'पसंदीदा किताब जोड़ें';

  @override
  String get profileEmptySlot => 'खाली जगह';

  @override
  String get profileRecentlyRead => 'हाल में पढ़ीं';

  @override
  String get profileNoRecent => 'अभी कोई किताब पूरी नहीं हुई।';

  @override
  String get profileNoFavoritesOther => 'अभी कोई पसंदीदा नहीं चुनी।';

  @override
  String get profileGuestCard =>
      'सार्वजनिक प्रोफ़ाइल पाने, दोस्तों को फ़ॉलो करने और पसंदीदा किताबें दिखाने के लिए खाता बनाएँ। आपकी किताबें साथ रहेंगी।';

  @override
  String get createAccountButton => 'खाता बनाएँ';

  @override
  String get favoritesEditorTitle => 'आपकी 4 पसंदीदा किताबें';

  @override
  String get favoritesEditorHint =>
      'क्रम बदलने के लिए खींचें या तीर इस्तेमाल करें।';

  @override
  String get favoritesPickTitle => 'पसंदीदा चुनें';

  @override
  String get favoritesSearchHint => 'अपनी किताबें खोजें';

  @override
  String get favoritesNoBooks =>
      'पहले अपनी अलमारियों में किताबें जोड़ें, फिर यहाँ पसंदीदा चुनें।';

  @override
  String get favoritesNoMatch => 'कोई किताब मेल नहीं खाती।';

  @override
  String get favoritesAdd => 'किताब जोड़ें';

  @override
  String get favoritesSaved => 'पसंदीदा सहेजी गईं';

  @override
  String get moveUp => 'ऊपर ले जाएँ';

  @override
  String get moveDown => 'नीचे ले जाएँ';

  @override
  String get removeFavorite => 'पसंदीदा से हटाएँ';

  @override
  String get follow => 'फ़ॉलो करें';

  @override
  String get followingButton => 'फ़ॉलो कर रहे हैं';

  @override
  String get friendsSearchHint => '@यूज़रनेम या नाम से दोस्त ढूँढें';

  @override
  String get friendsNoResults =>
      'कोई नहीं मिला। @यूज़रनेम जाँचें और फिर से कोशिश करें।';

  @override
  String get friendsFollowingEmpty => 'आप अभी किसी को फ़ॉलो नहीं करते।';

  @override
  String get friendsFeedTitle => 'आपके दोस्त क्या पढ़ रहे हैं';

  @override
  String get friendsFeedEmpty =>
      'दोस्त क्या पढ़ रहे हैं यह देखने के लिए उन्हें फ़ॉलो करें।';

  @override
  String get friendsFeedQuiet =>
      'आपके दोस्तों ने अभी कुछ साझा नहीं किया। जल्द ही फिर आइए!';

  @override
  String get friendsFind => 'दोस्त ढूँढें';

  @override
  String get friendsGuestTitle => 'दोस्तों के लिए खाता चाहिए';

  @override
  String get friendsGuestBody =>
      'दोस्तों को फ़ॉलो करने और अपनी पढ़ाई साझा करने के लिए सार्वजनिक प्रोफ़ाइल चाहिए। खाता बनाएँ, आपकी मेहमान वाली किताबें साथ रहेंगी।';

  @override
  String get friendsYou => 'आप';

  @override
  String get timeJustNow => 'अभी-अभी';

  @override
  String get timeYesterday => 'कल';

  @override
  String profileNotFound(String username) {
    return '@$username नहीं मिला।';
  }

  @override
  String followedMessage(String name) {
    return 'आप $name को फ़ॉलो कर रहे हैं।';
  }

  @override
  String unfollowedMessage(String name) {
    return 'आपने $name को अनफ़ॉलो किया।';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'फ़ॉलो कर रहे हैं ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name ने $title पढ़ना शुरू किया';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name ने $title पूरी की';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name ने $title को पसंदीदा बनाया';
  }

  @override
  String activityRated(String name, String title) {
    return '$name ने $title को रेटिंग दी';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name ने $title $minutes मिनट पढ़ी';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count मिनट पहले';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count घंटे पहले';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन पहले',
      one: '1 दिन पहले',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'पसंदीदा $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours घं';
  }

  @override
  String get shelfOrderSaved => 'नया क्रम सहेजा गया।';

  @override
  String get moveLeft => 'बाएँ ले जाएँ';

  @override
  String get moveRight => 'दाएँ ले जाएँ';

  @override
  String get reorderHint =>
      'किताब को देर तक दबाकर खींचें और जगह बदलें, या तीर इस्तेमाल करें।';

  @override
  String get addConfirm => 'जोड़ें';

  @override
  String friendsFollowersCount(int count) {
    return 'फ़ॉलोअर ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'अभी कोई आपको फ़ॉलो नहीं करता। अपना @यूज़रनेम दोस्तों के साथ साझा करें!';

  @override
  String get newFollowersTitle => 'नए फ़ॉलोअर';

  @override
  String get followBack => 'वापस फ़ॉलो करें';

  @override
  String get newFollowersSeen => 'ठीक है';

  @override
  String followedYouWhen(String when) {
    return 'आपको फ़ॉलो करने लगे · $when';
  }

  @override
  String get settingsFont => 'फ़ॉन्ट';

  @override
  String get fontDefault => 'डिफ़ॉल्ट';

  @override
  String get settingsTextSize => 'टेक्स्ट का आकार';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample =>
      'सबसे अच्छी कहानियाँ पन्ना दर पन्ना बढ़ती हैं।';

  @override
  String get settingsTextSmaller => 'छोटा टेक्स्ट';

  @override
  String get settingsTextLarger => 'बड़ा टेक्स्ट';

  @override
  String get settingsResetAppearance => 'रूप को डिफ़ॉल्ट पर लौटाएँ';

  @override
  String get settingsResetDone => 'रूप डिफ़ॉल्ट पर लौट आया।';

  @override
  String get settingsDefaultPlant => 'डिफ़ॉल्ट पौधा';

  @override
  String get settingsDefaultPlantHint => 'टाइमर खोलते ही पहले से चुना रहता है।';

  @override
  String get settingsFinishAlert => 'आवाज़ और कंपन';

  @override
  String get settingsFinishAlertHint => 'पौधा पूरा उगने पर एक हल्की घंटी।';

  @override
  String get settingsHelpAbout => 'मदद और जानकारी';

  @override
  String get settingsReplayTutorial => 'ट्यूटोरियल फिर देखें';

  @override
  String get settingsHelpHint => 'आम सवालों के छोटे जवाब';

  @override
  String settingsAbout(String appName) {
    return '$appName के बारे में';
  }

  @override
  String aboutVersion(String version) {
    return 'संस्करण $version';
  }

  @override
  String get aboutDescription =>
      'पढ़ाई का एक आरामदायक साथी: किताबों के लिए अलमारियाँ, पढ़ते हुए बढ़ता बगीचा, और साथ बाँटने के लिए दोस्त।';

  @override
  String get aboutCourse => 'मोबाइल डेवलपमेंट कोर्स के लिए बनाया गया।';

  @override
  String get aboutMembers => 'समूह के सदस्य';

  @override
  String get helpIntro =>
      'आम सवालों के छोटे जवाब। खोलने के लिए किसी विषय पर टैप करें।';

  @override
  String get helpFocusGarden => 'फ़ोकस और बगीचा';

  @override
  String get helpStillStuck => 'स्वागत टूर फिर से देखना चाहेंगे?';

  @override
  String get helpShelvesQ1 => 'तीन अलमारियाँ क्या हैं?';

  @override
  String get helpShelvesA1 =>
      '\"पढ़ रहे हैं\" में अभी पढ़ी जा रही किताबें हैं, \"पढ़ना है\" आपकी इच्छा-सूची है, और \"पढ़ ली\" में सब पूरी की गई किताबें हैं।';

  @override
  String get helpShelvesQ2 => 'किताब को दूसरी अलमारी में कैसे रखें?';

  @override
  String get helpShelvesA2 =>
      'किताब पर टैप करें, फिर ऊपर \"पढ़ना है\", \"पढ़ रहे हैं\" या \"पढ़ ली\" चुनें। आप तुरंत पहले जैसा कर सकते हैं।';

  @override
  String get helpShelvesQ3 => 'क्या मैं किताबों का क्रम बदल सकता हूँ?';

  @override
  String get helpShelvesA3 =>
      'हाँ। किताब को देर तक दबाएँ और खींचें (या माउस से खींचें)। \"सभी देखें\" के तीर भी काम करते हैं।';

  @override
  String get helpAddingQ1 => 'किताब कैसे जोड़ें?';

  @override
  String get helpAddingA1 =>
      '\"किताब जोड़ें\" पर टैप करें, शीर्षक, लेखक या ISBN लिखें, नतीजे पर टैप करें, अलमारी चुनें और \"जोड़ें\" पर टैप करें।';

  @override
  String get helpAddingQ2 => 'मेरी किताब खोज में नहीं है।';

  @override
  String get helpAddingA2 =>
      '\"नहीं मिली? खुद जोड़ें\" पर टैप करें और शीर्षक लिखें। लेखक और पन्ने वैकल्पिक हैं।';

  @override
  String get helpAddingQ3 => 'किताब को रेटिंग या पसंदीदा कैसे दें?';

  @override
  String get helpAddingA3 =>
      'किताब खोलें और स्टार (आधे स्टार के लिए बायाँ आधा) या दिल पर टैप करें।';

  @override
  String get helpFocusQ1 => 'फ़ोकस टाइमर कैसे काम करता है?';

  @override
  String get helpFocusA1 =>
      '\"पढ़ रहे हैं\" से किताब, शुरुआती पन्ना और पौधा चुनें, फिर \"शुरू करें\" पर टैप करें। आप पढ़ते हैं तो पौधा बढ़ता है।';

  @override
  String get helpFocusQ2 => 'अगर मैं जल्दी रुक जाऊँ?';

  @override
  String get helpFocusA2 =>
      'कुछ बुरा नहीं होगा। आपका पौधा जितना उगा उसी आकार में बगीचे में जाएगा, और आपका पन्ना सहेजा जाएगा।';

  @override
  String get helpFocusQ3 => 'क्या जाने के बाद भी टाइमर चलता है?';

  @override
  String get helpFocusA3 =>
      'हाँ, पेज बंद करने पर भी। ऊपर का \"फ़ोकस चालू\" बटन आपको वापस लाता है।';

  @override
  String get helpProfileQ1 => 'अपनी 4 पसंदीदा किताबें कैसे चुनूँ?';

  @override
  String get helpProfileA1 =>
      'प्रोफ़ाइल में खाली जगह या \"बदलें\" पर टैप करें, किताबें चुनें और खींचकर क्रम लगाएँ।';

  @override
  String get helpProfileQ2 => '\"हाल में पढ़ीं\" क्या है?';

  @override
  String get helpProfileA2 =>
      'आख़िरी 4 किताबें जो आपने \"पढ़ ली\" में रखीं, आपके स्टार के साथ।';

  @override
  String get helpFriendsQ1 => 'दोस्त कैसे ढूँढूँ?';

  @override
  String get helpFriendsA1 =>
      '\"दोस्त ढूँढें\" में उनका @यूज़रनेम (या शुरू के अक्षर) लिखें और \"फ़ॉलो करें\" पर टैप करें।';

  @override
  String get helpFriendsQ2 => 'फ़ीड में क्या दिखता है?';

  @override
  String get helpFriendsA2 =>
      'जब आपके फ़ॉलो किए लोग किताब शुरू या पूरी करें, उसे रेटिंग दें या पसंदीदा बनाएँ, या 5 मिनट या ज़्यादा पढ़ें।';

  @override
  String get helpFriendsQ3 =>
      'मेहमान के रूप में दोस्त क्यों नहीं इस्तेमाल कर सकता?';

  @override
  String get helpFriendsA3 =>
      'दोस्तों को आपको ढूँढने के लिए असली प्रोफ़ाइल चाहिए। खाता बनाएँ, आपकी किताबें साथ रहेंगी।';

  @override
  String get helpSettingsQ1 => 'क्या टेक्स्ट बड़ा कर सकते हैं?';

  @override
  String get helpSettingsA1 =>
      'हाँ। सेटिंग्स में \"टेक्स्ट का आकार\" स्लाइडर खिसकाएँ। उदाहरण वाक्य तुरंत नया आकार दिखाता है।';

  @override
  String get helpSettingsQ2 => 'भाषा कैसे बदलें?';

  @override
  String get helpSettingsA2 =>
      'सेटिंग्स या साइन-इन पेज पर झंडे पर टैप करें और अपनी भाषा चुनें।';

  @override
  String get helpAccountQ1 => 'मेहमान के रूप में मेरी किताबों का क्या होगा?';

  @override
  String get helpAccountA1 =>
      'वे ऑनलाइन सहेजी जाती हैं, पर सिर्फ़ इस ब्राउज़र के मेहमान खाते में। सुरक्षित रखने के लिए खाता बनाएँ।';

  @override
  String get helpAccountQ2 => 'लॉग आउट कैसे करें?';

  @override
  String get helpAccountA2 =>
      'ऊपर दाईं ओर अपने अवतार पर टैप करें, फिर \"लॉग आउट\"।';

  @override
  String get onboardingSkip => 'छोड़ें';

  @override
  String get onboardingStart => 'शुरू करें';

  @override
  String onboardingStep(int current, int total) {
    return '$total में से चरण $current';
  }

  @override
  String get onboarding1Title => 'आपकी किताबें, अलमारियों पर';

  @override
  String get onboarding1Body =>
      'कुछ टैप में किताब जोड़ें और उसे \"पढ़ रहे हैं\", \"पढ़ना है\" या \"पढ़ ली\" अलमारी पर खड़ा देखें।';

  @override
  String get onboarding2Title => 'पढ़ते हुए पौधे उगाइए';

  @override
  String get onboarding2Body =>
      'फ़ोकस टाइमर शुरू करें, फूल, झाड़ी या पेड़ चुनें और उसे बढ़ते देखें। हर पौधा आपके बगीचे में जाता है।';

  @override
  String get onboarding3Title => 'अपने दोस्तों को फ़ॉलो करें';

  @override
  String get onboarding3Body =>
      'देखें कि दोस्त क्या शुरू करते, पूरा करते और पसंद करते हैं, और अपनी पढ़ाई साझा करें।';

  @override
  String tourProgress(int current, int total) {
    return '$total में से $current';
  }

  @override
  String get tourBack => 'पीछे';

  @override
  String get tourDone => 'हो गया';

  @override
  String get tourAddTitle => 'किताब जोड़ें';

  @override
  String get tourAddBody =>
      'यहाँ से शुरू करें: शीर्षक, लेखक या ISBN से खोजें और किताब को शेल्फ पर रखें।';

  @override
  String get tourShelvesTitle => 'आपकी शेल्फ';

  @override
  String get tourShelvesBody =>
      'पढ़ रहे हैं, पढ़ना है और पढ़ ली। किताब पर टैप करके खोलें, रेटिंग दें या जगह बदलें।';

  @override
  String get tourHelpTitle => 'हर स्क्रीन पर मदद';

  @override
  String get tourHelpBody => 'उलझन है? ? बटन मौजूदा स्क्रीन समझाता है।';

  @override
  String get tourAccountTitle => 'आपका खाता';

  @override
  String get tourAccountBody =>
      'अपनी फ़ोटो पर टैप करके खाता देखें, नया बनाएँ या लॉग आउट करें।';

  @override
  String get tourFocusTitle => 'पढ़ें और पौधा उगाएँ';

  @override
  String get tourFocusBody =>
      'किताब और पौधा चुनें, फिर शुरू करें पर टैप करें। पढ़ते समय पौधा बढ़ता है।';

  @override
  String get tourGardenTitle => 'आपका बगीचा';

  @override
  String get tourGardenBody =>
      'हर बार पढ़ने पर यहाँ एक पौधा आता है, साथ में इस हफ़्ते के मिनट भी।';

  @override
  String get tourFriendsTitle => 'दोस्त';

  @override
  String get tourFriendsBody =>
      '@यूज़रनेम से दोस्त खोजें, फ़ॉलो करें और देखें वे क्या पढ़ रहे हैं।';

  @override
  String get tourFriendsGuestBody =>
      'दोस्तों के लिए खाता चाहिए। यहाँ बनाएँ, आपकी किताबें साथ रहेंगी।';

  @override
  String get tourProfileTitle => 'आपकी प्रोफ़ाइल';

  @override
  String get tourProfileBody =>
      'अपनी 4 पसंदीदा किताबें चुनें और हाल में पढ़ी किताबें देखें।';

  @override
  String get tourSettingsTitle => 'अपने हिसाब से';

  @override
  String get tourSettingsBody => 'थीम, रंग, फ़ॉन्ट और टेक्स्ट का आकार बदलें।';

  @override
  String get tourReplayTitle => 'फिर से देखें';

  @override
  String get tourReplayBody =>
      'यह टूर आप कभी भी यहाँ से दोबारा देख सकते हैं। पढ़ने का आनंद लें!';
}
