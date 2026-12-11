// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Javanese (`jv`).
class AppLocalizationsJv extends AppLocalizations {
  AppLocalizationsJv([String locale = 'jv']) : super(locale);

  @override
  String get appTagline => 'Thukulna kabiasan maca, kaca saka kaca.';

  @override
  String get navShelves => 'Rak';

  @override
  String get navFocus => 'Fokus';

  @override
  String get navFriends => 'Kanca';

  @override
  String get navProfile => 'Profil';

  @override
  String get navSettings => 'Setelan';

  @override
  String get helpTooltip => 'Pitulung';

  @override
  String get accountTooltip => 'Akun';

  @override
  String get helpTitle => 'Pitulung';

  @override
  String get accountGuest => 'Tamu';

  @override
  String get accountGuestInfo =>
      'Tamu: datamu mung disimpen ing akun piranti iki. Gawe akun supaya tetep aman.';

  @override
  String get close => 'Tutup';

  @override
  String get settingsAppearance => 'Tampilan';

  @override
  String get settingsThemeMode => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Padhang';

  @override
  String get themeDark => 'Peteng';

  @override
  String get settingsColorTheme => 'Werna aplikasi';

  @override
  String get colorBrown => 'Coklat';

  @override
  String get colorWine => 'Abang anggur';

  @override
  String get colorPetrol => 'Biru petrol';

  @override
  String get colorRust => 'Teyeng';

  @override
  String get settingsLanguage => 'Basa';

  @override
  String get backTooltip => 'Bali';

  @override
  String get loginModeSignIn => 'Mlebu';

  @override
  String get loginModeCreate => 'Gawe akun';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Tembung sandhi';

  @override
  String get loginConfirmPassword => 'Konfirmasi tembung sandhi';

  @override
  String get loginShowPassword => 'Tampilna tembung sandhi';

  @override
  String get loginHidePassword => 'Delikna tembung sandhi';

  @override
  String get loginForgotPassword => 'Lali tembung sandhi?';

  @override
  String get loginGoogle => 'Terusna nganggo Google';

  @override
  String get loginGuest => 'Terusna tanpa akun';

  @override
  String get loginOr => 'utawa';

  @override
  String loginMadeBy(String members) {
    return 'Digawe dening: $members';
  }

  @override
  String get loginBackToApp => 'Bali menyang aplikasi';

  @override
  String get loginUpgradeHint =>
      'Gawe akun supaya bukumu aman. Kabeh sing koktambahake minangka tamu melu karo kowe.';

  @override
  String get loginDemoMode =>
      'Mode demo: Firebase durung kasambung, dadi akun mung ana nganti kaca dimuat ulang.';

  @override
  String get loginSignInInstead => 'Mlebu wae';

  @override
  String get validationEmail =>
      'Lebokna email sing bener, kayata jeneng@conto.com.';

  @override
  String get validationPasswordEmpty => 'Lebokna tembung sandhimu.';

  @override
  String get validationPasswordShort => 'Gunakna paling ora 6 karakter.';

  @override
  String get validationPasswordMismatch => 'Tembung sandhine ora padha.';

  @override
  String get errInvalidEmail =>
      'Email kuwi kayane ora bener. Priksa maneh tulisane.';

  @override
  String get errWrongCredentials => 'Email utawa tembung sandhi salah.';

  @override
  String get errEmailInUse => 'Wis ana akun nganggo email iki.';

  @override
  String get errWeakPassword =>
      'Pilih tembung sandhi sing luwih kuwat (paling ora 6 karakter).';

  @override
  String get errNetwork => 'Ora ana internet. Priksa sambungan lan coba maneh.';

  @override
  String get errTooManyRequests =>
      'Kakehan nyoba. Enteni sedhela banjur coba maneh.';

  @override
  String get errUserDisabled => 'Akun iki wis dipateni.';

  @override
  String get errPopupBlocked =>
      'Browser ngalangi jendhela Google. Idinana pop-up lan coba maneh.';

  @override
  String get errProviderDisabled => 'Cara mlebu iki saiki ora kasedhiya.';

