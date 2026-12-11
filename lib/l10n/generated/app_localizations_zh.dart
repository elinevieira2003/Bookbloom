// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTagline => '一页一页，让阅读慢慢生长。';

  @override
  String get navShelves => '书架';

  @override
  String get navFocus => '专注';

  @override
  String get navFriends => '好友';

  @override
  String get navProfile => '个人主页';

  @override
  String get navSettings => '设置';

  @override
  String get helpTooltip => '帮助';

  @override
  String get accountTooltip => '账户';

  @override
  String get helpTitle => '帮助';

  @override
  String get accountGuest => '访客';

  @override
  String get accountGuestInfo => '访客：你的数据只保存在此设备的账户中。创建账户可以让数据更安全。';

  @override
  String get close => '关闭';

  @override
  String get settingsAppearance => '外观';

  @override
  String get settingsThemeMode => '主题';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get settingsColorTheme => '应用颜色';

  @override
  String get colorBrown => '棕色';

  @override
  String get colorWine => '酒红';

  @override
  String get colorPetrol => '石油蓝';

  @override
  String get colorRust => '铁锈红';

  @override
  String get settingsLanguage => '语言';

  @override
  String get backTooltip => '返回';

  @override
  String get loginModeSignIn => '登录';

  @override
  String get loginModeCreate => '创建账户';

  @override
  String get loginEmail => '邮箱';

  @override
  String get loginPassword => '密码';

  @override
  String get loginConfirmPassword => '确认密码';

  @override
  String get loginShowPassword => '显示密码';

  @override
  String get loginHidePassword => '隐藏密码';

  @override
  String get loginForgotPassword => '忘记密码？';

  @override
  String get loginGoogle => '使用 Google 继续';

  @override
  String get loginGuest => '不登录继续使用';

  @override
  String get loginOr => '或';

  @override
  String loginMadeBy(String members) {
    return '制作：$members';
  }

  @override
  String get loginBackToApp => '返回应用';

  @override
  String get loginUpgradeHint => '创建账户来保护你的书。你作为访客添加的一切都会保留。';

  @override
  String get loginDemoMode => '演示模式：Firebase 尚未连接，账户只会保留到刷新页面为止。';

  @override
  String get loginSignInInstead => '改为登录';

  @override
  String get validationEmail => '请输入有效的邮箱，例如 name@example.com。';

  @override
  String get validationPasswordEmpty => '请输入密码。';

  @override
  String get validationPasswordShort => '至少使用 6 个字符。';

  @override
  String get validationPasswordMismatch => '两次输入的密码不一致。';

  @override
  String get errInvalidEmail => '这个邮箱看起来不对，请检查拼写。';

  @override
  String get errWrongCredentials => '邮箱或密码不正确。';

  @override
  String get errEmailInUse => '该邮箱已注册账户。';

  @override
  String get errWeakPassword => '请设置更强的密码（至少 6 个字符）。';

  @override
  String get errNetwork => '没有网络连接。请检查后重试。';

  @override
  String get errTooManyRequests => '尝试次数过多。请等一分钟后重试。';

  @override
  String get errUserDisabled => '该账户已被停用。';

  @override
  String get errPopupBlocked => '浏览器拦截了 Google 窗口。请允许弹出窗口后重试。';

  @override
  String get errProviderDisabled => '此登录方式暂时不可用。';

  @override
  String get errUnknown => '出了点问题，请重试。';

  @override
  String get resetTitle => '重置密码';

  @override
  String get resetBody => '我们会给你发送一封邮件，里面有设置新密码的链接。';

  @override
  String get resetSend => '发送链接';

  @override
  String resetSent(String email) {
    return '请查收邮件：我们已将链接发送至 $email。';
  }

  @override
  String get cancel => '取消';

  @override
  String get welcomeSignedIn => '欢迎！你已登录。';

  @override
  String get guestLinkedMessage => '账户已创建，你的访客书籍已安全保存。';

  @override
  String get guestNotMergedMessage => '你已登录现有账户。作为访客添加的书没有转移过来。';

  @override
  String get usernameTitle => '选择你的 @用户名';

  @override
  String get usernameBody => '好友会通过它找到你。请使用 3–20 个小写字母、数字或 _。';

  @override
  String get usernameLabel => '用户名';

  @override
  String get usernameChecking => '正在检查…';

  @override
  String get usernameAvailable => '可以使用！';

  @override
  String get usernameTaken => '已被占用，换一个试试。';

  @override
  String get usernameInvalid => '请使用 3–20 个小写字母、数字或 _。';

  @override
  String get usernameCheckFailed => '暂时无法检查，请重试。';

  @override
  String get usernameContinue => '继续';

  @override
  String get accountSignInOrCreate => '创建账户 / 登录';

  @override
  String get accountLogOut => '退出登录';

  @override
  String get logoutGuestTitle => '退出访客账户？';

  @override
  String get logoutGuestBody => '退出后访客书籍将无法恢复。请先创建账户来保留它们。';

  @override
  String get logoutGuestConfirm => '退出并丢失数据';

  @override
  String get languagePickerTitle => '选择语言';

  @override
  String get languageSearch => '搜索语言';

  @override
  String get languageNoResults => '没有找到语言。';

  @override
  String get languageButtonTooltip => '更改语言';

  @override
  String get loadingLabel => '加载中…';

  @override
  String get retry => '重试';

  @override
  String get loadError => '暂时无法加载。请检查网络后重试。';

  @override
  String get shelfWant => '想读';

  @override
  String get shelfReading => '在读';

  @override
  String get shelfRead => '读过';

  @override
  String get unknownAuthor => '未知作者';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title，$author，$status，$percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 本书',
      zero: '没有书',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => '查看全部';

  @override
  String get emptyReading => '书架还是空的——添加你正在读的书吧。';

  @override
  String get emptyWant => '还没有想读的书。添加一本你很想读的书吧。';

  @override
  String get emptyRead => '读完的书会在这里休息。你一定可以的！';

  @override
  String get emptyShelfGeneric => '这个书架暂时是空的。';

  @override
  String get addBook => '添加书籍';

  @override
  String get favorite => '加入收藏';

  @override
  String get unfavorite => '取消收藏';

  @override
  String get ratingLabel => '你的评分';

  @override
  String get notRated => '尚未评分';

  @override
  String ratingValue(String value) {
    return '$value / 5 星';
  }

  @override
  String get searchHint => '书名、作者或 ISBN';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => '全部';

  @override
  String get addManually => '找不到？手动添加';

  @override
  String get searchIntro => '输入书名、作者或 ISBN 来查找你的书。';

  @override
  String get searchError => '暂时无法搜索。请检查网络后重试。';

  @override
  String searchNoResults(String query) {
    return '没有找到与“$query”相关的书。';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 页',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '《$title》已放到“$shelf”书架。';
  }

  @override
  String get undo => '撤销';

  @override
  String get saveError => '保存失败，请重试。';

  @override
  String get addToShelfTitle => '放上书架';

  @override
  String get addOptional => '可选：评分或加入收藏';

  @override
  String get addManuallyTitle => '手动添加书籍';

  @override
  String get fieldTitle => '书名';

  @override
  String get validationTitle => '请输入书名。';

  @override
  String get fieldAuthorOptional => '作者（可选）';

  @override
  String get fieldPagesOptional => '页数（可选）';

  @override
  String get next => '下一步';

  @override
  String get save => '保存';

  @override
  String get bookDetailsTitle => '书籍';

  @override
  String get bookNotFound => '找不到这本书，它可能已被移除。';

  @override
  String get backToShelves => '返回我的书架';

  @override
  String movedToShelf(String shelf) {
    return '已移到“$shelf”。';
  }

  @override
  String get removedFavorite => '已取消收藏。';

  @override
  String deletedBook(String title) {
    return '已移除《$title》。';
  }

  @override
  String get shelfLabel => '书架';

  @override
  String get removeRating => '移除评分';

  @override
  String get deleteBook => '移除这本书';

  @override
  String get progressLabel => '进度';

  @override
  String pageOnly(int page) {
    return '第 $page 页';
  }

  @override
  String pageOf(int page, int total) {
    return '第 $page 页，共 $total 页';
  }

  @override
  String get editPage => '编辑';

  @override
  String get startFocus => '开始专注阅读';

  @override
  String get sessionsTitle => '阅读记录';

  @override
  String get sessionsEmpty => '这本书还没有专注记录。';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分钟',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '读了 $count 页',
      zero: '未读页',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => '你读到第几页了？';

  @override
  String get pageNumber => '页码';

  @override
  String get validationPage => '请输入页码。';

  @override
  String validationPageMax(int max) {
    return '这本书共有 $max 页。';
  }

  @override
  String get helpAdding => '添加书籍';

  @override
  String get focusTimerTab => '计时器';

  @override
  String get focusGardenTab => '我的花园';

  @override
  String get focusWhatReading => '你在读什么？';

  @override
  String get focusNoReading => '“在读”书架还是空的。选一本你想读的书，我们会把它移过去。';

  @override
  String get focusNoBooks => '先添加一本书，再回来边读边种植物吧。';

  @override
  String get focusStartReading => '开始阅读';

  @override
  String get focusStartPage => '起始页';

  @override
  String get focusChoosePlant => '选择你的植物';

  @override
  String get plantFlower => '花';

  @override
  String get plantBush => '灌木';

  @override
  String get plantTree => '树';

  @override
  String get focusStart => '开始';

  @override
  String get focusPause => '暂停';

  @override
  String get focusResume => '继续';

  @override
  String get focusFinish => '完成';

  @override
  String get focusPaused => '已暂停';

  @override
  String get focusFullyGrown => '已经完全长大！想读多久就读多久。';

  @override
  String get focusFinishTitle => '你读到第几页停下的？';

  @override
  String get focusPlanted => '已种进你的花园！';

  @override
  String get focusMarkReadTitle => '你读到最后一页了！';

  @override
  String get focusMarkRead => '标记为读过';

  @override
  String get focusNotNow => '以后再说';

  @override
  String get focusRunningPill => '专注进行中';

  @override
  String get focusRunningTooltip => '返回专注计时器';

  @override
  String get gardenEmpty => '你的花园在等你。完成一次专注阅读，种下第一株嫩芽吧。';

  @override
  String get gardenThisWeek => '本周';

  @override
  String get gardenGrown => '已长大';

  @override
  String get plantComplete => '完全长大';

  @override
  String get plantPartial => '还在生长：一株值得骄傲的小嫩芽';

  @override
  String plantGrowTime(int minutes) {
    return '生长需 $minutes 分钟';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '再过 $count 分钟就完全长大',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return '请输入第 $min 页或之后的页码。';
  }

  @override
  String focusMarkReadMessage(String title) {
    return '把《$title》移到“读过”书架吗？';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant，已长到 $percent%';
  }

  @override
  String focusTimerSemantic(String time) {
    return '阅读时间 $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant，$date，$book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 株植物',
      zero: '还没有植物',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => '今年读过';

  @override
  String get profileTotalRead => '读过的书';

  @override
  String get profileHoursFocused => '专注小时';

  @override
  String get profileFavorites => '最爱的书';

  @override
  String get profileEdit => '编辑';

  @override
  String get profileAddFavorite => '添加最爱的书';

  @override
  String get profileEmptySlot => '空位';

  @override
  String get profileRecentlyRead => '最近读过';

  @override
  String get profileNoRecent => '还没有读完的书。';

  @override
  String get profileNoFavoritesOther => '还没有选最爱的书。';

  @override
  String get profileGuestCard => '创建账户，拥有公开主页、关注好友并展示你最爱的书。你的书都会保留。';

  @override
  String get createAccountButton => '创建账户';

  @override
  String get favoritesEditorTitle => '你最爱的 4 本书';

  @override
  String get favoritesEditorHint => '拖动或使用箭头调整顺序。';

  @override
  String get favoritesPickTitle => '选择最爱';

  @override
  String get favoritesSearchHint => '搜索你的书';

  @override
  String get favoritesNoBooks => '先把书放上书架，再到这里选择最爱。';

  @override
  String get favoritesNoMatch => '没有匹配的书。';

  @override
  String get favoritesAdd => '添加书籍';

  @override
  String get favoritesSaved => '最爱已保存';

  @override
  String get moveUp => '上移';

  @override
  String get moveDown => '下移';

  @override
  String get removeFavorite => '从最爱中移除';

  @override
  String get follow => '关注';

  @override
  String get followingButton => '已关注';

  @override
  String get friendsSearchHint => '用 @用户名 或名字查找好友';

  @override
  String get friendsNoResults => '没有找到。请检查 @用户名 后重试。';

  @override
  String get friendsFollowingEmpty => '你还没有关注任何人。';

  @override
  String get friendsFeedTitle => '好友在读什么';

  @override
  String get friendsFeedEmpty => '关注好友，看看他们在读什么。';

  @override
  String get friendsFeedQuiet => '好友还没有分享任何动态，过会儿再来看看吧！';

  @override
  String get friendsFind => '查找好友';

  @override
  String get friendsGuestTitle => '好友功能需要账户';

  @override
  String get friendsGuestBody => '要关注好友并分享阅读，需要一个公开主页。创建账户后，你的访客书籍会一并保留。';

  @override
  String get friendsYou => '你';

  @override
  String get timeJustNow => '刚刚';

  @override
  String get timeYesterday => '昨天';

  @override
  String profileNotFound(String username) {
    return '找不到 @$username。';
  }

  @override
  String followedMessage(String name) {
    return '你已关注 $name。';
  }

  @override
  String unfollowedMessage(String name) {
    return '你已取消关注 $name。';
  }

  @override
  String friendsFollowingCount(int count) {
    return '关注（$count）';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name 开始读 $title';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name 读完了 $title';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name 收藏了 $title';
  }

  @override
  String activityRated(String name, String title) {
    return '$name 给 $title 评了分';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name 读了 $minutes 分钟 $title';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count 分钟前';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count 小时前';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天前',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return '最爱 $position：$title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours 小时';
  }

  @override
  String get shelfOrderSaved => '新顺序已保存。';

  @override
  String get moveLeft => '左移';

  @override
  String get moveRight => '右移';

  @override
  String get reorderHint => '长按一本书并拖动来调整位置，或使用箭头。';

  @override
  String get addConfirm => '添加';

  @override
  String friendsFollowersCount(int count) {
    return '粉丝（$count）';
  }

  @override
  String get friendsFollowersEmpty => '还没有人关注你。把你的 @用户名 分享给好友吧！';

  @override
  String get newFollowersTitle => '新粉丝';

  @override
  String get followBack => '回关';

  @override
  String get newFollowersSeen => '知道了';

  @override
  String followedYouWhen(String when) {
    return '关注了你 · $when';
  }

  @override
  String get settingsFont => '字体';

  @override
  String get fontDefault => '默认';

  @override
  String get settingsTextSize => '文字大小';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample => '最好的故事，一页一页地生长。';

  @override
  String get settingsTextSmaller => '缩小文字';

  @override
  String get settingsTextLarger => '放大文字';

  @override
  String get settingsResetAppearance => '恢复默认外观';

  @override
  String get settingsResetDone => '外观已恢复默认。';

  @override
  String get settingsDefaultPlant => '默认植物';

  @override
  String get settingsDefaultPlantHint => '打开计时器时已预先选好。';

  @override
  String get settingsFinishAlert => '声音和振动';

  @override
  String get settingsFinishAlertHint => '植物完全长大时发出轻柔提示音。';

  @override
  String get settingsHelpAbout => '帮助与关于';

  @override
  String get settingsReplayTutorial => '重新查看教程';

  @override
  String get settingsHelpHint => '常见问题的简短解答';

  @override
  String settingsAbout(String appName) {
    return '关于 $appName';
  }

  @override
  String aboutVersion(String version) {
    return '版本 $version';
  }

  @override
  String get aboutDescription => '一款温馨的阅读记录应用：放书的书架、随阅读生长的花园，以及一起分享的好友。';

  @override
  String get aboutCourse => '为移动开发课程制作。';

  @override
  String get aboutMembers => '小组成员';

  @override
  String get helpIntro => '常见问题的简短解答。点按主题即可展开。';

  @override
  String get helpFocusGarden => '专注与花园';

  @override
  String get helpStillStuck => '想再看一遍欢迎导览吗？';

  @override
  String get helpShelvesQ1 => '三个书架分别是什么？';

  @override
  String get helpShelvesA1 => '“在读”是你正在读的书，“想读”是你的心愿单，“读过”是你读完的所有书。';

  @override
  String get helpShelvesQ2 => '怎样把书移到另一个书架？';

  @override
  String get helpShelvesA2 => '点按这本书，然后在顶部选择“想读”“在读”或“读过”。可以马上撤销。';

  @override
  String get helpShelvesQ3 => '可以调整书的顺序吗？';

  @override
  String get helpShelvesA3 => '可以。长按一本书并拖动（或直接用鼠标拖动）。“查看全部”中的箭头也可以用。';

  @override
  String get helpAddingQ1 => '怎样添加书籍？';

  @override
  String get helpAddingA1 => '点按“添加书籍”，输入书名、作者或 ISBN，点按结果，选择书架，然后点按“添加”。';

  @override
  String get helpAddingQ2 => '搜索不到我的书。';

  @override
  String get helpAddingA2 => '点按“找不到？手动添加”并输入书名。作者和页数可以不填。';

  @override
  String get helpAddingQ3 => '怎样给书评分或收藏？';

  @override
  String get helpAddingA3 => '打开这本书，点按星星（点左半边为半星）或爱心。';

  @override
  String get helpFocusQ1 => '专注计时器怎么用？';

  @override
  String get helpFocusA1 => '从“在读”中选一本书，填好起始页并选择植物，然后点按“开始”。你读书时植物会生长。';

  @override
  String get helpFocusQ2 => '提前停下会怎样？';

  @override
  String get helpFocusA2 => '没关系。植物会以已长到的大小进入花园，你的页码也会保存。';

  @override
  String get helpFocusQ3 => '离开后计时器还会继续吗？';

  @override
  String get helpFocusA3 => '会，即使关闭页面也会。顶部的“专注进行中”按钮可以带你回来。';

  @override
  String get helpProfileQ1 => '怎样选择我最爱的 4 本书？';

  @override
  String get helpProfileA1 => '在个人主页点按空位或“编辑”，选好书后拖动排序。';

  @override
  String get helpProfileQ2 => '“最近读过”是什么？';

  @override
  String get helpProfileA2 => '你最近移到“读过”的 4 本书，附带你的评分。';

  @override
  String get helpFriendsQ1 => '怎样找到好友？';

  @override
  String get helpFriendsA1 => '在“查找好友”中输入对方的 @用户名（或开头几个字母），然后点按“关注”。';

  @override
  String get helpFriendsQ2 => '动态里会显示什么？';

  @override
  String get helpFriendsA2 => '你关注的人开始或读完一本书、评分或收藏一本书，或者阅读 5 分钟以上时。';

  @override
  String get helpFriendsQ3 => '为什么访客不能使用好友功能？';

  @override
  String get helpFriendsA3 => '好友需要一个真实的主页才能找到你。创建账户后，你的书都会保留。';

  @override
  String get helpSettingsQ1 => '可以把文字调大吗？';

  @override
  String get helpSettingsA1 => '可以。在设置中拖动“文字大小”滑块，示例句子会立即显示新的大小。';

  @override
  String get helpSettingsQ2 => '怎样更改语言？';

  @override
  String get helpSettingsA2 => '在设置或登录页点按国旗，然后选择你的语言。';

  @override
  String get helpAccountQ1 => '作为访客，我的书会怎样？';

  @override
  String get helpAccountA1 => '它们保存在线上，但只在这个浏览器的访客账户里。创建账户可以让它们更安全。';

  @override
  String get helpAccountQ2 => '怎样退出登录？';

  @override
  String get helpAccountA2 => '点按右上角的头像，然后点按“退出登录”。';

  @override
  String get onboardingSkip => '跳过';

  @override
  String get onboardingStart => '开始使用';

  @override
  String onboardingStep(int current, int total) {
    return '第 $current 步，共 $total 步';
  }

  @override
  String get onboarding1Title => '你的书，摆上书架';

  @override
  String get onboarding1Body => '轻点几下就能添加一本书，看它立在“在读”“想读”或“读过”书架上。';

  @override
  String get onboarding2Title => '边读书边种植物';

  @override
  String get onboarding2Body => '开启专注计时器，选择花、灌木或树，看它慢慢长大。每株植物都会进入你的花园。';

  @override
  String get onboarding3Title => '关注你的好友';

  @override
  String get onboarding3Body => '看看好友开始读、读完和喜爱哪些书，也分享你自己的阅读。';

  @override
  String tourProgress(int current, int total) {
    return '$current/$total';
  }

  @override
  String get tourBack => '上一步';

  @override
  String get tourDone => '完成';

  @override
  String get tourAddTitle => '添加一本书';

  @override
  String get tourAddBody => '从这里开始：按书名、作者或 ISBN 搜索，然后把书放上书架。';

  @override
  String get tourShelvesTitle => '你的书架';

  @override
  String get tourShelvesBody => '在读、想读和已读。点一本书即可打开、评分或移动。';

  @override
  String get tourHelpTitle => '每个页面都有帮助';

  @override
  String get tourHelpBody => '有疑问？? 按钮会讲解当前页面。';

  @override
  String get tourAccountTitle => '你的账户';

  @override
  String get tourAccountBody => '点头像查看账户、创建账户或退出登录。';

  @override
  String get tourFocusTitle => '读书种植物';

  @override
  String get tourFocusBody => '选一本书和一种植物，然后点开始。你读书时植物会长大。';

  @override
  String get tourGardenTitle => '你的花园';

  @override
  String get tourGardenBody => '每次阅读都会在这里留下一株植物，还有你本周的阅读分钟数。';

  @override
  String get tourFriendsTitle => '好友';

  @override
  String get tourFriendsBody => '通过 @用户名 找到好友，关注他们，看看他们在读什么。';

  @override
  String get tourFriendsGuestBody => '好友功能需要账户。在这里创建一个，你的书会一起保留。';

  @override
  String get tourProfileTitle => '你的主页';

  @override
  String get tourProfileBody => '挑选 4 本最爱的书，看看最近读完了什么。';

  @override
  String get tourSettingsTitle => '随心设置';

  @override
  String get tourSettingsBody => '更改主题、颜色、字体和文字大小。';

  @override
  String get tourReplayTitle => '再看一次';

  @override
  String get tourReplayBody => '你随时可以在这里重看这个导览。阅读愉快！';
}
