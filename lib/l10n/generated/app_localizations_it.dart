// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTagline =>
      'Fai crescere le tue letture, una pagina alla volta.';

  @override
  String get navShelves => 'Scaffali';

  @override
  String get navFocus => 'Focus';

  @override
  String get navFriends => 'Amici';

  @override
  String get navProfile => 'Profilo';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get helpTooltip => 'Aiuto';

  @override
  String get accountTooltip => 'Account';

  @override
  String get helpTitle => 'Aiuto';

  @override
  String get accountGuest => 'Ospite';

  @override
  String get accountGuestInfo =>
      'Ospite: i tuoi dati sono salvati solo nell\'account di questo dispositivo. Crea un account per tenerli al sicuro.';

  @override
  String get close => 'Chiudi';

  @override
  String get settingsAppearance => 'Aspetto';

  @override
  String get settingsThemeMode => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get settingsColorTheme => 'Colori dell\'app';

  @override
  String get colorBrown => 'Marrone';

  @override
  String get colorWine => 'Vino';

  @override
  String get colorPetrol => 'Blu petrolio';

  @override
  String get colorRust => 'Ruggine';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get backTooltip => 'Indietro';

  @override
  String get loginModeSignIn => 'Accedi';

  @override
  String get loginModeCreate => 'Crea account';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginConfirmPassword => 'Conferma password';

  @override
  String get loginShowPassword => 'Mostra password';

  @override
  String get loginHidePassword => 'Nascondi password';

  @override
  String get loginForgotPassword => 'Password dimenticata?';

  @override
  String get loginGoogle => 'Continua con Google';

  @override
  String get loginGuest => 'Continua senza account';

  @override
  String get loginOr => 'oppure';

  @override
  String loginMadeBy(String members) {
    return 'Realizzato da: $members';
  }

  @override
  String get loginBackToApp => 'Torna all\'app';

  @override
  String get loginUpgradeHint =>
      'Crea un account per tenere al sicuro i tuoi libri. Tutto ciò che hai aggiunto come ospite viene con te.';

  @override
  String get loginDemoMode =>
      'Modalità demo: Firebase non è ancora collegato, quindi gli account durano solo finché non ricarichi la pagina.';

  @override
  String get loginSignInInstead => 'Accedi invece';

  @override
  String get validationEmail =>
      'Inserisci un\'email valida, come nome@esempio.com.';

  @override
  String get validationPasswordEmpty => 'Inserisci la tua password.';

  @override
  String get validationPasswordShort => 'Usa almeno 6 caratteri.';

  @override
  String get validationPasswordMismatch => 'Le password non coincidono.';

  @override
  String get errInvalidEmail =>
      'Questa email non sembra corretta. Controlla eventuali errori.';

  @override
  String get errWrongCredentials => 'Email o password non corrette.';

  @override
  String get errEmailInUse => 'Esiste già un account con questa email.';

  @override
  String get errWeakPassword =>
      'Scegli una password più sicura (almeno 6 caratteri).';

  @override
  String get errNetwork =>
      'Nessuna connessione a internet. Controllala e riprova.';

  @override
  String get errTooManyRequests =>
      'Troppi tentativi. Aspetta un minuto e riprova.';

  @override
  String get errUserDisabled => 'Questo account è stato disattivato.';

  @override
  String get errPopupBlocked =>
      'Il browser ha bloccato la finestra di Google. Consenti i pop-up e riprova.';

  @override
  String get errProviderDisabled =>
      'Questo metodo di accesso non è disponibile al momento.';

  @override
  String get errUnknown => 'Qualcosa è andato storto. Riprova.';

  @override
  String get resetTitle => 'Reimposta la password';

  @override
  String get resetBody =>
      'Ti invieremo via email un link per scegliere una nuova password.';

  @override
  String get resetSend => 'Invia link';

  @override
  String resetSent(String email) {
    return 'Controlla la posta: abbiamo inviato un link a $email.';
  }

  @override
  String get cancel => 'Annulla';

  @override
  String get welcomeSignedIn => 'Benvenuto! Hai effettuato l\'accesso.';

  @override
  String get guestLinkedMessage =>
      'Account creato. I tuoi libri da ospite sono al sicuro.';

  @override
  String get guestNotMergedMessage =>
      'Sei nel tuo account esistente. I libri aggiunti come ospite non sono stati spostati.';

  @override
  String get usernameTitle => 'Scegli il tuo @nomeutente';

  @override
  String get usernameBody =>
      'Così ti troveranno gli amici. Usa da 3 a 20 lettere minuscole, numeri o _.';

  @override
  String get usernameLabel => 'Nome utente';

  @override
  String get usernameChecking => 'Verifica in corso…';

  @override
  String get usernameAvailable => 'Disponibile!';

  @override
  String get usernameTaken => 'Già in uso. Provane un altro.';

  @override
  String get usernameInvalid => 'Usa da 3 a 20 lettere minuscole, numeri o _.';

  @override
  String get usernameCheckFailed =>
      'Non siamo riusciti a verificare ora. Riprova.';

  @override
  String get usernameContinue => 'Continua';

  @override
  String get accountSignInOrCreate => 'Crea account / Accedi';

  @override
  String get accountLogOut => 'Esci';

  @override
  String get logoutGuestTitle => 'Uscire dall\'account ospite?';

  @override
  String get logoutGuestBody =>
      'I libri da ospite non si possono recuperare dopo l\'uscita. Crea prima un account per tenerli.';

  @override
  String get logoutGuestConfirm => 'Esci e perdi i dati';

  @override
  String get languagePickerTitle => 'Scegli la tua lingua';

  @override
  String get languageSearch => 'Cerca lingue';

  @override
  String get languageNoResults => 'Nessuna lingua trovata.';

  @override
  String get languageButtonTooltip => 'Cambia lingua';

  @override
  String get loadingLabel => 'Caricamento…';

  @override
  String get retry => 'Riprova';

  @override
  String get loadError =>
      'Non siamo riusciti a caricare ora. Controlla la connessione e riprova.';

  @override
  String get shelfWant => 'Da leggere';

  @override
  String get shelfReading => 'In lettura';

  @override
  String get shelfRead => 'Letti';

  @override
  String get unknownAuthor => 'Autore sconosciuto';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title di $author, $status, $percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libri',
      one: '1 libro',
      zero: 'Nessun libro',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Vedi tutti';

  @override
  String get emptyReading =>
      'Il tuo scaffale è vuoto: aggiungi il libro che stai leggendo ora.';

  @override
  String get emptyWant =>
      'Nessun libro salvato per dopo. Aggiungine uno che ti piacerebbe leggere.';

  @override
  String get emptyRead => 'I libri che finisci riposeranno qui. Ce la fai!';

  @override
  String get emptyShelfGeneric => 'Questo scaffale per ora è vuoto.';

  @override
  String get addBook => 'Aggiungi libro';

  @override
  String get favorite => 'Aggiungi ai preferiti';

  @override
  String get unfavorite => 'Rimuovi dai preferiti';

  @override
  String get ratingLabel => 'Il tuo voto';

  @override
  String get notRated => 'Non ancora votato';

  @override
  String ratingValue(String value) {
    return '$value stelle su 5';
  }

  @override
  String get searchHint => 'Titolo, autore o ISBN';

  @override
  String get clearSearch => 'Cancella ricerca';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'Tutte';

  @override
  String get addManually => 'Non lo trovi? Aggiungilo a mano';

  @override
  String get searchIntro =>
      'Scrivi un titolo, un autore o un ISBN per trovare il tuo libro.';

  @override
  String get searchError =>
      'Non siamo riusciti a cercare ora. Controlla la connessione e riprova.';

  @override
  String searchNoResults(String query) {
    return 'Nessun libro trovato per \"$query\".';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagine',
      one: '1 pagina',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '\"$title\" è nel tuo scaffale $shelf.';
  }

  @override
  String get undo => 'Annulla';

  @override
  String get saveError => 'Non siamo riusciti a salvare. Riprova.';

  @override
  String get addToShelfTitle => 'Aggiungi allo scaffale';

  @override
  String get addOptional =>
      'Facoltativo: dagli un voto o segnalo come preferito';

  @override
  String get addManuallyTitle => 'Aggiungi un libro a mano';

  @override
  String get fieldTitle => 'Titolo';

  @override
  String get validationTitle => 'Inserisci il titolo.';

  @override
  String get fieldAuthorOptional => 'Autore (facoltativo)';

  @override
  String get fieldPagesOptional => 'Numero di pagine (facoltativo)';

  @override
  String get next => 'Avanti';

  @override
  String get save => 'Salva';

  @override
  String get bookDetailsTitle => 'Libro';

  @override
  String get bookNotFound =>
      'Non troviamo questo libro. Forse è stato rimosso.';

  @override
  String get backToShelves => 'Torna ai miei scaffali';

  @override
  String movedToShelf(String shelf) {
    return 'Spostato in $shelf.';
  }

  @override
  String get removedFavorite => 'Rimosso dai preferiti.';

  @override
  String deletedBook(String title) {
    return '\"$title\" è stato rimosso.';
  }

  @override
  String get shelfLabel => 'Scaffale';

  @override
  String get removeRating => 'Rimuovi voto';

  @override
  String get deleteBook => 'Rimuovi questo libro';

  @override
  String get progressLabel => 'Progresso';

  @override
  String pageOnly(int page) {
    return 'Pagina $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'Pagina $page di $total';
  }

  @override
  String get editPage => 'Modifica';

  @override
  String get startFocus => 'Avvia sessione di focus';

  @override
  String get sessionsTitle => 'Sessioni di lettura';

  @override
  String get sessionsEmpty =>
      'Ancora nessuna sessione di focus per questo libro.';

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
      other: '$count pagine lette',
      one: '1 pagina letta',
      zero: 'nessuna pagina',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'A che pagina sei?';

  @override
  String get pageNumber => 'Pagina';

  @override
  String get validationPage => 'Inserisci un numero di pagina.';

  @override
  String validationPageMax(int max) {
    return 'Questo libro ha $max pagine.';
  }

  @override
  String get helpAdding => 'Aggiungere libri';

  @override
  String get focusTimerTab => 'Timer';

  @override
  String get focusGardenTab => 'Il mio giardino';

  @override
  String get focusWhatReading => 'Cosa stai leggendo?';

  @override
  String get focusNoReading =>
      'Ancora niente nello scaffale In lettura. Scegli un libro che vuoi leggere e lo sposteremo lì.';

  @override
  String get focusNoBooks =>
      'Aggiungi prima un libro, poi torna a far crescere una pianta mentre leggi.';

  @override
  String get focusStartReading => 'Inizia a leggere';

  @override
  String get focusStartPage => 'Pagina iniziale';

  @override
  String get focusChoosePlant => 'Scegli la tua pianta';

  @override
  String get plantFlower => 'Fiore';

  @override
  String get plantBush => 'Cespuglio';

  @override
  String get plantTree => 'Albero';

  @override
  String get focusStart => 'Inizia';

  @override
  String get focusPause => 'Pausa';

  @override
  String get focusResume => 'Riprendi';

  @override
  String get focusFinish => 'Termina';

  @override
  String get focusPaused => 'In pausa';

  @override
  String get focusFullyGrown =>
      'Cresciuta del tutto! Continua a leggere quanto vuoi.';

  @override
  String get focusFinishTitle => 'A che pagina ti sei fermato?';

  @override
  String get focusPlanted => 'Piantata nel tuo giardino!';

  @override
  String get focusMarkReadTitle => 'Sei arrivato all\'ultima pagina!';

  @override
  String get focusMarkRead => 'Segna come letto';

  @override
  String get focusNotNow => 'Non ora';

  @override
  String get focusRunningPill => 'Focus attivo';

  @override
  String get focusRunningTooltip => 'Torna al timer';

  @override
  String get gardenEmpty =>
      'Il tuo giardino ti aspetta. Termina una sessione di focus per piantare il tuo primo germoglio.';

  @override
  String get gardenThisWeek => 'Questa settimana';

  @override
  String get gardenGrown => 'Cresciute';

  @override
  String get plantComplete => 'Cresciuta del tutto';

  @override
  String get plantPartial =>
      'Ancora in crescita: un piccolo germoglio di cui essere fieri';

  @override
  String plantGrowTime(int minutes) {
    return '$minutes min per crescere';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ancora $count minuti per crescere del tutto',
      one: 'Ancora 1 minuto per crescere del tutto',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'Inserisci la pagina $min o successiva.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return 'Spostare “$title” nello scaffale Letti?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, cresciuta al $percent%';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'Tempo di lettura $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant del $date, $book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count piante',
      one: '1 pianta',
      zero: 'Ancora nessuna pianta',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'Letti quest\'anno';

  @override
  String get profileTotalRead => 'Libri letti';

  @override
  String get profileHoursFocused => 'Ore di focus';

  @override
  String get profileFavorites => 'Libri preferiti';

  @override
  String get profileEdit => 'Modifica';

  @override
  String get profileAddFavorite => 'Aggiungi un libro preferito';

  @override
  String get profileEmptySlot => 'Posto vuoto';

  @override
  String get profileRecentlyRead => 'Letti di recente';

  @override
  String get profileNoRecent => 'Ancora nessun libro finito.';

  @override
  String get profileNoFavoritesOther => 'Nessun preferito scelto finora.';

  @override
  String get profileGuestCard =>
      'Crea un account per avere un profilo pubblico, seguire gli amici e mostrare i tuoi libri preferiti. I tuoi libri vengono con te.';

  @override
  String get createAccountButton => 'Crea account';

  @override
  String get favoritesEditorTitle => 'I tuoi 4 libri preferiti';

  @override
  String get favoritesEditorHint =>
      'Trascina o usa le frecce per cambiare l\'ordine.';

  @override
  String get favoritesPickTitle => 'Scegli un preferito';

  @override
  String get favoritesSearchHint => 'Cerca tra i tuoi libri';

  @override
  String get favoritesNoBooks =>
      'Aggiungi prima dei libri ai tuoi scaffali, poi scegli qui i preferiti.';

  @override
  String get favoritesNoMatch => 'Nessun libro corrisponde.';

  @override
  String get favoritesAdd => 'Aggiungi un libro';

  @override
  String get favoritesSaved => 'Preferiti salvati';

  @override
  String get moveUp => 'Sposta su';

  @override
  String get moveDown => 'Sposta giù';

  @override
  String get removeFavorite => 'Rimuovi dai preferiti';

  @override
  String get follow => 'Segui';

  @override
  String get followingButton => 'Segui già';

  @override
  String get friendsSearchHint => 'Trova amici per @nomeutente o nome';

  @override
  String get friendsNoResults =>
      'Nessuno trovato. Controlla il @nomeutente e riprova.';

  @override
  String get friendsFollowingEmpty => 'Non segui ancora nessuno.';

  @override
  String get friendsFeedTitle => 'Cosa leggono i tuoi amici';

  @override
  String get friendsFeedEmpty => 'Segui gli amici per vedere cosa leggono.';

  @override
  String get friendsFeedQuiet =>
      'I tuoi amici non hanno ancora condiviso nulla. Torna presto!';

  @override
  String get friendsFind => 'Trova amici';

  @override
  String get friendsGuestTitle => 'Per gli amici serve un account';

  @override
  String get friendsGuestBody =>
      'Per seguire gli amici e condividere le tue letture serve un profilo pubblico. Crea un account e i tuoi libri da ospite vengono con te.';

  @override
  String get friendsYou => 'Tu';

  @override
  String get timeJustNow => 'proprio ora';

  @override
  String get timeYesterday => 'ieri';

  @override
  String profileNotFound(String username) {
    return 'Non troviamo @$username.';
  }

  @override
  String followedMessage(String name) {
    return 'Ora segui $name.';
  }

  @override
  String unfollowedMessage(String name) {
    return 'Non segui più $name.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'Seguiti ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name ha iniziato a leggere $title';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name ha finito $title';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name ha aggiunto $title ai preferiti';
  }

  @override
  String activityRated(String name, String title) {
    return '$name ha votato $title';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name ha letto $title per $minutes min';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count min fa';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count h fa';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni fa',
      one: '1 giorno fa',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'Preferito $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours h';
  }

  @override
  String get shelfOrderSaved => 'Nuovo ordine salvato.';

  @override
  String get moveLeft => 'Sposta a sinistra';

  @override
  String get moveRight => 'Sposta a destra';

  @override
  String get reorderHint =>
      'Tieni premuto un libro e trascinalo per cambiarne il posto, oppure usa le frecce.';

  @override
  String get addConfirm => 'Aggiungi';

  @override
  String friendsFollowersCount(int count) {
    return 'Follower ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'Nessuno ti segue ancora. Condividi il tuo @nomeutente con gli amici!';

  @override
  String get newFollowersTitle => 'Nuovi follower';

  @override
  String get followBack => 'Ricambia';

  @override
  String get newFollowersSeen => 'Ok';

  @override
  String followedYouWhen(String when) {
    return 'Ha iniziato a seguirti · $when';
  }

  @override
  String get settingsFont => 'Carattere';

  @override
  String get fontDefault => 'Predefinito';

  @override
  String get settingsTextSize => 'Dimensione testo';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample =>
      'Le storie migliori crescono una pagina alla volta.';

  @override
  String get settingsTextSmaller => 'Testo più piccolo';

  @override
  String get settingsTextLarger => 'Testo più grande';

  @override
  String get settingsResetAppearance => 'Ripristina l\'aspetto predefinito';

  @override
  String get settingsResetDone => 'L\'aspetto è tornato quello predefinito.';

  @override
  String get settingsDefaultPlant => 'Pianta predefinita';

  @override
  String get settingsDefaultPlantHint => 'Già scelta quando apri il timer.';

  @override
  String get settingsFinishAlert => 'Suono e vibrazione';

  @override
  String get settingsFinishAlertHint =>
      'Un dolce suono quando la tua pianta è cresciuta del tutto.';

  @override
  String get settingsHelpAbout => 'Aiuto e info';

  @override
  String get settingsReplayTutorial => 'Rivedi il tutorial';

  @override
  String get settingsHelpHint => 'Risposte brevi alle domande frequenti';

  @override
  String settingsAbout(String appName) {
    return 'Informazioni su $appName';
  }

  @override
  String aboutVersion(String version) {
    return 'Versione $version';
  }

  @override
  String get aboutDescription =>
      'Un accogliente diario di lettura: scaffali per i tuoi libri, un giardino che cresce mentre leggi e amici con cui condividerlo.';

  @override
  String get aboutCourse => 'Realizzato per il corso di Sviluppo Mobile.';

  @override
  String get aboutMembers => 'Membri del gruppo';

  @override
  String get helpIntro =>
      'Risposte brevi alle domande frequenti. Tocca un argomento per aprirlo.';

  @override
  String get helpFocusGarden => 'Focus e giardino';

  @override
  String get helpStillStuck => 'Vuoi rivedere il tour di benvenuto?';

  @override
  String get helpShelvesQ1 => 'Cosa sono i tre scaffali?';

  @override
  String get helpShelvesA1 =>
      'In lettura è ciò che hai aperto ora, Da leggere è la tua lista dei desideri e Letti è tutto ciò che hai finito.';

  @override
  String get helpShelvesQ2 => 'Come sposto un libro su un altro scaffale?';

  @override
  String get helpShelvesA2 =>
      'Tocca il libro, poi scegli Da leggere, In lettura o Letti in alto. Puoi annullare subito.';

  @override
  String get helpShelvesQ3 => 'Posso cambiare l\'ordine dei miei libri?';

  @override
  String get helpShelvesA3 =>
      'Sì. Tieni premuto un libro e trascinalo (o trascinalo col mouse). Funzionano anche le frecce in \"Vedi tutti\".';

  @override
  String get helpAddingQ1 => 'Come aggiungo un libro?';

  @override
  String get helpAddingA1 =>
      'Tocca \"Aggiungi libro\", scrivi titolo, autore o ISBN, tocca il risultato, scegli uno scaffale e tocca Aggiungi.';

  @override
  String get helpAddingQ2 => 'Il mio libro non compare nella ricerca.';

  @override
  String get helpAddingA2 =>
      'Tocca \"Non lo trovi? Aggiungilo a mano\" e scrivi il titolo. Autore e pagine sono facoltativi.';

  @override
  String get helpAddingQ3 =>
      'Come do un voto o aggiungo un libro ai preferiti?';

  @override
  String get helpAddingA3 =>
      'Apri il libro e tocca le stelle (la metà sinistra vale mezza stella) o il cuore.';

  @override
  String get helpFocusQ1 => 'Come funziona il timer di focus?';

  @override
  String get helpFocusA1 =>
      'Scegli un libro In lettura, la pagina iniziale e una pianta, poi tocca Inizia. La pianta cresce mentre leggi.';

  @override
  String get helpFocusQ2 => 'E se mi fermo prima?';

  @override
  String get helpFocusA2 =>
      'Non succede niente di male. La pianta va in giardino con la dimensione raggiunta e la pagina viene salvata.';

  @override
  String get helpFocusQ3 => 'Il timer continua se esco?';

  @override
  String get helpFocusA3 =>
      'Sì, anche se chiudi la pagina. Un pulsante \"Focus attivo\" in alto ti riporta indietro.';

  @override
  String get helpProfileQ1 => 'Come scelgo i miei 4 libri preferiti?';

  @override
  String get helpProfileA1 =>
      'Nel tuo profilo tocca un posto vuoto o Modifica, scegli i libri e trascinali nell\'ordine.';

  @override
  String get helpProfileQ2 => 'Cos\'è \"Letti di recente\"?';

  @override
  String get helpProfileA2 =>
      'Gli ultimi 4 libri che hai spostato in Letti, con le tue stelle.';

  @override
  String get helpFriendsQ1 => 'Come trovo un amico?';

  @override
  String get helpFriendsA1 =>
      'Scrivi il suo @nomeutente (o solo le prime lettere) in \"Trova amici\" e tocca Segui.';

  @override
  String get helpFriendsQ2 => 'Cosa compare nel feed?';

  @override
  String get helpFriendsA2 =>
      'Quando le persone che segui iniziano o finiscono un libro, lo votano o lo aggiungono ai preferiti, o leggono per 5 minuti o più.';

  @override
  String get helpFriendsQ3 => 'Perché non posso usare Amici come ospite?';

  @override
  String get helpFriendsA3 =>
      'Gli amici hanno bisogno di un profilo vero per trovarti. Crea un account e i tuoi libri vengono con te.';

  @override
  String get helpSettingsQ1 => 'Posso ingrandire il testo?';

  @override
  String get helpSettingsA1 =>
      'Sì. Nelle Impostazioni sposta il cursore Dimensione testo. La frase di esempio mostra subito la nuova dimensione.';

  @override
  String get helpSettingsQ2 => 'Come cambio lingua?';

  @override
  String get helpSettingsA2 =>
      'Tocca la bandiera nelle Impostazioni o nella pagina di accesso e scegli la tua lingua.';

  @override
  String get helpAccountQ1 => 'Cosa succede ai miei libri come ospite?';

  @override
  String get helpAccountA1 =>
      'Sono salvati online, ma solo nell\'account ospite di questo browser. Crea un account per tenerli al sicuro.';

  @override
  String get helpAccountQ2 => 'Come esco?';

  @override
  String get helpAccountA2 => 'Tocca il tuo avatar in alto a destra, poi Esci.';

  @override
  String get onboardingSkip => 'Salta';

  @override
  String get onboardingStart => 'Iniziamo';

  @override
  String onboardingStep(int current, int total) {
    return 'Passo $current di $total';
  }

  @override
  String get onboarding1Title => 'I tuoi libri, sugli scaffali';

  @override
  String get onboarding1Body =>
      'Aggiungi un libro in pochi tocchi e guardalo sullo scaffale In lettura, Da leggere o Letti.';

  @override
  String get onboarding2Title => 'Fai crescere piante mentre leggi';

  @override
  String get onboarding2Body =>
      'Avvia il timer, scegli un fiore, un cespuglio o un albero e guardalo crescere. Ogni pianta va nel tuo giardino.';

  @override
  String get onboarding3Title => 'Segui i tuoi amici';

  @override
  String get onboarding3Body =>
      'Guarda cosa iniziano, finiscono e amano i tuoi amici, e condividi le tue letture.';

  @override
  String tourProgress(int current, int total) {
    return '$current di $total';
  }

  @override
  String get tourBack => 'Indietro';

  @override
  String get tourDone => 'Fatto';

  @override
  String get tourAddTitle => 'Aggiungi un libro';

  @override
  String get tourAddBody =>
      'Inizia da qui: cerca per titolo, autore o ISBN e metti il libro su uno scaffale.';

  @override
  String get tourShelvesTitle => 'I tuoi scaffali';

  @override
  String get tourShelvesBody =>
      'In lettura, Da leggere e Letti. Tocca un libro per aprirlo, valutarlo o spostarlo.';

  @override
  String get tourHelpTitle => 'Aiuto in ogni schermata';

  @override
  String get tourHelpBody =>
      'Dubbi? Il pulsante ? spiega la schermata in cui sei.';

  @override
  String get tourAccountTitle => 'Il tuo account';

  @override
  String get tourAccountBody =>
      'Tocca la tua foto per vedere l’account, crearne uno o uscire.';

  @override
  String get tourFocusTitle => 'Leggi e fai crescere una pianta';

  @override
  String get tourFocusBody =>
      'Scegli un libro e una pianta, poi tocca Inizia. La pianta cresce mentre leggi.';

  @override
  String get tourGardenTitle => 'Il tuo giardino';

  @override
  String get tourGardenBody =>
      'Ogni lettura lascia qui una pianta, con i tuoi minuti della settimana.';

  @override
  String get tourFriendsTitle => 'Amici';

  @override
  String get tourFriendsBody =>
      'Trova amici per @nomeutente, seguili e guarda cosa leggono.';

  @override
  String get tourFriendsGuestBody =>
      'Gli amici richiedono un account. Creane uno qui: i tuoi libri vengono con te.';

  @override
  String get tourProfileTitle => 'Il tuo profilo';

  @override
  String get tourProfileBody =>
      'Scegli i tuoi 4 libri preferiti e guarda le ultime letture.';

  @override
  String get tourSettingsTitle => 'A modo tuo';

  @override
  String get tourSettingsBody =>
      'Cambia tema, colori, carattere e dimensione del testo.';

  @override
  String get tourReplayTitle => 'Rivedi il tour';

  @override
  String get tourReplayBody =>
      'Puoi rivedere questo tour quando vuoi da qui. Buona lettura!';
}
