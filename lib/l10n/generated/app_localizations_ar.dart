// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTagline => 'نمِّ قراءتك صفحةً بعد صفحة.';

  @override
  String get navShelves => 'الرفوف';

  @override
  String get navFocus => 'التركيز';

  @override
  String get navFriends => 'الأصدقاء';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get helpTooltip => 'مساعدة';

  @override
  String get accountTooltip => 'الحساب';

  @override
  String get helpTitle => 'مساعدة';

  @override
  String get accountGuest => 'ضيف';

  @override
  String get accountGuestInfo =>
      'ضيف: بياناتك محفوظة في حساب هذا الجهاز فقط. أنشئ حسابًا لتبقى بأمان.';

  @override
  String get close => 'إغلاق';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsThemeMode => 'السمة';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get settingsColorTheme => 'ألوان التطبيق';

  @override
  String get colorBrown => 'بني';

  @override
  String get colorWine => 'نبيذي';

  @override
  String get colorPetrol => 'أزرق بترولي';

  @override
  String get colorRust => 'صدئي';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get backTooltip => 'رجوع';

  @override
  String get loginModeSignIn => 'تسجيل الدخول';

  @override
  String get loginModeCreate => 'إنشاء حساب';

  @override
  String get loginEmail => 'البريد الإلكتروني';

  @override
  String get loginPassword => 'كلمة المرور';

  @override
  String get loginConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get loginShowPassword => 'إظهار كلمة المرور';

  @override
  String get loginHidePassword => 'إخفاء كلمة المرور';

  @override
  String get loginForgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get loginGoogle => 'المتابعة باستخدام Google';

  @override
  String get loginGuest => 'المتابعة بدون حساب';

  @override
  String get loginOr => 'أو';

  @override
  String loginMadeBy(String members) {
    return 'من إعداد: $members';
  }

  @override
  String get loginBackToApp => 'العودة إلى التطبيق';

  @override
  String get loginUpgradeHint =>
      'أنشئ حسابًا لتحفظ كتبك بأمان. كل ما أضفته كضيف سيبقى معك.';

  @override
  String get loginDemoMode =>
      'الوضع التجريبي: Firebase غير متصل بعد، لذا تبقى الحسابات فقط حتى إعادة تحميل الصفحة.';

  @override
  String get loginSignInInstead => 'سجّل الدخول بدلًا من ذلك';

  @override
  String get validationEmail =>
      'أدخل بريدًا إلكترونيًا صحيحًا، مثل name@example.com.';

  @override
  String get validationPasswordEmpty => 'أدخل كلمة المرور.';

  @override
  String get validationPasswordShort => 'استخدم 6 أحرف على الأقل.';

  @override
  String get validationPasswordMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get errInvalidEmail =>
      'يبدو أن هذا البريد غير صحيح. تحقّق من الأخطاء الإملائية.';

  @override
  String get errWrongCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get errEmailInUse => 'يوجد حساب بهذا البريد الإلكتروني بالفعل.';

  @override
  String get errWeakPassword => 'اختر كلمة مرور أقوى (6 أحرف على الأقل).';

  @override
  String get errNetwork => 'لا يوجد اتصال بالإنترنت. تحقّق منه وحاول مجددًا.';

  @override
  String get errTooManyRequests =>
      'محاولات كثيرة جدًا. انتظر دقيقة وحاول مجددًا.';

  @override
  String get errUserDisabled => 'تم إيقاف هذا الحساب.';

  @override
  String get errPopupBlocked =>
      'حظر المتصفح نافذة Google. اسمح بالنوافذ المنبثقة وحاول مجددًا.';

  @override
  String get errProviderDisabled => 'طريقة تسجيل الدخول هذه غير متاحة الآن.';

  @override
  String get errUnknown => 'حدث خطأ ما. حاول مجددًا.';

  @override
  String get resetTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get resetBody => 'سنرسل لك رابطًا عبر البريد لاختيار كلمة مرور جديدة.';

  @override
  String get resetSend => 'إرسال الرابط';

  @override
  String resetSent(String email) {
    return 'تفقّد بريدك: أرسلنا رابطًا إلى $email.';
  }

  @override
  String get cancel => 'إلغاء';

  @override
  String get welcomeSignedIn => 'أهلًا بك! لقد سجّلت الدخول.';

  @override
  String get guestLinkedMessage =>
      'تم إنشاء الحساب. كتبك كضيف محفوظة فيه بأمان.';

  @override
  String get guestNotMergedMessage =>
      'أنت الآن في حسابك الحالي. لم يتم نقل الكتب التي أضفتها كضيف إليه.';

  @override
  String get usernameTitle => 'اختر @اسم المستخدم';

  @override
  String get usernameBody =>
      'به سيجدك أصدقاؤك. استخدم من 3 إلى 20 حرفًا إنجليزيًا صغيرًا أو أرقامًا أو _.';

  @override
  String get usernameLabel => 'اسم المستخدم';

  @override
  String get usernameChecking => 'جارٍ التحقق…';

  @override
  String get usernameAvailable => 'متاح!';

  @override
  String get usernameTaken => 'مستخدم بالفعل. جرّب اسمًا آخر.';

  @override
  String get usernameInvalid =>
      'استخدم من 3 إلى 20 حرفًا إنجليزيًا صغيرًا أو أرقامًا أو _.';

  @override
  String get usernameCheckFailed => 'تعذّر التحقق الآن. حاول مجددًا.';

  @override
  String get usernameContinue => 'متابعة';

  @override
  String get accountSignInOrCreate => 'إنشاء حساب / تسجيل الدخول';

  @override
  String get accountLogOut => 'تسجيل الخروج';

  @override
  String get logoutGuestTitle => 'تسجيل الخروج من حساب الضيف؟';

  @override
  String get logoutGuestBody =>
      'لا يمكن استعادة كتب الضيف بعد تسجيل الخروج. أنشئ حسابًا أولًا للاحتفاظ بها.';

  @override
  String get logoutGuestConfirm => 'تسجيل الخروج وفقدان البيانات';

  @override
  String get languagePickerTitle => 'اختر لغتك';

  @override
  String get languageSearch => 'ابحث عن لغة';

  @override
  String get languageNoResults => 'لم يتم العثور على لغة.';

  @override
  String get languageButtonTooltip => 'تغيير اللغة';

  @override
  String get loadingLabel => 'جارٍ التحميل…';

  @override
  String get retry => 'حاول مجددًا';

  @override
  String get loadError => 'تعذّر تحميل هذا الآن. تحقّق من اتصالك وحاول مجددًا.';

  @override
  String get shelfWant => 'أريد قراءته';

  @override
  String get shelfReading => 'أقرأه الآن';

  @override
  String get shelfRead => 'قرأته';

  @override
  String get unknownAuthor => 'مؤلف غير معروف';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title للمؤلف $author، $status، $percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كتاب',
      many: '$count كتابًا',
      few: '$count كتب',
      two: 'كتابان',
      one: 'كتاب واحد',
      zero: 'لا توجد كتب',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get emptyReading => 'رفّك فارغ — أضف الكتاب الذي تقرؤه الآن.';

  @override
  String get emptyWant =>
      'لا كتب محفوظة لوقت لاحق بعد. أضف كتابًا تودّ قراءته.';

  @override
  String get emptyRead => 'الكتب التي تنهيها سترتاح هنا. أنت قادر على ذلك!';

  @override
  String get emptyShelfGeneric => 'هذا الرف فارغ حاليًا.';

  @override
  String get addBook => 'إضافة كتاب';

  @override
  String get favorite => 'إضافة إلى المفضلة';

  @override
  String get unfavorite => 'إزالة من المفضلة';

  @override
  String get ratingLabel => 'تقييمك';

  @override
  String get notRated => 'لم يُقيَّم بعد';

  @override
  String ratingValue(String value) {
    return '$value من 5 نجوم';
  }

  @override
  String get searchHint => 'العنوان أو المؤلف أو ISBN';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'الكل';

  @override
  String get addManually => 'لم تجده؟ أضفه يدويًا';

  @override
  String get searchIntro =>
      'اكتب عنوانًا أو مؤلفًا أو رقم ISBN للعثور على كتابك.';

  @override
  String get searchError => 'تعذّر البحث الآن. تحقّق من اتصالك وحاول مجددًا.';

  @override
  String searchNoResults(String query) {
    return 'لا توجد كتب لـ «$query».';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفحة',
      many: '$count صفحة',
      few: '$count صفحات',
      two: 'صفحتان',
      one: 'صفحة واحدة',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '«$title» الآن على رف $shelf.';
  }

  @override
  String get undo => 'تراجع';

  @override
  String get saveError => 'تعذّر الحفظ. حاول مجددًا.';

  @override
  String get addToShelfTitle => 'أضف إلى الرف';

  @override
  String get addOptional => 'اختياري: قيّمه أو أضفه إلى المفضلة';

  @override
  String get addManuallyTitle => 'إضافة كتاب يدويًا';

  @override
  String get fieldTitle => 'العنوان';

  @override
  String get validationTitle => 'أدخل العنوان من فضلك.';

  @override
  String get fieldAuthorOptional => 'المؤلف (اختياري)';

  @override
  String get fieldPagesOptional => 'عدد الصفحات (اختياري)';

  @override
  String get next => 'التالي';

  @override
  String get save => 'حفظ';

  @override
  String get bookDetailsTitle => 'الكتاب';

  @override
  String get bookNotFound => 'تعذّر العثور على هذا الكتاب. ربما تمت إزالته.';

  @override
  String get backToShelves => 'العودة إلى رفوفي';

  @override
  String movedToShelf(String shelf) {
    return 'نُقل إلى $shelf.';
  }

  @override
  String get removedFavorite => 'أُزيل من المفضلة.';

  @override
  String deletedBook(String title) {
    return 'تمت إزالة «$title».';
  }

  @override
  String get shelfLabel => 'الرف';

  @override
  String get removeRating => 'إزالة التقييم';

  @override
  String get deleteBook => 'إزالة هذا الكتاب';

  @override
  String get progressLabel => 'التقدّم';

  @override
  String pageOnly(int page) {
    return 'الصفحة $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'الصفحة $page من $total';
  }

  @override
  String get editPage => 'تعديل';

  @override
  String get startFocus => 'ابدأ جلسة تركيز';

  @override
  String get sessionsTitle => 'جلسات القراءة';

  @override
  String get sessionsEmpty => 'لا توجد جلسات تركيز لهذا الكتاب بعد.';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قُرئت $count صفحة',
      many: 'قُرئت $count صفحة',
      few: 'قُرئت $count صفحات',
      two: 'قُرئت صفحتان',
      one: 'قُرئت صفحة واحدة',
      zero: 'لا صفحات',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'في أي صفحة أنت؟';

  @override
  String get pageNumber => 'الصفحة';

  @override
  String get validationPage => 'أدخل رقم الصفحة من فضلك.';

  @override
  String validationPageMax(int max) {
    return 'هذا الكتاب فيه $max صفحة.';
  }

  @override
  String get helpAdding => 'إضافة الكتب';

  @override
  String get focusTimerTab => 'المؤقّت';

  @override
  String get focusGardenTab => 'حديقتي';

  @override
  String get focusWhatReading => 'ماذا تقرأ؟';

  @override
  String get focusNoReading =>
      'رف «أقرأه الآن» فارغ بعد. اختر كتابًا تريد قراءته وسننقله إلى هناك.';

  @override
  String get focusNoBooks =>
      'أضف كتابًا أولًا، ثم عُد لتزرع نبتة أثناء القراءة.';

  @override
  String get focusStartReading => 'ابدأ القراءة';

  @override
  String get focusStartPage => 'صفحة البداية';

  @override
  String get focusChoosePlant => 'اختر نبتتك';

  @override
  String get plantFlower => 'زهرة';

  @override
  String get plantBush => 'شجيرة';

  @override
  String get plantTree => 'شجرة';

  @override
  String get focusStart => 'ابدأ';

  @override
  String get focusPause => 'إيقاف مؤقت';

  @override
  String get focusResume => 'استئناف';

  @override
  String get focusFinish => 'إنهاء';

  @override
  String get focusPaused => 'متوقف مؤقتًا';

  @override
  String get focusFullyGrown => 'اكتمل نموّها! تابع القراءة كما تشاء.';

  @override
  String get focusFinishTitle => 'عند أي صفحة توقفت؟';

  @override
  String get focusPlanted => 'زُرعت في حديقتك!';

  @override
  String get focusMarkReadTitle => 'وصلت إلى الصفحة الأخيرة!';

  @override
  String get focusMarkRead => 'وضع علامة «قرأته»';

  @override
  String get focusNotNow => 'ليس الآن';

  @override
  String get focusRunningPill => 'التركيز جارٍ';

  @override
  String get focusRunningTooltip => 'العودة إلى مؤقّت التركيز';

  @override
  String get gardenEmpty => 'حديقتك بانتظارك. أنهِ جلسة تركيز لتزرع أول برعم.';

  @override
  String get gardenThisWeek => 'هذا الأسبوع';

  @override
  String get gardenGrown => 'مكتملة النمو';

  @override
  String get plantComplete => 'مكتملة النمو';

  @override
  String get plantPartial => 'ما زالت تنمو: برعم صغير تفخر به';

  @override
  String plantGrowTime(int minutes) {
    return '$minutes دقيقة للنمو';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count دقيقة لاكتمال النمو',
      many: 'بقيت $count دقيقة لاكتمال النمو',
      few: 'بقيت $count دقائق لاكتمال النمو',
      two: 'بقيت دقيقتان لاكتمال النمو',
      one: 'بقيت دقيقة واحدة لاكتمال النمو',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'أدخل الصفحة $min أو ما بعدها.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return 'نقل «$title» إلى رف «قرأته»؟';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant، نمت بنسبة $percent%';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'وقت القراءة $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant من $date، $book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نبتة',
      many: '$count نبتة',
      few: '$count نباتات',
      two: 'نبتتان',
      one: 'نبتة واحدة',
      zero: 'لا نباتات بعد',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'قُرئت هذا العام';

  @override
  String get profileTotalRead => 'الكتب المقروءة';

  @override
  String get profileHoursFocused => 'ساعات التركيز';

  @override
  String get profileFavorites => 'الكتب المفضلة';

  @override
  String get profileEdit => 'تعديل';

  @override
  String get profileAddFavorite => 'إضافة كتاب مفضل';

  @override
  String get profileEmptySlot => 'مكان فارغ';

  @override
  String get profileRecentlyRead => 'قُرئت مؤخرًا';

  @override
  String get profileNoRecent => 'لا كتب منتهية بعد.';

  @override
  String get profileNoFavoritesOther => 'لم يتم اختيار مفضلات بعد.';

  @override
  String get profileGuestCard =>
      'أنشئ حسابًا لتحصل على ملف عام وتتابع أصدقاءك وتعرض كتبك المفضلة. كتبك ستبقى معك.';

  @override
  String get createAccountButton => 'إنشاء حساب';

  @override
  String get favoritesEditorTitle => 'كتبك الأربعة المفضلة';

  @override
  String get favoritesEditorHint => 'اسحب أو استخدم الأسهم لتغيير الترتيب.';

  @override
  String get favoritesPickTitle => 'اختر كتابًا مفضلًا';

  @override
  String get favoritesSearchHint => 'ابحث في كتبك';

  @override
  String get favoritesNoBooks =>
      'أضف كتبًا إلى رفوفك أولًا، ثم اختر مفضلاتك هنا.';

  @override
  String get favoritesNoMatch => 'لا يوجد كتاب مطابق.';

  @override
  String get favoritesAdd => 'إضافة كتاب';

  @override
  String get favoritesSaved => 'تم حفظ المفضلات';

  @override
  String get moveUp => 'نقل لأعلى';

  @override
  String get moveDown => 'نقل لأسفل';

  @override
  String get removeFavorite => 'إزالة من المفضلة';

  @override
  String get follow => 'متابعة';

  @override
  String get followingButton => 'تتابعه';

  @override
  String get friendsSearchHint => 'ابحث عن أصدقاء بـ @اسم المستخدم أو الاسم';

  @override
  String get friendsNoResults =>
      'لم يتم العثور على أحد. تحقّق من @اسم المستخدم وحاول مجددًا.';

  @override
  String get friendsFollowingEmpty => 'لا تتابع أحدًا بعد.';

  @override
  String get friendsFeedTitle => 'ماذا يقرأ أصدقاؤك';

  @override
  String get friendsFeedEmpty => 'تابع أصدقاءك لترى ماذا يقرؤون.';

  @override
  String get friendsFeedQuiet => 'لم يشارك أصدقاؤك شيئًا بعد. عُد قريبًا!';

  @override
  String get friendsFind => 'ابحث عن أصدقاء';

  @override
  String get friendsGuestTitle => 'الأصدقاء يتطلبون حسابًا';

  @override
  String get friendsGuestBody =>
      'لمتابعة الأصدقاء ومشاركة ما تقرؤه تحتاج إلى ملف عام. أنشئ حسابًا وستبقى كتبك كضيف معك.';

  @override
  String get friendsYou => 'أنت';

  @override
  String get timeJustNow => 'الآن';

  @override
  String get timeYesterday => 'أمس';

  @override
  String profileNotFound(String username) {
    return 'تعذّر العثور على @$username.';
  }

  @override
  String followedMessage(String name) {
    return 'أنت تتابع $name الآن.';
  }

  @override
  String unfollowedMessage(String name) {
    return 'ألغيت متابعة $name.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'تتابعهم ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return 'بدأ $name قراءة $title';
  }

  @override
  String activityFinished(String name, String title) {
    return 'أنهى $name $title';
  }

  @override
  String activityFavorited(String name, String title) {
    return 'أضاف $name $title إلى المفضلة';
  }

  @override
  String activityRated(String name, String title) {
    return 'قيّم $name $title';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return 'قرأ $name $title لمدة $minutes دقيقة';
  }

  @override
  String timeMinutesAgo(int count) {
    return 'قبل $count دقيقة';
  }

  @override
  String timeHoursAgo(int count) {
    return 'قبل $count ساعة';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count يوم',
      many: 'قبل $count يومًا',
      few: 'قبل $count أيام',
      two: 'قبل يومين',
      one: 'قبل يوم',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'المفضل $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours س';
  }

  @override
  String get shelfOrderSaved => 'تم حفظ الترتيب الجديد.';

  @override
  String get moveLeft => 'نقل لليسار';

  @override
  String get moveRight => 'نقل لليمين';

  @override
  String get reorderHint =>
      'اضغط مطولًا على كتاب واسحبه لتغيير مكانه، أو استخدم الأسهم.';

  @override
  String get addConfirm => 'إضافة';

  @override
  String friendsFollowersCount(int count) {
    return 'المتابِعون ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'لا أحد يتابعك بعد. شارك @اسم المستخدم مع أصدقائك!';

  @override
  String get newFollowersTitle => 'متابِعون جدد';

  @override
  String get followBack => 'تابِعه أيضًا';

  @override
  String get newFollowersSeen => 'حسنًا';

  @override
  String followedYouWhen(String when) {
    return 'بدأ متابعتك · $when';
  }

  @override
  String get settingsFont => 'الخط';

  @override
  String get fontDefault => 'الافتراضي';

  @override
  String get settingsTextSize => 'حجم النص';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample => 'أجمل الحكايات تنمو صفحةً بعد صفحة.';

  @override
  String get settingsTextSmaller => 'نص أصغر';

  @override
  String get settingsTextLarger => 'نص أكبر';

  @override
  String get settingsResetAppearance => 'استعادة المظهر الافتراضي';

  @override
  String get settingsResetDone => 'عاد المظهر إلى الوضع الافتراضي.';

  @override
  String get settingsDefaultPlant => 'النبتة الافتراضية';

  @override
  String get settingsDefaultPlantHint => 'تكون مختارة عند فتح المؤقّت.';

  @override
  String get settingsFinishAlert => 'الصوت والاهتزاز';

  @override
  String get settingsFinishAlertHint => 'رنّة لطيفة عندما يكتمل نمو نبتتك.';

  @override
  String get settingsHelpAbout => 'المساعدة وحول التطبيق';

  @override
  String get settingsReplayTutorial => 'إعادة عرض الشرح';

  @override
  String get settingsHelpHint => 'إجابات قصيرة عن الأسئلة الشائعة';

  @override
  String settingsAbout(String appName) {
    return 'حول $appName';
  }

  @override
  String aboutVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get aboutDescription =>
      'متتبّع قراءة دافئ: رفوف لكتبك، وحديقة تنمو بينما تقرأ، وأصدقاء تشاركهم ذلك.';

  @override
  String get aboutCourse => 'صُنع لمقرر تطوير تطبيقات الهاتف.';

  @override
  String get aboutMembers => 'أعضاء المجموعة';

  @override
  String get helpIntro =>
      'إجابات قصيرة عن الأسئلة الشائعة. اضغط على موضوع لفتحه.';

  @override
  String get helpFocusGarden => 'التركيز والحديقة';

  @override
  String get helpStillStuck => 'هل تريد مشاهدة جولة الترحيب مجددًا؟';

  @override
  String get helpShelvesQ1 => 'ما الرفوف الثلاثة؟';

  @override
  String get helpShelvesA1 =>
      '«أقرأه الآن» لما تقرؤه حاليًا، و«أريد قراءته» قائمة أمنياتك، و«قرأته» لكل ما أنهيته.';

  @override
  String get helpShelvesQ2 => 'كيف أنقل كتابًا إلى رف آخر؟';

  @override
  String get helpShelvesA2 =>
      'اضغط على الكتاب، ثم اختر «أريد قراءته» أو «أقرأه الآن» أو «قرأته» في الأعلى. يمكنك التراجع فورًا.';

  @override
  String get helpShelvesQ3 => 'هل يمكنني تغيير ترتيب كتبي؟';

  @override
  String get helpShelvesA3 =>
      'نعم. اضغط مطولًا على كتاب واسحبه (أو اسحبه بالفأرة). الأسهم في «عرض الكل» تعمل أيضًا.';

  @override
  String get helpAddingQ1 => 'كيف أضيف كتابًا؟';

  @override
  String get helpAddingA1 =>
      'اضغط «إضافة كتاب»، واكتب العنوان أو المؤلف أو ISBN، ثم اضغط النتيجة، واختر رفًا، واضغط «إضافة».';

  @override
  String get helpAddingQ2 => 'كتابي غير موجود في البحث.';

  @override
  String get helpAddingA2 =>
      'اضغط «لم تجده؟ أضفه يدويًا» واكتب العنوان. المؤلف وعدد الصفحات اختياريان.';

  @override
  String get helpAddingQ3 => 'كيف أقيّم كتابًا أو أضيفه إلى المفضلة؟';

  @override
  String get helpAddingA3 =>
      'افتح الكتاب واضغط على النجوم (النصف الأيسر لنصف نجمة) أو على القلب.';

  @override
  String get helpFocusQ1 => 'كيف يعمل مؤقّت التركيز؟';

  @override
  String get helpFocusA1 =>
      'اختر كتابًا من «أقرأه الآن» وصفحة البداية ونبتة، ثم اضغط «ابدأ». تنمو النبتة بينما تقرأ.';

  @override
  String get helpFocusQ2 => 'ماذا لو توقفت مبكرًا؟';

  @override
  String get helpFocusA2 =>
      'لا شيء سيئ. تذهب نبتتك إلى الحديقة بالحجم الذي بلغته، وتُحفظ صفحتك.';

  @override
  String get helpFocusQ3 => 'هل يستمر المؤقّت إذا غادرت؟';

  @override
  String get helpFocusA3 =>
      'نعم، حتى لو أغلقت الصفحة. زر «التركيز جارٍ» في الأعلى يعيدك.';

  @override
  String get helpProfileQ1 => 'كيف أختار كتبي الأربعة المفضلة؟';

  @override
  String get helpProfileA1 =>
      'في ملفك اضغط على مكان فارغ أو «تعديل»، واختر الكتب واسحبها لترتيبها.';

  @override
  String get helpProfileQ2 => 'ما «قُرئت مؤخرًا»؟';

  @override
  String get helpProfileA2 => 'آخر 4 كتب نقلتها إلى «قرأته»، مع نجومك.';

  @override
  String get helpFriendsQ1 => 'كيف أجد صديقًا؟';

  @override
  String get helpFriendsA1 =>
      'اكتب @اسم المستخدم الخاص به (أو أول حروفه) في «ابحث عن أصدقاء» واضغط «متابعة».';

  @override
  String get helpFriendsQ2 => 'ماذا يظهر في الموجز؟';

  @override
  String get helpFriendsA2 =>
      'عندما يبدأ من تتابعهم كتابًا أو ينهونه، أو يقيّمونه أو يضيفونه إلى المفضلة، أو يقرؤون 5 دقائق أو أكثر.';

  @override
  String get helpFriendsQ3 => 'لماذا لا أستطيع استخدام الأصدقاء كضيف؟';

  @override
  String get helpFriendsA3 =>
      'يحتاج الأصدقاء إلى ملف حقيقي ليجدوك. أنشئ حسابًا وستبقى كتبك معك.';

  @override
  String get helpSettingsQ1 => 'هل يمكنني تكبير النص؟';

  @override
  String get helpSettingsA1 =>
      'نعم. في الإعدادات حرّك شريط «حجم النص». تعرض الجملة النموذجية الحجم الجديد فورًا.';

  @override
  String get helpSettingsQ2 => 'كيف أغيّر اللغة؟';

  @override
  String get helpSettingsA2 =>
      'اضغط على العلم في الإعدادات أو في صفحة تسجيل الدخول واختر لغتك.';

  @override
  String get helpAccountQ1 => 'ماذا يحدث لكتبي كضيف؟';

  @override
  String get helpAccountA1 =>
      'تُحفظ على الإنترنت، لكن فقط في حساب الضيف على هذا المتصفح. أنشئ حسابًا لتبقى بأمان.';

  @override
  String get helpAccountQ2 => 'كيف أسجّل الخروج؟';

  @override
  String get helpAccountA2 =>
      'اضغط على صورتك في أعلى الشاشة، ثم «تسجيل الخروج».';

  @override
  String get onboardingSkip => 'تخطٍّ';

  @override
  String get onboardingStart => 'لنبدأ';

  @override
  String onboardingStep(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get onboarding1Title => 'كتبك على الرفوف';

  @override
  String get onboarding1Body =>
      'أضف كتابًا ببضع لمسات وشاهده على رف «أقرأه الآن» أو «أريد قراءته» أو «قرأته».';

  @override
  String get onboarding2Title => 'ازرع نباتات وأنت تقرأ';

  @override
  String get onboarding2Body =>
      'شغّل مؤقّت التركيز، واختر زهرة أو شجيرة أو شجرة، وشاهدها تنمو. كل نبتة تذهب إلى حديقتك.';

  @override
  String get onboarding3Title => 'تابع أصدقاءك';

  @override
  String get onboarding3Body =>
      'شاهد ما يبدأه أصدقاؤك وما ينهونه وما يحبّونه، وشارك قراءاتك.';

  @override
  String tourProgress(int current, int total) {
    return '$current من $total';
  }

  @override
  String get tourBack => 'رجوع';

  @override
  String get tourDone => 'تم';

  @override
  String get tourAddTitle => 'أضف كتابًا';

  @override
  String get tourAddBody =>
      'ابدأ من هنا: ابحث بالعنوان أو المؤلف أو ISBN وضع الكتاب على رف.';

  @override
  String get tourShelvesTitle => 'رفوفك';

  @override
  String get tourShelvesBody =>
      'أقرأ الآن، أريد قراءته، قرأته. اضغط على كتاب لفتحه أو تقييمه أو نقله.';

  @override
  String get tourHelpTitle => 'مساعدة في كل شاشة';

  @override
  String get tourHelpBody => 'محتار؟ زر ? يشرح الشاشة التي أنت فيها.';

  @override
  String get tourAccountTitle => 'حسابك';

  @override
  String get tourAccountBody =>
      'اضغط على صورتك لرؤية حسابك أو إنشاء حساب أو تسجيل الخروج.';

  @override
  String get tourFocusTitle => 'اقرأ وازرع نبتة';

  @override
  String get tourFocusBody =>
      'اختر كتابًا ونبتة ثم اضغط ابدأ. تنمو النبتة وأنت تقرأ.';

  @override
  String get tourGardenTitle => 'حديقتك';

  @override
  String get tourGardenBody =>
      'كل جلسة قراءة تترك هنا نبتة، مع دقائق قراءتك هذا الأسبوع.';

  @override
  String get tourFriendsTitle => 'الأصدقاء';

  @override
  String get tourFriendsBody =>
      'ابحث عن أصدقائك عبر @اسم المستخدم وتابعهم وشاهد ما يقرؤونه.';

  @override
  String get tourFriendsGuestBody =>
      'الأصدقاء يحتاجون إلى حساب. أنشئ حسابًا هنا وستبقى كتبك معك.';

  @override
  String get tourProfileTitle => 'ملفك الشخصي';

  @override
  String get tourProfileBody =>
      'اختر كتبك المفضلة الأربعة وشاهد ما قرأته مؤخرًا.';

  @override
  String get tourSettingsTitle => 'على ذوقك';

  @override
  String get tourSettingsBody => 'غيّر المظهر والألوان والخط وحجم النص.';

  @override
  String get tourReplayTitle => 'شاهد مجددًا';

  @override
  String get tourReplayBody =>
      'يمكنك إعادة هذه الجولة في أي وقت من هنا. قراءة ممتعة!';
}
