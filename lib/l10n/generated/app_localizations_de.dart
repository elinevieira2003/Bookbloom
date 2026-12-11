// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTagline => 'Lass dein Lesen wachsen, Seite für Seite.';

  @override
  String get navShelves => 'Regale';

  @override
  String get navFocus => 'Fokus';

  @override
  String get navFriends => 'Freunde';

  @override
  String get navProfile => 'Profil';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get helpTooltip => 'Hilfe';

  @override
  String get accountTooltip => 'Konto';

  @override
  String get helpTitle => 'Hilfe';

  @override
  String get accountGuest => 'Gast';

  @override
  String get accountGuestInfo =>
      'Gast: Deine Daten sind nur im Konto dieses Geräts gespeichert. Erstelle ein Konto, um sie zu sichern.';

  @override
  String get close => 'Schließen';

  @override
  String get settingsAppearance => 'Aussehen';

  @override
  String get settingsThemeMode => 'Design';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get settingsColorTheme => 'App-Farben';

  @override
  String get colorBrown => 'Braun';

  @override
  String get colorWine => 'Weinrot';

  @override
  String get colorPetrol => 'Petrolblau';

  @override
  String get colorRust => 'Rost';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get backTooltip => 'Zurück';

  @override
  String get loginModeSignIn => 'Anmelden';

  @override
  String get loginModeCreate => 'Konto erstellen';

  @override
  String get loginEmail => 'E-Mail';

  @override
  String get loginPassword => 'Passwort';

  @override
  String get loginConfirmPassword => 'Passwort bestätigen';

  @override
  String get loginShowPassword => 'Passwort anzeigen';

  @override
  String get loginHidePassword => 'Passwort verbergen';

  @override
  String get loginForgotPassword => 'Passwort vergessen?';

  @override
  String get loginGoogle => 'Mit Google fortfahren';

  @override
  String get loginGuest => 'Ohne Konto fortfahren';

  @override
  String get loginOr => 'oder';

  @override
  String loginMadeBy(String members) {
    return 'Erstellt von: $members';
  }

  @override
  String get loginBackToApp => 'Zurück zur App';

  @override
  String get loginUpgradeHint =>
      'Erstelle ein Konto, um deine Bücher zu sichern. Alles, was du als Gast hinzugefügt hast, kommt mit.';

  @override
  String get loginDemoMode =>
      'Demomodus: Firebase ist noch nicht verbunden, Konten bleiben also nur bis zum Neuladen der Seite.';

  @override
  String get loginSignInInstead => 'Stattdessen anmelden';

  @override
  String get validationEmail =>
      'Gib eine gültige E-Mail ein, z. B. name@beispiel.de.';

  @override
  String get validationPasswordEmpty => 'Gib dein Passwort ein.';

  @override
  String get validationPasswordShort => 'Verwende mindestens 6 Zeichen.';

  @override
  String get validationPasswordMismatch =>
      'Die Passwörter stimmen nicht überein.';

  @override
  String get errInvalidEmail =>
      'Diese E-Mail sieht nicht richtig aus. Prüfe sie auf Tippfehler.';

  @override
  String get errWrongCredentials => 'E-Mail oder Passwort ist falsch.';

  @override
  String get errEmailInUse => 'Mit dieser E-Mail gibt es schon ein Konto.';

  @override
  String get errWeakPassword =>
      'Wähle ein stärkeres Passwort (mindestens 6 Zeichen).';

  @override
  String get errNetwork =>
      'Keine Internetverbindung. Prüfe sie und versuche es erneut.';

  @override
  String get errTooManyRequests =>
      'Zu viele Versuche. Warte eine Minute und versuche es erneut.';

  @override
  String get errUserDisabled => 'Dieses Konto wurde deaktiviert.';

  @override
  String get errPopupBlocked =>
      'Dein Browser hat das Google-Fenster blockiert. Erlaube Pop-ups und versuche es erneut.';

  @override
  String get errProviderDisabled =>
      'Diese Anmeldeart ist gerade nicht verfügbar.';

  @override
  String get errUnknown =>
      'Etwas ist schiefgelaufen. Bitte versuche es erneut.';

  @override
  String get resetTitle => 'Passwort zurücksetzen';

  @override
  String get resetBody =>
      'Wir schicken dir einen Link per E-Mail, um ein neues Passwort zu wählen.';

  @override
  String get resetSend => 'Link senden';

  @override
  String resetSent(String email) {
    return 'Schau in dein Postfach: Wir haben einen Link an $email geschickt.';
  }

  @override
  String get cancel => 'Abbrechen';

  @override
  String get welcomeSignedIn => 'Willkommen! Du bist angemeldet.';

  @override
  String get guestLinkedMessage =>
      'Konto erstellt. Deine Gast-Bücher sind darin sicher.';

  @override
  String get guestNotMergedMessage =>
      'Du bist in deinem bestehenden Konto. Als Gast hinzugefügte Bücher wurden nicht übernommen.';

  @override
  String get usernameTitle => 'Wähle deinen @Nutzernamen';

  @override
  String get usernameBody =>
      'So finden dich Freunde. Verwende 3–20 Kleinbuchstaben, Ziffern oder _.';

  @override
  String get usernameLabel => 'Nutzername';

  @override
  String get usernameChecking => 'Wird geprüft…';

  @override
  String get usernameAvailable => 'Verfügbar!';

  @override
  String get usernameTaken => 'Schon vergeben. Probier einen anderen.';

  @override
  String get usernameInvalid =>
      'Verwende 3–20 Kleinbuchstaben, Ziffern oder _.';

  @override
  String get usernameCheckFailed =>
      'Wir konnten das gerade nicht prüfen. Versuch es erneut.';

  @override
  String get usernameContinue => 'Weiter';

  @override
  String get accountSignInOrCreate => 'Konto erstellen / Anmelden';

  @override
  String get accountLogOut => 'Abmelden';

  @override
  String get logoutGuestTitle => 'Vom Gastkonto abmelden?';

  @override
  String get logoutGuestBody =>
      'Gast-Bücher lassen sich nach dem Abmelden nicht wiederherstellen. Erstelle vorher ein Konto, um sie zu behalten.';

  @override
  String get logoutGuestConfirm => 'Abmelden und Daten verlieren';

  @override
  String get languagePickerTitle => 'Wähle deine Sprache';

  @override
  String get languageSearch => 'Sprachen suchen';

  @override
  String get languageNoResults => 'Keine Sprache gefunden.';

  @override
  String get languageButtonTooltip => 'Sprache ändern';

  @override
  String get loadingLabel => 'Wird geladen…';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get loadError =>
      'Das konnten wir gerade nicht laden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get shelfWant => 'Will ich lesen';

  @override
  String get shelfReading => 'Lese ich';

  @override
  String get shelfRead => 'Gelesen';

  @override
  String get unknownAuthor => 'Unbekannter Autor';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title von $author, $status, $percent %';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bücher',
      one: '1 Buch',
      zero: 'Keine Bücher',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Alle ansehen';

  @override
  String get emptyReading =>
      'Dein Regal ist leer – füge das Buch hinzu, das du gerade liest.';

  @override
  String get emptyWant =>
      'Noch keine Bücher für später. Füge eines hinzu, das du gern lesen würdest.';

  @override
  String get emptyRead => 'Fertige Bücher ruhen hier. Du schaffst das!';

  @override
  String get emptyShelfGeneric => 'Dieses Regal ist vorerst leer.';

  @override
  String get addBook => 'Buch hinzufügen';

  @override
  String get favorite => 'Zu Favoriten hinzufügen';

  @override
  String get unfavorite => 'Aus Favoriten entfernen';

  @override
  String get ratingLabel => 'Deine Bewertung';

  @override
  String get notRated => 'Noch nicht bewertet';

  @override
  String ratingValue(String value) {
    return '$value von 5 Sternen';
  }

  @override
  String get searchHint => 'Titel, Autor oder ISBN';

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'Alle';

  @override
  String get addManually => 'Nicht gefunden? Von Hand hinzufügen';

  @override
  String get searchIntro =>
      'Gib einen Titel, Autor oder eine ISBN ein, um dein Buch zu finden.';

  @override
  String get searchError =>
      'Die Suche klappt gerade nicht. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String searchNoResults(String query) {
    return 'Keine Bücher für „$query“ gefunden.';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seiten',
      one: '1 Seite',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '„$title“ steht jetzt im Regal $shelf.';
  }

  @override
  String get undo => 'Rückgängig';

  @override
  String get saveError =>
      'Das konnten wir nicht speichern. Bitte versuche es erneut.';

  @override
  String get addToShelfTitle => 'Ins Regal stellen';

  @override
  String get addOptional => 'Optional: bewerten oder als Favorit markieren';

  @override
  String get addManuallyTitle => 'Buch von Hand hinzufügen';

  @override
  String get fieldTitle => 'Titel';

  @override
  String get validationTitle => 'Bitte gib den Titel ein.';

  @override
  String get fieldAuthorOptional => 'Autor (optional)';

  @override
  String get fieldPagesOptional => 'Seitenzahl (optional)';

  @override
  String get next => 'Weiter';

  @override
  String get save => 'Speichern';

  @override
  String get bookDetailsTitle => 'Buch';

  @override
  String get bookNotFound =>
      'Wir konnten dieses Buch nicht finden. Vielleicht wurde es entfernt.';

  @override
  String get backToShelves => 'Zurück zu meinen Regalen';

  @override
  String movedToShelf(String shelf) {
    return 'Verschoben nach $shelf.';
  }

  @override
  String get removedFavorite => 'Aus Favoriten entfernt.';

  @override
  String deletedBook(String title) {
    return '„$title“ wurde entfernt.';
  }

  @override
  String get shelfLabel => 'Regal';

  @override
  String get removeRating => 'Bewertung entfernen';

  @override
  String get deleteBook => 'Dieses Buch entfernen';

  @override
  String get progressLabel => 'Fortschritt';

  @override
  String pageOnly(int page) {
    return 'Seite $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'Seite $page von $total';
  }

  @override
  String get editPage => 'Bearbeiten';

  @override
  String get startFocus => 'Fokus-Sitzung starten';

  @override
  String get sessionsTitle => 'Lesesitzungen';

  @override
  String get sessionsEmpty => 'Noch keine Fokus-Sitzungen für dieses Buch.';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Min.',
      one: '1 Min.',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seiten gelesen',
      one: '1 Seite gelesen',
      zero: 'keine Seiten',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'Auf welcher Seite bist du?';

  @override
  String get pageNumber => 'Seite';

  @override
  String get validationPage => 'Bitte gib eine Seitenzahl ein.';

  @override
  String validationPageMax(int max) {
    return 'Dieses Buch hat $max Seiten.';
  }

  @override
  String get helpAdding => 'Bücher hinzufügen';

  @override
  String get focusTimerTab => 'Timer';

  @override
  String get focusGardenTab => 'Mein Garten';

  @override
  String get focusWhatReading => 'Was liest du gerade?';

  @override
  String get focusNoReading =>
      'Noch nichts im Regal „Lese ich“. Wähle ein Buch, das du lesen willst, und wir stellen es dorthin.';

  @override
  String get focusNoBooks =>
      'Füge zuerst ein Buch hinzu und lass dann beim Lesen eine Pflanze wachsen.';

  @override
  String get focusStartReading => 'Lesen beginnen';

  @override
  String get focusStartPage => 'Startseite';

  @override
  String get focusChoosePlant => 'Wähle deine Pflanze';

  @override
  String get plantFlower => 'Blume';

  @override
  String get plantBush => 'Strauch';

  @override
  String get plantTree => 'Baum';

  @override
  String get focusStart => 'Starten';

  @override
  String get focusPause => 'Pause';

  @override
  String get focusResume => 'Fortsetzen';

  @override
  String get focusFinish => 'Beenden';

  @override
  String get focusPaused => 'Pausiert';

  @override
  String get focusFullyGrown => 'Ausgewachsen! Lies weiter, so lange du magst.';

  @override
  String get focusFinishTitle => 'Auf welcher Seite hast du aufgehört?';

  @override
  String get focusPlanted => 'In deinem Garten gepflanzt!';

  @override
  String get focusMarkReadTitle => 'Du hast die letzte Seite erreicht!';

  @override
  String get focusMarkRead => 'Als gelesen markieren';

  @override
  String get focusNotNow => 'Nicht jetzt';

  @override
  String get focusRunningPill => 'Fokus läuft';

  @override
  String get focusRunningTooltip => 'Zurück zu deinem Fokus-Timer';

  @override
  String get gardenEmpty =>
      'Dein Garten wartet. Beende eine Fokus-Sitzung, um deinen ersten Spross zu pflanzen.';

  @override
  String get gardenThisWeek => 'Diese Woche';

  @override
  String get gardenGrown => 'Ausgewachsen';

  @override
  String get plantComplete => 'Ausgewachsen';

  @override
  String get plantPartial =>
      'Wächst noch: ein kleiner Spross, auf den du stolz sein kannst';

  @override
  String plantGrowTime(int minutes) {
    return '$minutes Min. zum Wachsen';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Minuten bis ausgewachsen',
      one: 'Noch 1 Minute bis ausgewachsen',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'Bitte gib Seite $min oder später ein.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return '„$title“ ins Regal „Gelesen“ stellen?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, zu $percent % gewachsen';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'Lesezeit $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant vom $date, $book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pflanzen',
      one: '1 Pflanze',
      zero: 'Noch keine Pflanzen',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'Dieses Jahr gelesen';

  @override
  String get profileTotalRead => 'Gelesene Bücher';

  @override
  String get profileHoursFocused => 'Fokus-Stunden';

  @override
  String get profileFavorites => 'Lieblingsbücher';

  @override
  String get profileEdit => 'Bearbeiten';

  @override
  String get profileAddFavorite => 'Lieblingsbuch hinzufügen';

  @override
  String get profileEmptySlot => 'Leerer Platz';

  @override
  String get profileRecentlyRead => 'Zuletzt gelesen';

  @override
  String get profileNoRecent => 'Noch keine fertigen Bücher.';

  @override
  String get profileNoFavoritesOther => 'Noch keine Favoriten gewählt.';

  @override
  String get profileGuestCard =>
      'Erstelle ein Konto für ein öffentliches Profil, um Freunden zu folgen und deine Lieblingsbücher zu zeigen. Deine Bücher kommen mit.';

  @override
  String get createAccountButton => 'Konto erstellen';

  @override
  String get favoritesEditorTitle => 'Deine 4 Lieblingsbücher';

  @override
  String get favoritesEditorHint =>
      'Ziehe oder nutze die Pfeile, um die Reihenfolge zu ändern.';

  @override
  String get favoritesPickTitle => 'Favorit wählen';

  @override
  String get favoritesSearchHint => 'Deine Bücher durchsuchen';

  @override
  String get favoritesNoBooks =>
      'Füge zuerst Bücher zu deinen Regalen hinzu und wähle dann hier deine Favoriten.';

  @override
  String get favoritesNoMatch => 'Kein Buch passt dazu.';

  @override
  String get favoritesAdd => 'Buch hinzufügen';

  @override
  String get favoritesSaved => 'Favoriten gespeichert';

  @override
  String get moveUp => 'Nach oben';

  @override
  String get moveDown => 'Nach unten';

  @override
  String get removeFavorite => 'Aus Favoriten entfernen';

  @override
  String get follow => 'Folgen';

  @override
  String get followingButton => 'Folge ich';

  @override
  String get friendsSearchHint => 'Freunde per @Nutzername oder Name finden';

  @override
  String get friendsNoResults =>
      'Niemand gefunden. Prüfe den @Nutzernamen und versuche es erneut.';

  @override
  String get friendsFollowingEmpty => 'Du folgst noch niemandem.';

  @override
  String get friendsFeedTitle => 'Was deine Freunde lesen';

  @override
  String get friendsFeedEmpty => 'Folge Freunden, um zu sehen, was sie lesen.';

  @override
  String get friendsFeedQuiet =>
      'Deine Freunde haben noch nichts geteilt. Schau bald wieder vorbei!';

  @override
  String get friendsFind => 'Freunde finden';

  @override
  String get friendsGuestTitle => 'Für Freunde brauchst du ein Konto';

  @override
  String get friendsGuestBody =>
      'Um Freunden zu folgen und deine Lektüre zu teilen, brauchst du ein öffentliches Profil. Erstelle ein Konto, deine Gast-Bücher kommen mit.';

  @override
  String get friendsYou => 'Du';

  @override
  String get timeJustNow => 'gerade eben';

  @override
  String get timeYesterday => 'gestern';

  @override
  String profileNotFound(String username) {
    return 'Wir konnten @$username nicht finden.';
  }

  @override
  String followedMessage(String name) {
    return 'Du folgst jetzt $name.';
  }

  @override
  String unfollowedMessage(String name) {
    return 'Du folgst $name nicht mehr.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'Folge ich ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name hat angefangen, $title zu lesen';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name hat $title beendet';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name hat $title als Favorit markiert';
  }

  @override
  String activityRated(String name, String title) {
    return '$name hat $title bewertet';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name hat $minutes Min. in $title gelesen';
  }

  @override
  String timeMinutesAgo(int count) {
    return 'vor $count Min.';
  }

  @override
  String timeHoursAgo(int count) {
    return 'vor $count Std.';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Tagen',
      one: 'vor 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'Favorit $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours Std.';
  }

  @override
  String get shelfOrderSaved => 'Neue Reihenfolge gespeichert.';

  @override
  String get moveLeft => 'Nach links';

  @override
  String get moveRight => 'Nach rechts';

  @override
  String get reorderHint =>
      'Halte ein Buch gedrückt und ziehe es an einen neuen Platz, oder nutze die Pfeile.';

  @override
  String get addConfirm => 'Hinzufügen';

  @override
  String friendsFollowersCount(int count) {
    return 'Follower ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'Noch folgt dir niemand. Teile deinen @Nutzernamen mit deinen Freunden!';

  @override
  String get newFollowersTitle => 'Neue Follower';

  @override
  String get followBack => 'Zurückfolgen';

  @override
  String get newFollowersSeen => 'Verstanden';

  @override
  String followedYouWhen(String when) {
    return 'Folgt dir seit · $when';
  }

  @override
  String get settingsFont => 'Schriftart';

  @override
  String get fontDefault => 'Standard';

  @override
  String get settingsTextSize => 'Textgröße';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent %';
  }

  @override
  String get settingsTextSample =>
      'Die besten Geschichten wachsen Seite für Seite.';

  @override
  String get settingsTextSmaller => 'Kleinerer Text';

  @override
  String get settingsTextLarger => 'Größerer Text';

  @override
  String get settingsResetAppearance => 'Aussehen zurücksetzen';

  @override
  String get settingsResetDone => 'Das Aussehen ist wieder auf Standard.';

  @override
  String get settingsDefaultPlant => 'Standardpflanze';

  @override
  String get settingsDefaultPlantHint =>
      'Schon ausgewählt, wenn du den Timer öffnest.';

  @override
  String get settingsFinishAlert => 'Ton und Vibration';

  @override
  String get settingsFinishAlertHint =>
      'Ein sanfter Klang, wenn deine Pflanze ausgewachsen ist.';

  @override
  String get settingsHelpAbout => 'Hilfe & Info';

  @override
  String get settingsReplayTutorial => 'Tutorial erneut ansehen';

  @override
  String get settingsHelpHint => 'Kurze Antworten auf häufige Fragen';

  @override
  String settingsAbout(String appName) {
    return 'Über $appName';
  }

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutDescription =>
      'Ein gemütlicher Lese-Tracker: Regale für deine Bücher, ein Garten, der beim Lesen wächst, und Freunde zum Teilen.';

  @override
  String get aboutCourse => 'Erstellt für den Kurs Mobile Entwicklung.';

  @override
  String get aboutMembers => 'Gruppenmitglieder';

  @override
  String get helpIntro =>
      'Kurze Antworten auf häufige Fragen. Tippe auf ein Thema, um es zu öffnen.';

  @override
  String get helpFocusGarden => 'Fokus & Garten';

  @override
  String get helpStillStuck => 'Möchtest du die Einführung noch einmal sehen?';

  @override
  String get helpShelvesQ1 => 'Was sind die drei Regale?';

  @override
  String get helpShelvesA1 =>
      '„Lese ich“ ist, was du gerade liest, „Will ich lesen“ ist deine Wunschliste und „Gelesen“ ist alles, was du beendet hast.';

  @override
  String get helpShelvesQ2 => 'Wie stelle ich ein Buch in ein anderes Regal?';

  @override
  String get helpShelvesA2 =>
      'Tippe auf das Buch und wähle oben „Will ich lesen“, „Lese ich“ oder „Gelesen“. Du kannst es sofort rückgängig machen.';

  @override
  String get helpShelvesQ3 => 'Kann ich die Reihenfolge meiner Bücher ändern?';

  @override
  String get helpShelvesA3 =>
      'Ja. Halte ein Buch gedrückt und ziehe es (oder ziehe es einfach mit der Maus). Die Pfeile unter „Alle ansehen“ funktionieren auch.';

  @override
  String get helpAddingQ1 => 'Wie füge ich ein Buch hinzu?';

  @override
  String get helpAddingA1 =>
      'Tippe auf „Buch hinzufügen“, gib Titel, Autor oder ISBN ein, tippe auf das Ergebnis, wähle ein Regal und tippe auf Hinzufügen.';

  @override
  String get helpAddingQ2 => 'Mein Buch ist nicht in der Suche.';

  @override
  String get helpAddingA2 =>
      'Tippe auf „Nicht gefunden? Von Hand hinzufügen“ und gib den Titel ein. Autor und Seiten sind optional.';

  @override
  String get helpAddingQ3 => 'Wie bewerte oder favorisiere ich ein Buch?';

  @override
  String get helpAddingA3 =>
      'Öffne das Buch und tippe auf die Sterne (linke Hälfte für einen halben Stern) oder das Herz.';

  @override
  String get helpFocusQ1 => 'Wie funktioniert der Fokus-Timer?';

  @override
  String get helpFocusA1 =>
      'Wähle ein Buch aus „Lese ich“, deine Startseite und eine Pflanze und tippe auf Starten. Die Pflanze wächst, während du liest.';

  @override
  String get helpFocusQ2 => 'Was, wenn ich früher aufhöre?';

  @override
  String get helpFocusA2 =>
      'Nichts Schlimmes. Deine Pflanze kommt in der erreichten Größe in den Garten, und deine Seite wird gespeichert.';

  @override
  String get helpFocusQ3 => 'Läuft der Timer weiter, wenn ich gehe?';

  @override
  String get helpFocusA3 =>
      'Ja, auch wenn du die Seite schließt. Ein Knopf „Fokus läuft“ oben bringt dich zurück.';

  @override
  String get helpProfileQ1 => 'Wie wähle ich meine 4 Lieblingsbücher?';

  @override
  String get helpProfileA1 =>
      'Tippe in deinem Profil auf einen leeren Platz oder auf Bearbeiten, wähle Bücher und ziehe sie in die Reihenfolge.';

  @override
  String get helpProfileQ2 => 'Was ist „Zuletzt gelesen“?';

  @override
  String get helpProfileA2 =>
      'Die letzten 4 Bücher, die du nach „Gelesen“ verschoben hast, mit deinen Sternen.';

  @override
  String get helpFriendsQ1 => 'Wie finde ich einen Freund?';

  @override
  String get helpFriendsA1 =>
      'Gib den @Nutzernamen (oder nur die ersten Buchstaben) bei „Freunde finden“ ein und tippe auf Folgen.';

  @override
  String get helpFriendsQ2 => 'Was erscheint im Feed?';

  @override
  String get helpFriendsA2 =>
      'Wenn Leute, denen du folgst, ein Buch beginnen oder beenden, eines bewerten oder favorisieren, oder 5 Minuten oder länger lesen.';

  @override
  String get helpFriendsQ3 => 'Warum kann ich Freunde als Gast nicht nutzen?';

  @override
  String get helpFriendsA3 =>
      'Freunde brauchen ein echtes Profil, um dich zu finden. Erstelle ein Konto, und deine Bücher kommen mit.';

  @override
  String get helpSettingsQ1 => 'Kann ich den Text größer machen?';

  @override
  String get helpSettingsA1 =>
      'Ja. Bewege in den Einstellungen den Regler Textgröße. Der Beispielsatz zeigt die neue Größe sofort.';

  @override
  String get helpSettingsQ2 => 'Wie ändere ich die Sprache?';

  @override
  String get helpSettingsA2 =>
      'Tippe in den Einstellungen oder auf der Anmeldeseite auf die Flagge und wähle deine Sprache.';

  @override
  String get helpAccountQ1 => 'Was passiert mit meinen Büchern als Gast?';

  @override
  String get helpAccountA1 =>
      'Sie sind online gespeichert, aber nur im Gastkonto dieses Browsers. Erstelle ein Konto, um sie zu sichern.';

  @override
  String get helpAccountQ2 => 'Wie melde ich mich ab?';

  @override
  String get helpAccountA2 =>
      'Tippe oben rechts auf deinen Avatar und dann auf Abmelden.';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingStart => 'Los geht\'s';

  @override
  String onboardingStep(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String get onboarding1Title => 'Deine Bücher im Regal';

  @override
  String get onboarding1Body =>
      'Füge mit wenigen Tipps ein Buch hinzu und sieh es in deinem Regal „Lese ich“, „Will ich lesen“ oder „Gelesen“.';

  @override
  String get onboarding2Title => 'Lass beim Lesen Pflanzen wachsen';

  @override
  String get onboarding2Body =>
      'Starte den Fokus-Timer, wähle Blume, Strauch oder Baum und sieh zu, wie sie wächst. Jede Pflanze kommt in deinen Garten.';

  @override
  String get onboarding3Title => 'Folge deinen Freunden';

  @override
  String get onboarding3Body =>
      'Sieh, was deine Freunde beginnen, beenden und lieben, und teile deine eigene Lektüre.';

  @override
  String tourProgress(int current, int total) {
    return '$current von $total';
  }

  @override
  String get tourBack => 'Zurück';

  @override
  String get tourDone => 'Fertig';

  @override
  String get tourAddTitle => 'Buch hinzufügen';

  @override
  String get tourAddBody =>
      'Starte hier: Suche nach Titel, Autor oder ISBN und stell das Buch ins Regal.';

  @override
  String get tourShelvesTitle => 'Deine Regale';

  @override
  String get tourShelvesBody =>
      'Lese ich, Will ich lesen und Gelesen. Tippe auf ein Buch, um es zu öffnen, zu bewerten oder zu verschieben.';

  @override
  String get tourHelpTitle => 'Hilfe auf jeder Seite';

  @override
  String get tourHelpBody =>
      'Unsicher? Die ?-Taste erklärt die Seite, auf der du bist.';

  @override
  String get tourAccountTitle => 'Dein Konto';

  @override
  String get tourAccountBody =>
      'Tippe auf dein Bild, um dein Konto zu sehen, eins zu erstellen oder dich abzumelden.';

  @override
  String get tourFocusTitle => 'Lesen und pflanzen';

  @override
  String get tourFocusBody =>
      'Wähle ein Buch und eine Pflanze und tippe auf Start. Die Pflanze wächst, während du liest.';

  @override
  String get tourGardenTitle => 'Dein Garten';

  @override
  String get tourGardenBody =>
      'Jede Lesezeit hinterlässt hier eine Pflanze, mit deinen Minuten der Woche.';

  @override
  String get tourFriendsTitle => 'Freunde';

  @override
  String get tourFriendsBody =>
      'Finde Freunde per @Name, folge ihnen und sieh, was sie lesen.';

  @override
  String get tourFriendsGuestBody =>
      'Für Freunde brauchst du ein Konto. Erstelle hier eins, deine Bücher kommen mit.';

  @override
  String get tourProfileTitle => 'Dein Profil';

  @override
  String get tourProfileBody =>
      'Wähle deine 4 Lieblingsbücher und sieh, was du zuletzt gelesen hast.';

  @override
  String get tourSettingsTitle => 'Ganz nach deinem Geschmack';

  @override
  String get tourSettingsBody =>
      'Ändere Design, Farben, Schrift und Textgröße.';

  @override
  String get tourReplayTitle => 'Nochmal ansehen';

  @override
  String get tourReplayBody =>
      'Hier kannst du diese Tour jederzeit wiederholen. Viel Spaß beim Lesen!';
}