  @override
  String get errUnknown => 'Ana sing salah. Coba maneh.';

  @override
  String get resetTitle => 'Setel ulang tembung sandhi';

  @override
  String get resetBody =>
      'Aku bakal ngirim pranala liwat email kanggo milih tembung sandhi anyar.';

  @override
  String get resetSend => 'Kirim pranala';

  @override
  String resetSent(String email) {
    return 'Delengen kothak mlebu: pranala wis dikirim menyang $email.';
  }

  @override
  String get cancel => 'Batal';

  @override
  String get welcomeSignedIn => 'Sugeng rawuh! Kowe wis mlebu.';

  @override
  String get guestLinkedMessage =>
      'Akun wis digawe. Buku tamumu aman ing kono.';

  @override
  String get guestNotMergedMessage =>
      'Kowe ana ing akun sing wis ana. Buku sing ditambahake minangka tamu ora dipindhah.';

  @override
  String get usernameTitle => 'Pilih @jeneng panganggomu';

  @override
  String get usernameBody =>
      'Kanthi iki kancamu bakal nemokake kowe. Gunakna 3–20 aksara cilik, angka, utawa _.';

  @override
  String get usernameLabel => 'Jeneng panganggo';

  @override
  String get usernameChecking => 'Lagi dipriksa…';

  @override
  String get usernameAvailable => 'Kasedhiya!';

  @override
  String get usernameTaken => 'Wis dienggo. Coba liyane.';

  @override
  String get usernameInvalid => 'Gunakna 3–20 aksara cilik, angka, utawa _.';

  @override
  String get usernameCheckFailed => 'Durung bisa mriksa saiki. Coba maneh.';

  @override
  String get usernameContinue => 'Terusna';

  @override
  String get accountSignInOrCreate => 'Gawe akun / Mlebu';

  @override
  String get accountLogOut => 'Metu';

  @override
  String get logoutGuestTitle => 'Metu saka akun tamu?';

  @override
  String get logoutGuestBody =>
      'Buku tamu ora bisa dibalekake sawise metu. Gawe akun dhisik supaya bisa disimpen.';

  @override
  String get logoutGuestConfirm => 'Metu lan ilangake data';

  @override
  String get languagePickerTitle => 'Pilih basamu';

  @override
  String get languageSearch => 'Golek basa';

  @override
  String get languageNoResults => 'Basa ora ketemu.';

  @override
  String get languageButtonTooltip => 'Ganti basa';

  @override
  String get loadingLabel => 'Lagi dimuat…';

  @override
  String get retry => 'Coba maneh';

  @override
  String get loadError =>
      'Durung bisa dimuat. Priksa sambungan lan coba maneh.';

  @override
  String get shelfWant => 'Pengin diwaca';

  @override
  String get shelfReading => 'Lagi diwaca';

  @override
  String get shelfRead => 'Wis diwaca';

  @override
  String get unknownAuthor => 'Panulis ora dingerteni';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title dening $author, $status, $percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buku',
      zero: 'Durung ana buku',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Deleng kabeh';

  @override
  String get emptyReading => 'Rakmu kosong — tambahna buku sing lagi kokwaca.';

  @override
  String get emptyWant =>
      'Durung ana buku kanggo mengko. Tambahna siji sing pengin kokwaca.';

  @override
  String get emptyRead =>
      'Buku sing wis rampung bakal leren ing kene. Kowe mesthi bisa!';

  @override
  String get emptyShelfGeneric => 'Rak iki isih kosong.';

  @override
  String get addBook => 'Tambah buku';

  @override
  String get favorite => 'Tambahna menyang favorit';

  @override
  String get unfavorite => 'Busak saka favorit';

  @override
  String get ratingLabel => 'Bijimu';

  @override
  String get notRated => 'Durung dibiji';

  @override
  String ratingValue(String value) {
    return '$value saka 5 lintang';
  }

  @override
  String get searchHint => 'Judhul, panulis, utawa ISBN';

  @override
  String get clearSearch => 'Busak panggolekan';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'Kabeh';

  @override
  String get addManually => 'Ora ketemu? Tambah manual';

