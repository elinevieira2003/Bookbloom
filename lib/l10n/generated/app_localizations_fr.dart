// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTagline => 'Faites grandir vos lectures, page après page.';

  @override
  String get navShelves => 'Étagères';

  @override
  String get navFocus => 'Concentration';

  @override
  String get navFriends => 'Amis';

  @override
  String get navProfile => 'Profil';

  @override
  String get navSettings => 'Réglages';

  @override
  String get helpTooltip => 'Aide';

  @override
  String get accountTooltip => 'Compte';

  @override
  String get helpTitle => 'Aide';

  @override
  String get accountGuest => 'Invité';

  @override
  String get accountGuestInfo =>
      'Invité : vos données sont enregistrées uniquement sur le compte de cet appareil. Créez un compte pour les garder en sécurité.';

  @override
  String get close => 'Fermer';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsThemeMode => 'Thème';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get settingsColorTheme => 'Couleurs de l\'app';

  @override
  String get colorBrown => 'Brun';

  @override
  String get colorWine => 'Bordeaux';

  @override
  String get colorPetrol => 'Bleu pétrole';

  @override
  String get colorRust => 'Rouille';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get backTooltip => 'Retour';

  @override
  String get loginModeSignIn => 'Se connecter';

  @override
  String get loginModeCreate => 'Créer un compte';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginPassword => 'Mot de passe';

  @override
  String get loginConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get loginShowPassword => 'Afficher le mot de passe';

  @override
  String get loginHidePassword => 'Masquer le mot de passe';

  @override
  String get loginForgotPassword => 'Mot de passe oublié ?';

  @override
  String get loginGoogle => 'Continuer avec Google';

  @override
  String get loginGuest => 'Continuer sans compte';

  @override
  String get loginOr => 'ou';

  @override
  String loginMadeBy(String members) {
    return 'Réalisé par : $members';
  }

  @override
  String get loginBackToApp => 'Retour à l\'app';

  @override
  String get loginUpgradeHint =>
      'Créez un compte pour garder vos livres en sécurité. Tout ce que vous avez ajouté en invité vous suit.';

  @override
  String get loginDemoMode =>
      'Mode démo : Firebase n\'est pas encore connecté, les comptes durent donc jusqu\'au rechargement de la page.';

  @override
  String get loginSignInInstead => 'Plutôt se connecter';

  @override
  String get validationEmail =>
      'Saisissez un e-mail valide, comme nom@exemple.com.';

  @override
  String get validationPasswordEmpty => 'Saisissez votre mot de passe.';

  @override
  String get validationPasswordShort => 'Utilisez au moins 6 caractères.';

  @override
  String get validationPasswordMismatch =>
      'Les mots de passe ne correspondent pas.';

  @override
  String get errInvalidEmail =>
      'Cet e-mail semble incorrect. Vérifiez l\'orthographe.';

  @override
  String get errWrongCredentials => 'E-mail ou mot de passe incorrect.';

  @override
  String get errEmailInUse => 'Un compte existe déjà avec cet e-mail.';

  @override
  String get errWeakPassword =>
      'Choisissez un mot de passe plus solide (au moins 6 caractères).';

  @override
  String get errNetwork =>
      'Pas de connexion Internet. Vérifiez-la et réessayez.';

  @override
  String get errTooManyRequests =>
      'Trop de tentatives. Attendez une minute et réessayez.';

  @override
  String get errUserDisabled => 'Ce compte a été désactivé.';

  @override
  String get errPopupBlocked =>
      'Votre navigateur a bloqué la fenêtre Google. Autorisez les pop-ups et réessayez.';

  @override
  String get errProviderDisabled =>
      'Ce mode de connexion n\'est pas disponible pour le moment.';

  @override
  String get errUnknown => 'Un problème est survenu. Veuillez réessayer.';

  @override
  String get resetTitle => 'Réinitialiser votre mot de passe';

  @override
  String get resetBody =>
      'Nous vous enverrons un lien par e-mail pour choisir un nouveau mot de passe.';

  @override
  String get resetSend => 'Envoyer le lien';

  @override
  String resetSent(String email) {
    return 'Regardez votre boîte de réception : nous avons envoyé un lien à $email.';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get welcomeSignedIn => 'Bienvenue ! Vous êtes connecté.';

  @override
  String get guestLinkedMessage =>
      'Compte créé. Vos livres d\'invité y sont en sécurité.';

  @override
  String get guestNotMergedMessage =>
      'Vous êtes sur votre compte existant. Les livres ajoutés en invité n\'y ont pas été transférés.';

  @override
  String get usernameTitle => 'Choisissez votre @pseudo';

  @override
  String get usernameBody =>
      'C\'est ainsi que vos amis vous trouveront. Utilisez 3 à 20 lettres minuscules, chiffres ou _.';

  @override
  String get usernameLabel => 'Pseudo';

  @override
  String get usernameChecking => 'Vérification…';

  @override
  String get usernameAvailable => 'Disponible !';

  @override
  String get usernameTaken => 'Déjà pris. Essayez-en un autre.';

  @override
  String get usernameInvalid =>
      'Utilisez 3 à 20 lettres minuscules, chiffres ou _.';

  @override
  String get usernameCheckFailed =>
      'Impossible de vérifier pour le moment. Réessayez.';

  @override
  String get usernameContinue => 'Continuer';

  @override
  String get accountSignInOrCreate => 'Créer un compte / Se connecter';

  @override
  String get accountLogOut => 'Se déconnecter';

  @override
  String get logoutGuestTitle => 'Quitter le compte invité ?';

  @override
  String get logoutGuestBody =>
      'Les livres d\'invité ne peuvent pas être récupérés après la déconnexion. Créez d\'abord un compte pour les garder.';

  @override
  String get logoutGuestConfirm => 'Se déconnecter et perdre les données';

  @override
  String get languagePickerTitle => 'Choisissez votre langue';

  @override
  String get languageSearch => 'Rechercher une langue';

  @override
  String get languageNoResults => 'Aucune langue trouvée.';

  @override
  String get languageButtonTooltip => 'Changer de langue';

  @override
  String get loadingLabel => 'Chargement…';

  @override
  String get retry => 'Réessayer';

  @override
  String get loadError =>
      'Impossible de charger ceci pour le moment. Vérifiez votre connexion et réessayez.';

  @override
  String get shelfWant => 'À lire';

  @override
  String get shelfReading => 'En cours';

  @override
  String get shelfRead => 'Lus';

  @override
  String get unknownAuthor => 'Auteur inconnu';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title de $author, $status, $percent %';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres',
      one: '1 livre',
      zero: 'Aucun livre',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Tout voir';

  @override
  String get emptyReading =>
      'Votre étagère est vide : ajoutez le livre que vous lisez en ce moment.';

  @override
  String get emptyWant =>
      'Aucun livre mis de côté pour l\'instant. Ajoutez-en un que vous aimeriez lire.';

  @override
  String get emptyRead =>
      'Les livres que vous terminez reposeront ici. Vous allez y arriver !';

  @override
  String get emptyShelfGeneric => 'Cette étagère est vide pour l\'instant.';

  @override
  String get addBook => 'Ajouter un livre';

  @override
  String get favorite => 'Ajouter aux favoris';

  @override
  String get unfavorite => 'Retirer des favoris';

  @override
  String get ratingLabel => 'Votre note';

  @override
  String get notRated => 'Pas encore noté';

  @override
  String ratingValue(String value) {
    return '$value sur 5 étoiles';
  }

  @override
  String get searchHint => 'Titre, auteur ou ISBN';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'Toutes';

  @override
  String get addManually => 'Introuvable ? Ajoutez-le à la main';

  @override
  String get searchIntro =>
      'Saisissez un titre, un auteur ou un ISBN pour trouver votre livre.';

  @override
  String get searchError =>
      'Impossible de rechercher pour le moment. Vérifiez votre connexion et réessayez.';

  @override
  String searchNoResults(String query) {
    return 'Aucun livre trouvé pour « $query ».';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '« $title » est sur votre étagère $shelf.';
  }

  @override
  String get undo => 'Annuler';

  @override
  String get saveError => 'Impossible d\'enregistrer. Veuillez réessayer.';

  @override
  String get addToShelfTitle => 'Ajouter à l\'étagère';

  @override
  String get addOptional => 'Facultatif : notez-le ou ajoutez-le aux favoris';

  @override
  String get addManuallyTitle => 'Ajouter un livre à la main';

  @override
  String get fieldTitle => 'Titre';

  @override
  String get validationTitle => 'Veuillez saisir le titre.';

  @override
  String get fieldAuthorOptional => 'Auteur (facultatif)';

  @override
  String get fieldPagesOptional => 'Nombre de pages (facultatif)';

  @override
  String get next => 'Suivant';

  @override
  String get save => 'Enregistrer';

  @override
  String get bookDetailsTitle => 'Livre';

  @override
  String get bookNotFound =>
      'Impossible de trouver ce livre. Il a peut-être été retiré.';

  @override
  String get backToShelves => 'Retour à mes étagères';

  @override
  String movedToShelf(String shelf) {
    return 'Déplacé vers $shelf.';
  }

  @override
  String get removedFavorite => 'Retiré des favoris.';

  @override
  String deletedBook(String title) {
    return '« $title » a été retiré.';
  }

  @override
  String get shelfLabel => 'Étagère';

  @override
  String get removeRating => 'Retirer la note';

  @override
  String get deleteBook => 'Retirer ce livre';

  @override
  String get progressLabel => 'Progression';

  @override
  String pageOnly(int page) {
    return 'Page $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'Page $page sur $total';
  }

  @override
  String get editPage => 'Modifier';

  @override
  String get startFocus => 'Lancer une séance de concentration';

  @override
  String get sessionsTitle => 'Séances de lecture';

  @override
  String get sessionsEmpty =>
      'Aucune séance de concentration pour ce livre pour l\'instant.';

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
      other: '$count pages lues',
      one: '1 page lue',
      zero: 'aucune page',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'À quelle page en êtes-vous ?';

  @override
  String get pageNumber => 'Page';

  @override
  String get validationPage => 'Veuillez saisir un numéro de page.';

  @override
  String validationPageMax(int max) {
    return 'Ce livre a $max pages.';
  }

  @override
  String get helpAdding => 'Ajouter des livres';

  @override
  String get focusTimerTab => 'Minuteur';

  @override
  String get focusGardenTab => 'Mon jardin';

  @override
  String get focusWhatReading => 'Que lisez-vous ?';

  @override
  String get focusNoReading =>
      'Rien sur votre étagère En cours pour l\'instant. Choisissez un livre à lire et nous l\'y déplacerons.';

  @override
  String get focusNoBooks =>
      'Ajoutez d\'abord un livre, puis revenez faire pousser une plante pendant votre lecture.';

  @override
  String get focusStartReading => 'Commencer à lire';

  @override
  String get focusStartPage => 'Page de départ';

  @override
  String get focusChoosePlant => 'Choisissez votre plante';

  @override
  String get plantFlower => 'Fleur';

  @override
  String get plantBush => 'Buisson';

  @override
  String get plantTree => 'Arbre';

  @override
  String get focusStart => 'Démarrer';

  @override
  String get focusPause => 'Pause';

  @override
  String get focusResume => 'Reprendre';

  @override
  String get focusFinish => 'Terminer';

  @override
  String get focusPaused => 'En pause';

  @override
  String get focusFullyGrown =>
      'Elle a fini de pousser ! Continuez à lire autant que vous voulez.';

  @override
  String get focusFinishTitle => 'À quelle page vous êtes-vous arrêté ?';

  @override
  String get focusPlanted => 'Plantée dans votre jardin !';

  @override
  String get focusMarkReadTitle => 'Vous avez atteint la dernière page !';

  @override
  String get focusMarkRead => 'Marquer comme lu';

  @override
  String get focusNotNow => 'Pas maintenant';

  @override
  String get focusRunningPill => 'Concentration en cours';

  @override
  String get focusRunningTooltip => 'Retour au minuteur';

  @override
  String get gardenEmpty =>
      'Votre jardin vous attend. Terminez une séance de concentration pour planter votre première pousse.';

  @override
  String get gardenThisWeek => 'Cette semaine';

  @override
  String get gardenGrown => 'Adultes';

  @override
  String get plantComplete => 'Entièrement poussée';

  @override
  String get plantPartial =>
      'Encore en croissance : une petite pousse dont être fier';

  @override
  String plantGrowTime(int minutes) {
    return '$minutes min pour pousser';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count minutes pour pousser entièrement',
      one: 'Encore 1 minute pour pousser entièrement',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'Saisissez la page $min ou une suivante.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return 'Déplacer « $title » vers votre étagère Lus ?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, poussée à $percent %';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'Temps de lecture $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant du $date, $book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plantes',
      one: '1 plante',
      zero: 'Pas encore de plantes',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'Lus cette année';

  @override
  String get profileTotalRead => 'Livres lus';

  @override
  String get profileHoursFocused => 'Heures de concentration';

  @override
  String get profileFavorites => 'Livres favoris';

  @override
  String get profileEdit => 'Modifier';

  @override
  String get profileAddFavorite => 'Ajouter un livre favori';

  @override
  String get profileEmptySlot => 'Place vide';

  @override
  String get profileRecentlyRead => 'Lus récemment';

  @override
  String get profileNoRecent => 'Aucun livre terminé pour l\'instant.';

  @override
  String get profileNoFavoritesOther => 'Aucun favori choisi pour l\'instant.';

  @override
  String get profileGuestCard =>
      'Créez un compte pour avoir un profil public, suivre vos amis et montrer vos livres favoris. Vos livres vous suivent.';

  @override
  String get createAccountButton => 'Créer un compte';

  @override
  String get favoritesEditorTitle => 'Vos 4 livres favoris';

  @override
  String get favoritesEditorHint =>
      'Faites glisser ou utilisez les flèches pour changer l\'ordre.';

  @override
  String get favoritesPickTitle => 'Choisir un favori';

  @override
  String get favoritesSearchHint => 'Chercher dans vos livres';

  @override
  String get favoritesNoBooks =>
      'Ajoutez d\'abord des livres à vos étagères, puis choisissez vos favoris ici.';

  @override
  String get favoritesNoMatch => 'Aucun livre ne correspond.';

  @override
  String get favoritesAdd => 'Ajouter un livre';

  @override
  String get favoritesSaved => 'Favoris enregistrés';

  @override
  String get moveUp => 'Monter';

  @override
  String get moveDown => 'Descendre';

  @override
  String get removeFavorite => 'Retirer des favoris';

  @override
  String get follow => 'Suivre';

  @override
  String get followingButton => 'Abonné';

  @override
  String get friendsSearchHint => 'Trouver des amis par @pseudo ou nom';

  @override
  String get friendsNoResults =>
      'Personne trouvé. Vérifiez le @pseudo et réessayez.';

  @override
  String get friendsFollowingEmpty =>
      'Vous ne suivez personne pour l\'instant.';

  @override
  String get friendsFeedTitle => 'Ce que lisent vos amis';

  @override
  String get friendsFeedEmpty => 'Suivez des amis pour voir ce qu\'ils lisent.';

  @override
  String get friendsFeedQuiet =>
      'Vos amis n\'ont encore rien partagé. Revenez bientôt !';

  @override
  String get friendsFind => 'Trouver des amis';

  @override
  String get friendsGuestTitle => 'Les amis demandent un compte';

  @override
  String get friendsGuestBody =>
      'Pour suivre des amis et partager vos lectures, il faut un profil public. Créez un compte et vos livres d\'invité vous suivent.';

  @override
  String get friendsYou => 'Vous';

  @override
  String get timeJustNow => 'à l\'instant';

  @override
  String get timeYesterday => 'hier';

  @override
  String profileNotFound(String username) {
    return 'Impossible de trouver @$username.';
  }

  @override
  String followedMessage(String name) {
    return 'Vous suivez $name.';
  }

  @override
  String unfollowedMessage(String name) {
    return 'Vous ne suivez plus $name.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'Abonnements ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name a commencé à lire $title';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name a terminé $title';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name a mis $title en favori';
  }

  @override
  String activityRated(String name, String title) {
    return '$name a noté $title';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name a lu $title pendant $minutes min';
  }

  @override
  String timeMinutesAgo(int count) {
    return 'il y a $count min';
  }

  @override
  String timeHoursAgo(int count) {
    return 'il y a $count h';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count jours',
      one: 'il y a 1 jour',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'Favori $position : $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours h';
  }

  @override
  String get shelfOrderSaved => 'Nouvel ordre enregistré.';

  @override
  String get moveLeft => 'Déplacer à gauche';

  @override
  String get moveRight => 'Déplacer à droite';

  @override
  String get reorderHint =>
      'Appuyez longuement sur un livre et faites-le glisser pour changer sa place, ou utilisez les flèches.';

  @override
  String get addConfirm => 'Ajouter';

  @override
  String friendsFollowersCount(int count) {
    return 'Abonnés ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'Personne ne vous suit encore. Partagez votre @pseudo avec vos amis !';

  @override
  String get newFollowersTitle => 'Nouveaux abonnés';

  @override
  String get followBack => 'Suivre en retour';

  @override
  String get newFollowersSeen => 'Compris';

  @override
  String followedYouWhen(String when) {
    return 'A commencé à vous suivre · $when';
  }

  @override
  String get settingsFont => 'Police';

  @override
  String get fontDefault => 'Par défaut';

  @override
  String get settingsTextSize => 'Taille du texte';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent %';
  }

  @override
  String get settingsTextSample =>
      'Les plus belles histoires grandissent page après page.';

  @override
  String get settingsTextSmaller => 'Texte plus petit';

  @override
  String get settingsTextLarger => 'Texte plus grand';

  @override
  String get settingsResetAppearance => 'Rétablir l\'apparence par défaut';

  @override
  String get settingsResetDone => 'L\'apparence est revenue par défaut.';

  @override
  String get settingsDefaultPlant => 'Plante par défaut';

  @override
  String get settingsDefaultPlantHint =>
      'Déjà choisie quand vous ouvrez le minuteur.';

  @override
  String get settingsFinishAlert => 'Son et vibration';

  @override
  String get settingsFinishAlertHint =>
      'Un doux carillon quand votre plante a fini de pousser.';

  @override
  String get settingsHelpAbout => 'Aide et à propos';

  @override
  String get settingsReplayTutorial => 'Revoir le tutoriel';

  @override
  String get settingsHelpHint => 'Réponses courtes aux questions fréquentes';

  @override
  String settingsAbout(String appName) {
    return 'À propos de $appName';
  }

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutDescription =>
      'Un carnet de lecture douillet : des étagères pour vos livres, un jardin qui pousse pendant que vous lisez et des amis avec qui le partager.';

  @override
  String get aboutCourse => 'Réalisé pour le cours de Développement Mobile.';

  @override
  String get aboutMembers => 'Membres du groupe';

  @override
  String get helpIntro =>
      'Réponses courtes aux questions fréquentes. Touchez un sujet pour l\'ouvrir.';

  @override
  String get helpFocusGarden => 'Concentration et jardin';

  @override
  String get helpStillStuck => 'Envie de revoir la visite de bienvenue ?';

  @override
  String get helpShelvesQ1 => 'Que sont les trois étagères ?';

  @override
  String get helpShelvesA1 =>
      'En cours, c\'est ce que vous lisez maintenant ; À lire, votre liste d\'envies ; Lus, tout ce que vous avez terminé.';

  @override
  String get helpShelvesQ2 =>
      'Comment déplacer un livre vers une autre étagère ?';

  @override
  String get helpShelvesA2 =>
      'Touchez le livre, puis choisissez À lire, En cours ou Lus en haut. Vous pouvez annuler tout de suite.';

  @override
  String get helpShelvesQ3 => 'Puis-je changer l\'ordre de mes livres ?';

  @override
  String get helpShelvesA3 =>
      'Oui. Appuyez longuement sur un livre et faites-le glisser (ou glissez-le à la souris). Les flèches de « Tout voir » marchent aussi.';

  @override
  String get helpAddingQ1 => 'Comment ajouter un livre ?';

  @override
  String get helpAddingA1 =>
      'Touchez « Ajouter un livre », saisissez un titre, un auteur ou un ISBN, touchez le résultat, choisissez une étagère et touchez Ajouter.';

  @override
  String get helpAddingQ2 => 'Mon livre n\'apparaît pas dans la recherche.';

  @override
  String get helpAddingA2 =>
      'Touchez « Introuvable ? Ajoutez-le à la main » et saisissez le titre. L\'auteur et les pages sont facultatifs.';

  @override
  String get helpAddingQ3 => 'Comment noter un livre ou le mettre en favori ?';

  @override
  String get helpAddingA3 =>
      'Ouvrez le livre et touchez les étoiles (la moitié gauche donne une demi-étoile) ou le cœur.';

  @override
  String get helpFocusQ1 => 'Comment fonctionne le minuteur de concentration ?';

  @override
  String get helpFocusA1 =>
      'Choisissez un livre En cours, votre page de départ et une plante, puis touchez Démarrer. La plante pousse pendant que vous lisez.';

  @override
  String get helpFocusQ2 => 'Et si j\'arrête plus tôt ?';

  @override
  String get helpFocusA2 =>
      'Rien de grave. Votre plante va au jardin à la taille atteinte, et votre page est enregistrée.';

  @override
  String get helpFocusQ3 => 'Le minuteur continue-t-il si je pars ?';

  @override
  String get helpFocusA3 =>
      'Oui, même si vous fermez la page. Un bouton « Concentration en cours » en haut vous y ramène.';

  @override
  String get helpProfileQ1 => 'Comment choisir mes 4 livres favoris ?';

  @override
  String get helpProfileA1 =>
      'Sur votre profil, touchez une place vide ou Modifier, choisissez des livres et faites-les glisser pour les ordonner.';

  @override
  String get helpProfileQ2 => 'Qu\'est-ce que « Lus récemment » ?';

  @override
  String get helpProfileA2 =>
      'Les 4 derniers livres que vous avez déplacés vers Lus, avec vos étoiles.';

  @override
  String get helpFriendsQ1 => 'Comment trouver un ami ?';

  @override
  String get helpFriendsA1 =>
      'Saisissez son @pseudo (ou ses premières lettres) dans « Trouver des amis » et touchez Suivre.';

  @override
  String get helpFriendsQ2 => 'Qu\'apparaît-il dans le fil ?';

  @override
  String get helpFriendsA2 =>
      'Quand les personnes que vous suivez commencent ou terminent un livre, en notent ou en mettent un en favori, ou lisent 5 minutes ou plus.';

  @override
  String get helpFriendsQ3 =>
      'Pourquoi ne puis-je pas utiliser Amis en invité ?';

  @override
  String get helpFriendsA3 =>
      'Vos amis ont besoin d\'un vrai profil pour vous trouver. Créez un compte et vos livres vous suivent.';

  @override
  String get helpSettingsQ1 => 'Puis-je agrandir le texte ?';

  @override
  String get helpSettingsA1 =>
      'Oui. Dans Réglages, déplacez le curseur Taille du texte. La phrase d\'exemple montre tout de suite la nouvelle taille.';

  @override
  String get helpSettingsQ2 => 'Comment changer de langue ?';

  @override
  String get helpSettingsA2 =>
      'Touchez le drapeau dans Réglages ou sur la page de connexion et choisissez votre langue.';

  @override
  String get helpAccountQ1 => 'Que deviennent mes livres en invité ?';

  @override
  String get helpAccountA1 =>
      'Ils sont enregistrés en ligne, mais seulement sur le compte invité de ce navigateur. Créez un compte pour les garder en sécurité.';

  @override
  String get helpAccountQ2 => 'Comment me déconnecter ?';

  @override
  String get helpAccountA2 =>
      'Touchez votre avatar en haut à droite, puis Se déconnecter.';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingStart => 'C\'est parti';

  @override
  String onboardingStep(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get onboarding1Title => 'Vos livres, sur des étagères';

  @override
  String get onboarding1Body =>
      'Ajoutez un livre en quelques gestes et voyez-le sur votre étagère En cours, À lire ou Lus.';

  @override
  String get onboarding2Title => 'Faites pousser des plantes en lisant';

  @override
  String get onboarding2Body =>
      'Lancez le minuteur, choisissez une fleur, un buisson ou un arbre, et regardez-le pousser. Chaque plante rejoint votre jardin.';

  @override
  String get onboarding3Title => 'Suivez vos amis';

  @override
  String get onboarding3Body =>
      'Voyez ce que vos amis commencent, terminent et adorent, et partagez vos propres lectures.';

  @override
  String tourProgress(int current, int total) {
    return '$current sur $total';
  }

  @override
  String get tourBack => 'Retour';

  @override
  String get tourDone => 'Terminé';

  @override
  String get tourAddTitle => 'Ajoutez un livre';

  @override
  String get tourAddBody =>
      'Commencez ici : cherchez par titre, auteur ou ISBN et rangez le livre sur une étagère.';

  @override
  String get tourShelvesTitle => 'Vos étagères';

  @override
  String get tourShelvesBody =>
      'En cours, À lire et Lu. Touchez un livre pour l’ouvrir, le noter ou le déplacer.';

  @override
  String get tourHelpTitle => 'De l’aide partout';

  @override
  String get tourHelpBody =>
      'Un doute ? Le bouton ? explique l’écran où vous êtes.';

  @override
  String get tourAccountTitle => 'Votre compte';

  @override
  String get tourAccountBody =>
      'Touchez votre photo pour voir votre compte, en créer un ou vous déconnecter.';

  @override
  String get tourFocusTitle => 'Lisez et faites pousser';

  @override
  String get tourFocusBody =>
      'Choisissez un livre et une plante, puis touchez Commencer. La plante pousse pendant que vous lisez.';

  @override
  String get tourGardenTitle => 'Votre jardin';

  @override
  String get tourGardenBody =>
      'Chaque lecture laisse une plante ici, avec vos minutes de la semaine.';

  @override
  String get tourFriendsTitle => 'Amis';

  @override
  String get tourFriendsBody =>
      'Trouvez vos amis par @pseudo, suivez-les et voyez ce qu’ils lisent.';

  @override
  String get tourFriendsGuestBody =>
      'Les amis demandent un compte. Créez-en un ici, vos livres vous suivent.';

  @override
  String get tourProfileTitle => 'Votre profil';

  @override
  String get tourProfileBody =>
      'Choisissez vos 4 livres préférés et voyez vos dernières lectures.';

  @override
  String get tourSettingsTitle => 'À votre goût';

  @override
  String get tourSettingsBody =>
      'Changez le thème, les couleurs, la police et la taille du texte.';

  @override
  String get tourReplayTitle => 'Revoir la visite';

  @override
  String get tourReplayBody =>
      'Vous pouvez revoir cette visite quand vous voulez, ici. Bonne lecture !';
}
