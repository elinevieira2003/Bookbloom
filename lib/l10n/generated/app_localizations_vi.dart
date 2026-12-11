// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTagline => 'Nuôi dưỡng thói quen đọc, từng trang một.';

  @override
  String get navShelves => 'Kệ sách';

  @override
  String get navFocus => 'Tập trung';

  @override
  String get navFriends => 'Bạn bè';

  @override
  String get navProfile => 'Hồ sơ';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get helpTooltip => 'Trợ giúp';

  @override
  String get accountTooltip => 'Tài khoản';

  @override
  String get helpTitle => 'Trợ giúp';

  @override
  String get accountGuest => 'Khách';

  @override
  String get accountGuestInfo =>
      'Khách: dữ liệu của bạn chỉ được lưu trong tài khoản của thiết bị này. Hãy tạo tài khoản để giữ an toàn.';

  @override
  String get close => 'Đóng';

  @override
  String get settingsAppearance => 'Giao diện';

  @override
  String get settingsThemeMode => 'Chủ đề';

  @override
  String get themeSystem => 'Hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get settingsColorTheme => 'Màu ứng dụng';

  @override
  String get colorBrown => 'Nâu';

  @override
  String get colorWine => 'Đỏ rượu';

  @override
  String get colorPetrol => 'Xanh dầu';

  @override
  String get colorRust => 'Gỉ sét';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get backTooltip => 'Quay lại';

  @override
  String get loginModeSignIn => 'Đăng nhập';

  @override
  String get loginModeCreate => 'Tạo tài khoản';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Mật khẩu';

  @override
  String get loginConfirmPassword => 'Xác nhận mật khẩu';

  @override
  String get loginShowPassword => 'Hiện mật khẩu';

  @override
  String get loginHidePassword => 'Ẩn mật khẩu';

  @override
  String get loginForgotPassword => 'Quên mật khẩu?';

  @override
  String get loginGoogle => 'Tiếp tục với Google';

  @override
  String get loginGuest => 'Tiếp tục không cần tài khoản';

  @override
  String get loginOr => 'hoặc';

  @override
  String loginMadeBy(String members) {
    return 'Thực hiện bởi: $members';
  }

  @override
  String get loginBackToApp => 'Quay lại ứng dụng';

  @override
  String get loginUpgradeHint =>
      'Tạo tài khoản để giữ sách của bạn an toàn. Mọi thứ bạn thêm khi là khách sẽ đi cùng bạn.';

  @override
  String get loginDemoMode =>
      'Chế độ demo: Firebase chưa được kết nối, nên tài khoản chỉ tồn tại đến khi tải lại trang.';

  @override
  String get loginSignInInstead => 'Đăng nhập thay vào đó';

  @override
  String get validationEmail => 'Nhập email hợp lệ, ví dụ ten@vidu.com.';

  @override
  String get validationPasswordEmpty => 'Nhập mật khẩu của bạn.';

  @override
  String get validationPasswordShort => 'Dùng ít nhất 6 ký tự.';

  @override
  String get validationPasswordMismatch => 'Mật khẩu không khớp.';

  @override
  String get errInvalidEmail =>
      'Email này có vẻ không đúng. Hãy kiểm tra lỗi gõ.';

  @override
  String get errWrongCredentials => 'Email hoặc mật khẩu không đúng.';

  @override
  String get errEmailInUse => 'Đã có tài khoản dùng email này.';

  @override
  String get errWeakPassword => 'Hãy chọn mật khẩu mạnh hơn (ít nhất 6 ký tự).';

  @override
  String get errNetwork => 'Không có internet. Kiểm tra kết nối và thử lại.';

  @override
  String get errTooManyRequests =>
      'Thử quá nhiều lần. Đợi một phút rồi thử lại.';

  @override
  String get errUserDisabled => 'Tài khoản này đã bị tắt.';

  @override
  String get errPopupBlocked =>
      'Trình duyệt đã chặn cửa sổ Google. Cho phép cửa sổ bật lên và thử lại.';

  @override
  String get errProviderDisabled => 'Cách đăng nhập này hiện không khả dụng.';

  @override
  String get errUnknown => 'Đã có lỗi xảy ra. Vui lòng thử lại.';

  @override
  String get resetTitle => 'Đặt lại mật khẩu';

  @override
  String get resetBody =>
      'Chúng tôi sẽ gửi email cho bạn một liên kết để chọn mật khẩu mới.';

  @override
  String get resetSend => 'Gửi liên kết';

  @override
  String resetSent(String email) {
    return 'Kiểm tra hộp thư: chúng tôi đã gửi liên kết đến $email.';
  }

  @override
  String get cancel => 'Hủy';

  @override
  String get welcomeSignedIn => 'Chào mừng! Bạn đã đăng nhập.';

  @override
  String get guestLinkedMessage =>
      'Đã tạo tài khoản. Sách khi làm khách của bạn được giữ an toàn trong đó.';

  @override
  String get guestNotMergedMessage =>
      'Bạn đang ở tài khoản sẵn có. Sách thêm khi là khách không được chuyển sang.';

  @override
  String get usernameTitle => 'Chọn @tên người dùng';

  @override
  String get usernameBody =>
      'Bạn bè sẽ tìm bạn bằng tên này. Dùng 3–20 chữ thường, số hoặc _.';

  @override
  String get usernameLabel => 'Tên người dùng';

  @override
  String get usernameChecking => 'Đang kiểm tra…';

  @override
  String get usernameAvailable => 'Có thể dùng!';

  @override
  String get usernameTaken => 'Đã có người dùng. Hãy thử tên khác.';

  @override
  String get usernameInvalid => 'Dùng 3–20 chữ thường, số hoặc _.';

  @override
  String get usernameCheckFailed => 'Chưa kiểm tra được lúc này. Hãy thử lại.';

  @override
  String get usernameContinue => 'Tiếp tục';

  @override
  String get accountSignInOrCreate => 'Tạo tài khoản / Đăng nhập';

  @override
  String get accountLogOut => 'Đăng xuất';

  @override
  String get logoutGuestTitle => 'Đăng xuất khỏi tài khoản khách?';

  @override
  String get logoutGuestBody =>
      'Sách của khách không thể khôi phục sau khi đăng xuất. Hãy tạo tài khoản trước để giữ chúng.';

  @override
  String get logoutGuestConfirm => 'Đăng xuất và mất dữ liệu';

  @override
  String get languagePickerTitle => 'Chọn ngôn ngữ';

  @override
  String get languageSearch => 'Tìm ngôn ngữ';

  @override
  String get languageNoResults => 'Không tìm thấy ngôn ngữ.';

  @override
  String get languageButtonTooltip => 'Đổi ngôn ngữ';

  @override
  String get loadingLabel => 'Đang tải…';

  @override
  String get retry => 'Thử lại';

  @override
  String get loadError => 'Chưa tải được lúc này. Kiểm tra kết nối và thử lại.';

  @override
  String get shelfWant => 'Muốn đọc';

  @override
  String get shelfReading => 'Đang đọc';

  @override
  String get shelfRead => 'Đã đọc';

  @override
  String get unknownAuthor => 'Không rõ tác giả';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title của $author, $status, $percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cuốn sách',
      zero: 'Chưa có sách',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Xem tất cả';

  @override
  String get emptyReading =>
      'Kệ của bạn trống — hãy thêm cuốn sách bạn đang đọc.';

  @override
  String get emptyWant =>
      'Chưa có sách nào để dành. Thêm một cuốn bạn muốn đọc nhé.';

  @override
  String get emptyRead =>
      'Sách bạn đọc xong sẽ nằm nghỉ ở đây. Bạn làm được mà!';

  @override
  String get emptyShelfGeneric => 'Kệ này hiện đang trống.';

  @override
  String get addBook => 'Thêm sách';

  @override
  String get favorite => 'Thêm vào yêu thích';

  @override
  String get unfavorite => 'Bỏ khỏi yêu thích';

  @override
  String get ratingLabel => 'Đánh giá của bạn';

  @override
  String get notRated => 'Chưa đánh giá';

  @override
  String ratingValue(String value) {
    return '$value trên 5 sao';
  }

  @override
  String get searchHint => 'Tên sách, tác giả hoặc ISBN';

  @override
  String get clearSearch => 'Xóa tìm kiếm';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'Tất cả';

  @override
  String get addManually => 'Không tìm thấy? Thêm thủ công';

  @override
  String get searchIntro =>
      'Nhập tên sách, tác giả hoặc ISBN để tìm sách của bạn.';

  @override
  String get searchError =>
      'Chưa tìm được lúc này. Kiểm tra kết nối và thử lại.';

  @override
  String searchNoResults(String query) {
    return 'Không tìm thấy sách cho \"$query\".';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trang',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '\"$title\" đã ở trên kệ $shelf của bạn.';
  }

  @override
  String get undo => 'Hoàn tác';

  @override
  String get saveError => 'Chưa lưu được. Vui lòng thử lại.';

  @override
  String get addToShelfTitle => 'Thêm vào kệ';

  @override
  String get addOptional => 'Tùy chọn: đánh giá hoặc đánh dấu yêu thích';

  @override
  String get addManuallyTitle => 'Thêm sách thủ công';

  @override
  String get fieldTitle => 'Tên sách';

  @override
  String get validationTitle => 'Vui lòng nhập tên sách.';

  @override
  String get fieldAuthorOptional => 'Tác giả (tùy chọn)';

  @override
  String get fieldPagesOptional => 'Số trang (tùy chọn)';

  @override
  String get next => 'Tiếp';

  @override
  String get save => 'Lưu';

  @override
  String get bookDetailsTitle => 'Sách';

  @override
  String get bookNotFound =>
      'Không tìm thấy cuốn sách này. Có thể nó đã bị xóa.';

  @override
  String get backToShelves => 'Quay lại kệ sách';

  @override
  String movedToShelf(String shelf) {
    return 'Đã chuyển sang $shelf.';
  }

  @override
  String get removedFavorite => 'Đã bỏ khỏi yêu thích.';

  @override
  String deletedBook(String title) {
    return 'Đã xóa \"$title\".';
  }

  @override
  String get shelfLabel => 'Kệ';

  @override
  String get removeRating => 'Xóa đánh giá';

  @override
  String get deleteBook => 'Xóa cuốn sách này';

  @override
  String get progressLabel => 'Tiến độ';

  @override
  String pageOnly(int page) {
    return 'Trang $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'Trang $page / $total';
  }

  @override
  String get editPage => 'Sửa';

  @override
  String get startFocus => 'Bắt đầu phiên tập trung';

  @override
  String get sessionsTitle => 'Các phiên đọc';

  @override
  String get sessionsEmpty => 'Chưa có phiên tập trung nào cho cuốn sách này.';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phút',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'đã đọc $count trang',
      zero: 'chưa đọc trang nào',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'Bạn đang ở trang nào?';

  @override
  String get pageNumber => 'Trang';

  @override
  String get validationPage => 'Vui lòng nhập số trang.';

  @override
  String validationPageMax(int max) {
    return 'Cuốn sách này có $max trang.';
  }

  @override
  String get helpAdding => 'Thêm sách';

  @override
  String get focusTimerTab => 'Hẹn giờ';

  @override
  String get focusGardenTab => 'Khu vườn của tôi';

  @override
  String get focusWhatReading => 'Bạn đang đọc gì?';

  @override
  String get focusNoReading =>
      'Kệ Đang đọc chưa có gì. Hãy chọn một cuốn bạn muốn đọc, chúng tôi sẽ chuyển nó sang đó.';

  @override
  String get focusNoBooks =>
      'Hãy thêm một cuốn sách trước, rồi quay lại trồng cây trong lúc đọc.';

  @override
  String get focusStartReading => 'Bắt đầu đọc';

  @override
  String get focusStartPage => 'Trang bắt đầu';

  @override
  String get focusChoosePlant => 'Chọn cây của bạn';

  @override
  String get plantFlower => 'Hoa';

  @override
  String get plantBush => 'Bụi cây';

  @override
  String get plantTree => 'Cây';

  @override
  String get focusStart => 'Bắt đầu';

  @override
  String get focusPause => 'Tạm dừng';

  @override
  String get focusResume => 'Tiếp tục';

  @override
  String get focusFinish => 'Kết thúc';

  @override
  String get focusPaused => 'Đã tạm dừng';

  @override
  String get focusFullyGrown => 'Đã lớn hẳn! Cứ đọc tiếp bao lâu tùy thích.';

  @override
  String get focusFinishTitle => 'Bạn dừng ở trang nào?';

  @override
  String get focusPlanted => 'Đã trồng trong khu vườn của bạn!';

  @override
  String get focusMarkReadTitle => 'Bạn đã đến trang cuối!';

  @override
  String get focusMarkRead => 'Đánh dấu đã đọc';

  @override
  String get focusNotNow => 'Để sau';

  @override
  String get focusRunningPill => 'Đang tập trung';

  @override
  String get focusRunningTooltip => 'Quay lại đồng hồ tập trung';

  @override
  String get gardenEmpty =>
      'Khu vườn đang chờ bạn. Hoàn thành một phiên tập trung để trồng mầm cây đầu tiên.';

  @override
  String get gardenThisWeek => 'Tuần này';

  @override
  String get gardenGrown => 'Đã lớn hẳn';

  @override
  String get plantComplete => 'Đã lớn hẳn';

  @override
  String get plantPartial => 'Vẫn đang lớn: một mầm nhỏ đáng tự hào';

  @override
  String plantGrowTime(int minutes) {
    return '$minutes phút để lớn';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count phút nữa là lớn hẳn',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'Vui lòng nhập trang $min trở đi.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return 'Chuyển “$title” sang kệ Đã đọc?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, đã lớn $percent%';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'Thời gian đọc $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant ngày $date, $book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cây',
      zero: 'Chưa có cây nào',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'Đã đọc năm nay';

  @override
  String get profileTotalRead => 'Sách đã đọc';

  @override
  String get profileHoursFocused => 'Giờ tập trung';

  @override
  String get profileFavorites => 'Sách yêu thích';

  @override
  String get profileEdit => 'Sửa';

  @override
  String get profileAddFavorite => 'Thêm sách yêu thích';

  @override
  String get profileEmptySlot => 'Ô trống';

  @override
  String get profileRecentlyRead => 'Đọc gần đây';

  @override
  String get profileNoRecent => 'Chưa có sách nào đọc xong.';

  @override
  String get profileNoFavoritesOther => 'Chưa chọn sách yêu thích.';

  @override
  String get profileGuestCard =>
      'Tạo tài khoản để có hồ sơ công khai, theo dõi bạn bè và khoe sách yêu thích. Sách của bạn sẽ đi cùng bạn.';

  @override
  String get createAccountButton => 'Tạo tài khoản';

  @override
  String get favoritesEditorTitle => '4 cuốn sách yêu thích của bạn';

  @override
  String get favoritesEditorHint => 'Kéo hoặc dùng mũi tên để đổi thứ tự.';

  @override
  String get favoritesPickTitle => 'Chọn sách yêu thích';

  @override
  String get favoritesSearchHint => 'Tìm trong sách của bạn';

  @override
  String get favoritesNoBooks =>
      'Hãy thêm sách vào kệ trước, rồi chọn sách yêu thích ở đây.';

  @override
  String get favoritesNoMatch => 'Không có sách nào khớp.';

  @override
  String get favoritesAdd => 'Thêm sách';

  @override
  String get favoritesSaved => 'Đã lưu sách yêu thích';

  @override
  String get moveUp => 'Lên trên';

  @override
  String get moveDown => 'Xuống dưới';

  @override
  String get removeFavorite => 'Bỏ khỏi yêu thích';

  @override
  String get follow => 'Theo dõi';

  @override
  String get followingButton => 'Đang theo dõi';

  @override
  String get friendsSearchHint => 'Tìm bạn bằng @tên người dùng hoặc tên';

  @override
  String get friendsNoResults =>
      'Không tìm thấy ai. Kiểm tra @tên người dùng và thử lại.';

  @override
  String get friendsFollowingEmpty => 'Bạn chưa theo dõi ai.';

  @override
  String get friendsFeedTitle => 'Bạn bè đang đọc gì';

  @override
  String get friendsFeedEmpty => 'Theo dõi bạn bè để xem họ đang đọc gì.';

  @override
  String get friendsFeedQuiet =>
      'Bạn bè của bạn chưa chia sẻ gì. Hãy quay lại sau nhé!';

  @override
  String get friendsFind => 'Tìm bạn bè';

  @override
  String get friendsGuestTitle => 'Bạn bè cần có tài khoản';

  @override
  String get friendsGuestBody =>
      'Để theo dõi bạn bè và chia sẻ những gì bạn đọc, bạn cần hồ sơ công khai. Tạo tài khoản và sách khi làm khách sẽ đi cùng bạn.';

  @override
  String get friendsYou => 'Bạn';

  @override
  String get timeJustNow => 'vừa xong';

  @override
  String get timeYesterday => 'hôm qua';

  @override
  String profileNotFound(String username) {
    return 'Không tìm thấy @$username.';
  }

  @override
  String followedMessage(String name) {
    return 'Bạn đang theo dõi $name.';
  }

  @override
  String unfollowedMessage(String name) {
    return 'Bạn đã bỏ theo dõi $name.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'Đang theo dõi ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name bắt đầu đọc $title';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name đã đọc xong $title';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name đã yêu thích $title';
  }

  @override
  String activityRated(String name, String title) {
    return '$name đã đánh giá $title';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name đã đọc $title trong $minutes phút';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count phút trước';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count giờ trước';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày trước',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'Yêu thích $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours giờ';
  }

  @override
  String get shelfOrderSaved => 'Đã lưu thứ tự mới.';

  @override
  String get moveLeft => 'Chuyển sang trái';

  @override
  String get moveRight => 'Chuyển sang phải';

  @override
  String get reorderHint =>
      'Nhấn giữ một cuốn sách rồi kéo để đổi chỗ, hoặc dùng mũi tên.';

  @override
  String get addConfirm => 'Thêm';

  @override
  String friendsFollowersCount(int count) {
    return 'Người theo dõi ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'Chưa ai theo dõi bạn. Hãy chia sẻ @tên người dùng với bạn bè!';

  @override
  String get newFollowersTitle => 'Người theo dõi mới';

  @override
  String get followBack => 'Theo dõi lại';

  @override
  String get newFollowersSeen => 'Đã hiểu';

  @override
  String followedYouWhen(String when) {
    return 'Đã theo dõi bạn · $when';
  }

  @override
  String get settingsFont => 'Phông chữ';

  @override
  String get fontDefault => 'Mặc định';

  @override
  String get settingsTextSize => 'Cỡ chữ';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample =>
      'Những câu chuyện hay nhất lớn lên từng trang một.';

  @override
  String get settingsTextSmaller => 'Chữ nhỏ hơn';

  @override
  String get settingsTextLarger => 'Chữ lớn hơn';

  @override
  String get settingsResetAppearance => 'Khôi phục giao diện mặc định';

  @override
  String get settingsResetDone => 'Giao diện đã về mặc định.';

  @override
  String get settingsDefaultPlant => 'Cây mặc định';

  @override
  String get settingsDefaultPlantHint => 'Đã được chọn sẵn khi bạn mở đồng hồ.';

  @override
  String get settingsFinishAlert => 'Âm thanh và rung';

  @override
  String get settingsFinishAlertHint =>
      'Một tiếng chuông nhẹ khi cây của bạn lớn hẳn.';

  @override
  String get settingsHelpAbout => 'Trợ giúp & giới thiệu';

  @override
  String get settingsReplayTutorial => 'Xem lại hướng dẫn';

  @override
  String get settingsHelpHint => 'Trả lời ngắn cho các câu hỏi thường gặp';

  @override
  String settingsAbout(String appName) {
    return 'Giới thiệu $appName';
  }

  @override
  String aboutVersion(String version) {
    return 'Phiên bản $version';
  }

  @override
  String get aboutDescription =>
      'Một ứng dụng theo dõi việc đọc ấm cúng: kệ cho sách của bạn, khu vườn lớn lên khi bạn đọc và bạn bè để cùng chia sẻ.';

  @override
  String get aboutCourse => 'Thực hiện cho môn Phát triển Ứng dụng Di động.';

  @override
  String get aboutMembers => 'Thành viên nhóm';

  @override
  String get helpIntro =>
      'Trả lời ngắn cho các câu hỏi thường gặp. Chạm vào một chủ đề để mở.';

  @override
  String get helpFocusGarden => 'Tập trung & khu vườn';

  @override
  String get helpStillStuck => 'Bạn muốn xem lại phần giới thiệu?';

  @override
  String get helpShelvesQ1 => 'Ba kệ sách là gì?';

  @override
  String get helpShelvesA1 =>
      'Đang đọc là sách bạn đang mở, Muốn đọc là danh sách mong muốn, còn Đã đọc là mọi cuốn bạn đọc xong.';

  @override
  String get helpShelvesQ2 => 'Làm sao chuyển sách sang kệ khác?';

  @override
  String get helpShelvesA2 =>
      'Chạm vào sách, rồi chọn Muốn đọc, Đang đọc hoặc Đã đọc ở trên cùng. Bạn có thể hoàn tác ngay.';

  @override
  String get helpShelvesQ3 => 'Tôi có đổi thứ tự sách được không?';

  @override
  String get helpShelvesA3 =>
      'Được. Nhấn giữ một cuốn rồi kéo (hoặc kéo bằng chuột). Mũi tên trong \"Xem tất cả\" cũng dùng được.';

  @override
  String get helpAddingQ1 => 'Làm sao thêm sách?';

  @override
  String get helpAddingA1 =>
      'Chạm \"Thêm sách\", nhập tên sách, tác giả hoặc ISBN, chạm vào kết quả, chọn kệ rồi chạm Thêm.';

  @override
  String get helpAddingQ2 => 'Sách của tôi không có trong kết quả tìm.';

  @override
  String get helpAddingA2 =>
      'Chạm \"Không tìm thấy? Thêm thủ công\" và nhập tên sách. Tác giả và số trang là tùy chọn.';

  @override
  String get helpAddingQ3 => 'Làm sao đánh giá hoặc yêu thích một cuốn sách?';

  @override
  String get helpAddingA3 =>
      'Mở sách và chạm vào các ngôi sao (nửa trái là nửa sao) hoặc trái tim.';

  @override
  String get helpFocusQ1 => 'Đồng hồ tập trung hoạt động thế nào?';

  @override
  String get helpFocusA1 =>
      'Chọn một cuốn từ Đang đọc, trang bắt đầu và một cây, rồi chạm Bắt đầu. Cây lớn lên khi bạn đọc.';

  @override
  String get helpFocusQ2 => 'Nếu tôi dừng sớm thì sao?';

  @override
  String get helpFocusA2 =>
      'Không sao cả. Cây sẽ vào vườn với kích thước đã đạt, và trang của bạn được lưu.';

  @override
  String get helpFocusQ3 => 'Đồng hồ có chạy tiếp khi tôi rời đi không?';

  @override
  String get helpFocusA3 =>
      'Có, kể cả khi bạn đóng trang. Nút \"Đang tập trung\" ở trên cùng sẽ đưa bạn quay lại.';

  @override
  String get helpProfileQ1 => 'Làm sao chọn 4 sách yêu thích?';

  @override
  String get helpProfileA1 =>
      'Trong hồ sơ, chạm vào ô trống hoặc Sửa, chọn sách và kéo để sắp xếp.';

  @override
  String get helpProfileQ2 => '\"Đọc gần đây\" là gì?';

  @override
  String get helpProfileA2 =>
      '4 cuốn sách gần nhất bạn chuyển sang Đã đọc, kèm số sao của bạn.';

  @override
  String get helpFriendsQ1 => 'Làm sao tìm bạn?';

  @override
  String get helpFriendsA1 =>
      'Nhập @tên người dùng của họ (hoặc vài chữ đầu) vào \"Tìm bạn bè\" rồi chạm Theo dõi.';

  @override
  String get helpFriendsQ2 => 'Bảng tin hiển thị gì?';

  @override
  String get helpFriendsA2 =>
      'Khi người bạn theo dõi bắt đầu hoặc đọc xong một cuốn sách, đánh giá hay yêu thích nó, hoặc đọc từ 5 phút trở lên.';

  @override
  String get helpFriendsQ3 => 'Sao khách không dùng được Bạn bè?';

  @override
  String get helpFriendsA3 =>
      'Bạn bè cần một hồ sơ thật để tìm thấy bạn. Tạo tài khoản và sách của bạn sẽ đi cùng bạn.';

  @override
  String get helpSettingsQ1 => 'Tôi có thể phóng to chữ không?';

  @override
  String get helpSettingsA1 =>
      'Có. Trong Cài đặt, kéo thanh Cỡ chữ. Câu mẫu sẽ hiển thị cỡ mới ngay lập tức.';

  @override
  String get helpSettingsQ2 => 'Làm sao đổi ngôn ngữ?';

  @override
  String get helpSettingsA2 =>
      'Chạm vào lá cờ trong Cài đặt hoặc trên trang đăng nhập rồi chọn ngôn ngữ.';

  @override
  String get helpAccountQ1 => 'Sách của tôi khi là khách sẽ ra sao?';

  @override
  String get helpAccountA1 =>
      'Chúng được lưu trực tuyến, nhưng chỉ trong tài khoản khách của trình duyệt này. Tạo tài khoản để giữ an toàn.';

  @override
  String get helpAccountQ2 => 'Làm sao đăng xuất?';

  @override
  String get helpAccountA2 =>
      'Chạm vào ảnh đại diện ở góc trên bên phải, rồi chạm Đăng xuất.';

  @override
  String get onboardingSkip => 'Bỏ qua';

  @override
  String get onboardingStart => 'Bắt đầu';

  @override
  String onboardingStep(int current, int total) {
    return 'Bước $current / $total';
  }

  @override
  String get onboarding1Title => 'Sách của bạn, trên kệ';

  @override
  String get onboarding1Body =>
      'Thêm sách chỉ với vài lần chạm và thấy nó đứng trên kệ Đang đọc, Muốn đọc hoặc Đã đọc.';

  @override
  String get onboarding2Title => 'Trồng cây khi đọc sách';

  @override
  String get onboarding2Body =>
      'Bật đồng hồ tập trung, chọn hoa, bụi cây hoặc cây và ngắm nó lớn lên. Mỗi cây đều vào khu vườn của bạn.';

  @override
  String get onboarding3Title => 'Theo dõi bạn bè';

  @override
  String get onboarding3Body =>
      'Xem bạn bè bắt đầu, đọc xong và yêu thích gì, và chia sẻ việc đọc của chính bạn.';

  @override
  String tourProgress(int current, int total) {
    return '$current/$total';
  }

  @override
  String get tourBack => 'Quay lại';

  @override
  String get tourDone => 'Xong';

  @override
  String get tourAddTitle => 'Thêm sách';

  @override
  String get tourAddBody =>
      'Bắt đầu ở đây: tìm theo tên sách, tác giả hoặc ISBN rồi đặt sách lên kệ.';

  @override
  String get tourShelvesTitle => 'Kệ sách của bạn';

  @override
  String get tourShelvesBody =>
      'Đang đọc, Muốn đọc và Đã đọc. Chạm vào sách để mở, chấm điểm hoặc chuyển kệ.';

  @override
  String get tourHelpTitle => 'Trợ giúp ở mọi màn hình';

  @override
  String get tourHelpBody =>
      'Còn thắc mắc? Nút ? giải thích màn hình bạn đang xem.';

  @override
  String get tourAccountTitle => 'Tài khoản của bạn';

  @override
  String get tourAccountBody =>
      'Chạm vào ảnh để xem tài khoản, tạo tài khoản hoặc đăng xuất.';

  @override
  String get tourFocusTitle => 'Đọc và trồng cây';

  @override
  String get tourFocusBody =>
      'Chọn sách và cây rồi chạm Bắt đầu. Cây lớn dần khi bạn đọc.';

  @override
  String get tourGardenTitle => 'Khu vườn của bạn';

  @override
  String get tourGardenBody =>
      'Mỗi lần đọc để lại một cây ở đây, cùng số phút đọc trong tuần.';

  @override
  String get tourFriendsTitle => 'Bạn bè';

  @override
  String get tourFriendsBody =>
      'Tìm bạn bằng @tên, theo dõi và xem họ đang đọc gì.';

  @override
  String get tourFriendsGuestBody =>
      'Tính năng bạn bè cần tài khoản. Tạo ở đây, sách của bạn vẫn được giữ.';

  @override
  String get tourProfileTitle => 'Hồ sơ của bạn';

  @override
  String get tourProfileBody =>
      'Chọn 4 cuốn sách yêu thích và xem những gì bạn đọc gần đây.';

  @override
  String get tourSettingsTitle => 'Theo ý bạn';

  @override
  String get tourSettingsBody => 'Đổi giao diện, màu sắc, phông chữ và cỡ chữ.';

  @override
  String get tourReplayTitle => 'Xem lại';

  @override
  String get tourReplayBody =>
      'Bạn có thể xem lại hướng dẫn này bất cứ lúc nào tại đây. Chúc đọc vui!';
}
