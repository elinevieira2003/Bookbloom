// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTagline => 'பக்கம் பக்கமாக உங்கள் வாசிப்பை வளர்த்திடுங்கள்.';

  @override
  String get navShelves => 'அலமாரிகள்';

  @override
  String get navFocus => 'கவனம்';

  @override
  String get navFriends => 'நண்பர்கள்';

  @override
  String get navProfile => 'சுயவிவரம்';

  @override
  String get navSettings => 'அமைப்புகள்';

  @override
  String get helpTooltip => 'உதவி';

  @override
  String get accountTooltip => 'கணக்கு';

  @override
  String get helpTitle => 'உதவி';

  @override
  String get accountGuest => 'விருந்தினர்';

  @override
  String get accountGuestInfo =>
      'விருந்தினர்: உங்கள் தரவு இந்தச் சாதனத்தின் கணக்கில் மட்டுமே உள்ளது. பாதுகாப்பாக வைக்க ஒரு கணக்கை உருவாக்குங்கள்.';

  @override
  String get close => 'மூடு';

  @override
  String get settingsAppearance => 'தோற்றம்';

  @override
  String get settingsThemeMode => 'தீம்';

  @override
  String get themeSystem => 'சிஸ்டம்';

  @override
  String get themeLight => 'வெளிர்';

  @override
  String get themeDark => 'இருள்';

  @override
  String get settingsColorTheme => 'ஆப் நிறங்கள்';

  @override
  String get colorBrown => 'பழுப்பு';

  @override
  String get colorWine => 'ஒயின்';

  @override
  String get colorPetrol => 'பெட்ரோல் நீலம்';

  @override
  String get colorRust => 'துரு';

  @override
  String get settingsLanguage => 'மொழி';

  @override
  String get backTooltip => 'பின்செல்';

  @override
  String get loginModeSignIn => 'உள்நுழை';

  @override
  String get loginModeCreate => 'கணக்கை உருவாக்கு';

  @override
  String get loginEmail => 'மின்னஞ்சல்';

  @override
  String get loginPassword => 'கடவுச்சொல்';

  @override
  String get loginConfirmPassword => 'கடவுச்சொல்லை உறுதிசெய்';

  @override
  String get loginShowPassword => 'கடவுச்சொல்லைக் காட்டு';

  @override
  String get loginHidePassword => 'கடவுச்சொல்லை மறை';

  @override
  String get loginForgotPassword => 'கடவுச்சொல் மறந்ததா?';

  @override
  String get loginGoogle => 'Google மூலம் தொடர்க';

  @override
  String get loginGuest => 'கணக்கு இல்லாமல் தொடர்க';

  @override
  String get loginOr => 'அல்லது';

  @override
  String loginMadeBy(String members) {
    return 'உருவாக்கியவர்கள்: $members';
  }

  @override
  String get loginBackToApp => 'ஆப்புக்குத் திரும்பு';

  @override
  String get loginUpgradeHint =>
      'புத்தகங்களைப் பாதுகாக்க கணக்கை உருவாக்குங்கள். விருந்தினராகச் சேர்த்த அனைத்தும் உங்களுடன் வரும்.';

  @override
  String get loginDemoMode =>
      'டெமோ பயன்முறை: Firebase இன்னும் இணைக்கப்படவில்லை, எனவே பக்கத்தை மீண்டும் ஏற்றும் வரை மட்டுமே கணக்குகள் இருக்கும்.';

  @override
  String get loginSignInInstead => 'பதிலாக உள்நுழை';

  @override
  String get validationEmail =>
      'name@example.com போன்ற சரியான மின்னஞ்சலை உள்ளிடுங்கள்.';

  @override
  String get validationPasswordEmpty => 'உங்கள் கடவுச்சொல்லை உள்ளிடுங்கள்.';

  @override
  String get validationPasswordShort =>
      'குறைந்தது 6 எழுத்துகள் பயன்படுத்துங்கள்.';

  @override
  String get validationPasswordMismatch => 'கடவுச்சொற்கள் பொருந்தவில்லை.';

  @override
  String get errInvalidEmail =>
      'அந்த மின்னஞ்சல் சரியாகத் தெரியவில்லை. எழுத்துப் பிழைகளைப் பாருங்கள்.';

  @override
  String get errWrongCredentials => 'மின்னஞ்சல் அல்லது கடவுச்சொல் தவறு.';

  @override
  String get errEmailInUse => 'இந்த மின்னஞ்சலில் ஏற்கனவே ஒரு கணக்கு உள்ளது.';

  @override
  String get errWeakPassword =>
      'வலுவான கடவுச்சொல்லைத் தேர்ந்தெடுங்கள் (குறைந்தது 6 எழுத்துகள்).';

  @override
  String get errNetwork =>
      'இணையம் இல்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String get errTooManyRequests =>
      'அதிக முயற்சிகள். ஒரு நிமிடம் காத்திருந்து மீண்டும் முயலுங்கள்.';

  @override
  String get errUserDisabled => 'இந்தக் கணக்கு முடக்கப்பட்டுள்ளது.';

  @override
  String get errPopupBlocked =>
      'உலாவி Google சாளரத்தைத் தடுத்தது. பாப்-அப்களை அனுமதித்து மீண்டும் முயலுங்கள்.';

  @override
  String get errProviderDisabled =>
      'இந்த உள்நுழைவு முறை இப்போது கிடைக்கவில்லை.';

  @override
  String get errUnknown => 'ஏதோ தவறு நடந்தது. மீண்டும் முயலுங்கள்.';

  @override
  String get resetTitle => 'கடவுச்சொல்லை மீட்டமை';

  @override
  String get resetBody =>
      'புதிய கடவுச்சொல்லைத் தேர்வு செய்ய ஒரு இணைப்பை மின்னஞ்சலில் அனுப்புவோம்.';

  @override
  String get resetSend => 'இணைப்பை அனுப்பு';

  @override
  String resetSent(String email) {
    return 'இன்பாக்ஸைப் பாருங்கள்: $email க்கு இணைப்பை அனுப்பினோம்.';
  }

  @override
  String get cancel => 'ரத்துசெய்';

  @override
  String get welcomeSignedIn => 'வரவேற்கிறோம்! நீங்கள் உள்நுழைந்துள்ளீர்கள்.';

  @override
  String get guestLinkedMessage =>
      'கணக்கு உருவாக்கப்பட்டது. உங்கள் விருந்தினர் புத்தகங்கள் இதில் பாதுகாப்பாக உள்ளன.';

  @override
  String get guestNotMergedMessage =>
      'நீங்கள் உங்கள் பழைய கணக்கில் இருக்கிறீர்கள். விருந்தினராகச் சேர்த்த புத்தகங்கள் இதற்கு மாற்றப்படவில்லை.';

  @override
  String get usernameTitle => 'உங்கள் @பயனர்பெயரைத் தேர்வுசெய்யுங்கள்';

  @override
  String get usernameBody =>
      'நண்பர்கள் உங்களை இதன் மூலம் கண்டுபிடிப்பார்கள். 3–20 சிறிய ஆங்கில எழுத்துகள், எண்கள் அல்லது _ பயன்படுத்துங்கள்.';

  @override
  String get usernameLabel => 'பயனர்பெயர்';

  @override
  String get usernameChecking => 'சரிபார்க்கிறது…';

  @override
  String get usernameAvailable => 'கிடைக்கிறது!';

  @override
  String get usernameTaken => 'ஏற்கனவே எடுக்கப்பட்டது. வேறொன்றை முயலுங்கள்.';

  @override
  String get usernameInvalid =>
      '3–20 சிறிய ஆங்கில எழுத்துகள், எண்கள் அல்லது _ பயன்படுத்துங்கள்.';

  @override
  String get usernameCheckFailed =>
      'இப்போது சரிபார்க்க முடியவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String get usernameContinue => 'தொடர்க';

  @override
  String get accountSignInOrCreate => 'கணக்கை உருவாக்கு / உள்நுழை';

  @override
  String get accountLogOut => 'வெளியேறு';

  @override
  String get logoutGuestTitle => 'விருந்தினர் கணக்கிலிருந்து வெளியேறவா?';

  @override
  String get logoutGuestBody =>
      'வெளியேறிய பின் விருந்தினர் புத்தகங்களை மீட்க முடியாது. அவற்றை வைத்துக்கொள்ள முதலில் கணக்கை உருவாக்குங்கள்.';

  @override
  String get logoutGuestConfirm => 'வெளியேறி தரவை இழ';

  @override
  String get languagePickerTitle => 'உங்கள் மொழியைத் தேர்வுசெய்யுங்கள்';

  @override
  String get languageSearch => 'மொழிகளைத் தேடு';

  @override
  String get languageNoResults => 'மொழி எதுவும் கிடைக்கவில்லை.';

  @override
  String get languageButtonTooltip => 'மொழியை மாற்று';

  @override
  String get loadingLabel => 'ஏற்றுகிறது…';

  @override
  String get retry => 'மீண்டும் முயல்க';

  @override
  String get loadError =>
      'இப்போது ஏற்ற முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String get shelfWant => 'படிக்க வேண்டும்';

  @override
  String get shelfReading => 'படிக்கிறேன்';

  @override
  String get shelfRead => 'படித்தவை';

  @override
  String get unknownAuthor => 'தெரியாத ஆசிரியர்';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title, $author, $status, $percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count புத்தகங்கள்',
      one: '1 புத்தகம்',
      zero: 'புத்தகங்கள் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'அனைத்தையும் காண்';

  @override
  String get emptyReading =>
      'உங்கள் அலமாரி காலியாக உள்ளது — இப்போது படிக்கும் புத்தகத்தைச் சேருங்கள்.';

  @override
  String get emptyWant =>
      'பிறகு படிக்க இன்னும் புத்தகம் இல்லை. படிக்க விரும்பும் ஒன்றைச் சேருங்கள்.';

  @override
  String get emptyRead =>
      'படித்து முடித்த புத்தகங்கள் இங்கே ஓய்வெடுக்கும். உங்களால் முடியும்!';

  @override
  String get emptyShelfGeneric => 'இந்த அலமாரி இப்போது காலியாக உள்ளது.';

  @override
  String get addBook => 'புத்தகம் சேர்';

  @override
  String get favorite => 'பிடித்தவையில் சேர்';

  @override
  String get unfavorite => 'பிடித்தவையிலிருந்து நீக்கு';

  @override
  String get ratingLabel => 'உங்கள் மதிப்பீடு';

  @override
  String get notRated => 'இன்னும் மதிப்பிடவில்லை';

  @override
  String ratingValue(String value) {
    return '5 இல் $value நட்சத்திரங்கள்';
  }

  @override
  String get searchHint => 'தலைப்பு, ஆசிரியர் அல்லது ISBN';

  @override
  String get clearSearch => 'தேடலை அழி';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'அனைத்தும்';

  @override
  String get addManually => 'கிடைக்கவில்லையா? நீங்களே சேருங்கள்';

  @override
  String get searchIntro =>
      'உங்கள் புத்தகத்தைக் கண்டுபிடிக்க தலைப்பு, ஆசிரியர் அல்லது ISBN தட்டச்சு செய்யுங்கள்.';

  @override
  String get searchError =>
      'இப்போது தேட முடியவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String searchNoResults(String query) {
    return '\"$query\" க்கு புத்தகங்கள் எதுவும் இல்லை.';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பக்கங்கள்',
      one: '1 பக்கம்',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '\"$title\" இப்போது உங்கள் $shelf அலமாரியில் உள்ளது.';
  }

  @override
  String get undo => 'செயல்தவிர்';

  @override
  String get saveError => 'சேமிக்க முடியவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String get addToShelfTitle => 'அலமாரியில் சேர்';

  @override
  String get addOptional =>
      'விருப்பம்: மதிப்பிடுங்கள் அல்லது பிடித்ததாகக் குறியுங்கள்';

  @override
  String get addManuallyTitle => 'புத்தகத்தை நீங்களே சேருங்கள்';

  @override
  String get fieldTitle => 'தலைப்பு';

  @override
  String get validationTitle => 'தலைப்பை உள்ளிடுங்கள்.';

  @override
  String get fieldAuthorOptional => 'ஆசிரியர் (விருப்பம்)';

  @override
  String get fieldPagesOptional => 'பக்கங்களின் எண்ணிக்கை (விருப்பம்)';

  @override
  String get next => 'அடுத்து';

  @override
  String get save => 'சேமி';

  @override
  String get bookDetailsTitle => 'புத்தகம்';

  @override
  String get bookNotFound =>
      'இந்தப் புத்தகம் கிடைக்கவில்லை. இது நீக்கப்பட்டிருக்கலாம்.';

  @override
  String get backToShelves => 'என் அலமாரிகளுக்குத் திரும்பு';

  @override
  String movedToShelf(String shelf) {
    return '$shelf க்கு நகர்த்தப்பட்டது.';
  }

  @override
  String get removedFavorite => 'பிடித்தவையிலிருந்து நீக்கப்பட்டது.';

  @override
  String deletedBook(String title) {
    return '\"$title\" நீக்கப்பட்டது.';
  }

  @override
  String get shelfLabel => 'அலமாரி';

  @override
  String get removeRating => 'மதிப்பீட்டை நீக்கு';

  @override
  String get deleteBook => 'இந்தப் புத்தகத்தை நீக்கு';

  @override
  String get progressLabel => 'முன்னேற்றம்';

  @override
  String pageOnly(int page) {
    return 'பக்கம் $page';
  }

  @override
  String pageOf(int page, int total) {
    return '$total இல் பக்கம் $page';
  }

  @override
  String get editPage => 'திருத்து';

  @override
  String get startFocus => 'கவன அமர்வைத் தொடங்கு';

  @override
  String get sessionsTitle => 'வாசிப்பு அமர்வுகள்';

  @override
  String get sessionsEmpty =>
      'இந்தப் புத்தகத்துக்கு இன்னும் கவன அமர்வுகள் இல்லை.';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நிமி',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பக்கங்கள் படித்தது',
      one: '1 பக்கம் படித்தது',
      zero: 'பக்கங்கள் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'நீங்கள் எந்தப் பக்கத்தில் இருக்கிறீர்கள்?';

  @override
  String get pageNumber => 'பக்கம்';

  @override
  String get validationPage => 'பக்க எண்ணை உள்ளிடுங்கள்.';

  @override
  String validationPageMax(int max) {
    return 'இந்தப் புத்தகத்தில் $max பக்கங்கள் உள்ளன.';
  }

  @override
  String get helpAdding => 'புத்தகங்களைச் சேர்த்தல்';

  @override
  String get focusTimerTab => 'டைமர்';

  @override
  String get focusGardenTab => 'என் தோட்டம்';

  @override
  String get focusWhatReading => 'நீங்கள் என்ன படிக்கிறீர்கள்?';

  @override
  String get focusNoReading =>
      '\"படிக்கிறேன்\" அலமாரி இன்னும் காலி. படிக்க விரும்பும் புத்தகத்தைத் தேர்வுசெய்யுங்கள், அதை அங்கே நகர்த்துவோம்.';

  @override
  String get focusNoBooks =>
      'முதலில் ஒரு புத்தகத்தைச் சேருங்கள், பிறகு படிக்கும்போது செடி வளர்க்கத் திரும்பி வாருங்கள்.';

  @override
  String get focusStartReading => 'படிக்கத் தொடங்கு';

  @override
  String get focusStartPage => 'தொடக்கப் பக்கம்';

  @override
  String get focusChoosePlant => 'உங்கள் செடியைத் தேர்வுசெய்யுங்கள்';

  @override
  String get plantFlower => 'பூ';

  @override
  String get plantBush => 'புதர்';

  @override
  String get plantTree => 'மரம்';

  @override
  String get focusStart => 'தொடங்கு';

  @override
  String get focusPause => 'இடைநிறுத்து';

  @override
  String get focusResume => 'தொடர்';

  @override
  String get focusFinish => 'முடி';

  @override
  String get focusPaused => 'இடைநிறுத்தப்பட்டது';

  @override
  String get focusFullyGrown =>
      'முழுமையாக வளர்ந்தது! விரும்பும் வரை படித்துக்கொண்டே இருங்கள்.';

  @override
  String get focusFinishTitle => 'எந்தப் பக்கத்தில் நிறுத்தினீர்கள்?';

  @override
  String get focusPlanted => 'உங்கள் தோட்டத்தில் நடப்பட்டது!';

  @override
  String get focusMarkReadTitle => 'கடைசிப் பக்கத்தை அடைந்துவிட்டீர்கள்!';

  @override
  String get focusMarkRead => 'படித்ததாகக் குறி';

  @override
  String get focusNotNow => 'இப்போது வேண்டாம்';

  @override
  String get focusRunningPill => 'கவனம் நடக்கிறது';

  @override
  String get focusRunningTooltip => 'கவன டைமருக்குத் திரும்பு';

  @override
  String get gardenEmpty =>
      'உங்கள் தோட்டம் காத்திருக்கிறது. முதல் முளையை நட ஒரு கவன அமர்வை முடியுங்கள்.';

  @override
  String get gardenThisWeek => 'இந்த வாரம்';

  @override
  String get gardenGrown => 'முழுமையாக வளர்ந்தவை';

  @override
  String get plantComplete => 'முழுமையாக வளர்ந்தது';

  @override
  String get plantPartial =>
      'இன்னும் வளர்கிறது: பெருமைப்படக்கூடிய ஒரு சிறு முளை';

  @override
  String plantGrowTime(int minutes) {
    return 'வளர $minutes நிமி';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'முழுமையாக வளர இன்னும் $count நிமிடங்கள்',
      one: 'முழுமையாக வளர இன்னும் 1 நிமிடம்',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'பக்கம் $min அல்லது அதற்குப் பிறகு உள்ளிடுங்கள்.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return '“$title” ஐ \"படித்தவை\" அலமாரிக்கு நகர்த்தவா?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, $percent% வளர்ந்தது';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'வாசிப்பு நேரம் $time';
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
      other: '$count செடிகள்',
      one: '1 செடி',
      zero: 'இன்னும் செடிகள் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'இந்த ஆண்டு படித்தவை';

  @override
  String get profileTotalRead => 'படித்த புத்தகங்கள்';

  @override
  String get profileHoursFocused => 'கவன மணிநேரம்';

  @override
  String get profileFavorites => 'பிடித்த புத்தகங்கள்';

  @override
  String get profileEdit => 'திருத்து';

  @override
  String get profileAddFavorite => 'பிடித்த புத்தகத்தைச் சேர்';

  @override
  String get profileEmptySlot => 'காலி இடம்';

  @override
  String get profileRecentlyRead => 'சமீபத்தில் படித்தவை';

  @override
  String get profileNoRecent => 'இன்னும் படித்து முடித்த புத்தகம் இல்லை.';

  @override
  String get profileNoFavoritesOther =>
      'இன்னும் பிடித்தவை தேர்வு செய்யப்படவில்லை.';

  @override
  String get profileGuestCard =>
      'பொது சுயவிவரம் பெற, நண்பர்களைப் பின்தொடர, பிடித்த புத்தகங்களைக் காட்ட கணக்கை உருவாக்குங்கள். உங்கள் புத்தகங்கள் உங்களுடன் வரும்.';

  @override
  String get createAccountButton => 'கணக்கை உருவாக்கு';

  @override
  String get favoritesEditorTitle => 'உங்கள் 4 பிடித்த புத்தகங்கள்';

  @override
  String get favoritesEditorHint =>
      'வரிசையை மாற்ற இழுக்கவும் அல்லது அம்புகளைப் பயன்படுத்தவும்.';

  @override
  String get favoritesPickTitle => 'பிடித்ததைத் தேர்வுசெய்';

  @override
  String get favoritesSearchHint => 'உங்கள் புத்தகங்களில் தேடு';

  @override
  String get favoritesNoBooks =>
      'முதலில் அலமாரிகளில் புத்தகங்களைச் சேருங்கள், பிறகு இங்கே பிடித்தவற்றைத் தேர்வுசெய்யுங்கள்.';

  @override
  String get favoritesNoMatch => 'பொருந்தும் புத்தகம் இல்லை.';

  @override
  String get favoritesAdd => 'புத்தகம் சேர்';

  @override
  String get favoritesSaved => 'பிடித்தவை சேமிக்கப்பட்டன';

  @override
  String get moveUp => 'மேலே நகர்த்து';

  @override
  String get moveDown => 'கீழே நகர்த்து';

  @override
  String get removeFavorite => 'பிடித்தவையிலிருந்து நீக்கு';

  @override
  String get follow => 'பின்தொடர்';

  @override
  String get followingButton => 'பின்தொடர்கிறீர்கள்';

  @override
  String get friendsSearchHint => '@பயனர்பெயர் அல்லது பெயரால் நண்பர்களைத் தேடு';

  @override
  String get friendsNoResults =>
      'யாரும் கிடைக்கவில்லை. @பயனர்பெயரைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String get friendsFollowingEmpty =>
      'நீங்கள் இன்னும் யாரையும் பின்தொடரவில்லை.';

  @override
  String get friendsFeedTitle => 'உங்கள் நண்பர்கள் என்ன படிக்கிறார்கள்';

  @override
  String get friendsFeedEmpty =>
      'நண்பர்கள் என்ன படிக்கிறார்கள் என்று பார்க்க அவர்களைப் பின்தொடருங்கள்.';

  @override
  String get friendsFeedQuiet =>
      'உங்கள் நண்பர்கள் இன்னும் எதையும் பகிரவில்லை. விரைவில் மீண்டும் வாருங்கள்!';

  @override
  String get friendsFind => 'நண்பர்களைத் தேடு';

  @override
  String get friendsGuestTitle => 'நண்பர்களுக்குக் கணக்கு தேவை';

  @override
  String get friendsGuestBody =>
      'நண்பர்களைப் பின்தொடரவும் வாசிப்பைப் பகிரவும் பொது சுயவிவரம் தேவை. கணக்கை உருவாக்குங்கள், விருந்தினர் புத்தகங்கள் உங்களுடன் வரும்.';

  @override
  String get friendsYou => 'நீங்கள்';

  @override
  String get timeJustNow => 'இப்போதுதான்';

  @override
  String get timeYesterday => 'நேற்று';

  @override
  String profileNotFound(String username) {
    return '@$username கிடைக்கவில்லை.';
  }

  @override
  String followedMessage(String name) {
    return 'நீங்கள் $name ஐப் பின்தொடர்கிறீர்கள்.';
  }

  @override
  String unfollowedMessage(String name) {
    return '$name ஐப் பின்தொடர்வதை நிறுத்தினீர்கள்.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'பின்தொடர்பவை ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name $title படிக்கத் தொடங்கினார்';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name $title படித்து முடித்தார்';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name $title ஐப் பிடித்ததாக்கினார்';
  }

  @override
  String activityRated(String name, String title) {
    return '$name $title ஐ மதிப்பிட்டார்';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name $title ஐ $minutes நிமி படித்தார்';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count நிமி முன்பு';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count மணி முன்பு';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்கள் முன்பு',
      one: '1 நாள் முன்பு',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'பிடித்தது $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours மணி';
  }

  @override
  String get shelfOrderSaved => 'புதிய வரிசை சேமிக்கப்பட்டது.';

  @override
  String get moveLeft => 'இடப்புறம் நகர்த்து';

  @override
  String get moveRight => 'வலப்புறம் நகர்த்து';

  @override
  String get reorderHint =>
      'இடத்தை மாற்ற புத்தகத்தை நீண்ட நேரம் அழுத்தி இழுங்கள், அல்லது அம்புகளைப் பயன்படுத்துங்கள்.';

  @override
  String get addConfirm => 'சேர்';

  @override
  String friendsFollowersCount(int count) {
    return 'பின்தொடர்பவர்கள் ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'இன்னும் யாரும் உங்களைப் பின்தொடரவில்லை. உங்கள் @பயனர்பெயரை நண்பர்களுடன் பகிருங்கள்!';

  @override
  String get newFollowersTitle => 'புதிய பின்தொடர்பவர்கள்';

  @override
  String get followBack => 'திரும்பப் பின்தொடர்';

  @override
  String get newFollowersSeen => 'சரி';

  @override
  String followedYouWhen(String when) {
    return 'உங்களைப் பின்தொடரத் தொடங்கினார் · $when';
  }

  @override
  String get settingsFont => 'எழுத்துரு';

  @override
  String get fontDefault => 'இயல்புநிலை';

  @override
  String get settingsTextSize => 'உரை அளவு';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample => 'சிறந்த கதைகள் பக்கம் பக்கமாக வளர்கின்றன.';

  @override
  String get settingsTextSmaller => 'சிறிய உரை';

  @override
  String get settingsTextLarger => 'பெரிய உரை';

  @override
  String get settingsResetAppearance => 'தோற்றத்தை இயல்புநிலைக்கு மாற்று';

  @override
  String get settingsResetDone => 'தோற்றம் இயல்புநிலைக்குத் திரும்பியது.';

  @override
  String get settingsDefaultPlant => 'இயல்புநிலைச் செடி';

  @override
  String get settingsDefaultPlantHint =>
      'டைமரைத் திறக்கும்போதே தேர்வாகியிருக்கும்.';

  @override
  String get settingsFinishAlert => 'ஒலி மற்றும் அதிர்வு';

  @override
  String get settingsFinishAlertHint =>
      'செடி முழுமையாக வளரும்போது மென்மையான மணியோசை.';

  @override
  String get settingsHelpAbout => 'உதவி & பற்றி';

  @override
  String get settingsReplayTutorial => 'பயிற்சியை மீண்டும் காண்';

  @override
  String get settingsHelpHint => 'பொதுவான கேள்விகளுக்குச் சுருக்கமான பதில்கள்';

  @override
  String settingsAbout(String appName) {
    return '$appName பற்றி';
  }

  @override
  String aboutVersion(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get aboutDescription =>
      'இதமான வாசிப்புக் கண்காணிப்பு: புத்தகங்களுக்கு அலமாரிகள், படிக்கும்போது வளரும் தோட்டம், பகிர நண்பர்கள்.';

  @override
  String get aboutCourse =>
      'மொபைல் மேம்பாட்டுப் பாடத்துக்காக உருவாக்கப்பட்டது.';

  @override
  String get aboutMembers => 'குழு உறுப்பினர்கள்';

  @override
  String get helpIntro =>
      'பொதுவான கேள்விகளுக்குச் சுருக்கமான பதில்கள். திறக்க ஒரு தலைப்பைத் தட்டுங்கள்.';

  @override
  String get helpFocusGarden => 'கவனம் & தோட்டம்';

  @override
  String get helpStillStuck => 'வரவேற்புச் சுற்றை மீண்டும் பார்க்க வேண்டுமா?';

  @override
  String get helpShelvesQ1 => 'மூன்று அலமாரிகள் என்ன?';

  @override
  String get helpShelvesA1 =>
      '\"படிக்கிறேன்\" இப்போது படிப்பவை, \"படிக்க வேண்டும்\" உங்கள் விருப்பப் பட்டியல், \"படித்தவை\" நீங்கள் முடித்தவை அனைத்தும்.';

  @override
  String get helpShelvesQ2 => 'புத்தகத்தை வேறு அலமாரிக்கு எப்படி நகர்த்துவது?';

  @override
  String get helpShelvesA2 =>
      'புத்தகத்தைத் தட்டி மேலே \"படிக்க வேண்டும்\", \"படிக்கிறேன்\" அல்லது \"படித்தவை\" தேர்வுசெய்யுங்கள். உடனே செயல்தவிர்க்கலாம்.';

  @override
  String get helpShelvesQ3 => 'புத்தகங்களின் வரிசையை மாற்றலாமா?';

  @override
  String get helpShelvesA3 =>
      'ஆம். புத்தகத்தை நீண்ட நேரம் அழுத்தி இழுங்கள் (அல்லது சுட்டியால் இழுங்கள்). \"அனைத்தையும் காண்\" இல் உள்ள அம்புகளும் வேலை செய்யும்.';

  @override
  String get helpAddingQ1 => 'புத்தகத்தை எப்படிச் சேர்ப்பது?';

  @override
  String get helpAddingA1 =>
      '\"புத்தகம் சேர்\" தட்டி தலைப்பு, ஆசிரியர் அல்லது ISBN தட்டச்சு செய்து, முடிவைத் தட்டி, அலமாரியைத் தேர்ந்து \"சேர்\" தட்டுங்கள்.';

  @override
  String get helpAddingQ2 => 'என் புத்தகம் தேடலில் இல்லை.';

  @override
  String get helpAddingA2 =>
      '\"கிடைக்கவில்லையா? நீங்களே சேருங்கள்\" தட்டி தலைப்பைத் தட்டச்சு செய்யுங்கள். ஆசிரியரும் பக்கங்களும் விருப்பம்.';

  @override
  String get helpAddingQ3 => 'புத்தகத்தை மதிப்பிட அல்லது பிடித்ததாக்க எப்படி?';

  @override
  String get helpAddingA3 =>
      'புத்தகத்தைத் திறந்து நட்சத்திரங்களை (அரை நட்சத்திரத்துக்கு இடது பாதி) அல்லது இதயத்தைத் தட்டுங்கள்.';

  @override
  String get helpFocusQ1 => 'கவன டைமர் எப்படி வேலை செய்கிறது?';

  @override
  String get helpFocusA1 =>
      '\"படிக்கிறேன்\" இலிருந்து புத்தகம், தொடக்கப் பக்கம், செடி ஆகியவற்றைத் தேர்ந்து \"தொடங்கு\" தட்டுங்கள். நீங்கள் படிக்கும்போது செடி வளரும்.';

  @override
  String get helpFocusQ2 => 'முன்னதாக நிறுத்தினால்?';

  @override
  String get helpFocusA2 =>
      'எந்தப் பாதிப்பும் இல்லை. செடி அடைந்த அளவிலேயே தோட்டத்துக்குச் செல்லும், உங்கள் பக்கமும் சேமிக்கப்படும்.';

  @override
  String get helpFocusQ3 => 'நான் வெளியேறினாலும் டைமர் ஓடுமா?';

  @override
  String get helpFocusA3 =>
      'ஆம், பக்கத்தை மூடினாலும் கூட. மேலே உள்ள \"கவனம் நடக்கிறது\" பொத்தான் உங்களைத் திரும்பக் கொண்டுவரும்.';

  @override
  String get helpProfileQ1 => '4 பிடித்த புத்தகங்களை எப்படித் தேர்வுசெய்வது?';

  @override
  String get helpProfileA1 =>
      'சுயவிவரத்தில் காலி இடம் அல்லது \"திருத்து\" தட்டி, புத்தகங்களைத் தேர்ந்து இழுத்து வரிசைப்படுத்துங்கள்.';

  @override
  String get helpProfileQ2 => '\"சமீபத்தில் படித்தவை\" என்றால் என்ன?';

  @override
  String get helpProfileA2 =>
      'நீங்கள் கடைசியாக \"படித்தவை\" க்கு நகர்த்திய 4 புத்தகங்கள், உங்கள் நட்சத்திரங்களுடன்.';

  @override
  String get helpFriendsQ1 => 'நண்பரை எப்படிக் கண்டுபிடிப்பது?';

  @override
  String get helpFriendsA1 =>
      '\"நண்பர்களைத் தேடு\" இல் அவர்களின் @பயனர்பெயரை (அல்லது முதல் எழுத்துகளை) தட்டச்சு செய்து \"பின்தொடர்\" தட்டுங்கள்.';

  @override
  String get helpFriendsQ2 => 'ஊட்டத்தில் என்ன காட்டப்படும்?';

  @override
  String get helpFriendsA2 =>
      'நீங்கள் பின்தொடர்பவர்கள் புத்தகத்தைத் தொடங்கும்போது அல்லது முடிக்கும்போது, மதிப்பிடும்போது அல்லது பிடித்ததாக்கும்போது, அல்லது 5 நிமிடம் அல்லது அதற்கு மேல் படிக்கும்போது.';

  @override
  String get helpFriendsQ3 => 'விருந்தினராக நண்பர்களை ஏன் பயன்படுத்த முடியாது?';

  @override
  String get helpFriendsA3 =>
      'நண்பர்கள் உங்களைக் கண்டுபிடிக்க உண்மையான சுயவிவரம் தேவை. கணக்கை உருவாக்குங்கள், புத்தகங்கள் உங்களுடன் வரும்.';

  @override
  String get helpSettingsQ1 => 'உரையை பெரிதாக்க முடியுமா?';

  @override
  String get helpSettingsA1 =>
      'ஆம். அமைப்புகளில் \"உரை அளவு\" ஸ்லைடரை நகர்த்துங்கள். மாதிரி வாக்கியம் புதிய அளவை உடனே காட்டும்.';

  @override
  String get helpSettingsQ2 => 'மொழியை எப்படி மாற்றுவது?';

  @override
  String get helpSettingsA2 =>
      'அமைப்புகளில் அல்லது உள்நுழைவுப் பக்கத்தில் கொடியைத் தட்டி உங்கள் மொழியைத் தேர்வுசெய்யுங்கள்.';

  @override
  String get helpAccountQ1 => 'விருந்தினராக என் புத்தகங்களுக்கு என்ன ஆகும்?';

  @override
  String get helpAccountA1 =>
      'அவை ஆன்லைனில் சேமிக்கப்படும், ஆனால் இந்த உலாவியின் விருந்தினர் கணக்கில் மட்டும். பாதுகாப்பாக வைக்க கணக்கை உருவாக்குங்கள்.';

  @override
  String get helpAccountQ2 => 'எப்படி வெளியேறுவது?';

  @override
  String get helpAccountA2 =>
      'மேல் வலதுபுறத்தில் உங்கள் அவதாரைத் தட்டி, பிறகு \"வெளியேறு\".';

  @override
  String get onboardingSkip => 'தவிர்';

  @override
  String get onboardingStart => 'தொடங்குவோம்';

  @override
  String onboardingStep(int current, int total) {
    return '$total இல் படி $current';
  }

  @override
  String get onboarding1Title => 'உங்கள் புத்தகங்கள், அலமாரிகளில்';

  @override
  String get onboarding1Body =>
      'சில தட்டல்களில் புத்தகம் சேர்த்து, \"படிக்கிறேன்\", \"படிக்க வேண்டும்\" அல்லது \"படித்தவை\" அலமாரியில் பாருங்கள்.';

  @override
  String get onboarding2Title => 'படிக்கும்போது செடிகளை வளருங்கள்';

  @override
  String get onboarding2Body =>
      'கவன டைமரைத் தொடங்கி, பூ, புதர் அல்லது மரத்தைத் தேர்ந்து அது வளர்வதைப் பாருங்கள். ஒவ்வொரு செடியும் உங்கள் தோட்டத்துக்குச் செல்லும்.';

  @override
  String get onboarding3Title => 'நண்பர்களைப் பின்தொடருங்கள்';

  @override
  String get onboarding3Body =>
      'நண்பர்கள் தொடங்குவது, முடிப்பது, விரும்புவது என்ன என்று பாருங்கள், உங்கள் வாசிப்பையும் பகிருங்கள்.';

  @override
  String tourProgress(int current, int total) {
    return '$total இல் $current';
  }

  @override
  String get tourBack => 'பின்';

  @override
  String get tourDone => 'முடிந்தது';

  @override
  String get tourAddTitle => 'புத்தகம் சேர்';

  @override
  String get tourAddBody =>
      'இங்கே தொடங்குங்கள்: தலைப்பு, ஆசிரியர் அல்லது ISBN மூலம் தேடி புத்தகத்தை அலமாரியில் வையுங்கள்.';

  @override
  String get tourShelvesTitle => 'உங்கள் அலமாரிகள்';

  @override
  String get tourShelvesBody =>
      'படிக்கிறேன், படிக்க வேண்டும், படித்தது. புத்தகத்தைத் தட்டி திறக்க, மதிப்பிட அல்லது நகர்த்தலாம்.';

  @override
  String get tourHelpTitle => 'ஒவ்வொரு திரையிலும் உதவி';

  @override
  String get tourHelpBody => 'சந்தேகமா? ? பொத்தான் இந்தத் திரையை விளக்கும்.';

  @override
  String get tourAccountTitle => 'உங்கள் கணக்கு';

  @override
  String get tourAccountBody =>
      'உங்கள் படத்தைத் தட்டி கணக்கைப் பார்க்க, உருவாக்க அல்லது வெளியேறலாம்.';

  @override
  String get tourFocusTitle => 'படியுங்கள், செடி வளருங்கள்';

  @override
  String get tourFocusBody =>
      'ஒரு புத்தகமும் செடியும் தேர்ந்து தொடங்கு என்பதைத் தட்டுங்கள். நீங்கள் படிக்கும்போது செடி வளரும்.';

  @override
  String get tourGardenTitle => 'உங்கள் தோட்டம்';

  @override
  String get tourGardenBody =>
      'ஒவ்வொரு வாசிப்பும் இங்கே ஒரு செடியை விட்டுச் செல்லும், இந்த வார நிமிடங்களுடன்.';

  @override
  String get tourFriendsTitle => 'நண்பர்கள்';

  @override
  String get tourFriendsBody =>
      '@பயனர்பெயர் மூலம் நண்பர்களைத் தேடி பின்தொடர்ந்து அவர்கள் என்ன படிக்கிறார்கள் எனப் பாருங்கள்.';

  @override
  String get tourFriendsGuestBody =>
      'நண்பர்களுக்கு கணக்கு தேவை. இங்கே உருவாக்குங்கள், உங்கள் புத்தகங்கள் உடன் வரும்.';

  @override
  String get tourProfileTitle => 'உங்கள் சுயவிவரம்';

  @override
  String get tourProfileBody =>
      'உங்களுக்குப் பிடித்த 4 புத்தகங்களைத் தேர்ந்து சமீபத்தில் படித்தவற்றைப் பாருங்கள்.';

  @override
  String get tourSettingsTitle => 'உங்கள் விருப்பப்படி';

  @override
  String get tourSettingsBody =>
      'தீம், நிறங்கள், எழுத்துரு, எழுத்து அளவை மாற்றுங்கள்.';

  @override
  String get tourReplayTitle => 'மீண்டும் பார்';

  @override
  String get tourReplayBody =>
      'இந்தச் சுற்றுலாவை எப்போது வேண்டுமானாலும் இங்கிருந்து மீண்டும் பார்க்கலாம். இனிய வாசிப்பு!';
}
