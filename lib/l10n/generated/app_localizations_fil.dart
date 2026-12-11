// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appTagline =>
      'Palaguin ang pagbabasa mo, isang pahina sa bawat pagkakataon.';

  @override
  String get navShelves => 'Mga istante';

  @override
  String get navFocus => 'Pokus';

  @override
  String get navFriends => 'Mga kaibigan';

  @override
  String get navProfile => 'Profile';

  @override
  String get navSettings => 'Settings';

  @override
  String get helpTooltip => 'Tulong';

  @override
  String get accountTooltip => 'Account';

  @override
  String get helpTitle => 'Tulong';

  @override
  String get accountGuest => 'Bisita';

  @override
  String get accountGuestInfo =>
      'Bisita: naka-save lang ang data mo sa account ng device na ito. Gumawa ng account para manatiling ligtas ito.';

  @override
  String get close => 'Isara';

  @override
  String get settingsAppearance => 'Itsura';

  @override
  String get settingsThemeMode => 'Tema';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Maliwanag';

  @override
  String get themeDark => 'Madilim';

  @override
  String get settingsColorTheme => 'Mga kulay ng app';

  @override
  String get colorBrown => 'Kayumanggi';

  @override
  String get colorWine => 'Alak';

  @override
  String get colorPetrol => 'Petrol blue';

  @override
  String get colorRust => 'Kalawang';

  @override
  String get settingsLanguage => 'Wika';

  @override
  String get backTooltip => 'Bumalik';

  @override
  String get loginModeSignIn => 'Mag-sign in';

  @override
  String get loginModeCreate => 'Gumawa ng account';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginConfirmPassword => 'Kumpirmahin ang password';

  @override
  String get loginShowPassword => 'Ipakita ang password';

  @override
  String get loginHidePassword => 'Itago ang password';

  @override
  String get loginForgotPassword => 'Nakalimutan ang password?';

  @override
  String get loginGoogle => 'Magpatuloy gamit ang Google';

  @override
  String get loginGuest => 'Magpatuloy nang walang account';

  @override
  String get loginOr => 'o';

  @override
  String loginMadeBy(String members) {
    return 'Gawa nina: $members';
  }

  @override
  String get loginBackToApp => 'Bumalik sa app';

  @override
  String get loginUpgradeHint =>
      'Gumawa ng account para ligtas ang mga libro mo. Kasama mo ang lahat ng idinagdag mo bilang bisita.';

  @override
  String get loginDemoMode =>
      'Demo mode: hindi pa nakakonekta ang Firebase, kaya tatagal lang ang mga account hanggang i-reload ang page.';

  @override
  String get loginSignInInstead => 'Mag-sign in na lang';

  @override
  String get validationEmail =>
      'Maglagay ng wastong email, tulad ng pangalan@halimbawa.com.';

  @override
  String get validationPasswordEmpty => 'Ilagay ang password mo.';

  @override
  String get validationPasswordShort =>
      'Gumamit ng hindi bababa sa 6 na character.';

  @override
  String get validationPasswordMismatch => 'Hindi magkatugma ang mga password.';

  @override
  String get errInvalidEmail =>
      'Mukhang mali ang email na iyan. Tingnan kung may typo.';

  @override
  String get errWrongCredentials => 'Mali ang email o password.';

  @override
  String get errEmailInUse => 'May account na gamit ang email na ito.';

  @override
  String get errWeakPassword =>
      'Pumili ng mas matibay na password (hindi bababa sa 6 na character).';

  @override
  String get errNetwork =>
      'Walang internet. Tingnan ang koneksyon at subukan ulit.';

  @override
  String get errTooManyRequests =>
      'Napakaraming subok. Maghintay ng isang minuto at subukan ulit.';

  @override
  String get errUserDisabled => 'Na-disable ang account na ito.';

  @override
  String get errPopupBlocked =>
      'Hinarang ng browser ang window ng Google. Payagan ang pop-ups at subukan ulit.';

  @override
  String get errProviderDisabled =>
      'Hindi available ngayon ang paraang ito ng pag-sign in.';

  @override
  String get errUnknown => 'May nangyaring mali. Pakisubukan ulit.';

  @override
  String get resetTitle => 'I-reset ang password';

  @override
  String get resetBody =>
      'Padadalhan ka namin ng link sa email para pumili ng bagong password.';

  @override
  String get resetSend => 'Ipadala ang link';

  @override
  String resetSent(String email) {
    return 'Tingnan ang inbox mo: nagpadala kami ng link sa $email.';
  }

  @override
  String get cancel => 'Kanselahin';

  @override
  String get welcomeSignedIn => 'Maligayang pagdating! Naka-sign in ka na.';

  @override
  String get guestLinkedMessage =>
      'Nagawa ang account. Ligtas dito ang mga libro mo bilang bisita.';

  @override
  String get guestNotMergedMessage =>
      'Nasa dati mong account ka. Hindi nailipat dito ang mga librong idinagdag bilang bisita.';

  @override
  String get usernameTitle => 'Piliin ang @username mo';

  @override
  String get usernameBody =>
      'Dito ka mahahanap ng mga kaibigan. Gumamit ng 3–20 maliliit na titik, numero o _.';

  @override
  String get usernameLabel => 'Username';

  @override
  String get usernameChecking => 'Sinusuri…';

  @override
  String get usernameAvailable => 'Available!';

  @override
  String get usernameTaken => 'May gumagamit na. Subukan ang iba.';

  @override
  String get usernameInvalid =>
      'Gumamit ng 3–20 maliliit na titik, numero o _.';

  @override
  String get usernameCheckFailed => 'Hindi namin masuri ngayon. Subukan ulit.';

  @override
  String get usernameContinue => 'Magpatuloy';

  @override
  String get accountSignInOrCreate => 'Gumawa ng account / Mag-sign in';

  @override
  String get accountLogOut => 'Mag-log out';

  @override
  String get logoutGuestTitle => 'Mag-log out sa guest account?';

  @override
  String get logoutGuestBody =>
      'Hindi na mababawi ang mga libro ng bisita pagkatapos mag-log out. Gumawa muna ng account para maitabi ang mga ito.';

  @override
  String get logoutGuestConfirm => 'Mag-log out at mawala ang data';

  @override
  String get languagePickerTitle => 'Piliin ang wika mo';

  @override
  String get languageSearch => 'Maghanap ng wika';

  @override
  String get languageNoResults => 'Walang nahanap na wika.';

  @override
  String get languageButtonTooltip => 'Palitan ang wika';

  @override
  String get loadingLabel => 'Naglo-load…';

  @override
  String get retry => 'Subukan ulit';

  @override
  String get loadError =>
      'Hindi namin ito ma-load ngayon. Tingnan ang koneksyon at subukan ulit.';

  @override
  String get shelfWant => 'Gustong basahin';

  @override
  String get shelfReading => 'Binabasa';

  @override
  String get shelfRead => 'Nabasa na';

  @override
  String get unknownAuthor => 'Hindi kilalang may-akda';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title ni $author, $status, $percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libro',
      one: '1 libro',
      zero: 'Walang libro',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Tingnan lahat';

  @override
  String get emptyReading =>
      'Walang laman ang istante mo — idagdag ang librong binabasa mo ngayon.';

  @override
  String get emptyWant =>
      'Wala pang librong nakatabi para mamaya. Magdagdag ng gusto mong basahin.';

  @override
  String get emptyRead =>
      'Dito magpapahinga ang mga librong natapos mo. Kaya mo \'yan!';

  @override
  String get emptyShelfGeneric => 'Walang laman ang istanteng ito sa ngayon.';

  @override
  String get addBook => 'Magdagdag ng libro';

  @override
  String get favorite => 'Idagdag sa paborito';

  @override
  String get unfavorite => 'Alisin sa paborito';

  @override
  String get ratingLabel => 'Rating mo';

  @override
  String get notRated => 'Wala pang rating';

  @override
  String ratingValue(String value) {
    return '$value sa 5 bituin';
  }

  @override
  String get searchHint => 'Pamagat, may-akda o ISBN';

  @override
  String get clearSearch => 'I-clear ang paghahanap';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'Lahat';

  @override
  String get addManually => 'Hindi mahanap? Idagdag nang mano-mano';

  @override
  String get searchIntro =>
      'Mag-type ng pamagat, may-akda o ISBN para mahanap ang libro mo.';

  @override
  String get searchError =>
      'Hindi kami makapaghanap ngayon. Tingnan ang koneksyon at subukan ulit.';

  @override
  String searchNoResults(String query) {
    return 'Walang nahanap na libro para sa \"$query\".';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pahina',
      one: '1 pahina',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return 'Nasa istanteng $shelf mo na ang \"$title\".';
  }

  @override
  String get undo => 'I-undo';

  @override
  String get saveError => 'Hindi namin ma-save iyan. Pakisubukan ulit.';

  @override
  String get addToShelfTitle => 'Idagdag sa istante';

  @override
  String get addOptional => 'Opsyonal: i-rate o markahang paborito';

  @override
  String get addManuallyTitle => 'Magdagdag ng libro nang mano-mano';

  @override
  String get fieldTitle => 'Pamagat';

  @override
  String get validationTitle => 'Pakilagay ang pamagat.';

  @override
  String get fieldAuthorOptional => 'May-akda (opsyonal)';

  @override
  String get fieldPagesOptional => 'Bilang ng pahina (opsyonal)';

  @override
  String get next => 'Susunod';

  @override
  String get save => 'I-save';

  @override
  String get bookDetailsTitle => 'Libro';

  @override
  String get bookNotFound =>
      'Hindi namin mahanap ang librong ito. Baka naalis na.';

  @override
  String get backToShelves => 'Bumalik sa mga istante ko';

  @override
  String movedToShelf(String shelf) {
    return 'Inilipat sa $shelf.';
  }

  @override
  String get removedFavorite => 'Inalis sa paborito.';

  @override
  String deletedBook(String title) {
    return 'Inalis ang \"$title\".';
  }

  @override
  String get shelfLabel => 'Istante';

  @override
  String get removeRating => 'Alisin ang rating';

  @override
  String get deleteBook => 'Alisin ang librong ito';

  @override
  String get progressLabel => 'Progreso';

  @override
  String pageOnly(int page) {
    return 'Pahina $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'Pahina $page ng $total';
  }

  @override
  String get editPage => 'I-edit';

  @override
  String get startFocus => 'Simulan ang focus session';

  @override
  String get sessionsTitle => 'Mga session ng pagbabasa';

  @override
  String get sessionsEmpty => 'Wala pang focus session para sa librong ito.';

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
      other: '$count pahinang nabasa',
      one: '1 pahinang nabasa',
      zero: 'walang pahina',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'Nasaang pahina ka na?';

  @override
  String get pageNumber => 'Pahina';

  @override
  String get validationPage => 'Pakilagay ang numero ng pahina.';

  @override
  String validationPageMax(int max) {
    return 'May $max pahina ang librong ito.';
  }

  @override
  String get helpAdding => 'Pagdaragdag ng libro';

  @override
  String get focusTimerTab => 'Timer';

  @override
  String get focusGardenTab => 'Hardin ko';

  @override
  String get focusWhatReading => 'Ano ang binabasa mo?';

  @override
  String get focusNoReading =>
      'Wala pang laman ang istanteng Binabasa. Pumili ng librong gusto mong basahin at ililipat namin ito roon.';

  @override
  String get focusNoBooks =>
      'Magdagdag muna ng libro, saka bumalik para magpalaki ng halaman habang nagbabasa.';

  @override
  String get focusStartReading => 'Simulang basahin';

  @override
  String get focusStartPage => 'Panimulang pahina';

  @override
  String get focusChoosePlant => 'Piliin ang halaman mo';

  @override
  String get plantFlower => 'Bulaklak';

  @override
  String get plantBush => 'Palumpong';

  @override
  String get plantTree => 'Puno';

  @override
  String get focusStart => 'Simulan';

  @override
  String get focusPause => 'I-pause';

  @override
  String get focusResume => 'Ituloy';

  @override
  String get focusFinish => 'Tapusin';

  @override
  String get focusPaused => 'Naka-pause';

  @override
  String get focusFullyGrown =>
      'Lumaki na nang buo! Magbasa pa hangga\'t gusto mo.';

  @override
  String get focusFinishTitle => 'Saang pahina ka huminto?';

  @override
  String get focusPlanted => 'Naitanim sa hardin mo!';

  @override
  String get focusMarkReadTitle => 'Narating mo ang huling pahina!';

  @override
  String get focusMarkRead => 'Markahang nabasa na';

  @override
  String get focusNotNow => 'Mamaya na';

  @override
  String get focusRunningPill => 'Tumatakbo ang pokus';

  @override
  String get focusRunningTooltip => 'Bumalik sa focus timer';

  @override
  String get gardenEmpty =>
      'Naghihintay ang hardin mo. Tapusin ang isang focus session para itanim ang una mong usbong.';

  @override
  String get gardenThisWeek => 'Ngayong linggo';

  @override
  String get gardenGrown => 'Lumaki nang buo';

  @override
  String get plantComplete => 'Lumaki nang buo';

  @override
  String get plantPartial =>
      'Lumalaki pa: isang maliit na usbong na maipagmamalaki';

  @override
  String plantGrowTime(int minutes) {
    return '$minutes min para lumaki';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuto pa bago lumaki nang buo',
      one: '1 minuto pa bago lumaki nang buo',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'Pakilagay ang pahina $min o mas huli pa.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return 'Ilipat ang “$title” sa istanteng Nabasa na?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, $percent% ang laki';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'Oras ng pagbabasa $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant mula $date, $book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count halaman',
      one: '1 halaman',
      zero: 'Wala pang halaman',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'Nabasa ngayong taon';

  @override
  String get profileTotalRead => 'Mga librong nabasa';

  @override
  String get profileHoursFocused => 'Oras ng pokus';

  @override
  String get profileFavorites => 'Mga paboritong libro';

  @override
  String get profileEdit => 'I-edit';

  @override
  String get profileAddFavorite => 'Magdagdag ng paboritong libro';

  @override
  String get profileEmptySlot => 'Bakanteng puwesto';

  @override
  String get profileRecentlyRead => 'Kamakailang nabasa';

  @override
  String get profileNoRecent => 'Wala pang natapos na libro.';

  @override
  String get profileNoFavoritesOther => 'Wala pang napiling paborito.';

  @override
  String get profileGuestCard =>
      'Gumawa ng account para magkaroon ng pampublikong profile, mag-follow ng kaibigan at ipakita ang mga paborito mong libro. Kasama mo ang mga libro mo.';

  @override
  String get createAccountButton => 'Gumawa ng account';

  @override
  String get favoritesEditorTitle => 'Ang 4 na paborito mong libro';

  @override
  String get favoritesEditorHint =>
      'I-drag o gamitin ang mga arrow para baguhin ang ayos.';

  @override
  String get favoritesPickTitle => 'Pumili ng paborito';

  @override
  String get favoritesSearchHint => 'Hanapin sa mga libro mo';

  @override
  String get favoritesNoBooks =>
      'Magdagdag muna ng libro sa mga istante mo, saka pumili ng paborito rito.';

  @override
  String get favoritesNoMatch => 'Walang librong tugma.';

  @override
  String get favoritesAdd => 'Magdagdag ng libro';

  @override
  String get favoritesSaved => 'Na-save ang mga paborito';

  @override
  String get moveUp => 'Itaas';

  @override
  String get moveDown => 'Ibaba';

  @override
  String get removeFavorite => 'Alisin sa paborito';

  @override
  String get follow => 'I-follow';

  @override
  String get followingButton => 'Fina-follow';

  @override
  String get friendsSearchHint =>
      'Maghanap ng kaibigan gamit ang @username o pangalan';

  @override
  String get friendsNoResults =>
      'Walang nahanap. Tingnan ang @username at subukan ulit.';

  @override
  String get friendsFollowingEmpty => 'Wala ka pang fina-follow.';

  @override
  String get friendsFeedTitle => 'Ano ang binabasa ng mga kaibigan mo';

  @override
  String get friendsFeedEmpty =>
      'Mag-follow ng mga kaibigan para makita ang binabasa nila.';

  @override
  String get friendsFeedQuiet =>
      'Wala pang ibinahagi ang mga kaibigan mo. Bumalik ka ulit!';

  @override
  String get friendsFind => 'Maghanap ng kaibigan';

  @override
  String get friendsGuestTitle => 'Kailangan ng account para sa Mga kaibigan';

  @override
  String get friendsGuestBody =>
      'Para mag-follow ng kaibigan at ibahagi ang binabasa mo, kailangan mo ng pampublikong profile. Gumawa ng account at kasama mo ang mga libro mo bilang bisita.';

  @override
  String get friendsYou => 'Ikaw';

  @override
  String get timeJustNow => 'ngayon lang';

  @override
  String get timeYesterday => 'kahapon';

  @override
  String profileNotFound(String username) {
    return 'Hindi namin mahanap si @$username.';
  }

  @override
  String followedMessage(String name) {
    return 'Fina-follow mo na si $name.';
  }

  @override
  String unfollowedMessage(String name) {
    return 'Hindi mo na fina-follow si $name.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'Fina-follow ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return 'Sinimulang basahin ni $name ang $title';
  }

  @override
  String activityFinished(String name, String title) {
    return 'Natapos ni $name ang $title';
  }

  @override
  String activityFavorited(String name, String title) {
    return 'Ginawang paborito ni $name ang $title';
  }

  @override
  String activityRated(String name, String title) {
    return 'Ni-rate ni $name ang $title';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return 'Binasa ni $name ang $title nang $minutes min';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count min ang nakalipas';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count oras ang nakalipas';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count araw ang nakalipas',
      one: '1 araw ang nakalipas',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'Paborito $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours oras';
  }

  @override
  String get shelfOrderSaved => 'Na-save ang bagong ayos.';

  @override
  String get moveLeft => 'Ilipat pakaliwa';

  @override
  String get moveRight => 'Ilipat pakanan';

  @override
  String get reorderHint =>
      'Pindutin nang matagal ang libro at i-drag para ilipat ng puwesto, o gamitin ang mga arrow.';

  @override
  String get addConfirm => 'Idagdag';

  @override
  String friendsFollowersCount(int count) {
    return 'Mga follower ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'Wala pang nagfa-follow sa iyo. Ibahagi ang @username mo sa mga kaibigan!';

  @override
  String get newFollowersTitle => 'Mga bagong follower';

  @override
  String get followBack => 'I-follow pabalik';

  @override
  String get newFollowersSeen => 'Sige';

  @override
  String followedYouWhen(String when) {
    return 'Nag-follow sa iyo · $when';
  }

  @override
  String get settingsFont => 'Font';

  @override
  String get fontDefault => 'Default';

  @override
  String get settingsTextSize => 'Laki ng text';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample =>
      'Lumalago ang pinakamagagandang kuwento isang pahina sa bawat pagkakataon.';

  @override
  String get settingsTextSmaller => 'Mas maliit na text';

  @override
  String get settingsTextLarger => 'Mas malaking text';

  @override
  String get settingsResetAppearance => 'Ibalik sa default ang itsura';

  @override
  String get settingsResetDone => 'Bumalik sa default ang itsura.';

  @override
  String get settingsDefaultPlant => 'Default na halaman';

  @override
  String get settingsDefaultPlantHint => 'Napili na pagbukas mo ng timer.';

  @override
  String get settingsFinishAlert => 'Tunog at vibration';

  @override
  String get settingsFinishAlertHint =>
      'Isang malambot na tunog kapag lumaki nang buo ang halaman mo.';

  @override
  String get settingsHelpAbout => 'Tulong at tungkol';

  @override
  String get settingsReplayTutorial => 'Ulitin ang tutorial';

  @override
  String get settingsHelpHint => 'Maiikling sagot sa mga karaniwang tanong';

  @override
  String settingsAbout(String appName) {
    return 'Tungkol sa $appName';
  }

  @override
  String aboutVersion(String version) {
    return 'Bersyon $version';
  }

  @override
  String get aboutDescription =>
      'Isang maaliwalas na reading tracker: mga istante para sa libro mo, hardin na lumalaki habang nagbabasa ka, at mga kaibigang mapagbabahagian.';

  @override
  String get aboutCourse => 'Ginawa para sa kursong Mobile Development.';

  @override
  String get aboutMembers => 'Mga miyembro ng grupo';

  @override
  String get helpIntro =>
      'Maiikling sagot sa mga karaniwang tanong. I-tap ang paksa para buksan.';

  @override
  String get helpFocusGarden => 'Pokus at hardin';

  @override
  String get helpStillStuck => 'Gusto mo bang makita ulit ang welcome tour?';

  @override
  String get helpShelvesQ1 => 'Ano ang tatlong istante?';

  @override
  String get helpShelvesA1 =>
      'Ang Binabasa ay ang hawak mo ngayon, ang Gustong basahin ay ang wish list mo, at ang Nabasa na ay lahat ng natapos mo.';

  @override
  String get helpShelvesQ2 => 'Paano ilipat ang libro sa ibang istante?';

  @override
  String get helpShelvesA2 =>
      'I-tap ang libro, saka piliin ang Gustong basahin, Binabasa o Nabasa na sa itaas. Puwede mo itong i-undo agad.';

  @override
  String get helpShelvesQ3 => 'Puwede ko bang baguhin ang ayos ng mga libro?';

  @override
  String get helpShelvesA3 =>
      'Oo. Pindutin nang matagal ang libro at i-drag (o i-drag lang gamit ang mouse). Gumagana rin ang mga arrow sa \"Tingnan lahat\".';

  @override
  String get helpAddingQ1 => 'Paano magdagdag ng libro?';

  @override
  String get helpAddingA1 =>
      'I-tap ang \"Magdagdag ng libro\", i-type ang pamagat, may-akda o ISBN, i-tap ang resulta, pumili ng istante at i-tap ang Idagdag.';

  @override
  String get helpAddingQ2 => 'Wala sa paghahanap ang libro ko.';

  @override
  String get helpAddingA2 =>
      'I-tap ang \"Hindi mahanap? Idagdag nang mano-mano\" at i-type ang pamagat. Opsyonal ang may-akda at pahina.';

  @override
  String get helpAddingQ3 => 'Paano i-rate o gawing paborito ang libro?';

  @override
  String get helpAddingA3 =>
      'Buksan ang libro at i-tap ang mga bituin (kaliwang kalahati para sa kalahating bituin) o ang puso.';

  @override
  String get helpFocusQ1 => 'Paano gumagana ang focus timer?';

  @override
  String get helpFocusA1 =>
      'Pumili ng libro mula sa Binabasa, ng panimulang pahina at ng halaman, saka i-tap ang Simulan. Lumalaki ang halaman habang nagbabasa ka.';

  @override
  String get helpFocusQ2 => 'Paano kung huminto ako nang maaga?';

  @override
  String get helpFocusA2 =>
      'Walang masamang mangyayari. Mapupunta sa hardin ang halaman sa laking naabot nito, at mase-save ang pahina mo.';

  @override
  String get helpFocusQ3 => 'Tuloy ba ang timer kapag umalis ako?';

  @override
  String get helpFocusA3 =>
      'Oo, kahit isara mo ang page. Ibabalik ka ng button na \"Tumatakbo ang pokus\" sa itaas.';

  @override
  String get helpProfileQ1 => 'Paano pumili ng 4 na paboritong libro?';

  @override
  String get helpProfileA1 =>
      'Sa profile mo, i-tap ang bakanteng puwesto o I-edit, pumili ng libro at i-drag para iayos.';

  @override
  String get helpProfileQ2 => 'Ano ang \"Kamakailang nabasa\"?';

  @override
  String get helpProfileA2 =>
      'Ang huling 4 na librong inilipat mo sa Nabasa na, kasama ang mga bituin mo.';

  @override
  String get helpFriendsQ1 => 'Paano maghanap ng kaibigan?';

  @override
  String get helpFriendsA1 =>
      'I-type ang @username niya (o ang mga unang titik) sa \"Maghanap ng kaibigan\" at i-tap ang I-follow.';

  @override
  String get helpFriendsQ2 => 'Ano ang lumalabas sa feed?';

  @override
  String get helpFriendsA2 =>
      'Kapag ang mga fina-follow mo ay nagsimula o natapos ng libro, nag-rate o nagparaborito nito, o nagbasa nang 5 minuto o higit pa.';

  @override
  String get helpFriendsQ3 =>
      'Bakit hindi ko magamit ang Mga kaibigan bilang bisita?';

  @override
  String get helpFriendsA3 =>
      'Kailangan ng tunay na profile para mahanap ka ng mga kaibigan. Gumawa ng account at kasama mo ang mga libro mo.';

  @override
  String get helpSettingsQ1 => 'Puwede bang palakihin ang text?';

  @override
  String get helpSettingsA1 =>
      'Oo. Sa Settings, igalaw ang slider na Laki ng text. Ipinapakita agad ng halimbawang pangungusap ang bagong laki.';

  @override
  String get helpSettingsQ2 => 'Paano palitan ang wika?';

  @override
  String get helpSettingsA2 =>
      'I-tap ang watawat sa Settings o sa sign-in page at piliin ang wika mo.';

  @override
  String get helpAccountQ1 =>
      'Ano ang mangyayari sa mga libro ko bilang bisita?';

  @override
  String get helpAccountA1 =>
      'Naka-save ang mga ito online, pero sa guest account lang ng browser na ito. Gumawa ng account para manatiling ligtas.';

  @override
  String get helpAccountQ2 => 'Paano mag-log out?';

  @override
  String get helpAccountA2 =>
      'I-tap ang avatar mo sa kanang itaas, saka ang Mag-log out.';

  @override
  String get onboardingSkip => 'Laktawan';

  @override
  String get onboardingStart => 'Magsimula';

  @override
  String onboardingStep(int current, int total) {
    return 'Hakbang $current ng $total';
  }

  @override
  String get onboarding1Title => 'Ang mga libro mo, nasa istante';

  @override
  String get onboarding1Body =>
      'Magdagdag ng libro sa ilang tap at makita ito sa istanteng Binabasa, Gustong basahin o Nabasa na.';

  @override
  String get onboarding2Title => 'Magpalaki ng halaman habang nagbabasa';

  @override
  String get onboarding2Body =>
      'Simulan ang focus timer, pumili ng bulaklak, palumpong o puno, at panoorin itong lumaki. Napupunta sa hardin mo ang bawat halaman.';

  @override
  String get onboarding3Title => 'I-follow ang mga kaibigan mo';

  @override
  String get onboarding3Body =>
      'Tingnan kung ano ang sinisimulan, tinatapos at minamahal ng mga kaibigan mo, at ibahagi ang sarili mong binabasa.';

  @override
  String tourProgress(int current, int total) {
    return '$current sa $total';
  }

  @override
  String get tourBack => 'Bumalik';

  @override
  String get tourDone => 'Tapos na';

  @override
  String get tourAddTitle => 'Magdagdag ng libro';

  @override
  String get tourAddBody =>
      'Magsimula rito: maghanap ayon sa pamagat, may-akda o ISBN at ilagay ang libro sa isang istante.';

  @override
  String get tourShelvesTitle => 'Ang iyong mga istante';

  @override
  String get tourShelvesBody =>
      'Binabasa, Gustong basahin at Nabasa na. I-tap ang libro para buksan, i-rate o ilipat.';

  @override
  String get tourHelpTitle => 'Tulong sa bawat screen';

  @override
  String get tourHelpBody =>
      'May tanong? Ipinapaliwanag ng button na ? ang screen na nasa iyo.';

  @override
  String get tourAccountTitle => 'Ang iyong account';

  @override
  String get tourAccountBody =>
      'I-tap ang iyong larawan para makita ang account, gumawa ng isa o mag-log out.';

  @override
  String get tourFocusTitle => 'Magbasa at magtanim';

  @override
  String get tourFocusBody =>
      'Pumili ng libro at halaman, saka i-tap ang Simulan. Lumalaki ang halaman habang nagbabasa ka.';

  @override
  String get tourGardenTitle => 'Ang iyong hardin';

  @override
  String get tourGardenBody =>
      'Bawat pagbabasa ay nag-iiwan ng halaman dito, kasama ang minuto mo ngayong linggo.';

  @override
  String get tourFriendsTitle => 'Mga kaibigan';

  @override
  String get tourFriendsBody =>
      'Hanapin ang mga kaibigan sa @username, i-follow sila at tingnan ang binabasa nila.';

  @override
  String get tourFriendsGuestBody =>
      'Kailangan ng account para sa mga kaibigan. Gumawa rito, at sasama ang mga libro mo.';

  @override
  String get tourProfileTitle => 'Ang iyong profile';

  @override
  String get tourProfileBody =>
      'Piliin ang 4 na paborito mong libro at tingnan ang huli mong nabasa.';

  @override
  String get tourSettingsTitle => 'Ayon sa gusto mo';

  @override
  String get tourSettingsBody =>
      'Palitan ang tema, kulay, font at laki ng teksto.';

  @override
  String get tourReplayTitle => 'Ulitin ito';

  @override
  String get tourReplayBody =>
      'Mauulit mo ang tour na ito anumang oras mula rito. Masayang pagbabasa!';
}
