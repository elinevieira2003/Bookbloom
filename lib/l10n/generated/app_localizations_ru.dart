// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTagline => 'Растите вместе с книгами, страница за страницей.';

  @override
  String get navShelves => 'Полки';

  @override
  String get navFocus => 'Фокус';

  @override
  String get navFriends => 'Друзья';

  @override
  String get navProfile => 'Профиль';

  @override
  String get navSettings => 'Настройки';

  @override
  String get helpTooltip => 'Помощь';

  @override
  String get accountTooltip => 'Аккаунт';

  @override
  String get helpTitle => 'Помощь';

  @override
  String get accountGuest => 'Гость';

  @override
  String get accountGuestInfo =>
      'Гость: ваши данные сохранены только в аккаунте этого устройства. Создайте аккаунт, чтобы они были в безопасности.';

  @override
  String get close => 'Закрыть';

  @override
  String get settingsAppearance => 'Оформление';

  @override
  String get settingsThemeMode => 'Тема';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get settingsColorTheme => 'Цвета приложения';

  @override
  String get colorBrown => 'Коричневый';

  @override
  String get colorWine => 'Винный';

  @override
  String get colorPetrol => 'Морская волна';

  @override
  String get colorRust => 'Ржавый';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get backTooltip => 'Назад';

  @override
  String get loginModeSignIn => 'Войти';

  @override
  String get loginModeCreate => 'Создать аккаунт';

  @override
  String get loginEmail => 'Эл. почта';

  @override
  String get loginPassword => 'Пароль';

  @override
  String get loginConfirmPassword => 'Повторите пароль';

  @override
  String get loginShowPassword => 'Показать пароль';

  @override
  String get loginHidePassword => 'Скрыть пароль';

  @override
  String get loginForgotPassword => 'Забыли пароль?';

  @override
  String get loginGoogle => 'Продолжить с Google';

  @override
  String get loginGuest => 'Продолжить без аккаунта';

  @override
  String get loginOr => 'или';

  @override
  String loginMadeBy(String members) {
    return 'Авторы: $members';
  }

  @override
  String get loginBackToApp => 'Вернуться в приложение';

  @override
  String get loginUpgradeHint =>
      'Создайте аккаунт, чтобы сохранить книги. Всё, что вы добавили как гость, останется с вами.';

  @override
  String get loginDemoMode =>
      'Демо-режим: Firebase ещё не подключён, поэтому аккаунты живут только до перезагрузки страницы.';

  @override
  String get loginSignInInstead => 'Лучше войти';

  @override
  String get validationEmail =>
      'Введите корректный адрес, например name@example.com.';

  @override
  String get validationPasswordEmpty => 'Введите пароль.';

  @override
  String get validationPasswordShort => 'Используйте не меньше 6 символов.';

  @override
  String get validationPasswordMismatch => 'Пароли не совпадают.';

  @override
  String get errInvalidEmail => 'Адрес выглядит неверно. Проверьте опечатки.';

  @override
  String get errWrongCredentials => 'Неверная почта или пароль.';

  @override
  String get errEmailInUse => 'Аккаунт с этой почтой уже существует.';

  @override
  String get errWeakPassword =>
      'Выберите пароль понадёжнее (не меньше 6 символов).';

  @override
  String get errNetwork =>
      'Нет интернета. Проверьте подключение и попробуйте снова.';

  @override
  String get errTooManyRequests =>
      'Слишком много попыток. Подождите минуту и попробуйте снова.';

  @override
  String get errUserDisabled => 'Этот аккаунт отключён.';

  @override
  String get errPopupBlocked =>
      'Браузер заблокировал окно Google. Разрешите всплывающие окна и попробуйте снова.';

  @override
  String get errProviderDisabled => 'Этот способ входа сейчас недоступен.';

  @override
  String get errUnknown => 'Что-то пошло не так. Попробуйте снова.';

  @override
  String get resetTitle => 'Сброс пароля';

  @override
  String get resetBody =>
      'Мы отправим на почту ссылку, чтобы задать новый пароль.';

  @override
  String get resetSend => 'Отправить ссылку';

  @override
  String resetSent(String email) {
    return 'Проверьте почту: мы отправили ссылку на $email.';
  }

  @override
  String get cancel => 'Отмена';

  @override
  String get welcomeSignedIn => 'Добро пожаловать! Вы вошли.';

  @override
  String get guestLinkedMessage =>
      'Аккаунт создан. Ваши гостевые книги сохранены в нём.';

  @override
  String get guestNotMergedMessage =>
      'Вы вошли в существующий аккаунт. Книги, добавленные как гость, в него не перенесены.';

  @override
  String get usernameTitle => 'Выберите @имя';

  @override
  String get usernameBody =>
      'По нему вас найдут друзья. Используйте 3–20 строчных латинских букв, цифр или _.';

  @override
  String get usernameLabel => 'Имя пользователя';

  @override
  String get usernameChecking => 'Проверяем…';

  @override
  String get usernameAvailable => 'Свободно!';

  @override
  String get usernameTaken => 'Уже занято. Попробуйте другое.';

  @override
  String get usernameInvalid =>
      'Используйте 3–20 строчных латинских букв, цифр или _.';

  @override
  String get usernameCheckFailed => 'Не удалось проверить. Попробуйте снова.';

  @override
  String get usernameContinue => 'Продолжить';

  @override
  String get accountSignInOrCreate => 'Создать аккаунт / Войти';

  @override
  String get accountLogOut => 'Выйти';

  @override
  String get logoutGuestTitle => 'Выйти из гостевого аккаунта?';

  @override
  String get logoutGuestBody =>
      'После выхода гостевые книги нельзя восстановить. Сначала создайте аккаунт, чтобы сохранить их.';

  @override
  String get logoutGuestConfirm => 'Выйти и потерять данные';

  @override
  String get languagePickerTitle => 'Выберите язык';

  @override
  String get languageSearch => 'Поиск языка';

  @override
  String get languageNoResults => 'Язык не найден.';

  @override
  String get languageButtonTooltip => 'Сменить язык';

  @override
  String get loadingLabel => 'Загрузка…';

  @override
  String get retry => 'Повторить';

  @override
  String get loadError =>
      'Не удалось загрузить. Проверьте подключение и попробуйте снова.';

  @override
  String get shelfWant => 'Хочу прочитать';

  @override
  String get shelfReading => 'Читаю';

  @override
  String get shelfRead => 'Прочитано';

  @override
  String get unknownAuthor => 'Неизвестный автор';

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
      other: '$count книги',
      many: '$count книг',
      few: '$count книги',
      one: '$count книга',
      zero: 'Нет книг',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Все';

  @override
  String get emptyReading =>
      'Полка пуста — добавьте книгу, которую читаете сейчас.';

  @override
  String get emptyWant =>
      'Пока нет книг на потом. Добавьте ту, которую хотите прочитать.';

  @override
  String get emptyRead =>
      'Здесь будут отдыхать прочитанные книги. У вас всё получится!';

  @override
  String get emptyShelfGeneric => 'Эта полка пока пуста.';

  @override
  String get addBook => 'Добавить книгу';

  @override
  String get favorite => 'В избранное';

  @override
  String get unfavorite => 'Убрать из избранного';

  @override
  String get ratingLabel => 'Ваша оценка';

  @override
  String get notRated => 'Ещё не оценено';

  @override
  String ratingValue(String value) {
    return '$value из 5 звёзд';
  }

  @override
  String get searchHint => 'Название, автор или ISBN';

  @override
  String get clearSearch => 'Очистить поиск';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'Все';

  @override
  String get addManually => 'Не нашли? Добавьте вручную';

  @override
  String get searchIntro =>
      'Введите название, автора или ISBN, чтобы найти книгу.';

  @override
  String get searchError =>
      'Не удалось выполнить поиск. Проверьте подключение и попробуйте снова.';

  @override
  String searchNoResults(String query) {
    return 'По запросу «$query» книг не найдено.';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count страницы',
      many: '$count страниц',
      few: '$count страницы',
      one: '$count страница',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '«$title» теперь на полке «$shelf».';
  }

  @override
  String get undo => 'Отменить';

  @override
  String get saveError => 'Не удалось сохранить. Попробуйте снова.';

  @override
  String get addToShelfTitle => 'Поставить на полку';

  @override
  String get addOptional => 'Необязательно: оцените или добавьте в избранное';

  @override
  String get addManuallyTitle => 'Добавить книгу вручную';

  @override
  String get fieldTitle => 'Название';

  @override
  String get validationTitle => 'Введите название.';

  @override
  String get fieldAuthorOptional => 'Автор (необязательно)';

  @override
  String get fieldPagesOptional => 'Число страниц (необязательно)';

  @override
  String get next => 'Далее';

  @override
  String get save => 'Сохранить';

  @override
  String get bookDetailsTitle => 'Книга';

  @override
  String get bookNotFound =>
      'Не удалось найти эту книгу. Возможно, она удалена.';

  @override
  String get backToShelves => 'К моим полкам';

  @override
  String movedToShelf(String shelf) {
    return 'Перемещено: $shelf.';
  }

  @override
  String get removedFavorite => 'Убрано из избранного.';

  @override
  String deletedBook(String title) {
    return '«$title» удалена.';
  }

  @override
  String get shelfLabel => 'Полка';

  @override
  String get removeRating => 'Убрать оценку';

  @override
  String get deleteBook => 'Удалить книгу';

  @override
  String get progressLabel => 'Прогресс';

  @override
  String pageOnly(int page) {
    return 'Стр. $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'Стр. $page из $total';
  }

  @override
  String get editPage => 'Изменить';

  @override
  String get startFocus => 'Начать сеанс фокуса';

  @override
  String get sessionsTitle => 'Сеансы чтения';

  @override
  String get sessionsEmpty => 'Для этой книги ещё нет сеансов фокуса.';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мин',
      one: '1 мин',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'прочитано $count страницы',
      many: 'прочитано $count страниц',
      few: 'прочитано $count страницы',
      one: 'прочитана $count страница',
      zero: 'ни одной страницы',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'На какой вы странице?';

  @override
  String get pageNumber => 'Страница';

  @override
  String get validationPage => 'Введите номер страницы.';

  @override
  String validationPageMax(int max) {
    return 'В этой книге $max стр.';
  }

  @override
  String get helpAdding => 'Добавление книг';

  @override
  String get focusTimerTab => 'Таймер';

  @override
  String get focusGardenTab => 'Мой сад';

  @override
  String get focusWhatReading => 'Что вы читаете?';

  @override
  String get focusNoReading =>
      'На полке «Читаю» пока пусто. Выберите книгу, которую хотите прочитать, и мы переставим её туда.';

  @override
  String get focusNoBooks =>
      'Сначала добавьте книгу, а потом выращивайте растение за чтением.';

  @override
  String get focusStartReading => 'Начать читать';

  @override
  String get focusStartPage => 'Начальная страница';

  @override
  String get focusChoosePlant => 'Выберите растение';

  @override
  String get plantFlower => 'Цветок';

  @override
  String get plantBush => 'Куст';

  @override
  String get plantTree => 'Дерево';

  @override
  String get focusStart => 'Начать';

  @override
  String get focusPause => 'Пауза';

  @override
  String get focusResume => 'Продолжить';

  @override
  String get focusFinish => 'Завершить';

  @override
  String get focusPaused => 'На паузе';

  @override
  String get focusFullyGrown => 'Выросло полностью! Читайте сколько хотите.';

  @override
  String get focusFinishTitle => 'На какой странице вы остановились?';

  @override
  String get focusPlanted => 'Посажено в вашем саду!';

  @override
  String get focusMarkReadTitle => 'Вы дошли до последней страницы!';

  @override
  String get focusMarkRead => 'Отметить как прочитанную';

  @override
  String get focusNotNow => 'Не сейчас';

  @override
  String get focusRunningPill => 'Идёт фокус';

  @override
  String get focusRunningTooltip => 'Вернуться к таймеру';

  @override
  String get gardenEmpty =>
      'Ваш сад ждёт. Завершите сеанс фокуса, чтобы посадить первый росток.';

  @override
  String get gardenThisWeek => 'На этой неделе';

  @override
  String get gardenGrown => 'Выросло';

  @override
  String get plantComplete => 'Выросло полностью';

  @override
  String get plantPartial =>
      'Ещё растёт: маленький росток, которым можно гордиться';

  @override
  String plantGrowTime(int minutes) {
    return '$minutes мин на рост';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count минуты до полного роста',
      many: 'Ещё $count минут до полного роста',
      few: 'Ещё $count минуты до полного роста',
      one: 'Ещё $count минута до полного роста',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'Введите страницу $min или дальше.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return 'Переставить «$title» на полку «Прочитано»?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, выросло на $percent%';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'Время чтения $time';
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
      other: '$count растения',
      many: '$count растений',
      few: '$count растения',
      one: '$count растение',
      zero: 'Пока нет растений',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'Прочитано в этом году';

  @override
  String get profileTotalRead => 'Прочитано книг';

  @override
  String get profileHoursFocused => 'Часов фокуса';

  @override
  String get profileFavorites => 'Любимые книги';

  @override
  String get profileEdit => 'Изменить';

  @override
  String get profileAddFavorite => 'Добавить любимую книгу';

  @override
  String get profileEmptySlot => 'Пустое место';

  @override
  String get profileRecentlyRead => 'Недавно прочитанные';

  @override
  String get profileNoRecent => 'Пока нет прочитанных книг.';

  @override
  String get profileNoFavoritesOther => 'Любимые книги пока не выбраны.';

  @override
  String get profileGuestCard =>
      'Создайте аккаунт, чтобы получить публичный профиль, подписываться на друзей и показывать любимые книги. Ваши книги останутся с вами.';

  @override
  String get createAccountButton => 'Создать аккаунт';

  @override
  String get favoritesEditorTitle => 'Ваши 4 любимые книги';

  @override
  String get favoritesEditorHint =>
      'Перетаскивайте или используйте стрелки, чтобы изменить порядок.';

  @override
  String get favoritesPickTitle => 'Выберите любимую';

  @override
  String get favoritesSearchHint => 'Поиск по вашим книгам';

  @override
  String get favoritesNoBooks =>
      'Сначала добавьте книги на полки, а потом выберите здесь любимые.';

  @override
  String get favoritesNoMatch => 'Ни одна книга не подходит.';

  @override
  String get favoritesAdd => 'Добавить книгу';

  @override
  String get favoritesSaved => 'Любимые книги сохранены';

  @override
  String get moveUp => 'Вверх';

  @override
  String get moveDown => 'Вниз';

  @override
  String get removeFavorite => 'Убрать из любимых';

  @override
  String get follow => 'Подписаться';

  @override
  String get followingButton => 'Вы подписаны';

  @override
  String get friendsSearchHint => 'Найти друзей по @имени или имени';

  @override
  String get friendsNoResults =>
      'Никого не нашли. Проверьте @имя и попробуйте снова.';

  @override
  String get friendsFollowingEmpty => 'Вы пока ни на кого не подписаны.';

  @override
  String get friendsFeedTitle => 'Что читают друзья';

  @override
  String get friendsFeedEmpty =>
      'Подпишитесь на друзей, чтобы видеть, что они читают.';

  @override
  String get friendsFeedQuiet =>
      'Друзья пока ничем не поделились. Загляните позже!';

  @override
  String get friendsFind => 'Найти друзей';

  @override
  String get friendsGuestTitle => 'Для друзей нужен аккаунт';

  @override
  String get friendsGuestBody =>
      'Чтобы подписываться на друзей и делиться чтением, нужен публичный профиль. Создайте аккаунт — гостевые книги останутся с вами.';

  @override
  String get friendsYou => 'Вы';

  @override
  String get timeJustNow => 'только что';

  @override
  String get timeYesterday => 'вчера';

  @override
  String profileNotFound(String username) {
    return 'Не удалось найти @$username.';
  }

  @override
  String followedMessage(String name) {
    return 'Вы подписались на $name.';
  }

  @override
  String unfollowedMessage(String name) {
    return 'Вы отписались от $name.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'Подписки ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name начинает читать $title';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name дочитывает $title';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name добавляет $title в любимые';
  }

  @override
  String activityRated(String name, String title) {
    return '$name оценивает $title';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name читает $title $minutes мин';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count мин назад';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count ч назад';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня назад',
      many: '$count дней назад',
      few: '$count дня назад',
      one: '$count день назад',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'Любимая $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours ч';
  }

  @override
  String get shelfOrderSaved => 'Новый порядок сохранён.';

  @override
  String get moveLeft => 'Сдвинуть влево';

  @override
  String get moveRight => 'Сдвинуть вправо';

  @override
  String get reorderHint =>
      'Нажмите и удерживайте книгу, затем перетащите её на новое место, или используйте стрелки.';

  @override
  String get addConfirm => 'Добавить';

  @override
  String friendsFollowersCount(int count) {
    return 'Подписчики ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'На вас пока никто не подписан. Поделитесь своим @именем с друзьями!';

  @override
  String get newFollowersTitle => 'Новые подписчики';

  @override
  String get followBack => 'Подписаться в ответ';

  @override
  String get newFollowersSeen => 'Понятно';

  @override
  String followedYouWhen(String when) {
    return 'Подписан(а) на вас · $when';
  }

  @override
  String get settingsFont => 'Шрифт';

  @override
  String get fontDefault => 'По умолчанию';

  @override
  String get settingsTextSize => 'Размер текста';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample =>
      'Лучшие истории растут страница за страницей.';

  @override
  String get settingsTextSmaller => 'Текст меньше';

  @override
  String get settingsTextLarger => 'Текст больше';

  @override
  String get settingsResetAppearance => 'Сбросить оформление';

  @override
  String get settingsResetDone => 'Оформление сброшено.';

  @override
  String get settingsDefaultPlant => 'Растение по умолчанию';

  @override
  String get settingsDefaultPlantHint =>
      'Уже выбрано, когда вы открываете таймер.';

  @override
  String get settingsFinishAlert => 'Звук и вибрация';

  @override
  String get settingsFinishAlertHint =>
      'Мягкий сигнал, когда растение полностью вырастет.';

  @override
  String get settingsHelpAbout => 'Помощь и о приложении';

  @override
  String get settingsReplayTutorial => 'Показать обучение снова';

  @override
  String get settingsHelpHint => 'Короткие ответы на частые вопросы';

  @override
  String settingsAbout(String appName) {
    return 'О приложении $appName';
  }

  @override
  String aboutVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get aboutDescription =>
      'Уютный дневник чтения: полки для книг, сад, который растёт, пока вы читаете, и друзья, с которыми можно делиться.';

  @override
  String get aboutCourse => 'Сделано для курса по мобильной разработке.';

  @override
  String get aboutMembers => 'Участники группы';

  @override
  String get helpIntro =>
      'Короткие ответы на частые вопросы. Нажмите на тему, чтобы открыть её.';

  @override
  String get helpFocusGarden => 'Фокус и сад';

  @override
  String get helpStillStuck => 'Хотите снова посмотреть приветствие?';

  @override
  String get helpShelvesQ1 => 'Что за три полки?';

  @override
  String get helpShelvesA1 =>
      '«Читаю» — то, что вы читаете сейчас, «Хочу прочитать» — список желаний, «Прочитано» — всё, что вы закончили.';

  @override
  String get helpShelvesQ2 => 'Как переставить книгу на другую полку?';

  @override
  String get helpShelvesA2 =>
      'Нажмите на книгу и выберите вверху «Хочу прочитать», «Читаю» или «Прочитано». Это можно сразу отменить.';

  @override
  String get helpShelvesQ3 => 'Можно ли поменять порядок книг?';

  @override
  String get helpShelvesA3 =>
      'Да. Нажмите и удерживайте книгу, затем перетащите (или просто перетащите мышью). Стрелки в разделе «Все» тоже работают.';

  @override
  String get helpAddingQ1 => 'Как добавить книгу?';

  @override
  String get helpAddingA1 =>
      'Нажмите «Добавить книгу», введите название, автора или ISBN, нажмите на результат, выберите полку и нажмите «Добавить».';

  @override
  String get helpAddingQ2 => 'Моей книги нет в поиске.';

  @override
  String get helpAddingA2 =>
      'Нажмите «Не нашли? Добавьте вручную» и введите название. Автор и страницы — по желанию.';

  @override
  String get helpAddingQ3 => 'Как оценить книгу или добавить её в избранное?';

  @override
  String get helpAddingA3 =>
      'Откройте книгу и нажмите на звёзды (левая половина — ползвезды) или на сердце.';

  @override
  String get helpFocusQ1 => 'Как работает таймер фокуса?';

  @override
  String get helpFocusA1 =>
      'Выберите книгу с полки «Читаю», начальную страницу и растение, затем нажмите «Начать». Растение растёт, пока вы читаете.';

  @override
  String get helpFocusQ2 => 'А если я остановлюсь раньше?';

  @override
  String get helpFocusA2 =>
      'Ничего страшного. Растение попадёт в сад того размера, до которого выросло, а страница сохранится.';

  @override
  String get helpFocusQ3 => 'Таймер идёт, если я ухожу?';

  @override
  String get helpFocusA3 =>
      'Да, даже если закрыть страницу. Кнопка «Идёт фокус» вверху вернёт вас обратно.';

  @override
  String get helpProfileQ1 => 'Как выбрать 4 любимые книги?';

  @override
  String get helpProfileA1 =>
      'В профиле нажмите на пустое место или «Изменить», выберите книги и перетащите их в нужном порядке.';

  @override
  String get helpProfileQ2 => 'Что такое «Недавно прочитанные»?';

  @override
  String get helpProfileA2 =>
      'Последние 4 книги, которые вы переставили на «Прочитано», с вашими звёздами.';

  @override
  String get helpFriendsQ1 => 'Как найти друга?';

  @override
  String get helpFriendsA1 =>
      'Введите его @имя (или первые буквы) в поле «Найти друзей» и нажмите «Подписаться».';

  @override
  String get helpFriendsQ2 => 'Что показывается в ленте?';

  @override
  String get helpFriendsA2 =>
      'Когда люди, на которых вы подписаны, начинают или заканчивают книгу, оценивают её или добавляют в любимые, или читают 5 минут и дольше.';

  @override
  String get helpFriendsQ3 => 'Почему гостю недоступны Друзья?';

  @override
  String get helpFriendsA3 =>
      'Друзьям нужен настоящий профиль, чтобы найти вас. Создайте аккаунт — книги останутся с вами.';

  @override
  String get helpSettingsQ1 => 'Можно увеличить текст?';

  @override
  String get helpSettingsA1 =>
      'Да. В настройках передвиньте ползунок «Размер текста». Пример сразу покажет новый размер.';

  @override
  String get helpSettingsQ2 => 'Как сменить язык?';

  @override
  String get helpSettingsA2 =>
      'Нажмите на флаг в настройках или на странице входа и выберите язык.';

  @override
  String get helpAccountQ1 => 'Что будет с моими книгами в гостевом режиме?';

  @override
  String get helpAccountA1 =>
      'Они сохранены онлайн, но только в гостевом аккаунте этого браузера. Создайте аккаунт, чтобы их сохранить.';

  @override
  String get helpAccountQ2 => 'Как выйти?';

  @override
  String get helpAccountA2 => 'Нажмите на аватар вверху справа, затем «Выйти».';

  @override
  String get onboardingSkip => 'Пропустить';

  @override
  String get onboardingStart => 'Начать';

  @override
  String onboardingStep(int current, int total) {
    return 'Шаг $current из $total';
  }

  @override
  String get onboarding1Title => 'Ваши книги на полках';

  @override
  String get onboarding1Body =>
      'Добавьте книгу в пару касаний и увидите её на полке «Читаю», «Хочу прочитать» или «Прочитано».';

  @override
  String get onboarding2Title => 'Выращивайте растения за чтением';

  @override
  String get onboarding2Body =>
      'Запустите таймер, выберите цветок, куст или дерево и смотрите, как оно растёт. Каждое растение попадает в ваш сад.';

  @override
  String get onboarding3Title => 'Подписывайтесь на друзей';

  @override
  String get onboarding3Body =>
      'Смотрите, что друзья начинают, заканчивают и любят, и делитесь своим чтением.';

  @override
  String tourProgress(int current, int total) {
    return '$current из $total';
  }

  @override
  String get tourBack => 'Назад';

  @override
  String get tourDone => 'Готово';

  @override
  String get tourAddTitle => 'Добавьте книгу';

  @override
  String get tourAddBody =>
      'Начните здесь: найдите книгу по названию, автору или ISBN и поставьте её на полку.';

  @override
  String get tourShelvesTitle => 'Ваши полки';

  @override
  String get tourShelvesBody =>
      'Читаю, Хочу прочитать и Прочитано. Нажмите на книгу, чтобы открыть, оценить или переместить её.';

  @override
  String get tourHelpTitle => 'Помощь на каждом экране';

  @override
  String get tourHelpBody => 'Сомневаетесь? Кнопка ? объясняет текущий экран.';

  @override
  String get tourAccountTitle => 'Ваш аккаунт';

  @override
  String get tourAccountBody =>
      'Нажмите на фото, чтобы открыть аккаунт, создать его или выйти.';

  @override
  String get tourFocusTitle => 'Читайте и растите растение';

  @override
  String get tourFocusBody =>
      'Выберите книгу и растение и нажмите «Начать». Растение растёт, пока вы читаете.';

  @override
  String get tourGardenTitle => 'Ваш сад';

  @override
  String get tourGardenBody =>
      'Каждое чтение оставляет здесь растение, а также ваши минуты за неделю.';

  @override
  String get tourFriendsTitle => 'Друзья';

  @override
  String get tourFriendsBody =>
      'Ищите друзей по @имени, подписывайтесь и смотрите, что они читают.';

  @override
  String get tourFriendsGuestBody =>
      'Для друзей нужен аккаунт. Создайте его здесь — ваши книги останутся с вами.';

  @override
  String get tourProfileTitle => 'Ваш профиль';

  @override
  String get tourProfileBody =>
      'Выберите 4 любимые книги и смотрите, что прочитали недавно.';

  @override
  String get tourSettingsTitle => 'Под себя';

  @override
  String get tourSettingsBody => 'Меняйте тему, цвета, шрифт и размер текста.';

  @override
  String get tourReplayTitle => 'Посмотреть снова';

  @override
  String get tourReplayBody =>
      'Этот тур можно пройти снова в любой момент отсюда. Приятного чтения!';
}
