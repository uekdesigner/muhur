// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'MÜHÜR';

  @override
  String get catBanks => 'Bankalar';

  @override
  String get catWebsites => 'Web Siteleri';

  @override
  String get catEmails => 'E-postalar';

  @override
  String get catSocial => 'Sosyal Medya';

  @override
  String get catBusiness => 'İş';

  @override
  String get catOther => 'Diğer';

  @override
  String get setupTitle => 'Ana parola oluştur';

  @override
  String get setupInfo =>
      'Bu parola kurtarılamaz. Unutursanız verileriniz asla açılamaz.';

  @override
  String get masterPassword => 'Ana parola';

  @override
  String get confirmPassword => 'Parolayı doğrula';

  @override
  String get changeMasterPassword => 'Ana parolayı değiştir';

  @override
  String get currentPassword => 'Mevcut parola';

  @override
  String get newPassword => 'Yeni parola';

  @override
  String get newPasswordSame => 'Yeni parola mevcut paroladan farklı olmalı.';

  @override
  String get change => 'Değiştir';

  @override
  String get masterPasswordChanged => 'Ana parola değiştirildi.';

  @override
  String get changePasswordFailed =>
      'Parola değiştirilemedi. Lütfen tekrar deneyin.';

  @override
  String get passwordTooShort => 'En az 8 karakter kullanın.';

  @override
  String get passwordNeedsMix => 'Küçük harf, büyük harf ve rakam kullanın.';

  @override
  String get reqLength => 'En az 8 karakter';

  @override
  String get reqLower => 'Küçük harf';

  @override
  String get reqUpper => 'Büyük harf';

  @override
  String get reqDigit => 'Rakam';

  @override
  String get reqSpecial => 'Özel karakter (!@#...) – isteğe bağlı';

  @override
  String get reqOptional => 'isteğe bağlı';

  @override
  String get passwordsDontMatch => 'Parolalar eşleşmiyor.';

  @override
  String get createVault => 'Oluştur';

  @override
  String get unlock => 'Aç';

  @override
  String get wrongPassword => 'Ana parola yanlış.';

  @override
  String lockedOut(int seconds) {
    return 'Çok fazla deneme. $seconds saniye sonra tekrar deneyin.';
  }

  @override
  String get enableBiometricsQ => 'Biyometrik kilit açma etkinleştirilsin mi?';

  @override
  String get enable => 'Etkinleştir';

  @override
  String get notNow => 'Şimdi değil';

  @override
  String get biometricReason => 'MÜHÜR\'ün kilidini aç';

  @override
  String get lockNow => 'Kilitle';

  @override
  String get all => 'Tümü';

  @override
  String get noEntries => 'Henüz kayıt yok';

  @override
  String get searchHint => 'Başlık, alan adı, etiket ara';

  @override
  String get addEntry => 'Kayıt ekle';

  @override
  String get editEntry => 'Kaydı düzenle';

  @override
  String get title => 'Başlık';

  @override
  String get category => 'Kategori';

  @override
  String get domain => 'Alan adı (örn. example.com)';

  @override
  String get tags => 'Etiket';

  @override
  String get fields => 'Alanlar';

  @override
  String get addField => 'Alan ekle';

  @override
  String get typeText => 'Metin';

  @override
  String get sensitive => 'Değeri gizle';

  @override
  String get save => 'Kaydet';

  @override
  String get delete => 'Sil';

  @override
  String get moveToTrash => 'Çöpe at';

  @override
  String get trash => 'Çöp kutusu';

  @override
  String get trashKeepFor => 'Çöpte saklama süresi';

  @override
  String get trashHint =>
      'Silinen kayıtlar şifreli olarak çöp kutusunda kalır ve geri alınabilir. Bu kadar gün sonra, kasa bir sonraki açıldığında kalıcı olarak silinir. Süreyi kısaltmak daha eski kayıtları da çöp kutusundan kaldırır. Çöp kutusunu boşaltmak geri alınamaz.';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
    );
    return '$_temp0';
  }

  @override
  String get openTrash => 'Çöp';

  @override
  String get trashEmpty => 'Çöp kutusu boş.';

  @override
  String get restore => 'Geri al';

  @override
  String get deleteForever => 'Kalıcı sil';

  @override
  String get deleteForeverConfirm =>
      'Bu kayıt kalıcı olarak silinsin mi? Bu işlem geri alınamaz.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün kaldı',
    );
    return '$_temp0';
  }

  @override
  String get emptyTrashNow => 'Çöpü boşalt';

  @override
  String emptyTrashConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıt',
    );
    return 'Çöp kutusundaki $_temp0 kalıcı olarak silinsin mi? Bu işlem geri alınamaz.';
  }

  @override
  String get cancel => 'İptal';

  @override
  String get deleteConfirm =>
      'Bu kayıt çöp kutusuna taşınsın mı? Çöp kutusu boşaltılana kadar geri alabilirsiniz.';

  @override
  String get titleRequired => 'Başlık gerekli.';

  @override
  String get fieldUsername => 'Kullanıcı adı';

  @override
  String get fieldPassword => 'Parola';

  @override
  String get fieldIban => 'IBAN';

  @override
  String get fieldNote => 'Notlar';

  @override
  String get copy => 'Kopyala';

  @override
  String get settings => 'Ayarlar';

  @override
  String get settingsSecurity => 'Güvenlik';

  @override
  String get settingsBackup => 'Yedek';

  @override
  String get settingsGeneral => 'Genel';

  @override
  String get settingsAbout => 'Hakkında';

  @override
  String get autoLock => 'Otomatik kilit';

  @override
  String get immediately => 'Anında';

  @override
  String get copyTimer => 'Kopyalama süresi';

  @override
  String get copyTimerHint =>
      'Kopyalanan veri bu süre sonunda panodan silinir ve o zamana kadar kasa açık kalır.';

  @override
  String secondsShort(int seconds) {
    return '$seconds sn';
  }

  @override
  String get biometricUnlock => 'Biyometrik';

  @override
  String get generator => 'Üretici';

  @override
  String get generate => 'Üret';

  @override
  String get length => 'Uzunluk';

  @override
  String get lowercase => 'Küçük harf (a-z)';

  @override
  String get uppercase => 'Büyük harf (A-Z)';

  @override
  String get digits => 'Rakam (0-9)';

  @override
  String get symbols => 'Sembol (!@#...)';

  @override
  String get avoidAmbiguous => 'Benzer karakter yok (O/0, l/1)';

  @override
  String get regenerate => 'Yenile';

  @override
  String get usePassword => 'Kullan';

  @override
  String get strengthWeak => 'Zayıf';

  @override
  String get strengthFair => 'Orta';

  @override
  String get strengthGood => 'İyi';

  @override
  String get strengthStrong => 'Güçlü';

  @override
  String get scan => 'Tara';

  @override
  String get scanHint =>
      'Kamerayı metnin üzerinde sabit tutun. IBAN modunda otomatik algılanır.';

  @override
  String get scanning => 'Taranıyor...';

  @override
  String get ibanCorrected =>
      'OCR hatasından sonra düzeltilmiş olabilir. Dikkatle kontrol edin.';

  @override
  String get cameraError =>
      'Kamera kullanılamıyor. Kamera iznini kontrol edin.';

  @override
  String get editBeforeUse => 'Kontrol et, gerekirse düzenle';

  @override
  String get useValue => 'Kullan';

  @override
  String get scanIsThis => 'Bu mu?';

  @override
  String get scanNo => 'Hayır';

  @override
  String get scanYes => 'Evet';

  @override
  String get brandName => 'MÜHÜR';

  @override
  String get brandSubtitle => 'Parola Yöneticisi';

  @override
  String get tagline =>
      'Dijital verilerini MÜHÜR\'le.\nSunucu yok. Yalnızca siz ve verileriniz.\nDijital hafızanızın en güvenli kilidini MÜHÜR\'le.';

  @override
  String get login => 'GİRİŞ';

  @override
  String get infoTitle => 'MÜHÜR Hakkında';

  @override
  String get infoBody =>
      'MÜHÜR, parolalarınızı yalnızca bu cihazda şifreli olarak saklar. Hesap ve sunucu yoktur.\n\nAna parolanız kurtarılamaz. Unutursanız verileriniz açılamaz, bu yüzden şifreli bir yedek tutun.';

  @override
  String get understandNoRecovery =>
      'Unutulan ana parolanın kurtarılamayacağını anlıyorum.';

  @override
  String get close => 'Kapat';

  @override
  String get language => 'Dil';

  @override
  String get languageSystem => 'Sistem varsayılanı';

  @override
  String get sectionLanguage => 'DİL';

  @override
  String get sectionExperience => 'DENEYİM';

  @override
  String get sectionAppearance => 'GÖRÜNÜM';

  @override
  String get panelDarkness => 'Panel koyuluğu';

  @override
  String get panelDarknessDesc =>
      'Panelleri ve kartları az ya da çok saydam yapar';

  @override
  String get backgroundTitle => 'Arka plan';

  @override
  String get backgroundDim => 'Karartma';

  @override
  String get backgroundDimDesc => 'Arka plan görselini koyulaştırır veya açar';

  @override
  String get bgBronze => 'Bronz';

  @override
  String get bgEmber => 'Kor';

  @override
  String get bgSapphire => 'Safir';

  @override
  String get bgObsidian => 'Obsidyen';

  @override
  String get bgLumen => 'Lümen';

  @override
  String get smartGuide => 'Akıllı ipuçları';

  @override
  String get smartGuideDesc =>
      'Bir özelliği ilk kullandığınızda kısa ipuçları gösterir';

  @override
  String get haptics => 'Titreşim';

  @override
  String get hapticsDesc =>
      'Parmak izi ile açarken ve kopyalarken kısa titreşim verir';

  @override
  String get reduceAnimations => 'Animasyon kapalı';

  @override
  String get reduceAnimationsDesc =>
      'Uygulamadaki tüm animasyonları kapatır: yardım simgesinin sallanması ve parlaması, yardım menüsü, sayfa geçişleri, diyaloglar ve tarayıcı çizgisi. Yavaş cihazlarda ve harekete duyarlı kişiler için faydalıdır.';

  @override
  String get resetTips => 'İpuçlarını sıfırla';

  @override
  String get resetTipsDesc =>
      'Yardım animasyonunu ve tüm ipuçlarını yeniden göster';

  @override
  String get tipsResetDone => 'İpuçları yeniden gösterilecek';

  @override
  String get tipLongPress =>
      'İpucu: Bir kaydı seçmek için uzun basın, ardından birden fazlasını aynı anda silin.';

  @override
  String get statTotal => 'Toplam';

  @override
  String get statReused => 'Tekrar';

  @override
  String get planFree => 'ÜCRETSİZ';

  @override
  String get screenshotAllow => 'Ekran görüntüsüne izin ver';

  @override
  String get screenshotAllowHint =>
      'Ekran koruması aşağıda ayarlanan süre boyunca kapatılır, sonra otomatik olarak yeniden açılır.';

  @override
  String get backupSection => 'ŞİFRELİ YEDEK';

  @override
  String get backupExport => 'Yedek oluştur';

  @override
  String get backupExportDesc =>
      'Çöp kutusu dahil tüm kayıtları yedek parolasıyla korunan bir dosyaya kaydeder. Dosyayı güvenli bir yerde saklayın.';

  @override
  String get backupImport => 'Geri yükle';

  @override
  String get backupImportDesc =>
      'Yedek dosyasındaki kayıtları ekler. Mevcut kayıtlar asla üzerine yazılmaz veya silinmez.';

  @override
  String get backupPasswordTitle => 'Yedek parolası';

  @override
  String get backupPasswordInfo =>
      'Bu parola yedek dosyasını korur. Ana parolanızdan farklı olabilir. Unutursanız yedek açılamaz.';

  @override
  String get backupEnterPassword => 'Yedek parolasını girin';

  @override
  String get backupContinue => 'İleri';

  @override
  String get backupSaved => 'Yedek kaydedildi';

  @override
  String get backupFailed => 'Yedek oluşturulamadı';

  @override
  String backupRestored(int added, int skipped) {
    return '$added eklendi, $skipped zaten vardı';
  }

  @override
  String get backupWrongPassword => 'Yedek parolası yanlış';

  @override
  String get backupInvalidFile => 'Bu geçerli bir MÜHÜR yedek dosyası değil';

  @override
  String get backupReminderTitle => 'Yedek hatırlatıcı';

  @override
  String get backupReminderDesc =>
      'Son yedeğiniz bundan eskiyse ana ekranda hatırlatır. Kapatmak için 0 yapın.';

  @override
  String get backupReminderOff => 'Kapalı';

  @override
  String get backupReminderNever =>
      'Henüz yedek almadınız. Parolalarınızı kaybetmemek için şimdi yedekleyin.';

  @override
  String backupReminderAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Son yedeğiniz $days gün önceydi.',
    );
    return '$_temp0';
  }

  @override
  String get backupReminderNow => 'Yedekle';

  @override
  String get backupReminderLater => 'Sonra';

  @override
  String get statusScreenOn =>
      'Ekran koruması açık: ekran görüntüsü ve ekran kaydı engellendi';

  @override
  String get statusScreenOff =>
      'Ekran koruması şimdilik kapalı: ekran görüntüsüne izin var';

  @override
  String get statusBackupNever =>
      'Henüz yedek yok. Ayarlar > Yedek bölümünden oluşturun';

  @override
  String statusBackupOk(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Son yedek: $days gün önce',
      one: 'Son yedek: dün',
      zero: 'Bugün yedeklendi',
    );
    return '$_temp0';
  }

  @override
  String statusBackupOverdue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Yedek gecikti: sonuncusu $days gün önce',
    );
    return '$_temp0';
  }

  @override
  String statusTrash(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Çöp kutusunda $count kayıt',
      zero: 'Çöp kutusu boş',
    );
    return '$_temp0';
  }

  @override
  String get statusBiometricOn => 'Biyometrik kilit açık';

  @override
  String get statusBiometricOff =>
      'Biyometrik kilit kapalı (kurmak için dokunun)';

  @override
  String get helpStatusScreen =>
      'Kalkan simgesi: Ekran koruması (yeşil = açık, soluk = kapalı)';

  @override
  String get helpStatusBackup =>
      'Yedek simgesi: Yedek durumu (yeşil = yeni yedek, soluk = yedek gerekli)';

  @override
  String get helpStatusTrash =>
      'Çöp simgesi: Silinen kayıtlar (rakam = bekleyen kayıt, dokununca açılır)';

  @override
  String get helpStatusBiometric =>
      'Parmak izi simgesi: Biyometrik kilit (yeşil = açık, dokununca ayarlar açılır)';

  @override
  String get helpTitle => 'Yardım';

  @override
  String get helpMenuTitle => 'Nasıl kullanılır?';

  @override
  String get helpAdd => '+ düğmesi: Yeni kayıt ekle';

  @override
  String get helpTap => 'Karta dokun: Ayrıntıları gör';

  @override
  String get helpLongPress => 'Uzun bas: Seç ve sil';

  @override
  String get helpSearch => 'Arama: Hızlıca bul';

  @override
  String get helpCategories => 'Kategoriler: Kayıtları filtrele';

  @override
  String get helpLock => 'Kilit simgesi: Kasayı şimdi kilitle';

  @override
  String get helpSettings => 'Ayarlar: Yedek, otomatik kilit ve daha fazlası';

  @override
  String get helpStats => 'Alt panel: Kasa özeti';

  @override
  String deleteSelectedConfirm(int count) {
    return 'Seçilen $count kayıt çöp kutusuna taşınsın mı?';
  }

  @override
  String get fcBankName => 'Banka Adı';

  @override
  String get fcInternetBankingPassword => 'Bankacılık Parolası';

  @override
  String get fcCardPin => 'Kart PIN\'i';

  @override
  String get fcCardNumber => 'Kart No';

  @override
  String get fcExpiryDate => 'Son Kullanma';

  @override
  String get fcCvv => 'CVV / CVC';

  @override
  String get fcCustomerServiceNo => 'Destek No';

  @override
  String get fcCustomerNoTc => 'Müşteri No / TC';

  @override
  String get fcAccountType => 'Hesap Türü';

  @override
  String get fcPhoneBankingPassword => 'Telefon Parolası';

  @override
  String get fcSwiftBic => 'SWIFT / BIC';

  @override
  String get fcCardStatementDate => 'Ekstre / Son Ödeme';

  @override
  String get fcAccountTitle => 'Hesap Adı';

  @override
  String get fcEmailAddress => 'E-posta';

  @override
  String get fcRecoveryEmail => 'Kurtarma E-postası';

  @override
  String get fcRecoveryPhone => 'Kurtarma Telefonu';

  @override
  String get fc2faBackupCodes => '2FA / Yedek Kodlar';

  @override
  String get fcSecurityQA => 'Güvenlik Sorusu';

  @override
  String get fcPasswordChangeDate => 'Parola Değişimi';

  @override
  String get fcPlatformTitle => 'Platform / Ad';

  @override
  String get fcUsernameProfileId => 'Kullanıcı Adı / Profil ID';

  @override
  String get fcRegisteredEmail => 'Kayıtlı E-posta';

  @override
  String get fcRegisteredPhone => 'Kayıtlı Telefon';

  @override
  String get fcProfileUrl => 'Profil URL';

  @override
  String get fcAccountTypeStatus => 'Hesap Türü / Durum';

  @override
  String get fcLinkedMainAccount => 'Bağlı Hesap';

  @override
  String get fc2faSecretKey => '2FA Gizli Anahtar';

  @override
  String get fcServiceName => 'Kurum';

  @override
  String get fcCompanyName => 'Şirket Adı';

  @override
  String get fcCorporateUserId => 'Kullanıcı Adı / Kurum ID';

  @override
  String get fcPanelUrl => 'Panel URL';

  @override
  String get fcDepartmentPosition => 'Departman / Görev';

  @override
  String get fcLicenseCode => 'Müşteri / Lisans';

  @override
  String get fcSupportContact => 'Destek Kişisi';

  @override
  String get fcSiteName => 'Site Adı';

  @override
  String get fcWebAddress => 'Web URL';

  @override
  String get fcUsernameEmail => 'Kullanıcı Adı / E-posta';

  @override
  String get pickFieldTitle => 'Alan seç';

  @override
  String get generatorSettings => 'Üretici ayarları';

  @override
  String get saveAndExit => 'Kaydet ve çık';

  @override
  String get customField => 'Özel alan';

  @override
  String get customFieldName => 'Alan adı';

  @override
  String get customFieldType => 'Alan türü';

  @override
  String get customTypeText => 'Metin';

  @override
  String get customTypeNote => 'Not';

  @override
  String get customTypePassword => 'Parola';

  @override
  String get customTypeDate => 'Tarih';

  @override
  String get customTypePhone => 'Telefon';

  @override
  String get orphanVaultTitle => 'Eski kasa bulundu';

  @override
  String get orphanVaultBody =>
      'Bu cihazda önceden kalma bir kasa dosyası var, ancak anahtarları okunamadığı için açılamıyor. Devam ederseniz bu eski veriler silinir. Yedeğiniz varsa yeni bir kasa oluşturup ardından yedeği geri yükleyin.';

  @override
  String get orphanVaultReplace => 'Sil ve devam et';

  @override
  String get forgotOldPassword => 'Mevcut parolamı hatırlamıyorum';

  @override
  String get useCurrentPassword => 'Bunun yerine mevcut parolamı kullan';

  @override
  String get forgotPasswordBioHint =>
      'Yeni bir ana parola belirlemek için parmak izinizle onaylayın. Kayıtlarınız olduğu gibi kalır.';

  @override
  String get bioConfirmFailed =>
      'Biyometrik onay başarısız oldu veya iptal edildi.';

  @override
  String get biometricChangedBody =>
      'Parmak izi veya yüz ayarlarınız değiştiği için güvenliğiniz adına biyometrik giriş kapatıldı.';

  @override
  String get limitReachedTitle => 'Ücretsiz sınıra ulaşıldı';

  @override
  String limitReachedBody(int count) {
    return 'Ücretsiz sürümde her kategoride en fazla $count kayıt tutulabilir. Sınırsız kayıt için bir kaydı silin veya Pro\'ya geçin.';
  }

  @override
  String get scanLimitTitle => 'Ücretsiz taramalar bitti';

  @override
  String scanLimitBody(int count) {
    return '$count ücretsiz tarama hakkınızı kullandınız. Sınırsız tarama için Pro\'ya geçin.';
  }

  @override
  String backupRestoreLimited(int added, int limited) {
    return '$added eklendi, $limited geri yüklenmedi (ücretsiz sınıra ulaşıldı). Yedek dosyanız değişmedi.';
  }

  @override
  String get aboutProtectionTitle => 'Verileriniz nasıl korunur';

  @override
  String get aboutProtectionBody =>
      'Kaydettiğiniz her şey bu telefonda güçlü bir şifrelemeyle kilitlenir. Kilidi yalnızca ana parolanız açar; parolanız hiçbir yerde, MÜHÜR\'ün kendisinde bile saklanmaz. O olmadan veriler okunamaz.';

  @override
  String get aboutOfflineTitle => 'İnternetsiz çalışır';

  @override
  String get aboutOfflineBody =>
      'MÜHÜR internete hiç bağlanmaz. Hesap, sunucu ya da bulut yoktur. Parolalarınız, siz kendiniz şifreli bir yedek ya da Excel dosyası olarak dışa aktarmadıkça bu telefondan çıkmaz.';

  @override
  String get aboutRights => 'Tüm hakları saklıdır.';

  @override
  String statusClipboard(int seconds) {
    return 'Pano $seconds sn sonra temizlenecek. Hemen temizlemek için dokunun.';
  }

  @override
  String get helpStatusClipboard =>
      'Pano simgesi: Kopyalanan değer (rakam = silinmeye kalan saniye, dokununca hemen silinir)';

  @override
  String aboutVersionLine(String version) {
    return 'Sürüm $version';
  }

  @override
  String get aboutReleaseNotes => 'Sürüm notları';

  @override
  String get aboutHowTitle => 'Nasıl çalışır';

  @override
  String get aboutStoryTitle => 'MÜHÜR\'ün hikâyesi';

  @override
  String get aboutDeveloperTitle => 'Geliştirici hakkında';

  @override
  String get aboutPrivacySection => 'GİZLİLİK POLİTİKASI';

  @override
  String get aboutPermissionsTitle => 'İzinler ve veriler';

  @override
  String get aboutSupportSection => 'DESTEK';

  @override
  String get aboutRate => 'Google Play\'de değerlendir';

  @override
  String get aboutRateDesc => 'Mağaza sayfasında puan verin veya yorum bırakın';

  @override
  String get aboutInBrief => 'Kısaca';

  @override
  String get aboutTechnical => 'Teknik ayrıntı';

  @override
  String get aboutProtectionTech =>
      '• Kasa, rastgele üretilen 256 bitlik bir anahtarla şifrelenir. Bu anahtar, ana parolanızdan Argon2id (32 MiB bellek, 3 tur) ile türetilen anahtarla AES-256-GCM kullanılarak mühürlenir. Anahtar türetme ayarları mühre bağlıdır; değiştirilirse fark edilir.\n• Veritabanı SQLCipher ile şifrelenir; anahtarı kasa anahtarından HKDF-SHA256 ile türetilir.\n• Hassas alanlar ayrıca AES-256-GCM ile şifrelenir ve ait oldukları kayda ve alana bağlanır.\n• 5 yanlış parolanın ardından uygulama 30 saniye bekletir; süre her seferinde ikiye katlanarak en çok 1 saate çıkar. Telefonun saatini değiştirmek bekleme süresini kısaltmaz.\n• Biyometrik açma yalnızca güçlü (Class 3) biyometriyi kabul eder; yeni bir parmak izi veya yüz eklenirse kendiliğinden kapanır. Çoğu telefonda yüz tanıma bu düzeye ulaşmadığından genellikle yalnızca parmak izi kullanılabilir.\n• Ekran görüntüsü ve ekran kaydı engellenir, uygulamadan çıkınca kasa kilitlenir, kopyalanan değerler hassas olarak işaretlenir ve kendiliğinden silinir.';

  @override
  String get aboutOfflineTech =>
      '• Uygulamanın yayın sürümünde internet ve ağ izni yoktur; bir kütüphane istese bile kaldırılır.\n• Bulut yedeği ve cihazdan cihaza aktarım kapalıdır; uygulamanın verileri telefondan kopyalanmaz.\n• Metin tanıma, uygulamanın içinde gelen bir modelle telefonda çalışır; kamera görüntüleri bellekte işlenir ve kaydedilmez.\n• Veriler telefondan yalnızca sizin dışa aktarmanızla çıkar: şifreli bir yedek dosyası ya da güvenliği sizin sorumluluğunuzda olan şifresiz bir Excel dosyası olarak.';

  @override
  String get aboutPermissionsBody =>
      'MÜHÜR kişisel veri toplamaz, reklam göstermez, analiz aracı kullanmaz ve hiçbir şeyi kimseyle paylaşmaz. Yalnızca kamera (metin taramak için) ve biyometri (kilidi açmak için) izni ister. Abonelikleri Google Play yönetir; uygulama ödeme bilgilerinizi görmez. Uygulamayı silmek tüm verilerini de siler. Silmeden önce kayıtlarınızı Excel\'e aktarabilirsiniz; bu dosyanın güvenliği sizin sorumluluğunuzdadır.';

  @override
  String get aboutPermissionsTech =>
      '• Kamera: yalnızca tarayıcı açıkken kullanılır; fotoğraf kaydedilmez, ses kaydı yapılmaz.\n• Biyometri: parmak izinizi veya yüzünüzü telefonun sistem penceresi doğrular; MÜHÜR bu verileri hiç almaz.\n• Dosyalar: yalnızca bir yedeği veya Excel dosyasını kaydetmek ya da açmak için konum seçtiğinizde erişilir.\n• Hesap, sunucu, izleme veya reklam kimliği yoktur.\n• Uygulamanın indirilmesi ve abonelik satın alımı Google Play tarafından, Google\'ın kendi gizlilik politikasına göre yürütülür.';

  @override
  String get how1T => 'Kasa ve ana parola';

  @override
  String get how1B =>
      'Her şey bu telefonda şifreli bir kasada durur. Kasayı yalnızca ana parolanız açar. Parola kurtarılamaz; hatırlayacağınız bir parola seçin ve yedek alın.';

  @override
  String get how2T => 'Kayıtlar ve kategoriler';

  @override
  String get how2B =>
      'Kategoriler sabittir: Bankalar, Web Siteleri, E-postalar, Sosyal Medya, İş ve Diğer. + düğmesiyle kayıt eklerken kategorisini seçersiniz; kategori o kayda uygun hazır alanları getirir. Yeni kategori eklenemez, ancak \"Alan ekle\" ile kayda alan ekleyebilirsiniz: listeden bir alan seçin ya da adını kendiniz verdiğiniz bir \"Özel alan\" oluşturun.';

  @override
  String get how3T => 'Güvenli kopyalama';

  @override
  String get how3B =>
      'Bir alanı kopyalamak için dokunun. Pano, ayarladığınız süre sonunda kendiliğinden temizlenir. Ana ekrandaki pano simgesi geri sayar; dokunursanız hemen temizler.';

  @override
  String get how4T => 'Kamerayla tarama';

  @override
  String get how4B =>
      'IBAN\'ı veya metni elle yazmak yerine kamerayı karta ya da belgeye tutun. Kaydetmeden önce sonucu kontrol edin.';

  @override
  String get how5T => 'Çöp kutusu';

  @override
  String get how5B =>
      'Silinen kayıtlar şifreli hâlde çöp kutusunda bekler ve ayarladığınız süre dolana kadar geri alınabilir.';

  @override
  String get how6T => 'Yedekleme ve geri yükleme';

  @override
  String get how6B =>
      'Kendi parolası olan şifreli bir yedek dosyası oluşturun ve güvenli bir yerde saklayın. Geri yükleme yalnızca kayıt ekler; mevcut kayıtların üzerine asla yazmaz.';

  @override
  String get how7T => 'Kilit ve biyometri';

  @override
  String get how7B =>
      'Uygulamadan çıktığınızda kasa kendiliğinden kilitlenir. Biyometriyi açarsanız parmak izinizle (destekleyen telefonlarda yüzünüzle de) açabilirsiniz.';

  @override
  String get storyBody =>
      'Her büyük buluş, insanın kendi hayatındaki ufak bir çıkmazı çözme çabasıyla başlar. MÜHÜR\'ün hikâyesi de tam olarak böyle: dijital dünyanın karmaşası içinde kaybolan hafızanın ve \"kendine ait olanı koruma\" içgüdüsünün doğurduğu samimi ama güçlü bir yolculuk.\n\nHer şey, unutulan tek bir şifrenin yarattığı o can sıkıcı duraklamayla başladı. MÜHÜR\'ü yabancı bulut sunucularına bağımlı kalmadan, yalnızca kendi cihazımda çalışan kişisel bir sığınak olarak tasarladım. Zamanla fark ettim ki dijital mahremiyetini geri isteyen tek kişi ben değilim.\n\nBugün MÜHÜR, verilerini hiçbir sunucuya emanet etmeden tamamen kendi kontrolünde tutmak isteyen herkes için var.\n\nDijital hafızanın en güvenli kilidini MÜHÜR\'le.';

  @override
  String get devBody =>
      'MÜHÜR, UEK DESIGNER\'ın bağımsız bir projesidir; Türkiye\'de tasarlanıp geliştirilmektedir. MÜHÜR\'ü kullandığınız için teşekkürler.';

  @override
  String get rn100 =>
      '• İlk sürüm.\n• Ana parolayla açılan, telefonda şifreli kasa (Argon2id + AES-256).\n• Banka, web sitesi, e-posta, sosyal medya ve iş hesapları için hazır alanlar.\n• Güç göstergeli parola üretici.\n• Kamerayla IBAN ve metin tarama.\n• Parmak iziyle açma (destekleyen telefonlarda yüzle).\n• Şifreli yedekleme ve geri yükleme.\n• Excel\'e aktarma (şifresiz; sorumluluk kullanıcıya aittir).\n• Kendiliğinden temizlenen çöp kutusu.\n• Tekrar kullanılan parolaları gösteren kasa özeti.\n• İki adımlı doğrulama kodları, QR koduyla ekleme.\n• Parola geçmişi ve kasa sağlığı.\n• Kart bilgisi istemeyen 14 günlük ücretsiz Pro denemesi.\n• Otomatik kilit, ekran koruması ve pano geri sayımı.\n• Tamamen internetsiz çalışır.\n• 18 dil.';

  @override
  String get excelExport => 'Excel\'e aktar';

  @override
  String get excelExportDesc =>
      'Kayıtlarınızın şifresiz .xlsx dosyası; örneğin uygulamayı silmeden önce';

  @override
  String get excelExportWarnTitle => 'Şifresiz dışa aktarma';

  @override
  String get excelExportWarn =>
      'Excel dosyası ŞİFRELENMEZ. Dosyayı ele geçiren herkes tüm parolalarınızı okuyabilir. Dosyayı nerede sakladığınız, kimle paylaştığınız ve işiniz bitince silmeniz tamamen sizin sorumluluğunuzdadır. Çöp kutusundaki kayıtlar dahil edilmez.';

  @override
  String get excelExportAgree =>
      'Anladım, dosyanın güvenliği benim sorumluluğumda.';

  @override
  String get excelExportSaved =>
      'Excel dosyası kaydedildi. İşiniz bitince dosyayı silin.';

  @override
  String get excelExportFailed => 'Excel dosyası oluşturulamadı.';

  @override
  String get excelColDomain => 'Alan adı';

  @override
  String get excelColUpdated => 'Son güncelleme';

  @override
  String get how8T => 'Excel\'e aktarma';

  @override
  String get how8B =>
      'Yedek ayarlarındaki \"Excel\'e aktar\", çöp kutusu dışındaki tüm kayıtlarınızı her kategori ayrı bir sayfada olacak şekilde .xlsx dosyasına yazar. Dosya şifrelenmez: ana parolanızla onaylarsınız ve dosyanın güvenliğinin sizin sorumluluğunuzda olduğunu kabul edersiniz. İşiniz bitince dosyayı silin.';

  @override
  String get proFeatureTitle => 'Pro özelliği';

  @override
  String get proFieldsBody =>
      'Kayda ek alan eklemek Pro özelliğidir. Daha önce eklediğiniz alanlar yerinde kalır ve düzenlenebilir.';

  @override
  String get proBiometricBody =>
      'Parmak iziyle açma Pro özelliğidir. Kasayı her zaman ana parolanızla açabilirsiniz.';

  @override
  String get proBackgroundsBody =>
      'Ek arka planlar Pro özelliğidir. Varsayılan arka plan her zaman kullanılabilir.';

  @override
  String bioGraceWarn(String days) {
    return 'Parmak iziyle açma $days daha açık kalacak, sonra kapanacak. Ana parolanızı hatırladığınızdan emin olun. Unuttuysanız Ayarlar\'daki \"Ana parolayı değiştir\" ile parmak izinizle yeni bir ana parola belirleyin.';
  }

  @override
  String get genNewPassword => 'Yeni parola oluştur';

  @override
  String fieldRemoved(String label) {
    return '\"$label\" kaldırıldı';
  }

  @override
  String get undo => 'Geri al';

  @override
  String get proStatusActive => 'Pro aboneliğiniz etkin';

  @override
  String proStatusTrial(String days) {
    return 'Ücretsiz deneme: $days kaldı';
  }

  @override
  String get proStatusFree => 'Ücretsiz plan';

  @override
  String get proTrialInfo =>
      'Deneme bitince kendiliğinden ücretsiz plana geçersiniz. Kart bilgisi istenmez, hiçbir şey silinmez.';

  @override
  String get proFeatEntries => 'Sınırsız kayıt';

  @override
  String get proFeatEntriesDesc => 'Ücretsizde her kategoride 3';

  @override
  String get proFeatScan => 'Sınırsız kamerayla tarama';

  @override
  String get proFeatScanDesc =>
      'Kart, IBAN, QR, not ve daha fazlası · ücretsizde 3 deneme';

  @override
  String get proFeatFields => 'Ek ve özel alanlar';

  @override
  String get proFeatFieldsDesc => 'Kayda ihtiyacınız olan her alanı ekleyin';

  @override
  String get proFeatBio => 'Parmak iziyle açma';

  @override
  String get proFeatBioDesc => 'Kasayı tek dokunuşla açın';

  @override
  String get proFeatBg => 'Tüm arka planlar';

  @override
  String get proFeatBgDesc => '5 arka planın hepsi';

  @override
  String get proFeatHealth => 'Kasa sağlığı';

  @override
  String get proFeatHealthDesc =>
      'Hangi parolaların zayıf ya da tekrar ettiğini görün, dokununca kayda gidin';

  @override
  String get proFeatTotp => 'İki adımlı doğrulama kodları';

  @override
  String get proFeatTotpDesc => 'Kodlar internetsiz, kasanın içinde üretilir';

  @override
  String get proFeatHistory => 'Parola geçmişi';

  @override
  String get proFeatHistoryDesc =>
      'Eski parolalar saklanır, gerektiğinde geri bakarsınız';

  @override
  String get proYearly => 'Yıllık';

  @override
  String get proMonthly => 'Aylık';

  @override
  String get proPerYear => '/ yıl';

  @override
  String get proPerMonth => '/ ay';

  @override
  String get proBestValue => 'En avantajlı';

  @override
  String get proSubscribe => 'Abone ol';

  @override
  String get proRestore => 'Satın alımı geri yükle';

  @override
  String get proManage => 'Aboneliği yönet';

  @override
  String get proFinePrint =>
      'Ödeme Google Play üzerinden alınır. Abonelik siz iptal edene kadar kendiliğinden yenilenir; istediğiniz zaman Google Play\'den iptal edebilirsiniz. Abonelik biterse kayıtlarınız silinmez.';

  @override
  String get proComingSoon =>
      'Satın alma, MÜHÜR Google Play\'de yayınlandığında açılacak.';

  @override
  String get proSeePlans => 'Pro\'yu incele';

  @override
  String get proHealthBody =>
      'Hangi kayıtlarda zayıf ya da tekrar eden parola olduğunu görmek Pro özelliğidir. Sayılar her zaman görünür.';

  @override
  String get healthWeakHint =>
      'Kısa ya da tahmin edilmesi kolay. Parola oluşturucuyla değiştirin.';

  @override
  String get healthReusedHint =>
      'Aynı parola birden çok kayıtta kullanılıyor. Biri sızarsa diğerleri de risk altında olur.';

  @override
  String get healthFairHint =>
      'Kabul edilebilir, ama daha uzun ve karışık olabilir.';

  @override
  String get healthAllGood =>
      'Zayıf ya da tekrar eden parola yok. Kasanız sağlıklı.';

  @override
  String get proHistoryBody =>
      'Bir parolanın eski değerlerini görmek Pro özelliğidir. Pro\'dayken değiştirdiğiniz parolalar burada saklanır.';

  @override
  String get historyEmpty =>
      'Bu parola henüz değiştirilmedi. Değiştirdiğinizde eski değeri burada görünür.';

  @override
  String get historyNote =>
      'Her parola alanının son 10 değeri, kasanın geri kalanı gibi şifreli saklanır. Parola geçmişi yedeklere dahil edilmez.';

  @override
  String get historyClearQ =>
      'Bu alanın parola geçmişini silmek için sil düğmesine bir kez daha dokunun.';

  @override
  String get totpHint => 'Kurulum anahtarı veya otpauth:// bağlantısı';

  @override
  String get totpInvalid =>
      'Bu anahtar geçerli değil. Sitenin verdiği kurulum anahtarını yapıştırın.';

  @override
  String get qrScan => 'QR kodu tara';

  @override
  String get qrScanHint =>
      'Sitenin iki adımlı doğrulama kurulumunda gösterdiği QR kodu kameraya tutun.';

  @override
  String get qrNot2fa => 'Bu QR kodu bir 2FA kurulum kodu değil.';

  @override
  String get qrMigration =>
      'Bu, Google Authenticator\'ın aktarma kodu. Bunun yerine her sitenin kendi kurulum QR kodunu tarayın.';

  @override
  String get totpEmpty => 'Henüz anahtar yok. Eklemek için QR kodunu tarayın.';

  @override
  String get how9T => 'İki adımlı doğrulama (2FA)';

  @override
  String get how9B =>
      'Kayıtta \"Alan ekle\" düğmesine dokunup \"2FA Gizli Anahtar\" alanını seçin. Sitenin 2FA kurulumunda gösterdiği QR kodu alanın yanındaki simgeyle tarayın ya da kurulum anahtarını yapıştırın. Alanı boş kaydederseniz kayıt detayında durur; QR kodu oradan da tarayabilirsiniz. Detayda 6 haneli kod ve kalan süre görünür; kodu kopyalayıp sitede girin. Kodlar internetsiz, telefonun saatine göre üretilir; saat yanlışsa kodlar tutmaz. Pro bitse de mevcut kodlar çalışmaya devam eder.';

  @override
  String get how10T => 'Parola geçmişi ve kasa sağlığı';

  @override
  String get how10B =>
      'Pro\'da bir parolayı değiştirdiğinizde eskisi şifreli olarak saklanır; kayıt detayındaki geçmiş simgesi son 10 değeri gösterir. Ana ekrandaki özet panelinin kalkan simgesi kasa sağlığını açar: zayıf ve tekrar kullanılan parolalar listelenir, birine dokununca o kayda gidersiniz.';

  @override
  String get how11T => 'Pro ve deneme süresi';

  @override
  String get how11B =>
      'İlk kurulumdan sonra 14 gün boyunca tüm Pro özellikleri ücretsizdir; kart bilgisi istenmez. Deneme bitince ücretsiz plana geçersiniz: her kategoride en çok 3 kayıt ve toplam 3 kamerayla tarama hakkı. Hiçbir şey silinmez, mevcut 2FA kodları çalışmaya devam eder ve parmak iziyle açma 7 gün daha açık kalır. Pro özelliklerini köşelerindeki küçük PRO etiketinden tanıyabilirsiniz.';

  @override
  String get showValue => 'Göster';

  @override
  String get hideValue => 'Gizle';

  @override
  String get favoriteAdd => 'Favorilere ekle';

  @override
  String get favoriteRemove => 'Favorilerden çıkar';

  @override
  String get proRedeem => 'Hediye kodu kullan';

  @override
  String get proThanks => 'Teşekkürler! MÜHÜR Pro etkin.';

  @override
  String get proPending =>
      'Ödeme onay bekliyor. Tamamlanınca Pro kendiliğinden açılır.';

  @override
  String get proBuyError =>
      'Satın alma tamamlanamadı. Daha sonra tekrar deneyin.';

  @override
  String get proRestoreDone => 'MÜHÜR Pro etkin.';

  @override
  String get proRestoreNone => 'Bu Google hesabında etkin bir Pro bulunamadı.';

  @override
  String get proStoreUnavailable =>
      'Google Play\'e ulaşılamadı. Play Store\'un yüklü ve hesabınızın açık olduğundan emin olun.';

  @override
  String proStatusGift(String days) {
    return 'Hediye Pro: $days kaldı';
  }

  @override
  String get proStatusGiftLife => 'Hediye Pro: süresiz';

  @override
  String get scanCodesTitle => 'Yedek kodları tara';

  @override
  String get scanCodesHint =>
      'Sitenin verdiği yedek kod listesini kameraya tutun. Okunan kodlar burada birikir; hepsi gelince onaylayın.';

  @override
  String scanCodesCount(int count) {
    return 'Okunan kod: $count';
  }

  @override
  String get scanCodesClear => 'Listeyi temizle';

  @override
  String get totpRemoveTitle => '2FA anahtarı silinsin mi?';

  @override
  String get totpRemoveBody =>
      'Sitede iki adımlı doğrulamayı kapatmadıysanız, bu anahtar olmadan o hesaba giremeyebilirsiniz. Önce sitede kapatın ya da yedek kodlarınızın kayıtlı olduğundan emin olun.';

  @override
  String get proBannerTrial => 'Deneme bitince de devam edin';

  @override
  String get proBannerFree => 'Tüm özellikler sınırsız';

  @override
  String proBannerPrice(String yearly, String month) {
    return 'Yıllık $yearly · Aylık $month';
  }

  @override
  String get aboutPolicyLink => 'Gizlilik politikası (web sayfası)';

  @override
  String get aboutTermsLink => 'Kullanım koşulları (web sayfası)';

  @override
  String get scanNoteTitle => 'Metin tara';

  @override
  String get scanNoteHint =>
      'Kamerayı metnin üzerinde yukarıdan aşağıya yavaşça gezdirin. Okunan satırlar burada birikir; bitince onaylayın.';

  @override
  String scanNoteCount(int count) {
    return 'Okunan satır: $count';
  }

  @override
  String whatsNewTitle(String version) {
    return 'Yenilikler · $version';
  }

  @override
  String get rn101 =>
      '• Akıllı tarama: kart numarası, son kullanma tarihi, CVV, telefon, e-posta, web adresi, SWIFT ve müşteri numarası kamerayla doğru biçimde okunur.\n• Not alanına uzun metin tarayabilirsiniz; kayıt adı ve etiketler de taranabilir.\n• Hediye kodları doğrudan Google Play\'de açılır.\n• Pro ekranı yenilendi; fiyatlar daha net.\n• Hakkında bölümüne kullanım koşulları eklendi.\n• Hata düzeltmeleri ve iyileştirmeler.';

  @override
  String get rn102 =>
      '• Tablet ve katlanabilir ekran desteği: geniş ekranlarda uygulama ortada, telefon genişliğinde gösterilir.';

  @override
  String get redeemSteps =>
      'Play Store açılacak.\n1. Sağ üstte profil resminize dokunun.\n2. Ödemeler ve abonelikler → Kod kullan\'ı seçin.\n3. Kodu girip onaylayın, sonra MÜHÜR\'e dönün; Pro kendiliğinden açılır.';

  @override
  String get redeemOpenPlay => 'Play Store\'u aç';

  @override
  String get rn103 =>
      '• Hediye kodu kullanımı kolaylaştı: adımlar gösterilir ve kod doğrudan Play Store içinde kullanılır.';

  @override
  String get afTitle => 'MÜHÜR ile doldur';

  @override
  String get afSearch => 'Kayıt ara';

  @override
  String get afMatches => 'Bu uygulama / site için';

  @override
  String get afAll => 'Tüm kayıtlar';

  @override
  String get afNoLogin => 'Bu kayıtta kullanıcı adı veya şifre yok.';

  @override
  String get afNoVault => 'Önce MÜHÜR\'ü açıp kasanızı oluşturun.';

  @override
  String get afProTitle => 'Otomatik doldurma Pro özelliğidir';

  @override
  String get afProBody =>
      'Uygulamalarda ve tarayıcıda giriş bilgilerinizi tek dokunuşla doldurmak MÜHÜR Pro özelliğidir.';

  @override
  String get afOpenApp => 'MÜHÜR\'ü aç';

  @override
  String get afEmpty => 'Kasanızda henüz kayıt yok.';

  @override
  String get afSettingTitle => 'Otomatik doldurma';

  @override
  String get afSettingHint =>
      'Açınca uygulamalarda ve tarayıcıda giriş alanına dokunduğunuzda “MÜHÜR” önerisi çıkar. Dokunun, kasanızı açın ve kaydı seçin; kullanıcı adı ve şifre yerine yazılır.\n\nChrome\'da ayrıca: Chrome → Ayarlar → Otomatik doldurma hizmetleri → “Başka bir hizmet kullanarak otomatik doldur” seçeneğini açın.';

  @override
  String get afSessionTitle => 'Doldurma oturumu';

  @override
  String get afSessionHint =>
      'Parmak izi, yüz ya da ana parola ile kilidi açtıktan sonra seçilen süre boyunca MÜHÜR tekrar sormadan doldurabilir, süre dolunca kendini kilitler. “Kapalı” her seferinde doğrulama ister. Süre kısaldıkça daha güvenlidir: anahtar yalnızca bellekte tutulur ve süre dolunca silinir.';

  @override
  String get afSessionOff => 'Kapalı';

  @override
  String afSessionMin(int minutes) {
    return '$minutes dk';
  }

  @override
  String get proFeatAutofill => 'Otomatik doldurma';

  @override
  String get proFeatAutofillDesc =>
      'Uygulamalarda ve tarayıcıda tek dokunuşla giriş';

  @override
  String get afSaveTitle => 'MÜHÜR\'e kaydet';

  @override
  String afSaveUpdate(String title) {
    return 'Bu hesap zaten kayıtlı: $title. Kayıtlı şifre yenisiyle güncellensin mi?';
  }

  @override
  String get afSaveUpdateBtn => 'Şifreyi güncelle';

  @override
  String get afSaveOrNew => 'Ya da yeni kayıt olarak ekleyin:';

  @override
  String afSaveSame(String title) {
    return 'Bu bilgiler zaten kayıtlı: $title.';
  }

  @override
  String get afSaveFailed => 'Kaydedilemedi. Lütfen tekrar deneyin.';

  @override
  String get afTotpCopied => '2FA kodu panoya kopyalandı';

  @override
  String get rn110 =>
      '• Otomatik doldurma (Pro): uygulamalarda ve tarayıcıda giriş bilgileriniz tek dokunuşla dolar. Açmak için: Ayarlar → Güvenlik → Otomatik doldurma.\n• MÜHÜR\'de olmayan bir hesaba elle girdiğinizde “MÜHÜR\'e kaydedilsin mi?” diye sorulur; şifre değiştiyse kayıt tek dokunuşla güncellenir.\n• Kayıtta 2FA anahtarı varsa kod, doldurma sırasında panoya kopyalanır.\n• Hediye kodu penceresi sadeleşti.';

  @override
  String get trustedTitle => 'Güvenilir kişiler';

  @override
  String get trustedIntro =>
      'Ana parolanızı unutursanız bir yakınınız (eşiniz, çocuğunuz) kasanızı açmanıza yardım edebilir. İki telefon yan yana getirilir ve QR kodlar okutulur; internet kullanılmaz, ücretsizdir.\n\nYakınınızın telefonunda da MÜHÜR kasası olmalıdır. O, sizin kasanızı tek başına açamaz: sizin telefonunuz da gerekir. Yalnızca tamamen güvendiğiniz kişileri ekleyin.\n\nBu yalnızca bu telefonda geçerlidir. Telefon değiştirirseniz veya uygulamayı yeniden kurarsanız yeniden ekleyin.';

  @override
  String get trustedMine => 'Bana yardım edecek kişiler';

  @override
  String get trustedNoneMine => 'Henüz kimseyi eklemediniz.';

  @override
  String get trustedAdd => 'Güvenilir kişi ekle';

  @override
  String get trustedTheirs => 'Yardım edebileceğim kişiler';

  @override
  String get trustedNoneTheirs => 'Sizde kimsenin kurtarma parçası yok.';

  @override
  String get trustedBecome => 'Güvenilir kişi ol';

  @override
  String get trustedHelp => 'Kurtarmaya yardım et';

  @override
  String get trustedRemove => 'Kaldır';

  @override
  String trustedRemoveMineBody(String name) {
    return '$name artık kasanızı kurtarmanıza yardım edemeyecek. Onun telefonundaki parça işe yaramaz hâle gelir.';
  }

  @override
  String trustedRemoveTheirsBody(String name) {
    return '$name için sakladığınız kurtarma parçası silinecek. $name parolasını unutursa artık yardım edemezsiniz.';
  }

  @override
  String get trustedGuardianName => 'Güvenilir kişinin adı';

  @override
  String get trustedOwnerName => 'Onun ekranında görünecek adınız';

  @override
  String get trustedStep1 =>
      'Güvenilir kişi kendi telefonunda MÜHÜR → Ayarlar → Güvenlik → Güvenilir kişiler → “Güvenilir kişi ol” adımlarını izleyip çıkan QR kodu size göstersin. Sonra aşağıdaki düğmeyle o kodu okutun.';

  @override
  String get trustedScan => 'QR kodu okut';

  @override
  String get trustedStep2 =>
      'Şimdi güvenilir kişi bu QR kodu kendi telefonuyla okutsun. Ardından onun ekranında bir onay kodu çıkacak; eklemeyi bitirmek için o kodu aşağıdaki düğmeyle okutun.';

  @override
  String trustedAdded(String name) {
    return '$name güvenilir kişi olarak eklendi.';
  }

  @override
  String get trustedUnknown =>
      'Bu kod tanınmadı. Doğru ekrandaki QR kodu okuttuğunuzdan emin olup tekrar deneyin.';

  @override
  String get trustedBecomeStep =>
      'Bu QR kodu, sizi güvenilir kişi olarak ekleyen yakınınıza gösterin. Ardından o size bir QR kod gösterecek; aşağıdaki düğmeyle onu okutun.';

  @override
  String get trustedBecomeScanHint => 'Yakınınızın ekranındaki QR kodu okutun';

  @override
  String trustedSaved(String name) {
    return 'Kaydedildi. $name parolasını unutursa artık ona yardım edebilirsiniz.';
  }

  @override
  String get trustedHelpStep1 =>
      'Yakınınız kilit ekranında “Parolamı unuttum” düğmesine dokunup bir QR kod gösterecek. O kodu okutun.';

  @override
  String trustedHelpConfirm(String name) {
    return '$name kasasını açmak istiyor. Bu isteği şu anda yanınızda, kendisi mi yapıyor? Emin değilseniz devam etmeyin.';
  }

  @override
  String trustedHelpStep2(String name) {
    return 'Bu QR kodu $name kendi telefonuyla okutsun. Kod yalnızca o telefonda ve yalnızca bu istek için çalışır.';
  }

  @override
  String get recoverTitle => 'Kasayı kurtar';

  @override
  String get recoverPick => 'Kim yardım edecek?';

  @override
  String recoverStep1(String name) {
    return '$name kendi telefonunda MÜHÜR → Ayarlar → Güvenlik → Güvenilir kişiler → “Kurtarmaya yardım et” adımlarını izleyip bu QR kodu okutsun. Sonra onun ekranındaki QR kodu aşağıdaki düğmeyle okutun.';
  }

  @override
  String get recoverScanHint => 'Güvenilir kişinin ekranındaki QR kodu okutun';

  @override
  String get recoverFailed =>
      'Kurtarma başarısız. Kod bu kasaya ait değil ya da süresi geçmiş. Lütfen baştan deneyin.';

  @override
  String get recoverNewPassword =>
      'Kasanız açıldı. Şimdi yeni bir ana parola belirleyin.';

  @override
  String get forgotPassword => 'Parolamı unuttum';

  @override
  String get recoverNone =>
      'MÜHÜR ana parolanızı bilmez ve sıfırlayamaz. Bu telefonda tanımlı güvenilir kişi olmadığı için kasa parola olmadan açılamaz.\n\nParolayı hatırlarsanız, bir daha yaşanmaması için Ayarlar → Güvenlik → Güvenilir kişiler bölümünden bir yakınınızı ekleyin.';

  @override
  String get recoverNoneBio =>
      'Bu telefonda tanımlı güvenilir kişi yok. Parmak izinizle giriş yapıp Ayarlar → Güvenlik → Ana parolayı değiştir bölümünden yeni bir parola belirleyebilirsiniz.';

  @override
  String get rn120 =>
      '• Güvenilir kişiler: ana parolanızı unutursanız eşiniz, çocuğunuz gibi bir yakınınız kasanızı açmanıza yardım edebilir. İki telefon yan yana, QR kodla; internet gerekmez, ücretsizdir. Ayarlar → Güvenlik → Güvenilir kişiler.\n• Kilit ekranına “Parolamı unuttum” eklendi.';

  @override
  String get importTitle => 'Başka uygulamadan içe aktar';

  @override
  String get importDesc =>
      'Google Şifre Yöneticisi, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass ve diğerlerinden; ya da notlarınızdaki listeden.';

  @override
  String get importProBody =>
      'Başka bir şifre yöneticisinden ya da kendi listenizden kayıtlarınızı tek seferde MÜHÜR\'e taşımak Pro özelliğidir.';

  @override
  String get importIntro =>
      'Başka bir uygulamadan dışa aktardığınız dosyayı seçin ya da şifre listenizi metin olarak yapıştırın. Dosya ve metin yalnızca bu telefonda okunur; internet kullanılmaz. Kayıtlar önce size gösterilir; siz onaylamadan hiçbiri eklenmez.';

  @override
  String get importPick => 'Dosya seç';

  @override
  String get importHowTitle => 'Dosyayı nasıl alırım?';

  @override
  String get importHowGoogle =>
      'Google Şifre Yöneticisi: Şifre Yöneticisi\'ni açın → Ayarlar → Şifreleri dışa aktar.';

  @override
  String get importHowOther =>
      'Bitwarden, Proton Pass, 1Password, LastPass, Dashlane, NordPass, Keeper, Apple Şifreler, Firefox, Edge: uygulamanın ayarlarındaki “Dışa aktar” bölümünden CSV biçimini seçin.';

  @override
  String get importHowExcel =>
      'Kendi listeniz: Excel\'de “CSV” olarak kaydedin. İlk satırda Site, Kullanıcı adı, Şifre gibi sütun adları varsa otomatik tanınır.';

  @override
  String get importBadFile =>
      'Bu dosya okunamadı. CSV, metin, Samsung Pass (.spass) ya da KeePass (.kdbx) dosyası seçin.';

  @override
  String get importEmpty => 'Dosyada aktarılacak kayıt bulunamadı.';

  @override
  String importDetected(String source) {
    return 'Tanınan biçim: $source';
  }

  @override
  String get importMapTitle => 'Sütunları eşleştir';

  @override
  String get importMapHint =>
      'Sütun adları tanınmadı. Her sütunda ne olduğunu seçin; altında dosyadan örnek bir değer görünür.';

  @override
  String get importHasHeader => 'İlk satır sütun adları';

  @override
  String importColumnN(int n) {
    return '$n. sütun';
  }

  @override
  String get importColIgnore => 'Kullanma';

  @override
  String get importColTitle => 'Başlık';

  @override
  String get importColUrl => 'Web adresi';

  @override
  String get importColUser => 'Kullanıcı adı / e-posta';

  @override
  String get importColPassword => 'Şifre';

  @override
  String get importColTotp => '2FA anahtarı';

  @override
  String get importColNotes => 'Not';

  @override
  String get importNext => 'Devam';

  @override
  String get importNeedPassword =>
      'Bir sütunu Şifre olarak seçin ya da Kullanıcı adı ile birlikte Başlık veya Web adresi sütunu seçin.';

  @override
  String get importReviewTitle => 'Kayıtları incele';

  @override
  String get importReviewHint =>
      'Eklenmesini istemediklerinizin işaretini kaldırın. Kategoriyi değiştirmek için sağdaki simgeye dokunun.';

  @override
  String get importNew => 'Yeni';

  @override
  String get importChanged => 'Şifresi farklı';

  @override
  String get importChangedHint =>
      'MÜHÜR\'de aynı site ve kullanıcı adıyla kayıtlı ama şifresi farklı. Seçili bırakırsanız şifre güncellenir; eskisi şifre geçmişinde kalır.';

  @override
  String get importSame => 'MÜHÜR\'de zaten var';

  @override
  String get importSameHint => 'Bu kayıtlar MÜHÜR\'de zaten var; aktarılmaz.';

  @override
  String get importChangeCategory => 'Kategoriyi değiştir';

  @override
  String importGo(int n) {
    return 'Aktar ($n)';
  }

  @override
  String importWorking(int done, int total) {
    return 'Aktarılıyor… $done/$total';
  }

  @override
  String get importDoneTitle => 'Aktarma tamamlandı';

  @override
  String importDoneBody(int added, int updated, int skipped) {
    return 'Eklenen: $added · Şifresi güncellenen: $updated · Atlanan: $skipped';
  }

  @override
  String get importDeleteFile =>
      'Önemli: Seçtiğiniz dosyada şifreleriniz açık metin olarak duruyor. Lütfen dosyayı telefonunuzdan (ör. İndirilenler klasöründen) ve varsa bilgisayarınızdan silin.';

  @override
  String get importUntitled => 'Adsız kayıt';

  @override
  String get trustedConfirmScan => 'Onay kodunu okut';

  @override
  String get trustedConfirmHint => 'Karşı telefondaki onay kodunu okutun';

  @override
  String trustedConfirmShow(String name) {
    return 'Son adım: Bu onay kodunu $name kendi telefonuyla okutsun. Okutulmadan ekleme tamamlanmaz.';
  }

  @override
  String get trustedConfirmWrong =>
      'Bu onay kodu bu eklemeye ait değil. Karşı telefonda şu an görünen kodu okutun.';

  @override
  String get trustedHelpNone =>
      'Henüz sizde kimsenin kurtarma parçası yok. Bir yakınınız sizi güvenilir kişi olarak eklerken bu ekranda “Güvenilir kişi ol” düğmesine dokunup adımları tamamlayın.';

  @override
  String get importPaste => 'Metin yapıştır';

  @override
  String get importPasteTitle => 'Metinden aktar';

  @override
  String get importPasteHint =>
      'Notlar, WhatsApp ya da başka bir yerdeki şifre listenizi buraya yapıştırın. Kayıtlar arasında boş satır olursa daha iyi tanınır; “Kullanıcı:”, “Şifre:” gibi etiketler de anlaşılır.';

  @override
  String get importPasteExample =>
      'Gmail\nKullanıcı: ali@gmail.com\nŞifre: ••••••\n\nInstagram - ali_123 - ••••••';

  @override
  String get importPasteFromClipboard => 'Panodan yapıştır';

  @override
  String get importNothingFound =>
      'Metinde şifre ya da kullanıcı adı içeren bir kayıt bulunamadı.';

  @override
  String get importDeleteText =>
      'Önemli: Yapıştırdığınız metin, kopyaladığınız yerde (Notlar, WhatsApp vb.) hâlâ açık olarak duruyor. Aktarma doğruysa oradan silmenizi öneririz. Pano temizlendi.';

  @override
  String get importHowSamsung =>
      'Samsung Pass: Samsung Pass ayarlarındaki “Verileri dışa aktar” ile bir parola belirleyin; .spass dosyası oluşur. O dosyayı burada seçip aynı parolayı girin.';

  @override
  String get importHowText =>
      'Notlar ya da WhatsApp\'taki listeniz: metni kopyalayıp “Metin yapıştır” düğmesine dokunun.';

  @override
  String get importSpassTitle => 'Samsung Pass dosyası';

  @override
  String get importSpassBody =>
      'Bu dosya şifreli. Samsung Pass\'ten dışa aktarırken belirlediğiniz parolayı girin.';

  @override
  String get importSpassPassword => 'Dışa aktarma parolası';

  @override
  String get importSpassOpen => 'Aç';

  @override
  String get importSpassWrong => 'Parola yanlış ya da dosya bozuk.';

  @override
  String importSpassCardNote(String first, String last) {
    return 'Samsung Pass tam kart numarasını dışa aktarmaz. İlk 6 hane: $first, son 4 hane: $last.';
  }

  @override
  String get exportTitle => 'Başka uygulamaya dışa aktar';

  @override
  String get exportDesc => 'Şifreli KeePass (.kdbx) ya da CSV dosyası olarak.';

  @override
  String get exportProBody =>
      'Kayıtlarınızı başka bir şifre yöneticisinin açabileceği bir dosyaya aktarmak Pro özelliğidir. Şifreli MÜHÜR yedeği ve Excel\'e aktarma ücretsiz kalır.';

  @override
  String get exportIntro =>
      'Kayıtlarınızı başka bir şifre yöneticisine taşımak için bir dosyaya aktarın. Çöp kutusundaki kayıtlar dahil edilmez.';

  @override
  String get exportKdbx => 'KeePass (.kdbx) — şifreli';

  @override
  String get exportKdbxDesc =>
      'Önerilen. KeePass, KeePassXC, KeePassDX ve Strongbox ile açılır. Tüm alanlar ve kategoriler korunur; dosya belirlediğiniz parolayla şifrelenir.';

  @override
  String get exportCsv => 'CSV — şifresiz';

  @override
  String get exportCsvDesc =>
      'Google Şifre Yöneticisi, Bitwarden, Proton Pass, 1Password gibi çoğu uygulama içe aktarabilir. Dosya şifresizdir; işiniz bitince silin.';

  @override
  String get exportFilePassword => 'Dosya parolası';

  @override
  String get exportFilePasswordAgain => 'Dosya parolası (tekrar)';

  @override
  String get exportFilePasswordHint =>
      'Dosyayı açmak için bu parola gerekir. MÜHÜR onu saklamaz; unutursanız dosya açılamaz.';

  @override
  String get exportCsvWarn =>
      'Bu dosya şifresiz olacak. Dosyayı açan herkes tüm şifrelerinizi görebilir.';

  @override
  String get exportCsvAgree =>
      'Anladım, dosyanın güvenliği benim sorumluluğumda.';

  @override
  String get exportWorking => 'Dosya hazırlanıyor…';

  @override
  String get exportSaved => 'Dosya kaydedildi.';

  @override
  String get exportFailed => 'Dosya oluşturulamadı.';

  @override
  String get exportEmpty => 'Dışa aktarılacak kayıt yok.';

  @override
  String get importHowKeepass =>
      'KeePass / KeePassXC: .kdbx dosyanızı seçip veritabanı parolasını girin. Anahtar dosyası (key file) isteyen veritabanları desteklenmez.';

  @override
  String get importKdbxTitle => 'KeePass veritabanı';

  @override
  String get importKdbxBody =>
      'Bu dosya şifreli. KeePass veritabanının ana parolasını girin. Güçlü ayarlarla oluşturulmuş dosyaların açılması bir dakikayı bulabilir.';

  @override
  String get importKdbxPassword => 'Veritabanı parolası';

  @override
  String get importKdbxWrong =>
      'Parola yanlış ya da veritabanı bir anahtar dosyası istiyor.';

  @override
  String get importKdbxFailed => 'Bu KeePass dosyası açılamadı.';

  @override
  String get importKdb1 =>
      'Eski KeePass 1 (.kdb) biçimi desteklenmiyor. Dosyayı KeePass\'te .kdbx olarak kaydedip tekrar deneyin.';

  @override
  String get importOpening => 'Dosya açılıyor… Bu biraz sürebilir.';

  @override
  String get rn130 =>
      '• İçe aktarma (Pro): Google Şifre Yöneticisi, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass ve diğerlerinden ya da Notlar, WhatsApp\'taki listenizden kayıtlarınızı tek seferde taşıyın. Kayıtlar önce size gösterilir.\n• Dışa aktarma (Pro): Kayıtlarınızı şifreli KeePass (.kdbx) dosyasına ya da diğer uygulamaların okuyabildiği CSV dosyasına kaydedin.\n• İkisi de Ayarlar → Yedek bölümünde.';

  @override
  String get rn140 =>
      '• Otomatik doldurma artık daha rahat: giriş alanına dokununca MÜHÜR, bulunduğunuz uygulamanın üstünde küçük bir kart olarak açılır; uygulamadan ayrılmazsınız.\n• Biyometrik doğrulama kendiliğinden açılır; tek net eşleşme varsa kullanıcı adı ve şifre hemen doldurulur.\n• Yeni “Doldurma oturumu” ayarı (Ayarlar → Güvenlik): kilidi açtıktan sonra 30 sn, 1 dk veya 5 dk boyunca tekrar sormadan doldurur. Varsayılan: Kapalı.';
}
