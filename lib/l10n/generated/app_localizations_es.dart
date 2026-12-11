// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTagline => 'Haz crecer tu lectura, página a página.';

  @override
  String get navShelves => 'Estantes';

  @override
  String get navFocus => 'Enfoque';

  @override
  String get navFriends => 'Amigos';

  @override
  String get navProfile => 'Perfil';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get helpTooltip => 'Ayuda';

  @override
  String get accountTooltip => 'Cuenta';

  @override
  String get helpTitle => 'Ayuda';

  @override
  String get accountGuest => 'Invitado';

  @override
  String get accountGuestInfo =>
      'Invitado: tus datos se guardan solo en la cuenta de este dispositivo. Crea una cuenta para mantenerlos a salvo.';

  @override
  String get close => 'Cerrar';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsThemeMode => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get settingsColorTheme => 'Colores de la app';

  @override
  String get colorBrown => 'Marrón';

  @override
  String get colorWine => 'Vino';

  @override
  String get colorPetrol => 'Azul petróleo';

  @override
  String get colorRust => 'Óxido';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get backTooltip => 'Volver';

  @override
  String get loginModeSignIn => 'Iniciar sesión';

  @override
  String get loginModeCreate => 'Crear cuenta';

  @override
  String get loginEmail => 'Correo electrónico';

  @override
  String get loginPassword => 'Contraseña';

  @override
  String get loginConfirmPassword => 'Confirmar contraseña';

  @override
  String get loginShowPassword => 'Mostrar contraseña';

  @override
  String get loginHidePassword => 'Ocultar contraseña';

  @override
  String get loginForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get loginGoogle => 'Continuar con Google';

  @override
  String get loginGuest => 'Continuar sin cuenta';

  @override
  String get loginOr => 'o';

  @override
  String loginMadeBy(String members) {
    return 'Hecho por: $members';
  }

  @override
  String get loginBackToApp => 'Volver a la app';

  @override
  String get loginUpgradeHint =>
      'Crea una cuenta para guardar tus libros. Todo lo que añadiste como invitado viene contigo.';

  @override
  String get loginDemoMode =>
      'Modo demo: Firebase aún no está conectado, así que las cuentas solo duran hasta que recargues la página.';

  @override
  String get loginSignInInstead => 'Mejor iniciar sesión';

  @override
  String get validationEmail =>
      'Escribe un correo válido, como nombre@ejemplo.com.';

  @override
  String get validationPasswordEmpty => 'Escribe tu contraseña.';

  @override
  String get validationPasswordShort => 'Usa al menos 6 caracteres.';

  @override
  String get validationPasswordMismatch => 'Las contraseñas no coinciden.';

  @override
  String get errInvalidEmail =>
      'Ese correo no parece correcto. Revisa si hay errores.';

  @override
  String get errWrongCredentials =>
      'El correo o la contraseña no son correctos.';

  @override
  String get errEmailInUse => 'Ya existe una cuenta con este correo.';

  @override
  String get errWeakPassword =>
      'Elige una contraseña más segura (al menos 6 caracteres).';

  @override
  String get errNetwork =>
      'Sin conexión a internet. Revísala e inténtalo de nuevo.';

  @override
  String get errTooManyRequests =>
      'Demasiados intentos. Espera un minuto e inténtalo de nuevo.';

  @override
  String get errUserDisabled => 'Esta cuenta está desactivada.';

  @override
  String get errPopupBlocked =>
      'Tu navegador bloqueó la ventana de Google. Permite las ventanas emergentes e inténtalo de nuevo.';

  @override
  String get errProviderDisabled =>
      'Esta forma de entrar no está disponible ahora.';

  @override
  String get errUnknown => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get resetTitle => 'Restablece tu contraseña';

  @override
  String get resetBody =>
      'Te enviaremos un enlace por correo para elegir una nueva contraseña.';

  @override
  String get resetSend => 'Enviar enlace';

  @override
  String resetSent(String email) {
    return 'Revisa tu bandeja: enviamos un enlace a $email.';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get welcomeSignedIn => '¡Bienvenido! Has iniciado sesión.';

  @override
  String get guestLinkedMessage =>
      'Cuenta creada. Tus libros de invitado están a salvo en ella.';

  @override
  String get guestNotMergedMessage =>
      'Estás en tu cuenta existente. Los libros añadidos como invitado no se movieron a ella.';

  @override
  String get usernameTitle => 'Elige tu @usuario';

  @override
  String get usernameBody =>
      'Así te encontrarán tus amigos. Usa de 3 a 20 letras minúsculas, números o _.';

  @override
  String get usernameLabel => 'Nombre de usuario';

  @override
  String get usernameChecking => 'Comprobando…';

  @override
  String get usernameAvailable => '¡Disponible!';

  @override
  String get usernameTaken => 'Ya está en uso. Prueba otro.';

  @override
  String get usernameInvalid => 'Usa de 3 a 20 letras minúsculas, números o _.';

  @override
  String get usernameCheckFailed =>
      'No pudimos comprobarlo ahora. Inténtalo de nuevo.';

  @override
  String get usernameContinue => 'Continuar';

  @override
  String get accountSignInOrCreate => 'Crear cuenta / Iniciar sesión';

  @override
  String get accountLogOut => 'Cerrar sesión';

  @override
  String get logoutGuestTitle => '¿Salir de la cuenta de invitado?';

  @override
  String get logoutGuestBody =>
      'Los libros de invitado no se pueden recuperar después de salir. Crea una cuenta antes para conservarlos.';

  @override
  String get logoutGuestConfirm => 'Salir y perder los datos';

  @override
  String get languagePickerTitle => 'Elige tu idioma';

  @override
  String get languageSearch => 'Buscar idiomas';

  @override
  String get languageNoResults => 'No se encontró ningún idioma.';

  @override
  String get languageButtonTooltip => 'Cambiar idioma';

  @override
  String get loadingLabel => 'Cargando…';

  @override
  String get retry => 'Reintentar';

  @override
  String get loadError =>
      'No pudimos cargar esto ahora. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get shelfWant => 'Quiero leer';

  @override
  String get shelfReading => 'Leyendo';

  @override
  String get shelfRead => 'Leídos';

  @override
  String get unknownAuthor => 'Autor desconocido';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title de $author, $status, $percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libros',
      one: '1 libro',
      zero: 'Ningún libro',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Ver todo';

  @override
  String get emptyReading =>
      'Tu estante está vacío: añade el libro que estás leyendo ahora.';

  @override
  String get emptyWant =>
      'Aún no hay libros guardados para después. Añade uno que te encantaría leer.';

  @override
  String get emptyRead =>
      'Los libros que termines descansarán aquí. ¡Tú puedes!';

  @override
  String get emptyShelfGeneric => 'Este estante está vacío por ahora.';

  @override
  String get addBook => 'Añadir libro';

  @override
  String get favorite => 'Añadir a favoritos';

  @override
  String get unfavorite => 'Quitar de favoritos';

  @override
  String get ratingLabel => 'Tu valoración';

  @override
  String get notRated => 'Sin valorar aún';

  @override
  String ratingValue(String value) {
    return '$value de 5 estrellas';
  }

  @override
  String get searchHint => 'Título, autor o ISBN';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'Todos';

  @override
  String get addManually => '¿No lo encuentras? Añádelo a mano';

  @override
  String get searchIntro =>
      'Escribe un título, un autor o un ISBN para encontrar tu libro.';

  @override
  String get searchError =>
      'No pudimos buscar ahora. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String searchNoResults(String query) {
    return 'No se encontraron libros para \"$query\".';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count páginas',
      one: '1 página',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '\"$title\" está en tu estante $shelf.';
  }

  @override
  String get undo => 'Deshacer';

  @override
  String get saveError => 'No pudimos guardarlo. Inténtalo de nuevo.';

  @override
  String get addToShelfTitle => 'Añadir al estante';

  @override
  String get addOptional => 'Opcional: valóralo o márcalo como favorito';

  @override
  String get addManuallyTitle => 'Añadir un libro a mano';

  @override
  String get fieldTitle => 'Título';

  @override
  String get validationTitle => 'Escribe el título.';

  @override
  String get fieldAuthorOptional => 'Autor (opcional)';

  @override
  String get fieldPagesOptional => 'Número de páginas (opcional)';

  @override
  String get next => 'Siguiente';

  @override
  String get save => 'Guardar';

  @override
  String get bookDetailsTitle => 'Libro';

  @override
  String get bookNotFound =>
      'No encontramos este libro. Puede que se haya eliminado.';

  @override
  String get backToShelves => 'Volver a mis estantes';

  @override
  String movedToShelf(String shelf) {
    return 'Movido a $shelf.';
  }

  @override
  String get removedFavorite => 'Quitado de favoritos.';

  @override
  String deletedBook(String title) {
    return 'Se quitó \"$title\".';
  }

  @override
  String get shelfLabel => 'Estante';

  @override
  String get removeRating => 'Quitar valoración';

  @override
  String get deleteBook => 'Quitar este libro';

  @override
  String get progressLabel => 'Progreso';

  @override
  String pageOnly(int page) {
    return 'Página $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'Página $page de $total';
  }

  @override
  String get editPage => 'Editar';

  @override
  String get startFocus => 'Empezar sesión de enfoque';

  @override
  String get sessionsTitle => 'Sesiones de lectura';

  @override
  String get sessionsEmpty => 'Aún no hay sesiones de enfoque para este libro.';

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
      other: '$count páginas leídas',
      one: '1 página leída',
      zero: 'ninguna página',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => '¿En qué página estás?';

  @override
  String get pageNumber => 'Página';

  @override
  String get validationPage => 'Escribe un número de página.';

  @override
  String validationPageMax(int max) {
    return 'Este libro tiene $max páginas.';
  }

  @override
  String get helpAdding => 'Añadir libros';

  @override
  String get focusTimerTab => 'Temporizador';

  @override
  String get focusGardenTab => 'Mi jardín';

  @override
  String get focusWhatReading => '¿Qué estás leyendo?';

  @override
  String get focusNoReading =>
      'Aún no hay nada en tu estante Leyendo. Elige un libro que quieras leer y lo moveremos allí.';

  @override
  String get focusNoBooks =>
      'Primero añade un libro y luego vuelve para hacer crecer una planta mientras lees.';

  @override
  String get focusStartReading => 'Empezar a leer';

  @override
  String get focusStartPage => 'Página inicial';

  @override
  String get focusChoosePlant => 'Elige tu planta';

  @override
  String get plantFlower => 'Flor';

  @override
  String get plantBush => 'Arbusto';

  @override
  String get plantTree => 'Árbol';

  @override
  String get focusStart => 'Empezar';

  @override
  String get focusPause => 'Pausar';

  @override
  String get focusResume => 'Reanudar';

  @override
  String get focusFinish => 'Terminar';

  @override
  String get focusPaused => 'En pausa';

  @override
  String get focusFullyGrown =>
      '¡Ya creció del todo! Sigue leyendo todo lo que quieras.';

  @override
  String get focusFinishTitle => '¿En qué página te detuviste?';

  @override
  String get focusPlanted => '¡Plantada en tu jardín!';

  @override
  String get focusMarkReadTitle => '¡Llegaste a la última página!';

  @override
  String get focusMarkRead => 'Marcar como leído';

  @override
  String get focusNotNow => 'Ahora no';

  @override
  String get focusRunningPill => 'Enfoque activo';

  @override
  String get focusRunningTooltip => 'Volver a tu temporizador';

  @override
  String get gardenEmpty =>
      'Tu jardín te espera. Termina una sesión de enfoque para plantar tu primer brote.';

  @override
  String get gardenThisWeek => 'Esta semana';

  @override
  String get gardenGrown => 'Crecidas';

  @override
  String get plantComplete => 'Crecida del todo';

  @override
  String get plantPartial =>
      'Aún creciendo: un pequeño brote del que estar orgulloso';

  @override
  String plantGrowTime(int minutes) {
    return '$minutes min para crecer';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltan $count minutos para crecer del todo',
      one: 'Falta 1 minuto para crecer del todo',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'Escribe la página $min o una posterior.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return '¿Mover “$title” a tu estante Leídos?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, $percent% crecida';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'Tiempo de lectura $time';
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
      other: '$count plantas',
      one: '1 planta',
      zero: 'Aún no hay plantas',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'Leídos este año';

  @override
  String get profileTotalRead => 'Libros leídos';

  @override
  String get profileHoursFocused => 'Horas de enfoque';

  @override
  String get profileFavorites => 'Libros favoritos';

  @override
  String get profileEdit => 'Editar';

  @override
  String get profileAddFavorite => 'Añadir un libro favorito';

  @override
  String get profileEmptySlot => 'Hueco vacío';

  @override
  String get profileRecentlyRead => 'Leídos recientemente';

  @override
  String get profileNoRecent => 'Aún no hay libros terminados.';

  @override
  String get profileNoFavoritesOther => 'Aún no ha elegido favoritos.';

  @override
  String get profileGuestCard =>
      'Crea una cuenta para tener un perfil público, seguir a amigos y mostrar tus libros favoritos. Tus libros vienen contigo.';

  @override
  String get createAccountButton => 'Crear cuenta';

  @override
  String get favoritesEditorTitle => 'Tus 4 libros favoritos';

  @override
  String get favoritesEditorHint =>
      'Arrastra o usa las flechas para cambiar el orden.';

  @override
  String get favoritesPickTitle => 'Elige un favorito';

  @override
  String get favoritesSearchHint => 'Busca en tus libros';

  @override
  String get favoritesNoBooks =>
      'Primero añade libros a tus estantes y luego elige aquí tus favoritos.';

  @override
  String get favoritesNoMatch => 'Ningún libro coincide.';

  @override
  String get favoritesAdd => 'Añadir un libro';

  @override
  String get favoritesSaved => 'Favoritos guardados';

  @override
  String get moveUp => 'Subir';

  @override
  String get moveDown => 'Bajar';

  @override
  String get removeFavorite => 'Quitar de favoritos';

  @override
  String get follow => 'Seguir';

  @override
  String get followingButton => 'Siguiendo';

  @override
  String get friendsSearchHint => 'Busca amigos por @usuario o nombre';

  @override
  String get friendsNoResults =>
      'No encontramos a nadie. Revisa el @usuario e inténtalo de nuevo.';

  @override
  String get friendsFollowingEmpty => 'Aún no sigues a nadie.';

  @override
  String get friendsFeedTitle => 'Lo que leen tus amigos';

  @override
  String get friendsFeedEmpty =>
      'Sigue a amigos para ver lo que están leyendo.';

  @override
  String get friendsFeedQuiet =>
      'Tus amigos aún no han compartido nada. ¡Vuelve pronto!';

  @override
  String get friendsFind => 'Buscar amigos';

  @override
  String get friendsGuestTitle => 'Amigos necesita una cuenta';

  @override
  String get friendsGuestBody =>
      'Para seguir a amigos y compartir lo que lees necesitas un perfil público. Crea una cuenta y tus libros de invitado vienen contigo.';

  @override
  String get friendsYou => 'Tú';

  @override
  String get timeJustNow => 'ahora mismo';

  @override
  String get timeYesterday => 'ayer';

  @override
  String profileNotFound(String username) {
    return 'No encontramos a @$username.';
  }

  @override
  String followedMessage(String name) {
    return 'Ahora sigues a $name.';
  }

  @override
  String unfollowedMessage(String name) {
    return 'Dejaste de seguir a $name.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'Siguiendo ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name empezó a leer $title';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name terminó $title';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name marcó como favorito $title';
  }

  @override
  String activityRated(String name, String title) {
    return '$name valoró $title';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name leyó $title durante $minutes min';
  }

  @override
  String timeMinutesAgo(int count) {
    return 'hace $count min';
  }

  @override
  String timeHoursAgo(int count) {
    return 'hace $count h';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count días',
      one: 'hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'Favorito $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours h';
  }

  @override
  String get shelfOrderSaved => 'Nuevo orden guardado.';

  @override
  String get moveLeft => 'Mover a la izquierda';

  @override
  String get moveRight => 'Mover a la derecha';

  @override
  String get reorderHint =>
      'Mantén pulsado un libro y arrástralo para cambiar su lugar, o usa las flechas.';

  @override
  String get addConfirm => 'Añadir';

  @override
  String friendsFollowersCount(int count) {
    return 'Seguidores ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'Aún nadie te sigue. ¡Comparte tu @usuario con tus amigos!';

  @override
  String get newFollowersTitle => 'Nuevos seguidores';

  @override
  String get followBack => 'Seguir también';

  @override
  String get newFollowersSeen => 'Entendido';

  @override
  String followedYouWhen(String when) {
    return 'Empezó a seguirte · $when';
  }

  @override
  String get settingsFont => 'Fuente';

  @override
  String get fontDefault => 'Predeterminada';

  @override
  String get settingsTextSize => 'Tamaño del texto';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample =>
      'Las mejores historias crecen página a página.';

  @override
  String get settingsTextSmaller => 'Texto más pequeño';

  @override
  String get settingsTextLarger => 'Texto más grande';

  @override
  String get settingsResetAppearance => 'Restablecer la apariencia';

  @override
  String get settingsResetDone => 'La apariencia volvió a la predeterminada.';

  @override
  String get settingsDefaultPlant => 'Planta predeterminada';

  @override
  String get settingsDefaultPlantHint => 'Ya elegida al abrir el temporizador.';

  @override
  String get settingsFinishAlert => 'Sonido y vibración';

  @override
  String get settingsFinishAlertHint =>
      'Un suave aviso cuando tu planta haya crecido del todo.';

  @override
  String get settingsHelpAbout => 'Ayuda e información';

  @override
  String get settingsReplayTutorial => 'Ver el tutorial otra vez';

  @override
  String get settingsHelpHint => 'Respuestas cortas a preguntas frecuentes';

  @override
  String settingsAbout(String appName) {
    return 'Acerca de $appName';
  }

  @override
  String aboutVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get aboutDescription =>
      'Un acogedor registro de lectura: estantes para tus libros, un jardín que crece mientras lees y amigos con quienes compartirlo.';

  @override
  String get aboutCourse => 'Hecho para la asignatura de Desarrollo Móvil.';

  @override
  String get aboutMembers => 'Integrantes del grupo';

  @override
  String get helpIntro =>
      'Respuestas cortas a preguntas frecuentes. Toca un tema para abrirlo.';

  @override
  String get helpFocusGarden => 'Enfoque y jardín';

  @override
  String get helpStillStuck =>
      '¿Quieres ver el recorrido de bienvenida otra vez?';

  @override
  String get helpShelvesQ1 => '¿Qué son los tres estantes?';

  @override
  String get helpShelvesA1 =>
      'Leyendo es lo que tienes abierto ahora, Quiero leer es tu lista de deseos y Leídos es todo lo que terminaste.';

  @override
  String get helpShelvesQ2 => '¿Cómo muevo un libro a otro estante?';

  @override
  String get helpShelvesA2 =>
      'Toca el libro y elige Quiero leer, Leyendo o Leídos arriba. Puedes deshacerlo enseguida.';

  @override
  String get helpShelvesQ3 => '¿Puedo cambiar el orden de mis libros?';

  @override
  String get helpShelvesA3 =>
      'Sí. Mantén pulsado un libro y arrástralo (o arrástralo con el ratón). Las flechas de \"Ver todo\" también sirven.';

  @override
  String get helpAddingQ1 => '¿Cómo añado un libro?';

  @override
  String get helpAddingA1 =>
      'Toca \"Añadir libro\", escribe un título, autor o ISBN, toca el resultado, elige un estante y toca Añadir.';

  @override
  String get helpAddingQ2 => 'Mi libro no aparece en la búsqueda.';

  @override
  String get helpAddingA2 =>
      'Toca \"¿No lo encuentras? Añádelo a mano\" y escribe el título. El autor y las páginas son opcionales.';

  @override
  String get helpAddingQ3 => '¿Cómo valoro un libro o lo marco como favorito?';

  @override
  String get helpAddingA3 =>
      'Abre el libro y toca las estrellas (la mitad izquierda da media estrella) o el corazón.';

  @override
  String get helpFocusQ1 => '¿Cómo funciona el temporizador de enfoque?';

  @override
  String get helpFocusA1 =>
      'Elige un libro de Leyendo, tu página inicial y una planta, y toca Empezar. La planta crece mientras lees.';

  @override
  String get helpFocusQ2 => '¿Y si paro antes?';

  @override
  String get helpFocusA2 =>
      'No pasa nada malo. Tu planta va al jardín con el tamaño que alcanzó y tu página se guarda.';

  @override
  String get helpFocusQ3 => '¿El temporizador sigue si me voy?';

  @override
  String get helpFocusA3 =>
      'Sí, aunque cierres la página. Un botón \"Enfoque activo\" arriba te trae de vuelta.';

  @override
  String get helpProfileQ1 => '¿Cómo elijo mis 4 libros favoritos?';

  @override
  String get helpProfileA1 =>
      'En tu perfil, toca un hueco vacío o Editar, elige libros y arrástralos para ordenarlos.';

  @override
  String get helpProfileQ2 => '¿Qué es \"Leídos recientemente\"?';

  @override
  String get helpProfileA2 =>
      'Los últimos 4 libros que moviste a Leídos, con tus estrellas.';

  @override
  String get helpFriendsQ1 => '¿Cómo encuentro a un amigo?';

  @override
  String get helpFriendsA1 =>
      'Escribe su @usuario (o solo las primeras letras) en \"Buscar amigos\" y toca Seguir.';

  @override
  String get helpFriendsQ2 => '¿Qué aparece en el feed?';

  @override
  String get helpFriendsA2 =>
      'Cuando las personas que sigues empiezan o terminan un libro, lo valoran o lo marcan como favorito, o leen 5 minutos o más.';

  @override
  String get helpFriendsQ3 => '¿Por qué no puedo usar Amigos como invitado?';

  @override
  String get helpFriendsA3 =>
      'Tus amigos necesitan un perfil real para encontrarte. Crea una cuenta y tus libros vienen contigo.';

  @override
  String get helpSettingsQ1 => '¿Puedo agrandar el texto?';

  @override
  String get helpSettingsA1 =>
      'Sí. En Ajustes, mueve el control Tamaño del texto. La frase de ejemplo muestra el nuevo tamaño al instante.';

  @override
  String get helpSettingsQ2 => '¿Cómo cambio el idioma?';

  @override
  String get helpSettingsA2 =>
      'Toca la bandera en Ajustes o en la página de inicio de sesión y elige tu idioma.';

  @override
  String get helpAccountQ1 => '¿Qué pasa con mis libros como invitado?';

  @override
  String get helpAccountA1 =>
      'Se guardan en línea, pero solo en la cuenta de invitado de este navegador. Crea una cuenta para mantenerlos a salvo.';

  @override
  String get helpAccountQ2 => '¿Cómo cierro sesión?';

  @override
  String get helpAccountA2 =>
      'Toca tu avatar arriba a la derecha y luego Cerrar sesión.';

  @override
  String get onboardingSkip => 'Saltar';

  @override
  String get onboardingStart => 'Empezar';

  @override
  String onboardingStep(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get onboarding1Title => 'Tus libros, en estantes';

  @override
  String get onboarding1Body =>
      'Añade un libro en pocos toques y míralo en tu estante Leyendo, Quiero leer o Leídos.';

  @override
  String get onboarding2Title => 'Haz crecer plantas mientras lees';

  @override
  String get onboarding2Body =>
      'Inicia el temporizador, elige una flor, un arbusto o un árbol y míralo crecer. Cada planta va a tu jardín.';

  @override
  String get onboarding3Title => 'Sigue a tus amigos';

  @override
  String get onboarding3Body =>
      'Mira lo que tus amigos empiezan, terminan y aman, y comparte tus propias lecturas.';

  @override
  String tourProgress(int current, int total) {
    return '$current de $total';
  }

  @override
  String get tourBack => 'Atrás';

  @override
  String get tourDone => 'Listo';

  @override
  String get tourAddTitle => 'Añade un libro';

  @override
  String get tourAddBody =>
      'Empieza aquí: busca por título, autor o ISBN y pon el libro en una estantería.';

  @override
  String get tourShelvesTitle => 'Tus estanterías';

  @override
  String get tourShelvesBody =>
      'Leyendo, Quiero leer y Leído. Toca un libro para abrirlo, puntuarlo o moverlo.';

  @override
  String get tourHelpTitle => 'Ayuda en cada pantalla';

  @override
  String get tourHelpBody =>
      '¿Dudas? El botón ? explica la pantalla en la que estás.';

  @override
  String get tourAccountTitle => 'Tu cuenta';

  @override
  String get tourAccountBody =>
      'Toca tu foto para ver tu cuenta, crear una o cerrar sesión.';

  @override
  String get tourFocusTitle => 'Lee y cultiva una planta';

  @override
  String get tourFocusBody =>
      'Elige un libro y una planta y toca Empezar. La planta crece mientras lees.';

  @override
  String get tourGardenTitle => 'Tu jardín';

  @override
  String get tourGardenBody =>
      'Cada sesión de lectura deja una planta aquí, con tus minutos de la semana.';

  @override
  String get tourFriendsTitle => 'Amigos';

  @override
  String get tourFriendsBody =>
      'Busca amigos por @usuario, síguelos y mira qué están leyendo.';

  @override
  String get tourFriendsGuestBody =>
      'Los amigos necesitan una cuenta. Crea una aquí y tus libros vienen contigo.';

  @override
  String get tourProfileTitle => 'Tu perfil';

  @override
  String get tourProfileBody =>
      'Elige tus 4 libros favoritos y mira lo último que leíste.';

  @override
  String get tourSettingsTitle => 'A tu manera';

  @override
  String get tourSettingsBody =>
      'Cambia el tema, los colores, la fuente y el tamaño del texto.';

  @override
  String get tourReplayTitle => 'Verlo de nuevo';

  @override
  String get tourReplayBody =>
      'Puedes repetir este recorrido cuando quieras desde aquí. ¡Feliz lectura!';
}
