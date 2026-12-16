// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'MÜHÜR';

  @override
  String get catBanks => 'Bank';

  @override
  String get catWebsites => 'Situs web';

  @override
  String get catEmails => 'Email';

  @override
  String get catSocial => 'Media sosial';

  @override
  String get catBusiness => 'Kerja';

  @override
  String get catOther => 'Lainnya';

  @override
  String get setupTitle => 'Buat kata sandi utama';

  @override
  String get setupInfo =>
      'Kata sandi ini tidak bisa dipulihkan. Jika Anda lupa, data Anda tidak akan pernah bisa dibuka.';

  @override
  String get masterPassword => 'Kata sandi utama';

  @override
  String get confirmPassword => 'Konfirmasi kata sandi';

  @override
  String get changeMasterPassword => 'Ubah kata sandi utama';

  @override
  String get currentPassword => 'Kata sandi saat ini';

  @override
  String get newPassword => 'Kata sandi baru';

  @override
  String get newPasswordSame =>
      'Kata sandi baru harus berbeda dari yang sekarang.';

  @override
  String get change => 'Ubah';

  @override
  String get masterPasswordChanged => 'Kata sandi utama diubah.';

  @override
  String get changePasswordFailed =>
      'Gagal mengubah kata sandi. Silakan coba lagi.';

  @override
  String get passwordTooShort => 'Gunakan minimal 8 karakter.';

  @override
  String get passwordNeedsMix => 'Gunakan huruf kecil, huruf besar, dan angka.';

  @override
  String get reqLength => 'Minimal 8 karakter';

  @override
  String get reqLower => 'Huruf kecil';

  @override
  String get reqUpper => 'Huruf besar';

  @override
  String get reqDigit => 'Angka';

  @override
  String get reqSpecial => 'Karakter khusus (!@#...) – opsional';

  @override
  String get reqOptional => 'opsional';

  @override
  String get passwordsDontMatch => 'Kata sandi tidak cocok.';

  @override
  String get createVault => 'Buat';

  @override
  String get unlock => 'Buka';

  @override
  String get wrongPassword => 'Kata sandi utama salah.';

  @override
  String lockedOut(int seconds) {
    return 'Terlalu banyak percobaan. Coba lagi dalam $seconds detik.';
  }

  @override
  String get enableBiometricsQ => 'Aktifkan buka kunci biometrik?';

  @override
  String get enable => 'Aktifkan';

  @override
  String get notNow => 'Nanti saja';

  @override
  String get biometricReason => 'Buka kunci MÜHÜR';

  @override
  String get lockNow => 'Kunci';

  @override
  String get all => 'Semua';

  @override
  String get noEntries => 'Belum ada entri';

  @override
  String get searchHint => 'Cari judul, domain, tag';

  @override
  String get addEntry => 'Tambah entri';

  @override
  String get editEntry => 'Edit entri';

  @override
  String get title => 'Judul';

  @override
  String get category => 'Kategori';

  @override
  String get domain => 'Domain (mis. example.com)';

  @override
  String get tags => 'Tag';

  @override
  String get fields => 'Kolom';

  @override
  String get addField => 'Tambah kolom';

  @override
  String get typeText => 'Teks';

  @override
  String get sensitive => 'Sembunyikan nilai';

  @override
  String get save => 'Simpan';

  @override
  String get delete => 'Hapus';

  @override
  String get moveToTrash => 'Ke sampah';

  @override
  String get trash => 'Sampah';

  @override
  String get trashKeepFor => 'Simpan di sampah selama';

  @override
  String get trashHint =>
      'Entri yang dihapus tetap terenkripsi di sampah dan bisa dipulihkan. Setelah jumlah hari ini, entri dihapus permanen saat brankas dibuka berikutnya. Memperpendek periode juga menghapus entri lama dari sampah. Mengosongkan sampah tidak bisa dibatalkan.';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return '$_temp0';
  }

  @override
  String get openTrash => 'Sampah';

  @override
  String get trashEmpty => 'Sampah kosong.';

  @override
  String get restore => 'Pulihkan';

  @override
  String get deleteForever => 'Hapus permanen';

  @override
  String get deleteForeverConfirm =>
      'Hapus entri ini secara permanen? Tindakan ini tidak bisa dibatalkan.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sisa $count hari',
    );
    return '$_temp0';
  }

  @override
  String get emptyTrashNow => 'Kosongkan';

  @override
  String emptyTrashConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entri',
    );
    return 'Hapus permanen $_temp0 dari sampah? Tindakan ini tidak bisa dibatalkan.';
  }

  @override
  String get cancel => 'Batal';

  @override
  String get deleteConfirm =>
      'Pindahkan entri ini ke sampah? Anda bisa memulihkannya sampai sampah dikosongkan.';

  @override
  String get titleRequired => 'Judul wajib diisi.';

  @override
  String get fieldUsername => 'Nama pengguna';

  @override
  String get fieldPassword => 'Kata sandi';

  @override
  String get fieldIban => 'IBAN';

  @override
  String get fieldNote => 'Catatan';

  @override
  String get copy => 'Salin';

  @override
  String get settings => 'Pengaturan';

  @override
  String get settingsSecurity => 'Keamanan';

  @override
  String get settingsBackup => 'Cadangan';

  @override
  String get settingsGeneral => 'Umum';

  @override
  String get settingsAbout => 'Tentang';

  @override
  String get autoLock => 'Kunci otomatis';

  @override
  String get immediately => 'Langsung';

  @override
  String get copyTimer => 'Waktu salin';

  @override
  String get copyTimerHint =>
      'Data yang disalin dihapus dari papan klip setelah waktu ini, dan brankas tetap terbuka sampai saat itu.';

  @override
  String secondsShort(int seconds) {
    return '$seconds dtk';
  }

  @override
  String get biometricUnlock => 'Biometrik';

  @override
  String get generator => 'Generator';

  @override
  String get generate => 'Buat';

  @override
  String get length => 'Panjang';

  @override
  String get lowercase => 'Huruf kecil (a-z)';

  @override
  String get uppercase => 'Huruf besar (A-Z)';

  @override
  String get digits => 'Angka (0-9)';

  @override
  String get symbols => 'Simbol (!@#...)';

  @override
  String get avoidAmbiguous => 'Tanpa karakter mirip (O/0, l/1)';

  @override
  String get regenerate => 'Baru';

  @override
  String get usePassword => 'Pakai';

  @override
  String get strengthWeak => 'Lemah';

  @override
  String get strengthFair => 'Cukup';

  @override
  String get strengthGood => 'Baik';

  @override
  String get strengthStrong => 'Kuat';

  @override
  String get scan => 'Pindai';

  @override
  String get scanHint =>
      'Tahan kamera tetap diam di atas teks. Dalam mode IBAN, teks terdeteksi otomatis.';

  @override
  String get scanning => 'Memindai...';

  @override
  String get ibanCorrected =>
      'Mungkin dikoreksi setelah kesalahan OCR. Periksa dengan teliti.';

  @override
  String get cameraError => 'Kamera tidak tersedia. Periksa izin kamera.';

  @override
  String get editBeforeUse => 'Periksa dan edit';

  @override
  String get useValue => 'Pakai';

  @override
  String get scanIsThis => 'Apakah ini?';

  @override
  String get scanNo => 'Tidak';

  @override
  String get scanYes => 'Ya';

  @override
  String get brandName => 'MÜHÜR';

  @override
  String get brandSubtitle => 'Pengelola Kata Sandi';

  @override
  String get tagline =>
      'SEGEL data digital Anda.\nTanpa server. Hanya Anda dan data Anda.\nMÜHÜR: kunci teraman untuk memori digital Anda.';

  @override
  String get login => 'MASUK';

  @override
  String get infoTitle => 'Tentang MÜHÜR';

  @override
  String get infoBody =>
      'MÜHÜR menyimpan kata sandi Anda secara terenkripsi hanya di perangkat ini. Tidak ada akun dan tidak ada server.\n\nKata sandi utama Anda tidak bisa dipulihkan. Jika lupa, data Anda tidak bisa dibuka, jadi simpan cadangan terenkripsi.';

  @override
  String get understandNoRecovery =>
      'Saya mengerti bahwa kata sandi utama yang terlupa tidak bisa dipulihkan.';

  @override
  String get close => 'Tutup';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSystem => 'Bawaan sistem';

  @override
  String get sectionLanguage => 'BAHASA';

  @override
  String get sectionExperience => 'PENGALAMAN';

  @override
  String get sectionAppearance => 'TAMPILAN';

  @override
  String get panelDarkness => 'Kegelapan panel';

  @override
  String get panelDarknessDesc =>
      'Membuat panel dan kartu lebih atau kurang transparan';

  @override
  String get backgroundTitle => 'Latar belakang';

  @override
  String get backgroundDim => 'Peredupan';

  @override
  String get backgroundDimDesc =>
      'Membuat gambar latar lebih gelap atau lebih terang';

  @override
  String get bgBronze => 'Perunggu';

  @override
  String get bgEmber => 'Bara';

  @override
  String get bgSapphire => 'Safir';

  @override
  String get bgObsidian => 'Obsidian';

  @override
  String get bgLumen => 'Lumen';

  @override
  String get smartGuide => 'Tips pintar';

  @override
  String get smartGuideDesc =>
      'Menampilkan tips singkat saat pertama kali memakai fitur';

  @override
  String get haptics => 'Getaran';

  @override
  String get hapticsDesc =>
      'Getaran singkat saat membuka dengan sidik jari dan saat menyalin';

  @override
  String get reduceAnimations => 'Tanpa animasi';

  @override
  String get reduceAnimationsDesc =>
      'Mematikan semua animasi di aplikasi: goyangan dan cahaya ikon bantuan, menu bantuan, transisi halaman, dialog, dan garis pemindai. Berguna untuk perangkat yang lebih lambat dan orang yang sensitif terhadap gerakan.';

  @override
  String get resetTips => 'Atur ulang tips';

  @override
  String get resetTipsDesc => 'Tampilkan lagi animasi bantuan dan semua tips';

  @override
  String get tipsResetDone => 'Tips akan ditampilkan lagi';

  @override
  String get tipLongPress =>
      'Tips: tekan lama sebuah entri untuk memilihnya, lalu hapus beberapa sekaligus.';

  @override
  String get statTotal => 'Total';

  @override
  String get statReused => 'Duplikat';

  @override
  String get planFree => 'GRATIS';

  @override
  String get screenshotAllow => 'Izinkan tangkapan layar';

  @override
  String get screenshotAllowHint =>
      'Perlindungan layar dimatikan selama waktu yang diatur di bawah, lalu aktif kembali secara otomatis.';

  @override
  String get backupSection => 'CADANGAN TERENKRIPSI';

  @override
  String get backupExport => 'Buat cadangan';

  @override
  String get backupExportDesc =>
      'Menyimpan semua entri, termasuk sampah, ke file yang dilindungi kata sandi cadangan. Simpan file di tempat yang aman.';

  @override
  String get backupImport => 'Pulihkan';

  @override
  String get backupImportDesc =>
      'Menambahkan entri dari file cadangan. Entri yang ada tidak pernah ditimpa atau dihapus.';

  @override
  String get backupPasswordTitle => 'Kata sandi cadangan';

  @override
  String get backupPasswordInfo =>
      'Kata sandi ini melindungi file cadangan. Boleh berbeda dari kata sandi utama Anda. Jika lupa, cadangan tidak bisa dibuka.';

  @override
  String get backupEnterPassword => 'Masukkan kata sandi cadangan';

  @override
  String get backupContinue => 'Lanjut';

  @override
  String get backupSaved => 'Cadangan disimpan';

  @override
  String get backupFailed => 'Gagal membuat cadangan';

  @override
  String backupRestored(int added, int skipped) {
    return '$added ditambahkan, $skipped sudah ada';
  }

  @override
  String get backupWrongPassword => 'Kata sandi cadangan salah';

  @override
  String get backupInvalidFile => 'Ini bukan file cadangan MÜHÜR yang valid';

  @override
  String get backupReminderTitle => 'Pengingat cadangan';

  @override
  String get backupReminderDesc =>
      'Mengingatkan di layar utama saat cadangan terakhir lebih lama dari ini. Atur ke 0 untuk mematikan.';

  @override
  String get backupReminderOff => 'Mati';

  @override
  String get backupReminderNever =>
      'Anda belum membuat cadangan. Buat sekarang agar kata sandi Anda tidak hilang.';

  @override
  String backupReminderAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Cadangan terakhir Anda $days hari yang lalu.',
    );
    return '$_temp0';
  }

  @override
  String get backupReminderNow => 'Cadangkan';

  @override
  String get backupReminderLater => 'Nanti';

  @override
  String get statusScreenOn =>
      'Perlindungan layar aktif: tangkapan dan rekaman layar diblokir';

  @override
  String get statusScreenOff =>
      'Perlindungan layar sementara mati: tangkapan layar diizinkan';

  @override
  String get statusBackupNever =>
      'Belum ada cadangan. Buat di Pengaturan > Cadangan';

  @override
  String statusBackupOk(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Cadangan terakhir: $days hari lalu',
      one: 'Cadangan terakhir: kemarin',
      zero: 'Dicadangkan hari ini',
    );
    return '$_temp0';
  }

  @override
  String statusBackupOverdue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Cadangan terlambat: terakhir $days hari lalu',
    );
    return '$_temp0';
  }

  @override
  String statusTrash(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item di sampah',
      zero: 'Sampah kosong',
    );
    return '$_temp0';
  }

  @override
  String get statusBiometricOn => 'Buka kunci biometrik aktif';

  @override
  String get statusBiometricOff =>
      'Buka kunci biometrik mati (ketuk untuk mengatur)';

  @override
  String get helpStatusScreen =>
      'Ikon perisai: perlindungan layar (hijau = aktif, pudar = mati)';

  @override
  String get helpStatusBackup =>
      'Ikon cadangan: status cadangan (hijau = cadangan baru, pudar = perlu dicadangkan)';

  @override
  String get helpStatusTrash =>
      'Ikon sampah: entri yang dihapus (angka = item menunggu, ketuk untuk membuka)';

  @override
  String get helpStatusBiometric =>
      'Ikon sidik jari: buka kunci biometrik (hijau = aktif, ketuk untuk mengubah)';

  @override
  String get helpTitle => 'Bantuan';

  @override
  String get helpMenuTitle => 'Cara pakai?';

  @override
  String get helpAdd => 'Tombol +: tambah entri baru';

  @override
  String get helpTap => 'Ketuk kartu: lihat detail';

  @override
  String get helpLongPress => 'Tekan lama: pilih dan hapus';

  @override
  String get helpSearch => 'Cari: temukan dengan cepat';

  @override
  String get helpCategories => 'Kategori: saring entri';

  @override
  String get helpLock => 'Ikon gembok: kunci brankas sekarang';

  @override
  String get helpSettings =>
      'Pengaturan: cadangan, kunci otomatis, dan lainnya';

  @override
  String get helpStats => 'Panel bawah: ringkasan brankas';

  @override
  String deleteSelectedConfirm(int count) {
    return 'Pindahkan $count entri terpilih ke sampah?';
  }

  @override
  String get fcBankName => 'Nama bank';

  @override
  String get fcInternetBankingPassword => 'Kata sandi internet banking';

  @override
  String get fcCardPin => 'PIN kartu';

  @override
  String get fcCardNumber => 'Nomor kartu';

  @override
  String get fcExpiryDate => 'Masa berlaku';

  @override
  String get fcCvv => 'CVV / CVC';

  @override
  String get fcCustomerServiceNo => 'No. layanan pelanggan';

  @override
  String get fcCustomerNoTc => 'No. nasabah / NIK';

  @override
  String get fcAccountType => 'Jenis rekening';

  @override
  String get fcPhoneBankingPassword => 'Kata sandi phone banking';

  @override
  String get fcSwiftBic => 'SWIFT / BIC';

  @override
  String get fcCardStatementDate => 'Tagihan / Jatuh tempo';

  @override
  String get fcAccountTitle => 'Nama pemilik rekening';

  @override
  String get fcEmailAddress => 'Alamat email';

  @override
  String get fcRecoveryEmail => 'Email pemulihan';

  @override
  String get fcRecoveryPhone => 'Telepon pemulihan';

  @override
  String get fc2faBackupCodes => '2FA / Kode cadangan';

  @override
  String get fcSecurityQA => 'Pertanyaan keamanan';

  @override
  String get fcPasswordChangeDate => 'Kata sandi diubah';

  @override
  String get fcPlatformTitle => 'Platform / Judul';

  @override
  String get fcUsernameProfileId => 'Nama pengguna / ID profil';

  @override
  String get fcRegisteredEmail => 'Email terdaftar';

  @override
  String get fcRegisteredPhone => 'Telepon terdaftar';

  @override
  String get fcProfileUrl => 'URL profil';

  @override
  String get fcAccountTypeStatus => 'Jenis / Status akun';

  @override
  String get fcLinkedMainAccount => 'Akun tertaut';

  @override
  String get fc2faSecretKey => 'Kunci rahasia 2FA';

  @override
  String get fcServiceName => 'Institusi';

  @override
  String get fcCompanyName => 'Nama perusahaan';

  @override
  String get fcCorporateUserId => 'Nama pengguna / ID perusahaan';

  @override
  String get fcPanelUrl => 'URL panel';

  @override
  String get fcDepartmentPosition => 'Divisi / Jabatan';

  @override
  String get fcLicenseCode => 'Pelanggan / Lisensi';

  @override
  String get fcSupportContact => 'Kontak dukungan';

  @override
  String get fcSiteName => 'Nama situs';

  @override
  String get fcWebAddress => 'URL situs';

  @override
  String get fcUsernameEmail => 'Nama pengguna / Email';

  @override
  String get pickFieldTitle => 'Pilih kolom';

  @override
  String get generatorSettings => 'Pengaturan generator';

  @override
  String get saveAndExit => 'Simpan & keluar';

  @override
  String get customField => 'Kolom kustom';

  @override
  String get customFieldName => 'Nama kolom';

  @override
  String get customFieldType => 'Jenis kolom';

  @override
  String get customTypeText => 'Teks';

  @override
  String get customTypeNote => 'Catatan';

  @override
  String get customTypePassword => 'Kata sandi';

  @override
  String get customTypeDate => 'Tanggal';

  @override
  String get customTypePhone => 'Telepon';

  @override
  String get orphanVaultTitle => 'Brankas lama ditemukan';

  @override
  String get orphanVaultBody =>
      'Ada file brankas lama di perangkat ini, tetapi kuncinya tidak bisa dibaca sehingga tidak bisa dibuka. Jika Anda melanjutkan, data lama itu akan dihapus. Jika punya cadangan, buat brankas baru lalu pulihkan cadangannya.';

  @override
  String get orphanVaultReplace => 'Hapus & lanjut';

  @override
  String get forgotOldPassword => 'Saya lupa kata sandi saat ini';

  @override
  String get useCurrentPassword => 'Pakai kata sandi saat ini saja';

  @override
  String get forgotPasswordBioHint =>
      'Konfirmasi dengan sidik jari untuk menetapkan kata sandi utama baru. Entri Anda tetap seperti semula.';

  @override
  String get bioConfirmFailed => 'Konfirmasi biometrik gagal atau dibatalkan.';

  @override
  String get biometricChangedBody =>
      'Pengaturan sidik jari atau wajah Anda berubah, jadi login biometrik dimatikan demi keamanan Anda.';

  @override
  String get limitReachedTitle => 'Batas gratis tercapai';

  @override
  String limitReachedBody(int count) {
    return 'Versi gratis menampung hingga $count entri per kategori. Hapus entri atau beralih ke Pro untuk entri tanpa batas.';
  }

  @override
  String get scanLimitTitle => 'Pindaian gratis habis';

  @override
  String scanLimitBody(int count) {
    return 'Anda sudah memakai $count pindaian gratis. Beralih ke Pro untuk memindai tanpa batas.';
  }

  @override
  String backupRestoreLimited(int added, int limited) {
    return '$added ditambahkan, $limited tidak dipulihkan (batas gratis tercapai). File cadangan Anda tidak berubah.';
  }

  @override
  String get aboutProtectionTitle => 'Cara data Anda dilindungi';

  @override
  String get aboutProtectionBody =>
      'Semua yang Anda simpan dikunci dengan enkripsi kuat di ponsel ini. Hanya kata sandi utama Anda yang bisa membukanya; kata sandi itu tidak disimpan di mana pun, bahkan oleh MÜHÜR. Tanpanya, data tidak bisa dibaca.';

  @override
  String get aboutOfflineTitle => 'Berfungsi offline';

  @override
  String get aboutOfflineBody =>
      'MÜHÜR tidak pernah terhubung ke internet. Tidak ada akun, server, maupun cloud. Kata sandi Anda tetap di ponsel ini kecuali Anda sendiri mengekspornya, sebagai cadangan terenkripsi atau file Excel.';

  @override
  String get aboutRights => 'Hak cipta dilindungi undang-undang.';

  @override
  String statusClipboard(int seconds) {
    return 'Papan klip dibersihkan dalam $seconds dtk. Ketuk untuk membersihkan sekarang.';
  }

  @override
  String get helpStatusClipboard =>
      'Ikon papan klip: nilai yang disalin (angka = detik sampai dibersihkan, ketuk untuk membersihkan sekarang)';

  @override
  String aboutVersionLine(String version) {
    return 'Versi $version';
  }

  @override
  String get aboutReleaseNotes => 'Catatan rilis';

  @override
  String get aboutHowTitle => 'Cara kerja';

  @override
  String get aboutStoryTitle => 'Kisah MÜHÜR';

  @override
  String get aboutDeveloperTitle => 'Tentang pengembang';

  @override
  String get aboutPrivacySection => 'KEBIJAKAN PRIVASI';

  @override
  String get aboutPermissionsTitle => 'Izin dan data';

  @override
  String get aboutSupportSection => 'DUKUNGAN';

  @override
  String get aboutRate => 'Beri nilai di Google Play';

  @override
  String get aboutRateDesc => 'Beri rating atau ulasan di halaman toko';

  @override
  String get aboutInBrief => 'Singkatnya';

  @override
  String get aboutTechnical => 'Detail teknis';

  @override
  String get aboutProtectionTech =>
      '• Brankas dienkripsi dengan kunci acak 256-bit. Kunci itu disegel dengan AES-256-GCM menggunakan kunci yang diturunkan dari kata sandi utama Anda dengan Argon2id (memori 32 MiB, 3 putaran). Pengaturan penurunan kunci terikat pada segel, sehingga setiap perubahan terdeteksi.\n• Basis data dienkripsi dengan SQLCipher; kuncinya diturunkan dari kunci brankas dengan HKDF-SHA256.\n• Kolom sensitif dienkripsi lagi dengan AES-256-GCM dan terikat pada entri dan kolomnya.\n• Setelah 5 kata sandi salah, aplikasi menunggu 30 detik, berlipat dua setiap kali, hingga 1 jam. Mengubah jam ponsel tidak memperpendek waktu tunggu.\n• Buka kunci biometrik hanya menerima biometrik kuat (Kelas 3) dan mati sendiri jika sidik jari atau wajah baru ditambahkan. Di sebagian besar ponsel, pengenalan wajah tidak mencapai tingkat ini, jadi biasanya hanya sidik jari yang bisa digunakan.\n• Tangkapan dan rekaman layar diblokir, brankas terkunci saat Anda meninggalkan aplikasi, dan nilai yang disalin ditandai sensitif lalu dihapus otomatis.';

  @override
  String get aboutOfflineTech =>
      '• Versi aplikasi yang dirilis tidak memiliki izin internet atau jaringan; izin itu dihapus meski ada pustaka yang memintanya.\n• Cadangan cloud dan transfer ke perangkat lain dimatikan, sehingga data aplikasi tidak disalin keluar dari ponsel.\n• Pengenalan teks memakai model yang tertanam di aplikasi dan berjalan di ponsel; gambar kamera diproses di memori dan tidak pernah disimpan.\n• Data hanya keluar dari ponsel jika Anda sendiri mengekspornya: sebagai file cadangan terenkripsi, atau file Excel tanpa enkripsi yang keamanannya menjadi tanggung jawab Anda.';

  @override
  String get aboutPermissionsBody =>
      'MÜHÜR tidak mengumpulkan data pribadi, tidak menampilkan iklan, tidak memakai alat analitik, dan tidak membagikan apa pun kepada siapa pun. Aplikasi hanya meminta kamera (untuk memindai teks) dan biometrik (untuk membuka kunci). Langganan dikelola Google Play; aplikasi tidak pernah melihat detail pembayaran Anda. Menghapus aplikasi juga menghapus semua datanya. Sebelum menghapusnya, Anda bisa mengekspor entri ke Excel; keamanan file itu tanggung jawab Anda.';

  @override
  String get aboutPermissionsTech =>
      '• Kamera: hanya dipakai saat pemindai terbuka; tidak ada foto yang disimpan dan tidak ada suara yang direkam.\n• Biometrik: sidik jari atau wajah Anda diperiksa oleh jendela sistem ponsel; MÜHÜR tidak pernah menerima data itu.\n• File: hanya diakses saat Anda sendiri memilih lokasi untuk menyimpan atau membuka cadangan atau file Excel.\n• Tidak ada akun, server, maupun ID pelacakan atau iklan.\n• Pengunduhan aplikasi dan pembelian langganan ditangani Google Play sesuai kebijakan privasi Google.';

  @override
  String get how1T => 'Brankas dan kata sandi utama';

  @override
  String get how1B =>
      'Semuanya disimpan di brankas terenkripsi di ponsel ini. Hanya kata sandi utama yang bisa membukanya. Kata sandi ini tidak bisa dipulihkan, jadi pilih yang Anda ingat dan buat cadangan.';

  @override
  String get how2T => 'Entri dan kategori';

  @override
  String get how2B =>
      'Kategori bersifat tetap: Bank, Situs web, Email, Media sosial, Kerja, dan Lainnya. Saat menambah entri dengan tombol +, Anda memilih kategorinya, dan kategori itu menyiapkan kolom yang sesuai. Kategori baru tidak bisa dibuat, tetapi dengan \"Tambah kolom\" Anda bisa menambah kolom ke entri: pilih dari daftar atau buat \"Kolom kustom\" dengan nama pilihan Anda.';

  @override
  String get how3T => 'Menyalin dengan aman';

  @override
  String get how3B =>
      'Ketuk kolom untuk menyalinnya. Papan klip bersih sendiri setelah waktu yang Anda atur. Ikon papan klip di layar utama menghitung mundur; ketuk untuk langsung membersihkannya.';

  @override
  String get how4T => 'Memindai dengan kamera';

  @override
  String get how4B =>
      'Arahkan kamera ke kartu atau dokumen untuk membaca IBAN atau teks tanpa mengetik. Periksa hasilnya sebelum menyimpan.';

  @override
  String get how5T => 'Sampah';

  @override
  String get how5B =>
      'Entri yang dihapus tetap terenkripsi di sampah dan bisa dipulihkan sampai periode yang Anda atur berakhir.';

  @override
  String get how6T => 'Cadangan dan pemulihan';

  @override
  String get how6B =>
      'Buat file cadangan terenkripsi dengan kata sandi sendiri dan simpan di tempat aman. Pemulihan hanya menambah entri; entri yang ada tidak pernah ditimpa.';

  @override
  String get how7T => 'Kunci dan biometrik';

  @override
  String get how7B =>
      'Brankas terkunci otomatis saat Anda meninggalkan aplikasi. Aktifkan biometrik untuk membukanya dengan sidik jari (atau wajah di ponsel yang mendukung).';

  @override
  String get storyBody =>
      'Setiap penemuan besar berawal dari upaya seseorang memecahkan masalah kecil dalam hidupnya. Kisah MÜHÜR pun demikian: perjalanan yang tulus namun teguh, lahir dari ingatan yang hilang di tengah kekacauan dunia digital dan dari naluri untuk melindungi apa yang menjadi milik sendiri.\n\nSemuanya bermula dari jeda menjengkelkan akibat satu kata sandi yang terlupa. Saya merancang MÜHÜR sebagai tempat berlindung pribadi yang hanya berjalan di perangkat saya sendiri, tanpa bergantung pada server cloud milik orang lain. Seiring waktu, saya sadar bahwa bukan hanya saya yang ingin mendapatkan kembali privasi digital.\n\nKini MÜHÜR hadir untuk semua orang yang ingin menjaga datanya sepenuhnya dalam kendali sendiri, tanpa menitipkannya ke server mana pun.\n\nSegel memori digital Anda dengan kunci teraman.';

  @override
  String get devBody =>
      'MÜHÜR adalah proyek independen dari UEK DESIGNER, dirancang dan dikembangkan di Turki. Terima kasih telah menggunakan MÜHÜR.';

  @override
  String get rn100 =>
      '• Rilis pertama.\n• Brankas terenkripsi di ponsel yang dibuka dengan kata sandi utama (Argon2id + AES-256).\n• Kolom siap pakai untuk bank, situs web, email, media sosial, dan akun kerja.\n• Pembuat kata sandi dengan indikator kekuatan.\n• Pindai IBAN dan teks dengan kamera.\n• Buka kunci dengan sidik jari (dan wajah di ponsel yang mendukung).\n• Cadangan dan pemulihan terenkripsi.\n• Ekspor ke Excel (tanpa enkripsi, tanggung jawab Anda).\n• Sampah yang dibersihkan otomatis.\n• Ringkasan brankas yang menunjukkan kata sandi yang dipakai ulang.\n• Kode verifikasi dua langkah, ditambahkan lewat kode QR.\n• Riwayat kata sandi dan kesehatan brankas.\n• Uji coba Pro gratis 14 hari tanpa kartu.\n• Kunci otomatis, perlindungan layar, dan hitung mundur papan klip.\n• Berfungsi sepenuhnya offline.\n• 18 bahasa.';

  @override
  String get excelExport => 'Ekspor ke Excel';

  @override
  String get excelExportDesc =>
      'File .xlsx tanpa enkripsi berisi entri Anda, misalnya sebelum menghapus aplikasi';

  @override
  String get excelExportWarnTitle => 'Ekspor tanpa enkripsi';

  @override
  String get excelExportWarn =>
      'File Excel TIDAK dienkripsi. Siapa pun yang mendapatkan file ini bisa membaca semua kata sandi Anda. Tempat menyimpannya, dengan siapa Anda membagikannya, dan menghapusnya setelah itu sepenuhnya menjadi tanggung jawab Anda. Entri di sampah tidak disertakan.';

  @override
  String get excelExportAgree =>
      'Saya mengerti, keamanan file ini tanggung jawab saya.';

  @override
  String get excelExportSaved =>
      'File Excel disimpan. Hapus file itu jika sudah tidak diperlukan.';

  @override
  String get excelExportFailed => 'File Excel tidak dapat dibuat.';

  @override
  String get excelColDomain => 'Domain';

  @override
  String get excelColUpdated => 'Terakhir diubah';

  @override
  String get how8T => 'Ekspor ke Excel';

  @override
  String get how8B =>
      '\"Ekspor ke Excel\" di pengaturan cadangan menulis semua entri Anda (kecuali sampah) ke file .xlsx, dengan satu lembar per kategori. File tidak dienkripsi: Anda mengonfirmasi dengan kata sandi utama dan menyetujui bahwa keamanannya adalah tanggung jawab Anda. Hapus file itu jika sudah tidak diperlukan.';

  @override
  String get proFeatureTitle => 'Fitur Pro';

  @override
  String get proFieldsBody =>
      'Menambah kolom tambahan ke entri adalah fitur Pro. Kolom yang sudah ditambahkan tetap ada dan masih bisa diubah.';

  @override
  String get proBiometricBody =>
      'Buka kunci dengan sidik jari adalah fitur Pro. Anda selalu bisa membuka kunci dengan kata sandi utama.';

  @override
  String get proBackgroundsBody =>
      'Latar tambahan adalah fitur Pro. Latar bawaan selalu tersedia.';

  @override
  String bioGraceWarn(String days) {
    return 'Buka kunci dengan sidik jari tetap aktif $days lagi, lalu dimatikan. Pastikan Anda ingat kata sandi utama. Jika lupa, buat kata sandi baru dengan sidik jari melalui \"Ubah kata sandi utama\" di Pengaturan.';
  }

  @override
  String get genNewPassword => 'Buat kata sandi baru';

  @override
  String fieldRemoved(String label) {
    return 'Kolom \"$label\" dihapus';
  }

  @override
  String get undo => 'Urungkan';

  @override
  String get proStatusActive => 'Langganan Pro Anda aktif';

  @override
  String proStatusTrial(String days) {
    return 'Uji coba gratis: sisa $days';
  }

  @override
  String get proStatusFree => 'Paket gratis';

  @override
  String get proTrialInfo =>
      'Setelah uji coba berakhir, Anda otomatis beralih ke paket gratis. Tanpa kartu, dan tidak ada yang dihapus.';

  @override
  String get proFeatEntries => 'Entri tanpa batas';

  @override
  String get proFeatEntriesDesc => 'Gratis: 3 per kategori';

  @override
  String get proFeatScan => 'Pindai kamera tanpa batas';

  @override
  String get proFeatScanDesc =>
      'Kartu, IBAN, QR, catatan, dan lainnya · paket gratis: 3 pindaian';

  @override
  String get proFeatFields => 'Kolom tambahan dan kustom';

  @override
  String get proFeatFieldsDesc => 'Tambahkan kolom apa pun yang Anda perlukan';

  @override
  String get proFeatBio => 'Buka kunci dengan sidik jari';

  @override
  String get proFeatBioDesc => 'Buka brankas dengan satu sentuhan';

  @override
  String get proFeatBg => 'Semua latar';

  @override
  String get proFeatBgDesc => 'Kelima latar';

  @override
  String get proFeatHealth => 'Kesehatan brankas';

  @override
  String get proFeatHealthDesc =>
      'Lihat kata sandi yang lemah atau berulang dan langsung buka entrinya';

  @override
  String get proFeatTotp => 'Kode verifikasi dua langkah';

  @override
  String get proFeatTotpDesc => 'Kode dibuat secara offline di dalam brankas';

  @override
  String get proFeatHistory => 'Riwayat kata sandi';

  @override
  String get proFeatHistoryDesc =>
      'Kata sandi lama disimpan agar bisa dilihat lagi';

  @override
  String get proYearly => 'Tahunan';

  @override
  String get proMonthly => 'Bulanan';

  @override
  String get proPerYear => '/ tahun';

  @override
  String get proPerMonth => '/ bulan';

  @override
  String get proBestValue => 'Paling hemat';

  @override
  String get proSubscribe => 'Berlangganan';

  @override
  String get proRestore => 'Pulihkan pembelian';

  @override
  String get proManage => 'Kelola langganan';

  @override
  String get proFinePrint =>
      'Pembayaran dilakukan melalui Google Play. Langganan diperpanjang otomatis sampai Anda membatalkannya, kapan saja, di Google Play. Jika langganan berakhir, entri Anda tidak dihapus.';

  @override
  String get proComingSoon =>
      'Pembelian akan dibuka saat MÜHÜR terbit di Google Play.';

  @override
  String get proSeePlans => 'Lihat Pro';

  @override
  String get proHealthBody =>
      'Melihat entri mana yang kata sandinya lemah atau berulang adalah fitur Pro. Jumlahnya selalu terlihat.';

  @override
  String get healthWeakHint =>
      'Pendek atau mudah ditebak. Ganti dengan pembuat kata sandi.';

  @override
  String get healthReusedHint =>
      'Kata sandi yang sama dipakai di beberapa entri. Jika satu bocor, yang lain ikut berisiko.';

  @override
  String get healthFairHint =>
      'Cukup baik, tetapi bisa lebih panjang dan beragam.';

  @override
  String get healthAllGood =>
      'Tidak ada kata sandi lemah atau berulang. Brankas Anda sehat.';

  @override
  String get proHistoryBody =>
      'Melihat nilai lama sebuah kata sandi adalah fitur Pro. Kata sandi yang Anda ubah selama Pro disimpan di sini.';

  @override
  String get historyEmpty =>
      'Kata sandi ini belum pernah diubah. Saat Anda mengubahnya, nilai lamanya muncul di sini.';

  @override
  String get historyNote =>
      '10 nilai terakhir setiap kolom kata sandi disimpan, terenkripsi seperti isi brankas lainnya. Riwayat tidak disertakan dalam cadangan.';

  @override
  String get historyClearQ =>
      'Ketuk Hapus sekali lagi untuk menghapus riwayat kolom ini.';

  @override
  String get totpHint => 'Kunci penyiapan atau tautan otpauth://';

  @override
  String get totpInvalid =>
      'Kunci ini tidak valid. Tempel kunci penyiapan dari situs.';

  @override
  String get qrScan => 'Pindai kode QR';

  @override
  String get qrScanHint =>
      'Arahkan kamera ke kode QR yang ditampilkan situs saat Anda menyiapkan verifikasi dua langkah.';

  @override
  String get qrNot2fa => 'Kode QR ini bukan kode penyiapan 2FA.';

  @override
  String get qrMigration =>
      'Ini adalah kode transfer Google Authenticator. Pindai kode QR penyiapan dari masing-masing situs.';

  @override
  String get totpEmpty =>
      'Belum ada kunci. Pindai kode QR untuk menambahkannya.';

  @override
  String get how9T => 'Verifikasi dua langkah (2FA)';

  @override
  String get how9B =>
      'Di sebuah entri, ketuk \"Tambah kolom\" lalu pilih \"Kunci rahasia 2FA\". Pindai kode QR yang ditampilkan situs saat penyiapan 2FA dengan ikon di samping kolom, atau tempel kunci penyiapan. Jika kolom disimpan kosong, kolom tetap ada di detail entri dan Anda bisa memindai kode QR dari sana. Detail menampilkan kode 6 digit dan sisa waktu; salin lalu masukkan di situs. Kode dibuat tanpa internet berdasarkan jam ponsel, jadi jika jam salah, kode tidak akan cocok. Kode yang sudah ada tetap berfungsi meski Pro berakhir.';

  @override
  String get how10T => 'Riwayat kata sandi dan kesehatan brankas';

  @override
  String get how10B =>
      'Dengan Pro, saat Anda mengganti kata sandi, yang lama disimpan terenkripsi; ikon riwayat di detail entri menampilkan 10 terakhir. Ikon perisai di panel ringkasan layar utama membuka kesehatan brankas: kata sandi lemah dan yang dipakai ulang ditampilkan, ketuk salah satunya untuk membuka entrinya.';

  @override
  String get how11T => 'Pro dan uji coba gratis';

  @override
  String get how11B =>
      'Setelah penyiapan pertama, semua fitur Pro gratis selama 14 hari tanpa kartu. Saat uji coba berakhir, Anda pindah ke paket gratis: maksimal 3 entri per kategori dan 3 pindaian kamera. Tidak ada yang dihapus, kode 2FA yang ada tetap berfungsi, dan buka kunci dengan sidik jari tetap aktif 7 hari lagi. Fitur Pro bisa dikenali dari label PRO kecil di sudutnya.';

  @override
  String get showValue => 'Tampilkan';

  @override
  String get hideValue => 'Sembunyikan';

  @override
  String get favoriteAdd => 'Tambahkan ke favorit';

  @override
  String get favoriteRemove => 'Hapus dari favorit';

  @override
  String get proRedeem => 'Tukarkan kode hadiah';

  @override
  String get proThanks => 'Terima kasih! MÜHÜR Pro sudah aktif.';

  @override
  String get proPending =>
      'Pembayaran tertunda. Pro akan aktif dengan sendirinya setelah selesai.';

  @override
  String get proBuyError =>
      'Pembelian tidak dapat diselesaikan. Coba lagi nanti.';

  @override
  String get proRestoreDone => 'MÜHÜR Pro aktif.';

  @override
  String get proRestoreNone => 'Tidak ditemukan Pro aktif di akun Google ini.';

  @override
  String get proStoreUnavailable =>
      'Tidak dapat menjangkau Google Play. Pastikan Play Store terpasang dan Anda sudah masuk.';

  @override
  String proStatusGift(String days) {
    return 'Pro hadiah: sisa $days';
  }

  @override
  String get proStatusGiftLife => 'Pro hadiah: tanpa batas waktu';

  @override
  String get scanCodesTitle => 'Pindai kode cadangan';

  @override
  String get scanCodesHint =>
      'Arahkan kamera ke daftar kode cadangan dari situs. Kode yang terbaca terkumpul di sini; konfirmasi setelah semuanya masuk.';

  @override
  String scanCodesCount(int count) {
    return 'Kode terbaca: $count';
  }

  @override
  String get scanCodesClear => 'Kosongkan daftar';

  @override
  String get totpRemoveTitle => 'Hapus kunci 2FA?';

  @override
  String get totpRemoveBody =>
      'Jika verifikasi dua langkah masih aktif di situs, Anda mungkin tidak bisa masuk ke akun itu tanpa kunci ini. Matikan dulu di situs, atau pastikan kode cadangan Anda sudah tersimpan.';

  @override
  String get proBannerTrial => 'Lanjutkan setelah uji coba';

  @override
  String get proBannerFree => 'Semua fitur tanpa batas';

  @override
  String proBannerPrice(String yearly, String month) {
    return '$yearly per tahun · $month per bulan';
  }

  @override
  String get aboutPolicyLink => 'Kebijakan privasi (halaman web)';

  @override
  String get aboutTermsLink => 'Ketentuan penggunaan (halaman web)';

  @override
  String get scanNoteTitle => 'Pindai teks';

  @override
  String get scanNoteHint =>
      'Gerakkan kamera perlahan di atas teks dari atas ke bawah. Baris yang terbaca terkumpul di sini; konfirmasi setelah selesai.';

  @override
  String scanNoteCount(int count) {
    return 'Baris terbaca: $count';
  }

  @override
  String whatsNewTitle(String version) {
    return 'Yang baru · $version';
  }

  @override
  String get rn101 =>
      '• Pemindaian pintar: nomor kartu, tanggal kedaluwarsa, CVV, telepon, email, alamat web, SWIFT, dan nomor pelanggan kini terbaca dengan benar lewat kamera.\n• Pindai teks panjang ke catatan; nama entri dan tag juga bisa dipindai.\n• Kode hadiah langsung terbuka di Google Play.\n• Layar Pro baru dengan harga yang lebih jelas.\n• Ketentuan penggunaan ditambahkan di bagian Tentang.\n• Perbaikan bug dan peningkatan.';

  @override
  String get rn102 =>
      '• Dukungan tablet dan layar lipat: di layar besar aplikasi ditampilkan di tengah dengan lebar ponsel.';

  @override
  String get redeemSteps =>
      'Google Play akan terbuka.\n1. Ketuk foto profil Anda di kanan atas.\n2. Pilih Pembayaran & langganan → Tukarkan kode.\n3. Masukkan kode lalu konfirmasi, kemudian kembali ke MÜHÜR; Pro aktif dengan sendirinya.';

  @override
  String get redeemOpenPlay => 'Buka Google Play';

  @override
  String get rn103 =>
      '• Penukaran kode hadiah lebih mudah: langkah-langkahnya ditampilkan dan kode ditukarkan langsung di Google Play.';

  @override
  String get afTitle => 'Isi dengan MÜHÜR';

  @override
  String get afSearch => 'Cari entri';

  @override
  String get afMatches => 'Untuk aplikasi / situs ini';

  @override
  String get afAll => 'Semua entri';

  @override
  String get afNoLogin => 'Entri ini tidak memiliki nama pengguna atau sandi.';

  @override
  String get afNoVault => 'Buka MÜHÜR dan buat brankas Anda terlebih dahulu.';

  @override
  String get afProTitle => 'Isi otomatis adalah fitur Pro';

  @override
  String get afProBody =>
      'Mengisi info masuk di aplikasi dan browser dengan sekali ketuk adalah fitur MÜHÜR Pro.';

  @override
  String get afOpenApp => 'Buka MÜHÜR';

  @override
  String get afEmpty => 'Brankas Anda belum berisi entri.';

  @override
  String get afSettingTitle => 'Isi otomatis';

  @override
  String get afSettingHint =>
      'Jika aktif, saran “MÜHÜR” muncul saat Anda mengetuk kolom masuk di aplikasi dan browser. Ketuk, buka brankas, lalu pilih entri; nama pengguna dan sandi akan terisi.\n\nDi Chrome aktifkan juga: Chrome → Setelan → Layanan isi otomatis → “Isi otomatis menggunakan layanan lain”.';

  @override
  String get afSessionTitle => 'Sesi isi otomatis';

  @override
  String get afSessionHint =>
      'Setelah membuka kunci dengan sidik jari, wajah, atau kata sandi utama, MÜHÜR dapat mengisi lagi selama waktu yang dipilih tanpa bertanya, lalu mengunci dirinya sendiri. “Mati” meminta verifikasi setiap kali. Makin singkat makin aman: kunci hanya disimpan di memori dan dihapus saat waktu habis.';

  @override
  String get afSessionOff => 'Mati';

  @override
  String afSessionMin(int minutes) {
    return '$minutes mnt';
  }

  @override
  String get proFeatAutofill => 'Isi otomatis';

  @override
  String get proFeatAutofillDesc =>
      'Masuk sekali ketuk di aplikasi dan browser';

  @override
  String get afSaveTitle => 'Simpan ke MÜHÜR';

  @override
  String afSaveUpdate(String title) {
    return 'Akun ini sudah tersimpan: $title. Perbarui sandi tersimpan dengan yang baru?';
  }

  @override
  String get afSaveUpdateBtn => 'Perbarui sandi';

  @override
  String get afSaveOrNew => 'Atau tambahkan sebagai entri baru:';

  @override
  String afSaveSame(String title) {
    return 'Data ini sudah tersimpan: $title.';
  }

  @override
  String get afSaveFailed => 'Gagal menyimpan. Silakan coba lagi.';

  @override
  String get afTotpCopied => 'Kode 2FA disalin ke papan klip';

  @override
  String get rn110 =>
      '• Isi otomatis (Pro): isi info masuk di aplikasi dan browser dengan sekali ketuk. Untuk mengaktifkan: Setelan → Keamanan → Isi otomatis.\n• Saat masuk ke akun yang belum ada di MÜHÜR, Anda ditanya “Simpan ke MÜHÜR?”; jika sandi berubah, entri diperbarui dengan sekali ketuk.\n• Jika entri memiliki kunci 2FA, kodenya disalin ke papan klip saat mengisi.\n• Jendela kode hadiah lebih sederhana.';

  @override
  String get trustedTitle => 'Orang tepercaya';

  @override
  String get trustedIntro =>
      'Jika Anda lupa kata sandi utama, orang terdekat (pasangan atau anak) dapat membantu membuka brankas Anda. Dekatkan kedua ponsel dan pindai kode QR; tidak memakai internet dan gratis.\n\nOrang tersebut perlu punya brankas MÜHÜR sendiri. Ia tidak bisa membuka brankas Anda sendirian: ponsel Anda juga diperlukan. Tambahkan hanya orang yang benar-benar Anda percayai.\n\nIni hanya berlaku di ponsel ini. Jika Anda ganti ponsel atau memasang ulang aplikasi, tambahkan mereka lagi.';

  @override
  String get trustedMine => 'Yang bisa membantu saya';

  @override
  String get trustedNoneMine => 'Anda belum menambahkan siapa pun.';

  @override
  String get trustedAdd => 'Tambah orang tepercaya';

  @override
  String get trustedTheirs => 'Yang bisa saya bantu';

  @override
  String get trustedNoneTheirs =>
      'Anda tidak menyimpan bagian pemulihan siapa pun.';

  @override
  String get trustedBecome => 'Jadi orang tepercaya';

  @override
  String get trustedHelp => 'Bantu pemulihan';

  @override
  String get trustedRemove => 'Hapus';

  @override
  String trustedRemoveMineBody(String name) {
    return '$name tidak akan bisa lagi membantu memulihkan brankas Anda. Bagian di ponselnya menjadi tidak berguna.';
  }

  @override
  String trustedRemoveTheirsBody(String name) {
    return 'Bagian pemulihan yang Anda simpan untuk $name akan dihapus. Jika $name lupa kata sandinya, Anda tidak bisa membantu lagi.';
  }

  @override
  String get trustedGuardianName => 'Nama orang tepercaya';

  @override
  String get trustedOwnerName => 'Nama Anda yang tampil di layarnya';

  @override
  String get trustedStep1 =>
      'Di ponselnya, orang tepercaya membuka MÜHÜR → Pengaturan → Keamanan → Orang tepercaya → “Jadi orang tepercaya” dan menunjukkan kode QR kepada Anda. Lalu pindai dengan tombol di bawah.';

  @override
  String get trustedScan => 'Pindai kode QR';

  @override
  String get trustedStep2 =>
      'Sekarang orang tepercaya memindai kode QR ini dengan ponselnya. Lalu layarnya akan menampilkan kode konfirmasi; pindai dengan tombol di bawah untuk menyelesaikan.';

  @override
  String trustedAdded(String name) {
    return '$name ditambahkan sebagai orang tepercaya.';
  }

  @override
  String get trustedUnknown =>
      'Kode ini tidak dikenali. Pastikan Anda memindai kode QR dari layar yang benar, lalu coba lagi.';

  @override
  String get trustedBecomeStep =>
      'Tunjukkan kode QR ini kepada orang yang menambahkan Anda sebagai orang tepercaya. Setelah itu ia akan menunjukkan kode QR; pindai dengan tombol di bawah.';

  @override
  String get trustedBecomeScanHint => 'Pindai kode QR di layarnya';

  @override
  String trustedSaved(String name) {
    return 'Tersimpan. Jika $name lupa kata sandinya, kini Anda bisa membantu.';
  }

  @override
  String get trustedHelpStep1 =>
      'Di layar kunci, orang tersebut mengetuk “Lupa kata sandi” dan menunjukkan kode QR. Pindai kode itu.';

  @override
  String trustedHelpConfirm(String name) {
    return '$name ingin membuka brankasnya. Apakah $name sendiri yang meminta ini sekarang, di samping Anda? Jika ragu, jangan lanjutkan.';
  }

  @override
  String trustedHelpStep2(String name) {
    return 'Minta $name memindai kode QR ini dengan ponselnya sendiri. Kode ini hanya berfungsi di ponsel itu dan hanya untuk permintaan ini.';
  }

  @override
  String get recoverTitle => 'Pulihkan brankas';

  @override
  String get recoverPick => 'Siapa yang akan membantu?';

  @override
  String recoverStep1(String name) {
    return 'Di ponselnya, $name membuka MÜHÜR → Pengaturan → Keamanan → Orang tepercaya → “Bantu pemulihan” dan memindai kode QR ini. Lalu pindai kode QR di layarnya dengan tombol di bawah.';
  }

  @override
  String get recoverScanHint => 'Pindai kode QR orang tepercaya';

  @override
  String get recoverFailed =>
      'Pemulihan gagal. Kode ini bukan milik brankas ini atau sudah kedaluwarsa. Mulai lagi dari awal.';

  @override
  String get recoverNewPassword =>
      'Brankas Anda terbuka. Sekarang tetapkan kata sandi utama baru.';

  @override
  String get forgotPassword => 'Lupa kata sandi';

  @override
  String get recoverNone =>
      'MÜHÜR tidak tahu kata sandi utama Anda dan tidak bisa mengatur ulangnya. Tidak ada orang tepercaya di ponsel ini, jadi brankas tidak bisa dibuka tanpa kata sandi.\n\nJika Anda ingat, tambahkan orang terdekat di Pengaturan → Keamanan → Orang tepercaya agar ini tidak terulang.';

  @override
  String get recoverNoneBio =>
      'Tidak ada orang tepercaya di ponsel ini. Masuk dengan sidik jari, lalu tetapkan kata sandi baru di Pengaturan → Keamanan → Ubah kata sandi utama.';

  @override
  String get rn120 =>
      '• Orang tepercaya: jika Anda lupa kata sandi utama, orang terdekat seperti pasangan atau anak dapat membantu membuka brankas Anda. Dua ponsel berdampingan, dengan kode QR; tanpa internet dan gratis. Pengaturan → Keamanan → Orang tepercaya.\n• “Lupa kata sandi” ditambahkan ke layar kunci.';

  @override
  String get importTitle => 'Impor dari aplikasi lain';

  @override
  String get importDesc =>
      'Pengelola Sandi Google, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass, dan lainnya, atau daftar dari catatan Anda.';

  @override
  String get importProBody =>
      'Memindahkan entri dari pengelola sandi lain atau daftar Anda sendiri ke MÜHÜR sekaligus adalah fitur Pro.';

  @override
  String get importIntro =>
      'Pilih file yang diekspor dari aplikasi lain, atau tempel daftar sandi Anda sebagai teks. File dan teks hanya dibaca di ponsel ini; tidak memakai internet. Anda meninjau entri terlebih dahulu, dan tidak ada yang ditambahkan tanpa konfirmasi Anda.';

  @override
  String get importPick => 'Pilih file';

  @override
  String get importHowTitle => 'Bagaimana mendapatkan file?';

  @override
  String get importHowGoogle =>
      'Pengelola Sandi Google: buka Pengelola Sandi → Setelan → Ekspor sandi.';

  @override
  String get importHowOther =>
      'Bitwarden, Proton Pass, 1Password, LastPass, Dashlane, NordPass, Keeper, Sandi Apple, Firefox, Edge: gunakan “Ekspor” di setelan aplikasi dan pilih CSV.';

  @override
  String get importHowExcel =>
      'Daftar Anda sendiri: simpan dari Excel sebagai “CSV”. Nama kolom seperti Situs, Nama pengguna, dan Sandi di baris pertama dikenali otomatis.';

  @override
  String get importBadFile =>
      'File ini tidak dapat dibaca. Pilih file CSV, teks, Samsung Pass (.spass), atau KeePass (.kdbx).';

  @override
  String get importEmpty => 'Tidak ditemukan entri untuk diimpor di file ini.';

  @override
  String importDetected(String source) {
    return 'Format dikenali: $source';
  }

  @override
  String get importMapTitle => 'Cocokkan kolom';

  @override
  String get importMapHint =>
      'Nama kolom tidak dikenali. Pilih isi setiap kolom; contoh nilai dari file ditampilkan di bawahnya.';

  @override
  String get importHasHeader => 'Baris pertama berisi nama kolom';

  @override
  String importColumnN(int n) {
    return 'Kolom $n';
  }

  @override
  String get importColIgnore => 'Jangan gunakan';

  @override
  String get importColTitle => 'Judul';

  @override
  String get importColUrl => 'Alamat web';

  @override
  String get importColUser => 'Nama pengguna / email';

  @override
  String get importColPassword => 'Sandi';

  @override
  String get importColTotp => 'Kunci 2FA';

  @override
  String get importColNotes => 'Catatan';

  @override
  String get importNext => 'Lanjutkan';

  @override
  String get importNeedPassword =>
      'Pilih kolom Sandi, atau kolom Nama pengguna bersama kolom Judul atau Alamat web.';

  @override
  String get importReviewTitle => 'Tinjau entri';

  @override
  String get importReviewHint =>
      'Hapus centang pada yang tidak ingin ditambahkan. Untuk mengubah kategori entri, ketuk ikon di kanan.';

  @override
  String get importNew => 'Baru';

  @override
  String get importChanged => 'Sandi berbeda';

  @override
  String get importChangedHint =>
      'Sudah ada di MÜHÜR dengan situs dan nama pengguna yang sama, tetapi sandinya berbeda. Jika dicentang, sandi diperbarui; yang lama tetap ada di riwayat sandi.';

  @override
  String get importSame => 'Sudah ada di MÜHÜR';

  @override
  String get importSameHint =>
      'Entri ini sudah ada di MÜHÜR dan tidak akan diimpor.';

  @override
  String get importChangeCategory => 'Ubah kategori';

  @override
  String importGo(int n) {
    return 'Impor ($n)';
  }

  @override
  String importWorking(int done, int total) {
    return 'Mengimpor… $done/$total';
  }

  @override
  String get importDoneTitle => 'Impor selesai';

  @override
  String importDoneBody(int added, int updated, int skipped) {
    return 'Ditambahkan: $added · Sandi diperbarui: $updated · Dilewati: $skipped';
  }

  @override
  String get importDeleteFile =>
      'Penting: file yang Anda pilih berisi sandi dalam teks biasa. Hapus file itu dari ponsel (misalnya dari folder Download) dan dari komputer jika ada di sana juga.';

  @override
  String get importUntitled => 'Entri tanpa judul';

  @override
  String get trustedConfirmScan => 'Pindai kode konfirmasi';

  @override
  String get trustedConfirmHint => 'Pindai kode konfirmasi di ponsel lain';

  @override
  String trustedConfirmShow(String name) {
    return 'Langkah terakhir: minta $name memindai kode konfirmasi ini dengan ponselnya. Penambahan belum selesai sebelum itu.';
  }

  @override
  String get trustedConfirmWrong =>
      'Kode konfirmasi ini bukan milik penambahan ini. Pindai kode yang sedang tampil di ponsel lain.';

  @override
  String get trustedHelpNone =>
      'Anda belum menyimpan bagian pemulihan siapa pun. Saat orang terdekat menambahkan Anda sebagai orang tepercaya, ketuk “Jadi orang tepercaya” di layar ini dan ikuti langkahnya.';

  @override
  String get importPaste => 'Tempel teks';

  @override
  String get importPasteTitle => 'Impor dari teks';

  @override
  String get importPasteHint =>
      'Tempel daftar sandi Anda dari Catatan, WhatsApp, atau tempat lain di sini. Entri lebih mudah dikenali jika dipisahkan baris kosong; label seperti “Nama pengguna:” dan “Kata sandi:” juga dipahami.';

  @override
  String get importPasteExample =>
      'Gmail\nNama pengguna: ali@gmail.com\nKata sandi: ••••••\n\nInstagram - ali_123 - ••••••';

  @override
  String get importPasteFromClipboard => 'Tempel dari papan klip';

  @override
  String get importNothingFound =>
      'Tidak ditemukan entri dengan sandi atau nama pengguna di teks.';

  @override
  String get importDeleteText =>
      'Penting: teks yang Anda tempel masih terbuka di tempat asal salinannya (Catatan, WhatsApp, dll.). Jika impor sudah benar, sebaiknya hapus di sana. Papan klip telah dikosongkan.';

  @override
  String get importHowSamsung =>
      'Samsung Pass: gunakan “Ekspor data” di setelan Samsung Pass dan tetapkan sandi; file .spass akan dibuat. Pilih file itu di sini dan masukkan sandi yang sama.';

  @override
  String get importHowText =>
      'Daftar di Catatan atau WhatsApp: salin teksnya lalu ketuk “Tempel teks”.';

  @override
  String get importSpassTitle => 'File Samsung Pass';

  @override
  String get importSpassBody =>
      'File ini terenkripsi. Masukkan sandi yang Anda tetapkan saat mengekspor dari Samsung Pass.';

  @override
  String get importSpassPassword => 'Sandi ekspor';

  @override
  String get importSpassOpen => 'Buka';

  @override
  String get importSpassWrong => 'Sandi salah atau file rusak.';

  @override
  String importSpassCardNote(String first, String last) {
    return 'Samsung Pass tidak mengekspor nomor kartu lengkap. 6 digit pertama: $first, 4 digit terakhir: $last.';
  }

  @override
  String get exportTitle => 'Ekspor ke aplikasi lain';

  @override
  String get exportDesc =>
      'Sebagai file KeePass terenkripsi (.kdbx) atau file CSV.';

  @override
  String get exportProBody =>
      'Mengekspor entri ke file yang bisa dibuka pengelola sandi lain adalah fitur Pro. Cadangan MÜHÜR terenkripsi dan ekspor Excel tetap gratis.';

  @override
  String get exportIntro =>
      'Ekspor entri Anda ke file untuk memindahkannya ke pengelola sandi lain. Entri di tempat sampah tidak disertakan.';

  @override
  String get exportKdbx => 'KeePass (.kdbx) — terenkripsi';

  @override
  String get exportKdbxDesc =>
      'Disarankan. Bisa dibuka di KeePass, KeePassXC, KeePassDX, dan Strongbox. Semua kolom dan kategori dipertahankan, dan file dienkripsi dengan sandi yang Anda tetapkan.';

  @override
  String get exportCsv => 'CSV — tidak terenkripsi';

  @override
  String get exportCsvDesc =>
      'Sebagian besar aplikasi bisa mengimpornya, seperti Pengelola Sandi Google, Bitwarden, Proton Pass, dan 1Password. File tidak terenkripsi; hapus setelah selesai.';

  @override
  String get exportFilePassword => 'Sandi file';

  @override
  String get exportFilePasswordAgain => 'Sandi file (ulangi)';

  @override
  String get exportFilePasswordHint =>
      'Sandi ini diperlukan untuk membuka file. MÜHÜR tidak menyimpannya; jika lupa, file tidak bisa dibuka.';

  @override
  String get exportCsvWarn =>
      'File ini tidak akan terenkripsi. Siapa pun yang membukanya bisa melihat semua sandi Anda.';

  @override
  String get exportCsvAgree =>
      'Saya mengerti; keamanan file ini tanggung jawab saya.';

  @override
  String get exportWorking => 'Menyiapkan file…';

  @override
  String get exportSaved => 'File disimpan.';

  @override
  String get exportFailed => 'File tidak dapat dibuat.';

  @override
  String get exportEmpty => 'Tidak ada entri untuk diekspor.';

  @override
  String get importHowKeepass =>
      'KeePass / KeePassXC: pilih file .kdbx Anda dan masukkan sandi database. Database yang memerlukan file kunci tidak didukung.';

  @override
  String get importKdbxTitle => 'Database KeePass';

  @override
  String get importKdbxBody =>
      'File ini terenkripsi. Masukkan sandi utama database KeePass. File yang dibuat dengan setelan kuat bisa memerlukan hingga satu menit untuk dibuka.';

  @override
  String get importKdbxPassword => 'Sandi database';

  @override
  String get importKdbxWrong =>
      'Sandi salah, atau database memerlukan file kunci.';

  @override
  String get importKdbxFailed => 'File KeePass ini tidak dapat dibuka.';

  @override
  String get importKdb1 =>
      'Format lama KeePass 1 (.kdb) tidak didukung. Simpan file sebagai .kdbx di KeePass, lalu coba lagi.';

  @override
  String get importOpening => 'Membuka file… Ini mungkin perlu waktu.';

  @override
  String get rn130 =>
      '• Impor (Pro): pindahkan entri sekaligus dari Pengelola Sandi Google, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass, dan lainnya, atau dari daftar di Catatan atau WhatsApp. Anda meninjau entri terlebih dahulu.\n• Ekspor (Pro): simpan entri ke file KeePass terenkripsi (.kdbx) atau file CSV yang bisa dibaca aplikasi lain.\n• Keduanya ada di Pengaturan → Cadangan.';

  @override
  String get rn140 =>
      '• Isi otomatis lebih mulus: saat Anda mengetuk kolom masuk, MÜHÜR terbuka sebagai kartu kecil di atas aplikasi yang sedang dipakai, jadi Anda tidak perlu keluar dari aplikasi.\n• Buka kunci biometrik terbuka sendiri, dan jika hanya ada satu kecocokan yang jelas, nama pengguna dan kata sandi langsung terisi.\n• Pengaturan baru “Sesi isi otomatis” (Pengaturan → Keamanan): setelah membuka kunci, MÜHÜR dapat mengisi lagi selama 30 dtk, 1 mnt, atau 5 mnt tanpa bertanya. Bawaan: mati.';
}
