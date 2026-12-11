// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTagline => '一ページずつ、読書を育てよう。';

  @override
  String get navShelves => '本棚';

  @override
  String get navFocus => '集中';

  @override
  String get navFriends => '友だち';

  @override
  String get navProfile => 'プロフィール';

  @override
  String get navSettings => '設定';

  @override
  String get helpTooltip => 'ヘルプ';

  @override
  String get accountTooltip => 'アカウント';

  @override
  String get helpTitle => 'ヘルプ';

  @override
  String get accountGuest => 'ゲスト';

  @override
  String get accountGuestInfo =>
      'ゲスト：データはこの端末のアカウントにだけ保存されています。安全に残すにはアカウントを作成してください。';

  @override
  String get close => '閉じる';

  @override
  String get settingsAppearance => '外観';

  @override
  String get settingsThemeMode => 'テーマ';

  @override
  String get themeSystem => 'システム';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get settingsColorTheme => 'アプリの色';

  @override
  String get colorBrown => 'ブラウン';

  @override
  String get colorWine => 'ワイン';

  @override
  String get colorPetrol => 'ペトロールブルー';

  @override
  String get colorRust => 'ラスト';

  @override
  String get settingsLanguage => '言語';

  @override
  String get backTooltip => '戻る';

  @override
  String get loginModeSignIn => 'ログイン';

  @override
  String get loginModeCreate => 'アカウント作成';

  @override
  String get loginEmail => 'メールアドレス';

  @override
  String get loginPassword => 'パスワード';

  @override
  String get loginConfirmPassword => 'パスワード（確認）';

  @override
  String get loginShowPassword => 'パスワードを表示';

  @override
  String get loginHidePassword => 'パスワードを隠す';

  @override
  String get loginForgotPassword => 'パスワードをお忘れですか？';

  @override
  String get loginGoogle => 'Google で続ける';

  @override
  String get loginGuest => 'アカウントなしで続ける';

  @override
  String get loginOr => 'または';

  @override
  String loginMadeBy(String members) {
    return '制作：$members';
  }

  @override
  String get loginBackToApp => 'アプリに戻る';

  @override
  String get loginUpgradeHint =>
      'アカウントを作成して本を安全に保存しましょう。ゲストとして追加したものはすべて引き継がれます。';

  @override
  String get loginDemoMode =>
      'デモモード：Firebase がまだ接続されていないため、アカウントはページを再読み込みするまでしか残りません。';

  @override
  String get loginSignInInstead => 'ログインする';

  @override
  String get validationEmail => 'name@example.com のような有効なメールアドレスを入力してください。';

  @override
  String get validationPasswordEmpty => 'パスワードを入力してください。';

  @override
  String get validationPasswordShort => '6 文字以上にしてください。';

  @override
  String get validationPasswordMismatch => 'パスワードが一致しません。';

  @override
  String get errInvalidEmail => 'メールアドレスが正しくないようです。入力ミスを確認してください。';

  @override
  String get errWrongCredentials => 'メールアドレスまたはパスワードが違います。';

  @override
  String get errEmailInUse => 'このメールアドレスのアカウントはすでにあります。';

  @override
  String get errWeakPassword => 'もっと強いパスワードにしてください（6 文字以上）。';

  @override
  String get errNetwork => 'インターネットに接続されていません。確認してもう一度お試しください。';

  @override
  String get errTooManyRequests => '試行回数が多すぎます。1 分待ってからもう一度お試しください。';

  @override
  String get errUserDisabled => 'このアカウントは無効になっています。';

  @override
  String get errPopupBlocked =>
      'ブラウザが Google のウィンドウをブロックしました。ポップアップを許可してもう一度お試しください。';

  @override
  String get errProviderDisabled => 'このログイン方法は現在使えません。';

  @override
  String get errUnknown => '問題が発生しました。もう一度お試しください。';

  @override
  String get resetTitle => 'パスワードの再設定';

  @override
  String get resetBody => '新しいパスワードを設定するためのリンクをメールでお送りします。';

  @override
  String get resetSend => 'リンクを送信';

  @override
  String resetSent(String email) {
    return '受信トレイを確認してください：$email にリンクを送りました。';
  }

  @override
  String get cancel => 'キャンセル';

  @override
  String get welcomeSignedIn => 'ようこそ！ログインしました。';

  @override
  String get guestLinkedMessage => 'アカウントを作成しました。ゲストの本はそのまま残っています。';

  @override
  String get guestNotMergedMessage => '既存のアカウントにログインしました。ゲストとして追加した本は移されていません。';

  @override
  String get usernameTitle => '@ユーザー名を決めましょう';

  @override
  String get usernameBody => '友だちはこの名前であなたを見つけます。小文字の英字・数字・_ を 3〜20 文字で。';

  @override
  String get usernameLabel => 'ユーザー名';

  @override
  String get usernameChecking => '確認中…';

  @override
  String get usernameAvailable => '使えます！';

  @override
  String get usernameTaken => 'すでに使われています。別の名前をお試しください。';

  @override
  String get usernameInvalid => '小文字の英字・数字・_ を 3〜20 文字で入力してください。';

  @override
  String get usernameCheckFailed => '今は確認できませんでした。もう一度お試しください。';

  @override
  String get usernameContinue => '続ける';

  @override
  String get accountSignInOrCreate => 'アカウント作成 / ログイン';

  @override
  String get accountLogOut => 'ログアウト';

  @override
  String get logoutGuestTitle => 'ゲストアカウントからログアウトしますか？';

  @override
  String get logoutGuestBody =>
      'ログアウトするとゲストの本は元に戻せません。残したい場合は先にアカウントを作成してください。';

  @override
  String get logoutGuestConfirm => 'ログアウトしてデータを削除';

  @override
  String get languagePickerTitle => '言語を選択';

  @override
  String get languageSearch => '言語を検索';

  @override
  String get languageNoResults => '言語が見つかりません。';

  @override
  String get languageButtonTooltip => '言語を変更';

  @override
  String get loadingLabel => '読み込み中…';

  @override
  String get retry => '再試行';

  @override
  String get loadError => '今は読み込めませんでした。接続を確認してもう一度お試しください。';

  @override
  String get shelfWant => '読みたい';

  @override
  String get shelfReading => '読んでいる';

  @override
  String get shelfRead => '読んだ';

  @override
  String get unknownAuthor => '著者不明';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title、$author、$status、$percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 冊',
      zero: '本なし',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'すべて表示';

  @override
  String get emptyReading => '本棚が空です。今読んでいる本を追加しましょう。';

  @override
  String get emptyWant => 'あとで読む本はまだありません。読んでみたい本を追加しましょう。';

  @override
  String get emptyRead => '読み終えた本はここでひと休みします。きっと読めますよ！';

  @override
  String get emptyShelfGeneric => 'この本棚は今は空です。';

  @override
  String get addBook => '本を追加';

  @override
  String get favorite => 'お気に入りに追加';

  @override
  String get unfavorite => 'お気に入りから外す';

  @override
  String get ratingLabel => 'あなたの評価';

  @override
  String get notRated => 'まだ評価していません';

  @override
  String ratingValue(String value) {
    return '5 つ星中 $value';
  }

  @override
  String get searchHint => 'タイトル、著者、ISBN';

  @override
  String get clearSearch => '検索をクリア';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'すべて';

  @override
  String get addManually => '見つからない？手動で追加';

  @override
  String get searchIntro => 'タイトル、著者、ISBN を入力して本を探しましょう。';

  @override
  String get searchError => '今は検索できませんでした。接続を確認してもう一度お試しください。';

  @override
  String searchNoResults(String query) {
    return '「$query」に一致する本はありません。';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ページ',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '『$title』を「$shelf」の本棚に置きました。';
  }

  @override
  String get undo => '元に戻す';

  @override
  String get saveError => '保存できませんでした。もう一度お試しください。';

  @override
  String get addToShelfTitle => '本棚に追加';

  @override
  String get addOptional => '任意：評価やお気に入りを付ける';

  @override
  String get addManuallyTitle => '本を手動で追加';

  @override
  String get fieldTitle => 'タイトル';

  @override
  String get validationTitle => 'タイトルを入力してください。';

  @override
  String get fieldAuthorOptional => '著者（任意）';

  @override
  String get fieldPagesOptional => 'ページ数（任意）';

  @override
  String get next => '次へ';

  @override
  String get save => '保存';

  @override
  String get bookDetailsTitle => '本';

  @override
  String get bookNotFound => 'この本が見つかりません。削除された可能性があります。';

  @override
  String get backToShelves => '本棚に戻る';

  @override
  String movedToShelf(String shelf) {
    return '「$shelf」に移しました。';
  }

  @override
  String get removedFavorite => 'お気に入りから外しました。';

  @override
  String deletedBook(String title) {
    return '『$title』を削除しました。';
  }

  @override
  String get shelfLabel => '本棚';

  @override
  String get removeRating => '評価を消す';

  @override
  String get deleteBook => 'この本を削除';

  @override
  String get progressLabel => '進み具合';

  @override
  String pageOnly(int page) {
    return '$page ページ';
  }

  @override
  String pageOf(int page, int total) {
    return '$total ページ中 $page ページ';
  }

  @override
  String get editPage => '編集';

  @override
  String get startFocus => '集中タイムを始める';

  @override
  String get sessionsTitle => '読書の記録';

  @override
  String get sessionsEmpty => 'この本の集中タイムはまだありません。';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ページ読了',
      zero: '0 ページ',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => '今何ページですか？';

  @override
  String get pageNumber => 'ページ';

  @override
  String get validationPage => 'ページ番号を入力してください。';

  @override
  String validationPageMax(int max) {
    return 'この本は $max ページです。';
  }

  @override
  String get helpAdding => '本の追加';

  @override
  String get focusTimerTab => 'タイマー';

  @override
  String get focusGardenTab => 'わたしの庭';

  @override
  String get focusWhatReading => '何を読んでいますか？';

  @override
  String get focusNoReading => '「読んでいる」本棚はまだ空です。読みたい本を選ぶと、そちらに移します。';

  @override
  String get focusNoBooks => 'まず本を追加して、読みながら植物を育てに戻ってきてください。';

  @override
  String get focusStartReading => '読み始める';

  @override
  String get focusStartPage => '開始ページ';

  @override
  String get focusChoosePlant => '植物を選ぶ';

  @override
  String get plantFlower => '花';

  @override
  String get plantBush => '茂み';

  @override
  String get plantTree => '木';

  @override
  String get focusStart => 'スタート';

  @override
  String get focusPause => '一時停止';

  @override
  String get focusResume => '再開';

  @override
  String get focusFinish => '終了';

  @override
  String get focusPaused => '一時停止中';

  @override
  String get focusFullyGrown => '大きく育ちました！好きなだけ読み続けてください。';

  @override
  String get focusFinishTitle => '何ページで止めましたか？';

  @override
  String get focusPlanted => '庭に植えました！';

  @override
  String get focusMarkReadTitle => '最後のページに着きました！';

  @override
  String get focusMarkRead => '読んだにする';

  @override
  String get focusNotNow => '今はしない';

  @override
  String get focusRunningPill => '集中中';

  @override
  String get focusRunningTooltip => '集中タイマーに戻る';

  @override
  String get gardenEmpty => '庭が待っています。集中タイムを終えて、最初の芽を植えましょう。';

  @override
  String get gardenThisWeek => '今週';

  @override
  String get gardenGrown => '育った植物';

  @override
  String get plantComplete => '大きく育った';

  @override
  String get plantPartial => 'まだ成長中：誇らしい小さな芽';

  @override
  String plantGrowTime(int minutes) {
    return '育つまで $minutes 分';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '大きく育つまであと $count 分',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return '$min ページ以降を入力してください。';
  }

  @override
  String focusMarkReadMessage(String title) {
    return '『$title』を「読んだ」本棚に移しますか？';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant、$percent% 成長';
  }

  @override
  String focusTimerSemantic(String time) {
    return '読書時間 $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant、$date、$book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 本の植物',
      zero: 'まだ植物はありません',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => '今年読んだ本';

  @override
  String get profileTotalRead => '読んだ本';

  @override
  String get profileHoursFocused => '集中した時間';

  @override
  String get profileFavorites => 'お気に入りの本';

  @override
  String get profileEdit => '編集';

  @override
  String get profileAddFavorite => 'お気に入りの本を追加';

  @override
  String get profileEmptySlot => '空き枠';

  @override
  String get profileRecentlyRead => '最近読んだ本';

  @override
  String get profileNoRecent => '読み終えた本はまだありません。';

  @override
  String get profileNoFavoritesOther => 'お気に入りはまだ選ばれていません。';

  @override
  String get profileGuestCard =>
      'アカウントを作成すると、公開プロフィールを持ち、友だちをフォローし、お気に入りの本を見せられます。本はそのまま引き継がれます。';

  @override
  String get createAccountButton => 'アカウント作成';

  @override
  String get favoritesEditorTitle => 'お気に入りの 4 冊';

  @override
  String get favoritesEditorHint => 'ドラッグするか矢印で順番を変えられます。';

  @override
  String get favoritesPickTitle => 'お気に入りを選ぶ';

  @override
  String get favoritesSearchHint => '自分の本を検索';

  @override
  String get favoritesNoBooks => 'まず本棚に本を追加してから、ここでお気に入りを選んでください。';

  @override
  String get favoritesNoMatch => '一致する本がありません。';

  @override
  String get favoritesAdd => '本を追加';

  @override
  String get favoritesSaved => 'お気に入りを保存しました';

  @override
  String get moveUp => '上へ';

  @override
  String get moveDown => '下へ';

  @override
  String get removeFavorite => 'お気に入りから外す';

  @override
  String get follow => 'フォロー';

  @override
  String get followingButton => 'フォロー中';

  @override
  String get friendsSearchHint => '@ユーザー名か名前で友だちを探す';

  @override
  String get friendsNoResults => '見つかりませんでした。@ユーザー名を確認してもう一度お試しください。';

  @override
  String get friendsFollowingEmpty => 'まだ誰もフォローしていません。';

  @override
  String get friendsFeedTitle => '友だちが読んでいる本';

  @override
  String get friendsFeedEmpty => '友だちをフォローすると、読んでいる本が見られます。';

  @override
  String get friendsFeedQuiet => '友だちはまだ何もシェアしていません。また見に来てください！';

  @override
  String get friendsFind => '友だちを探す';

  @override
  String get friendsGuestTitle => '友だち機能にはアカウントが必要です';

  @override
  String get friendsGuestBody =>
      '友だちをフォローして読書をシェアするには、公開プロフィールが必要です。アカウントを作成すると、ゲストの本も引き継がれます。';

  @override
  String get friendsYou => 'あなた';

  @override
  String get timeJustNow => 'たった今';

  @override
  String get timeYesterday => '昨日';

  @override
  String profileNotFound(String username) {
    return '@$username が見つかりません。';
  }

  @override
  String followedMessage(String name) {
    return '$name さんをフォローしました。';
  }

  @override
  String unfollowedMessage(String name) {
    return '$name さんのフォローを外しました。';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'フォロー中（$count）';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name さんが $title を読み始めました';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name さんが $title を読み終えました';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name さんが $title をお気に入りにしました';
  }

  @override
  String activityRated(String name, String title) {
    return '$name さんが $title を評価しました';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name さんが $title を $minutes 分読みました';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count 分前';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count 時間前';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 日前',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'お気に入り $position：$title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours 時間';
  }

  @override
  String get shelfOrderSaved => '新しい順番を保存しました。';

  @override
  String get moveLeft => '左へ移動';

  @override
  String get moveRight => '右へ移動';

  @override
  String get reorderHint => '本を長押ししてドラッグすると場所を変えられます。矢印も使えます。';

  @override
  String get addConfirm => '追加';

  @override
  String friendsFollowersCount(int count) {
    return 'フォロワー（$count）';
  }

  @override
  String get friendsFollowersEmpty => 'まだフォロワーはいません。@ユーザー名を友だちに教えましょう！';

  @override
  String get newFollowersTitle => '新しいフォロワー';

  @override
  String get followBack => 'フォローバック';

  @override
  String get newFollowersSeen => 'わかりました';

  @override
  String followedYouWhen(String when) {
    return 'あなたをフォローしました · $when';
  }

  @override
  String get settingsFont => 'フォント';

  @override
  String get fontDefault => 'デフォルト';

  @override
  String get settingsTextSize => '文字サイズ';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample => 'すてきな物語は一ページずつ育っていきます。';

  @override
  String get settingsTextSmaller => '文字を小さく';

  @override
  String get settingsTextLarger => '文字を大きく';

  @override
  String get settingsResetAppearance => '外観をデフォルトに戻す';

  @override
  String get settingsResetDone => '外観をデフォルトに戻しました。';

  @override
  String get settingsDefaultPlant => 'いつもの植物';

  @override
  String get settingsDefaultPlantHint => 'タイマーを開いたときに最初から選ばれています。';

  @override
  String get settingsFinishAlert => 'サウンドとバイブレーション';

  @override
  String get settingsFinishAlertHint => '植物が大きく育ったらやさしい音でお知らせします。';

  @override
  String get settingsHelpAbout => 'ヘルプと情報';

  @override
  String get settingsReplayTutorial => 'チュートリアルをもう一度見る';

  @override
  String get settingsHelpHint => 'よくある質問への短い答え';

  @override
  String settingsAbout(String appName) {
    return '$appName について';
  }

  @override
  String aboutVersion(String version) {
    return 'バージョン $version';
  }

  @override
  String get aboutDescription => '居心地のよい読書記録アプリ：本を並べる本棚、読むほど育つ庭、そして一緒に楽しむ友だち。';

  @override
  String get aboutCourse => 'モバイル開発の授業のために制作しました。';

  @override
  String get aboutMembers => 'グループメンバー';

  @override
  String get helpIntro => 'よくある質問への短い答えです。トピックをタップすると開きます。';

  @override
  String get helpFocusGarden => '集中と庭';

  @override
  String get helpStillStuck => 'ようこそツアーをもう一度見ますか？';

  @override
  String get helpShelvesQ1 => '3 つの本棚とは？';

  @override
  String get helpShelvesA1 =>
      '「読んでいる」は今読んでいる本、「読みたい」はほしいものリスト、「読んだ」は読み終えたすべての本です。';

  @override
  String get helpShelvesQ2 => '本を別の本棚に移すには？';

  @override
  String get helpShelvesA2 => '本をタップして、上の「読みたい」「読んでいる」「読んだ」から選びます。すぐに元に戻せます。';

  @override
  String get helpShelvesQ3 => '本の順番は変えられますか？';

  @override
  String get helpShelvesA3 =>
      'はい。本を長押ししてドラッグします（マウスならそのままドラッグ）。「すべて表示」の矢印も使えます。';

  @override
  String get helpAddingQ1 => '本を追加するには？';

  @override
  String get helpAddingA1 =>
      '「本を追加」をタップし、タイトル・著者・ISBN を入力、結果をタップして本棚を選び、「追加」をタップします。';

  @override
  String get helpAddingQ2 => '検索に本が出てきません。';

  @override
  String get helpAddingA2 => '「見つからない？手動で追加」をタップしてタイトルを入力します。著者とページ数は任意です。';

  @override
  String get helpAddingQ3 => '本の評価やお気に入りは？';

  @override
  String get helpAddingA3 => '本を開いて星（左半分で半分の星）かハートをタップします。';

  @override
  String get helpFocusQ1 => '集中タイマーの使い方は？';

  @override
  String get helpFocusA1 =>
      '「読んでいる」から本を選び、開始ページと植物を決めて「スタート」をタップ。読んでいる間に植物が育ちます。';

  @override
  String get helpFocusQ2 => '途中でやめたら？';

  @override
  String get helpFocusA2 => '心配いりません。植物はそこまで育った大きさで庭に入り、ページも保存されます。';

  @override
  String get helpFocusQ3 => '画面を離れてもタイマーは続きますか？';

  @override
  String get helpFocusA3 => 'はい、ページを閉じても続きます。上の「集中中」ボタンで戻れます。';

  @override
  String get helpProfileQ1 => 'お気に入りの 4 冊を選ぶには？';

  @override
  String get helpProfileA1 => 'プロフィールで空き枠か「編集」をタップし、本を選んでドラッグで並べます。';

  @override
  String get helpProfileQ2 => '「最近読んだ本」とは？';

  @override
  String get helpProfileA2 => '最後に「読んだ」に移した 4 冊と、あなたの星です。';

  @override
  String get helpFriendsQ1 => '友だちを探すには？';

  @override
  String get helpFriendsA1 =>
      '「友だちを探す」に相手の @ユーザー名（最初の数文字でも可）を入力し、「フォロー」をタップします。';

  @override
  String get helpFriendsQ2 => 'フィードには何が出ますか？';

  @override
  String get helpFriendsA2 =>
      'フォローしている人が本を読み始めたり読み終えたり、評価やお気に入りをしたり、5 分以上読んだりしたときです。';

  @override
  String get helpFriendsQ3 => 'ゲストが友だち機能を使えないのはなぜ？';

  @override
  String get helpFriendsA3 =>
      '友だちがあなたを見つけるには本物のプロフィールが必要です。アカウントを作成すれば本も引き継がれます。';

  @override
  String get helpSettingsQ1 => '文字を大きくできますか？';

  @override
  String get helpSettingsA1 => 'はい。設定の「文字サイズ」スライダーを動かすと、例文ですぐに新しいサイズが見られます。';

  @override
  String get helpSettingsQ2 => '言語を変えるには？';

  @override
  String get helpSettingsA2 => '設定かログイン画面の国旗をタップして言語を選びます。';

  @override
  String get helpAccountQ1 => 'ゲストの本はどうなりますか？';

  @override
  String get helpAccountA1 =>
      'オンラインに保存されますが、このブラウザのゲストアカウントだけです。安全に残すにはアカウントを作成してください。';

  @override
  String get helpAccountQ2 => 'ログアウトするには？';

  @override
  String get helpAccountA2 => '右上のアバターをタップし、「ログアウト」をタップします。';

  @override
  String get onboardingSkip => 'スキップ';

  @override
  String get onboardingStart => 'はじめる';

  @override
  String onboardingStep(int current, int total) {
    return 'ステップ $current / $total';
  }

  @override
  String get onboarding1Title => '本を本棚に';

  @override
  String get onboarding1Body =>
      '数回タップするだけで本を追加して、「読んでいる」「読みたい」「読んだ」の本棚に並べられます。';

  @override
  String get onboarding2Title => '読みながら植物を育てよう';

  @override
  String get onboarding2Body =>
      '集中タイマーを始めて、花・茂み・木を選び、育つ様子を見守りましょう。植物はすべてあなたの庭へ。';

  @override
  String get onboarding3Title => '友だちをフォロー';

  @override
  String get onboarding3Body => '友だちが読み始めた本、読み終えた本、大好きな本を見て、自分の読書もシェアしましょう。';

  @override
  String tourProgress(int current, int total) {
    return '$current/$total';
  }

  @override
  String get tourBack => '戻る';

  @override
  String get tourDone => '完了';

  @override
  String get tourAddTitle => '本を追加';

  @override
  String get tourAddBody => 'まずはここから：タイトル・著者・ISBNで検索して、本を本棚に並べましょう。';

  @override
  String get tourShelvesTitle => 'あなたの本棚';

  @override
  String get tourShelvesBody => '読んでいる・読みたい・読んだ。本をタップすると開いたり、評価したり、移動したりできます。';

  @override
  String get tourHelpTitle => 'どの画面にもヘルプ';

  @override
  String get tourHelpBody => '迷ったら ? ボタンが今の画面を説明します。';

  @override
  String get tourAccountTitle => 'アカウント';

  @override
  String get tourAccountBody => '写真をタップすると、アカウントの確認・作成・ログアウトができます。';

  @override
  String get tourFocusTitle => '読んで植物を育てよう';

  @override
  String get tourFocusBody => '本と植物を選んでスタートをタップ。読んでいる間に植物が育ちます。';

  @override
  String get tourGardenTitle => 'あなたの庭';

  @override
  String get tourGardenBody => '読書のたびにここに植物が増えます。今週の読書時間も見られます。';

  @override
  String get tourFriendsTitle => '友だち';

  @override
  String get tourFriendsBody => '@ユーザー名で友だちを探してフォローし、何を読んでいるか見てみましょう。';

  @override
  String get tourFriendsGuestBody => '友だち機能にはアカウントが必要です。ここで作成すれば本もそのまま引き継がれます。';

  @override
  String get tourProfileTitle => 'プロフィール';

  @override
  String get tourProfileBody => 'お気に入りの4冊を選び、最近読んだ本を見られます。';

  @override
  String get tourSettingsTitle => '自分好みに';

  @override
  String get tourSettingsBody => 'テーマ、色、フォント、文字サイズを変更できます。';

  @override
  String get tourReplayTitle => 'もう一度見る';

  @override
  String get tourReplayBody => 'このツアーはいつでもここから見直せます。楽しい読書を！';
}
