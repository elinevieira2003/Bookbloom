// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTagline => 'Okumanı sayfa sayfa büyüt.';

  @override
  String get navShelves => 'Raflar';

  @override
  String get navFocus => 'Odak';

  @override
  String get navFriends => 'Arkadaşlar';

  @override
  String get navProfile => 'Profil';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get helpTooltip => 'Yardım';

  @override
  String get accountTooltip => 'Hesap';

  @override
  String get helpTitle => 'Yardım';

  @override
  String get accountGuest => 'Misafir';

  @override
  String get accountGuestInfo =>
      'Misafir: verilerin yalnızca bu cihazın hesabında saklanıyor. Güvende tutmak için bir hesap oluştur.';

  @override
  String get close => 'Kapat';

  @override
  String get settingsAppearance => 'Görünüm';

  @override
  String get settingsThemeMode => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get settingsColorTheme => 'Uygulama renkleri';

  @override
  String get colorBrown => 'Kahverengi';

  @override
  String get colorWine => 'Şarap';

  @override
  String get colorPetrol => 'Petrol mavisi';

  @override
  String get colorRust => 'Pas';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get backTooltip => 'Geri';

  @override
  String get loginModeSignIn => 'Giriş yap';

  @override
  String get loginModeCreate => 'Hesap oluştur';

  @override
  String get loginEmail => 'E-posta';

  @override
  String get loginPassword => 'Şifre';

  @override
  String get loginConfirmPassword => 'Şifreyi onayla';

  @override
  String get loginShowPassword => 'Şifreyi göster';

  @override
  String get loginHidePassword => 'Şifreyi gizle';

  @override
  String get loginForgotPassword => 'Şifreni mi unuttun?';

  @override
  String get loginGoogle => 'Google ile devam et';

  @override
  String get loginGuest => 'Hesapsız devam et';

  @override
  String get loginOr => 'veya';

  @override
  String loginMadeBy(String members) {
    return 'Hazırlayanlar: $members';
  }

  @override
  String get loginBackToApp => 'Uygulamaya dön';

  @override
  String get loginUpgradeHint =>
      'Kitaplarını güvende tutmak için hesap oluştur. Misafirken eklediğin her şey seninle gelir.';

  @override
  String get loginDemoMode =>
      'Demo modu: Firebase henüz bağlı değil, bu yüzden hesaplar yalnızca sayfayı yenileyene kadar kalır.';

  @override
  String get loginSignInInstead => 'Bunun yerine giriş yap';

  @override
  String get validationEmail => 'ad@ornek.com gibi geçerli bir e-posta gir.';

  @override
  String get validationPasswordEmpty => 'Şifreni gir.';

  @override
  String get validationPasswordShort => 'En az 6 karakter kullan.';

  @override
  String get validationPasswordMismatch => 'Şifreler eşleşmiyor.';

  @override
  String get errInvalidEmail =>
      'Bu e-posta doğru görünmüyor. Yazım hatası var mı bak.';

  @override
  String get errWrongCredentials => 'E-posta veya şifre yanlış.';

  @override
  String get errEmailInUse => 'Bu e-postayla zaten bir hesap var.';

  @override
  String get errWeakPassword => 'Daha güçlü bir şifre seç (en az 6 karakter).';

  @override
  String get errNetwork => 'İnternet bağlantısı yok. Kontrol edip tekrar dene.';

  @override
  String get errTooManyRequests =>
      'Çok fazla deneme. Bir dakika bekleyip tekrar dene.';

  @override
  String get errUserDisabled => 'Bu hesap devre dışı bırakıldı.';

  @override
  String get errPopupBlocked =>
      'Tarayıcın Google penceresini engelledi. Açılır pencerelere izin verip tekrar dene.';

  @override
  String get errProviderDisabled => 'Bu giriş yolu şu anda kullanılamıyor.';

  @override
  String get errUnknown => 'Bir şeyler ters gitti. Lütfen tekrar dene.';

  @override
  String get resetTitle => 'Şifreni sıfırla';

  @override
  String get resetBody =>
      'Yeni şifre seçmen için sana e-postayla bir bağlantı göndereceğiz.';

  @override
  String get resetSend => 'Bağlantı gönder';

  @override
  String resetSent(String email) {
    return 'Gelen kutuna bak: $email adresine bir bağlantı gönderdik.';
  }

  @override
  String get cancel => 'İptal';

  @override
  String get welcomeSignedIn => 'Hoş geldin! Giriş yaptın.';

  @override
  String get guestLinkedMessage =>
      'Hesap oluşturuldu. Misafir kitapların içinde güvende.';

  @override
  String get guestNotMergedMessage =>
      'Mevcut hesabındasın. Misafirken eklenen kitaplar bu hesaba taşınmadı.';

  @override
  String get usernameTitle => '@kullanıcı adını seç';

  @override
  String get usernameBody =>
      'Arkadaşların seni böyle bulacak. 3–20 küçük harf, rakam veya _ kullan.';

  @override
  String get usernameLabel => 'Kullanıcı adı';

  @override
  String get usernameChecking => 'Kontrol ediliyor…';

  @override
  String get usernameAvailable => 'Uygun!';

  @override
  String get usernameTaken => 'Zaten alınmış. Başka bir tane dene.';

  @override
  String get usernameInvalid => '3–20 küçük harf, rakam veya _ kullan.';

  @override
  String get usernameCheckFailed => 'Şu an kontrol edemedik. Tekrar dene.';

  @override
  String get usernameContinue => 'Devam';

  @override
  String get accountSignInOrCreate => 'Hesap oluştur / Giriş yap';

  @override
  String get accountLogOut => 'Çıkış yap';

  @override
  String get logoutGuestTitle => 'Misafir hesabından çıkılsın mı?';

  @override
  String get logoutGuestBody =>
      'Çıkış yaptıktan sonra misafir kitapları geri getirilemez. Saklamak için önce bir hesap oluştur.';

  @override
  String get logoutGuestConfirm => 'Çık ve verileri kaybet';

  @override
  String get languagePickerTitle => 'Dilini seç';

  @override
  String get languageSearch => 'Dil ara';

  @override
  String get languageNoResults => 'Dil bulunamadı.';

  @override
  String get languageButtonTooltip => 'Dili değiştir';

  @override
  String get loadingLabel => 'Yükleniyor…';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get loadError =>
      'Bunu şu an yükleyemedik. Bağlantını kontrol edip tekrar dene.';

  @override
  String get shelfWant => 'Okumak istiyorum';

  @override
  String get shelfReading => 'Okuyorum';

  @override
  String get shelfRead => 'Okudum';

  @override
  String get unknownAuthor => 'Bilinmeyen yazar';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title, $author, $status, %$percent';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kitap',
      one: '1 kitap',
      zero: 'Kitap yok',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Tümünü gör';

  @override
  String get emptyReading => 'Rafın boş — şu an okuduğun kitabı ekle.';

  @override
  String get emptyWant =>
      'Henüz sonraya kaydedilmiş kitap yok. Okumayı çok istediğin birini ekle.';

  @override
  String get emptyRead =>
      'Bitirdiğin kitaplar burada dinlenecek. Başarabilirsin!';

  @override
  String get emptyShelfGeneric => 'Bu raf şimdilik boş.';

  @override
  String get addBook => 'Kitap ekle';

  @override
  String get favorite => 'Favorilere ekle';

  @override
  String get unfavorite => 'Favorilerden çıkar';

  @override
  String get ratingLabel => 'Puanın';

  @override
  String get notRated => 'Henüz puanlanmadı';

  @override
  String ratingValue(String value) {
    return '5 üzerinden $value yıldız';
  }

  @override
  String get searchHint => 'Başlık, yazar veya ISBN';

  @override
  String get clearSearch => 'Aramayı temizle';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'Tümü';

  @override
  String get addManually => 'Bulamadın mı? Elle ekle';

  @override
  String get searchIntro => 'Kitabını bulmak için başlık, yazar veya ISBN yaz.';

  @override
  String get searchError =>
      'Şu an arama yapamadık. Bağlantını kontrol edip tekrar dene.';

  @override
  String searchNoResults(String query) {
    return '\"$query\" için kitap bulunamadı.';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sayfa',
      one: '1 sayfa',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '\"$title\" artık $shelf rafında.';
  }

  @override
  String get undo => 'Geri al';

  @override
  String get saveError => 'Kaydedemedik. Lütfen tekrar dene.';

  @override
  String get addToShelfTitle => 'Rafa ekle';

  @override
  String get addOptional => 'İsteğe bağlı: puan ver veya favori yap';

  @override
  String get addManuallyTitle => 'Kitabı elle ekle';

  @override
  String get fieldTitle => 'Başlık';

  @override
  String get validationTitle => 'Lütfen başlığı gir.';

  @override
  String get fieldAuthorOptional => 'Yazar (isteğe bağlı)';

  @override
  String get fieldPagesOptional => 'Sayfa sayısı (isteğe bağlı)';

  @override
  String get next => 'İleri';

  @override
  String get save => 'Kaydet';

  @override
  String get bookDetailsTitle => 'Kitap';

  @override
  String get bookNotFound => 'Bu kitabı bulamadık. Kaldırılmış olabilir.';

  @override
  String get backToShelves => 'Raflarıma dön';

  @override
  String movedToShelf(String shelf) {
    return '$shelf rafına taşındı.';
  }

  @override
  String get removedFavorite => 'Favorilerden çıkarıldı.';

  @override
  String deletedBook(String title) {
    return '\"$title\" kaldırıldı.';
  }

  @override
  String get shelfLabel => 'Raf';

  @override
  String get removeRating => 'Puanı kaldır';

  @override
  String get deleteBook => 'Bu kitabı kaldır';

  @override
  String get progressLabel => 'İlerleme';

  @override
  String pageOnly(int page) {
    return 'Sayfa $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'Sayfa $page / $total';
  }

  @override
  String get editPage => 'Düzenle';

  @override
  String get startFocus => 'Odak oturumu başlat';

  @override
  String get sessionsTitle => 'Okuma oturumları';

  @override
  String get sessionsEmpty => 'Bu kitap için henüz odak oturumu yok.';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dk',
      one: '1 dk',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sayfa okundu',
      one: '1 sayfa okundu',
      zero: 'hiç sayfa yok',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'Hangi sayfadasın?';

  @override
  String get pageNumber => 'Sayfa';

  @override
  String get validationPage => 'Lütfen bir sayfa numarası gir.';

  @override
  String validationPageMax(int max) {
    return 'Bu kitap $max sayfa.';
  }

  @override
  String get helpAdding => 'Kitap ekleme';

  @override
  String get focusTimerTab => 'Zamanlayıcı';

  @override
  String get focusGardenTab => 'Bahçem';

  @override
  String get focusWhatReading => 'Ne okuyorsun?';

  @override
  String get focusNoReading =>
      'Okuyorum rafın henüz boş. Okumak istediğin bir kitap seç, onu oraya taşıyalım.';

  @override
  String get focusNoBooks =>
      'Önce bir kitap ekle, sonra okurken bitki yetiştirmek için geri gel.';

  @override
  String get focusStartReading => 'Okumaya başla';

  @override
  String get focusStartPage => 'Başlangıç sayfası';

  @override
  String get focusChoosePlant => 'Bitkini seç';

  @override
  String get plantFlower => 'Çiçek';

  @override
  String get plantBush => 'Çalı';

  @override
  String get plantTree => 'Ağaç';

  @override
  String get focusStart => 'Başlat';

  @override
  String get focusPause => 'Duraklat';

  @override
  String get focusResume => 'Devam et';

  @override
  String get focusFinish => 'Bitir';

  @override
  String get focusPaused => 'Duraklatıldı';

  @override
  String get focusFullyGrown =>
      'Tamamen büyüdü! İstediğin kadar okumaya devam et.';

  @override
  String get focusFinishTitle => 'Hangi sayfada kaldın?';

  @override
  String get focusPlanted => 'Bahçene dikildi!';

  @override
  String get focusMarkReadTitle => 'Son sayfaya ulaştın!';

  @override
  String get focusMarkRead => 'Okundu olarak işaretle';

  @override
  String get focusNotNow => 'Şimdi değil';

  @override
  String get focusRunningPill => 'Odak sürüyor';

  @override
  String get focusRunningTooltip => 'Odak zamanlayıcına dön';

  @override
  String get gardenEmpty =>
      'Bahçen seni bekliyor. İlk filizini dikmek için bir odak oturumu bitir.';

  @override
  String get gardenThisWeek => 'Bu hafta';

  @override
  String get gardenGrown => 'Büyüyenler';

  @override
  String get plantComplete => 'Tamamen büyüdü';

  @override
  String get plantPartial =>
      'Hâlâ büyüyor: gurur duyabileceğin küçük bir filiz';

  @override
  String plantGrowTime(int minutes) {
    return 'Büyümesi $minutes dk';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tamamen büyümesine $count dakika kaldı',
      one: 'Tamamen büyümesine 1 dakika kaldı',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'Lütfen $min. sayfa veya sonrasını gir.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return '“$title” Okudum rafına taşınsın mı?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, %$percent büyüdü';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'Okuma süresi $time';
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
      other: '$count bitki',
      one: '1 bitki',
      zero: 'Henüz bitki yok',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'Bu yıl okunan';

  @override
  String get profileTotalRead => 'Okunan kitap';

  @override
  String get profileHoursFocused => 'Odak saati';

  @override
  String get profileFavorites => 'Favori kitaplar';

  @override
  String get profileEdit => 'Düzenle';

  @override
  String get profileAddFavorite => 'Favori kitap ekle';

  @override
  String get profileEmptySlot => 'Boş yer';

  @override
  String get profileRecentlyRead => 'Son okunanlar';

  @override
  String get profileNoRecent => 'Henüz bitmiş kitap yok.';

  @override
  String get profileNoFavoritesOther => 'Henüz favori seçilmedi.';

  @override
  String get profileGuestCard =>
      'Herkese açık profil, arkadaş takibi ve favori kitaplarını göstermek için hesap oluştur. Kitapların seninle gelir.';

  @override
  String get createAccountButton => 'Hesap oluştur';

  @override
  String get favoritesEditorTitle => '4 favori kitabın';

  @override
  String get favoritesEditorHint =>
      'Sırayı değiştirmek için sürükle veya okları kullan.';

  @override
  String get favoritesPickTitle => 'Favori seç';

  @override
  String get favoritesSearchHint => 'Kitaplarında ara';

  @override
  String get favoritesNoBooks =>
      'Önce raflarına kitap ekle, sonra favorilerini burada seç.';

  @override
  String get favoritesNoMatch => 'Eşleşen kitap yok.';

  @override
  String get favoritesAdd => 'Kitap ekle';

  @override
  String get favoritesSaved => 'Favoriler kaydedildi';

  @override
  String get moveUp => 'Yukarı taşı';

  @override
  String get moveDown => 'Aşağı taşı';

  @override
  String get removeFavorite => 'Favorilerden çıkar';

  @override
  String get follow => 'Takip et';

  @override
  String get followingButton => 'Takip ediliyor';

  @override
  String get friendsSearchHint => '@kullanıcı adı veya isimle arkadaş bul';

  @override
  String get friendsNoResults =>
      'Kimse bulunamadı. @kullanıcı adını kontrol edip tekrar dene.';

  @override
  String get friendsFollowingEmpty => 'Henüz kimseyi takip etmiyorsun.';

  @override
  String get friendsFeedTitle => 'Arkadaşların ne okuyor';

  @override
  String get friendsFeedEmpty =>
      'Ne okuduklarını görmek için arkadaşlarını takip et.';

  @override
  String get friendsFeedQuiet =>
      'Arkadaşların henüz bir şey paylaşmadı. Yakında tekrar bak!';

  @override
  String get friendsFind => 'Arkadaş bul';

  @override
  String get friendsGuestTitle => 'Arkadaşlar için hesap gerekir';

  @override
  String get friendsGuestBody =>
      'Arkadaşlarını takip etmek ve okuduklarını paylaşmak için herkese açık bir profil gerekir. Hesap oluştur, misafir kitapların seninle gelir.';

  @override
  String get friendsYou => 'Sen';

  @override
  String get timeJustNow => 'az önce';

  @override
  String get timeYesterday => 'dün';

  @override
  String profileNotFound(String username) {
    return '@$username bulunamadı.';
  }

  @override
  String followedMessage(String name) {
    return 'Artık $name kullanıcısını takip ediyorsun.';
  }

  @override
  String unfollowedMessage(String name) {
    return '$name kullanıcısını takipten çıktın.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'Takip edilen ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name, $title okumaya başladı';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name, $title kitabını bitirdi';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name, $title kitabını favorilere ekledi';
  }

  @override
  String activityRated(String name, String title) {
    return '$name, $title kitabını puanladı';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name, $title kitabını $minutes dk okudu';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count dk önce';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count sa önce';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün önce',
      one: '1 gün önce',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'Favori $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours sa';
  }

  @override
  String get shelfOrderSaved => 'Yeni sıra kaydedildi.';

  @override
  String get moveLeft => 'Sola taşı';

  @override
  String get moveRight => 'Sağa taşı';

  @override
  String get reorderHint =>
      'Yerini değiştirmek için bir kitaba uzun bas ve sürükle ya da okları kullan.';

  @override
  String get addConfirm => 'Ekle';

  @override
  String friendsFollowersCount(int count) {
    return 'Takipçiler ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'Henüz seni takip eden yok. @kullanıcı adını arkadaşlarınla paylaş!';

  @override
  String get newFollowersTitle => 'Yeni takipçiler';

  @override
  String get followBack => 'Geri takip et';

  @override
  String get newFollowersSeen => 'Anladım';

  @override
  String followedYouWhen(String when) {
    return 'Seni takip etmeye başladı · $when';
  }

  @override
  String get settingsFont => 'Yazı tipi';

  @override
  String get fontDefault => 'Varsayılan';

  @override
  String get settingsTextSize => 'Metin boyutu';

  @override
  String settingsTextSizeValue(int percent) {
    return '%$percent';
  }

  @override
  String get settingsTextSample => 'En güzel hikâyeler sayfa sayfa büyür.';

  @override
  String get settingsTextSmaller => 'Daha küçük metin';

  @override
  String get settingsTextLarger => 'Daha büyük metin';

  @override
  String get settingsResetAppearance => 'Görünümü varsayılana döndür';

  @override
  String get settingsResetDone => 'Görünüm varsayılana döndü.';

  @override
  String get settingsDefaultPlant => 'Varsayılan bitki';

  @override
  String get settingsDefaultPlantHint =>
      'Zamanlayıcıyı açtığında zaten seçili.';

  @override
  String get settingsFinishAlert => 'Ses ve titreşim';

  @override
  String get settingsFinishAlertHint =>
      'Bitkin tamamen büyüdüğünde yumuşak bir ses.';

  @override
  String get settingsHelpAbout => 'Yardım ve hakkında';

  @override
  String get settingsReplayTutorial => 'Tanıtımı tekrar izle';

  @override
  String get settingsHelpHint => 'Sık sorulan sorulara kısa yanıtlar';

  @override
  String settingsAbout(String appName) {
    return '$appName hakkında';
  }

  @override
  String aboutVersion(String version) {
    return 'Sürüm $version';
  }

  @override
  String get aboutDescription =>
      'Sıcacık bir okuma takipçisi: kitapların için raflar, okurken büyüyen bir bahçe ve paylaşacak arkadaşlar.';

  @override
  String get aboutCourse => 'Mobil Geliştirme dersi için yapıldı.';

  @override
  String get aboutMembers => 'Grup üyeleri';

  @override
  String get helpIntro =>
      'Sık sorulan sorulara kısa yanıtlar. Açmak için bir konuya dokun.';

  @override
  String get helpFocusGarden => 'Odak ve bahçe';

  @override
  String get helpStillStuck => 'Karşılama turunu tekrar görmek ister misin?';

  @override
  String get helpShelvesQ1 => 'Üç raf nedir?';

  @override
  String get helpShelvesA1 =>
      'Okuyorum şu an elindekiler, Okumak istiyorum dilek listen, Okudum ise bitirdiğin her şey.';

  @override
  String get helpShelvesQ2 => 'Bir kitabı başka rafa nasıl taşırım?';

  @override
  String get helpShelvesA2 =>
      'Kitaba dokun, sonra üstten Okumak istiyorum, Okuyorum veya Okudum\'u seç. Hemen geri alabilirsin.';

  @override
  String get helpShelvesQ3 => 'Kitaplarımın sırasını değiştirebilir miyim?';

  @override
  String get helpShelvesA3 =>
      'Evet. Bir kitaba uzun bas ve sürükle (veya fareyle sürükle). \"Tümünü gör\"deki oklar da işe yarar.';

  @override
  String get helpAddingQ1 => 'Nasıl kitap eklerim?';

  @override
  String get helpAddingA1 =>
      '\"Kitap ekle\"ye dokun, başlık, yazar veya ISBN yaz, sonuca dokun, bir raf seç ve Ekle\'ye dokun.';

  @override
  String get helpAddingQ2 => 'Kitabım aramada çıkmıyor.';

  @override
  String get helpAddingA2 =>
      '\"Bulamadın mı? Elle ekle\"ye dokun ve başlığı yaz. Yazar ve sayfa isteğe bağlı.';

  @override
  String get helpAddingQ3 => 'Bir kitabı nasıl puanlar veya favori yaparım?';

  @override
  String get helpAddingA3 =>
      'Kitabı aç ve yıldızlara (yarım yıldız için sol yarısına) ya da kalbe dokun.';

  @override
  String get helpFocusQ1 => 'Odak zamanlayıcısı nasıl çalışır?';

  @override
  String get helpFocusA1 =>
      'Okuyorum rafından bir kitap, başlangıç sayfası ve bir bitki seç, sonra Başlat\'a dokun. Sen okurken bitki büyür.';

  @override
  String get helpFocusQ2 => 'Erken durursam ne olur?';

  @override
  String get helpFocusA2 =>
      'Kötü bir şey olmaz. Bitkin ulaştığı boyutla bahçeye gider ve sayfan kaydedilir.';

  @override
  String get helpFocusQ3 => 'Çıkarsam zamanlayıcı devam eder mi?';

  @override
  String get helpFocusA3 =>
      'Evet, sayfayı kapatsan bile. Üstteki \"Odak sürüyor\" düğmesi seni geri getirir.';

  @override
  String get helpProfileQ1 => '4 favori kitabımı nasıl seçerim?';

  @override
  String get helpProfileA1 =>
      'Profilinde boş bir yere veya Düzenle\'ye dokun, kitapları seç ve sıraya sürükle.';

  @override
  String get helpProfileQ2 => '\"Son okunanlar\" nedir?';

  @override
  String get helpProfileA2 =>
      'Okudum rafına taşıdığın son 4 kitap, yıldızlarınla birlikte.';

  @override
  String get helpFriendsQ1 => 'Bir arkadaşı nasıl bulurum?';

  @override
  String get helpFriendsA1 =>
      '\"Arkadaş bul\"a @kullanıcı adını (veya ilk harflerini) yaz ve Takip et\'e dokun.';

  @override
  String get helpFriendsQ2 => 'Akışta ne görünür?';

  @override
  String get helpFriendsA2 =>
      'Takip ettiklerin bir kitaba başladığında veya bitirdiğinde, puan verdiğinde veya favori yaptığında ya da 5 dakika veya daha uzun okuduğunda.';

  @override
  String get helpFriendsQ3 => 'Misafirken neden Arkadaşlar\'ı kullanamıyorum?';

  @override
  String get helpFriendsA3 =>
      'Arkadaşların seni bulmak için gerçek bir profile ihtiyaç duyar. Hesap oluştur, kitapların seninle gelir.';

  @override
  String get helpSettingsQ1 => 'Metni büyütebilir miyim?';

  @override
  String get helpSettingsA1 =>
      'Evet. Ayarlar\'da Metin boyutu kaydırıcısını hareket ettir. Örnek cümle yeni boyutu hemen gösterir.';

  @override
  String get helpSettingsQ2 => 'Dili nasıl değiştiririm?';

  @override
  String get helpSettingsA2 =>
      'Ayarlar\'da veya giriş sayfasında bayrağa dokun ve dilini seç.';

  @override
  String get helpAccountQ1 => 'Misafirken kitaplarıma ne olur?';

  @override
  String get helpAccountA1 =>
      'Çevrim içi kaydedilirler ama yalnızca bu tarayıcının misafir hesabında. Güvende tutmak için hesap oluştur.';

  @override
  String get helpAccountQ2 => 'Nasıl çıkış yaparım?';

  @override
  String get helpAccountA2 =>
      'Sağ üstteki avatarına, sonra Çıkış yap\'a dokun.';

  @override
  String get onboardingSkip => 'Atla';

  @override
  String get onboardingStart => 'Başlayalım';

  @override
  String onboardingStep(int current, int total) {
    return 'Adım $current / $total';
  }

  @override
  String get onboarding1Title => 'Kitapların raflarda';

  @override
  String get onboarding1Body =>
      'Birkaç dokunuşla kitap ekle ve Okuyorum, Okumak istiyorum veya Okudum rafında durduğunu gör.';

  @override
  String get onboarding2Title => 'Okurken bitki yetiştir';

  @override
  String get onboarding2Body =>
      'Odak zamanlayıcısını başlat, çiçek, çalı veya ağaç seç ve büyümesini izle. Her bitki bahçene gider.';

  @override
  String get onboarding3Title => 'Arkadaşlarını takip et';

  @override
  String get onboarding3Body =>
      'Arkadaşlarının neye başladığını, neyi bitirdiğini ve neyi sevdiğini gör, kendi okumalarını paylaş.';

  @override
  String tourProgress(int current, int total) {
    return '$current / $total';
  }

  @override
  String get tourBack => 'Geri';

  @override
  String get tourDone => 'Bitti';

  @override
  String get tourAddTitle => 'Kitap ekle';

  @override
  String get tourAddBody =>
      'Buradan başla: başlık, yazar veya ISBN ile ara ve kitabı bir rafa koy.';

  @override
  String get tourShelvesTitle => 'Rafların';

  @override
  String get tourShelvesBody =>
      'Okuyorum, Okumak istiyorum ve Okudum. Bir kitaba dokunarak aç, puan ver veya taşı.';

  @override
  String get tourHelpTitle => 'Her ekranda yardım';

  @override
  String get tourHelpBody =>
      'Emin değil misin? ? düğmesi bulunduğun ekranı anlatır.';

  @override
  String get tourAccountTitle => 'Hesabın';

  @override
  String get tourAccountBody =>
      'Hesabını görmek, hesap açmak veya çıkış yapmak için fotoğrafına dokun.';

  @override
  String get tourFocusTitle => 'Oku ve bitki yetiştir';

  @override
  String get tourFocusBody =>
      'Bir kitap ve bir bitki seç, sonra Başla\'ya dokun. Sen okudukça bitki büyür.';

  @override
  String get tourGardenTitle => 'Bahçen';

  @override
  String get tourGardenBody =>
      'Her okuma burada bir bitki bırakır; haftalık dakikaların da burada.';

  @override
  String get tourFriendsTitle => 'Arkadaşlar';

  @override
  String get tourFriendsBody =>
      'Arkadaşlarını @kullanıcıadı ile bul, takip et ve ne okuduklarını gör.';

  @override
  String get tourFriendsGuestBody =>
      'Arkadaşlar için hesap gerekir. Buradan bir hesap aç, kitapların seninle gelir.';

  @override
  String get tourProfileTitle => 'Profilin';

  @override
  String get tourProfileBody =>
      'En sevdiğin 4 kitabı seç ve son okuduklarını gör.';

  @override
  String get tourSettingsTitle => 'Sana göre';

  @override
  String get tourSettingsBody =>
      'Temayı, renkleri, yazı tipini ve metin boyutunu değiştir.';

  @override
  String get tourReplayTitle => 'Yeniden izle';

  @override
  String get tourReplayBody =>
      'Bu turu istediğin zaman buradan tekrar izleyebilirsin. Keyifli okumalar!';
}
