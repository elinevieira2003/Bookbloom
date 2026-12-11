// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTagline => 'صفحہ بہ صفحہ اپنے مطالعے کو بڑھائیے۔';

  @override
  String get navShelves => 'شیلف';

  @override
  String get navFocus => 'توجہ';

  @override
  String get navFriends => 'دوست';

  @override
  String get navProfile => 'پروفائل';

  @override
  String get navSettings => 'ترتیبات';

  @override
  String get helpTooltip => 'مدد';

  @override
  String get accountTooltip => 'اکاؤنٹ';

  @override
  String get helpTitle => 'مدد';

  @override
  String get accountGuest => 'مہمان';

  @override
  String get accountGuestInfo =>
      'مہمان: آپ کا ڈیٹا صرف اس ڈیوائس کے اکاؤنٹ میں محفوظ ہے۔ اسے محفوظ رکھنے کے لیے اکاؤنٹ بنائیں۔';

  @override
  String get close => 'بند کریں';

  @override
  String get settingsAppearance => 'ظاہری شکل';

  @override
  String get settingsThemeMode => 'تھیم';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'ہلکی';

  @override
  String get themeDark => 'گہری';

  @override
  String get settingsColorTheme => 'ایپ کے رنگ';

  @override
  String get colorBrown => 'بھورا';

  @override
  String get colorWine => 'وائن';

  @override
  String get colorPetrol => 'پیٹرول نیلا';

  @override
  String get colorRust => 'زنگ';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get backTooltip => 'واپس';

  @override
  String get loginModeSignIn => 'سائن ان';

  @override
  String get loginModeCreate => 'اکاؤنٹ بنائیں';

  @override
  String get loginEmail => 'ای میل';

  @override
  String get loginPassword => 'پاس ورڈ';

  @override
  String get loginConfirmPassword => 'پاس ورڈ کی تصدیق کریں';

  @override
  String get loginShowPassword => 'پاس ورڈ دکھائیں';

  @override
  String get loginHidePassword => 'پاس ورڈ چھپائیں';

  @override
  String get loginForgotPassword => 'پاس ورڈ بھول گئے؟';

  @override
  String get loginGoogle => 'Google کے ساتھ جاری رکھیں';

  @override
  String get loginGuest => 'اکاؤنٹ کے بغیر جاری رکھیں';

  @override
  String get loginOr => 'یا';

  @override
  String loginMadeBy(String members) {
    return 'بنانے والے: $members';
  }

  @override
  String get loginBackToApp => 'ایپ پر واپس جائیں';

  @override
  String get loginUpgradeHint =>
      'اپنی کتابیں محفوظ رکھنے کے لیے اکاؤنٹ بنائیں۔ مہمان کے طور پر شامل کی گئی ہر چیز آپ کے ساتھ رہے گی۔';

  @override
  String get loginDemoMode =>
      'ڈیمو موڈ: Firebase ابھی منسلک نہیں، اس لیے اکاؤنٹ صرف صفحہ دوبارہ لوڈ ہونے تک رہتے ہیں۔';

  @override
  String get loginSignInInstead => 'اس کے بجائے سائن ان کریں';

  @override
  String get validationEmail => 'درست ای میل لکھیں، جیسے name@example.com۔';

  @override
  String get validationPasswordEmpty => 'اپنا پاس ورڈ لکھیں۔';

  @override
  String get validationPasswordShort => 'کم از کم 6 حروف استعمال کریں۔';

  @override
  String get validationPasswordMismatch => 'پاس ورڈ آپس میں نہیں ملتے۔';

  @override
  String get errInvalidEmail =>
      'یہ ای میل درست نہیں لگتا۔ ٹائپنگ کی غلطی دیکھیں۔';

  @override
  String get errWrongCredentials => 'ای میل یا پاس ورڈ غلط ہے۔';

  @override
  String get errEmailInUse => 'اس ای میل سے پہلے ہی ایک اکاؤنٹ موجود ہے۔';

  @override
  String get errWeakPassword => 'مضبوط پاس ورڈ چنیں (کم از کم 6 حروف)۔';

  @override
  String get errNetwork => 'انٹرنیٹ نہیں ہے۔ کنکشن دیکھ کر دوبارہ کوشش کریں۔';

  @override
  String get errTooManyRequests =>
      'بہت زیادہ کوششیں۔ ایک منٹ رک کر دوبارہ کوشش کریں۔';

  @override
  String get errUserDisabled => 'یہ اکاؤنٹ بند کر دیا گیا ہے۔';

  @override
  String get errPopupBlocked =>
      'براؤزر نے Google کی ونڈو روک دی۔ پاپ اپ کی اجازت دے کر دوبارہ کوشش کریں۔';

  @override
  String get errProviderDisabled => 'سائن ان کا یہ طریقہ ابھی دستیاب نہیں۔';

  @override
  String get errUnknown => 'کچھ گڑبڑ ہو گئی۔ دوبارہ کوشش کریں۔';

  @override
  String get resetTitle => 'پاس ورڈ ری سیٹ کریں';

  @override
  String get resetBody =>
      'نیا پاس ورڈ چننے کے لیے ہم آپ کو ای میل پر ایک لنک بھیجیں گے۔';

  @override
  String get resetSend => 'لنک بھیجیں';

  @override
  String resetSent(String email) {
    return 'اپنا ان باکس دیکھیں: ہم نے $email پر لنک بھیج دیا ہے۔';
  }

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get welcomeSignedIn => 'خوش آمدید! آپ سائن ان ہو گئے۔';

  @override
  String get guestLinkedMessage =>
      'اکاؤنٹ بن گیا۔ آپ کی مہمان کتابیں اس میں محفوظ ہیں۔';

  @override
  String get guestNotMergedMessage =>
      'آپ اپنے موجودہ اکاؤنٹ میں ہیں۔ مہمان کے طور پر شامل کی گئی کتابیں اس میں منتقل نہیں ہوئیں۔';

  @override
  String get usernameTitle => 'اپنا @یوزرنیم چنیں';

  @override
  String get usernameBody =>
      'دوست آپ کو اسی سے ڈھونڈیں گے۔ 3 سے 20 چھوٹے انگریزی حروف، ہندسے یا _ استعمال کریں۔';

  @override
  String get usernameLabel => 'یوزرنیم';

  @override
  String get usernameChecking => 'جانچ ہو رہی ہے…';

  @override
  String get usernameAvailable => 'دستیاب ہے!';

  @override
  String get usernameTaken => 'پہلے سے لیا ہوا ہے۔ کوئی اور آزمائیں۔';

  @override
  String get usernameInvalid =>
      '3 سے 20 چھوٹے انگریزی حروف، ہندسے یا _ استعمال کریں۔';

  @override
  String get usernameCheckFailed => 'ابھی جانچ نہیں ہو سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get usernameContinue => 'جاری رکھیں';

  @override
  String get accountSignInOrCreate => 'اکاؤنٹ بنائیں / سائن ان';

  @override
  String get accountLogOut => 'لاگ آؤٹ';

  @override
  String get logoutGuestTitle => 'مہمان اکاؤنٹ سے لاگ آؤٹ کریں؟';

  @override
  String get logoutGuestBody =>
      'لاگ آؤٹ کے بعد مہمان کتابیں واپس نہیں مل سکتیں۔ انہیں رکھنے کے لیے پہلے اکاؤنٹ بنائیں۔';

  @override
  String get logoutGuestConfirm => 'لاگ آؤٹ کریں اور ڈیٹا کھو دیں';

  @override
  String get languagePickerTitle => 'اپنی زبان چنیں';

  @override
  String get languageSearch => 'زبان تلاش کریں';

  @override
  String get languageNoResults => 'کوئی زبان نہیں ملی۔';

  @override
  String get languageButtonTooltip => 'زبان بدلیں';

  @override
  String get loadingLabel => 'لوڈ ہو رہا ہے…';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get loadError =>
      'ابھی یہ لوڈ نہیں ہو سکا۔ کنکشن دیکھ کر دوبارہ کوشش کریں۔';

  @override
  String get shelfWant => 'پڑھنی ہے';

  @override
  String get shelfReading => 'پڑھ رہے ہیں';

  @override
  String get shelfRead => 'پڑھ لی';

  @override
  String get unknownAuthor => 'نامعلوم مصنف';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title، مصنف $author، $status، $percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کتابیں',
      one: '1 کتاب',
      zero: 'کوئی کتاب نہیں',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'سب دیکھیں';

  @override
  String get emptyReading =>
      'آپ کا شیلف خالی ہے — جو کتاب ابھی پڑھ رہے ہیں اسے شامل کریں۔';

  @override
  String get emptyWant =>
      'بعد کے لیے ابھی کوئی کتاب نہیں۔ کوئی ایسی کتاب شامل کریں جو آپ پڑھنا چاہتے ہیں۔';

  @override
  String get emptyRead =>
      'مکمل کی ہوئی کتابیں یہاں آرام کریں گی۔ آپ کر سکتے ہیں!';

  @override
  String get emptyShelfGeneric => 'یہ شیلف ابھی خالی ہے۔';

  @override
  String get addBook => 'کتاب شامل کریں';

  @override
  String get favorite => 'پسندیدہ میں شامل کریں';

  @override
  String get unfavorite => 'پسندیدہ سے ہٹائیں';

  @override
  String get ratingLabel => 'آپ کی ریٹنگ';

  @override
  String get notRated => 'ابھی ریٹنگ نہیں دی';

  @override
  String ratingValue(String value) {
    return '5 میں سے $value ستارے';
  }

  @override
  String get searchHint => 'عنوان، مصنف یا ISBN';

  @override
  String get clearSearch => 'تلاش صاف کریں';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'سب';

  @override
  String get addManually => 'نہیں ملی؟ خود شامل کریں';

  @override
  String get searchIntro =>
      'اپنی کتاب ڈھونڈنے کے لیے عنوان، مصنف یا ISBN لکھیں۔';

  @override
  String get searchError =>
      'ابھی تلاش نہیں ہو سکی۔ کنکشن دیکھ کر دوبارہ کوشش کریں۔';

  @override
  String searchNoResults(String query) {
    return '\"$query\" کے لیے کوئی کتاب نہیں ملی۔';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحات',
      one: '1 صفحہ',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '\"$title\" آپ کے $shelf شیلف پر ہے۔';
  }

  @override
  String get undo => 'واپس کریں';

  @override
  String get saveError => 'محفوظ نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get addToShelfTitle => 'شیلف میں شامل کریں';

  @override
  String get addOptional => 'اختیاری: ریٹنگ دیں یا پسندیدہ بنائیں';

  @override
  String get addManuallyTitle => 'کتاب خود شامل کریں';

  @override
  String get fieldTitle => 'عنوان';

  @override
  String get validationTitle => 'براہ کرم عنوان لکھیں۔';

  @override
  String get fieldAuthorOptional => 'مصنف (اختیاری)';

  @override
  String get fieldPagesOptional => 'صفحات کی تعداد (اختیاری)';

  @override
  String get next => 'آگے';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get bookDetailsTitle => 'کتاب';

  @override
  String get bookNotFound => 'یہ کتاب نہیں ملی۔ شاید اسے ہٹا دیا گیا ہے۔';

  @override
  String get backToShelves => 'میرے شیلف پر واپس';

  @override
  String movedToShelf(String shelf) {
    return '$shelf میں منتقل کی گئی۔';
  }

  @override
  String get removedFavorite => 'پسندیدہ سے ہٹا دی گئی۔';

  @override
  String deletedBook(String title) {
    return '\"$title\" ہٹا دی گئی۔';
  }

  @override
  String get shelfLabel => 'شیلف';

  @override
  String get removeRating => 'ریٹنگ ہٹائیں';

  @override
  String get deleteBook => 'یہ کتاب ہٹائیں';

  @override
  String get progressLabel => 'پیش رفت';

  @override
  String pageOnly(int page) {
    return 'صفحہ $page';
  }

  @override
  String pageOf(int page, int total) {
    return '$total میں سے صفحہ $page';
  }

  @override
  String get editPage => 'ترمیم';

  @override
  String get startFocus => 'توجہ کا سیشن شروع کریں';

  @override
  String get sessionsTitle => 'مطالعے کے سیشن';

  @override
  String get sessionsEmpty => 'اس کتاب کے لیے ابھی کوئی توجہ سیشن نہیں۔';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منٹ',
      one: '1 منٹ',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحات پڑھے',
      one: '1 صفحہ پڑھا',
      zero: 'کوئی صفحہ نہیں',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'آپ کس صفحے پر ہیں؟';

  @override
  String get pageNumber => 'صفحہ';

  @override
  String get validationPage => 'براہ کرم صفحہ نمبر لکھیں۔';

  @override
  String validationPageMax(int max) {
    return 'اس کتاب میں $max صفحات ہیں۔';
  }

  @override
  String get helpAdding => 'کتابیں شامل کرنا';

  @override
  String get focusTimerTab => 'ٹائمر';

  @override
  String get focusGardenTab => 'میرا باغ';

  @override
  String get focusWhatReading => 'آپ کیا پڑھ رہے ہیں؟';

  @override
  String get focusNoReading =>
      '\"پڑھ رہے ہیں\" شیلف ابھی خالی ہے۔ کوئی کتاب چنیں جو آپ پڑھنا چاہتے ہیں، ہم اسے وہاں رکھ دیں گے۔';

  @override
  String get focusNoBooks =>
      'پہلے ایک کتاب شامل کریں، پھر پڑھتے ہوئے پودا اگانے واپس آئیں۔';

  @override
  String get focusStartReading => 'پڑھنا شروع کریں';

  @override
  String get focusStartPage => 'شروع کا صفحہ';

  @override
  String get focusChoosePlant => 'اپنا پودا چنیں';

  @override
  String get plantFlower => 'پھول';

  @override
  String get plantBush => 'جھاڑی';

  @override
  String get plantTree => 'درخت';

  @override
  String get focusStart => 'شروع کریں';

  @override
  String get focusPause => 'روکیں';

  @override
  String get focusResume => 'دوبارہ شروع کریں';

  @override
  String get focusFinish => 'ختم کریں';

  @override
  String get focusPaused => 'رکا ہوا';

  @override
  String get focusFullyGrown => 'پوری طرح اگ گیا! جتنا چاہیں پڑھتے رہیں۔';

  @override
  String get focusFinishTitle => 'آپ کس صفحے پر رکے؟';

  @override
  String get focusPlanted => 'آپ کے باغ میں لگا دیا!';

  @override
  String get focusMarkReadTitle => 'آپ آخری صفحے تک پہنچ گئے!';

  @override
  String get focusMarkRead => 'پڑھ لی کے طور پر نشان لگائیں';

  @override
  String get focusNotNow => 'ابھی نہیں';

  @override
  String get focusRunningPill => 'توجہ جاری ہے';

  @override
  String get focusRunningTooltip => 'توجہ ٹائمر پر واپس جائیں';

  @override
  String get gardenEmpty =>
      'آپ کا باغ انتظار کر رہا ہے۔ پہلی کونپل لگانے کے لیے ایک توجہ سیشن مکمل کریں۔';

  @override
  String get gardenThisWeek => 'اس ہفتے';

  @override
  String get gardenGrown => 'پوری طرح اگے';

  @override
  String get plantComplete => 'پوری طرح اگا';

  @override
  String get plantPartial => 'ابھی بڑھ رہا ہے: فخر کے لائق ایک ننھی کونپل';

  @override
  String plantGrowTime(int minutes) {
    return 'اگنے میں $minutes منٹ';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'پوری طرح اگنے میں $count منٹ باقی',
      one: 'پوری طرح اگنے میں 1 منٹ باقی',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'براہ کرم صفحہ $min یا اس کے بعد کا لکھیں۔';
  }

  @override
  String focusMarkReadMessage(String title) {
    return '“$title” کو \"پڑھ لی\" شیلف میں رکھیں؟';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant، $percent% اگا';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'مطالعے کا وقت $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant، $date، $book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پودے',
      one: '1 پودا',
      zero: 'ابھی کوئی پودا نہیں',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'اس سال پڑھیں';

  @override
  String get profileTotalRead => 'پڑھی گئی کتابیں';

  @override
  String get profileHoursFocused => 'توجہ کے گھنٹے';

  @override
  String get profileFavorites => 'پسندیدہ کتابیں';

  @override
  String get profileEdit => 'ترمیم';

  @override
  String get profileAddFavorite => 'پسندیدہ کتاب شامل کریں';

  @override
  String get profileEmptySlot => 'خالی جگہ';

  @override
  String get profileRecentlyRead => 'حال ہی میں پڑھیں';

  @override
  String get profileNoRecent => 'ابھی کوئی کتاب مکمل نہیں ہوئی۔';

  @override
  String get profileNoFavoritesOther => 'ابھی کوئی پسندیدہ نہیں چنی۔';

  @override
  String get profileGuestCard =>
      'عوامی پروفائل پانے، دوستوں کو فالو کرنے اور پسندیدہ کتابیں دکھانے کے لیے اکاؤنٹ بنائیں۔ آپ کی کتابیں ساتھ رہیں گی۔';

  @override
  String get createAccountButton => 'اکاؤنٹ بنائیں';

  @override
  String get favoritesEditorTitle => 'آپ کی 4 پسندیدہ کتابیں';

  @override
  String get favoritesEditorHint =>
      'ترتیب بدلنے کے لیے گھسیٹیں یا تیر استعمال کریں۔';

  @override
  String get favoritesPickTitle => 'پسندیدہ چنیں';

  @override
  String get favoritesSearchHint => 'اپنی کتابیں تلاش کریں';

  @override
  String get favoritesNoBooks =>
      'پہلے اپنے شیلف پر کتابیں شامل کریں، پھر یہاں پسندیدہ چنیں۔';

  @override
  String get favoritesNoMatch => 'کوئی کتاب میل نہیں کھاتی۔';

  @override
  String get favoritesAdd => 'کتاب شامل کریں';

  @override
  String get favoritesSaved => 'پسندیدہ محفوظ ہو گئیں';

  @override
  String get moveUp => 'اوپر لے جائیں';

  @override
  String get moveDown => 'نیچے لے جائیں';

  @override
  String get removeFavorite => 'پسندیدہ سے ہٹائیں';

  @override
  String get follow => 'فالو کریں';

  @override
  String get followingButton => 'فالو کر رہے ہیں';

  @override
  String get friendsSearchHint => '@یوزرنیم یا نام سے دوست ڈھونڈیں';

  @override
  String get friendsNoResults =>
      'کوئی نہیں ملا۔ @یوزرنیم دیکھ کر دوبارہ کوشش کریں۔';

  @override
  String get friendsFollowingEmpty => 'آپ ابھی کسی کو فالو نہیں کرتے۔';

  @override
  String get friendsFeedTitle => 'آپ کے دوست کیا پڑھ رہے ہیں';

  @override
  String get friendsFeedEmpty =>
      'دوست کیا پڑھ رہے ہیں یہ دیکھنے کے لیے انہیں فالو کریں۔';

  @override
  String get friendsFeedQuiet =>
      'آپ کے دوستوں نے ابھی کچھ شیئر نہیں کیا۔ جلد دوبارہ آئیں!';

  @override
  String get friendsFind => 'دوست ڈھونڈیں';

  @override
  String get friendsGuestTitle => 'دوستوں کے لیے اکاؤنٹ ضروری ہے';

  @override
  String get friendsGuestBody =>
      'دوستوں کو فالو کرنے اور اپنا مطالعہ شیئر کرنے کے لیے عوامی پروفائل چاہیے۔ اکاؤنٹ بنائیں، آپ کی مہمان کتابیں ساتھ رہیں گی۔';

  @override
  String get friendsYou => 'آپ';

  @override
  String get timeJustNow => 'ابھی ابھی';

  @override
  String get timeYesterday => 'کل';

  @override
  String profileNotFound(String username) {
    return '@$username نہیں ملا۔';
  }

  @override
  String followedMessage(String name) {
    return 'آپ $name کو فالو کر رہے ہیں۔';
  }

  @override
  String unfollowedMessage(String name) {
    return 'آپ نے $name کو اَن فالو کیا۔';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'فالو کر رہے ہیں ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name نے $title پڑھنا شروع کی';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name نے $title مکمل کی';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name نے $title کو پسندیدہ بنایا';
  }

  @override
  String activityRated(String name, String title) {
    return '$name نے $title کو ریٹنگ دی';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name نے $title $minutes منٹ پڑھی';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count منٹ پہلے';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count گھنٹے پہلے';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن پہلے',
      one: '1 دن پہلے',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'پسندیدہ $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours گھنٹے';
  }

  @override
  String get shelfOrderSaved => 'نئی ترتیب محفوظ ہو گئی۔';

  @override
  String get moveLeft => 'بائیں لے جائیں';

  @override
  String get moveRight => 'دائیں لے جائیں';

  @override
  String get reorderHint =>
      'جگہ بدلنے کے لیے کتاب کو دیر تک دبا کر گھسیٹیں، یا تیر استعمال کریں۔';

  @override
  String get addConfirm => 'شامل کریں';

  @override
  String friendsFollowersCount(int count) {
    return 'فالوورز ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'ابھی کوئی آپ کو فالو نہیں کرتا۔ اپنا @یوزرنیم دوستوں سے شیئر کریں!';

  @override
  String get newFollowersTitle => 'نئے فالوورز';

  @override
  String get followBack => 'واپس فالو کریں';

  @override
  String get newFollowersSeen => 'ٹھیک ہے';

  @override
  String followedYouWhen(String when) {
    return 'آپ کو فالو کرنے لگے · $when';
  }

  @override
  String get settingsFont => 'فونٹ';

  @override
  String get fontDefault => 'طے شدہ';

  @override
  String get settingsTextSize => 'متن کا سائز';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample => 'بہترین کہانیاں صفحہ بہ صفحہ بڑھتی ہیں۔';

  @override
  String get settingsTextSmaller => 'چھوٹا متن';

  @override
  String get settingsTextLarger => 'بڑا متن';

  @override
  String get settingsResetAppearance => 'ظاہری شکل طے شدہ پر لوٹائیں';

  @override
  String get settingsResetDone => 'ظاہری شکل طے شدہ پر لوٹ آئی۔';

  @override
  String get settingsDefaultPlant => 'طے شدہ پودا';

  @override
  String get settingsDefaultPlantHint => 'ٹائمر کھولتے ہی پہلے سے چنا ہوتا ہے۔';

  @override
  String get settingsFinishAlert => 'آواز اور تھرتھراہٹ';

  @override
  String get settingsFinishAlertHint => 'پودا پوری طرح اگنے پر ایک نرم گھنٹی۔';

  @override
  String get settingsHelpAbout => 'مدد اور تعارف';

  @override
  String get settingsReplayTutorial => 'ٹیوٹوریل دوبارہ دیکھیں';

  @override
  String get settingsHelpHint => 'عام سوالوں کے مختصر جواب';

  @override
  String settingsAbout(String appName) {
    return '$appName کے بارے میں';
  }

  @override
  String aboutVersion(String version) {
    return 'ورژن $version';
  }

  @override
  String get aboutDescription =>
      'مطالعے کا ایک آرام دہ ساتھی: کتابوں کے لیے شیلف، پڑھتے ہوئے بڑھتا باغ، اور ساتھ بانٹنے کے لیے دوست۔';

  @override
  String get aboutCourse => 'موبائل ڈیولپمنٹ کورس کے لیے بنایا گیا۔';

  @override
  String get aboutMembers => 'گروپ کے اراکین';

  @override
  String get helpIntro =>
      'عام سوالوں کے مختصر جواب۔ کھولنے کے لیے کسی موضوع کو ٹیپ کریں۔';

  @override
  String get helpFocusGarden => 'توجہ اور باغ';

  @override
  String get helpStillStuck => 'خوش آمدید ٹور دوبارہ دیکھنا چاہیں گے؟';

  @override
  String get helpShelvesQ1 => 'تین شیلف کیا ہیں؟';

  @override
  String get helpShelvesA1 =>
      '\"پڑھ رہے ہیں\" میں ابھی کی کتابیں ہیں، \"پڑھنی ہے\" آپ کی خواہشوں کی فہرست ہے، اور \"پڑھ لی\" میں مکمل کی گئی سب کتابیں ہیں۔';

  @override
  String get helpShelvesQ2 => 'کتاب کو دوسرے شیلف پر کیسے لے جاؤں؟';

  @override
  String get helpShelvesA2 =>
      'کتاب کو ٹیپ کریں، پھر اوپر \"پڑھنی ہے\"، \"پڑھ رہے ہیں\" یا \"پڑھ لی\" چنیں۔ آپ فوراً واپس کر سکتے ہیں۔';

  @override
  String get helpShelvesQ3 => 'کیا میں کتابوں کی ترتیب بدل سکتا ہوں؟';

  @override
  String get helpShelvesA3 =>
      'ہاں۔ کتاب کو دیر تک دبا کر گھسیٹیں (یا ماؤس سے گھسیٹیں)۔ \"سب دیکھیں\" کے تیر بھی کام کرتے ہیں۔';

  @override
  String get helpAddingQ1 => 'کتاب کیسے شامل کروں؟';

  @override
  String get helpAddingA1 =>
      '\"کتاب شامل کریں\" ٹیپ کریں، عنوان، مصنف یا ISBN لکھیں، نتیجے کو ٹیپ کریں، شیلف چنیں اور \"شامل کریں\" ٹیپ کریں۔';

  @override
  String get helpAddingQ2 => 'میری کتاب تلاش میں نہیں آ رہی۔';

  @override
  String get helpAddingA2 =>
      '\"نہیں ملی؟ خود شامل کریں\" ٹیپ کریں اور عنوان لکھیں۔ مصنف اور صفحات اختیاری ہیں۔';

  @override
  String get helpAddingQ3 => 'کتاب کو ریٹنگ یا پسندیدہ کیسے بناؤں؟';

  @override
  String get helpAddingA3 =>
      'کتاب کھولیں اور ستاروں (آدھے ستارے کے لیے بایاں آدھا) یا دل کو ٹیپ کریں۔';

  @override
  String get helpFocusQ1 => 'توجہ ٹائمر کیسے کام کرتا ہے؟';

  @override
  String get helpFocusA1 =>
      '\"پڑھ رہے ہیں\" سے کتاب، شروع کا صفحہ اور پودا چنیں، پھر \"شروع کریں\" ٹیپ کریں۔ آپ پڑھتے ہیں تو پودا بڑھتا ہے۔';

  @override
  String get helpFocusQ2 => 'اگر میں جلدی رک جاؤں؟';

  @override
  String get helpFocusA2 =>
      'کچھ برا نہیں ہوگا۔ آپ کا پودا جتنا اگا اسی سائز میں باغ میں جائے گا، اور آپ کا صفحہ محفوظ ہوگا۔';

  @override
  String get helpFocusQ3 => 'کیا جانے کے بعد بھی ٹائمر چلتا رہتا ہے؟';

  @override
  String get helpFocusA3 =>
      'ہاں، صفحہ بند کرنے پر بھی۔ اوپر کا \"توجہ جاری ہے\" بٹن آپ کو واپس لاتا ہے۔';

  @override
  String get helpProfileQ1 => 'اپنی 4 پسندیدہ کتابیں کیسے چنوں؟';

  @override
  String get helpProfileA1 =>
      'پروفائل میں خالی جگہ یا \"ترمیم\" ٹیپ کریں، کتابیں چنیں اور گھسیٹ کر ترتیب دیں۔';

  @override
  String get helpProfileQ2 => '\"حال ہی میں پڑھیں\" کیا ہے؟';

  @override
  String get helpProfileA2 =>
      'آخری 4 کتابیں جو آپ نے \"پڑھ لی\" میں رکھیں، آپ کے ستاروں کے ساتھ۔';

  @override
  String get helpFriendsQ1 => 'دوست کیسے ڈھونڈوں؟';

  @override
  String get helpFriendsA1 =>
      '\"دوست ڈھونڈیں\" میں ان کا @یوزرنیم (یا شروع کے حروف) لکھیں اور \"فالو کریں\" ٹیپ کریں۔';

  @override
  String get helpFriendsQ2 => 'فیڈ میں کیا دکھتا ہے؟';

  @override
  String get helpFriendsA2 =>
      'جب آپ کے فالو کیے لوگ کتاب شروع یا مکمل کریں، اسے ریٹنگ دیں یا پسندیدہ بنائیں، یا 5 منٹ یا زیادہ پڑھیں۔';

  @override
  String get helpFriendsQ3 => 'مہمان کے طور پر دوست کیوں استعمال نہیں کر سکتا؟';

  @override
  String get helpFriendsA3 =>
      'دوستوں کو آپ کو ڈھونڈنے کے لیے اصلی پروفائل چاہیے۔ اکاؤنٹ بنائیں، آپ کی کتابیں ساتھ رہیں گی۔';

  @override
  String get helpSettingsQ1 => 'کیا متن بڑا کر سکتے ہیں؟';

  @override
  String get helpSettingsA1 =>
      'ہاں۔ ترتیبات میں \"متن کا سائز\" سلائیڈر کھسکائیں۔ مثال کا جملہ فوراً نیا سائز دکھاتا ہے۔';

  @override
  String get helpSettingsQ2 => 'زبان کیسے بدلوں؟';

  @override
  String get helpSettingsA2 =>
      'ترتیبات یا سائن ان صفحے پر جھنڈے کو ٹیپ کریں اور اپنی زبان چنیں۔';

  @override
  String get helpAccountQ1 => 'مہمان کے طور پر میری کتابوں کا کیا ہوگا؟';

  @override
  String get helpAccountA1 =>
      'وہ آن لائن محفوظ ہوتی ہیں، مگر صرف اس براؤزر کے مہمان اکاؤنٹ میں۔ محفوظ رکھنے کے لیے اکاؤنٹ بنائیں۔';

  @override
  String get helpAccountQ2 => 'لاگ آؤٹ کیسے کروں؟';

  @override
  String get helpAccountA2 =>
      'اوپر کونے میں اپنے اوتار کو ٹیپ کریں، پھر \"لاگ آؤٹ\"۔';

  @override
  String get onboardingSkip => 'چھوڑیں';

  @override
  String get onboardingStart => 'شروع کریں';

  @override
  String onboardingStep(int current, int total) {
    return '$total میں سے مرحلہ $current';
  }

  @override
  String get onboarding1Title => 'آپ کی کتابیں، شیلف پر';

  @override
  String get onboarding1Body =>
      'چند ٹیپ میں کتاب شامل کریں اور اسے \"پڑھ رہے ہیں\"، \"پڑھنی ہے\" یا \"پڑھ لی\" شیلف پر کھڑا دیکھیں۔';

  @override
  String get onboarding2Title => 'پڑھتے ہوئے پودے اگائیں';

  @override
  String get onboarding2Body =>
      'توجہ ٹائمر شروع کریں، پھول، جھاڑی یا درخت چنیں اور اسے بڑھتا دیکھیں۔ ہر پودا آپ کے باغ میں جاتا ہے۔';

  @override
  String get onboarding3Title => 'اپنے دوستوں کو فالو کریں';

  @override
  String get onboarding3Body =>
      'دیکھیں کہ دوست کیا شروع کرتے، مکمل کرتے اور پسند کرتے ہیں، اور اپنا مطالعہ شیئر کریں۔';

  @override
  String tourProgress(int current, int total) {
    return '$current از $total';
  }

  @override
  String get tourBack => 'واپس';

  @override
  String get tourDone => 'مکمل';

  @override
  String get tourAddTitle => 'کتاب شامل کریں';

  @override
  String get tourAddBody =>
      'یہاں سے شروع کریں: عنوان، مصنف یا ISBN سے تلاش کریں اور کتاب کو شیلف پر رکھیں۔';

  @override
  String get tourShelvesTitle => 'آپ کے شیلف';

  @override
  String get tourShelvesBody =>
      'پڑھ رہے ہیں، پڑھنا چاہتے ہیں اور پڑھ لی۔ کتاب پر ٹیپ کر کے کھولیں، ریٹنگ دیں یا منتقل کریں۔';

  @override
  String get tourHelpTitle => 'ہر اسکرین پر مدد';

  @override
  String get tourHelpBody => 'الجھن ہے؟ ? بٹن موجودہ اسکرین سمجھاتا ہے۔';

  @override
  String get tourAccountTitle => 'آپ کا اکاؤنٹ';

  @override
  String get tourAccountBody =>
      'اپنی تصویر پر ٹیپ کر کے اکاؤنٹ دیکھیں، نیا بنائیں یا لاگ آؤٹ کریں۔';

  @override
  String get tourFocusTitle => 'پڑھیں اور پودا اگائیں';

  @override
  String get tourFocusBody =>
      'کتاب اور پودا چنیں، پھر شروع کریں پر ٹیپ کریں۔ پڑھتے ہوئے پودا بڑھتا ہے۔';

  @override
  String get tourGardenTitle => 'آپ کا باغ';

  @override
  String get tourGardenBody =>
      'ہر بار پڑھنے پر یہاں ایک پودا آتا ہے، ساتھ ہی اس ہفتے کے منٹ بھی۔';

  @override
  String get tourFriendsTitle => 'دوست';

  @override
  String get tourFriendsBody =>
      '@یوزرنیم سے دوست تلاش کریں، فالو کریں اور دیکھیں وہ کیا پڑھ رہے ہیں۔';

  @override
  String get tourFriendsGuestBody =>
      'دوستوں کے لیے اکاؤنٹ ضروری ہے۔ یہاں بنائیں، آپ کی کتابیں ساتھ رہیں گی۔';

  @override
  String get tourProfileTitle => 'آپ کی پروفائل';

  @override
  String get tourProfileBody =>
      'اپنی 4 پسندیدہ کتابیں چنیں اور حال ہی میں پڑھی کتابیں دیکھیں۔';

  @override
  String get tourSettingsTitle => 'اپنی مرضی سے';

  @override
  String get tourSettingsBody => 'تھیم، رنگ، فونٹ اور متن کا سائز بدلیں۔';

  @override
  String get tourReplayTitle => 'دوبارہ دیکھیں';

  @override
  String get tourReplayBody =>
      'یہ ٹور آپ کبھی بھی یہاں سے دوبارہ دیکھ سکتے ہیں۔ خوش مطالعہ!';
}
