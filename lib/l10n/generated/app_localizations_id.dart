// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTagline =>
      'Tumbuhkan kebiasaan membacamu, halaman demi halaman.';

  @override
  String get navShelves => 'Rak';

  @override
  String get navFocus => 'Fokus';

  @override
  String get navFriends => 'Teman';

  @override
  String get navProfile => 'Profil';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get helpTooltip => 'Bantuan';

  @override
  String get accountTooltip => 'Akun';

  @override
  String get helpTitle => 'Bantuan';

  @override
  String get accountGuest => 'Tamu';

  @override
  String get accountGuestInfo =>
      'Tamu: datamu hanya tersimpan di akun perangkat ini. Buat akun agar tetap aman.';

  @override
  String get close => 'Tutup';

  @override
  String get settingsAppearance => 'Tampilan';

  @override
  String get settingsThemeMode => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get settingsColorTheme => 'Warna aplikasi';

  @override
  String get colorBrown => 'Cokelat';

  @override
  String get colorWine => 'Merah anggur';

  @override
  String get colorPetrol => 'Biru petrol';

  @override
  String get colorRust => 'Karat';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get backTooltip => 'Kembali';

  @override
  String get loginModeSignIn => 'Masuk';

  @override
  String get loginModeCreate => 'Buat akun';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Kata sandi';

  @override
  String get loginConfirmPassword => 'Konfirmasi kata sandi';

  @override
  String get loginShowPassword => 'Tampilkan kata sandi';

  @override
  String get loginHidePassword => 'Sembunyikan kata sandi';

  @override
  String get loginForgotPassword => 'Lupa kata sandi?';

  @override
  String get loginGoogle => 'Lanjutkan dengan Google';

  @override
  String get loginGuest => 'Lanjutkan tanpa akun';

  @override
  String get loginOr => 'atau';

  @override
  String loginMadeBy(String members) {
    return 'Dibuat oleh: $members';
  }

  @override
  String get loginBackToApp => 'Kembali ke aplikasi';

  @override
  String get loginUpgradeHint =>
      'Buat akun agar bukumu aman. Semua yang kamu tambahkan sebagai tamu ikut bersamamu.';

  @override
  String get loginDemoMode =>
      'Mode demo: Firebase belum terhubung, jadi akun hanya bertahan sampai halaman dimuat ulang.';

  @override
  String get loginSignInInstead => 'Masuk saja';

  @override
  String get validationEmail =>
      'Masukkan email yang valid, misalnya nama@contoh.com.';

  @override
  String get validationPasswordEmpty => 'Masukkan kata sandimu.';

  @override
  String get validationPasswordShort => 'Gunakan minimal 6 karakter.';

  @override
  String get validationPasswordMismatch => 'Kata sandi tidak cocok.';

  @override
  String get errInvalidEmail => 'Email itu sepertinya salah. Periksa ejaannya.';

  @override
  String get errWrongCredentials => 'Email atau kata sandi salah.';

  @override
  String get errEmailInUse => 'Sudah ada akun dengan email ini.';

  @override
  String get errWeakPassword =>
      'Pilih kata sandi yang lebih kuat (minimal 6 karakter).';

  @override
  String get errNetwork => 'Tidak ada internet. Periksa koneksi dan coba lagi.';

  @override
  String get errTooManyRequests =>
      'Terlalu banyak percobaan. Tunggu sebentar lalu coba lagi.';

  @override
  String get errUserDisabled => 'Akun ini telah dinonaktifkan.';

  @override
  String get errPopupBlocked =>
      'Browser memblokir jendela Google. Izinkan pop-up dan coba lagi.';

  @override
  String get errProviderDisabled => 'Cara masuk ini sedang tidak tersedia.';

  @override
  String get errUnknown => 'Ada yang salah. Silakan coba lagi.';

  @override
  String get resetTitle => 'Atur ulang kata sandi';

  @override
  String get resetBody =>
      'Kami akan mengirim tautan ke emailmu untuk memilih kata sandi baru.';

  @override
  String get resetSend => 'Kirim tautan';

  @override
  String resetSent(String email) {
    return 'Cek kotak masukmu: kami mengirim tautan ke $email.';
  }

  @override
  String get cancel => 'Batal';

  @override
  String get welcomeSignedIn => 'Selamat datang! Kamu sudah masuk.';

  @override
  String get guestLinkedMessage => 'Akun dibuat. Buku tamumu aman di dalamnya.';

  @override
  String get guestNotMergedMessage =>
      'Kamu masuk ke akun yang sudah ada. Buku yang ditambahkan sebagai tamu tidak dipindahkan.';

  @override
  String get usernameTitle => 'Pilih @nama pengguna';

  @override
  String get usernameBody =>
      'Dengan ini temanmu akan menemukanmu. Gunakan 3–20 huruf kecil, angka, atau _.';

  @override
  String get usernameLabel => 'Nama pengguna';

  @override
  String get usernameChecking => 'Memeriksa…';

  @override
  String get usernameAvailable => 'Tersedia!';

  @override
  String get usernameTaken => 'Sudah dipakai. Coba yang lain.';

  @override
  String get usernameInvalid => 'Gunakan 3–20 huruf kecil, angka, atau _.';

  @override
  String get usernameCheckFailed => 'Belum bisa memeriksa. Coba lagi.';

  @override
  String get usernameContinue => 'Lanjut';

  @override
  String get accountSignInOrCreate => 'Buat akun / Masuk';

  @override
  String get accountLogOut => 'Keluar';

  @override
  String get logoutGuestTitle => 'Keluar dari akun tamu?';

  @override
  String get logoutGuestBody =>
      'Buku tamu tidak bisa dipulihkan setelah keluar. Buat akun dulu untuk menyimpannya.';

  @override
  String get logoutGuestConfirm => 'Keluar dan hapus data';

  @override
  String get languagePickerTitle => 'Pilih bahasamu';

  @override
  String get languageSearch => 'Cari bahasa';

  @override
  String get languageNoResults => 'Bahasa tidak ditemukan.';

  @override
  String get languageButtonTooltip => 'Ganti bahasa';

  @override
  String get loadingLabel => 'Memuat…';

  @override
  String get retry => 'Coba lagi';

  @override
  String get loadError =>
      'Belum bisa memuat ini. Periksa koneksi dan coba lagi.';

  @override
  String get shelfWant => 'Ingin dibaca';

  @override
  String get shelfReading => 'Sedang dibaca';

  @override
  String get shelfRead => 'Sudah dibaca';

  @override
  String get unknownAuthor => 'Penulis tidak diketahui';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title oleh $author, $status, $percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buku',
      zero: 'Belum ada buku',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Lihat semua';

  @override
  String get emptyReading =>
      'Rakmu kosong — tambahkan buku yang sedang kamu baca.';

  @override
  String get emptyWant =>
      'Belum ada buku untuk nanti. Tambahkan yang ingin kamu baca.';

  @override
  String get emptyRead =>
      'Buku yang selesai akan beristirahat di sini. Kamu pasti bisa!';

  @override
  String get emptyShelfGeneric => 'Rak ini masih kosong.';

  @override
  String get addBook => 'Tambah buku';

  @override
  String get favorite => 'Tambah ke favorit';

  @override
  String get unfavorite => 'Hapus dari favorit';

  @override
  String get ratingLabel => 'Nilaimu';

  @override
  String get notRated => 'Belum dinilai';

  @override
  String ratingValue(String value) {
    return '$value dari 5 bintang';
  }

  @override
  String get searchHint => 'Judul, penulis, atau ISBN';

  @override
  String get clearSearch => 'Hapus pencarian';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'Semua';

  @override
  String get addManually => 'Tidak ketemu? Tambah manual';

  @override
  String get searchIntro =>
      'Ketik judul, penulis, atau ISBN untuk menemukan bukumu.';

  @override
  String get searchError =>
      'Belum bisa mencari. Periksa koneksi dan coba lagi.';

  @override
  String searchNoResults(String query) {
    return 'Tidak ada buku untuk \"$query\".';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count halaman',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '\"$title\" ada di rak $shelf.';
  }

  @override
  String get undo => 'Urungkan';

  @override
  String get saveError => 'Belum bisa menyimpan. Silakan coba lagi.';

  @override
  String get addToShelfTitle => 'Tambah ke rak';

  @override
  String get addOptional => 'Opsional: beri nilai atau tandai favorit';

  @override
  String get addManuallyTitle => 'Tambah buku secara manual';

  @override
  String get fieldTitle => 'Judul';

  @override
  String get validationTitle => 'Masukkan judul.';

  @override
  String get fieldAuthorOptional => 'Penulis (opsional)';

  @override
  String get fieldPagesOptional => 'Jumlah halaman (opsional)';

  @override
  String get next => 'Berikutnya';

  @override
  String get save => 'Simpan';

  @override
  String get bookDetailsTitle => 'Buku';

  @override
  String get bookNotFound => 'Buku ini tidak ditemukan. Mungkin sudah dihapus.';

  @override
  String get backToShelves => 'Kembali ke rakku';

  @override
  String movedToShelf(String shelf) {
    return 'Dipindahkan ke $shelf.';
  }

  @override
  String get removedFavorite => 'Dihapus dari favorit.';

  @override
  String deletedBook(String title) {
    return '\"$title\" dihapus.';
  }

  @override
  String get shelfLabel => 'Rak';

  @override
  String get removeRating => 'Hapus nilai';

  @override
  String get deleteBook => 'Hapus buku ini';

  @override
  String get progressLabel => 'Kemajuan';

  @override
  String pageOnly(int page) {
    return 'Halaman $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'Halaman $page dari $total';
  }

  @override
  String get editPage => 'Ubah';

  @override
  String get startFocus => 'Mulai sesi fokus';

  @override
  String get sessionsTitle => 'Sesi membaca';

  @override
  String get sessionsEmpty => 'Belum ada sesi fokus untuk buku ini.';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnt',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count halaman dibaca',
      zero: 'belum ada halaman',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'Kamu di halaman berapa?';

  @override
  String get pageNumber => 'Halaman';

  @override
  String get validationPage => 'Masukkan nomor halaman.';

  @override
  String validationPageMax(int max) {
    return 'Buku ini punya $max halaman.';
  }

  @override
  String get helpAdding => 'Menambah buku';

  @override
  String get focusTimerTab => 'Pengatur waktu';

  @override
  String get focusGardenTab => 'Kebunku';

  @override
  String get focusWhatReading => 'Kamu sedang membaca apa?';

  @override
  String get focusNoReading =>
      'Rak Sedang dibaca masih kosong. Pilih buku yang ingin kamu baca dan kami pindahkan ke sana.';

  @override
  String get focusNoBooks =>
      'Tambahkan buku dulu, lalu kembali untuk menumbuhkan tanaman sambil membaca.';

  @override
  String get focusStartReading => 'Mulai membaca';

  @override
  String get focusStartPage => 'Halaman awal';

  @override
  String get focusChoosePlant => 'Pilih tanamanmu';

  @override
  String get plantFlower => 'Bunga';

  @override
  String get plantBush => 'Semak';

  @override
  String get plantTree => 'Pohon';

  @override
  String get focusStart => 'Mulai';

  @override
  String get focusPause => 'Jeda';

  @override
  String get focusResume => 'Lanjutkan';

  @override
  String get focusFinish => 'Selesai';

  @override
  String get focusPaused => 'Dijeda';

  @override
  String get focusFullyGrown =>
      'Sudah tumbuh penuh! Lanjutkan membaca sesukamu.';

  @override
  String get focusFinishTitle => 'Kamu berhenti di halaman berapa?';

  @override
  String get focusPlanted => 'Ditanam di kebunmu!';

  @override
  String get focusMarkReadTitle => 'Kamu sampai di halaman terakhir!';

  @override
  String get focusMarkRead => 'Tandai sudah dibaca';

  @override
  String get focusNotNow => 'Nanti saja';

  @override
  String get focusRunningPill => 'Fokus berjalan';

  @override
  String get focusRunningTooltip => 'Kembali ke pengatur waktu fokus';

  @override
  String get gardenEmpty =>
      'Kebunmu menunggu. Selesaikan sesi fokus untuk menanam tunas pertamamu.';

  @override
  String get gardenThisWeek => 'Minggu ini';

  @override
  String get gardenGrown => 'Tumbuh penuh';

  @override
  String get plantComplete => 'Tumbuh penuh';

  @override
  String get plantPartial => 'Masih tumbuh: tunas kecil yang patut dibanggakan';

  @override
  String plantGrowTime(int minutes) {
    return '$minutes mnt untuk tumbuh';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menit lagi sampai tumbuh penuh',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'Masukkan halaman $min atau sesudahnya.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return 'Pindahkan “$title” ke rak Sudah dibaca?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, tumbuh $percent%';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'Waktu membaca $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant dari $date, $book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tanaman',
      zero: 'Belum ada tanaman',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'Dibaca tahun ini';

  @override
  String get profileTotalRead => 'Buku dibaca';

  @override
  String get profileHoursFocused => 'Jam fokus';

  @override
  String get profileFavorites => 'Buku favorit';

  @override
  String get profileEdit => 'Ubah';

  @override
  String get profileAddFavorite => 'Tambah buku favorit';

  @override
  String get profileEmptySlot => 'Tempat kosong';

  @override
  String get profileRecentlyRead => 'Baru dibaca';

  @override
  String get profileNoRecent => 'Belum ada buku yang selesai.';

  @override
  String get profileNoFavoritesOther => 'Belum memilih favorit.';

  @override
  String get profileGuestCard =>
      'Buat akun untuk punya profil publik, mengikuti teman, dan memamerkan buku favoritmu. Bukumu ikut bersamamu.';

  @override
  String get createAccountButton => 'Buat akun';

  @override
  String get favoritesEditorTitle => '4 buku favoritmu';

  @override
  String get favoritesEditorHint =>
      'Seret atau pakai panah untuk mengubah urutan.';

  @override
  String get favoritesPickTitle => 'Pilih favorit';

  @override
  String get favoritesSearchHint => 'Cari di bukumu';

  @override
  String get favoritesNoBooks =>
      'Tambahkan buku ke rakmu dulu, lalu pilih favoritmu di sini.';

  @override
  String get favoritesNoMatch => 'Tidak ada buku yang cocok.';

  @override
  String get favoritesAdd => 'Tambah buku';

  @override
  String get favoritesSaved => 'Favorit disimpan';

  @override
  String get moveUp => 'Naikkan';

  @override
  String get moveDown => 'Turunkan';

  @override
  String get removeFavorite => 'Hapus dari favorit';

  @override
  String get follow => 'Ikuti';

  @override
  String get followingButton => 'Mengikuti';

  @override
  String get friendsSearchHint => 'Cari teman lewat @nama pengguna atau nama';

  @override
  String get friendsNoResults =>
      'Tidak ada yang ditemukan. Periksa @nama pengguna dan coba lagi.';

  @override
  String get friendsFollowingEmpty => 'Kamu belum mengikuti siapa pun.';

  @override
  String get friendsFeedTitle => 'Yang dibaca temanmu';

  @override
  String get friendsFeedEmpty =>
      'Ikuti teman untuk melihat apa yang mereka baca.';

  @override
  String get friendsFeedQuiet =>
      'Temanmu belum membagikan apa pun. Kembali lagi nanti!';

  @override
  String get friendsFind => 'Cari teman';

  @override
  String get friendsGuestTitle => 'Fitur Teman perlu akun';

  @override
  String get friendsGuestBody =>
      'Untuk mengikuti teman dan berbagi bacaan, kamu perlu profil publik. Buat akun dan buku tamumu ikut bersamamu.';

  @override
  String get friendsYou => 'Kamu';

  @override
  String get timeJustNow => 'baru saja';

  @override
  String get timeYesterday => 'kemarin';

  @override
  String profileNotFound(String username) {
    return '@$username tidak ditemukan.';
  }

  @override
  String followedMessage(String name) {
    return 'Kamu mengikuti $name.';
  }

  @override
  String unfollowedMessage(String name) {
    return 'Kamu berhenti mengikuti $name.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'Mengikuti ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name mulai membaca $title';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name selesai membaca $title';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name memfavoritkan $title';
  }

  @override
  String activityRated(String name, String title) {
    return '$name menilai $title';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name membaca $title selama $minutes mnt';
  }

  @override
  String timeMinutesAgo(int count) {
    return '$count mnt lalu';
  }

  @override
  String timeHoursAgo(int count) {
    return '$count jam lalu';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari lalu',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'Favorit $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours jam';
  }

  @override
  String get shelfOrderSaved => 'Urutan baru disimpan.';

  @override
  String get moveLeft => 'Geser ke kiri';

  @override
  String get moveRight => 'Geser ke kanan';

  @override
  String get reorderHint =>
      'Tekan lama sebuah buku lalu seret untuk memindahkannya, atau pakai panah.';

  @override
  String get addConfirm => 'Tambah';

  @override
  String friendsFollowersCount(int count) {
    return 'Pengikut ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'Belum ada yang mengikutimu. Bagikan @nama penggunamu ke teman!';

  @override
  String get newFollowersTitle => 'Pengikut baru';

  @override
  String get followBack => 'Ikuti balik';

  @override
  String get newFollowersSeen => 'Oke';

  @override
  String followedYouWhen(String when) {
    return 'Mulai mengikutimu · $when';
  }

  @override
  String get settingsFont => 'Huruf';

  @override
  String get fontDefault => 'Bawaan';

  @override
  String get settingsTextSize => 'Ukuran teks';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample =>
      'Cerita terbaik tumbuh halaman demi halaman.';

  @override
  String get settingsTextSmaller => 'Teks lebih kecil';

  @override
  String get settingsTextLarger => 'Teks lebih besar';

  @override
  String get settingsResetAppearance => 'Kembalikan tampilan bawaan';

  @override
  String get settingsResetDone => 'Tampilan kembali ke bawaan.';

  @override
  String get settingsDefaultPlant => 'Tanaman bawaan';

  @override
  String get settingsDefaultPlantHint =>
      'Sudah terpilih saat kamu membuka pengatur waktu.';

  @override
  String get settingsFinishAlert => 'Suara dan getaran';

  @override
  String get settingsFinishAlertHint =>
      'Bunyi lembut saat tanamanmu tumbuh penuh.';

  @override
  String get settingsHelpAbout => 'Bantuan & tentang';

  @override
  String get settingsReplayTutorial => 'Putar ulang tutorial';

  @override
  String get settingsHelpHint => 'Jawaban singkat untuk pertanyaan umum';

  @override
  String settingsAbout(String appName) {
    return 'Tentang $appName';
  }

  @override
  String aboutVersion(String version) {
    return 'Versi $version';
  }

  @override
  String get aboutDescription =>
      'Pencatat bacaan yang nyaman: rak untuk bukumu, kebun yang tumbuh saat kamu membaca, dan teman untuk berbagi.';

  @override
  String get aboutCourse =>
      'Dibuat untuk mata kuliah Pengembangan Aplikasi Seluler.';

  @override
  String get aboutMembers => 'Anggota kelompok';

  @override
  String get helpIntro =>
      'Jawaban singkat untuk pertanyaan umum. Ketuk topik untuk membukanya.';

  @override
  String get helpFocusGarden => 'Fokus & kebun';

  @override
  String get helpStillStuck => 'Ingin melihat tur sambutan lagi?';

  @override
  String get helpShelvesQ1 => 'Apa itu tiga rak?';

  @override
  String get helpShelvesA1 =>
      'Sedang dibaca adalah yang kamu baca sekarang, Ingin dibaca adalah daftar keinginanmu, dan Sudah dibaca adalah semua yang sudah selesai.';

  @override
  String get helpShelvesQ2 => 'Bagaimana memindahkan buku ke rak lain?';

  @override
  String get helpShelvesA2 =>
      'Ketuk buku, lalu pilih Ingin dibaca, Sedang dibaca, atau Sudah dibaca di atas. Kamu bisa langsung mengurungkannya.';

  @override
  String get helpShelvesQ3 => 'Bisakah aku mengubah urutan buku?';

  @override
  String get helpShelvesA3 =>
      'Bisa. Tekan lama sebuah buku lalu seret (atau seret saja dengan mouse). Panah di \"Lihat semua\" juga bisa.';

  @override
  String get helpAddingQ1 => 'Bagaimana menambah buku?';

  @override
  String get helpAddingA1 =>
      'Ketuk \"Tambah buku\", ketik judul, penulis, atau ISBN, ketuk hasilnya, pilih rak, lalu ketuk Tambah.';

  @override
  String get helpAddingQ2 => 'Bukuku tidak muncul di pencarian.';

  @override
  String get helpAddingA2 =>
      'Ketuk \"Tidak ketemu? Tambah manual\" dan ketik judulnya. Penulis dan halaman opsional.';

  @override
  String get helpAddingQ3 => 'Bagaimana menilai atau memfavoritkan buku?';

  @override
  String get helpAddingA3 =>
      'Buka bukunya lalu ketuk bintang (setengah kiri untuk setengah bintang) atau hati.';

  @override
  String get helpFocusQ1 => 'Bagaimana cara kerja pengatur waktu fokus?';

  @override
  String get helpFocusA1 =>
      'Pilih buku dari Sedang dibaca, halaman awal, dan tanaman, lalu ketuk Mulai. Tanaman tumbuh saat kamu membaca.';

  @override
  String get helpFocusQ2 => 'Bagaimana kalau aku berhenti lebih awal?';

  @override
  String get helpFocusA2 =>
      'Tidak apa-apa. Tanamanmu masuk kebun dengan ukuran yang dicapai, dan halamanmu disimpan.';

  @override
  String get helpFocusQ3 => 'Apakah waktu tetap berjalan kalau aku pergi?';

  @override
  String get helpFocusA3 =>
      'Ya, meski halaman ditutup. Tombol \"Fokus berjalan\" di atas membawamu kembali.';

  @override
  String get helpProfileQ1 => 'Bagaimana memilih 4 buku favorit?';

  @override
  String get helpProfileA1 =>
      'Di profilmu, ketuk tempat kosong atau Ubah, pilih buku, lalu seret untuk mengurutkan.';

  @override
  String get helpProfileQ2 => 'Apa itu \"Baru dibaca\"?';

  @override
  String get helpProfileA2 =>
      '4 buku terakhir yang kamu pindahkan ke Sudah dibaca, dengan bintangmu.';

  @override
  String get helpFriendsQ1 => 'Bagaimana mencari teman?';

  @override
  String get helpFriendsA1 =>
      'Ketik @nama penggunanya (atau huruf awalnya) di \"Cari teman\" lalu ketuk Ikuti.';

  @override
  String get helpFriendsQ2 => 'Apa yang muncul di linimasa?';

  @override
  String get helpFriendsA2 =>
      'Saat orang yang kamu ikuti mulai atau selesai membaca buku, menilai atau memfavoritkannya, atau membaca 5 menit atau lebih.';

  @override
  String get helpFriendsQ3 => 'Kenapa tamu tidak bisa memakai Teman?';

  @override
  String get helpFriendsA3 =>
      'Teman perlu profil asli untuk menemukanmu. Buat akun dan bukumu ikut bersamamu.';

  @override
  String get helpSettingsQ1 => 'Bisakah teks diperbesar?';

  @override
  String get helpSettingsA1 =>
      'Bisa. Di Pengaturan, geser penggeser Ukuran teks. Kalimat contoh langsung menunjukkan ukuran baru.';

  @override
  String get helpSettingsQ2 => 'Bagaimana mengganti bahasa?';

  @override
  String get helpSettingsA2 =>
      'Ketuk bendera di Pengaturan atau di halaman masuk, lalu pilih bahasamu.';

  @override
  String get helpAccountQ1 => 'Apa yang terjadi pada bukuku sebagai tamu?';

  @override
  String get helpAccountA1 =>
      'Disimpan online, tetapi hanya di akun tamu browser ini. Buat akun agar tetap aman.';

  @override
  String get helpAccountQ2 => 'Bagaimana cara keluar?';

  @override
  String get helpAccountA2 => 'Ketuk avatarmu di kanan atas, lalu Keluar.';

  @override
  String get onboardingSkip => 'Lewati';

  @override
  String get onboardingStart => 'Mulai';

  @override
  String onboardingStep(int current, int total) {
    return 'Langkah $current dari $total';
  }

  @override
  String get onboarding1Title => 'Bukumu, di rak';

  @override
  String get onboarding1Body =>
      'Tambah buku dengan beberapa ketukan dan lihat di rak Sedang dibaca, Ingin dibaca, atau Sudah dibaca.';

  @override
  String get onboarding2Title => 'Tumbuhkan tanaman sambil membaca';

  @override
  String get onboarding2Body =>
      'Mulai pengatur waktu fokus, pilih bunga, semak, atau pohon, dan lihat tumbuh. Setiap tanaman masuk ke kebunmu.';

  @override
  String get onboarding3Title => 'Ikuti temanmu';

  @override
  String get onboarding3Body =>
      'Lihat apa yang teman mulai, selesaikan, dan sukai, lalu bagikan bacaanmu sendiri.';

  @override
  String tourProgress(int current, int total) {
    return '$current dari $total';
  }

  @override
  String get tourBack => 'Kembali';

  @override
  String get tourDone => 'Selesai';

  @override
  String get tourAddTitle => 'Tambah buku';

  @override
  String get tourAddBody =>
      'Mulai di sini: cari berdasarkan judul, penulis, atau ISBN lalu taruh buku di rak.';

  @override
  String get tourShelvesTitle => 'Rak kamu';

  @override
  String get tourShelvesBody =>
      'Sedang dibaca, Ingin dibaca, dan Sudah dibaca. Ketuk buku untuk membuka, menilai, atau memindahkannya.';

  @override
  String get tourHelpTitle => 'Bantuan di setiap layar';

  @override
  String get tourHelpBody =>
      'Bingung? Tombol ? menjelaskan layar yang sedang kamu buka.';

  @override
  String get tourAccountTitle => 'Akun kamu';

  @override
  String get tourAccountBody =>
      'Ketuk fotomu untuk melihat akun, membuat akun, atau keluar.';

  @override
  String get tourFocusTitle => 'Baca dan tanam';

  @override
  String get tourFocusBody =>
      'Pilih buku dan tanaman, lalu ketuk Mulai. Tanaman tumbuh selama kamu membaca.';

  @override
  String get tourGardenTitle => 'Kebunmu';

  @override
  String get tourGardenBody =>
      'Setiap sesi membaca meninggalkan tanaman di sini, beserta menit bacamu minggu ini.';

  @override
  String get tourFriendsTitle => 'Teman';

  @override
  String get tourFriendsBody =>
      'Cari teman lewat @username, ikuti mereka, dan lihat apa yang mereka baca.';

  @override
  String get tourFriendsGuestBody =>
      'Fitur teman butuh akun. Buat akun di sini, bukumu ikut pindah.';

  @override
  String get tourProfileTitle => 'Profilmu';

  @override
  String get tourProfileBody =>
      'Pilih 4 buku favoritmu dan lihat bacaan terakhirmu.';

  @override
  String get tourSettingsTitle => 'Sesuai seleramu';

  @override
  String get tourSettingsBody => 'Ubah tema, warna, font, dan ukuran teks.';

  @override
  String get tourReplayTitle => 'Lihat lagi';

  @override
  String get tourReplayBody =>
      'Kamu bisa memutar ulang tur ini kapan saja dari sini. Selamat membaca!';
}
