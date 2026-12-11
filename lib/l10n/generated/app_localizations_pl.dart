// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTagline => 'Rozwijaj swoje czytanie, strona po stronie.';

  @override
  String get navShelves => 'Półki';

  @override
  String get navFocus => 'Skupienie';

  @override
  String get navFriends => 'Znajomi';

  @override
  String get navProfile => 'Profil';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get helpTooltip => 'Pomoc';

  @override
  String get accountTooltip => 'Konto';

  @override
  String get helpTitle => 'Pomoc';

  @override
  String get accountGuest => 'Gość';

  @override
  String get accountGuestInfo =>
      'Gość: Twoje dane są zapisane tylko na koncie tego urządzenia. Załóż konto, aby były bezpieczne.';

  @override
  String get close => 'Zamknij';

  @override
  String get settingsAppearance => 'Wygląd';

  @override
  String get settingsThemeMode => 'Motyw';

  @override
  String get themeSystem => 'Systemowy';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get settingsColorTheme => 'Kolory aplikacji';

  @override
  String get colorBrown => 'Brązowy';

  @override
  String get colorWine => 'Winny';

  @override
  String get colorPetrol => 'Morski';

  @override
  String get colorRust => 'Rdzawy';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get backTooltip => 'Wstecz';

  @override
  String get loginModeSignIn => 'Zaloguj się';

  @override
  String get loginModeCreate => 'Załóż konto';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginPassword => 'Hasło';

  @override
  String get loginConfirmPassword => 'Potwierdź hasło';

  @override
  String get loginShowPassword => 'Pokaż hasło';

  @override
  String get loginHidePassword => 'Ukryj hasło';

  @override
  String get loginForgotPassword => 'Nie pamiętasz hasła?';

  @override
  String get loginGoogle => 'Kontynuuj z Google';

  @override
  String get loginGuest => 'Kontynuuj bez konta';

  @override
  String get loginOr => 'lub';

  @override
  String loginMadeBy(String members) {
    return 'Autorzy: $members';
  }

  @override
  String get loginBackToApp => 'Wróć do aplikacji';

  @override
  String get loginUpgradeHint =>
      'Załóż konto, aby Twoje książki były bezpieczne. Wszystko, co dodałeś jako gość, zostanie z Tobą.';

  @override
  String get loginDemoMode =>
      'Tryb demo: Firebase nie jest jeszcze połączony, więc konta istnieją tylko do przeładowania strony.';

  @override
  String get loginSignInInstead => 'Zaloguj się zamiast tego';

  @override
  String get validationEmail => 'Wpisz poprawny e-mail, np. imie@przyklad.pl.';

  @override
  String get validationPasswordEmpty => 'Wpisz hasło.';

  @override
  String get validationPasswordShort => 'Użyj co najmniej 6 znaków.';

  @override
  String get validationPasswordMismatch => 'Hasła nie są takie same.';

  @override
  String get errInvalidEmail =>
      'Ten e-mail wygląda na błędny. Sprawdź literówki.';

  @override
  String get errWrongCredentials => 'Nieprawidłowy e-mail lub hasło.';

  @override
  String get errEmailInUse => 'Konto z tym e-mailem już istnieje.';

  @override
  String get errWeakPassword =>
      'Wybierz silniejsze hasło (co najmniej 6 znaków).';

  @override
  String get errNetwork =>
      'Brak internetu. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get errTooManyRequests =>
      'Zbyt wiele prób. Poczekaj minutę i spróbuj ponownie.';

  @override
  String get errUserDisabled => 'To konto zostało wyłączone.';

  @override
  String get errPopupBlocked =>
      'Przeglądarka zablokowała okno Google. Zezwól na wyskakujące okna i spróbuj ponownie.';

  @override
  String get errProviderDisabled =>
      'Ten sposób logowania jest teraz niedostępny.';

  @override
  String get errUnknown => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get resetTitle => 'Zresetuj hasło';

  @override
  String get resetBody =>
      'Wyślemy Ci e-mailem link do ustawienia nowego hasła.';

  @override
  String get resetSend => 'Wyślij link';

  @override
  String resetSent(String email) {
    return 'Sprawdź skrzynkę: wysłaliśmy link na $email.';
  }

  @override
  String get cancel => 'Anuluj';

  @override
  String get welcomeSignedIn => 'Witaj! Jesteś zalogowany.';

  @override
  String get guestLinkedMessage =>
      'Konto utworzone. Twoje książki z konta gościa są w nim bezpieczne.';

  @override
  String get guestNotMergedMessage =>
      'Jesteś na swoim istniejącym koncie. Książki dodane jako gość nie zostały do niego przeniesione.';

  @override
  String get usernameTitle => 'Wybierz swoją @nazwę';

  @override
  String get usernameBody =>
      'Po niej znajdą Cię znajomi. Użyj 3–20 małych liter, cyfr lub _.';

  @override
  String get usernameLabel => 'Nazwa użytkownika';

  @override
  String get usernameChecking => 'Sprawdzanie…';

  @override
  String get usernameAvailable => 'Dostępna!';

  @override
  String get usernameTaken => 'Już zajęta. Spróbuj innej.';

  @override
  String get usernameInvalid => 'Użyj 3–20 małych liter, cyfr lub _.';

  @override
  String get usernameCheckFailed =>
      'Nie udało się teraz sprawdzić. Spróbuj ponownie.';

  @override
  String get usernameContinue => 'Dalej';

  @override
  String get accountSignInOrCreate => 'Załóż konto / Zaloguj się';

  @override
  String get accountLogOut => 'Wyloguj się';

  @override
  String get logoutGuestTitle => 'Wylogować z konta gościa?';

  @override
  String get logoutGuestBody =>
      'Po wylogowaniu książek gościa nie da się odzyskać. Najpierw załóż konto, aby je zachować.';

  @override
  String get logoutGuestConfirm => 'Wyloguj i utrać dane';

  @override
  String get languagePickerTitle => 'Wybierz język';

  @override
  String get languageSearch => 'Szukaj języków';

  @override
  String get languageNoResults => 'Nie znaleziono języka.';

  @override
  String get languageButtonTooltip => 'Zmień język';

  @override
  String get loadingLabel => 'Ładowanie…';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get loadError =>
      'Nie udało się tego teraz wczytać. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get shelfWant => 'Chcę przeczytać';

  @override
  String get shelfReading => 'Czytam';

  @override
  String get shelfRead => 'Przeczytane';

  @override
  String get unknownAuthor => 'Nieznany autor';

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
      other: '$count książki',
      many: '$count książek',
      few: '$count książki',
      one: '1 książka',
      zero: 'Brak książek',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Zobacz wszystkie';

  @override
  String get emptyReading =>
      'Twoja półka jest pusta – dodaj książkę, którą teraz czytasz.';

  @override
  String get emptyWant =>
      'Nie masz jeszcze książek na później. Dodaj taką, którą chcesz przeczytać.';

  @override
  String get emptyRead => 'Tu odpoczną skończone książki. Dasz radę!';

  @override
  String get emptyShelfGeneric => 'Ta półka jest na razie pusta.';

  @override
  String get addBook => 'Dodaj książkę';

  @override
  String get favorite => 'Dodaj do ulubionych';

  @override
  String get unfavorite => 'Usuń z ulubionych';

  @override
  String get ratingLabel => 'Twoja ocena';

  @override
  String get notRated => 'Jeszcze bez oceny';

  @override
  String ratingValue(String value) {
    return '$value z 5 gwiazdek';
  }

  @override
  String get searchHint => 'Tytuł, autor lub ISBN';

  @override
  String get clearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'Wszystkie';

  @override
  String get addManually => 'Nie ma jej? Dodaj ręcznie';

  @override
  String get searchIntro =>
      'Wpisz tytuł, autora lub ISBN, aby znaleźć książkę.';

  @override
  String get searchError =>
      'Nie udało się teraz wyszukać. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String searchNoResults(String query) {
    return 'Brak książek dla „$query”.';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count strony',
      many: '$count stron',
      few: '$count strony',
      one: '1 strona',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '„$title” jest na półce $shelf.';
  }

  @override
  String get undo => 'Cofnij';

  @override
  String get saveError => 'Nie udało się zapisać. Spróbuj ponownie.';

  @override
  String get addToShelfTitle => 'Dodaj na półkę';

  @override
  String get addOptional => 'Opcjonalnie: oceń lub dodaj do ulubionych';

  @override
  String get addManuallyTitle => 'Dodaj książkę ręcznie';

  @override
  String get fieldTitle => 'Tytuł';

  @override
  String get validationTitle => 'Wpisz tytuł.';

  @override
  String get fieldAuthorOptional => 'Autor (opcjonalnie)';

  @override
  String get fieldPagesOptional => 'Liczba stron (opcjonalnie)';

  @override
  String get next => 'Dalej';

  @override
  String get save => 'Zapisz';

  @override
  String get bookDetailsTitle => 'Książka';

  @override
  String get bookNotFound =>
      'Nie znaleźliśmy tej książki. Mogła zostać usunięta.';

  @override
  String get backToShelves => 'Wróć do moich półek';

  @override
  String movedToShelf(String shelf) {
    return 'Przeniesiono na: $shelf.';
  }

  @override
  String get removedFavorite => 'Usunięto z ulubionych.';

  @override
  String deletedBook(String title) {
    return 'Usunięto „$title”.';
  }

  @override
  String get shelfLabel => 'Półka';

  @override
  String get removeRating => 'Usuń ocenę';

  @override
  String get deleteBook => 'Usuń tę książkę';

  @override
  String get progressLabel => 'Postęp';

  @override
  String pageOnly(int page) {
    return 'Strona $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'Strona $page z $total';
  }

  @override
  String get editPage => 'Edytuj';

  @override
  String get startFocus => 'Zacznij sesję skupienia';

  @override
  String get sessionsTitle => 'Sesje czytania';

  @override
  String get sessionsEmpty => 'Brak jeszcze sesji skupienia dla tej książki.';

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
      other: '$count strony przeczytane',
      many: '$count stron przeczytanych',
      few: '$count strony przeczytane',
      one: '1 strona przeczytana',
      zero: 'brak stron',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'Na której jesteś stronie?';

  @override
  String get pageNumber => 'Strona';

  @override
  String get validationPage => 'Wpisz numer strony.';

  @override
  String validationPageMax(int max) {
    return 'Ta książka ma $max stron.';
  }

  @override
  String get helpAdding => 'Dodawanie książek';

  @override
  String get focusTimerTab => 'Minutnik';

  @override
  String get focusGardenTab => 'Mój ogród';

  @override
  String get focusWhatReading => 'Co czytasz?';

  @override
  String get focusNoReading =>
      'Półka Czytam jest jeszcze pusta. Wybierz książkę, którą chcesz przeczytać, a przeniesiemy ją tam.';

  @override
  String get focusNoBooks =>
      'Najpierw dodaj książkę, a potem wróć, by wyhodować roślinę podczas czytania.';

  @override
  String get focusStartReading => 'Zacznij czytać';

  @override
  String get focusStartPage => 'Strona początkowa';

  @override
  String get focusChoosePlant => 'Wybierz roślinę';

  @override
  String get plantFlower => 'Kwiat';

  @override
  String get plantBush => 'Krzew';

  @override
  String get plantTree => 'Drzewo';

  @override
  String get focusStart => 'Start';

  @override
  String get focusPause => 'Pauza';

  @override
  String get focusResume => 'Wznów';

  @override
  String get focusFinish => 'Zakończ';

  @override
  String get focusPaused => 'Wstrzymano';

  @override
  String get focusFullyGrown => 'W pełni wyrosła! Czytaj, ile tylko chcesz.';

  @override
  String get focusFinishTitle => 'Na której stronie skończyłeś?';

  @override
  String get focusPlanted => 'Posadzono w Twoim ogrodzie!';

  @override
  String get focusMarkReadTitle => 'Dotarłeś do ostatniej strony!';

  @override
  String get focusMarkRead => 'Oznacz jako przeczytaną';

  @override
  String get focusNotNow => 'Nie teraz';

  @override
  String get focusRunningPill => 'Skupienie trwa';

  @override
  String get focusRunningTooltip => 'Wróć do minutnika';

  @override
  String get gardenEmpty =>
      'Twój ogród czeka. Zakończ sesję skupienia, aby posadzić pierwszy kiełek.';

  @override
  String get gardenThisWeek => 'W tym tygodniu';

  @override
  String get gardenGrown => 'Wyrośnięte';

  @override
  String get plantComplete => 'W pełni wyrosła';

  @override
  String get plantPartial =>
      'Wciąż rośnie: mały kiełek, z którego możesz być dumny';

  @override
  String plantGrowTime(int minutes) {
    return '$minutes min wzrostu';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze $count minuty do pełnego wzrostu',
      many: 'Jeszcze $count minut do pełnego wzrostu',
      few: 'Jeszcze $count minuty do pełnego wzrostu',
      one: 'Jeszcze 1 minuta do pełnego wzrostu',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'Wpisz stronę $min lub dalszą.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return 'Przenieść „$title” na półkę Przeczytane?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, wyrosła w $percent%';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'Czas czytania $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant z $date, $book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rośliny',
      many: '$count roślin',
      few: '$count rośliny',
      one: '1 roślina',
      zero: 'Brak roślin',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'Przeczytane w tym roku';

  @override
  String get profileTotalRead => 'Przeczytane książki';

  @override
  String get profileHoursFocused => 'Godziny skupienia';

  @override
  String get profileFavorites => 'Ulubione książki';

  @override
  String get profileEdit => 'Edytuj';

  @override
  String get profileAddFavorite => 'Dodaj ulubioną książkę';

  @override
  String get profileEmptySlot => 'Puste miejsce';

  @override
  String get profileRecentlyRead => 'Ostatnio przeczytane';

  @override
  String get profileNoRecent => 'Brak jeszcze skończonych książek.';

  @override
  String get profileNoFavoritesOther => 'Brak wybranych ulubionych.';

  @override
  String get profileGuestCard =>
      'Załóż konto, aby mieć publiczny profil, obserwować znajomych i pokazać ulubione książki. Twoje książki zostaną z Tobą.';

  @override
  String get createAccountButton => 'Załóż konto';

  @override
  String get favoritesEditorTitle => 'Twoje 4 ulubione książki';

  @override
  String get favoritesEditorHint =>
      'Przeciągnij lub użyj strzałek, aby zmienić kolejność.';

  @override
  String get favoritesPickTitle => 'Wybierz ulubioną';

  @override
  String get favoritesSearchHint => 'Szukaj w swoich książkach';

  @override
  String get favoritesNoBooks =>
      'Najpierw dodaj książki na półki, a potem wybierz tu ulubione.';

  @override
  String get favoritesNoMatch => 'Żadna książka nie pasuje.';

  @override
  String get favoritesAdd => 'Dodaj książkę';

  @override
  String get favoritesSaved => 'Zapisano ulubione';

  @override
  String get moveUp => 'W górę';

  @override
  String get moveDown => 'W dół';

  @override
  String get removeFavorite => 'Usuń z ulubionych';

  @override
  String get follow => 'Obserwuj';

  @override
  String get followingButton => 'Obserwujesz';

  @override
  String get friendsSearchHint => 'Znajdź znajomych po @nazwie lub imieniu';

  @override
  String get friendsNoResults =>
      'Nikogo nie znaleziono. Sprawdź @nazwę i spróbuj ponownie.';

  @override
  String get friendsFollowingEmpty => 'Nikogo jeszcze nie obserwujesz.';

  @override
  String get friendsFeedTitle => 'Co czytają Twoi znajomi';

  @override
  String get friendsFeedEmpty =>
      'Obserwuj znajomych, aby zobaczyć, co czytają.';

  @override
  String get friendsFeedQuiet =>
      'Twoi znajomi jeszcze nic nie udostępnili. Zajrzyj wkrótce!';

  @override
  String get friendsFind => 'Znajdź znajomych';

  @override
  String get friendsGuestTitle => 'Znajomi wymagają konta';

  @override
  String get friendsGuestBody =>
      'Aby obserwować znajomych i dzielić się lekturami, potrzebujesz publicznego profilu. Załóż konto, a książki gościa zostaną z Tobą.';

  @override
  String get friendsYou => 'Ty';

  @override
  String get timeJustNow => 'przed chwilą';

  @override
  String get timeYesterday => 'wczoraj';

  @override
  String profileNotFound(String username) {
    return 'Nie znaleźliśmy @$username.';
  }

  @override
  String followedMessage(String name) {
    return 'Obserwujesz $name.';
  }

  @override
  String unfollowedMessage(String name) {
    return 'Nie obserwujesz już $name.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'Obserwowani ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name zaczyna czytać $title';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name kończy $title';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name dodaje $title do ulubionych';
  }

  @override
  String activityRated(String name, String title) {
    return '$name ocenia $title';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name czyta $title przez $minutes min';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count min temu';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count godz. temu';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni temu',
      one: '1 dzień temu',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'Ulubiona $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours godz.';
  }

  @override
  String get shelfOrderSaved => 'Zapisano nową kolejność.';

  @override
  String get moveLeft => 'Przesuń w lewo';

  @override
  String get moveRight => 'Przesuń w prawo';

  @override
  String get reorderHint =>
      'Przytrzymaj książkę i przeciągnij ją na nowe miejsce albo użyj strzałek.';

  @override
  String get addConfirm => 'Dodaj';

  @override
  String friendsFollowersCount(int count) {
    return 'Obserwujący ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'Nikt Cię jeszcze nie obserwuje. Podaj znajomym swoją @nazwę!';

  @override
  String get newFollowersTitle => 'Nowi obserwujący';

  @override
  String get followBack => 'Obserwuj też';

  @override
  String get newFollowersSeen => 'Rozumiem';

  @override
  String followedYouWhen(String when) {
    return 'Obserwuje Cię · $when';
  }

  @override
  String get settingsFont => 'Czcionka';

  @override
  String get fontDefault => 'Domyślna';

  @override
  String get settingsTextSize => 'Rozmiar tekstu';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample =>
      'Najlepsze historie rosną strona po stronie.';

  @override
  String get settingsTextSmaller => 'Mniejszy tekst';

  @override
  String get settingsTextLarger => 'Większy tekst';

  @override
  String get settingsResetAppearance => 'Przywróć domyślny wygląd';

  @override
  String get settingsResetDone => 'Przywrócono domyślny wygląd.';

  @override
  String get settingsDefaultPlant => 'Domyślna roślina';

  @override
  String get settingsDefaultPlantHint =>
      'Wybrana od razu po otwarciu minutnika.';

  @override
  String get settingsFinishAlert => 'Dźwięk i wibracje';

  @override
  String get settingsFinishAlertHint =>
      'Delikatny dźwięk, gdy roślina w pełni wyrośnie.';

  @override
  String get settingsHelpAbout => 'Pomoc i informacje';

  @override
  String get settingsReplayTutorial => 'Obejrzyj samouczek ponownie';

  @override
  String get settingsHelpHint => 'Krótkie odpowiedzi na częste pytania';

  @override
  String settingsAbout(String appName) {
    return 'O aplikacji $appName';
  }

  @override
  String aboutVersion(String version) {
    return 'Wersja $version';
  }

  @override
  String get aboutDescription =>
      'Przytulny dziennik czytania: półki na książki, ogród, który rośnie, gdy czytasz, i znajomi, z którymi możesz się dzielić.';

  @override
  String get aboutCourse => 'Stworzone na zajęcia z programowania mobilnego.';

  @override
  String get aboutMembers => 'Członkowie grupy';

  @override
  String get helpIntro =>
      'Krótkie odpowiedzi na częste pytania. Dotknij tematu, aby go otworzyć.';

  @override
  String get helpFocusGarden => 'Skupienie i ogród';

  @override
  String get helpStillStuck => 'Chcesz jeszcze raz zobaczyć powitanie?';

  @override
  String get helpShelvesQ1 => 'Czym są trzy półki?';

  @override
  String get helpShelvesA1 =>
      'Czytam to książki, które masz teraz otwarte, Chcę przeczytać to lista życzeń, a Przeczytane to wszystko, co skończyłeś.';

  @override
  String get helpShelvesQ2 => 'Jak przenieść książkę na inną półkę?';

  @override
  String get helpShelvesA2 =>
      'Dotknij książki i wybierz u góry Chcę przeczytać, Czytam lub Przeczytane. Możesz to od razu cofnąć.';

  @override
  String get helpShelvesQ3 => 'Czy mogę zmienić kolejność książek?';

  @override
  String get helpShelvesA3 =>
      'Tak. Przytrzymaj książkę i przeciągnij ją (albo po prostu przeciągnij myszą). Strzałki w „Zobacz wszystkie” też działają.';

  @override
  String get helpAddingQ1 => 'Jak dodać książkę?';

  @override
  String get helpAddingA1 =>
      'Dotknij „Dodaj książkę”, wpisz tytuł, autora lub ISBN, dotknij wyniku, wybierz półkę i dotknij Dodaj.';

  @override
  String get helpAddingQ2 => 'Nie ma mojej książki w wynikach.';

  @override
  String get helpAddingA2 =>
      'Dotknij „Nie ma jej? Dodaj ręcznie” i wpisz tytuł. Autor i strony są opcjonalne.';

  @override
  String get helpAddingQ3 => 'Jak ocenić książkę lub dodać ją do ulubionych?';

  @override
  String get helpAddingA3 =>
      'Otwórz książkę i dotknij gwiazdek (lewa połowa to pół gwiazdki) lub serca.';

  @override
  String get helpFocusQ1 => 'Jak działa minutnik skupienia?';

  @override
  String get helpFocusA1 =>
      'Wybierz książkę z półki Czytam, stronę początkową i roślinę, a potem dotknij Start. Roślina rośnie, gdy czytasz.';

  @override
  String get helpFocusQ2 => 'A jeśli przerwę wcześniej?';

  @override
  String get helpFocusA2 =>
      'Nic złego się nie stanie. Roślina trafi do ogrodu w osiągniętym rozmiarze, a strona zostanie zapisana.';

  @override
  String get helpFocusQ3 => 'Czy minutnik działa, gdy wyjdę?';

  @override
  String get helpFocusA3 =>
      'Tak, nawet jeśli zamkniesz stronę. Przycisk „Skupienie trwa” u góry zabierze Cię z powrotem.';

  @override
  String get helpProfileQ1 => 'Jak wybrać 4 ulubione książki?';

  @override
  String get helpProfileA1 =>
      'Na profilu dotknij pustego miejsca lub Edytuj, wybierz książki i przeciągnij je w kolejności.';

  @override
  String get helpProfileQ2 => 'Co to jest „Ostatnio przeczytane”?';

  @override
  String get helpProfileA2 =>
      'Ostatnie 4 książki przeniesione na Przeczytane, z Twoimi gwiazdkami.';

  @override
  String get helpFriendsQ1 => 'Jak znaleźć znajomego?';

  @override
  String get helpFriendsA1 =>
      'Wpisz jego @nazwę (lub jej pierwsze litery) w „Znajdź znajomych” i dotknij Obserwuj.';

  @override
  String get helpFriendsQ2 => 'Co widać w aktualnościach?';

  @override
  String get helpFriendsA2 =>
      'Gdy obserwowane osoby zaczynają lub kończą książkę, oceniają ją lub dodają do ulubionych albo czytają 5 minut lub dłużej.';

  @override
  String get helpFriendsQ3 =>
      'Dlaczego jako gość nie mogę korzystać ze Znajomych?';

  @override
  String get helpFriendsA3 =>
      'Znajomi potrzebują prawdziwego profilu, aby Cię znaleźć. Załóż konto, a Twoje książki zostaną z Tobą.';

  @override
  String get helpSettingsQ1 => 'Czy mogę powiększyć tekst?';

  @override
  String get helpSettingsA1 =>
      'Tak. W Ustawieniach przesuń suwak Rozmiar tekstu. Przykładowe zdanie od razu pokaże nowy rozmiar.';

  @override
  String get helpSettingsQ2 => 'Jak zmienić język?';

  @override
  String get helpSettingsA2 =>
      'Dotknij flagi w Ustawieniach lub na stronie logowania i wybierz język.';

  @override
  String get helpAccountQ1 => 'Co dzieje się z moimi książkami jako gościa?';

  @override
  String get helpAccountA1 =>
      'Są zapisane online, ale tylko na koncie gościa w tej przeglądarce. Załóż konto, aby były bezpieczne.';

  @override
  String get helpAccountQ2 => 'Jak się wylogować?';

  @override
  String get helpAccountA2 =>
      'Dotknij awatara w prawym górnym rogu, a potem Wyloguj się.';

  @override
  String get onboardingSkip => 'Pomiń';

  @override
  String get onboardingStart => 'Zaczynamy';

  @override
  String onboardingStep(int current, int total) {
    return 'Krok $current z $total';
  }

  @override
  String get onboarding1Title => 'Twoje książki na półkach';

  @override
  String get onboarding1Body =>
      'Dodaj książkę kilkoma dotknięciami i zobacz ją na półce Czytam, Chcę przeczytać lub Przeczytane.';

  @override
  String get onboarding2Title => 'Hoduj rośliny podczas czytania';

  @override
  String get onboarding2Body =>
      'Włącz minutnik, wybierz kwiat, krzew lub drzewo i patrz, jak rośnie. Każda roślina trafia do Twojego ogrodu.';

  @override
  String get onboarding3Title => 'Obserwuj znajomych';

  @override
  String get onboarding3Body =>
      'Zobacz, co znajomi zaczynają, kończą i kochają, i dziel się swoimi lekturami.';

  @override
  String tourProgress(int current, int total) {
    return '$current z $total';
  }

  @override
  String get tourBack => 'Wstecz';

  @override
  String get tourDone => 'Gotowe';

  @override
  String get tourAddTitle => 'Dodaj książkę';

  @override
  String get tourAddBody =>
      'Zacznij tutaj: szukaj po tytule, autorze lub ISBN i postaw książkę na półce.';

  @override
  String get tourShelvesTitle => 'Twoje półki';

  @override
  String get tourShelvesBody =>
      'Czytam, Chcę przeczytać i Przeczytane. Dotknij książki, aby ją otworzyć, ocenić lub przenieść.';

  @override
  String get tourHelpTitle => 'Pomoc na każdym ekranie';

  @override
  String get tourHelpBody =>
      'Masz wątpliwości? Przycisk ? wyjaśnia ekran, na którym jesteś.';

  @override
  String get tourAccountTitle => 'Twoje konto';

  @override
  String get tourAccountBody =>
      'Dotknij zdjęcia, aby zobaczyć konto, założyć je lub się wylogować.';

  @override
  String get tourFocusTitle => 'Czytaj i hoduj roślinę';

  @override
  String get tourFocusBody =>
      'Wybierz książkę i roślinę, a potem dotknij Start. Roślina rośnie, gdy czytasz.';

  @override
  String get tourGardenTitle => 'Twój ogród';

  @override
  String get tourGardenBody =>
      'Każda sesja czytania zostawia tu roślinę, razem z minutami z tego tygodnia.';

  @override
  String get tourFriendsTitle => 'Znajomi';

  @override
  String get tourFriendsBody =>
      'Znajdź znajomych po @nazwie, obserwuj ich i zobacz, co czytają.';

  @override
  String get tourFriendsGuestBody =>
      'Znajomi wymagają konta. Załóż je tutaj, a twoje książki zostaną z tobą.';

  @override
  String get tourProfileTitle => 'Twój profil';

  @override
  String get tourProfileBody =>
      'Wybierz 4 ulubione książki i zobacz, co ostatnio przeczytałeś.';

  @override
  String get tourSettingsTitle => 'Po swojemu';

  @override
  String get tourSettingsBody =>
      'Zmień motyw, kolory, czcionkę i rozmiar tekstu.';

  @override
  String get tourReplayTitle => 'Zobacz ponownie';

  @override
  String get tourReplayBody =>
      'Możesz w każdej chwili powtórzyć tę wycieczkę stąd. Miłego czytania!';
}
