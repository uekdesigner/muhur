// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'MÜHÜR';

  @override
  String get catBanks => '銀行';

  @override
  String get catWebsites => 'ウェブサイト';

  @override
  String get catEmails => 'メール';

  @override
  String get catSocial => 'SNS';

  @override
  String get catBusiness => '仕事';

  @override
  String get catOther => 'その他';

  @override
  String get setupTitle => 'マスターパスワードを作成';

  @override
  String get setupInfo => 'このパスワードは復元できません。忘れるとデータを二度と開けなくなります。';

  @override
  String get masterPassword => 'マスターパスワード';

  @override
  String get confirmPassword => 'パスワードを確認';

  @override
  String get changeMasterPassword => 'マスターパスワードを変更';

  @override
  String get currentPassword => '現在のパスワード';

  @override
  String get newPassword => '新しいパスワード';

  @override
  String get newPasswordSame => '新しいパスワードは現在のものと異なる必要があります。';

  @override
  String get change => '変更';

  @override
  String get masterPasswordChanged => 'マスターパスワードを変更しました。';

  @override
  String get changePasswordFailed => 'パスワードを変更できませんでした。もう一度お試しください。';

  @override
  String get passwordTooShort => '8文字以上にしてください。';

  @override
  String get passwordNeedsMix => '小文字・大文字・数字を含めてください。';

  @override
  String get reqLength => '8文字以上';

  @override
  String get reqLower => '小文字';

  @override
  String get reqUpper => '大文字';

  @override
  String get reqDigit => '数字';

  @override
  String get reqSpecial => '記号 (!@#...) – 任意';

  @override
  String get reqOptional => '任意';

  @override
  String get passwordsDontMatch => 'パスワードが一致しません。';

  @override
  String get createVault => '作成';

  @override
  String get unlock => '開く';

  @override
  String get wrongPassword => 'マスターパスワードが違います。';

  @override
  String lockedOut(int seconds) {
    return '試行回数が多すぎます。$seconds秒後にもう一度お試しください。';
  }

  @override
  String get enableBiometricsQ => '生体認証でのロック解除を有効にしますか？';

  @override
  String get enable => '有効にする';

  @override
  String get notNow => '後で';

  @override
  String get biometricReason => 'MÜHÜRのロックを解除';

  @override
  String get lockNow => 'ロック';

  @override
  String get all => 'すべて';

  @override
  String get noEntries => 'まだ項目がありません';

  @override
  String get searchHint => 'タイトル・ドメイン・タグを検索';

  @override
  String get addEntry => '項目を追加';

  @override
  String get editEntry => '項目を編集';

  @override
  String get title => 'タイトル';

  @override
  String get category => 'カテゴリ';

  @override
  String get domain => 'ドメイン（例: example.com）';

  @override
  String get tags => 'タグ';

  @override
  String get fields => 'フィールド';

  @override
  String get addField => 'フィールドを追加';

  @override
  String get typeText => 'テキスト';

  @override
  String get sensitive => '値を隠す';

  @override
  String get save => '保存';

  @override
  String get delete => '削除';

  @override
  String get moveToTrash => 'ゴミ箱へ';

  @override
  String get trash => 'ゴミ箱';

  @override
  String get trashKeepFor => 'ゴミ箱の保持期間';

  @override
  String get trashHint =>
      '削除した項目は暗号化されたままゴミ箱に残り、復元できます。この日数が過ぎると、次に保管庫を開いたときに完全に削除されます。期間を短くすると、古い項目もゴミ箱から削除されます。ゴミ箱を空にすると元に戻せません。';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
    );
    return '$_temp0';
  }

  @override
  String get openTrash => 'ゴミ箱';

  @override
  String get trashEmpty => 'ゴミ箱は空です。';

  @override
  String get restore => '復元';

  @override
  String get deleteForever => '完全削除';

  @override
  String get deleteForeverConfirm => 'この項目を完全に削除しますか？元に戻せません。';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$count日',
    );
    return '$_temp0';
  }

  @override
  String get emptyTrashNow => '空にする';

  @override
  String emptyTrashConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
    );
    return 'ゴミ箱の$_temp0を完全に削除しますか？元に戻せません。';
  }

  @override
  String get cancel => 'キャンセル';

  @override
  String get deleteConfirm => 'この項目をゴミ箱に移動しますか？ゴミ箱を空にするまでは復元できます。';

  @override
  String get titleRequired => 'タイトルは必須です。';

  @override
  String get fieldUsername => 'ユーザー名';

  @override
  String get fieldPassword => 'パスワード';

  @override
  String get fieldIban => 'IBAN';

  @override
  String get fieldNote => 'メモ';

  @override
  String get copy => 'コピー';

  @override
  String get settings => '設定';

  @override
  String get settingsSecurity => 'セキュリティ';

  @override
  String get settingsBackup => 'バックアップ';

  @override
  String get settingsGeneral => '一般';

  @override
  String get settingsAbout => '情報';

  @override
  String get autoLock => '自動ロック';

  @override
  String get immediately => 'すぐに';

  @override
  String get copyTimer => 'コピー保持時間';

  @override
  String get copyTimerHint =>
      'コピーしたデータはこの時間が経つとクリップボードから消去され、それまでは保管庫が開いたままになります。';

  @override
  String secondsShort(int seconds) {
    return '$seconds秒';
  }

  @override
  String get biometricUnlock => '生体認証';

  @override
  String get generator => 'パスワード生成';

  @override
  String get generate => '生成';

  @override
  String get length => '長さ';

  @override
  String get lowercase => '小文字 (a-z)';

  @override
  String get uppercase => '大文字 (A-Z)';

  @override
  String get digits => '数字 (0-9)';

  @override
  String get symbols => '記号 (!@#...)';

  @override
  String get avoidAmbiguous => '紛らわしい文字を除く (O/0, l/1)';

  @override
  String get regenerate => '再生成';

  @override
  String get usePassword => '使用';

  @override
  String get strengthWeak => '弱い';

  @override
  String get strengthFair => '普通';

  @override
  String get strengthGood => '良い';

  @override
  String get strengthStrong => '強い';

  @override
  String get scan => 'スキャン';

  @override
  String get scanHint => 'カメラを文字の上で動かさずに保持してください。IBANモードでは自動で検出されます。';

  @override
  String get scanning => 'スキャン中...';

  @override
  String get ibanCorrected => 'OCRの誤りを修正した可能性があります。よく確認してください。';

  @override
  String get cameraError => 'カメラを使用できません。カメラの権限を確認してください。';

  @override
  String get editBeforeUse => '確認して編集';

  @override
  String get useValue => '使用';

  @override
  String get scanIsThis => 'これですか？';

  @override
  String get scanNo => 'いいえ';

  @override
  String get scanYes => 'はい';

  @override
  String get brandName => 'MÜHÜR';

  @override
  String get brandSubtitle => 'パスワードマネージャー';

  @override
  String get tagline =>
      'デジタルデータに封印を。\nサーバーなし。あなたとあなたのデータだけ。\nMÜHÜR：デジタルの記憶を守る最も安全な鍵。';

  @override
  String get login => '開く';

  @override
  String get infoTitle => 'MÜHÜRについて';

  @override
  String get infoBody =>
      'MÜHÜRはパスワードを暗号化して、この端末にだけ保存します。アカウントもサーバーもありません。\n\nマスターパスワードは復元できません。忘れるとデータを開けなくなるため、暗号化バックアップを保管してください。';

  @override
  String get understandNoRecovery => '忘れたマスターパスワードは復元できないことを理解しました。';

  @override
  String get close => '閉じる';

  @override
  String get language => '言語';

  @override
  String get languageSystem => 'システムの設定';

  @override
  String get sectionLanguage => '言語';

  @override
  String get sectionExperience => '操作';

  @override
  String get sectionAppearance => '外観';

  @override
  String get panelDarkness => 'パネルの濃さ';

  @override
  String get panelDarknessDesc => 'パネルとカードの透明度を変えます';

  @override
  String get backgroundTitle => '背景';

  @override
  String get backgroundDim => '暗さ';

  @override
  String get backgroundDimDesc => '背景画像を暗く、または明るくします';

  @override
  String get bgBronze => 'ブロンズ';

  @override
  String get bgEmber => '残り火';

  @override
  String get bgSapphire => 'サファイア';

  @override
  String get bgObsidian => '黒曜石';

  @override
  String get bgLumen => 'ルーメン';

  @override
  String get smartGuide => 'スマートヒント';

  @override
  String get smartGuideDesc => '機能を初めて使うときに短いヒントを表示します';

  @override
  String get haptics => '振動';

  @override
  String get hapticsDesc => '指紋でのロック解除時とコピー時に短く振動します';

  @override
  String get reduceAnimations => 'アニメーションなし';

  @override
  String get reduceAnimationsDesc =>
      'アプリ内のすべてのアニメーションをオフにします：ヘルプアイコンの揺れと光、ヘルプメニュー、画面遷移、ダイアログ、スキャナーの線。動作の遅い端末や、動きに敏感な方に便利です。';

  @override
  String get resetTips => 'ヒントをリセット';

  @override
  String get resetTipsDesc => 'ヘルプのアニメーションとすべてのヒントを再表示します';

  @override
  String get tipsResetDone => 'ヒントが再び表示されます';

  @override
  String get tipLongPress => 'ヒント：項目を長押しして選択すると、まとめて削除できます。';

  @override
  String get statTotal => '合計';

  @override
  String get statReused => '使い回し';

  @override
  String get planFree => '無料';

  @override
  String get screenshotAllow => 'スクリーンショットを許可';

  @override
  String get screenshotAllowHint => '下で設定した時間だけ画面保護がオフになり、その後自動でオンに戻ります。';

  @override
  String get backupSection => '暗号化バックアップ';

  @override
  String get backupExport => 'バックアップ作成';

  @override
  String get backupExportDesc =>
      'ゴミ箱を含むすべての項目を、バックアップ用パスワードで保護されたファイルに保存します。ファイルは安全な場所に保管してください。';

  @override
  String get backupImport => '復元';

  @override
  String get backupImportDesc => 'バックアップファイルの項目を追加します。既存の項目が上書きや削除されることはありません。';

  @override
  String get backupPasswordTitle => 'バックアップのパスワード';

  @override
  String get backupPasswordInfo =>
      'このパスワードはバックアップファイルを保護します。マスターパスワードと違っていても構いません。忘れるとバックアップを開けません。';

  @override
  String get backupEnterPassword => 'バックアップのパスワードを入力';

  @override
  String get backupContinue => '次へ';

  @override
  String get backupSaved => 'バックアップを保存しました';

  @override
  String get backupFailed => 'バックアップを作成できませんでした';

  @override
  String backupRestored(int added, int skipped) {
    return '$added件追加、$skipped件は既存';
  }

  @override
  String get backupWrongPassword => 'バックアップのパスワードが違います';

  @override
  String get backupInvalidFile => '有効なMÜHÜRバックアップファイルではありません';

  @override
  String get backupReminderTitle => 'バックアップのリマインダー';

  @override
  String get backupReminderDesc =>
      '最後のバックアップがこれより古くなるとホーム画面でお知らせします。0にするとオフになります。';

  @override
  String get backupReminderOff => 'オフ';

  @override
  String get backupReminderNever =>
      'まだバックアップしていません。パスワードを失わないよう、今すぐバックアップしましょう。';

  @override
  String backupReminderAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '最後のバックアップは$days日前です。',
    );
    return '$_temp0';
  }

  @override
  String get backupReminderNow => 'バックアップ';

  @override
  String get backupReminderLater => '後で';

  @override
  String get statusScreenOn => '画面保護オン：スクリーンショットと画面録画をブロック中';

  @override
  String get statusScreenOff => '画面保護は一時的にオフ：スクリーンショットを許可中';

  @override
  String get statusBackupNever => 'バックアップはまだありません。設定 > バックアップで作成してください';

  @override
  String statusBackupOk(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '最後のバックアップ：$days日前',
      one: '最後のバックアップ：昨日',
      zero: '今日バックアップ済み',
    );
    return '$_temp0';
  }

  @override
  String statusBackupOverdue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'バックアップ期限切れ：最後は$days日前',
    );
    return '$_temp0';
  }

  @override
  String statusTrash(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ゴミ箱に$count件',
      zero: 'ゴミ箱は空です',
    );
    return '$_temp0';
  }

  @override
  String get statusBiometricOn => '生体認証でのロック解除：オン';

  @override
  String get statusBiometricOff => '生体認証でのロック解除：オフ（タップして設定）';

  @override
  String get helpStatusScreen => '盾アイコン：画面保護（緑＝オン、薄い＝オフ）';

  @override
  String get helpStatusBackup => 'バックアップアイコン：バックアップ状況（緑＝最近、薄い＝要バックアップ）';

  @override
  String get helpStatusTrash => 'ゴミ箱アイコン：削除した項目（数字＝待機中の件数、タップで開く）';

  @override
  String get helpStatusBiometric => '指紋アイコン：生体認証（緑＝オン、タップで変更）';

  @override
  String get helpTitle => 'ヘルプ';

  @override
  String get helpMenuTitle => '使い方';

  @override
  String get helpAdd => '＋ボタン：新しい項目を追加';

  @override
  String get helpTap => 'カードをタップ：詳細を表示';

  @override
  String get helpLongPress => '長押し：選択して削除';

  @override
  String get helpSearch => '検索：すばやく探す';

  @override
  String get helpCategories => 'カテゴリ：項目を絞り込む';

  @override
  String get helpLock => '鍵アイコン：今すぐ保管庫をロック';

  @override
  String get helpSettings => '設定：バックアップ、自動ロックなど';

  @override
  String get helpStats => '下のパネル：保管庫の概要';

  @override
  String deleteSelectedConfirm(int count) {
    return '選択した$count件をゴミ箱に移動しますか？';
  }

  @override
  String get fcBankName => '銀行名';

  @override
  String get fcInternetBankingPassword => 'ネットバンキングのパスワード';

  @override
  String get fcCardPin => 'カードの暗証番号';

  @override
  String get fcCardNumber => 'カード番号';

  @override
  String get fcExpiryDate => '有効期限';

  @override
  String get fcCvv => 'CVV / CVC';

  @override
  String get fcCustomerServiceNo => 'サポート番号';

  @override
  String get fcCustomerNoTc => '顧客番号 / ID';

  @override
  String get fcAccountType => '口座種別';

  @override
  String get fcPhoneBankingPassword => 'テレフォンバンキングのパスワード';

  @override
  String get fcSwiftBic => 'SWIFT / BIC';

  @override
  String get fcCardStatementDate => '締め日 / 支払日';

  @override
  String get fcAccountTitle => '口座名義';

  @override
  String get fcEmailAddress => 'メールアドレス';

  @override
  String get fcRecoveryEmail => '予備のメール';

  @override
  String get fcRecoveryPhone => '予備の電話番号';

  @override
  String get fc2faBackupCodes => '2FA / バックアップコード';

  @override
  String get fcSecurityQA => '秘密の質問';

  @override
  String get fcPasswordChangeDate => 'パスワード変更日';

  @override
  String get fcPlatformTitle => 'サービス / 名称';

  @override
  String get fcUsernameProfileId => 'ユーザー名 / プロフィールID';

  @override
  String get fcRegisteredEmail => '登録メール';

  @override
  String get fcRegisteredPhone => '登録電話番号';

  @override
  String get fcProfileUrl => 'プロフィールURL';

  @override
  String get fcAccountTypeStatus => 'アカウント種別 / 状態';

  @override
  String get fcLinkedMainAccount => '連携アカウント';

  @override
  String get fc2faSecretKey => '2FAシークレットキー';

  @override
  String get fcServiceName => '組織';

  @override
  String get fcCompanyName => '会社名';

  @override
  String get fcCorporateUserId => 'ユーザー名 / 社員ID';

  @override
  String get fcPanelUrl => '管理画面URL';

  @override
  String get fcDepartmentPosition => '部署 / 役職';

  @override
  String get fcLicenseCode => '顧客 / ライセンス';

  @override
  String get fcSupportContact => 'サポート窓口';

  @override
  String get fcSiteName => 'サイト名';

  @override
  String get fcWebAddress => 'サイトURL';

  @override
  String get fcUsernameEmail => 'ユーザー名 / メール';

  @override
  String get pickFieldTitle => 'フィールドを選択';

  @override
  String get generatorSettings => '生成の設定';

  @override
  String get saveAndExit => '保存して戻る';

  @override
  String get customField => 'カスタムフィールド';

  @override
  String get customFieldName => 'フィールド名';

  @override
  String get customFieldType => '種類';

  @override
  String get customTypeText => 'テキスト';

  @override
  String get customTypeNote => 'メモ';

  @override
  String get customTypePassword => 'パスワード';

  @override
  String get customTypeDate => '日付';

  @override
  String get customTypePhone => '電話番号';

  @override
  String get orphanVaultTitle => '古い保管庫が見つかりました';

  @override
  String get orphanVaultBody =>
      'この端末に以前の保管庫ファイルがありますが、鍵を読み取れないため開けません。続けると古いデータは削除されます。バックアップがある場合は、新しい保管庫を作成してから復元してください。';

  @override
  String get orphanVaultReplace => '削除して続行';

  @override
  String get forgotOldPassword => '現在のパスワードを忘れました';

  @override
  String get useCurrentPassword => '現在のパスワードを使う';

  @override
  String get forgotPasswordBioHint =>
      '指紋で確認すると、新しいマスターパスワードを設定できます。項目はそのまま残ります。';

  @override
  String get bioConfirmFailed => '生体認証での確認に失敗したか、キャンセルされました。';

  @override
  String get biometricChangedBody =>
      '指紋または顔の設定が変更されたため、安全のため生体認証でのログインをオフにしました。';

  @override
  String get limitReachedTitle => '無料版の上限に達しました';

  @override
  String limitReachedBody(int count) {
    return '無料版では各カテゴリに$count件まで保存できます。項目を削除するか、Proにアップグレードすると無制限になります。';
  }

  @override
  String get scanLimitTitle => '無料スキャンを使い切りました';

  @override
  String scanLimitBody(int count) {
    return '無料スキャン$count回をすべて使いました。Proにアップグレードすると無制限にスキャンできます。';
  }

  @override
  String backupRestoreLimited(int added, int limited) {
    return '$added件追加、$limited件は復元されませんでした（無料版の上限）。バックアップファイルは変更されていません。';
  }

  @override
  String get aboutProtectionTitle => 'データの保護方法';

  @override
  String get aboutProtectionBody =>
      '保存したものはすべて、この端末上で強力な暗号化によって守られます。開けられるのはマスターパスワードだけで、そのパスワードはMÜHÜR自身も含めてどこにも保存されません。パスワードがなければデータは読めません。';

  @override
  String get aboutOfflineTitle => 'オフラインで動作';

  @override
  String get aboutOfflineBody =>
      'MÜHÜRはインターネットに一切接続しません。アカウントもサーバーもクラウドもありません。暗号化バックアップやExcelファイルとして自分で書き出さない限り、パスワードはこの端末から出ません。';

  @override
  String get aboutRights => '無断複製・転載を禁じます。';

  @override
  String statusClipboard(int seconds) {
    return 'クリップボードは$seconds秒後に消去されます。タップすると今すぐ消去します。';
  }

  @override
  String get helpStatusClipboard => 'クリップボードアイコン：コピーした値（数字＝消去までの秒数、タップで今すぐ消去）';

  @override
  String aboutVersionLine(String version) {
    return 'バージョン $version';
  }

  @override
  String get aboutReleaseNotes => 'リリースノート';

  @override
  String get aboutHowTitle => '使い方';

  @override
  String get aboutStoryTitle => 'MÜHÜRの物語';

  @override
  String get aboutDeveloperTitle => '開発者について';

  @override
  String get aboutPrivacySection => 'プライバシーポリシー';

  @override
  String get aboutPermissionsTitle => '権限とデータ';

  @override
  String get aboutSupportSection => 'サポート';

  @override
  String get aboutRate => 'Google Playで評価する';

  @override
  String get aboutRateDesc => 'ストアページで評価やレビューを残す';

  @override
  String get aboutInBrief => 'かんたんに言うと';

  @override
  String get aboutTechnical => '技術的な詳細';

  @override
  String get aboutProtectionTech =>
      '• 保管庫はランダムな256ビットの鍵で暗号化されます。この鍵は、マスターパスワードからArgon2id（メモリ32 MiB、3回）で生成した鍵を使い、AES-256-GCMで封印されます。鍵生成の設定は封印に結び付いているため、改ざんは検出されます。\n• データベースはSQLCipherで暗号化され、その鍵は保管庫の鍵からHKDF-SHA256で生成されます。\n• 機密性の高いフィールドはさらにAES-256-GCMで暗号化され、その項目とフィールドに結び付けられます。\n• パスワードを5回間違えると30秒待つ必要があり、その後は毎回2倍になり最大1時間です。端末の時計を変えても待ち時間は短くなりません。\n• 生体認証は強力な生体認証（クラス3）のみを受け付け、新しい指紋や顔を登録するとオフになります。ほとんどの機種では顔認証がこのレベルに達していないため、通常は指紋のみ使用できます。\n• スクリーンショットと画面録画はブロックされ、アプリを離れると保管庫はロックされます。コピーした値は機密として扱われ、自動で消去されます。';

  @override
  String get aboutOfflineTech =>
      '• 公開版のアプリにはインターネットやネットワークの権限がありません。ライブラリが要求しても削除されます。\n• クラウドバックアップと別の端末への移行はオフになっているため、アプリのデータが端末の外にコピーされることはありません。\n• 文字認識はアプリに組み込まれたモデルで端末上で動作します。カメラの映像はメモリ上で処理され、保存されることはありません。\n• データが端末の外に出るのは、自分で書き出したときだけです。暗号化されたバックアップファイルか、安全管理が自分の責任となる暗号化されていないExcelファイルのどちらかです。';

  @override
  String get aboutPermissionsBody =>
      'MÜHÜRは個人データを収集せず、広告を表示せず、分析ツールも使わず、誰とも何も共有しません。求める権限はカメラ（文字のスキャン用）と生体認証（ロック解除用）だけです。サブスクリプションはGoogle Playが管理し、アプリが支払い情報を見ることはありません。アプリを削除すると、すべてのデータも削除されます。削除する前に、項目をExcelに書き出せます。そのファイルの安全管理はご自身の責任です。';

  @override
  String get aboutPermissionsTech =>
      '• カメラ：スキャナーを開いているときだけ使用し、写真は保存せず、音声も録音しません。\n• 生体認証：指紋や顔は端末のシステム画面が確認し、MÜHÜRがそのデータを受け取ることはありません。\n• ファイル：バックアップやExcelファイルの保存先・読み込み元を自分で選んだときだけアクセスします。\n• アカウント、サーバー、追跡用・広告用IDはありません。\n• アプリのダウンロードとサブスクリプションの購入は、Googleのプライバシーポリシーに基づきGoogle Playが処理します。';

  @override
  String get how1T => '保管庫とマスターパスワード';

  @override
  String get how1B =>
      'すべてはこの端末上の暗号化された保管庫に保存されます。開けられるのはマスターパスワードだけです。復元できないため、覚えられるものを選び、バックアップを作成してください。';

  @override
  String get how2T => '項目とカテゴリ';

  @override
  String get how2B =>
      'カテゴリは固定です（銀行、ウェブサイト、メール、SNS、仕事、その他）。＋ボタンで項目を追加するときにカテゴリを選ぶと、そのカテゴリに合ったフィールドが用意されます。新しいカテゴリは作成できませんが、「フィールドを追加」で項目にフィールドを加えられます。一覧から選ぶか、好きな名前で「カスタムフィールド」を作成してください。';

  @override
  String get how3T => '安全なコピー';

  @override
  String get how3B =>
      '欄をタップするとコピーされます。クリップボードは設定した時間が経つと自動で消去されます。ホーム画面のクリップボードアイコンが残り時間を表示し、タップするとすぐに消去されます。';

  @override
  String get how4T => 'カメラでスキャン';

  @override
  String get how4B => 'カードや書類にカメラを向けると、IBANや文字を入力せずに読み取れます。保存する前に結果を確認してください。';

  @override
  String get how5T => 'ゴミ箱';

  @override
  String get how5B => '削除した項目は暗号化されたままゴミ箱に残り、設定した期間が終わるまで復元できます。';

  @override
  String get how6T => 'バックアップと復元';

  @override
  String get how6B =>
      '専用のパスワード付きの暗号化バックアップファイルを作成し、安全な場所に保管してください。復元は項目を追加するだけで、既存の項目が上書きされることはありません。';

  @override
  String get how7T => 'ロックと生体認証';

  @override
  String get how7B =>
      'アプリを離れると保管庫は自動でロックされます。生体認証をオンにすると、指紋で開けられます（対応機種では顔でも開けられます）。';

  @override
  String get storyBody =>
      '偉大な発明はどれも、自分の暮らしの小さな行き詰まりを解決しようとするところから始まります。MÜHÜRの物語もまさにそうです。デジタル世界の混乱の中で失われていく記憶と、「自分のものを守りたい」という本能から生まれた、素朴でありながら力強い旅です。\n\nすべては、たった一つのパスワードを忘れたことで生じた、あのもどかしい足止めから始まりました。他人のクラウドサーバーに頼らず、自分の端末だけで動く個人的な避難所としてMÜHÜRを設計しました。やがて、デジタルのプライバシーを取り戻したいと願っているのは自分だけではないと気づきました。\n\n今、MÜHÜRは、データをどのサーバーにも預けず、完全に自分の管理下に置きたいすべての人のためにあります。\n\nデジタルの記憶に、最も安全な鍵で封印を。';

  @override
  String get devBody =>
      'MÜHÜRは、UEK DESIGNERによる独立したプロジェクトで、トルコで設計・開発されています。MÜHÜRをご利用いただきありがとうございます。';

  @override
  String get rn100 =>
      '• 最初のリリースです。\n• マスターパスワードで開く、端末上の暗号化された保管庫（Argon2id + AES-256）。\n• 銀行、ウェブサイト、メール、SNS、仕事用アカウントのための入力欄。\n• 強度表示付きのパスワード生成。\n• カメラによるIBANと文字のスキャン。\n• 指紋によるロック解除（対応機種では顔も）。\n• 暗号化バックアップと復元。\n• Excelへの書き出し（暗号化なし、自己責任）。\n• 自動で整理されるゴミ箱。\n• 使い回しのパスワードがわかる保管庫の概要。\n• 2段階認証コード（QRコードで追加）。\n• パスワード履歴と保管庫の健康状態。\n• カード不要の14日間無料Pro体験。\n• 自動ロック、画面保護、クリップボードのカウントダウン。\n• 完全にオフラインで動作。\n• 18言語に対応。';

  @override
  String get excelExport => 'Excelに書き出す';

  @override
  String get excelExportDesc => '項目を暗号化せずに.xlsxファイルへ書き出します（アプリ削除前など）';

  @override
  String get excelExportWarnTitle => '暗号化されない書き出し';

  @override
  String get excelExportWarn =>
      'Excelファイルは暗号化されません。ファイルを入手した人は誰でも、すべてのパスワードを読めます。保管場所、共有する相手、使用後の削除は、すべてご自身の責任となります。ゴミ箱の項目は含まれません。';

  @override
  String get excelExportAgree => '理解しました。ファイルの安全管理は自分の責任です。';

  @override
  String get excelExportSaved => 'Excelファイルを保存しました。不要になったら削除してください。';

  @override
  String get excelExportFailed => 'Excelファイルを作成できませんでした。';

  @override
  String get excelColDomain => 'ドメイン';

  @override
  String get excelColUpdated => '最終更新';

  @override
  String get how8T => 'Excelへの書き出し';

  @override
  String get how8B =>
      'バックアップ設定の「Excelに書き出す」は、ゴミ箱以外のすべての項目を、カテゴリごとにシートを分けて.xlsxファイルに書き出します。ファイルは暗号化されません。マスターパスワードで確認し、ファイルの安全管理が自分の責任であることに同意したうえで実行されます。不要になったら削除してください。';

  @override
  String get proFeatureTitle => 'Pro機能';

  @override
  String get proFieldsBody =>
      '項目にフィールドを追加するのはPro機能です。すでに追加したフィールドはそのまま残り、編集もできます。';

  @override
  String get proBiometricBody => '指紋でのロック解除はPro機能です。マスターパスワードでならいつでもロック解除できます。';

  @override
  String get proBackgroundsBody => '追加の背景はPro機能です。標準の背景はいつでも使えます。';

  @override
  String bioGraceWarn(String days) {
    return '指紋でのロック解除は、あと$days使えますが、その後オフになります。マスターパスワードを覚えているか確認してください。忘れた場合は、設定の「マスターパスワードを変更」から指紋を使って新しいパスワードを設定できます。';
  }

  @override
  String get genNewPassword => '新しいパスワードを生成';

  @override
  String fieldRemoved(String label) {
    return '「$label」を削除しました';
  }

  @override
  String get undo => '元に戻す';

  @override
  String get proStatusActive => 'Proサブスクリプションは有効です';

  @override
  String proStatusTrial(String days) {
    return '無料体験：残り$days';
  }

  @override
  String get proStatusFree => '無料プラン';

  @override
  String get proTrialInfo => '体験期間が終わると自動的に無料プランに切り替わります。カードは不要で、何も削除されません。';

  @override
  String get proFeatEntries => '項目数無制限';

  @override
  String get proFeatEntriesDesc => '無料プラン：各カテゴリ3件まで';

  @override
  String get proFeatScan => 'カメラスキャン無制限';

  @override
  String get proFeatScanDesc => 'カード、IBAN、QR、メモなど · 無料プラン: 3回';

  @override
  String get proFeatFields => '追加フィールドとカスタムフィールド';

  @override
  String get proFeatFieldsDesc => '必要なフィールドを自由に追加できます';

  @override
  String get proFeatBio => '指紋でロック解除';

  @override
  String get proFeatBioDesc => 'ワンタッチで保管庫を開けます';

  @override
  String get proFeatBg => 'すべての背景';

  @override
  String get proFeatBgDesc => '5種類の背景すべて';

  @override
  String get proFeatHealth => '保管庫の健康状態';

  @override
  String get proFeatHealthDesc => '弱いパスワードや使い回しを確認し、その項目へすぐ移動できます';

  @override
  String get proFeatTotp => '2段階認証コード';

  @override
  String get proFeatTotpDesc => 'コードは保管庫の中でオフライン生成';

  @override
  String get proFeatHistory => 'パスワード履歴';

  @override
  String get proFeatHistoryDesc => '以前のパスワードも保存され、後から確認できます';

  @override
  String get proYearly => '年額';

  @override
  String get proMonthly => '月額';

  @override
  String get proPerYear => '/ 年';

  @override
  String get proPerMonth => '/ 月';

  @override
  String get proBestValue => 'いちばんお得';

  @override
  String get proSubscribe => '登録する';

  @override
  String get proRestore => '購入を復元';

  @override
  String get proManage => 'サブスクリプションを管理';

  @override
  String get proFinePrint =>
      'お支払いはGoogle Playを通じて行われます。解約するまで自動更新され、Google Playからいつでも解約できます。サブスクリプションが終了しても項目は削除されません。';

  @override
  String get proComingSoon => '購入はMÜHÜRがGoogle Playで公開されると利用できるようになります。';

  @override
  String get proSeePlans => 'Proを見る';

  @override
  String get proHealthBody =>
      'どの項目のパスワードが弱いか・使い回しかを確認できるのはPro機能です。件数はいつでも表示されます。';

  @override
  String get healthWeakHint => '短い、または推測されやすいパスワードです。パスワード生成で置き換えましょう。';

  @override
  String get healthReusedHint => '同じパスワードが複数の項目で使われています。1つが漏れると、ほかも危険にさらされます。';

  @override
  String get healthFairHint => '問題はありませんが、もっと長く複雑にできます。';

  @override
  String get healthAllGood => '弱いパスワードや使い回しはありません。保管庫は良好です。';

  @override
  String get proHistoryBody =>
      'パスワードの以前の値を表示するのはPro機能です。Proで変更したパスワードがここに保存されます。';

  @override
  String get historyEmpty => 'このパスワードはまだ変更されていません。変更すると、以前の値がここに表示されます。';

  @override
  String get historyNote =>
      '各パスワード欄の直近10件の値が、保管庫のほかのデータと同じく暗号化して保存されます。パスワード履歴はバックアップに含まれません。';

  @override
  String get historyClearQ => 'この欄の履歴を消去するには、削除をもう一度タップしてください。';

  @override
  String get totpHint => 'セットアップキーまたは otpauth:// リンク';

  @override
  String get totpInvalid => 'このキーは無効です。サイトで表示されたセットアップキーを貼り付けてください。';

  @override
  String get qrScan => 'QRコードをスキャン';

  @override
  String get qrScanHint => '2段階認証の設定時にサイトに表示されるQRコードにカメラを向けてください。';

  @override
  String get qrNot2fa => 'このQRコードは2FAの設定コードではありません。';

  @override
  String get qrMigration =>
      'これはGoogle Authenticatorの移行用コードです。代わりに各サイトの設定用QRコードをスキャンしてください。';

  @override
  String get totpEmpty => 'キーはまだありません。QRコードをスキャンして追加してください。';

  @override
  String get how9T => '2段階認証（2FA）';

  @override
  String get how9B =>
      '項目で「フィールドを追加」をタップし、「2FAシークレットキー」を選びます。2FAの設定時にサイトに表示されるQRコードをフィールド横のアイコンでスキャンするか、設定キーを貼り付けます。フィールドを空のまま保存しても項目の詳細に残り、そこからQRコードをスキャンできます。詳細には6桁のコードと残り時間が表示されるので、コピーしてサイトに入力します。コードはインターネットを使わずスマートフォンの時計から作られるため、時計がずれているとコードが合いません。Proが終了しても既存のコードは引き続き使えます。';

  @override
  String get how10T => 'パスワード履歴と保管庫の健康状態';

  @override
  String get how10B =>
      'Proでは、パスワードを変更すると古いパスワードが暗号化して保存され、項目の詳細にある履歴アイコンで直近10件を確認できます。ホーム画面の概要パネルにある盾のアイコンから保管庫の健康状態を開くと、弱いパスワードや使い回しのパスワードが一覧表示され、タップするとその項目に移動します。';

  @override
  String get how11T => 'Proと無料体験';

  @override
  String get how11B =>
      '最初の設定から14日間、すべてのPro機能を無料で使えます。カードは不要です。体験期間が終わると無料プランに切り替わり、各カテゴリの項目は3件まで、カメラでのスキャンは3回までになります。データは削除されず、既存の2FAコードは引き続き使え、指紋でのロック解除もさらに7日間使えます。Pro機能は角にある小さなPROタグで見分けられます。';

  @override
  String get showValue => '表示';

  @override
  String get hideValue => '非表示';

  @override
  String get favoriteAdd => 'お気に入りに追加';

  @override
  String get favoriteRemove => 'お気に入りから削除';

  @override
  String get proRedeem => 'ギフトコードを使う';

  @override
  String get proThanks => 'ありがとうございます！MÜHÜR Proが有効になりました。';

  @override
  String get proPending => '支払いは保留中です。完了すると自動でProが有効になります。';

  @override
  String get proBuyError => '購入を完了できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get proRestoreDone => 'MÜHÜR Proは有効です。';

  @override
  String get proRestoreNone => 'このGoogleアカウントに有効なProは見つかりませんでした。';

  @override
  String get proStoreUnavailable =>
      'Google Playに接続できませんでした。Playストアがインストールされ、ログインしていることを確認してください。';

  @override
  String proStatusGift(String days) {
    return 'ギフトPro: 残り$days';
  }

  @override
  String get proStatusGiftLife => 'ギフトPro: 無期限';

  @override
  String get scanCodesTitle => 'バックアップコードをスキャン';

  @override
  String get scanCodesHint =>
      'サイトから受け取ったバックアップコードの一覧にカメラを向けてください。読み取ったコードはここにたまります。すべてそろったら確定してください。';

  @override
  String scanCodesCount(int count) {
    return '読み取ったコード: $count';
  }

  @override
  String get scanCodesClear => 'リストをクリア';

  @override
  String get totpRemoveTitle => '2FAキーを削除しますか？';

  @override
  String get totpRemoveBody =>
      'サイトで2段階認証がまだ有効な場合、このキーがないとそのアカウントにログインできなくなるおそれがあります。先にサイトで無効にするか、バックアップコードが保存されていることを確認してください。';

  @override
  String get proBannerTrial => '体験終了後も続けて使う';

  @override
  String get proBannerFree => 'すべての機能を無制限に';

  @override
  String proBannerPrice(String yearly, String month) {
    return '年額$yearly・月額$month';
  }

  @override
  String get aboutPolicyLink => 'プライバシーポリシー（ウェブページ）';

  @override
  String get aboutTermsLink => '利用規約（ウェブページ）';

  @override
  String get scanNoteTitle => 'テキストをスキャン';

  @override
  String get scanNoteHint =>
      'カメラを文字の上で上から下へゆっくり動かしてください。読み取った行はここにたまります。終わったら確定してください。';

  @override
  String scanNoteCount(int count) {
    return '読み取った行: $count';
  }

  @override
  String whatsNewTitle(String version) {
    return '新機能 · $version';
  }

  @override
  String get rn101 =>
      '• スマートスキャン：カード番号、有効期限、CVV、電話番号、メール、ウェブアドレス、SWIFT、顧客番号をカメラで正しく読み取ります。\n• メモに長い文章をスキャンできます。項目名やタグもスキャンできます。\n• ギフトコードが Google Play で直接開きます。\n• 料金がわかりやすくなった新しい Pro 画面。\n• 「情報」に利用規約を追加しました。\n• バグ修正と改善。';

  @override
  String get rn102 => '• タブレットと折りたたみ端末に対応：大きな画面ではアプリがスマホ幅で中央に表示されます。';

  @override
  String get redeemSteps =>
      'Google Play が開きます。\n1. 右上のプロフィール写真をタップします。\n2. 「お支払いと定期購入」→「コードを利用」を選びます。\n3. コードを入力して確定し、MÜHÜR に戻ると Pro が自動で有効になります。';

  @override
  String get redeemOpenPlay => 'Google Play を開く';

  @override
  String get rn103 => '• ギフトコードの利用が簡単に：手順が表示され、コードは Google Play 内で直接利用できます。';

  @override
  String get afTitle => 'MÜHÜR で入力';

  @override
  String get afSearch => '項目を検索';

  @override
  String get afMatches => 'このアプリ / サイト用';

  @override
  String get afAll => 'すべての項目';

  @override
  String get afNoLogin => 'この項目にはユーザー名もパスワードもありません。';

  @override
  String get afNoVault => 'まず MÜHÜR を開いて金庫を作成してください。';

  @override
  String get afProTitle => '自動入力は Pro 機能です';

  @override
  String get afProBody => 'アプリやブラウザでログイン情報をワンタップで入力するのは MÜHÜR Pro の機能です。';

  @override
  String get afOpenApp => 'MÜHÜR を開く';

  @override
  String get afEmpty => '金庫にはまだ項目がありません。';

  @override
  String get afSettingTitle => '自動入力';

  @override
  String get afSettingHint =>
      'オンにすると、アプリやブラウザのログイン欄をタップしたときに「MÜHÜR」の候補が表示されます。タップして金庫を開き、項目を選ぶとユーザー名とパスワードが入力されます。\n\nChrome では次もオンにしてください：Chrome → 設定 → 自動入力サービス →「別のサービスを使用して自動入力」。';

  @override
  String get afSessionTitle => '自動入力セッション';

  @override
  String get afSessionHint =>
      '指紋・顔・マスターパスワードで解除した後、選んだ時間のあいだは確認なしでもう一度入力でき、その後は自動でロックされます。「オフ」では毎回確認します。時間が短いほど安全です。鍵はメモリ上にのみ保持され、時間が過ぎると消去されます。';

  @override
  String get afSessionOff => 'オフ';

  @override
  String afSessionMin(int minutes) {
    return '$minutes分';
  }

  @override
  String get proFeatAutofill => '自動入力';

  @override
  String get proFeatAutofillDesc => 'アプリとブラウザでワンタップログイン';

  @override
  String get afSaveTitle => 'MÜHÜR に保存';

  @override
  String afSaveUpdate(String title) {
    return 'このアカウントは保存済みです：$title。保存されたパスワードを新しいものに更新しますか？';
  }

  @override
  String get afSaveUpdateBtn => 'パスワードを更新';

  @override
  String get afSaveOrNew => 'または新しい項目として追加：';

  @override
  String afSaveSame(String title) {
    return 'この情報は保存済みです：$title。';
  }

  @override
  String get afSaveFailed => '保存できませんでした。もう一度お試しください。';

  @override
  String get afTotpCopied => '2FA コードをクリップボードにコピーしました';

  @override
  String get rn110 =>
      '• 自動入力（Pro）：アプリやブラウザでログイン情報をワンタップで入力。オンにするには：設定 → セキュリティ → 自動入力。\n• MÜHÜR にないアカウントにログインすると「MÜHÜR に保存しますか？」と表示され、パスワードが変わっていればワンタップで更新できます。\n• 項目に 2FA キーがあれば、入力時にコードがクリップボードにコピーされます。\n• ギフトコードの画面がシンプルになりました。';

  @override
  String get trustedTitle => '信頼できる人';

  @override
  String get trustedIntro =>
      'マスターパスワードを忘れても、身近な人（配偶者やお子さんなど）が保管庫を開く手助けをしてくれます。2台のスマホを並べて QR コードを読み取るだけで、インターネットは使わず、無料です。\n\nその人にも MÜHÜR の保管庫が必要です。その人だけではあなたの保管庫は開けません。あなたのスマホも必要です。心から信頼できる人だけを追加してください。\n\nこの設定はこのスマホでのみ有効です。機種変更やアプリの再インストール後は、もう一度追加してください。';

  @override
  String get trustedMine => '私を助けてくれる人';

  @override
  String get trustedNoneMine => 'まだ誰も追加していません。';

  @override
  String get trustedAdd => '信頼できる人を追加';

  @override
  String get trustedTheirs => '私が助けられる人';

  @override
  String get trustedNoneTheirs => '誰の復元用データも預かっていません。';

  @override
  String get trustedBecome => '信頼できる人になる';

  @override
  String get trustedHelp => '復元を手伝う';

  @override
  String get trustedRemove => '削除';

  @override
  String trustedRemoveMineBody(String name) {
    return '$name さんは今後、保管庫の復元を手伝えなくなります。相手のスマホにあるデータは使えなくなります。';
  }

  @override
  String trustedRemoveTheirsBody(String name) {
    return '$name さんのために預かっている復元用データが削除されます。$name さんがパスワードを忘れても、手伝えなくなります。';
  }

  @override
  String get trustedGuardianName => '信頼できる人の名前';

  @override
  String get trustedOwnerName => '相手の画面に表示されるあなたの名前';

  @override
  String get trustedStep1 =>
      '信頼できる人が自分のスマホで MÜHÜR → 設定 → セキュリティ → 信頼できる人 → 「信頼できる人になる」を開き、QR コードを見せます。下のボタンでそのコードを読み取ってください。';

  @override
  String get trustedScan => 'QR コードを読み取る';

  @override
  String get trustedStep2 =>
      '次に、信頼できる人が自分のスマホでこの QR コードを読み取ります。相手の画面に確認コードが表示されるので、下のボタンで読み取って完了してください。';

  @override
  String trustedAdded(String name) {
    return '$name さんを信頼できる人として追加しました。';
  }

  @override
  String get trustedUnknown =>
      'このコードは認識できませんでした。正しい画面の QR コードを読み取っているか確認して、もう一度お試しください。';

  @override
  String get trustedBecomeStep =>
      'あなたを信頼できる人として追加する相手に、この QR コードを見せてください。次に相手が QR コードを表示するので、下のボタンで読み取ってください。';

  @override
  String get trustedBecomeScanHint => '相手の画面の QR コードを読み取ってください';

  @override
  String trustedSaved(String name) {
    return '保存しました。$name さんがパスワードを忘れたときに手伝えます。';
  }

  @override
  String get trustedHelpStep1 =>
      '相手がロック画面で「パスワードを忘れた」をタップし、QR コードを表示します。そのコードを読み取ってください。';

  @override
  String trustedHelpConfirm(String name) {
    return '$name さんが保管庫を開こうとしています。今あなたのそばで、$name さん本人がこの依頼をしていますか？確信が持てない場合は続けないでください。';
  }

  @override
  String trustedHelpStep2(String name) {
    return '$name さんに自分のスマホでこの QR コードを読み取ってもらってください。このコードはそのスマホで、今回の依頼にのみ使えます。';
  }

  @override
  String get recoverTitle => '保管庫を復元';

  @override
  String get recoverPick => '誰に手伝ってもらいますか？';

  @override
  String recoverStep1(String name) {
    return '$name さんが自分のスマホで MÜHÜR → 設定 → セキュリティ → 信頼できる人 → 「復元を手伝う」を開き、この QR コードを読み取ります。次に、相手の画面の QR コードを下のボタンで読み取ってください。';
  }

  @override
  String get recoverScanHint => '信頼できる人の QR コードを読み取ってください';

  @override
  String get recoverFailed =>
      '復元できませんでした。このコードはこの保管庫のものではないか、期限が切れています。最初からやり直してください。';

  @override
  String get recoverNewPassword => '保管庫が開きました。新しいマスターパスワードを設定してください。';

  @override
  String get forgotPassword => 'パスワードを忘れた';

  @override
  String get recoverNone =>
      'MÜHÜR はあなたのマスターパスワードを知らず、リセットもできません。このスマホには信頼できる人が登録されていないため、パスワードなしでは保管庫を開けません。\n\n思い出したら、同じことが起きないよう 設定 → セキュリティ → 信頼できる人 で身近な人を追加してください。';

  @override
  String get recoverNoneBio =>
      'このスマホには信頼できる人が登録されていません。指紋でログインし、設定 → セキュリティ → マスターパスワードを変更 で新しいパスワードを設定してください。';

  @override
  String get rn120 =>
      '• 信頼できる人：マスターパスワードを忘れても、配偶者やお子さんなど身近な人が保管庫を開く手助けをしてくれます。2台のスマホを並べて QR コードで。インターネット不要、無料です。設定 → セキュリティ → 信頼できる人。\n• ロック画面に「パスワードを忘れた」を追加しました。';

  @override
  String get importTitle => '他のアプリからインポート';

  @override
  String get importDesc =>
      'Google パスワード マネージャー、Samsung Pass、Bitwarden、Proton Pass、1Password、KeePass など、またはメモのリストから。';

  @override
  String get importProBody =>
      '他のパスワード管理アプリや自分のリストから項目をまとめて MÜHÜR に移すのは Pro 機能です。';

  @override
  String get importIntro =>
      '他のアプリからエクスポートしたファイルを選ぶか、パスワードのリストをテキストとして貼り付けてください。ファイルとテキストはこのスマホの中だけで読み込まれ、インターネットは使いません。先に項目を確認でき、確定するまで何も追加されません。';

  @override
  String get importPick => 'ファイルを選択';

  @override
  String get importHowTitle => 'ファイルの用意のしかた';

  @override
  String get importHowGoogle =>
      'Google パスワード マネージャー：パスワード マネージャーを開く → 設定 → パスワードをエクスポート。';

  @override
  String get importHowOther =>
      'Bitwarden、Proton Pass、1Password、LastPass、Dashlane、NordPass、Keeper、Apple パスワード、Firefox、Edge：アプリの設定にある「エクスポート」で CSV を選びます。';

  @override
  String get importHowExcel =>
      '自分のリスト：Excel で「CSV」として保存します。1 行目に「サイト」「ユーザー名」「パスワード」などの列名があれば自動で認識されます。';

  @override
  String get importBadFile =>
      'このファイルは読み込めませんでした。CSV、テキスト、Samsung Pass（.spass）、または KeePass（.kdbx）のファイルを選んでください。';

  @override
  String get importEmpty => 'ファイルにインポートできる項目が見つかりませんでした。';

  @override
  String importDetected(String source) {
    return '認識した形式：$source';
  }

  @override
  String get importMapTitle => '列の割り当て';

  @override
  String get importMapHint => '列名を認識できませんでした。各列の内容を選んでください。下にファイルの値の例が表示されます。';

  @override
  String get importHasHeader => '1 行目は列名';

  @override
  String importColumnN(int n) {
    return '$n 列目';
  }

  @override
  String get importColIgnore => '使わない';

  @override
  String get importColTitle => 'タイトル';

  @override
  String get importColUrl => 'ウェブアドレス';

  @override
  String get importColUser => 'ユーザー名 / メール';

  @override
  String get importColPassword => 'パスワード';

  @override
  String get importColTotp => '2FA キー';

  @override
  String get importColNotes => 'メモ';

  @override
  String get importNext => '次へ';

  @override
  String get importNeedPassword =>
      '「パスワード」の列を選ぶか、「ユーザー名」の列と「タイトル」または「ウェブアドレス」の列を選んでください。';

  @override
  String get importReviewTitle => '項目の確認';

  @override
  String get importReviewHint =>
      '追加しない項目はチェックを外してください。カテゴリを変えるには右のアイコンをタップします。';

  @override
  String get importNew => '新規';

  @override
  String get importChanged => 'パスワードが異なる';

  @override
  String get importChangedHint =>
      '同じサイトとユーザー名で MÜHÜR に保存済みですが、パスワードが異なります。選択するとパスワードが更新され、古いものはパスワード履歴に残ります。';

  @override
  String get importSame => 'MÜHÜR に登録済み';

  @override
  String get importSameHint => 'これらの項目はすでに MÜHÜR にあるため、インポートされません。';

  @override
  String get importChangeCategory => 'カテゴリを変更';

  @override
  String importGo(int n) {
    return 'インポート（$n）';
  }

  @override
  String importWorking(int done, int total) {
    return 'インポート中… $done/$total';
  }

  @override
  String get importDoneTitle => 'インポート完了';

  @override
  String importDoneBody(int added, int updated, int skipped) {
    return '追加：$added · パスワード更新：$updated · スキップ：$skipped';
  }

  @override
  String get importDeleteFile =>
      '重要：選んだファイルにはパスワードが平文で入っています。スマホ（ダウンロード フォルダなど）と、パソコンにもある場合はそちらからも削除してください。';

  @override
  String get importUntitled => '無題の項目';

  @override
  String get trustedConfirmScan => '確認コードを読み取る';

  @override
  String get trustedConfirmHint => '相手のスマホの確認コードを読み取ってください';

  @override
  String trustedConfirmShow(String name) {
    return '最後のステップ：$name さんに自分のスマホでこの確認コードを読み取ってもらってください。読み取るまで追加は完了しません。';
  }

  @override
  String get trustedConfirmWrong =>
      'この確認コードは今回の追加のものではありません。相手のスマホに今表示されているコードを読み取ってください。';

  @override
  String get trustedHelpNone =>
      'まだ誰の復元用データも預かっていません。身近な人があなたを信頼できる人として追加するときに、この画面で「信頼できる人になる」をタップして手順を進めてください。';

  @override
  String get importPaste => 'テキストを貼り付け';

  @override
  String get importPasteTitle => 'テキストからインポート';

  @override
  String get importPasteHint =>
      'メモや WhatsApp などにあるパスワードのリストをここに貼り付けてください。項目の間に空行があるとより正確に認識されます。「ユーザー名:」「パスワード:」のようなラベルも理解されます。';

  @override
  String get importPasteExample =>
      'Gmail\nユーザー名: ali@gmail.com\nパスワード: ••••••\n\nInstagram - ali_123 - ••••••';

  @override
  String get importPasteFromClipboard => 'クリップボードから貼り付け';

  @override
  String get importNothingFound => 'テキストにパスワードやユーザー名を含む項目が見つかりませんでした。';

  @override
  String get importDeleteText =>
      '重要：貼り付けたテキストは、コピー元（メモ、WhatsApp など）にまだそのまま残っています。インポートが正しければ、そちらから削除することをおすすめします。クリップボードは消去しました。';

  @override
  String get importHowSamsung =>
      'Samsung Pass：Samsung Pass の設定にある「データをエクスポート」でパスワードを設定すると .spass ファイルができます。そのファイルをここで選び、同じパスワードを入力してください。';

  @override
  String get importHowText => 'メモや WhatsApp のリスト：テキストをコピーして「テキストを貼り付け」をタップします。';

  @override
  String get importSpassTitle => 'Samsung Pass ファイル';

  @override
  String get importSpassBody =>
      'このファイルは暗号化されています。Samsung Pass からエクスポートしたときに設定したパスワードを入力してください。';

  @override
  String get importSpassPassword => 'エクスポート用パスワード';

  @override
  String get importSpassOpen => '開く';

  @override
  String get importSpassWrong => 'パスワードが違うか、ファイルが壊れています。';

  @override
  String importSpassCardNote(String first, String last) {
    return 'Samsung Pass はカード番号全体をエクスポートしません。先頭 6 桁：$first、末尾 4 桁：$last。';
  }

  @override
  String get exportTitle => '他のアプリへエクスポート';

  @override
  String get exportDesc => '暗号化された KeePass（.kdbx）ファイルまたは CSV ファイルとして。';

  @override
  String get exportProBody =>
      '他のパスワード管理アプリで開けるファイルへの項目のエクスポートは Pro 機能です。暗号化された MÜHÜR バックアップと Excel へのエクスポートは引き続き無料です。';

  @override
  String get exportIntro => '項目をファイルにエクスポートして、他のパスワード管理アプリへ移せます。ごみ箱の項目は含まれません。';

  @override
  String get exportKdbx => 'KeePass（.kdbx）— 暗号化';

  @override
  String get exportKdbxDesc =>
      'おすすめ。KeePass、KeePassXC、KeePassDX、Strongbox で開けます。すべての項目とカテゴリが保たれ、ファイルは設定したパスワードで暗号化されます。';

  @override
  String get exportCsv => 'CSV — 暗号化なし';

  @override
  String get exportCsvDesc =>
      'Google パスワード マネージャー、Bitwarden、Proton Pass、1Password など多くのアプリで取り込めます。ファイルは暗号化されないため、用が済んだら削除してください。';

  @override
  String get exportFilePassword => 'ファイルのパスワード';

  @override
  String get exportFilePasswordAgain => 'ファイルのパスワード（確認）';

  @override
  String get exportFilePasswordHint =>
      'ファイルを開くにはこのパスワードが必要です。MÜHÜR は保存しないため、忘れるとファイルを開けません。';

  @override
  String get exportCsvWarn => 'このファイルは暗号化されません。開いた人は誰でもすべてのパスワードを見られます。';

  @override
  String get exportCsvAgree => '理解しました。このファイルの管理は自分の責任です。';

  @override
  String get exportWorking => 'ファイルを準備しています…';

  @override
  String get exportSaved => 'ファイルを保存しました。';

  @override
  String get exportFailed => 'ファイルを作成できませんでした。';

  @override
  String get exportEmpty => 'エクスポートする項目がありません。';

  @override
  String get importHowKeepass =>
      'KeePass / KeePassXC：.kdbx ファイルを選び、データベースのパスワードを入力します。キーファイルが必要なデータベースには対応していません。';

  @override
  String get importKdbxTitle => 'KeePass データベース';

  @override
  String get importKdbxBody =>
      'このファイルは暗号化されています。KeePass データベースのマスターパスワードを入力してください。強い設定で作られたファイルは開くまで最大 1 分ほどかかることがあります。';

  @override
  String get importKdbxPassword => 'データベースのパスワード';

  @override
  String get importKdbxWrong => 'パスワードが違うか、データベースにキーファイルが必要です。';

  @override
  String get importKdbxFailed => 'この KeePass ファイルを開けませんでした。';

  @override
  String get importKdb1 =>
      '古い KeePass 1（.kdb）形式には対応していません。KeePass で .kdbx として保存してから、もう一度お試しください。';

  @override
  String get importOpening => 'ファイルを開いています… 少し時間がかかることがあります。';

  @override
  String get rn130 =>
      '• インポート（Pro）：Google パスワード マネージャー、Samsung Pass、Bitwarden、Proton Pass、1Password、KeePass など、またはメモや WhatsApp のリストから項目をまとめて移せます。先に内容を確認できます。\n• エクスポート（Pro）：項目を暗号化された KeePass（.kdbx）ファイル、または他のアプリで読める CSV ファイルに保存できます。\n• どちらも 設定 → バックアップ にあります。';

  @override
  String get rn140 =>
      '• 自動入力がより快適に：ログイン欄をタップすると、使用中のアプリの上に小さなカードとして MÜHÜR が開くので、アプリを離れずに済みます。\n• 生体認証が自動で開き、一致する項目が1つだけの場合はユーザー名とパスワードをすぐに入力します。\n• 新しい設定「自動入力セッション」（設定 → セキュリティ）：解除後、30秒・1分・5分のあいだは確認なしでもう一度入力できます。初期設定はオフです。';
}
