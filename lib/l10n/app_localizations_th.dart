// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appName => 'MÜHÜR';

  @override
  String get catBanks => 'ธนาคาร';

  @override
  String get catWebsites => 'เว็บไซต์';

  @override
  String get catEmails => 'อีเมล';

  @override
  String get catSocial => 'โซเชียล';

  @override
  String get catBusiness => 'งาน';

  @override
  String get catOther => 'อื่นๆ';

  @override
  String get setupTitle => 'สร้างรหัสผ่านหลัก';

  @override
  String get setupInfo =>
      'รหัสผ่านนี้กู้คืนไม่ได้ หากลืม ข้อมูลของคุณจะเปิดไม่ได้อีกเลย';

  @override
  String get masterPassword => 'รหัสผ่านหลัก';

  @override
  String get confirmPassword => 'ยืนยันรหัสผ่าน';

  @override
  String get changeMasterPassword => 'เปลี่ยนรหัสผ่านหลัก';

  @override
  String get currentPassword => 'รหัสผ่านปัจจุบัน';

  @override
  String get newPassword => 'รหัสผ่านใหม่';

  @override
  String get newPasswordSame => 'รหัสผ่านใหม่ต้องไม่ซ้ำกับรหัสผ่านปัจจุบัน';

  @override
  String get change => 'เปลี่ยน';

  @override
  String get masterPasswordChanged => 'เปลี่ยนรหัสผ่านหลักแล้ว';

  @override
  String get changePasswordFailed => 'เปลี่ยนรหัสผ่านไม่สำเร็จ โปรดลองอีกครั้ง';

  @override
  String get passwordTooShort => 'ใช้อย่างน้อย 8 ตัวอักษร';

  @override
  String get passwordNeedsMix => 'ใช้ตัวพิมพ์เล็ก ตัวพิมพ์ใหญ่ และตัวเลข';

  @override
  String get reqLength => 'อย่างน้อย 8 ตัวอักษร';

  @override
  String get reqLower => 'ตัวพิมพ์เล็ก';

  @override
  String get reqUpper => 'ตัวพิมพ์ใหญ่';

  @override
  String get reqDigit => 'ตัวเลข';

  @override
  String get reqSpecial => 'อักขระพิเศษ (!@#...) – ไม่บังคับ';

  @override
  String get reqOptional => 'ไม่บังคับ';

  @override
  String get passwordsDontMatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get createVault => 'สร้าง';

  @override
  String get unlock => 'เปิด';

  @override
  String get wrongPassword => 'รหัสผ่านหลักไม่ถูกต้อง';

  @override
  String lockedOut(int seconds) {
    return 'ลองหลายครั้งเกินไป โปรดลองอีกครั้งใน $seconds วินาที';
  }

  @override
  String get enableBiometricsQ => 'เปิดใช้การปลดล็อกด้วยไบโอเมตริกไหม';

  @override
  String get enable => 'เปิดใช้';

  @override
  String get notNow => 'ไว้ทีหลัง';

  @override
  String get biometricReason => 'ปลดล็อก MÜHÜR';

  @override
  String get lockNow => 'ล็อก';

  @override
  String get all => 'ทั้งหมด';

  @override
  String get noEntries => 'ยังไม่มีรายการ';

  @override
  String get searchHint => 'ค้นหาชื่อ โดเมน แท็ก';

  @override
  String get addEntry => 'เพิ่มรายการ';

  @override
  String get editEntry => 'แก้ไขรายการ';

  @override
  String get title => 'ชื่อ';

  @override
  String get category => 'หมวดหมู่';

  @override
  String get domain => 'โดเมน (เช่น example.com)';

  @override
  String get tags => 'แท็ก';

  @override
  String get fields => 'ช่องข้อมูล';

  @override
  String get addField => 'เพิ่มช่อง';

  @override
  String get typeText => 'ข้อความ';

  @override
  String get sensitive => 'ซ่อนค่า';

  @override
  String get save => 'บันทึก';

  @override
  String get delete => 'ลบ';

  @override
  String get moveToTrash => 'ย้ายไปถังขยะ';

  @override
  String get trash => 'ถังขยะ';

  @override
  String get trashKeepFor => 'เก็บในถังขยะนาน';

  @override
  String get trashHint =>
      'รายการที่ลบยังคงถูกเข้ารหัสอยู่ในถังขยะและกู้คืนได้ เมื่อครบจำนวนวันนี้ รายการจะถูกลบถาวรในครั้งถัดไปที่ปลดล็อกตู้นิรภัย การลดระยะเวลาจะลบรายการที่เก่ากว่าออกจากถังขยะด้วย การล้างถังขยะไม่สามารถย้อนกลับได้';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วัน',
    );
    return '$_temp0';
  }

  @override
  String get openTrash => 'ถังขยะ';

  @override
  String get trashEmpty => 'ถังขยะว่างเปล่า';

  @override
  String get restore => 'กู้คืน';

  @override
  String get deleteForever => 'ลบถาวร';

  @override
  String get deleteForeverConfirm =>
      'ลบรายการนี้ถาวรไหม การกระทำนี้ย้อนกลับไม่ได้';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เหลือ $count วัน',
    );
    return '$_temp0';
  }

  @override
  String get emptyTrashNow => 'ล้างถังขยะ';

  @override
  String emptyTrashConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
    );
    return 'ลบ $_temp0 ออกจากถังขยะถาวรไหม การกระทำนี้ย้อนกลับไม่ได้';
  }

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get deleteConfirm =>
      'ย้ายรายการนี้ไปถังขยะไหม คุณกู้คืนได้จนกว่าจะล้างถังขยะ';

  @override
  String get titleRequired => 'ต้องระบุชื่อ';

  @override
  String get fieldUsername => 'ชื่อผู้ใช้';

  @override
  String get fieldPassword => 'รหัสผ่าน';

  @override
  String get fieldIban => 'IBAN';

  @override
  String get fieldNote => 'บันทึก';

  @override
  String get copy => 'คัดลอก';

  @override
  String get settings => 'การตั้งค่า';

  @override
  String get settingsSecurity => 'ความปลอดภัย';

  @override
  String get settingsBackup => 'สำรอง';

  @override
  String get settingsGeneral => 'ทั่วไป';

  @override
  String get settingsAbout => 'เกี่ยวกับ';

  @override
  String get autoLock => 'ล็อกอัตโนมัติ';

  @override
  String get immediately => 'ทันที';

  @override
  String get copyTimer => 'เวลาคัดลอก';

  @override
  String get copyTimerHint =>
      'ข้อมูลที่คัดลอกจะถูกล้างออกจากคลิปบอร์ดเมื่อครบเวลานี้ และตู้นิรภัยจะยังเปิดอยู่จนถึงตอนนั้น';

  @override
  String secondsShort(int seconds) {
    return '$seconds วิ';
  }

  @override
  String get biometricUnlock => 'ไบโอเมตริก';

  @override
  String get generator => 'ตัวสร้าง';

  @override
  String get generate => 'สร้าง';

  @override
  String get length => 'ความยาว';

  @override
  String get lowercase => 'ตัวพิมพ์เล็ก (a-z)';

  @override
  String get uppercase => 'ตัวพิมพ์ใหญ่ (A-Z)';

  @override
  String get digits => 'ตัวเลข (0-9)';

  @override
  String get symbols => 'สัญลักษณ์ (!@#...)';

  @override
  String get avoidAmbiguous => 'ไม่ใช้อักขระที่คล้ายกัน (O/0, l/1)';

  @override
  String get regenerate => 'สร้างใหม่';

  @override
  String get usePassword => 'ใช้';

  @override
  String get strengthWeak => 'อ่อน';

  @override
  String get strengthFair => 'พอใช้';

  @override
  String get strengthGood => 'ดี';

  @override
  String get strengthStrong => 'แข็งแรง';

  @override
  String get scan => 'สแกน';

  @override
  String get scanHint =>
      'ถือกล้องให้นิ่งเหนือข้อความ ในโหมด IBAN ระบบจะตรวจจับให้อัตโนมัติ';

  @override
  String get scanning => 'กำลังสแกน...';

  @override
  String get ibanCorrected => 'อาจถูกแก้ไขหลังจาก OCR ผิดพลาด โปรดตรวจสอบให้ดี';

  @override
  String get cameraError => 'ใช้กล้องไม่ได้ โปรดตรวจสอบสิทธิ์การใช้กล้อง';

  @override
  String get editBeforeUse => 'ตรวจสอบและแก้ไข';

  @override
  String get useValue => 'ใช้';

  @override
  String get scanIsThis => 'ใช่อันนี้ไหม';

  @override
  String get scanNo => 'ไม่ใช่';

  @override
  String get scanYes => 'ใช่';

  @override
  String get brandName => 'MÜHÜR';

  @override
  String get brandSubtitle => 'ตัวจัดการรหัสผ่าน';

  @override
  String get tagline =>
      'ผนึกข้อมูลดิจิทัลของคุณ\nไม่มีเซิร์ฟเวอร์ มีแค่คุณกับข้อมูลของคุณ\nMÜHÜR: กุญแจที่ปลอดภัยที่สุดสำหรับความทรงจำดิจิทัลของคุณ';

  @override
  String get login => 'เข้า';

  @override
  String get infoTitle => 'เกี่ยวกับ MÜHÜR';

  @override
  String get infoBody =>
      'MÜHÜR เก็บรหัสผ่านของคุณแบบเข้ารหัสไว้ในอุปกรณ์นี้เท่านั้น ไม่มีบัญชีและไม่มีเซิร์ฟเวอร์\n\nรหัสผ่านหลักกู้คืนไม่ได้ หากลืม ข้อมูลของคุณจะเปิดไม่ได้ ดังนั้นโปรดเก็บข้อมูลสำรองที่เข้ารหัสไว้';

  @override
  String get understandNoRecovery =>
      'ฉันเข้าใจว่ารหัสผ่านหลักที่ลืมไปแล้วจะกู้คืนไม่ได้';

  @override
  String get close => 'ปิด';

  @override
  String get language => 'ภาษา';

  @override
  String get languageSystem => 'ค่าเริ่มต้นของระบบ';

  @override
  String get sectionLanguage => 'ภาษา';

  @override
  String get sectionExperience => 'การใช้งาน';

  @override
  String get sectionAppearance => 'รูปลักษณ์';

  @override
  String get panelDarkness => 'ความเข้มของแผง';

  @override
  String get panelDarknessDesc => 'ทำให้แผงและการ์ดโปร่งใสมากขึ้นหรือน้อยลง';

  @override
  String get backgroundTitle => 'พื้นหลัง';

  @override
  String get backgroundDim => 'ลดความสว่าง';

  @override
  String get backgroundDimDesc => 'ทำให้ภาพพื้นหลังมืดลงหรือสว่างขึ้น';

  @override
  String get bgBronze => 'บรอนซ์';

  @override
  String get bgEmber => 'ถ่านแดง';

  @override
  String get bgSapphire => 'ไพลิน';

  @override
  String get bgObsidian => 'ออบซิเดียน';

  @override
  String get bgLumen => 'ลูเมน';

  @override
  String get smartGuide => 'เคล็ดลับอัจฉริยะ';

  @override
  String get smartGuideDesc => 'แสดงเคล็ดลับสั้นๆ เมื่อใช้ฟีเจอร์ครั้งแรก';

  @override
  String get haptics => 'การสั่น';

  @override
  String get hapticsDesc =>
      'สั่นสั้นๆ เมื่อปลดล็อกด้วยลายนิ้วมือและเมื่อคัดลอก';

  @override
  String get reduceAnimations => 'ปิดแอนิเมชัน';

  @override
  String get reduceAnimationsDesc =>
      'ปิดแอนิเมชันทั้งหมดในแอป: การสั่นและเรืองแสงของไอคอนช่วยเหลือ เมนูช่วยเหลือ การเปลี่ยนหน้า กล่องโต้ตอบ และเส้นสแกน เหมาะกับอุปกรณ์ที่ช้าและผู้ที่ไวต่อการเคลื่อนไหว';

  @override
  String get resetTips => 'รีเซ็ตเคล็ดลับ';

  @override
  String get resetTipsDesc =>
      'แสดงแอนิเมชันช่วยเหลือและเคล็ดลับทั้งหมดอีกครั้ง';

  @override
  String get tipsResetDone => 'จะแสดงเคล็ดลับอีกครั้ง';

  @override
  String get tipLongPress =>
      'เคล็ดลับ: กดค้างที่รายการเพื่อเลือก แล้วลบหลายรายการพร้อมกัน';

  @override
  String get statTotal => 'ทั้งหมด';

  @override
  String get statReused => 'ใช้ซ้ำ';

  @override
  String get planFree => 'ฟรี';

  @override
  String get screenshotAllow => 'อนุญาตให้จับภาพหน้าจอ';

  @override
  String get screenshotAllowHint =>
      'การป้องกันหน้าจอจะปิดตามเวลาที่ตั้งไว้ด้านล่าง แล้วเปิดกลับเองโดยอัตโนมัติ';

  @override
  String get backupSection => 'ข้อมูลสำรองที่เข้ารหัส';

  @override
  String get backupExport => 'สร้างข้อมูลสำรอง';

  @override
  String get backupExportDesc =>
      'บันทึกทุกรายการ รวมถึงถังขยะ ลงในไฟล์ที่ป้องกันด้วยรหัสผ่านสำรอง โปรดเก็บไฟล์ไว้ในที่ปลอดภัย';

  @override
  String get backupImport => 'กู้คืน';

  @override
  String get backupImportDesc =>
      'เพิ่มรายการจากไฟล์สำรอง รายการเดิมจะไม่ถูกเขียนทับหรือลบ';

  @override
  String get backupPasswordTitle => 'รหัสผ่านสำรอง';

  @override
  String get backupPasswordInfo =>
      'รหัสผ่านนี้ป้องกันไฟล์สำรอง ซึ่งอาจต่างจากรหัสผ่านหลักได้ หากลืม จะเปิดไฟล์สำรองไม่ได้';

  @override
  String get backupEnterPassword => 'ป้อนรหัสผ่านสำรอง';

  @override
  String get backupContinue => 'ถัดไป';

  @override
  String get backupSaved => 'บันทึกข้อมูลสำรองแล้ว';

  @override
  String get backupFailed => 'สร้างข้อมูลสำรองไม่สำเร็จ';

  @override
  String backupRestored(int added, int skipped) {
    return 'เพิ่ม $added รายการ, มีอยู่แล้ว $skipped รายการ';
  }

  @override
  String get backupWrongPassword => 'รหัสผ่านสำรองไม่ถูกต้อง';

  @override
  String get backupInvalidFile => 'ไฟล์นี้ไม่ใช่ไฟล์สำรอง MÜHÜR ที่ถูกต้อง';

  @override
  String get backupReminderTitle => 'เตือนให้สำรองข้อมูล';

  @override
  String get backupReminderDesc =>
      'เตือนบนหน้าหลักเมื่อข้อมูลสำรองล่าสุดเก่ากว่านี้ ตั้งเป็น 0 เพื่อปิด';

  @override
  String get backupReminderOff => 'ปิด';

  @override
  String get backupReminderNever =>
      'คุณยังไม่เคยสำรองข้อมูล สำรองตอนนี้เพื่อไม่ให้รหัสผ่านสูญหาย';

  @override
  String backupReminderAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'สำรองข้อมูลล่าสุดเมื่อ $days วันก่อน',
    );
    return '$_temp0';
  }

  @override
  String get backupReminderNow => 'สำรอง';

  @override
  String get backupReminderLater => 'ไว้ทีหลัง';

  @override
  String get statusScreenOn =>
      'การป้องกันหน้าจอเปิดอยู่: บล็อกการจับภาพและบันทึกหน้าจอ';

  @override
  String get statusScreenOff =>
      'การป้องกันหน้าจอปิดชั่วคราว: อนุญาตให้จับภาพหน้าจอ';

  @override
  String get statusBackupNever =>
      'ยังไม่มีข้อมูลสำรอง สร้างได้ที่ การตั้งค่า > สำรอง';

  @override
  String statusBackupOk(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'สำรองล่าสุด: $days วันก่อน',
      one: 'สำรองล่าสุด: เมื่อวาน',
      zero: 'สำรองแล้ววันนี้',
    );
    return '$_temp0';
  }

  @override
  String statusBackupOverdue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'เลยกำหนดสำรอง: ล่าสุด $days วันก่อน',
    );
    return '$_temp0';
  }

  @override
  String statusTrash(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการในถังขยะ',
      zero: 'ถังขยะว่างเปล่า',
    );
    return '$_temp0';
  }

  @override
  String get statusBiometricOn => 'เปิดการปลดล็อกด้วยไบโอเมตริกอยู่';

  @override
  String get statusBiometricOff =>
      'ปิดการปลดล็อกด้วยไบโอเมตริกอยู่ (แตะเพื่อตั้งค่า)';

  @override
  String get helpStatusScreen =>
      'ไอคอนโล่: การป้องกันหน้าจอ (เขียว = เปิด, จาง = ปิด)';

  @override
  String get helpStatusBackup =>
      'ไอคอนสำรอง: สถานะข้อมูลสำรอง (เขียว = สำรองล่าสุด, จาง = ถึงเวลาสำรอง)';

  @override
  String get helpStatusTrash =>
      'ไอคอนถังขยะ: รายการที่ลบ (ตัวเลข = รายการที่รอ, แตะเพื่อเปิด)';

  @override
  String get helpStatusBiometric =>
      'ไอคอนลายนิ้วมือ: ปลดล็อกด้วยไบโอเมตริก (เขียว = เปิด, แตะเพื่อเปลี่ยน)';

  @override
  String get helpTitle => 'ช่วยเหลือ';

  @override
  String get helpMenuTitle => 'ใช้งานอย่างไร';

  @override
  String get helpAdd => 'ปุ่ม +: เพิ่มรายการใหม่';

  @override
  String get helpTap => 'แตะการ์ด: ดูรายละเอียด';

  @override
  String get helpLongPress => 'กดค้าง: เลือกและลบ';

  @override
  String get helpSearch => 'ค้นหา: หาได้รวดเร็ว';

  @override
  String get helpCategories => 'หมวดหมู่: กรองรายการ';

  @override
  String get helpLock => 'ไอคอนแม่กุญแจ: ล็อกตู้นิรภัยทันที';

  @override
  String get helpSettings => 'การตั้งค่า: สำรองข้อมูล ล็อกอัตโนมัติ และอื่นๆ';

  @override
  String get helpStats => 'แผงด้านล่าง: สรุปตู้นิรภัย';

  @override
  String deleteSelectedConfirm(int count) {
    return 'ย้าย $count รายการที่เลือกไปถังขยะไหม';
  }

  @override
  String get fcBankName => 'ชื่อธนาคาร';

  @override
  String get fcInternetBankingPassword => 'รหัสผ่านอินเทอร์เน็ตแบงก์กิ้ง';

  @override
  String get fcCardPin => 'PIN บัตร';

  @override
  String get fcCardNumber => 'หมายเลขบัตร';

  @override
  String get fcExpiryDate => 'วันหมดอายุ';

  @override
  String get fcCvv => 'CVV / CVC';

  @override
  String get fcCustomerServiceNo => 'เบอร์ฝ่ายบริการ';

  @override
  String get fcCustomerNoTc => 'รหัสลูกค้า / เลขบัตรประชาชน';

  @override
  String get fcAccountType => 'ประเภทบัญชี';

  @override
  String get fcPhoneBankingPassword => 'รหัสผ่านโฟนแบงก์กิ้ง';

  @override
  String get fcSwiftBic => 'SWIFT / BIC';

  @override
  String get fcCardStatementDate => 'รอบบิล / ครบกำหนด';

  @override
  String get fcAccountTitle => 'ชื่อบัญชี';

  @override
  String get fcEmailAddress => 'ที่อยู่อีเมล';

  @override
  String get fcRecoveryEmail => 'อีเมลกู้คืน';

  @override
  String get fcRecoveryPhone => 'โทรศัพท์กู้คืน';

  @override
  String get fc2faBackupCodes => '2FA / รหัสสำรอง';

  @override
  String get fcSecurityQA => 'คำถามความปลอดภัย';

  @override
  String get fcPasswordChangeDate => 'วันที่เปลี่ยนรหัสผ่าน';

  @override
  String get fcPlatformTitle => 'แพลตฟอร์ม / ชื่อ';

  @override
  String get fcUsernameProfileId => 'ชื่อผู้ใช้ / ID โปรไฟล์';

  @override
  String get fcRegisteredEmail => 'อีเมลที่ลงทะเบียน';

  @override
  String get fcRegisteredPhone => 'โทรศัพท์ที่ลงทะเบียน';

  @override
  String get fcProfileUrl => 'URL โปรไฟล์';

  @override
  String get fcAccountTypeStatus => 'ประเภท / สถานะบัญชี';

  @override
  String get fcLinkedMainAccount => 'บัญชีที่เชื่อมโยง';

  @override
  String get fc2faSecretKey => 'คีย์ลับ 2FA';

  @override
  String get fcServiceName => 'หน่วยงาน';

  @override
  String get fcCompanyName => 'ชื่อบริษัท';

  @override
  String get fcCorporateUserId => 'ชื่อผู้ใช้ / รหัสพนักงาน';

  @override
  String get fcPanelUrl => 'URL แผงควบคุม';

  @override
  String get fcDepartmentPosition => 'แผนก / ตำแหน่ง';

  @override
  String get fcLicenseCode => 'ลูกค้า / ไลเซนส์';

  @override
  String get fcSupportContact => 'ผู้ติดต่อฝ่ายสนับสนุน';

  @override
  String get fcSiteName => 'ชื่อเว็บไซต์';

  @override
  String get fcWebAddress => 'URL เว็บไซต์';

  @override
  String get fcUsernameEmail => 'ชื่อผู้ใช้ / อีเมล';

  @override
  String get pickFieldTitle => 'เลือกช่องข้อมูล';

  @override
  String get generatorSettings => 'ตั้งค่าตัวสร้าง';

  @override
  String get saveAndExit => 'บันทึกและออก';

  @override
  String get customField => 'ช่องที่กำหนดเอง';

  @override
  String get customFieldName => 'ชื่อช่อง';

  @override
  String get customFieldType => 'ประเภทช่อง';

  @override
  String get customTypeText => 'ข้อความ';

  @override
  String get customTypeNote => 'บันทึก';

  @override
  String get customTypePassword => 'รหัสผ่าน';

  @override
  String get customTypeDate => 'วันที่';

  @override
  String get customTypePhone => 'โทรศัพท์';

  @override
  String get orphanVaultTitle => 'พบตู้นิรภัยเก่า';

  @override
  String get orphanVaultBody =>
      'มีไฟล์ตู้นิรภัยเก่าอยู่ในอุปกรณ์นี้ แต่อ่านคีย์ของไฟล์ไม่ได้ จึงเปิดไม่ได้ หากดำเนินการต่อ ข้อมูลเก่านั้นจะถูกลบ หากคุณมีข้อมูลสำรอง ให้สร้างตู้นิรภัยใหม่แล้วกู้คืนภายหลัง';

  @override
  String get orphanVaultReplace => 'ลบและดำเนินการต่อ';

  @override
  String get forgotOldPassword => 'ฉันจำรหัสผ่านปัจจุบันไม่ได้';

  @override
  String get useCurrentPassword => 'ใช้รหัสผ่านปัจจุบันแทน';

  @override
  String get forgotPasswordBioHint =>
      'ยืนยันด้วยลายนิ้วมือเพื่อตั้งรหัสผ่านหลักใหม่ รายการของคุณจะยังอยู่เหมือนเดิม';

  @override
  String get bioConfirmFailed => 'การยืนยันด้วยไบโอเมตริกล้มเหลวหรือถูกยกเลิก';

  @override
  String get biometricChangedBody =>
      'การตั้งค่าลายนิ้วมือหรือใบหน้าของคุณเปลี่ยนไป จึงปิดการเข้าสู่ระบบด้วยไบโอเมตริกเพื่อความปลอดภัย';

  @override
  String get limitReachedTitle => 'ถึงขีดจำกัดเวอร์ชันฟรีแล้ว';

  @override
  String limitReachedBody(int count) {
    return 'เวอร์ชันฟรีเก็บได้สูงสุด $count รายการต่อหมวดหมู่ ลบรายการหรืออัปเกรดเป็น Pro เพื่อเก็บได้ไม่จำกัด';
  }

  @override
  String get scanLimitTitle => 'ใช้สิทธิ์สแกนฟรีหมดแล้ว';

  @override
  String scanLimitBody(int count) {
    return 'คุณใช้สิทธิ์สแกนฟรีครบ $count ครั้งแล้ว อัปเกรดเป็น Pro เพื่อสแกนได้ไม่จำกัด';
  }

  @override
  String backupRestoreLimited(int added, int limited) {
    return 'เพิ่ม $added รายการ, ไม่ได้กู้คืน $limited รายการ (ถึงขีดจำกัดเวอร์ชันฟรี) ไฟล์สำรองของคุณไม่เปลี่ยนแปลง';
  }

  @override
  String get aboutProtectionTitle => 'วิธีปกป้องข้อมูลของคุณ';

  @override
  String get aboutProtectionBody =>
      'ทุกอย่างที่คุณบันทึกจะถูกล็อกด้วยการเข้ารหัสที่แข็งแรงบนโทรศัพท์เครื่องนี้ มีเพียงรหัสผ่านหลักของคุณเท่านั้นที่เปิดได้ และรหัสผ่านนั้นไม่ถูกเก็บไว้ที่ใดเลย แม้แต่ใน MÜHÜR หากไม่มีรหัสผ่าน ข้อมูลจะอ่านไม่ได้';

  @override
  String get aboutOfflineTitle => 'ใช้งานแบบออฟไลน์';

  @override
  String get aboutOfflineBody =>
      'MÜHÜR ไม่เชื่อมต่ออินเทอร์เน็ตเลย ไม่มีบัญชี ไม่มีเซิร์ฟเวอร์ และไม่มีคลาวด์ รหัสผ่านของคุณจะอยู่ในโทรศัพท์เครื่องนี้ เว้นแต่คุณจะส่งออกเองเป็นข้อมูลสำรองที่เข้ารหัสหรือไฟล์ Excel';

  @override
  String get aboutRights => 'สงวนลิขสิทธิ์';

  @override
  String statusClipboard(int seconds) {
    return 'คลิปบอร์ดจะถูกล้างใน $seconds วิ แตะเพื่อล้างทันที';
  }

  @override
  String get helpStatusClipboard =>
      'ไอคอนคลิปบอร์ด: ค่าที่คัดลอก (ตัวเลข = วินาทีที่เหลือก่อนล้าง, แตะเพื่อล้างทันที)';

  @override
  String aboutVersionLine(String version) {
    return 'เวอร์ชัน $version';
  }

  @override
  String get aboutReleaseNotes => 'บันทึกประจำรุ่น';

  @override
  String get aboutHowTitle => 'วิธีการทำงาน';

  @override
  String get aboutStoryTitle => 'เรื่องราวของ MÜHÜR';

  @override
  String get aboutDeveloperTitle => 'เกี่ยวกับผู้พัฒนา';

  @override
  String get aboutPrivacySection => 'นโยบายความเป็นส่วนตัว';

  @override
  String get aboutPermissionsTitle => 'สิทธิ์และข้อมูล';

  @override
  String get aboutSupportSection => 'การสนับสนุน';

  @override
  String get aboutRate => 'ให้คะแนนบน Google Play';

  @override
  String get aboutRateDesc => 'ให้คะแนนหรือเขียนรีวิวในหน้าร้านค้า';

  @override
  String get aboutInBrief => 'โดยสรุป';

  @override
  String get aboutTechnical => 'รายละเอียดทางเทคนิค';

  @override
  String get aboutProtectionTech =>
      '• ตู้นิรภัยถูกเข้ารหัสด้วยคีย์สุ่มขนาด 256 บิต คีย์นี้ถูกผนึกด้วย AES-256-GCM โดยใช้คีย์ที่สร้างจากรหัสผ่านหลักด้วย Argon2id (หน่วยความจำ 32 MiB, 3 รอบ) ค่าตั้งการสร้างคีย์ผูกอยู่กับผนึก จึงตรวจพบการดัดแปลงได้\n• ฐานข้อมูลถูกเข้ารหัสด้วย SQLCipher และคีย์ของฐานข้อมูลสร้างจากคีย์ตู้นิรภัยด้วย HKDF-SHA256\n• ช่องข้อมูลที่ละเอียดอ่อนถูกเข้ารหัสซ้ำด้วย AES-256-GCM และผูกกับรายการและช่องของตัวเอง\n• หลังใส่รหัสผ่านผิด 5 ครั้ง แอปจะรอ 30 วินาที และเพิ่มเป็นสองเท่าทุกครั้งจนถึง 1 ชั่วโมง การเปลี่ยนเวลาบนโทรศัพท์ไม่ทำให้เวลารอสั้นลง\n• การปลดล็อกด้วยไบโอเมตริกยอมรับเฉพาะไบโอเมตริกที่แข็งแรง (Class 3) และจะปิดเองเมื่อมีการเพิ่มลายนิ้วมือหรือใบหน้าใหม่ ในโทรศัพท์ส่วนใหญ่ การจดจำใบหน้ายังไม่ถึงระดับนี้ จึงมักใช้ได้เฉพาะลายนิ้วมือ\n• การจับภาพและบันทึกหน้าจอถูกบล็อก ตู้นิรภัยจะล็อกเมื่อคุณออกจากแอป และค่าที่คัดลอกจะถูกทำเครื่องหมายว่าละเอียดอ่อนแล้วล้างให้อัตโนมัติ';

  @override
  String get aboutOfflineTech =>
      '• แอปเวอร์ชันที่เผยแพร่ไม่มีสิทธิ์อินเทอร์เน็ตหรือเครือข่าย สิทธิ์เหล่านี้จะถูกลบออกแม้ไลบรารีใดจะขอก็ตาม\n• การสำรองข้อมูลบนคลาวด์และการย้ายไปยังอุปกรณ์อื่นถูกปิดไว้ ข้อมูลของแอปจึงไม่ถูกคัดลอกออกจากโทรศัพท์\n• การจดจำข้อความใช้โมเดลที่มาพร้อมแอปและทำงานบนโทรศัพท์ ภาพจากกล้องถูกประมวลผลในหน่วยความจำและไม่ถูกบันทึก\n• ข้อมูลจะออกจากโทรศัพท์ก็ต่อเมื่อคุณส่งออกเองเท่านั้น ทั้งในรูปไฟล์สำรองที่เข้ารหัส หรือไฟล์ Excel ที่ไม่เข้ารหัสซึ่งความปลอดภัยเป็นความรับผิดชอบของคุณ';

  @override
  String get aboutPermissionsBody =>
      'MÜHÜR ไม่เก็บข้อมูลส่วนบุคคล ไม่แสดงโฆษณา ไม่ใช้เครื่องมือวิเคราะห์ และไม่แชร์อะไรกับใคร แอปขอเพียงสิทธิ์กล้อง (สำหรับสแกนข้อความ) และไบโอเมตริก (สำหรับปลดล็อก) Google Play เป็นผู้จัดการการสมัครสมาชิก แอปไม่เคยเห็นข้อมูลการชำระเงินของคุณ การลบแอปจะลบข้อมูลทั้งหมดของแอปด้วย ก่อนลบแอป คุณส่งออกรายการเป็นไฟล์ Excel ได้ โดยความปลอดภัยของไฟล์นั้นเป็นความรับผิดชอบของคุณ';

  @override
  String get aboutPermissionsTech =>
      '• กล้อง: ใช้เฉพาะเมื่อเปิดตัวสแกน ไม่บันทึกรูปภาพและไม่บันทึกเสียง\n• ไบโอเมตริก: หน้าต่างระบบของโทรศัพท์เป็นผู้ตรวจลายนิ้วมือหรือใบหน้า MÜHÜR ไม่เคยได้รับข้อมูลนั้น\n• ไฟล์: เข้าถึงเฉพาะเมื่อคุณเลือกตำแหน่งบันทึกหรือเปิดข้อมูลสำรองหรือไฟล์ Excel เอง\n• ไม่มีบัญชี ไม่มีเซิร์ฟเวอร์ ไม่มีรหัสติดตามหรือรหัสโฆษณา\n• การดาวน์โหลดแอปและการซื้อการสมัครสมาชิกดำเนินการโดย Google Play ตามนโยบายความเป็นส่วนตัวของ Google';

  @override
  String get how1T => 'ตู้นิรภัยและรหัสผ่านหลัก';

  @override
  String get how1B =>
      'ทุกอย่างถูกเก็บไว้ในตู้นิรภัยที่เข้ารหัสบนโทรศัพท์เครื่องนี้ มีเพียงรหัสผ่านหลักที่เปิดได้ รหัสผ่านนี้กู้คืนไม่ได้ จึงควรเลือกรหัสที่จำได้และสร้างข้อมูลสำรองไว้';

  @override
  String get how2T => 'รายการและหมวดหมู่';

  @override
  String get how2B =>
      'หมวดหมู่เป็นแบบคงที่ ได้แก่ ธนาคาร เว็บไซต์ อีเมล โซเชียล งาน และอื่นๆ เมื่อเพิ่มรายการด้วยปุ่ม + คุณจะเลือกหมวดหมู่ของรายการ และหมวดหมู่นั้นจะเตรียมช่องข้อมูลที่เหมาะสมให้ คุณสร้างหมวดหมู่ใหม่ไม่ได้ แต่เพิ่มช่องในรายการได้ด้วย \"เพิ่มช่อง\" โดยเลือกจากรายการหรือสร้าง \"ช่องที่กำหนดเอง\" ด้วยชื่อที่ต้องการ';

  @override
  String get how3T => 'คัดลอกอย่างปลอดภัย';

  @override
  String get how3B =>
      'แตะช่องข้อมูลเพื่อคัดลอก คลิปบอร์ดจะล้างเองเมื่อครบเวลาที่ตั้งไว้ ไอคอนคลิปบอร์ดบนหน้าหลักจะนับถอยหลัง แตะเพื่อล้างทันที';

  @override
  String get how4T => 'สแกนด้วยกล้อง';

  @override
  String get how4B =>
      'หันกล้องไปที่บัตรหรือเอกสารเพื่ออ่าน IBAN หรือข้อความแทนการพิมพ์ ตรวจสอบผลลัพธ์ก่อนบันทึก';

  @override
  String get how5T => 'ถังขยะ';

  @override
  String get how5B =>
      'รายการที่ลบยังคงถูกเข้ารหัสอยู่ในถังขยะและกู้คืนได้จนกว่าจะครบระยะเวลาที่ตั้งไว้';

  @override
  String get how6T => 'สำรองและกู้คืน';

  @override
  String get how6B =>
      'สร้างไฟล์สำรองที่เข้ารหัสพร้อมรหัสผ่านของตัวเองแล้วเก็บไว้ในที่ปลอดภัย การกู้คืนจะเพิ่มรายการเท่านั้น และไม่เขียนทับรายการเดิม';

  @override
  String get how7T => 'ล็อกและไบโอเมตริก';

  @override
  String get how7B =>
      'ตู้นิรภัยจะล็อกเองเมื่อคุณออกจากแอป เปิดไบโอเมตริกเพื่อเปิดด้วยลายนิ้วมือ (หรือใบหน้าในโทรศัพท์ที่รองรับ)';

  @override
  String get storyBody =>
      'สิ่งประดิษฐ์ยิ่งใหญ่ทุกชิ้นเริ่มต้นจากความพยายามแก้ปัญหาเล็กๆ ในชีวิตของใครสักคน เรื่องราวของ MÜHÜR ก็เป็นเช่นนั้น เป็นการเดินทางที่จริงใจแต่มุ่งมั่น ซึ่งเกิดจากความทรงจำที่หลงหายในความวุ่นวายของโลกดิจิทัล และจากสัญชาตญาณที่อยากปกป้องสิ่งที่เป็นของตัวเอง\n\nทุกอย่างเริ่มจากการชะงักอันน่าหงุดหงิดเพราะลืมรหัสผ่านเพียงตัวเดียว MÜHÜR จึงถูกออกแบบให้เป็นที่หลบภัยส่วนตัวที่ทำงานบนอุปกรณ์ของตัวเองเท่านั้น โดยไม่ต้องพึ่งเซิร์ฟเวอร์คลาวด์ของใคร เมื่อเวลาผ่านไปจึงได้รู้ว่าไม่ได้มีเพียงคนเดียวที่อยากได้ความเป็นส่วนตัวทางดิจิทัลกลับคืนมา\n\nวันนี้ MÜHÜR มีไว้สำหรับทุกคนที่อยากเก็บข้อมูลไว้ในการควบคุมของตัวเองทั้งหมด โดยไม่ต้องฝากไว้กับเซิร์ฟเวอร์ใด\n\nผนึกความทรงจำดิจิทัลของคุณด้วยกุญแจที่ปลอดภัยที่สุด';

  @override
  String get devBody =>
      'MÜHÜR เป็นโปรเจกต์อิสระของ UEK DESIGNER ออกแบบและพัฒนาในประเทศตุรกี ขอบคุณที่ใช้ MÜHÜR';

  @override
  String get rn100 =>
      '• รุ่นแรก\n• ตู้นิรภัยที่เข้ารหัสบนโทรศัพท์ เปิดด้วยรหัสผ่านหลัก (Argon2id + AES-256)\n• ช่องข้อมูลพร้อมใช้สำหรับธนาคาร เว็บไซต์ อีเมล โซเชียลมีเดีย และบัญชีงาน\n• ตัวสร้างรหัสผ่านพร้อมตัวบอกความแข็งแรง\n• สแกน IBAN และข้อความด้วยกล้อง\n• ปลดล็อกด้วยลายนิ้วมือ (และใบหน้าในโทรศัพท์ที่รองรับ)\n• สำรองและกู้คืนแบบเข้ารหัส\n• ส่งออกเป็น Excel (ไม่เข้ารหัส ผู้ใช้รับผิดชอบเอง)\n• ถังขยะที่ล้างอัตโนมัติ\n• สรุปตู้นิรภัยที่แสดงรหัสผ่านที่ใช้ซ้ำ\n• รหัสยืนยันแบบสองขั้นตอน เพิ่มด้วยคิวอาร์โค้ด\n• ประวัติรหัสผ่านและสุขภาพตู้นิรภัย\n• ทดลองใช้ Pro ฟรี 14 วันโดยไม่ต้องใช้บัตร\n• ล็อกอัตโนมัติ ป้องกันหน้าจอ และนับถอยหลังคลิปบอร์ด\n• ทำงานแบบออฟไลน์ทั้งหมด\n• 18 ภาษา';

  @override
  String get excelExport => 'ส่งออกเป็น Excel';

  @override
  String get excelExportDesc =>
      'ไฟล์ .xlsx ที่ไม่เข้ารหัสของรายการทั้งหมด เช่น ก่อนลบแอป';

  @override
  String get excelExportWarnTitle => 'การส่งออกแบบไม่เข้ารหัส';

  @override
  String get excelExportWarn =>
      'ไฟล์ Excel จะไม่ถูกเข้ารหัส ใครก็ตามที่ได้ไฟล์นี้ไปจะอ่านรหัสผ่านทั้งหมดของคุณได้ การเลือกที่เก็บ การแชร์ให้ใคร และการลบไฟล์หลังใช้งานเป็นความรับผิดชอบของคุณทั้งหมด รายการในถังขยะจะไม่ถูกรวมไว้';

  @override
  String get excelExportAgree =>
      'ฉันเข้าใจแล้ว ความปลอดภัยของไฟล์เป็นความรับผิดชอบของฉัน';

  @override
  String get excelExportSaved =>
      'บันทึกไฟล์ Excel แล้ว ลบไฟล์เมื่อไม่ต้องการใช้อีก';

  @override
  String get excelExportFailed => 'สร้างไฟล์ Excel ไม่ได้';

  @override
  String get excelColDomain => 'โดเมน';

  @override
  String get excelColUpdated => 'แก้ไขล่าสุด';

  @override
  String get how8T => 'ส่งออกเป็น Excel';

  @override
  String get how8B =>
      '\"ส่งออกเป็น Excel\" ในการตั้งค่าการสำรองข้อมูลจะเขียนรายการทั้งหมด (ยกเว้นถังขยะ) ลงในไฟล์ .xlsx โดยแยกแผ่นงานตามหมวดหมู่ ไฟล์นี้ไม่ถูกเข้ารหัส คุณต้องยืนยันด้วยรหัสผ่านหลักและยอมรับว่าความปลอดภัยของไฟล์เป็นความรับผิดชอบของคุณ ลบไฟล์เมื่อไม่ต้องการใช้อีก';

  @override
  String get proFeatureTitle => 'ฟีเจอร์ Pro';

  @override
  String get proFieldsBody =>
      'การเพิ่มช่องในรายการเป็นฟีเจอร์ Pro ช่องที่เพิ่มไว้แล้วจะยังอยู่และแก้ไขได้';

  @override
  String get proBiometricBody =>
      'การปลดล็อกด้วยลายนิ้วมือเป็นฟีเจอร์ Pro คุณปลดล็อกด้วยรหัสผ่านหลักได้เสมอ';

  @override
  String get proBackgroundsBody =>
      'พื้นหลังเพิ่มเติมเป็นฟีเจอร์ Pro พื้นหลังเริ่มต้นใช้ได้เสมอ';

  @override
  String bioGraceWarn(String days) {
    return 'การปลดล็อกด้วยลายนิ้วมือจะยังเปิดอยู่อีก $days แล้วจะปิด โปรดตรวจสอบว่าคุณจำรหัสผ่านหลักได้ หากลืม ให้ตั้งรหัสผ่านใหม่ด้วยลายนิ้วมือที่ \"เปลี่ยนรหัสผ่านหลัก\" ในการตั้งค่า';
  }

  @override
  String get genNewPassword => 'สร้างรหัสผ่านใหม่';

  @override
  String fieldRemoved(String label) {
    return 'ลบช่อง \"$label\" แล้ว';
  }

  @override
  String get undo => 'เลิกทำ';

  @override
  String get proStatusActive => 'การสมัครสมาชิก Pro ของคุณใช้งานอยู่';

  @override
  String proStatusTrial(String days) {
    return 'ทดลองใช้ฟรี: เหลืออีก $days';
  }

  @override
  String get proStatusFree => 'แผนฟรี';

  @override
  String get proTrialInfo =>
      'เมื่อสิ้นสุดช่วงทดลอง ระบบจะเปลี่ยนเป็นแผนฟรีให้อัตโนมัติ ไม่ต้องใช้บัตร และไม่มีข้อมูลใดถูกลบ';

  @override
  String get proFeatEntries => 'รายการไม่จำกัด';

  @override
  String get proFeatEntriesDesc => 'ฟรี: หมวดหมู่ละ 3 รายการ';

  @override
  String get proFeatScan => 'สแกนด้วยกล้องไม่จำกัด';

  @override
  String get proFeatScanDesc =>
      'บัตร, IBAN, QR, โน้ต และอื่น ๆ · แผนฟรี: 3 ครั้ง';

  @override
  String get proFeatFields => 'ช่องเพิ่มเติมและช่องที่กำหนดเอง';

  @override
  String get proFeatFieldsDesc => 'เพิ่มช่องที่ต้องการลงในรายการได้';

  @override
  String get proFeatBio => 'ปลดล็อกด้วยลายนิ้วมือ';

  @override
  String get proFeatBioDesc => 'เปิดตู้นิรภัยได้ในแตะเดียว';

  @override
  String get proFeatBg => 'พื้นหลังทั้งหมด';

  @override
  String get proFeatBgDesc => 'พื้นหลังครบทั้ง 5 แบบ';

  @override
  String get proFeatHealth => 'สุขภาพตู้นิรภัย';

  @override
  String get proFeatHealthDesc =>
      'ดูว่ารหัสผ่านใดอ่อนหรือใช้ซ้ำ แล้วไปที่รายการนั้นได้ทันที';

  @override
  String get proFeatTotp => 'รหัสยืนยันแบบสองขั้นตอน';

  @override
  String get proFeatTotpDesc => 'สร้างรหัสแบบออฟไลน์ภายในตู้นิรภัย';

  @override
  String get proFeatHistory => 'ประวัติรหัสผ่าน';

  @override
  String get proFeatHistoryDesc => 'เก็บรหัสผ่านเก่าไว้ให้ย้อนดูได้';

  @override
  String get proYearly => 'รายปี';

  @override
  String get proMonthly => 'รายเดือน';

  @override
  String get proPerYear => '/ ปี';

  @override
  String get proPerMonth => '/ เดือน';

  @override
  String get proBestValue => 'คุ้มที่สุด';

  @override
  String get proSubscribe => 'สมัครสมาชิก';

  @override
  String get proRestore => 'กู้คืนการซื้อ';

  @override
  String get proManage => 'จัดการการสมัครสมาชิก';

  @override
  String get proFinePrint =>
      'ชำระเงินผ่าน Google Play การสมัครสมาชิกจะต่ออายุอัตโนมัติจนกว่าคุณจะยกเลิก ซึ่งยกเลิกได้ทุกเมื่อใน Google Play หากการสมัครสมาชิกสิ้นสุด รายการของคุณจะไม่ถูกลบ';

  @override
  String get proComingSoon => 'จะซื้อได้เมื่อ MÜHÜR เผยแพร่บน Google Play';

  @override
  String get proSeePlans => 'ดู Pro';

  @override
  String get proHealthBody =>
      'การดูว่ารายการใดมีรหัสผ่านที่อ่อนหรือใช้ซ้ำเป็นฟีเจอร์ Pro ส่วนจำนวนจะแสดงเสมอ';

  @override
  String get healthWeakHint => 'สั้นหรือเดาง่าย เปลี่ยนด้วยตัวสร้างรหัสผ่าน';

  @override
  String get healthReusedHint =>
      'รหัสผ่านเดียวกันถูกใช้ในหลายรายการ หากรายการหนึ่งรั่วไหล รายการอื่นก็เสี่ยงด้วย';

  @override
  String get healthFairHint => 'พอใช้ได้ แต่อาจยาวและหลากหลายกว่านี้';

  @override
  String get healthAllGood =>
      'ไม่มีรหัสผ่านที่อ่อนหรือใช้ซ้ำ ตู้นิรภัยของคุณอยู่ในสภาพดี';

  @override
  String get proHistoryBody =>
      'การดูค่าเก่าของรหัสผ่านเป็นฟีเจอร์ Pro รหัสผ่านที่คุณเปลี่ยนขณะใช้ Pro จะถูกเก็บไว้ที่นี่';

  @override
  String get historyEmpty =>
      'รหัสผ่านนี้ยังไม่เคยเปลี่ยน เมื่อคุณเปลี่ยน ค่าเก่าจะแสดงที่นี่';

  @override
  String get historyNote =>
      'ระบบเก็บ 10 ค่าล่าสุดของแต่ละช่องรหัสผ่าน โดยเข้ารหัสเหมือนข้อมูลอื่นในตู้นิรภัย ประวัติจะไม่รวมอยู่ในข้อมูลสำรอง';

  @override
  String get historyClearQ => 'แตะลบอีกครั้งเพื่อล้างประวัติของช่องนี้';

  @override
  String get totpHint => 'คีย์ตั้งค่าหรือลิงก์ otpauth://';

  @override
  String get totpInvalid => 'คีย์นี้ไม่ถูกต้อง วางคีย์ตั้งค่าที่เว็บไซต์ให้มา';

  @override
  String get qrScan => 'สแกนคิวอาร์โค้ด';

  @override
  String get qrScanHint =>
      'หันกล้องไปที่คิวอาร์โค้ดที่เว็บไซต์แสดงเมื่อคุณตั้งค่าการยืนยันแบบสองขั้นตอน';

  @override
  String get qrNot2fa => 'คิวอาร์โค้ดนี้ไม่ใช่โค้ดตั้งค่า 2FA';

  @override
  String get qrMigration =>
      'นี่คือโค้ดสำหรับย้ายข้อมูลของ Google Authenticator โปรดสแกนคิวอาร์โค้ดตั้งค่าของแต่ละเว็บไซต์แทน';

  @override
  String get totpEmpty => 'ยังไม่มีคีย์ สแกนคิวอาร์โค้ดเพื่อเพิ่ม';

  @override
  String get how9T => 'การยืนยันแบบสองขั้นตอน (2FA)';

  @override
  String get how9B =>
      'ในรายการ ให้แตะ \"เพิ่มช่อง\" แล้วเลือก \"คีย์ลับ 2FA\" สแกนคิวอาร์โค้ดที่เว็บไซต์แสดงขณะตั้งค่า 2FA ด้วยไอคอนข้างช่อง หรือวางคีย์ตั้งค่า หากบันทึกช่องไว้ว่าง ช่องจะยังอยู่ในรายละเอียดของรายการ และคุณสแกนคิวอาร์โค้ดจากตรงนั้นได้ รายละเอียดจะแสดงรหัส 6 หลักและเวลาที่เหลือ คัดลอกแล้วกรอกในเว็บไซต์ รหัสสร้างขึ้นโดยไม่ใช้อินเทอร์เน็ตตามนาฬิกาของโทรศัพท์ หากเวลาไม่ถูกต้อง รหัสจะใช้ไม่ได้ รหัสที่มีอยู่ยังใช้ได้ต่อแม้ Pro จะหมดอายุ';

  @override
  String get how10T => 'ประวัติรหัสผ่านและสุขภาพตู้นิรภัย';

  @override
  String get how10B =>
      'ใน Pro เมื่อคุณเปลี่ยนรหัสผ่าน รหัสเดิมจะถูกเก็บไว้แบบเข้ารหัส ไอคอนประวัติในรายละเอียดรายการจะแสดง 10 รายการล่าสุด ไอคอนโล่ในแผงสรุปของหน้าหลักจะเปิดสุขภาพตู้นิรภัย ซึ่งแสดงรหัสผ่านที่อ่อนแอและที่ใช้ซ้ำ แตะรายการใดเพื่อไปยังรายการนั้น';

  @override
  String get how11T => 'Pro และช่วงทดลองใช้ฟรี';

  @override
  String get how11B =>
      'หลังตั้งค่าครั้งแรก ฟีเจอร์ Pro ทั้งหมดใช้ฟรี 14 วันโดยไม่ต้องใช้บัตร เมื่อช่วงทดลองสิ้นสุด คุณจะเปลี่ยนเป็นแผนฟรี: สูงสุด 3 รายการต่อหมวดหมู่ และสแกนด้วยกล้องได้ 3 ครั้ง ไม่มีข้อมูลใดถูกลบ รหัส 2FA ที่มีอยู่ยังใช้ได้ และการปลดล็อกด้วยลายนิ้วมือยังเปิดอยู่อีก 7 วัน คุณสังเกตฟีเจอร์ Pro ได้จากป้าย PRO เล็ก ๆ ที่มุม';

  @override
  String get showValue => 'แสดง';

  @override
  String get hideValue => 'ซ่อน';

  @override
  String get favoriteAdd => 'เพิ่มในรายการโปรด';

  @override
  String get favoriteRemove => 'นำออกจากรายการโปรด';

  @override
  String get proRedeem => 'แลกรหัสของขวัญ';

  @override
  String get proThanks => 'ขอบคุณ! MÜHÜR Pro เปิดใช้งานแล้ว';

  @override
  String get proPending =>
      'การชำระเงินอยู่ระหว่างรอดำเนินการ Pro จะเปิดใช้เองเมื่อเสร็จสิ้น';

  @override
  String get proBuyError =>
      'ไม่สามารถทำการซื้อให้เสร็จได้ โปรดลองอีกครั้งภายหลัง';

  @override
  String get proRestoreDone => 'MÜHÜR Pro เปิดใช้งานอยู่';

  @override
  String get proRestoreNone => 'ไม่พบ Pro ที่ใช้งานอยู่ในบัญชี Google นี้';

  @override
  String get proStoreUnavailable =>
      'เชื่อมต่อ Google Play ไม่ได้ ตรวจสอบว่าได้ติดตั้ง Play Store และลงชื่อเข้าใช้แล้ว';

  @override
  String proStatusGift(String days) {
    return 'Pro ของขวัญ: เหลือ $days';
  }

  @override
  String get proStatusGiftLife => 'Pro ของขวัญ: ไม่มีวันหมดอายุ';

  @override
  String get scanCodesTitle => 'สแกนรหัสสำรอง';

  @override
  String get scanCodesHint =>
      'หันกล้องไปที่รายการรหัสสำรองที่เว็บไซต์ให้มา รหัสที่อ่านได้จะสะสมที่นี่ ยืนยันเมื่อครบทั้งหมด';

  @override
  String scanCodesCount(int count) {
    return 'รหัสที่อ่านได้: $count';
  }

  @override
  String get scanCodesClear => 'ล้างรายการ';

  @override
  String get totpRemoveTitle => 'ลบคีย์ 2FA หรือไม่';

  @override
  String get totpRemoveBody =>
      'หากการยืนยันแบบสองขั้นตอนยังเปิดอยู่ในเว็บไซต์ คุณอาจเข้าสู่ระบบบัญชีนั้นไม่ได้หากไม่มีคีย์นี้ ปิดในเว็บไซต์ก่อน หรือตรวจสอบว่าบันทึกรหัสสำรองไว้แล้ว';

  @override
  String get proBannerTrial => 'ใช้งานต่อหลังช่วงทดลอง';

  @override
  String get proBannerFree => 'ทุกฟีเจอร์ ไม่จำกัด';

  @override
  String proBannerPrice(String yearly, String month) {
    return '$yearly ต่อปี · $month ต่อเดือน';
  }

  @override
  String get aboutPolicyLink => 'นโยบายความเป็นส่วนตัว (หน้าเว็บ)';

  @override
  String get aboutTermsLink => 'ข้อกำหนดการใช้งาน (หน้าเว็บ)';

  @override
  String get scanNoteTitle => 'สแกนข้อความ';

  @override
  String get scanNoteHint =>
      'ค่อย ๆ เลื่อนกล้องผ่านข้อความจากบนลงล่าง บรรทัดที่อ่านได้จะรวมอยู่ที่นี่ เมื่อเสร็จแล้วให้ยืนยัน';

  @override
  String scanNoteCount(int count) {
    return 'บรรทัดที่อ่านได้: $count';
  }

  @override
  String whatsNewTitle(String version) {
    return 'มีอะไรใหม่ · $version';
  }

  @override
  String get rn101 =>
      '• สแกนอัจฉริยะ: อ่านหมายเลขบัตร วันหมดอายุ CVV โทรศัพท์ อีเมล ที่อยู่เว็บ SWIFT และหมายเลขลูกค้าได้อย่างถูกต้องด้วยกล้อง\n• สแกนข้อความยาวลงในโน้ตได้ และสแกนชื่อรายการและแท็กได้ด้วย\n• รหัสของขวัญเปิดใน Google Play ได้โดยตรง\n• หน้าจอ Pro ใหม่ ราคาชัดเจนขึ้น\n• เพิ่มข้อกำหนดการใช้งานในส่วนเกี่ยวกับ\n• แก้ไขข้อบกพร่องและปรับปรุง';

  @override
  String get rn102 =>
      '• รองรับแท็บเล็ตและจอพับได้: บนหน้าจอใหญ่ แอปจะแสดงตรงกลางในความกว้างเท่าโทรศัพท์';

  @override
  String get redeemSteps =>
      'Google Play จะเปิดขึ้น\n1. แตะรูปโปรไฟล์ที่มุมขวาบน\n2. เลือก การชำระเงินและการสมัครใช้บริการ → แลกรับรหัส\n3. ป้อนรหัสแล้วยืนยัน จากนั้นกลับมาที่ MÜHÜR แล้ว Pro จะเปิดใช้งานเอง';

  @override
  String get redeemOpenPlay => 'เปิด Google Play';

  @override
  String get rn103 =>
      '• แลกรหัสของขวัญได้ง่ายขึ้น: แสดงขั้นตอน และแลกรหัสได้โดยตรงใน Google Play';

  @override
  String get afTitle => 'กรอกด้วย MÜHÜR';

  @override
  String get afSearch => 'ค้นหารายการ';

  @override
  String get afMatches => 'สำหรับแอป / เว็บไซต์นี้';

  @override
  String get afAll => 'รายการทั้งหมด';

  @override
  String get afNoLogin => 'รายการนี้ไม่มีชื่อผู้ใช้หรือรหัสผ่าน';

  @override
  String get afNoVault => 'เปิด MÜHÜR และสร้างตู้เซฟของคุณก่อน';

  @override
  String get afProTitle => 'การกรอกอัตโนมัติเป็นฟีเจอร์ Pro';

  @override
  String get afProBody =>
      'การกรอกข้อมูลเข้าสู่ระบบในแอปและเบราว์เซอร์ด้วยการแตะครั้งเดียวเป็นฟีเจอร์ของ MÜHÜR Pro';

  @override
  String get afOpenApp => 'เปิด MÜHÜR';

  @override
  String get afEmpty => 'ยังไม่มีรายการในตู้เซฟของคุณ';

  @override
  String get afSettingTitle => 'กรอกอัตโนมัติ';

  @override
  String get afSettingHint =>
      'เมื่อเปิดใช้ คำแนะนำ “MÜHÜR” จะปรากฏเมื่อคุณแตะช่องเข้าสู่ระบบในแอปและเบราว์เซอร์ แตะแล้วเปิดตู้เซฟและเลือกรายการ ชื่อผู้ใช้และรหัสผ่านจะถูกกรอกให้\n\nใน Chrome ให้เปิดเพิ่มเติม: Chrome → การตั้งค่า → บริการป้อนข้อความอัตโนมัติ → “ป้อนข้อความอัตโนมัติโดยใช้บริการอื่น”';

  @override
  String get afSessionTitle => 'เซสชันกรอกอัตโนมัติ';

  @override
  String get afSessionHint =>
      'หลังปลดล็อกด้วยลายนิ้วมือ ใบหน้า หรือรหัสผ่านหลัก MÜHÜR จะกรอกซ้ำได้ตามเวลาที่เลือกโดยไม่ถามอีก แล้วล็อกตัวเอง การตั้งเป็น “ปิด” จะขอยืนยันทุกครั้ง ยิ่งเวลาสั้นยิ่งปลอดภัย: กุญแจเก็บไว้ในหน่วยความจำเท่านั้นและถูกลบเมื่อหมดเวลา';

  @override
  String get afSessionOff => 'ปิด';

  @override
  String afSessionMin(int minutes) {
    return '$minutes นาที';
  }

  @override
  String get proFeatAutofill => 'กรอกอัตโนมัติ';

  @override
  String get proFeatAutofillDesc =>
      'เข้าสู่ระบบด้วยการแตะครั้งเดียวในแอปและเบราว์เซอร์';

  @override
  String get afSaveTitle => 'บันทึกลง MÜHÜR';

  @override
  String afSaveUpdate(String title) {
    return 'บัญชีนี้บันทึกไว้แล้ว: $title ต้องการอัปเดตรหัสผ่านที่บันทึกไว้เป็นรหัสใหม่หรือไม่';
  }

  @override
  String get afSaveUpdateBtn => 'อัปเดตรหัสผ่าน';

  @override
  String get afSaveOrNew => 'หรือเพิ่มเป็นรายการใหม่:';

  @override
  String afSaveSame(String title) {
    return 'ข้อมูลนี้บันทึกไว้แล้ว: $title';
  }

  @override
  String get afSaveFailed => 'บันทึกไม่สำเร็จ โปรดลองอีกครั้ง';

  @override
  String get afTotpCopied => 'คัดลอกรหัส 2FA ไปยังคลิปบอร์ดแล้ว';

  @override
  String get rn110 =>
      '• กรอกอัตโนมัติ (Pro): กรอกข้อมูลเข้าสู่ระบบในแอปและเบราว์เซอร์ด้วยการแตะครั้งเดียว เปิดใช้ได้ที่: การตั้งค่า → ความปลอดภัย → กรอกอัตโนมัติ\n• เมื่อเข้าสู่ระบบบัญชีที่ยังไม่มีใน MÜHÜR จะมีคำถาม “บันทึกลง MÜHÜR?” หากรหัสผ่านเปลี่ยน อัปเดตรายการได้ด้วยการแตะครั้งเดียว\n• หากรายการมีคีย์ 2FA รหัสจะถูกคัดลอกไปยังคลิปบอร์ดขณะกรอก\n• หน้าต่างรหัสของขวัญเรียบง่ายขึ้น';

  @override
  String get trustedTitle => 'บุคคลที่ไว้วางใจ';

  @override
  String get trustedIntro =>
      'หากคุณลืมรหัสผ่านหลัก คนใกล้ชิด (คู่สมรสหรือลูก) สามารถช่วยคุณเปิดตู้นิรภัยได้ วางโทรศัพท์สองเครื่องไว้ข้างกันแล้วสแกนคิวอาร์โค้ด ไม่ใช้อินเทอร์เน็ตและไม่มีค่าใช้จ่าย\n\nบุคคลนั้นต้องมีตู้นิรภัย MÜHÜR ของตัวเอง เขาไม่สามารถเปิดตู้นิรภัยของคุณได้เพียงลำพัง ต้องใช้โทรศัพท์ของคุณด้วย เพิ่มเฉพาะคนที่คุณไว้ใจอย่างเต็มที่เท่านั้น\n\nใช้ได้เฉพาะในโทรศัพท์เครื่องนี้ หากเปลี่ยนโทรศัพท์หรือติดตั้งแอปใหม่ ให้เพิ่มอีกครั้ง';

  @override
  String get trustedMine => 'คนที่ช่วยฉันได้';

  @override
  String get trustedNoneMine => 'คุณยังไม่ได้เพิ่มใคร';

  @override
  String get trustedAdd => 'เพิ่มบุคคลที่ไว้วางใจ';

  @override
  String get trustedTheirs => 'คนที่ฉันช่วยได้';

  @override
  String get trustedNoneTheirs => 'คุณไม่ได้เก็บชิ้นส่วนกู้คืนของใคร';

  @override
  String get trustedBecome => 'เป็นบุคคลที่ไว้วางใจ';

  @override
  String get trustedHelp => 'ช่วยกู้คืน';

  @override
  String get trustedRemove => 'ลบ';

  @override
  String trustedRemoveMineBody(String name) {
    return '$name จะไม่สามารถช่วยคุณกู้คืนตู้นิรภัยได้อีก ชิ้นส่วนในโทรศัพท์ของเขาจะใช้ไม่ได้';
  }

  @override
  String trustedRemoveTheirsBody(String name) {
    return 'ชิ้นส่วนกู้คืนที่คุณเก็บไว้ให้ $name จะถูกลบ หาก $name ลืมรหัสผ่าน คุณจะช่วยไม่ได้อีก';
  }

  @override
  String get trustedGuardianName => 'ชื่อบุคคลที่ไว้วางใจ';

  @override
  String get trustedOwnerName => 'ชื่อของคุณที่จะแสดงบนหน้าจอของเขา';

  @override
  String get trustedStep1 =>
      'บุคคลที่ไว้วางใจเปิด MÜHÜR → การตั้งค่า → ความปลอดภัย → บุคคลที่ไว้วางใจ → “เป็นบุคคลที่ไว้วางใจ” ในโทรศัพท์ของตัวเองแล้วแสดงคิวอาร์โค้ดให้คุณ จากนั้นสแกนด้วยปุ่มด้านล่าง';

  @override
  String get trustedScan => 'สแกนคิวอาร์โค้ด';

  @override
  String get trustedStep2 =>
      'ตอนนี้ให้บุคคลที่ไว้วางใจสแกนคิวอาร์โค้ดนี้ด้วยโทรศัพท์ของเขา จากนั้นหน้าจอของเขาจะแสดงรหัสยืนยัน ให้สแกนด้วยปุ่มด้านล่างเพื่อเสร็จสิ้น';

  @override
  String trustedAdded(String name) {
    return 'เพิ่ม $name เป็นบุคคลที่ไว้วางใจแล้ว';
  }

  @override
  String get trustedUnknown =>
      'ไม่รู้จักโค้ดนี้ ตรวจสอบว่าคุณสแกนคิวอาร์โค้ดจากหน้าจอที่ถูกต้อง แล้วลองอีกครั้ง';

  @override
  String get trustedBecomeStep =>
      'แสดงคิวอาร์โค้ดนี้ให้คนที่เพิ่มคุณเป็นบุคคลที่ไว้วางใจ จากนั้นเขาจะแสดงคิวอาร์โค้ดให้คุณ สแกนด้วยปุ่มด้านล่าง';

  @override
  String get trustedBecomeScanHint => 'สแกนคิวอาร์โค้ดบนหน้าจอของเขา';

  @override
  String trustedSaved(String name) {
    return 'บันทึกแล้ว ตอนนี้หาก $name ลืมรหัสผ่าน คุณช่วยได้';
  }

  @override
  String get trustedHelpStep1 =>
      'เขาจะแตะ “ลืมรหัสผ่าน” ที่หน้าจอล็อกแล้วแสดงคิวอาร์โค้ด สแกนโค้ดนั้น';

  @override
  String trustedHelpConfirm(String name) {
    return '$name ต้องการเปิดตู้นิรภัยของตัวเอง $name กำลังขอด้วยตัวเองอยู่ข้างคุณตอนนี้ใช่ไหม หากไม่แน่ใจ อย่าดำเนินการต่อ';
  }

  @override
  String trustedHelpStep2(String name) {
    return 'ให้ $name สแกนคิวอาร์โค้ดนี้ด้วยโทรศัพท์ของตัวเอง โค้ดนี้ใช้ได้เฉพาะในโทรศัพท์เครื่องนั้นและคำขอนี้เท่านั้น';
  }

  @override
  String get recoverTitle => 'กู้คืนตู้นิรภัย';

  @override
  String get recoverPick => 'ใครจะช่วยคุณ';

  @override
  String recoverStep1(String name) {
    return '$name เปิด MÜHÜR → การตั้งค่า → ความปลอดภัย → บุคคลที่ไว้วางใจ → “ช่วยกู้คืน” ในโทรศัพท์ของตัวเองแล้วสแกนคิวอาร์โค้ดนี้ จากนั้นสแกนคิวอาร์โค้ดบนหน้าจอของเขาด้วยปุ่มด้านล่าง';
  }

  @override
  String get recoverScanHint => 'สแกนคิวอาร์โค้ดของบุคคลที่ไว้วางใจ';

  @override
  String get recoverFailed =>
      'กู้คืนไม่สำเร็จ โค้ดนี้ไม่ใช่ของตู้นิรภัยนี้หรือหมดอายุแล้ว เริ่มใหม่อีกครั้ง';

  @override
  String get recoverNewPassword =>
      'ตู้นิรภัยของคุณเปิดแล้ว ตั้งรหัสผ่านหลักใหม่ได้เลย';

  @override
  String get forgotPassword => 'ลืมรหัสผ่าน';

  @override
  String get recoverNone =>
      'MÜHÜR ไม่รู้รหัสผ่านหลักของคุณและรีเซ็ตไม่ได้ ในโทรศัพท์เครื่องนี้ไม่มีบุคคลที่ไว้วางใจ จึงเปิดตู้นิรภัยไม่ได้หากไม่มีรหัสผ่าน\n\nหากคุณนึกออก ให้เพิ่มคนใกล้ชิดที่ การตั้งค่า → ความปลอดภัย → บุคคลที่ไว้วางใจ เพื่อไม่ให้เกิดขึ้นอีก';

  @override
  String get recoverNoneBio =>
      'ในโทรศัพท์เครื่องนี้ไม่มีบุคคลที่ไว้วางใจ เข้าสู่ระบบด้วยลายนิ้วมือ แล้วตั้งรหัสผ่านใหม่ที่ การตั้งค่า → ความปลอดภัย → เปลี่ยนรหัสผ่านหลัก';

  @override
  String get rn120 =>
      '• บุคคลที่ไว้วางใจ: หากลืมรหัสผ่านหลัก คนใกล้ชิด เช่น คู่สมรสหรือลูก ช่วยคุณเปิดตู้นิรภัยได้ ใช้โทรศัพท์สองเครื่องวางข้างกันกับคิวอาร์โค้ด ไม่ต้องใช้อินเทอร์เน็ตและฟรี การตั้งค่า → ความปลอดภัย → บุคคลที่ไว้วางใจ\n• เพิ่ม “ลืมรหัสผ่าน” ที่หน้าจอล็อก';

  @override
  String get importTitle => 'นำเข้าจากแอปอื่น';

  @override
  String get importDesc =>
      'เครื่องมือจัดการรหัสผ่านของ Google, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass และอื่นๆ หรือรายการจากบันทึกของคุณ';

  @override
  String get importProBody =>
      'การย้ายรายการจากตัวจัดการรหัสผ่านอื่นหรือรายการของคุณเองเข้า MÜHÜR ในครั้งเดียวเป็นฟีเจอร์ Pro';

  @override
  String get importIntro =>
      'เลือกไฟล์ที่ส่งออกจากแอปอื่น หรือวางรายการรหัสผ่านเป็นข้อความ ไฟล์และข้อความจะถูกอ่านในโทรศัพท์เครื่องนี้เท่านั้น ไม่ใช้อินเทอร์เน็ต คุณจะได้ตรวจรายการก่อน และจะไม่มีการเพิ่มอะไรจนกว่าคุณจะยืนยัน';

  @override
  String get importPick => 'เลือกไฟล์';

  @override
  String get importHowTitle => 'จะได้ไฟล์มาอย่างไร';

  @override
  String get importHowGoogle =>
      'เครื่องมือจัดการรหัสผ่านของ Google: เปิดเครื่องมือจัดการรหัสผ่าน → การตั้งค่า → ส่งออกรหัสผ่าน';

  @override
  String get importHowOther =>
      'Bitwarden, Proton Pass, 1Password, LastPass, Dashlane, NordPass, Keeper, รหัสผ่านของ Apple, Firefox, Edge: ใช้ “ส่งออก” ในการตั้งค่าของแอปแล้วเลือก CSV';

  @override
  String get importHowExcel =>
      'รายการของคุณเอง: บันทึกจาก Excel เป็น “CSV” ชื่อคอลัมน์ เช่น เว็บไซต์ ชื่อผู้ใช้ และรหัสผ่าน ในแถวแรกจะถูกจดจำโดยอัตโนมัติ';

  @override
  String get importBadFile =>
      'อ่านไฟล์นี้ไม่ได้ เลือกไฟล์ CSV ไฟล์ข้อความ ไฟล์ Samsung Pass (.spass) หรือ KeePass (.kdbx)';

  @override
  String get importEmpty => 'ไม่พบรายการที่นำเข้าได้ในไฟล์';

  @override
  String importDetected(String source) {
    return 'รูปแบบที่จดจำได้: $source';
  }

  @override
  String get importMapTitle => 'จับคู่คอลัมน์';

  @override
  String get importMapHint =>
      'ไม่รู้จักชื่อคอลัมน์ เลือกว่าแต่ละคอลัมน์มีข้อมูลอะไร ด้านล่างจะแสดงตัวอย่างค่าจากไฟล์';

  @override
  String get importHasHeader => 'แถวแรกเป็นชื่อคอลัมน์';

  @override
  String importColumnN(int n) {
    return 'คอลัมน์ $n';
  }

  @override
  String get importColIgnore => 'ไม่ใช้';

  @override
  String get importColTitle => 'ชื่อรายการ';

  @override
  String get importColUrl => 'ที่อยู่เว็บ';

  @override
  String get importColUser => 'ชื่อผู้ใช้ / อีเมล';

  @override
  String get importColPassword => 'รหัสผ่าน';

  @override
  String get importColTotp => 'คีย์ 2FA';

  @override
  String get importColNotes => 'บันทึก';

  @override
  String get importNext => 'ดำเนินการต่อ';

  @override
  String get importNeedPassword =>
      'เลือกคอลัมน์รหัสผ่าน หรือคอลัมน์ชื่อผู้ใช้คู่กับคอลัมน์ชื่อรายการหรือที่อยู่เว็บ';

  @override
  String get importReviewTitle => 'ตรวจสอบรายการ';

  @override
  String get importReviewHint =>
      'เอาเครื่องหมายออกจากรายการที่ไม่ต้องการเพิ่ม แตะไอคอนด้านขวาเพื่อเปลี่ยนหมวดหมู่';

  @override
  String get importNew => 'ใหม่';

  @override
  String get importChanged => 'รหัสผ่านต่างกัน';

  @override
  String get importChangedHint =>
      'มีอยู่ใน MÜHÜR แล้วด้วยเว็บไซต์และชื่อผู้ใช้เดียวกัน แต่รหัสผ่านต่างกัน หากเลือกไว้ รหัสผ่านจะถูกอัปเดต และรหัสเดิมจะอยู่ในประวัติรหัสผ่าน';

  @override
  String get importSame => 'มีใน MÜHÜR แล้ว';

  @override
  String get importSameHint =>
      'รายการเหล่านี้มีอยู่ใน MÜHÜR แล้วและจะไม่ถูกนำเข้า';

  @override
  String get importChangeCategory => 'เปลี่ยนหมวดหมู่';

  @override
  String importGo(int n) {
    return 'นำเข้า ($n)';
  }

  @override
  String importWorking(int done, int total) {
    return 'กำลังนำเข้า… $done/$total';
  }

  @override
  String get importDoneTitle => 'นำเข้าเสร็จแล้ว';

  @override
  String importDoneBody(int added, int updated, int skipped) {
    return 'เพิ่ม: $added · อัปเดตรหัสผ่าน: $updated · ข้าม: $skipped';
  }

  @override
  String get importDeleteFile =>
      'สำคัญ: ไฟล์ที่เลือกมีรหัสผ่านของคุณเป็นข้อความธรรมดา โปรดลบออกจากโทรศัพท์ (เช่น จากโฟลเดอร์ดาวน์โหลด) และจากคอมพิวเตอร์ด้วยหากมีอยู่';

  @override
  String get importUntitled => 'รายการไม่มีชื่อ';

  @override
  String get trustedConfirmScan => 'สแกนรหัสยืนยัน';

  @override
  String get trustedConfirmHint => 'สแกนรหัสยืนยันบนโทรศัพท์อีกเครื่อง';

  @override
  String trustedConfirmShow(String name) {
    return 'ขั้นตอนสุดท้าย: ให้ $name สแกนรหัสยืนยันนี้ด้วยโทรศัพท์ของตัวเอง การเพิ่มจะยังไม่เสร็จจนกว่าจะสแกน';
  }

  @override
  String get trustedConfirmWrong =>
      'รหัสยืนยันนี้ไม่ใช่ของการเพิ่มครั้งนี้ สแกนรหัสที่แสดงอยู่ตอนนี้บนโทรศัพท์อีกเครื่อง';

  @override
  String get trustedHelpNone =>
      'คุณยังไม่ได้เก็บชิ้นส่วนกู้คืนของใคร เมื่อคนใกล้ชิดเพิ่มคุณเป็นบุคคลที่ไว้วางใจ ให้แตะ “เป็นบุคคลที่ไว้วางใจ” ในหน้าจอนี้แล้วทำตามขั้นตอน';

  @override
  String get importPaste => 'วางข้อความ';

  @override
  String get importPasteTitle => 'นำเข้าจากข้อความ';

  @override
  String get importPasteHint =>
      'วางรายการรหัสผ่านจากโน้ต WhatsApp หรือที่อื่นที่นี่ รายการจะถูกจดจำได้ดีขึ้นหากคั่นด้วยบรรทัดว่าง ป้ายกำกับเช่น “ชื่อผู้ใช้:” และ “รหัสผ่าน:” ก็เข้าใจได้';

  @override
  String get importPasteExample =>
      'Gmail\nชื่อผู้ใช้: ali@gmail.com\nรหัสผ่าน: ••••••\n\nInstagram - ali_123 - ••••••';

  @override
  String get importPasteFromClipboard => 'วางจากคลิปบอร์ด';

  @override
  String get importNothingFound =>
      'ไม่พบรายการที่มีรหัสผ่านหรือชื่อผู้ใช้ในข้อความ';

  @override
  String get importDeleteText =>
      'สำคัญ: ข้อความที่วางยังคงอยู่แบบเปิดเผยในที่ที่คุณคัดลอกมา (โน้ต WhatsApp ฯลฯ) หากนำเข้าถูกต้องแล้ว แนะนำให้ลบออกจากที่นั่น ล้างคลิปบอร์ดแล้ว';

  @override
  String get importHowSamsung =>
      'Samsung Pass: ใช้ “ส่งออกข้อมูล” ในการตั้งค่า Samsung Pass แล้วตั้งรหัสผ่าน จะได้ไฟล์ .spass เลือกไฟล์นั้นที่นี่แล้วใส่รหัสผ่านเดียวกัน';

  @override
  String get importHowText =>
      'รายการในโน้ตหรือ WhatsApp: คัดลอกข้อความแล้วแตะ “วางข้อความ”';

  @override
  String get importSpassTitle => 'ไฟล์ Samsung Pass';

  @override
  String get importSpassBody =>
      'ไฟล์นี้ถูกเข้ารหัส ใส่รหัสผ่านที่ตั้งไว้ตอนส่งออกจาก Samsung Pass';

  @override
  String get importSpassPassword => 'รหัสผ่านสำหรับส่งออก';

  @override
  String get importSpassOpen => 'เปิด';

  @override
  String get importSpassWrong => 'รหัสผ่านไม่ถูกต้องหรือไฟล์เสียหาย';

  @override
  String importSpassCardNote(String first, String last) {
    return 'Samsung Pass ไม่ส่งออกหมายเลขบัตรแบบเต็ม 6 หลักแรก: $first 4 หลักสุดท้าย: $last';
  }

  @override
  String get exportTitle => 'ส่งออกไปยังแอปอื่น';

  @override
  String get exportDesc => 'เป็นไฟล์ KeePass ที่เข้ารหัส (.kdbx) หรือไฟล์ CSV';

  @override
  String get exportProBody =>
      'การส่งออกรายการเป็นไฟล์ที่ตัวจัดการรหัสผ่านอื่นเปิดได้เป็นฟีเจอร์ Pro ส่วนการสำรองข้อมูล MÜHÜR แบบเข้ารหัสและการส่งออกเป็น Excel ยังคงฟรี';

  @override
  String get exportIntro =>
      'ส่งออกรายการเป็นไฟล์เพื่อย้ายไปยังตัวจัดการรหัสผ่านอื่น รายการในถังขยะจะไม่รวมอยู่ด้วย';

  @override
  String get exportKdbx => 'KeePass (.kdbx) — เข้ารหัส';

  @override
  String get exportKdbxDesc =>
      'แนะนำ เปิดได้ใน KeePass, KeePassXC, KeePassDX และ Strongbox ทุกช่องข้อมูลและหมวดหมู่จะถูกเก็บไว้ และไฟล์จะเข้ารหัสด้วยรหัสผ่านที่คุณตั้ง';

  @override
  String get exportCsv => 'CSV — ไม่เข้ารหัส';

  @override
  String get exportCsvDesc =>
      'แอปส่วนใหญ่นำเข้าได้ เช่น เครื่องมือจัดการรหัสผ่านของ Google, Bitwarden, Proton Pass และ 1Password ไฟล์ไม่ได้เข้ารหัส ลบทิ้งเมื่อใช้เสร็จ';

  @override
  String get exportFilePassword => 'รหัสผ่านไฟล์';

  @override
  String get exportFilePasswordAgain => 'รหัสผ่านไฟล์ (อีกครั้ง)';

  @override
  String get exportFilePasswordHint =>
      'ต้องใช้รหัสผ่านนี้เพื่อเปิดไฟล์ MÜHÜR ไม่เก็บรหัสนี้ไว้ หากลืมจะเปิดไฟล์ไม่ได้';

  @override
  String get exportCsvWarn =>
      'ไฟล์นี้จะไม่ถูกเข้ารหัส ทุกคนที่เปิดไฟล์จะเห็นรหัสผ่านทั้งหมดของคุณ';

  @override
  String get exportCsvAgree =>
      'ฉันเข้าใจแล้ว ความปลอดภัยของไฟล์นี้เป็นความรับผิดชอบของฉัน';

  @override
  String get exportWorking => 'กำลังเตรียมไฟล์…';

  @override
  String get exportSaved => 'บันทึกไฟล์แล้ว';

  @override
  String get exportFailed => 'สร้างไฟล์ไม่ได้';

  @override
  String get exportEmpty => 'ไม่มีรายการให้ส่งออก';

  @override
  String get importHowKeepass =>
      'KeePass / KeePassXC: เลือกไฟล์ .kdbx แล้วใส่รหัสผ่านฐานข้อมูล ไม่รองรับฐานข้อมูลที่ต้องใช้ไฟล์กุญแจ';

  @override
  String get importKdbxTitle => 'ฐานข้อมูล KeePass';

  @override
  String get importKdbxBody =>
      'ไฟล์นี้ถูกเข้ารหัส ใส่รหัสผ่านหลักของฐานข้อมูล KeePass ไฟล์ที่สร้างด้วยการตั้งค่าที่เข้มงวดอาจใช้เวลาเปิดถึงหนึ่งนาที';

  @override
  String get importKdbxPassword => 'รหัสผ่านฐานข้อมูล';

  @override
  String get importKdbxWrong =>
      'รหัสผ่านไม่ถูกต้อง หรือฐานข้อมูลต้องใช้ไฟล์กุญแจ';

  @override
  String get importKdbxFailed => 'เปิดไฟล์ KeePass นี้ไม่ได้';

  @override
  String get importKdb1 =>
      'ไม่รองรับรูปแบบ KeePass 1 (.kdb) แบบเก่า บันทึกไฟล์เป็น .kdbx ใน KeePass แล้วลองอีกครั้ง';

  @override
  String get importOpening => 'กำลังเปิดไฟล์… อาจใช้เวลาสักครู่';

  @override
  String get rn130 =>
      '• นำเข้า (Pro): ย้ายรายการทั้งหมดในครั้งเดียวจากเครื่องมือจัดการรหัสผ่านของ Google, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass และอื่นๆ หรือจากรายการในโน้ตหรือ WhatsApp คุณจะได้ตรวจรายการก่อน\n• ส่งออก (Pro): บันทึกรายการเป็นไฟล์ KeePass ที่เข้ารหัส (.kdbx) หรือไฟล์ CSV ที่แอปอื่นอ่านได้\n• ทั้งสองอยู่ใน การตั้งค่า → สำรอง';

  @override
  String get rn140 =>
      '• กรอกอัตโนมัติสะดวกขึ้น: เมื่อแตะช่องเข้าสู่ระบบ MÜHÜR จะเปิดเป็นการ์ดเล็ก ๆ ทับแอปที่คุณใช้อยู่ โดยไม่ต้องออกจากแอปนั้น\n• การปลดล็อกด้วยชีวมิติจะเปิดขึ้นเอง และหากมีรายการที่ตรงกันเพียงรายการเดียว ชื่อผู้ใช้และรหัสผ่านจะถูกกรอกทันที\n• การตั้งค่าใหม่ “เซสชันกรอกอัตโนมัติ” (การตั้งค่า → ความปลอดภัย): หลังปลดล็อก MÜHÜR กรอกซ้ำได้ 30 วิ 1 นาที หรือ 5 นาทีโดยไม่ถามอีก ค่าเริ่มต้น: ปิด';
}