  @override
  String get searchIntro =>
      'Ketik judhul, panulis, utawa ISBN kanggo nemokake bukumu.';

  @override
  String get searchError =>
      'Durung bisa nggolek. Priksa sambungan lan coba maneh.';

  @override
  String searchNoResults(String query) {
    return 'Ora ana buku kanggo \"$query\".';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kaca',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '\"$title\" wis ana ing rak $shelf.';
  }

  @override
  String get undo => 'Wurungna';

  @override
  String get saveError => 'Durung bisa nyimpen. Coba maneh.';

  @override
  String get addToShelfTitle => 'Tambahna menyang rak';

  @override
  String get addOptional => 'Pilihan: wenehi biji utawa tandhani favorit';

  @override
  String get addManuallyTitle => 'Tambah buku kanthi manual';

  @override
  String get fieldTitle => 'Judhul';

  @override
  String get validationTitle => 'Lebokna judhule.';

  @override
  String get fieldAuthorOptional => 'Panulis (pilihan)';

  @override
  String get fieldPagesOptional => 'Cacahing kaca (pilihan)';

  @override
  String get next => 'Sabanjure';

  @override
  String get save => 'Simpen';

  @override
  String get bookDetailsTitle => 'Buku';

  @override
  String get bookNotFound => 'Buku iki ora ketemu. Bisa uga wis dibusak.';

  @override
  String get backToShelves => 'Bali menyang rakku';

  @override
  String movedToShelf(String shelf) {
    return 'Dipindhah menyang $shelf.';
  }

  @override
  String get removedFavorite => 'Dibusak saka favorit.';

  @override
  String deletedBook(String title) {
    return '\"$title\" wis dibusak.';
  }

  @override
  String get shelfLabel => 'Rak';

  @override
  String get removeRating => 'Busak biji';

  @override
  String get deleteBook => 'Busak buku iki';

  @override
  String get progressLabel => 'Kemajuan';

  @override
  String pageOnly(int page) {
    return 'Kaca $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'Kaca $page saka $total';
  }

  @override
  String get editPage => 'Owahi';

  @override
  String get startFocus => 'Wiwiti sesi fokus';

  @override
  String get sessionsTitle => 'Sesi maca';

  @override
  String get sessionsEmpty => 'Durung ana sesi fokus kanggo buku iki.';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnt',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kaca diwaca',
      zero: 'durung ana kaca',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'Kowe ana ing kaca pira?';

  @override
  String get pageNumber => 'Kaca';

  @override
  String get validationPage => 'Lebokna nomer kaca.';

  @override
  String validationPageMax(int max) {
    return 'Buku iki ana $max kaca.';
  }

  @override
  String get helpAdding => 'Nambah buku';

  @override
  String get focusTimerTab => 'Wektu';

  @override
  String get focusGardenTab => 'Kebonku';

  @override
  String get focusWhatReading => 'Kowe lagi maca apa?';

  @override
  String get focusNoReading =>
      'Rak Lagi diwaca isih kosong. Pilih buku sing pengin kokwaca, mengko dipindhah mrana.';

  @override
  String get focusNoBooks =>
      'Tambahna buku dhisik, banjur bali kanggo nandur tetuwuhan nalika maca.';

  @override
  String get focusStartReading => 'Wiwit maca';

  @override
  String get focusStartPage => 'Kaca wiwitan';

  @override
  String get focusChoosePlant => 'Pilih tetuwuhanmu';

  @override
  String get plantFlower => 'Kembang';

  @override
  String get plantBush => 'Grumbul';

  @override
  String get plantTree => 'Wit';

  @override
  String get focusStart => 'Wiwiti';

  @override
  String get focusPause => 'Leren';

  @override
  String get focusResume => 'Terusna';

  @override
  String get focusFinish => 'Rampung';

  @override
  String get focusPaused => 'Dilerenke';

  @override
  String get focusFullyGrown => 'Wis thukul kebak! Terusna maca sakarepmu.';

  @override
  String get focusFinishTitle => 'Kowe mandheg ing kaca pira?';

