// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTagline => '한 장 한 장, 독서를 키워 보세요.';

  @override
  String get navShelves => '책장';

  @override
  String get navFocus => '집중';

  @override
  String get navFriends => '친구';

  @override
  String get navProfile => '프로필';

  @override
  String get navSettings => '설정';

  @override
  String get helpTooltip => '도움말';

  @override
  String get accountTooltip => '계정';

  @override
  String get helpTitle => '도움말';

  @override
  String get accountGuest => '게스트';

  @override
  String get accountGuestInfo =>
      '게스트: 데이터가 이 기기의 계정에만 저장돼요. 안전하게 지키려면 계정을 만드세요.';

  @override
  String get close => '닫기';

  @override
  String get settingsAppearance => '모양';

  @override
  String get settingsThemeMode => '테마';

  @override
  String get themeSystem => '시스템';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get settingsColorTheme => '앱 색상';

  @override
  String get colorBrown => '브라운';

  @override
  String get colorWine => '와인';

  @override
  String get colorPetrol => '페트롤 블루';

  @override
  String get colorRust => '러스트';

  @override
  String get settingsLanguage => '언어';

  @override
  String get backTooltip => '뒤로';

  @override
  String get loginModeSignIn => '로그인';

  @override
  String get loginModeCreate => '계정 만들기';

  @override
  String get loginEmail => '이메일';

  @override
  String get loginPassword => '비밀번호';

  @override
  String get loginConfirmPassword => '비밀번호 확인';

  @override
  String get loginShowPassword => '비밀번호 보기';

  @override
  String get loginHidePassword => '비밀번호 숨기기';

  @override
  String get loginForgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get loginGoogle => 'Google로 계속하기';

  @override
  String get loginGuest => '계정 없이 계속하기';

  @override
  String get loginOr => '또는';

  @override
  String loginMadeBy(String members) {
    return '만든 사람: $members';
  }

  @override
  String get loginBackToApp => '앱으로 돌아가기';

  @override
  String get loginUpgradeHint =>
      '계정을 만들어 책을 안전하게 지키세요. 게스트로 추가한 모든 것이 함께 옮겨져요.';

  @override
  String get loginDemoMode =>
      '데모 모드: Firebase가 아직 연결되지 않아 페이지를 새로고침하면 계정이 사라져요.';

  @override
  String get loginSignInInstead => '대신 로그인하기';

  @override
  String get validationEmail => 'name@example.com처럼 올바른 이메일을 입력하세요.';

  @override
  String get validationPasswordEmpty => '비밀번호를 입력하세요.';

  @override
  String get validationPasswordShort => '6자 이상 입력하세요.';

  @override
  String get validationPasswordMismatch => '비밀번호가 일치하지 않아요.';

  @override
  String get errInvalidEmail => '이메일이 올바르지 않은 것 같아요. 오타를 확인하세요.';

  @override
  String get errWrongCredentials => '이메일 또는 비밀번호가 틀렸어요.';

  @override
  String get errEmailInUse => '이 이메일로 만든 계정이 이미 있어요.';

  @override
  String get errWeakPassword => '더 강한 비밀번호를 정하세요(6자 이상).';

  @override
  String get errNetwork => '인터넷에 연결되어 있지 않아요. 확인 후 다시 시도하세요.';

  @override
  String get errTooManyRequests => '시도가 너무 많아요. 1분 후 다시 시도하세요.';

  @override
  String get errUserDisabled => '이 계정은 사용 중지되었어요.';

  @override
  String get errPopupBlocked => '브라우저가 Google 창을 차단했어요. 팝업을 허용하고 다시 시도하세요.';

  @override
  String get errProviderDisabled => '지금은 이 로그인 방법을 쓸 수 없어요.';

  @override
  String get errUnknown => '문제가 생겼어요. 다시 시도하세요.';

  @override
  String get resetTitle => '비밀번호 재설정';

  @override
  String get resetBody => '새 비밀번호를 정할 수 있는 링크를 이메일로 보내 드릴게요.';

  @override
  String get resetSend => '링크 보내기';

  @override
  String resetSent(String email) {
    return '받은편지함을 확인하세요: $email(으)로 링크를 보냈어요.';
  }

  @override
  String get cancel => '취소';

  @override
  String get welcomeSignedIn => '환영해요! 로그인되었어요.';

  @override
  String get guestLinkedMessage => '계정을 만들었어요. 게스트 책들이 안전하게 들어 있어요.';

  @override
  String get guestNotMergedMessage => '기존 계정으로 로그인했어요. 게스트로 추가한 책은 옮겨지지 않았어요.';

  @override
  String get usernameTitle => '@사용자 이름 정하기';

  @override
  String get usernameBody => '친구들이 이 이름으로 나를 찾아요. 영문 소문자, 숫자, _ 로 3–20자.';

  @override
  String get usernameLabel => '사용자 이름';

  @override
  String get usernameChecking => '확인 중…';

  @override
  String get usernameAvailable => '사용할 수 있어요!';

  @override
  String get usernameTaken => '이미 사용 중이에요. 다른 이름을 써 보세요.';

  @override
  String get usernameInvalid => '영문 소문자, 숫자, _ 로 3–20자를 입력하세요.';

  @override
  String get usernameCheckFailed => '지금은 확인할 수 없어요. 다시 시도하세요.';

  @override
  String get usernameContinue => '계속';

  @override
  String get accountSignInOrCreate => '계정 만들기 / 로그인';

  @override
  String get accountLogOut => '로그아웃';

  @override
  String get logoutGuestTitle => '게스트 계정에서 로그아웃할까요?';

  @override
  String get logoutGuestBody => '로그아웃하면 게스트 책은 복구할 수 없어요. 먼저 계정을 만들어 보관하세요.';

  @override
  String get logoutGuestConfirm => '로그아웃하고 데이터 삭제';

  @override
  String get languagePickerTitle => '언어 선택';

  @override
  String get languageSearch => '언어 검색';

  @override
  String get languageNoResults => '언어를 찾을 수 없어요.';

  @override
  String get languageButtonTooltip => '언어 변경';

  @override
  String get loadingLabel => '불러오는 중…';

  @override
  String get retry => '다시 시도';

  @override
  String get loadError => '지금은 불러올 수 없어요. 연결을 확인하고 다시 시도하세요.';

  @override
  String get shelfWant => '읽고 싶은 책';

  @override
  String get shelfReading => '읽는 중';

  @override
  String get shelfRead => '다 읽은 책';

  @override
  String get unknownAuthor => '알 수 없는 저자';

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
      other: '$count권',
      zero: '책 없음',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => '모두 보기';

  @override
  String get emptyReading => '책장이 비어 있어요. 지금 읽고 있는 책을 추가해 보세요.';

  @override
  String get emptyWant => '나중에 읽을 책이 아직 없어요. 읽고 싶은 책을 추가해 보세요.';

  @override
  String get emptyRead => '다 읽은 책은 여기서 쉬어요. 할 수 있어요!';

  @override
  String get emptyShelfGeneric => '지금은 이 책장이 비어 있어요.';

  @override
  String get addBook => '책 추가';

  @override
  String get favorite => '즐겨찾기에 추가';

  @override
  String get unfavorite => '즐겨찾기에서 삭제';

  @override
  String get ratingLabel => '내 평점';

  @override
  String get notRated => '아직 평가하지 않음';

  @override
  String ratingValue(String value) {
    return '5점 중 $value점';
  }

  @override
  String get searchHint => '제목, 저자 또는 ISBN';

  @override
  String get clearSearch => '검색 지우기';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => '전체';

  @override
  String get addManually => '못 찾겠나요? 직접 추가';

  @override
  String get searchIntro => '제목, 저자 또는 ISBN을 입력해 책을 찾아보세요.';

  @override
  String get searchError => '지금은 검색할 수 없어요. 연결을 확인하고 다시 시도하세요.';

  @override
  String searchNoResults(String query) {
    return '\"$query\"에 맞는 책이 없어요.';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count쪽',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '\"$title\"을(를) $shelf 책장에 꽂았어요.';
  }

  @override
  String get undo => '실행 취소';

  @override
  String get saveError => '저장하지 못했어요. 다시 시도하세요.';

  @override
  String get addToShelfTitle => '책장에 추가';

  @override
  String get addOptional => '선택: 평점을 주거나 즐겨찾기로 표시';

  @override
  String get addManuallyTitle => '책 직접 추가';

  @override
  String get fieldTitle => '제목';

  @override
  String get validationTitle => '제목을 입력하세요.';

  @override
  String get fieldAuthorOptional => '저자(선택)';

  @override
  String get fieldPagesOptional => '쪽수(선택)';

  @override
  String get next => '다음';

  @override
  String get save => '저장';

  @override
  String get bookDetailsTitle => '책';

  @override
  String get bookNotFound => '이 책을 찾을 수 없어요. 삭제되었을 수 있어요.';

  @override
  String get backToShelves => '내 책장으로 돌아가기';

  @override
  String movedToShelf(String shelf) {
    return '$shelf(으)로 옮겼어요.';
  }

  @override
  String get removedFavorite => '즐겨찾기에서 삭제했어요.';

  @override
  String deletedBook(String title) {
    return '\"$title\"을(를) 삭제했어요.';
  }

  @override
  String get shelfLabel => '책장';

  @override
  String get removeRating => '평점 삭제';

  @override
  String get deleteBook => '이 책 삭제';

  @override
  String get progressLabel => '진행률';

  @override
  String pageOnly(int page) {
    return '$page쪽';
  }

  @override
  String pageOf(int page, int total) {
    return '$total쪽 중 $page쪽';
  }

  @override
  String get editPage => '수정';

  @override
  String get startFocus => '집중 독서 시작';

  @override
  String get sessionsTitle => '독서 기록';

  @override
  String get sessionsEmpty => '이 책의 집중 기록이 아직 없어요.';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count쪽 읽음',
      zero: '읽은 쪽 없음',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => '지금 몇 쪽인가요?';

  @override
  String get pageNumber => '쪽';

  @override
  String get validationPage => '쪽 번호를 입력하세요.';

  @override
  String validationPageMax(int max) {
    return '이 책은 $max쪽이에요.';
  }

  @override
  String get helpAdding => '책 추가하기';

  @override
  String get focusTimerTab => '타이머';

  @override
  String get focusGardenTab => '내 정원';

  @override
  String get focusWhatReading => '무엇을 읽고 있나요?';

  @override
  String get focusNoReading =>
      '\'읽는 중\' 책장이 아직 비어 있어요. 읽고 싶은 책을 고르면 그곳으로 옮겨 드릴게요.';

  @override
  String get focusNoBooks => '먼저 책을 추가한 다음, 읽으면서 식물을 키우러 다시 오세요.';

  @override
  String get focusStartReading => '읽기 시작';

  @override
  String get focusStartPage => '시작 쪽';

  @override
  String get focusChoosePlant => '식물 고르기';

  @override
  String get plantFlower => '꽃';

  @override
  String get plantBush => '덤불';

  @override
  String get plantTree => '나무';

  @override
  String get focusStart => '시작';

  @override
  String get focusPause => '일시정지';

  @override
  String get focusResume => '계속';

  @override
  String get focusFinish => '끝내기';

  @override
  String get focusPaused => '일시정지됨';

  @override
  String get focusFullyGrown => '다 자랐어요! 원하는 만큼 계속 읽으세요.';

  @override
  String get focusFinishTitle => '몇 쪽에서 멈췄나요?';

  @override
  String get focusPlanted => '정원에 심었어요!';

  @override
  String get focusMarkReadTitle => '마지막 쪽에 도착했어요!';

  @override
  String get focusMarkRead => '다 읽음으로 표시';

  @override
  String get focusNotNow => '나중에';

  @override
  String get focusRunningPill => '집중 중';

  @override
  String get focusRunningTooltip => '집중 타이머로 돌아가기';

  @override
  String get gardenEmpty => '정원이 기다리고 있어요. 집중 독서를 마치고 첫 새싹을 심어 보세요.';

  @override
  String get gardenThisWeek => '이번 주';

  @override
  String get gardenGrown => '다 자란 식물';

  @override
  String get plantComplete => '다 자람';

  @override
  String get plantPartial => '아직 자라는 중: 자랑스러운 작은 새싹';

  @override
  String plantGrowTime(int minutes) {
    return '자라는 데 $minutes분';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '다 자랄 때까지 $count분 남음',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return '$min쪽 이후를 입력하세요.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return '“$title”을(를) \'다 읽은 책\' 책장으로 옮길까요?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, $percent% 자람';
  }

  @override
  String focusTimerSemantic(String time) {
    return '독서 시간 $time';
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
      other: '식물 $count개',
      zero: '아직 식물이 없어요',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => '올해 읽은 책';

  @override
  String get profileTotalRead => '읽은 책';

  @override
  String get profileHoursFocused => '집중 시간';

  @override
  String get profileFavorites => '좋아하는 책';

  @override
  String get profileEdit => '수정';

  @override
  String get profileAddFavorite => '좋아하는 책 추가';

  @override
  String get profileEmptySlot => '빈자리';

  @override
  String get profileRecentlyRead => '최근에 읽은 책';

  @override
  String get profileNoRecent => '아직 다 읽은 책이 없어요.';

  @override
  String get profileNoFavoritesOther => '아직 고른 책이 없어요.';

  @override
  String get profileGuestCard =>
      '계정을 만들면 공개 프로필로 친구를 팔로우하고 좋아하는 책을 보여 줄 수 있어요. 책은 그대로 옮겨져요.';

  @override
  String get createAccountButton => '계정 만들기';

  @override
  String get favoritesEditorTitle => '좋아하는 책 4권';

  @override
  String get favoritesEditorHint => '끌거나 화살표로 순서를 바꾸세요.';

  @override
  String get favoritesPickTitle => '좋아하는 책 고르기';

  @override
  String get favoritesSearchHint => '내 책 검색';

  @override
  String get favoritesNoBooks => '먼저 책장에 책을 추가한 다음 여기서 고르세요.';

  @override
  String get favoritesNoMatch => '맞는 책이 없어요.';

  @override
  String get favoritesAdd => '책 추가';

  @override
  String get favoritesSaved => '좋아하는 책을 저장했어요';

  @override
  String get moveUp => '위로';

  @override
  String get moveDown => '아래로';

  @override
  String get removeFavorite => '좋아하는 책에서 삭제';

  @override
  String get follow => '팔로우';

  @override
  String get followingButton => '팔로잉';

  @override
  String get friendsSearchHint => '@사용자 이름이나 이름으로 친구 찾기';

  @override
  String get friendsNoResults => '아무도 찾지 못했어요. @사용자 이름을 확인하고 다시 시도하세요.';

  @override
  String get friendsFollowingEmpty => '아직 아무도 팔로우하지 않았어요.';

  @override
  String get friendsFeedTitle => '친구들이 읽는 책';

  @override
  String get friendsFeedEmpty => '친구를 팔로우하면 무엇을 읽는지 볼 수 있어요.';

  @override
  String get friendsFeedQuiet => '친구들이 아직 아무것도 공유하지 않았어요. 곧 다시 와 보세요!';

  @override
  String get friendsFind => '친구 찾기';

  @override
  String get friendsGuestTitle => '친구 기능은 계정이 필요해요';

  @override
  String get friendsGuestBody =>
      '친구를 팔로우하고 독서를 공유하려면 공개 프로필이 필요해요. 계정을 만들면 게스트 책도 함께 옮겨져요.';

  @override
  String get friendsYou => '나';

  @override
  String get timeJustNow => '방금';

  @override
  String get timeYesterday => '어제';

  @override
  String profileNotFound(String username) {
    return '@$username을(를) 찾을 수 없어요.';
  }

  @override
  String followedMessage(String name) {
    return '$name 님을 팔로우했어요.';
  }

  @override
  String unfollowedMessage(String name) {
    return '$name 님을 언팔로우했어요.';
  }

  @override
  String friendsFollowingCount(int count) {
    return '팔로잉 ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name 님이 $title 읽기를 시작했어요';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name 님이 $title을(를) 다 읽었어요';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name 님이 $title을(를) 즐겨찾기했어요';
  }

  @override
  String activityRated(String name, String title) {
    return '$name 님이 $title에 평점을 남겼어요';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name 님이 $title을(를) $minutes분 읽었어요';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count분 전';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count시간 전';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 전',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return '좋아하는 책 $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours시간';
  }

  @override
  String get shelfOrderSaved => '새 순서를 저장했어요.';

  @override
  String get moveLeft => '왼쪽으로 이동';

  @override
  String get moveRight => '오른쪽으로 이동';

  @override
  String get reorderHint => '책을 길게 눌러 끌면 자리를 바꿀 수 있어요. 화살표도 쓸 수 있어요.';

  @override
  String get addConfirm => '추가';

  @override
  String friendsFollowersCount(int count) {
    return '팔로워 ($count)';
  }

  @override
  String get friendsFollowersEmpty => '아직 팔로워가 없어요. 친구들에게 @사용자 이름을 알려 주세요!';

  @override
  String get newFollowersTitle => '새 팔로워';

  @override
  String get followBack => '맞팔로우';

  @override
  String get newFollowersSeen => '확인';

  @override
  String followedYouWhen(String when) {
    return '나를 팔로우함 · $when';
  }

  @override
  String get settingsFont => '글꼴';

  @override
  String get fontDefault => '기본';

  @override
  String get settingsTextSize => '글자 크기';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample => '가장 좋은 이야기는 한 장씩 자라나요.';

  @override
  String get settingsTextSmaller => '글자 작게';

  @override
  String get settingsTextLarger => '글자 크게';

  @override
  String get settingsResetAppearance => '모양을 기본값으로 되돌리기';

  @override
  String get settingsResetDone => '모양이 기본값으로 돌아갔어요.';

  @override
  String get settingsDefaultPlant => '기본 식물';

  @override
  String get settingsDefaultPlantHint => '타이머를 열면 미리 선택되어 있어요.';

  @override
  String get settingsFinishAlert => '소리 및 진동';

  @override
  String get settingsFinishAlertHint => '식물이 다 자라면 부드러운 소리로 알려 드려요.';

  @override
  String get settingsHelpAbout => '도움말 및 정보';

  @override
  String get settingsReplayTutorial => '튜토리얼 다시 보기';

  @override
  String get settingsHelpHint => '자주 묻는 질문에 대한 짧은 답';

  @override
  String settingsAbout(String appName) {
    return '$appName 정보';
  }

  @override
  String aboutVersion(String version) {
    return '버전 $version';
  }

  @override
  String get aboutDescription =>
      '아늑한 독서 기록 앱: 책을 꽂는 책장, 읽을수록 자라는 정원, 함께 나눌 친구들.';

  @override
  String get aboutCourse => '모바일 개발 수업을 위해 만들었어요.';

  @override
  String get aboutMembers => '그룹 구성원';

  @override
  String get helpIntro => '자주 묻는 질문에 대한 짧은 답이에요. 주제를 눌러 열어 보세요.';

  @override
  String get helpFocusGarden => '집중 및 정원';

  @override
  String get helpStillStuck => '환영 투어를 다시 볼까요?';

  @override
  String get helpShelvesQ1 => '세 책장은 무엇인가요?';

  @override
  String get helpShelvesA1 =>
      '\'읽는 중\'은 지금 읽는 책, \'읽고 싶은 책\'은 위시리스트, \'다 읽은 책\'은 끝낸 모든 책이에요.';

  @override
  String get helpShelvesQ2 => '책을 다른 책장으로 옮기려면?';

  @override
  String get helpShelvesA2 =>
      '책을 누르고 위에서 \'읽고 싶은 책\', \'읽는 중\', \'다 읽은 책\' 중 하나를 고르세요. 바로 실행 취소할 수 있어요.';

  @override
  String get helpShelvesQ3 => '책 순서를 바꿀 수 있나요?';

  @override
  String get helpShelvesA3 =>
      '네. 책을 길게 누른 다음 끌어요(마우스라면 그냥 끌면 돼요). \'모두 보기\'의 화살표도 쓸 수 있어요.';

  @override
  String get helpAddingQ1 => '책은 어떻게 추가하나요?';

  @override
  String get helpAddingA1 =>
      '\'책 추가\'를 누르고 제목, 저자 또는 ISBN을 입력한 뒤 결과를 누르고 책장을 골라 \'추가\'를 누르세요.';

  @override
  String get helpAddingQ2 => '검색에 제 책이 없어요.';

  @override
  String get helpAddingA2 => '\'못 찾겠나요? 직접 추가\'를 누르고 제목을 입력하세요. 저자와 쪽수는 선택이에요.';

  @override
  String get helpAddingQ3 => '책에 평점을 주거나 즐겨찾기하려면?';

  @override
  String get helpAddingA3 => '책을 열고 별(왼쪽 절반은 반 별)이나 하트를 누르세요.';

  @override
  String get helpFocusQ1 => '집중 타이머는 어떻게 쓰나요?';

  @override
  String get helpFocusA1 =>
      '\'읽는 중\'에서 책을 고르고 시작 쪽과 식물을 정한 뒤 \'시작\'을 누르세요. 읽는 동안 식물이 자라요.';

  @override
  String get helpFocusQ2 => '일찍 멈추면 어떻게 되나요?';

  @override
  String get helpFocusA2 => '괜찮아요. 식물은 자란 크기 그대로 정원에 가고, 쪽수도 저장돼요.';

  @override
  String get helpFocusQ3 => '다른 곳으로 가도 타이머가 계속되나요?';

  @override
  String get helpFocusA3 => '네, 페이지를 닫아도 계속돼요. 위쪽의 \'집중 중\' 버튼으로 돌아올 수 있어요.';

  @override
  String get helpProfileQ1 => '좋아하는 책 4권은 어떻게 고르나요?';

  @override
  String get helpProfileA1 => '프로필에서 빈자리나 \'수정\'을 누르고 책을 고른 뒤 끌어서 순서를 정하세요.';

  @override
  String get helpProfileQ2 => '\'최근에 읽은 책\'은 무엇인가요?';

  @override
  String get helpProfileA2 => '마지막으로 \'다 읽은 책\'으로 옮긴 4권과 내 별점이에요.';

  @override
  String get helpFriendsQ1 => '친구는 어떻게 찾나요?';

  @override
  String get helpFriendsA1 =>
      '\'친구 찾기\'에 친구의 @사용자 이름(앞 글자만도 가능)을 입력하고 \'팔로우\'를 누르세요.';

  @override
  String get helpFriendsQ2 => '피드에는 무엇이 보이나요?';

  @override
  String get helpFriendsA2 =>
      '팔로우한 사람이 책을 시작하거나 끝냈을 때, 평점을 주거나 즐겨찾기했을 때, 5분 이상 읽었을 때예요.';

  @override
  String get helpFriendsQ3 => '게스트는 왜 친구 기능을 못 쓰나요?';

  @override
  String get helpFriendsA3 => '친구가 나를 찾으려면 진짜 프로필이 필요해요. 계정을 만들면 책도 함께 옮겨져요.';

  @override
  String get helpSettingsQ1 => '글자를 크게 할 수 있나요?';

  @override
  String get helpSettingsA1 =>
      '네. 설정에서 \'글자 크기\' 슬라이더를 움직이세요. 예시 문장에 새 크기가 바로 보여요.';

  @override
  String get helpSettingsQ2 => '언어는 어떻게 바꾸나요?';

  @override
  String get helpSettingsA2 => '설정이나 로그인 화면에서 국기를 누르고 언어를 고르세요.';

  @override
  String get helpAccountQ1 => '게스트일 때 책은 어떻게 되나요?';

  @override
  String get helpAccountA1 =>
      '온라인에 저장되지만 이 브라우저의 게스트 계정에만 있어요. 안전하게 지키려면 계정을 만드세요.';

  @override
  String get helpAccountQ2 => '로그아웃은 어떻게 하나요?';

  @override
  String get helpAccountA2 => '오른쪽 위의 아바타를 누른 다음 \'로그아웃\'을 누르세요.';

  @override
  String get onboardingSkip => '건너뛰기';

  @override
  String get onboardingStart => '시작하기';

  @override
  String onboardingStep(int current, int total) {
    return '$total단계 중 $current단계';
  }

  @override
  String get onboarding1Title => '책장에 꽂힌 내 책';

  @override
  String get onboarding1Body =>
      '몇 번만 눌러 책을 추가하고 \'읽는 중\', \'읽고 싶은 책\', \'다 읽은 책\' 책장에서 확인하세요.';

  @override
  String get onboarding2Title => '읽으면서 식물 키우기';

  @override
  String get onboarding2Body =>
      '집중 타이머를 켜고 꽃, 덤불, 나무 중 하나를 골라 자라는 모습을 지켜보세요. 모든 식물은 정원으로 가요.';

  @override
  String get onboarding3Title => '친구 팔로우하기';

  @override
  String get onboarding3Body => '친구들이 시작하고, 끝내고, 사랑한 책을 보고 내 독서도 나눠 보세요.';

  @override
  String tourProgress(int current, int total) {
    return '$current/$total';
  }

  @override
  String get tourBack => '이전';

  @override
  String get tourDone => '완료';

  @override
  String get tourAddTitle => '책 추가';

  @override
  String get tourAddBody => '여기서 시작하세요: 제목, 저자 또는 ISBN으로 검색하고 책을 책장에 꽂으세요.';

  @override
  String get tourShelvesTitle => '내 책장';

  @override
  String get tourShelvesBody =>
      '읽는 중, 읽고 싶은 책, 읽은 책. 책을 탭하면 열기, 평점, 이동을 할 수 있어요.';

  @override
  String get tourHelpTitle => '모든 화면에 도움말';

  @override
  String get tourHelpBody => '궁금하면 ? 버튼이 지금 화면을 설명해 줘요.';

  @override
  String get tourAccountTitle => '내 계정';

  @override
  String get tourAccountBody => '사진을 탭해서 계정을 보거나, 만들거나, 로그아웃하세요.';

  @override
  String get tourFocusTitle => '읽으면서 식물 키우기';

  @override
  String get tourFocusBody => '책과 식물을 고르고 시작을 탭하세요. 읽는 동안 식물이 자라요.';

  @override
  String get tourGardenTitle => '내 정원';

  @override
  String get tourGardenBody => '읽을 때마다 여기에 식물이 하나씩 남고, 이번 주 독서 시간도 보여요.';

  @override
  String get tourFriendsTitle => '친구';

  @override
  String get tourFriendsBody => '@사용자명으로 친구를 찾아 팔로우하고 무엇을 읽는지 보세요.';

  @override
  String get tourFriendsGuestBody => '친구 기능은 계정이 필요해요. 여기서 만들면 책도 그대로 함께 가요.';

  @override
  String get tourProfileTitle => '내 프로필';

  @override
  String get tourProfileBody => '좋아하는 책 4권을 고르고 최근에 읽은 책을 보세요.';

  @override
  String get tourSettingsTitle => '내 마음대로';

  @override
  String get tourSettingsBody => '테마, 색상, 글꼴, 글자 크기를 바꿔 보세요.';

  @override
  String get tourReplayTitle => '다시 보기';

  @override
  String get tourReplayBody => '이 안내는 언제든 여기서 다시 볼 수 있어요. 즐거운 독서 되세요!';
}