  @override
  String get focusPlanted => 'Wis ditandur ing kebonmu!';

  @override
  String get focusMarkReadTitle => 'Kowe wis tekan kaca pungkasan!';

  @override
  String get focusMarkRead => 'Tandhani wis diwaca';

  @override
  String get focusNotNow => 'Mengko wae';

  @override
  String get focusRunningPill => 'Fokus mlaku';

  @override
  String get focusRunningTooltip => 'Bali menyang wektu fokus';

  @override
  String get gardenEmpty =>
      'Kebonmu ngenteni. Rampungna sesi fokus kanggo nandur tunas kapisanmu.';

  @override
  String get gardenThisWeek => 'Minggu iki';

  @override
  String get gardenGrown => 'Thukul kebak';

  @override
  String get plantComplete => 'Thukul kebak';

  @override
  String get plantPartial =>
      'Isih thukul: tunas cilik sing pantes dibanggakake';

  @override
  String plantGrowTime(int minutes) {
    return '$minutes mnt kanggo thukul';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kari $count menit nganti thukul kebak',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'Lebokna kaca $min utawa sabanjure.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return 'Pindhah “$title” menyang rak Wis diwaca?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, thukul $percent%';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'Wektu maca $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant saka $date, $book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tetuwuhan',
      zero: 'Durung ana tetuwuhan',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'Diwaca taun iki';

  @override
  String get profileTotalRead => 'Buku diwaca';

  @override
  String get profileHoursFocused => 'Jam fokus';

  @override
  String get profileFavorites => 'Buku favorit';

  @override
  String get profileEdit => 'Owahi';

  @override
  String get profileAddFavorite => 'Tambah buku favorit';

  @override
  String get profileEmptySlot => 'Papan kosong';

  @override
  String get profileRecentlyRead => 'Anyar diwaca';

  @override
  String get profileNoRecent => 'Durung ana buku sing rampung.';

  @override
  String get profileNoFavoritesOther => 'Durung milih favorit.';

  @override
  String get profileGuestCard =>
      'Gawe akun supaya duwe profil umum, ngetutake kanca, lan mameraké buku favoritmu. Bukumu melu karo kowe.';

  @override
  String get createAccountButton => 'Gawe akun';

  @override
  String get favoritesEditorTitle => '4 buku favoritmu';

  @override
  String get favoritesEditorHint =>
      'Seret utawa nganggo panah kanggo ngowahi urutan.';

  @override
  String get favoritesPickTitle => 'Pilih favorit';

  @override
  String get favoritesSearchHint => 'Golek ing bukumu';

  @override
  String get favoritesNoBooks =>
      'Tambahna buku ing rakmu dhisik, banjur pilih favoritmu ing kene.';

  @override
  String get favoritesNoMatch => 'Ora ana buku sing cocog.';

  @override
  String get favoritesAdd => 'Tambah buku';

  @override
  String get favoritesSaved => 'Favorit wis disimpen';

  @override
  String get moveUp => 'Munggahna';

  @override
  String get moveDown => 'Mudhunna';

  @override
  String get removeFavorite => 'Busak saka favorit';

  @override
  String get follow => 'Tut';

  @override
  String get followingButton => 'Wis ngetutake';

  @override
  String get friendsSearchHint =>
      'Golek kanca liwat @jeneng panganggo utawa jeneng';

  @override
  String get friendsNoResults =>
      'Ora ana sing ketemu. Priksa @jeneng panganggo lan coba maneh.';

  @override
  String get friendsFollowingEmpty => 'Kowe durung ngetutake sapa-sapa.';

  @override
  String get friendsFeedTitle => 'Sing diwaca kancamu';

  @override
  String get friendsFeedEmpty => 'Tutna kanca supaya weruh apa sing diwaca.';

  @override
  String get friendsFeedQuiet =>
      'Kancamu durung nuduhake apa-apa. Bali maneh mengko!';

  @override
  String get friendsFind => 'Golek kanca';

  @override
  String get friendsGuestTitle => 'Kanca butuh akun';

  @override
  String get friendsGuestBody =>
      'Kanggo ngetutake kanca lan nuduhake wacan, kowe butuh profil umum. Gawe akun lan buku tamumu melu karo kowe.';

  @override
  String get friendsYou => 'Kowe';

  @override
  String get timeJustNow => 'mentas wae';

  @override
  String get timeYesterday => 'wingi';

  @override
  String profileNotFound(String username) {
    return '@$username ora ketemu.';
  }

  @override
  String followedMessage(String name) {
    return 'Kowe ngetutake $name.';
  }

  @override
  String unfollowedMessage(String name) {
    return 'Kowe mandheg ngetutake $name.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'Ngetutake ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name wiwit maca $title';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name rampung maca $title';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name nandhani favorit $title';
  }

  @override
  String activityRated(String name, String title) {
    return '$name menehi biji $title';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name maca $title suwene $minutes mnt';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count mnt kepungkur';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count jam kepungkur';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dina kepungkur',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'Favorit $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours jam';
  }

  @override
  String get shelfOrderSaved => 'Urutan anyar wis disimpen.';

  @override
  String get moveLeft => 'Geser ngiwa';

  @override
  String get moveRight => 'Geser nengen';

  @override
  String get reorderHint =>
      'Pencet suwe buku banjur seret kanggo ngganti panggonane, utawa nganggo panah.';

  @override
  String get addConfirm => 'Tambah';

  @override
  String friendsFollowersCount(int count) {
    return 'Pangetut ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'Durung ana sing ngetutake kowe. Bagekna @jeneng panganggomu marang kanca!';

  @override
  String get newFollowersTitle => 'Pangetut anyar';

  @override
  String get followBack => 'Tut bali';

  @override
  String get newFollowersSeen => 'Oke';

  @override
  String followedYouWhen(String when) {
    return 'Wiwit ngetutake kowe · $when';
  }

  @override
  String get settingsFont => 'Aksara';

  @override
  String get fontDefault => 'Baku';

  @override
  String get settingsTextSize => 'Ukuran teks';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample =>
      'Crita sing paling apik thukul kaca saka kaca.';

  @override
  String get settingsTextSmaller => 'Teks luwih cilik';

  @override
  String get settingsTextLarger => 'Teks luwih gedhe';

  @override
  String get settingsResetAppearance => 'Balekna tampilan baku';

  @override
  String get settingsResetDone => 'Tampilan wis bali menyang baku.';

  @override
  String get settingsDefaultPlant => 'Tetuwuhan baku';

  @override
  String get settingsDefaultPlantHint => 'Wis kapilih nalika mbukak wektu.';

  @override
  String get settingsFinishAlert => 'Swara lan geter';

  @override
  String get settingsFinishAlertHint =>
      'Swara alus nalika tetuwuhanmu wis thukul kebak.';

  @override
  String get settingsHelpAbout => 'Pitulung & babagan';

  @override
  String get settingsReplayTutorial => 'Puter maneh tutorial';

  @override
  String get settingsHelpHint => 'Wangsulan cekak kanggo pitakon umum';

  @override
  String settingsAbout(String appName) {
    return 'Babagan $appName';
  }

  @override
  String aboutVersion(String version) {
    return 'Versi $version';
  }

  @override
  String get aboutDescription =>
      'Cathetan maca sing nyaman: rak kanggo bukumu, kebon sing thukul nalika maca, lan kanca kanggo nuduhake.';

  @override
  String get aboutCourse => 'Digawe kanggo kuliah Pangembangan Seluler.';

  @override
  String get aboutMembers => 'Anggota klompok';

  @override
  String get helpIntro =>
      'Wangsulan cekak kanggo pitakon umum. Tutul topik kanggo mbukak.';

  @override
  String get helpFocusGarden => 'Fokus & kebon';

  @override
  String get helpStillStuck => 'Pengin ndeleng tur sambutan maneh?';

  @override
  String get helpShelvesQ1 => 'Apa telung rak kuwi?';

  @override
  String get helpShelvesA1 =>
      'Lagi diwaca yaiku sing saiki kokwaca, Pengin diwaca yaiku daftar kepenginanmu, lan Wis diwaca yaiku kabeh sing wis rampung.';

  @override
  String get helpShelvesQ2 => 'Kepiye mindhah buku menyang rak liya?';

  @override
  String get helpShelvesA2 =>
      'Tutul bukune, banjur pilih Pengin diwaca, Lagi diwaca, utawa Wis diwaca ing ndhuwur. Bisa langsung diwurungna.';

  @override
  String get helpShelvesQ3 => 'Apa aku bisa ngowahi urutan buku?';

  @override
  String get helpShelvesA3 =>
      'Bisa. Pencet suwe buku banjur seret (utawa seret nganggo mouse). Panah ing \"Deleng kabeh\" uga bisa.';

  @override
  String get helpAddingQ1 => 'Kepiye nambah buku?';

  @override
  String get helpAddingA1 =>
      'Tutul \"Tambah buku\", ketik judhul, panulis, utawa ISBN, tutul asile, pilih rak, banjur tutul Tambah.';

  @override
  String get helpAddingQ2 => 'Bukuku ora metu ing panggolekan.';

  @override
  String get helpAddingA2 =>
      'Tutul \"Ora ketemu? Tambah manual\" lan ketik judhule. Panulis lan kaca iku pilihan.';

  @override
  String get helpAddingQ3 => 'Kepiye menehi biji utawa nandhani favorit?';

  @override
  String get helpAddingA3 =>
      'Bukak bukune lan tutul lintang (separo kiwa kanggo setengah lintang) utawa ati.';

  @override
  String get helpFocusQ1 => 'Kepiye wektu fokus mlaku?';

  @override
  String get helpFocusA1 =>
      'Pilih buku saka Lagi diwaca, kaca wiwitan, lan tetuwuhan, banjur tutul Wiwiti. Tetuwuhan thukul nalika kowe maca.';

  @override
  String get helpFocusQ2 => 'Yen aku mandheg luwih dhisik?';

  @override
  String get helpFocusA2 =>
      'Ora apa-apa. Tetuwuhanmu mlebu kebon kanthi ukuran sing wis digayuh, lan kacamu disimpen.';

  @override
  String get helpFocusQ3 => 'Apa wektune tetep mlaku yen aku lunga?';

  @override
  String get helpFocusA3 =>
      'Iya, senajan kacane ditutup. Tombol \"Fokus mlaku\" ing ndhuwur nggawa kowe bali.';

  @override
  String get helpProfileQ1 => 'Kepiye milih 4 buku favorit?';

  @override
  String get helpProfileA1 =>
      'Ing profilmu, tutul papan kosong utawa Owahi, pilih buku, banjur seret kanggo ngurutake.';

  @override
  String get helpProfileQ2 => 'Apa kuwi \"Anyar diwaca\"?';

  @override
  String get helpProfileA2 =>
      '4 buku pungkasan sing kokpindhah menyang Wis diwaca, karo lintangmu.';

  @override
  String get helpFriendsQ1 => 'Kepiye golek kanca?';

  @override
  String get helpFriendsA1 =>
      'Ketik @jeneng panganggone (utawa aksara wiwitane) ing \"Golek kanca\" banjur tutul Tut.';

  @override
  String get helpFriendsQ2 => 'Apa sing katon ing kabar?';

  @override
  String get helpFriendsA2 =>
      'Nalika wong sing koktut wiwit utawa rampung maca buku, menehi biji utawa nandhani favorit, utawa maca 5 menit luwih.';

  @override
  String get helpFriendsQ3 => 'Kenapa tamu ora bisa nganggo Kanca?';

  @override
  String get helpFriendsA3 =>
      'Kanca butuh profil asli kanggo nemokake kowe. Gawe akun lan bukumu melu karo kowe.';

  @override
  String get helpSettingsQ1 => 'Apa teks bisa digedhekake?';

  @override
  String get helpSettingsA1 =>
      'Bisa. Ing Setelan, geser panggeser Ukuran teks. Ukara conto langsung nuduhake ukuran anyar.';

  @override
  String get helpSettingsQ2 => 'Kepiye ngganti basa?';

  @override
  String get helpSettingsA2 =>
      'Tutul gendera ing Setelan utawa ing kaca mlebu, banjur pilih basamu.';

  @override
  String get helpAccountQ1 => 'Kepiye bukuku yen dadi tamu?';

  @override
  String get helpAccountA1 =>
      'Disimpen online, nanging mung ing akun tamu browser iki. Gawe akun supaya aman.';

  @override
  String get helpAccountQ2 => 'Kepiye metu?';

  @override
  String get helpAccountA2 => 'Tutul avatarmu ing tengen ndhuwur, banjur Metu.';

  @override
  String get onboardingSkip => 'Liwati';

  @override
  String get onboardingStart => 'Ayo wiwit';

  @override
  String onboardingStep(int current, int total) {
    return 'Langkah $current saka $total';
  }

  @override
  String get onboarding1Title => 'Bukumu, ing rak';

  @override
  String get onboarding1Body =>
      'Tambah buku kanthi sawetara tutulan lan deleng ing rak Lagi diwaca, Pengin diwaca, utawa Wis diwaca.';

  @override
  String get onboarding2Title => 'Tandur tetuwuhan nalika maca';

  @override
  String get onboarding2Body =>
      'Wiwiti wektu fokus, pilih kembang, grumbul, utawa wit, lan deleng thukule. Saben tetuwuhan mlebu kebonmu.';

  @override
  String get onboarding3Title => 'Tutna kancamu';

  @override
  String get onboarding3Body =>
      'Deleng apa sing diwiwiti, dirampungake, lan disenengi kancamu, lan bagekna wacanmu dhewe.';

  @override
  String tourProgress(int current, int total) {
    return '$current saka $total';
  }

  @override
  String get tourBack => 'Bali';

  @override
  String get tourDone => 'Rampung';

  @override
  String get tourAddTitle => 'Tambah buku';

  @override
  String get tourAddBody =>
      'Wiwiti saka kene: goleki miturut judhul, panulis utawa ISBN banjur deleh buku ing rak.';

  @override
  String get tourShelvesTitle => 'Rakmu';

  @override
  String get tourShelvesBody =>
      'Lagi diwaca, Arep diwaca lan Wis diwaca. Tutul buku kanggo mbukak, menehi biji utawa mindhah.';

  @override
  String get tourHelpTitle => 'Pitulungan ing saben layar';

  @override
  String get tourHelpBody =>
      'Bingung? Tombol ? nerangake layar sing lagi kok bukak.';

  @override
  String get tourAccountTitle => 'Akunmu';

  @override
  String get tourAccountBody =>
      'Tutul fotomu kanggo ndeleng akun, gawe akun utawa metu.';

  @override
  String get tourFocusTitle => 'Maca lan nandur';

  @override
  String get tourFocusBody =>
      'Pilih buku lan tanduran, banjur tutul Wiwiti. Tandurane tuwuh nalika kowe maca.';

  @override
  String get tourGardenTitle => 'Kebonmu';

  @override
  String get tourGardenBody =>
      'Saben wektu maca ninggalake tanduran ing kene, uga menit macamu minggu iki.';

  @override
  String get tourFriendsTitle => 'Kanca';

  @override
  String get tourFriendsBody =>
      'Golek kanca liwat @jeneng, tindakake lan deleng apa sing lagi diwaca.';

  @override
  String get tourFriendsGuestBody =>
      'Fitur kanca butuh akun. Gawe akun ing kene, bukumu melu.';

  @override
  String get tourProfileTitle => 'Profilmu';

  @override
  String get tourProfileBody =>
      'Pilih 4 buku favoritmu lan deleng sing pungkasan kok waca.';

  @override
  String get tourSettingsTitle => 'Sakarepmu';

  @override
  String get tourSettingsBody => 'Ganti tema, warna, aksara lan ukuran teks.';

  @override
  String get tourReplayTitle => 'Delengen maneh';

  @override
  String get tourReplayBody =>
      'Kowe bisa mbaleni tur iki kapan wae saka kene. Sugeng maca!';
}
