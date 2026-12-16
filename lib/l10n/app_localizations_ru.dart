// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'MÜHÜR';

  @override
  String get catBanks => 'Банки';

  @override
  String get catWebsites => 'Сайты';

  @override
  String get catEmails => 'Почта';

  @override
  String get catSocial => 'Соцсети';

  @override
  String get catBusiness => 'Работа';

  @override
  String get catOther => 'Другое';

  @override
  String get setupTitle => 'Создайте мастер-пароль';

  @override
  String get setupInfo =>
      'Этот пароль нельзя восстановить. Если вы его забудете, данные больше никогда не откроются.';

  @override
  String get masterPassword => 'Мастер-пароль';

  @override
  String get confirmPassword => 'Подтвердите пароль';

  @override
  String get changeMasterPassword => 'Сменить мастер-пароль';

  @override
  String get currentPassword => 'Текущий пароль';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String get newPasswordSame => 'Новый пароль должен отличаться от текущего.';

  @override
  String get change => 'Сменить';

  @override
  String get masterPasswordChanged => 'Мастер-пароль изменён.';

  @override
  String get changePasswordFailed =>
      'Не удалось сменить пароль. Попробуйте ещё раз.';

  @override
  String get passwordTooShort => 'Используйте не менее 8 символов.';

  @override
  String get passwordNeedsMix =>
      'Используйте строчные и заглавные буквы и цифру.';

  @override
  String get reqLength => 'Не менее 8 символов';

  @override
  String get reqLower => 'Строчная буква';

  @override
  String get reqUpper => 'Заглавная буква';

  @override
  String get reqDigit => 'Цифра';

  @override
  String get reqSpecial => 'Спецсимвол (!@#...) – необязательно';

  @override
  String get reqOptional => 'необязательно';

  @override
  String get passwordsDontMatch => 'Пароли не совпадают.';

  @override
  String get createVault => 'Создать';

  @override
  String get unlock => 'Открыть';

  @override
  String get wrongPassword => 'Неверный мастер-пароль.';

  @override
  String lockedOut(int seconds) {
    return 'Слишком много попыток. Повторите через $seconds с.';
  }

  @override
  String get enableBiometricsQ => 'Включить разблокировку по биометрии?';

  @override
  String get enable => 'Включить';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get biometricReason => 'Разблокировать MÜHÜR';

  @override
  String get lockNow => 'Заблокировать';

  @override
  String get all => 'Все';

  @override
  String get noEntries => 'Записей пока нет';

  @override
  String get searchHint => 'Поиск: название, домен, тег';

  @override
  String get addEntry => 'Новая запись';

  @override
  String get editEntry => 'Изменить запись';

  @override
  String get title => 'Название';

  @override
  String get category => 'Категория';

  @override
  String get domain => 'Домен (напр. example.com)';

  @override
  String get tags => 'Тег';

  @override
  String get fields => 'Поля';

  @override
  String get addField => 'Новое поле';

  @override
  String get typeText => 'Текст';

  @override
  String get sensitive => 'Скрыть значение';

  @override
  String get save => 'Сохранить';

  @override
  String get delete => 'Удалить';

  @override
  String get moveToTrash => 'В корзину';

  @override
  String get trash => 'Корзина';

  @override
  String get trashKeepFor => 'Хранить в корзине';

  @override
  String get trashHint =>
      'Удалённые записи остаются в корзине в зашифрованном виде, и их можно восстановить. По истечении этого срока они удаляются навсегда при следующей разблокировке хранилища. Если сократить срок, из корзины удалятся и более старые записи. Очистку корзины нельзя отменить.';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String get openTrash => 'Корзина';

  @override
  String get trashEmpty => 'Корзина пуста.';

  @override
  String get restore => 'Восстановить';

  @override
  String get deleteForever => 'Стереть';

  @override
  String get deleteForeverConfirm =>
      'Удалить эту запись навсегда? Это нельзя отменить.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count дня',
      many: 'Осталось $count дней',
      few: 'Осталось $count дня',
      one: 'Остался $count день',
    );
    return '$_temp0';
  }

  @override
  String get emptyTrashNow => 'Очистить';

  @override
  String emptyTrashConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи',
      many: '$count записей',
      few: '$count записи',
      one: '$count запись',
    );
    return 'Удалить из корзины навсегда $_temp0? Это нельзя отменить.';
  }

  @override
  String get cancel => 'Отмена';

  @override
  String get deleteConfirm =>
      'Переместить запись в корзину? Её можно восстановить, пока корзина не очищена.';

  @override
  String get titleRequired => 'Укажите название.';

  @override
  String get fieldUsername => 'Имя пользователя';

  @override
  String get fieldPassword => 'Пароль';

  @override
  String get fieldIban => 'IBAN';

  @override
  String get fieldNote => 'Заметки';

  @override
  String get copy => 'Копировать';

  @override
  String get settings => 'Настройки';

  @override
  String get settingsSecurity => 'Защита';

  @override
  String get settingsBackup => 'Резерв';

  @override
  String get settingsGeneral => 'Общие';

  @override
  String get settingsAbout => 'Инфо';

  @override
  String get autoLock => 'Автоблокировка';

  @override
  String get immediately => 'Сразу';

  @override
  String get copyTimer => 'Таймер буфера';

  @override
  String get copyTimerHint =>
      'Скопированные данные удаляются из буфера обмена через это время, и до этого момента хранилище остаётся открытым.';

  @override
  String secondsShort(int seconds) {
    return '$seconds с';
  }

  @override
  String get biometricUnlock => 'Биометрия';

  @override
  String get generator => 'Генератор';

  @override
  String get generate => 'Создать';

  @override
  String get length => 'Длина';

  @override
  String get lowercase => 'Строчные (a-z)';

  @override
  String get uppercase => 'Заглавные (A-Z)';

  @override
  String get digits => 'Цифры (0-9)';

  @override
  String get symbols => 'Символы (!@#...)';

  @override
  String get avoidAmbiguous => 'Без похожих символов (O/0, l/1)';

  @override
  String get regenerate => 'Новый';

  @override
  String get usePassword => 'Вставить';

  @override
  String get strengthWeak => 'Слабый';

  @override
  String get strengthFair => 'Средний';

  @override
  String get strengthGood => 'Хороший';

  @override
  String get strengthStrong => 'Надёжный';

  @override
  String get scan => 'Скан';

  @override
  String get scanHint =>
      'Держите камеру неподвижно над текстом. В режиме IBAN он распознаётся автоматически.';

  @override
  String get scanning => 'Сканирование...';

  @override
  String get ibanCorrected =>
      'Возможно, исправлено после ошибки OCR. Проверьте внимательно.';

  @override
  String get cameraError =>
      'Камера недоступна. Проверьте разрешение на доступ к камере.';

  @override
  String get editBeforeUse => 'Проверьте и исправьте';

  @override
  String get useValue => 'Вставить';

  @override
  String get scanIsThis => 'Это он?';

  @override
  String get scanNo => 'Нет';

  @override
  String get scanYes => 'Да';

  @override
  String get brandName => 'MÜHÜR';

  @override
  String get brandSubtitle => 'Менеджер паролей';

  @override
  String get tagline =>
      'ЗАПЕЧАТАЙТЕ свои цифровые данные.\nНикаких серверов. Только вы и ваши данные.\nMÜHÜR: самый надёжный замок для вашей цифровой памяти.';

  @override
  String get login => 'ВОЙТИ';

  @override
  String get infoTitle => 'О MÜHÜR';

  @override
  String get infoBody =>
      'MÜHÜR хранит ваши пароли в зашифрованном виде только на этом устройстве. Нет ни аккаунта, ни сервера.\n\nМастер-пароль нельзя восстановить. Если вы его забудете, данные не откроются, поэтому храните зашифрованную резервную копию.';

  @override
  String get understandNoRecovery =>
      'Я понимаю, что забытый мастер-пароль нельзя восстановить.';

  @override
  String get close => 'Закрыть';

  @override
  String get language => 'Язык';

  @override
  String get languageSystem => 'Как в системе';

  @override
  String get sectionLanguage => 'ЯЗЫК';

  @override
  String get sectionExperience => 'УДОБСТВО';

  @override
  String get sectionAppearance => 'ОФОРМЛЕНИЕ';

  @override
  String get panelDarkness => 'Затемнение панелей';

  @override
  String get panelDarknessDesc =>
      'Делает панели и карточки более или менее прозрачными';

  @override
  String get backgroundTitle => 'Фон';

  @override
  String get backgroundDim => 'Затемнение';

  @override
  String get backgroundDimDesc =>
      'Делает фоновое изображение темнее или светлее';

  @override
  String get bgBronze => 'Бронза';

  @override
  String get bgEmber => 'Угли';

  @override
  String get bgSapphire => 'Сапфир';

  @override
  String get bgObsidian => 'Обсидиан';

  @override
  String get bgLumen => 'Люмен';

  @override
  String get smartGuide => 'Умные подсказки';

  @override
  String get smartGuideDesc =>
      'Показывает короткие подсказки при первом использовании функции';

  @override
  String get haptics => 'Вибрация';

  @override
  String get hapticsDesc =>
      'Короткая вибрация при разблокировке отпечатком и при копировании';

  @override
  String get reduceAnimations => 'Без анимаций';

  @override
  String get reduceAnimationsDesc =>
      'Отключает все анимации в приложении: покачивание и свечение значка помощи, меню помощи, переходы между экранами, диалоги и линию сканера. Полезно на медленных устройствах и для людей, чувствительных к движению.';

  @override
  String get resetTips => 'Сбросить подсказки';

  @override
  String get resetTipsDesc => 'Снова показать анимацию помощи и все подсказки';

  @override
  String get tipsResetDone => 'Подсказки будут показаны снова';

  @override
  String get tipLongPress =>
      'Совет: удерживайте запись, чтобы выделить её, а затем удалите сразу несколько.';

  @override
  String get statTotal => 'Всего';

  @override
  String get statReused => 'Повторы';

  @override
  String get planFree => 'БЕСПЛАТНО';

  @override
  String get screenshotAllow => 'Разрешить скриншоты';

  @override
  String get screenshotAllowHint =>
      'Защита экрана отключается на указанное ниже время, а затем снова включается автоматически.';

  @override
  String get backupSection => 'ЗАШИФРОВАННАЯ КОПИЯ';

  @override
  String get backupExport => 'Создать копию';

  @override
  String get backupExportDesc =>
      'Сохраняет все записи, включая корзину, в файл, защищённый паролем резервной копии. Храните файл в надёжном месте.';

  @override
  String get backupImport => 'Восстановить';

  @override
  String get backupImportDesc =>
      'Добавляет записи из файла резервной копии. Существующие записи никогда не перезаписываются и не удаляются.';

  @override
  String get backupPasswordTitle => 'Пароль копии';

  @override
  String get backupPasswordInfo =>
      'Этот пароль защищает файл резервной копии. Он может отличаться от мастер-пароля. Если вы его забудете, копию не удастся открыть.';

  @override
  String get backupEnterPassword => 'Введите пароль копии';

  @override
  String get backupContinue => 'Далее';

  @override
  String get backupSaved => 'Копия сохранена';

  @override
  String get backupFailed => 'Не удалось создать копию';

  @override
  String backupRestored(int added, int skipped) {
    return 'Добавлено: $added, уже было: $skipped';
  }

  @override
  String get backupWrongPassword => 'Неверный пароль копии';

  @override
  String get backupInvalidFile => 'Это не файл резервной копии MÜHÜR';

  @override
  String get backupReminderTitle => 'Напоминание о копии';

  @override
  String get backupReminderDesc =>
      'Напоминает на главном экране, если последняя копия старше этого срока. Установите 0, чтобы отключить.';

  @override
  String get backupReminderOff => 'Выкл.';

  @override
  String get backupReminderNever =>
      'Вы ещё не создавали резервную копию. Сделайте её сейчас, чтобы не потерять пароли.';

  @override
  String backupReminderAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Последняя копия была $days дня назад.',
      many: 'Последняя копия была $days дней назад.',
      few: 'Последняя копия была $days дня назад.',
      one: 'Последняя копия была $days день назад.',
    );
    return '$_temp0';
  }

  @override
  String get backupReminderNow => 'Создать';

  @override
  String get backupReminderLater => 'Позже';

  @override
  String get statusScreenOn =>
      'Защита экрана включена: скриншоты и запись экрана заблокированы';

  @override
  String get statusScreenOff =>
      'Защита экрана временно выключена: скриншоты разрешены';

  @override
  String get statusBackupNever =>
      'Копий пока нет. Создайте её в Настройки > Резерв';

  @override
  String statusBackupOk(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Последняя копия: $days дня назад',
      many: 'Последняя копия: $days дней назад',
      few: 'Последняя копия: $days дня назад',
      one: 'Последняя копия: $days день назад',
      zero: 'Копия сделана сегодня',
    );
    return '$_temp0';
  }

  @override
  String statusBackupOverdue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Копия просрочена: последняя $days дня назад',
      many: 'Копия просрочена: последняя $days дней назад',
      few: 'Копия просрочена: последняя $days дня назад',
      one: 'Копия просрочена: последняя $days день назад',
    );
    return '$_temp0';
  }

  @override
  String statusTrash(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи в корзине',
      many: '$count записей в корзине',
      few: '$count записи в корзине',
      one: '$count запись в корзине',
      zero: 'Корзина пуста',
    );
    return '$_temp0';
  }

  @override
  String get statusBiometricOn => 'Разблокировка по биометрии включена';

  @override
  String get statusBiometricOff =>
      'Разблокировка по биометрии выключена (нажмите, чтобы настроить)';

  @override
  String get helpStatusScreen =>
      'Значок щита: защита экрана (зелёный = вкл., бледный = выкл.)';

  @override
  String get helpStatusBackup =>
      'Значок копии: состояние копии (зелёный = свежая копия, бледный = пора сделать копию)';

  @override
  String get helpStatusTrash =>
      'Значок корзины: удалённые записи (число = записи в ожидании, нажмите, чтобы открыть)';

  @override
  String get helpStatusBiometric =>
      'Значок отпечатка: разблокировка по биометрии (зелёный = вкл., нажмите, чтобы изменить)';

  @override
  String get helpTitle => 'Помощь';

  @override
  String get helpMenuTitle => 'Как пользоваться?';

  @override
  String get helpAdd => 'Кнопка +: добавить запись';

  @override
  String get helpTap => 'Нажмите на карточку: подробности';

  @override
  String get helpLongPress => 'Удержание: выделить и удалить';

  @override
  String get helpSearch => 'Поиск: быстро найти';

  @override
  String get helpCategories => 'Категории: фильтр записей';

  @override
  String get helpLock => 'Значок замка: заблокировать хранилище';

  @override
  String get helpSettings =>
      'Настройки: резервная копия, автоблокировка и другое';

  @override
  String get helpStats => 'Нижняя панель: сводка хранилища';

  @override
  String deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переместить $count выбранной записи в корзину?',
      many: 'Переместить $count выбранных записей в корзину?',
      few: 'Переместить $count выбранные записи в корзину?',
      one: 'Переместить $count выбранную запись в корзину?',
    );
    return '$_temp0';
  }

  @override
  String get fcBankName => 'Название банка';

  @override
  String get fcInternetBankingPassword => 'Пароль интернет-банка';

  @override
  String get fcCardPin => 'ПИН-код карты';

  @override
  String get fcCardNumber => 'Номер карты';

  @override
  String get fcExpiryDate => 'Срок действия';

  @override
  String get fcCvv => 'CVV / CVC';

  @override
  String get fcCustomerServiceNo => 'Номер поддержки';

  @override
  String get fcCustomerNoTc => 'Номер клиента / ID';

  @override
  String get fcAccountType => 'Тип счёта';

  @override
  String get fcPhoneBankingPassword => 'Пароль телефонного банка';

  @override
  String get fcSwiftBic => 'SWIFT / BIC';

  @override
  String get fcCardStatementDate => 'Выписка / Платёж до';

  @override
  String get fcAccountTitle => 'Владелец счёта';

  @override
  String get fcEmailAddress => 'Адрес эл. почты';

  @override
  String get fcRecoveryEmail => 'Резервная почта';

  @override
  String get fcRecoveryPhone => 'Резервный телефон';

  @override
  String get fc2faBackupCodes => '2FA / Резервные коды';

  @override
  String get fcSecurityQA => 'Контрольный вопрос';

  @override
  String get fcPasswordChangeDate => 'Пароль изменён';

  @override
  String get fcPlatformTitle => 'Платформа / Название';

  @override
  String get fcUsernameProfileId => 'Логин / ID профиля';

  @override
  String get fcRegisteredEmail => 'Почта при регистрации';

  @override
  String get fcRegisteredPhone => 'Телефон при регистрации';

  @override
  String get fcProfileUrl => 'URL профиля';

  @override
  String get fcAccountTypeStatus => 'Тип / Статус аккаунта';

  @override
  String get fcLinkedMainAccount => 'Связанный аккаунт';

  @override
  String get fc2faSecretKey => 'Секретный ключ 2FA';

  @override
  String get fcServiceName => 'Организация';

  @override
  String get fcCompanyName => 'Название компании';

  @override
  String get fcCorporateUserId => 'Логин / Корпоративный ID';

  @override
  String get fcPanelUrl => 'URL панели';

  @override
  String get fcDepartmentPosition => 'Отдел / Должность';

  @override
  String get fcLicenseCode => 'Клиент / Лицензия';

  @override
  String get fcSupportContact => 'Контакт поддержки';

  @override
  String get fcSiteName => 'Название сайта';

  @override
  String get fcWebAddress => 'URL сайта';

  @override
  String get fcUsernameEmail => 'Логин / Почта';

  @override
  String get pickFieldTitle => 'Выберите поле';

  @override
  String get generatorSettings => 'Настройки генератора';

  @override
  String get saveAndExit => 'Сохранить и выйти';

  @override
  String get customField => 'Своё поле';

  @override
  String get customFieldName => 'Название поля';

  @override
  String get customFieldType => 'Тип поля';

  @override
  String get customTypeText => 'Текст';

  @override
  String get customTypeNote => 'Заметка';

  @override
  String get customTypePassword => 'Пароль';

  @override
  String get customTypeDate => 'Дата';

  @override
  String get customTypePhone => 'Телефон';

  @override
  String get orphanVaultTitle => 'Найдено старое хранилище';

  @override
  String get orphanVaultBody =>
      'На этом устройстве есть файл старого хранилища, но его ключи не читаются, поэтому открыть его нельзя. Если продолжить, эти старые данные будут удалены. Если у вас есть резервная копия, создайте новое хранилище и затем восстановите её.';

  @override
  String get orphanVaultReplace => 'Удалить и продолжить';

  @override
  String get forgotOldPassword => 'Я не помню текущий пароль';

  @override
  String get useCurrentPassword => 'Ввести текущий пароль';

  @override
  String get forgotPasswordBioHint =>
      'Подтвердите отпечатком пальца, чтобы задать новый мастер-пароль. Ваши записи останутся без изменений.';

  @override
  String get bioConfirmFailed =>
      'Биометрическое подтверждение не удалось или было отменено.';

  @override
  String get biometricChangedBody =>
      'Настройки отпечатка или лица изменились, поэтому вход по биометрии отключён для вашей безопасности.';

  @override
  String get limitReachedTitle => 'Достигнут лимит бесплатной версии';

  @override
  String limitReachedBody(int count) {
    return 'В бесплатной версии можно хранить до $count записей в каждой категории. Удалите запись или перейдите на Pro, чтобы снять ограничение.';
  }

  @override
  String get scanLimitTitle => 'Бесплатные сканирования закончились';

  @override
  String scanLimitBody(int count) {
    return 'Вы использовали все бесплатные сканирования ($count). Перейдите на Pro для безлимитного сканирования.';
  }

  @override
  String backupRestoreLimited(int added, int limited) {
    return 'Добавлено: $added, не восстановлено: $limited (лимит бесплатной версии). Файл резервной копии не изменился.';
  }

  @override
  String get aboutProtectionTitle => 'Как защищены ваши данные';

  @override
  String get aboutProtectionBody =>
      'Всё, что вы сохраняете, надёжно зашифровано на этом телефоне. Открыть это может только ваш мастер-пароль — он нигде не хранится, даже в самом MÜHÜR. Без него данные невозможно прочитать.';

  @override
  String get aboutOfflineTitle => 'Работает без интернета';

  @override
  String get aboutOfflineBody =>
      'MÜHÜR никогда не подключается к интернету. Нет ни аккаунта, ни сервера, ни облака. Ваши пароли остаются на этом телефоне, если только вы сами не экспортируете их — в виде зашифрованной копии или файла Excel.';

  @override
  String get aboutRights => 'Все права защищены.';

  @override
  String statusClipboard(int seconds) {
    return 'Буфер обмена очистится через $seconds с. Нажмите, чтобы очистить сейчас.';
  }

  @override
  String get helpStatusClipboard =>
      'Значок буфера: скопированное значение (число = секунды до очистки, нажмите, чтобы очистить сейчас)';

  @override
  String aboutVersionLine(String version) {
    return 'Версия $version';
  }

  @override
  String get aboutReleaseNotes => 'Что нового';

  @override
  String get aboutHowTitle => 'Как это работает';

  @override
  String get aboutStoryTitle => 'История MÜHÜR';

  @override
  String get aboutDeveloperTitle => 'Кто создаёт MÜHÜR';

  @override
  String get aboutPrivacySection => 'ПОЛИТИКА КОНФИДЕНЦИАЛЬНОСТИ';

  @override
  String get aboutPermissionsTitle => 'Разрешения и данные';

  @override
  String get aboutSupportSection => 'ПОДДЕРЖКА';

  @override
  String get aboutRate => 'Оценить в Google Play';

  @override
  String get aboutRateDesc =>
      'Поставьте оценку или оставьте отзыв на странице магазина';

  @override
  String get aboutInBrief => 'Кратко';

  @override
  String get aboutTechnical => 'Технические подробности';

  @override
  String get aboutProtectionTech =>
      '• Хранилище шифруется случайным 256-битным ключом. Этот ключ запечатывается алгоритмом AES-256-GCM с помощью ключа, полученного из мастер-пароля через Argon2id (32 МиБ памяти, 3 прохода). Параметры получения ключа привязаны к печати, поэтому любая подмена обнаруживается.\n• База данных зашифрована SQLCipher; её ключ получается из ключа хранилища через HKDF-SHA256.\n• Конфиденциальные поля дополнительно шифруются AES-256-GCM и привязываются к своей записи и полю.\n• После 5 неверных паролей приложение ждёт 30 секунд, каждый раз вдвое дольше, до 1 часа. Изменение часов телефона не сокращает ожидание.\n• Биометрическая разблокировка принимает только сильную биометрию (класс 3) и отключается при добавлении нового отпечатка или лица. На большинстве телефонов распознавание лица не достигает этого уровня, поэтому обычно можно использовать только отпечаток пальца.\n• Снимки и запись экрана блокируются, хранилище закрывается при выходе из приложения, а скопированные значения помечаются как конфиденциальные и удаляются автоматически.';

  @override
  String get aboutOfflineTech =>
      '• В опубликованной версии приложения нет разрешений на интернет и сеть; они удаляются, даже если их запрашивает какая-либо библиотека.\n• Облачное резервное копирование и перенос на другое устройство отключены, поэтому данные приложения не копируются с телефона.\n• Распознавание текста использует встроенную в приложение модель и работает на телефоне; кадры с камеры обрабатываются в памяти и никогда не сохраняются.\n• Данные покидают телефон, только если вы сами их экспортируете: в виде зашифрованного файла копии или незашифрованного файла Excel, за безопасность которого отвечаете вы.';

  @override
  String get aboutPermissionsBody =>
      'MÜHÜR не собирает персональные данные, не показывает рекламу, не использует аналитику и ничем ни с кем не делится. Приложение запрашивает только камеру (для сканирования текста) и биометрию (для разблокировки). Подписками управляет Google Play; приложение никогда не видит ваши платёжные данные. Удаление приложения удаляет все его данные. Перед этим можно экспортировать записи в Excel; за безопасность этого файла отвечаете вы.';

  @override
  String get aboutPermissionsTech =>
      '• Камера: используется только при открытом сканере; фото не сохраняются, звук не записывается.\n• Биометрия: отпечаток или лицо проверяет системное окно телефона; MÜHÜR никогда не получает эти данные.\n• Файлы: доступ только когда вы сами выбираете, куда сохранить или откуда открыть копию или файл Excel.\n• Нет аккаунта, сервера, идентификаторов отслеживания и рекламы.\n• Загрузку приложения и покупку подписки обрабатывает Google Play согласно политике конфиденциальности Google.';

  @override
  String get how1T => 'Хранилище и мастер-пароль';

  @override
  String get how1B =>
      'Всё хранится в зашифрованном хранилище на этом телефоне. Открыть его может только мастер-пароль. Восстановить его нельзя — выберите тот, что запомните, и сделайте резервную копию.';

  @override
  String get how2T => 'Записи и категории';

  @override
  String get how2B =>
      'Категории фиксированы: Банки, Сайты, Почта, Соцсети, Работа и Другое. Добавляя запись кнопкой +, вы выбираете её категорию, и она подставляет подходящие поля. Новые категории создать нельзя, но кнопкой «Новое поле» к записи можно добавить поля: выберите из списка или создайте «Своё поле» с любым названием.';

  @override
  String get how3T => 'Безопасное копирование';

  @override
  String get how3B =>
      'Нажмите на поле, чтобы скопировать его. Буфер обмена очищается сам через заданное время. Значок на главном экране показывает обратный отсчёт; нажмите на него, чтобы очистить сразу.';

  @override
  String get how4T => 'Сканирование камерой';

  @override
  String get how4B =>
      'Наведите камеру на карту или документ, чтобы считать IBAN или текст вместо ручного ввода. Проверьте результат перед сохранением.';

  @override
  String get how5T => 'Корзина';

  @override
  String get how5B =>
      'Удалённые записи хранятся в корзине в зашифрованном виде, и их можно восстановить до конца заданного срока.';

  @override
  String get how6T => 'Резервная копия и восстановление';

  @override
  String get how6B =>
      'Создайте зашифрованный файл копии с отдельным паролем и храните его в надёжном месте. Восстановление только добавляет записи; существующие никогда не перезаписываются.';

  @override
  String get how7T => 'Блокировка и биометрия';

  @override
  String get how7B =>
      'Хранилище блокируется, как только вы выходите из приложения. Включите биометрию, чтобы открывать его отпечатком пальца (или лицом на поддерживаемых телефонах).';

  @override
  String get storyBody =>
      'Любое большое изобретение начинается с попытки решить маленькую проблему в собственной жизни. История MÜHÜR именно такая: искреннее, но целеустремлённое путешествие, рождённое из памяти, теряющейся в хаосе цифрового мира, и из инстинкта беречь своё.\n\nВсё началось с досадной паузы из-за одного забытого пароля. MÜHÜR был задуман как личное убежище, которое работает только на моём собственном устройстве и не зависит от чужих облачных серверов. Со временем стало ясно, что вернуть себе цифровую приватность хочу не только я.\n\nСегодня MÜHÜR — для всех, кто хочет полностью контролировать свои данные, не доверяя их никакому серверу.\n\nЗапечатайте самый надёжный замок своей цифровой памяти.';

  @override
  String get devBody =>
      'MÜHÜR — независимый проект UEK DESIGNER, созданный и развиваемый в Турции. Спасибо, что пользуетесь MÜHÜR.';

  @override
  String get rn100 =>
      '• Первая версия.\n• Зашифрованное хранилище на телефоне, открываемое мастер-паролем (Argon2id + AES-256).\n• Готовые поля для банков, сайтов, почты, соцсетей и рабочих аккаунтов.\n• Генератор паролей с индикатором надёжности.\n• Сканирование IBAN и текста камерой.\n• Разблокировка отпечатком пальца (и лицом на поддерживаемых телефонах).\n• Зашифрованное резервное копирование и восстановление.\n• Экспорт в Excel (без шифрования, под вашу ответственность).\n• Корзина с автоматической очисткой.\n• Сводка хранилища с повторяющимися паролями.\n• Коды двухэтапной проверки с добавлением по QR-коду.\n• История паролей и проверка хранилища.\n• Бесплатный пробный период Pro на 14 дней без карты.\n• Автоблокировка, защита экрана и обратный отсчёт буфера обмена.\n• Полностью работает без интернета.\n• 18 языков.';

  @override
  String get excelExport => 'Экспорт в Excel';

  @override
  String get excelExportDesc =>
      'Незашифрованный файл .xlsx с вашими записями, например перед удалением приложения';

  @override
  String get excelExportWarnTitle => 'Экспорт без шифрования';

  @override
  String get excelExportWarn =>
      'Файл Excel НЕ зашифрован. Любой, кто получит этот файл, сможет прочитать все ваши пароли. Где его хранить, кому передавать и удалить ли его потом — полностью ваша ответственность. Записи из корзины не включаются.';

  @override
  String get excelExportAgree => 'Понимаю: за безопасность файла отвечаю я.';

  @override
  String get excelExportSaved =>
      'Файл Excel сохранён. Удалите его, когда он больше не нужен.';

  @override
  String get excelExportFailed => 'Не удалось создать файл Excel.';

  @override
  String get excelColDomain => 'Домен';

  @override
  String get excelColUpdated => 'Последнее изменение';

  @override
  String get how8T => 'Экспорт в Excel';

  @override
  String get how8B =>
      '«Экспорт в Excel» в настройках резервного копирования записывает все ваши записи (кроме корзины) в файл .xlsx, по листу на каждую категорию. Файл не зашифрован: вы подтверждаете действие мастер-паролем и принимаете, что за его безопасность отвечаете вы. Удалите его, когда он больше не нужен.';

  @override
  String get proFeatureTitle => 'Функция Pro';

  @override
  String get proFieldsBody =>
      'Добавление дополнительных полей в запись — функция Pro. Уже добавленные поля остаются, и их можно редактировать.';

  @override
  String get proBiometricBody =>
      'Разблокировка отпечатком — функция Pro. Вы всегда можете разблокировать хранилище мастер-паролем.';

  @override
  String get proBackgroundsBody =>
      'Дополнительные фоны — функция Pro. Стандартный фон доступен всегда.';

  @override
  String bioGraceWarn(String days) {
    return 'Разблокировка отпечатком останется включённой ещё $days, затем отключится. Убедитесь, что помните мастер-пароль. Если вы его забыли, задайте новый с помощью отпечатка в настройках, в разделе «Сменить мастер-пароль».';
  }

  @override
  String get genNewPassword => 'Создать новый пароль';

  @override
  String fieldRemoved(String label) {
    return 'Поле «$label» удалено';
  }

  @override
  String get undo => 'Отменить';

  @override
  String get proStatusActive => 'Ваша подписка Pro активна';

  @override
  String proStatusTrial(String days) {
    return 'Бесплатный период, осталось: $days';
  }

  @override
  String get proStatusFree => 'Бесплатная версия';

  @override
  String get proTrialInfo =>
      'Когда пробный период закончится, вы автоматически перейдёте на бесплатную версию. Карта не нужна, ничего не удаляется.';

  @override
  String get proFeatEntries => 'Неограниченное число записей';

  @override
  String get proFeatEntriesDesc => 'Бесплатно: 3 в каждой категории';

  @override
  String get proFeatScan => 'Неограниченное сканирование камерой';

  @override
  String get proFeatScanDesc =>
      'Карты, IBAN, QR, заметки и другое · бесплатно: 3 скана';

  @override
  String get proFeatFields => 'Дополнительные и свои поля';

  @override
  String get proFeatFieldsDesc => 'Добавляйте в запись любые нужные поля';

  @override
  String get proFeatBio => 'Разблокировка отпечатком';

  @override
  String get proFeatBioDesc => 'Открывайте хранилище одним касанием';

  @override
  String get proFeatBg => 'Все фоны';

  @override
  String get proFeatBgDesc => 'Все 5 фонов';

  @override
  String get proFeatHealth => 'Проверка хранилища';

  @override
  String get proFeatHealthDesc =>
      'Узнайте, какие пароли слабые или повторяются, и сразу откройте нужную запись';

  @override
  String get proFeatTotp => 'Коды двухэтапной проверки';

  @override
  String get proFeatTotpDesc => 'Коды создаются офлайн прямо в хранилище';

  @override
  String get proFeatHistory => 'История паролей';

  @override
  String get proFeatHistoryDesc =>
      'Старые пароли сохраняются, чтобы к ним можно было вернуться';

  @override
  String get proYearly => 'Ежегодно';

  @override
  String get proMonthly => 'Ежемесячно';

  @override
  String get proPerYear => '/ год';

  @override
  String get proPerMonth => '/ месяц';

  @override
  String get proBestValue => 'Выгоднее всего';

  @override
  String get proSubscribe => 'Оформить подписку';

  @override
  String get proRestore => 'Восстановить покупку';

  @override
  String get proManage => 'Управлять подпиской';

  @override
  String get proFinePrint =>
      'Оплата проходит через Google Play. Подписка продлевается автоматически, пока вы её не отмените; отменить можно в любой момент в Google Play. Если подписка закончится, ваши записи не удаляются.';

  @override
  String get proComingSoon =>
      'Покупки станут доступны, когда MÜHÜR появится в Google Play.';

  @override
  String get proSeePlans => 'Подробнее о Pro';

  @override
  String get proHealthBody =>
      'Просмотр записей со слабыми или повторяющимися паролями — функция Pro. Количество видно всегда.';

  @override
  String get healthWeakHint =>
      'Короткие или легко угадываемые. Замените их с помощью генератора паролей.';

  @override
  String get healthReusedHint =>
      'Один и тот же пароль используется в нескольких записях. Если он утечёт, под угрозой окажутся и остальные.';

  @override
  String get healthFairHint =>
      'Допустимые, но могли бы быть длиннее и разнообразнее.';

  @override
  String get healthAllGood =>
      'Нет слабых или повторяющихся паролей. Хранилище в порядке.';

  @override
  String get proHistoryBody =>
      'Просмотр прежних значений пароля — функция Pro. Пароли, которые вы меняете с Pro, сохраняются здесь.';

  @override
  String get historyEmpty =>
      'Этот пароль ещё не меняли. Когда вы его измените, старое значение появится здесь.';

  @override
  String get historyNote =>
      'Для каждого поля пароля хранятся последние 10 значений, зашифрованных как и всё хранилище. История не входит в резервные копии.';

  @override
  String get historyClearQ =>
      'Нажмите «Удалить» ещё раз, чтобы очистить историю этого поля.';

  @override
  String get totpHint => 'Ключ настройки или ссылка otpauth://';

  @override
  String get totpInvalid =>
      'Ключ недействителен. Вставьте ключ настройки, который дал сайт.';

  @override
  String get qrScan => 'Сканировать QR-код';

  @override
  String get qrScanHint =>
      'Наведите камеру на QR-код, который сайт показывает при настройке двухэтапной проверки.';

  @override
  String get qrNot2fa => 'Этот QR-код не является кодом настройки 2FA.';

  @override
  String get qrMigration =>
      'Это код переноса из Google Authenticator. Вместо него отсканируйте QR-код настройки каждого сайта.';

  @override
  String get totpEmpty =>
      'Ключа пока нет. Отсканируйте QR-код, чтобы добавить его.';

  @override
  String get how9T => 'Двухэтапная проверка (2FA)';

  @override
  String get how9B =>
      'В записи нажмите «Новое поле» и выберите «Секретный ключ 2FA». Отсканируйте значком рядом с полем QR-код, который сайт показывает при настройке 2FA, или вставьте ключ настройки. Если сохранить поле пустым, оно останется в карточке записи, и QR-код можно будет отсканировать оттуда. В карточке видны 6-значный код и оставшееся время; скопируйте код и введите его на сайте. Коды создаются без интернета по часам телефона, поэтому при неверном времени они не подойдут. Уже добавленные коды продолжают работать и после окончания Pro.';

  @override
  String get how10T => 'История паролей и проверка хранилища';

  @override
  String get how10B =>
      'В Pro при смене пароля старый сохраняется в зашифрованном виде; значок истории в карточке записи показывает последние 10. Значок щита на панели сводки главного экрана открывает проверку хранилища: там перечислены слабые и повторяющиеся пароли, а нажатие открывает запись.';

  @override
  String get how11T => 'Pro и пробный период';

  @override
  String get how11B =>
      'После первой настройки все функции Pro бесплатны в течение 14 дней, карта не нужна. Когда пробный период закончится, вы перейдёте на бесплатный план: до 3 записей в каждой категории и 3 сканирования камерой. Ничего не удаляется, уже добавленные коды 2FA продолжают работать, а разблокировка отпечатком остаётся включённой ещё 7 дней. Функции Pro можно узнать по маленькой метке PRO в углу.';

  @override
  String get showValue => 'Показать';

  @override
  String get hideValue => 'Скрыть';

  @override
  String get favoriteAdd => 'Добавить в избранное';

  @override
  String get favoriteRemove => 'Убрать из избранного';

  @override
  String get proRedeem => 'Активировать подарочный код';

  @override
  String get proThanks => 'Спасибо! MÜHÜR Pro активирован.';

  @override
  String get proPending =>
      'Платёж ожидает подтверждения. Pro включится сам, когда он завершится.';

  @override
  String get proBuyError =>
      'Не удалось завершить покупку. Повторите попытку позже.';

  @override
  String get proRestoreDone => 'MÜHÜR Pro активен.';

  @override
  String get proRestoreNone =>
      'В этом аккаунте Google не найдено активного Pro.';

  @override
  String get proStoreUnavailable =>
      'Не удалось связаться с Google Play. Убедитесь, что Play Маркет установлен и вы вошли в аккаунт.';

  @override
  String proStatusGift(String days) {
    return 'Подарочный Pro: осталось $days';
  }

  @override
  String get proStatusGiftLife => 'Подарочный Pro: бессрочно';

  @override
  String get scanCodesTitle => 'Сканировать резервные коды';

  @override
  String get scanCodesHint =>
      'Наведите камеру на список резервных кодов, который дал сайт. Считанные коды собираются здесь; подтвердите, когда появятся все.';

  @override
  String scanCodesCount(int count) {
    return 'Считано кодов: $count';
  }

  @override
  String get scanCodesClear => 'Очистить список';

  @override
  String get totpRemoveTitle => 'Удалить ключ 2FA?';

  @override
  String get totpRemoveBody =>
      'Если двухэтапная проверка на сайте ещё включена, без этого ключа вы можете не войти в этот аккаунт. Сначала отключите её на сайте или убедитесь, что резервные коды сохранены.';

  @override
  String get proBannerTrial => 'Продолжайте после пробного периода';

  @override
  String get proBannerFree => 'Все функции без ограничений';

  @override
  String proBannerPrice(String yearly, String month) {
    return '$yearly в год · $month в месяц';
  }

  @override
  String get aboutPolicyLink => 'Политика конфиденциальности (веб-страница)';

  @override
  String get aboutTermsLink => 'Условия использования (веб-страница)';

  @override
  String get scanNoteTitle => 'Сканировать текст';

  @override
  String get scanNoteHint =>
      'Медленно ведите камеру по тексту сверху вниз. Распознанные строки собираются здесь; подтвердите, когда закончите.';

  @override
  String scanNoteCount(int count) {
    return 'Распознано строк: $count';
  }

  @override
  String whatsNewTitle(String version) {
    return 'Что нового · $version';
  }

  @override
  String get rn101 =>
      '• Умное сканирование: номер карты, срок действия, CVV, телефон, e-mail, веб-адрес, SWIFT и номер клиента теперь правильно считываются камерой.\n• Сканируйте длинный текст в заметки; можно сканировать и названия записей, и метки.\n• Подарочные коды открываются прямо в Google Play.\n• Обновлённый экран Pro с понятными ценами.\n• В раздел «О приложении» добавлены условия использования.\n• Исправления ошибок и улучшения.';

  @override
  String get rn102 =>
      '• Поддержка планшетов и складных устройств: на больших экранах приложение показывается по центру, шириной с телефон.';

  @override
  String get redeemSteps =>
      'Откроется Google Play.\n1. Нажмите на фото профиля в правом верхнем углу.\n2. Выберите «Платежи и подписки» → «Активировать промокод».\n3. Введите код и подтвердите, затем вернитесь в MÜHÜR — Pro включится сам.';

  @override
  String get redeemOpenPlay => 'Открыть Google Play';

  @override
  String get rn103 =>
      '• Активировать подарочные коды стало проще: показываются шаги, а код активируется прямо в Google Play.';

  @override
  String get afTitle => 'Заполнить через MÜHÜR';

  @override
  String get afSearch => 'Поиск записей';

  @override
  String get afMatches => 'Для этого приложения / сайта';

  @override
  String get afAll => 'Все записи';

  @override
  String get afNoLogin => 'В этой записи нет логина и пароля.';

  @override
  String get afNoVault => 'Сначала откройте MÜHÜR и создайте хранилище.';

  @override
  String get afProTitle => 'Автозаполнение — функция Pro';

  @override
  String get afProBody =>
      'Заполнять данные для входа в приложениях и браузере одним касанием — функция MÜHÜR Pro.';

  @override
  String get afOpenApp => 'Открыть MÜHÜR';

  @override
  String get afEmpty => 'В хранилище пока нет записей.';

  @override
  String get afSettingTitle => 'Автозаполнение';

  @override
  String get afSettingHint =>
      'Если включено, при нажатии на поле входа в приложении или браузере появляется подсказка «MÜHÜR». Нажмите её, откройте хранилище и выберите запись — логин и пароль будут введены.\n\nВ Chrome также включите: Chrome → Настройки → Сервисы автозаполнения → «Автозаполнение с помощью другого сервиса».';

  @override
  String get afSessionTitle => 'Сессия автозаполнения';

  @override
  String get afSessionHint =>
      'После разблокировки отпечатком, лицом или мастер-паролем MÜHÜR может заполнять снова в течение выбранного времени без вопросов, а затем блокируется сам. «Выкл.» требует подтверждения каждый раз. Чем короче время, тем безопаснее: ключ хранится только в памяти и стирается по истечении времени.';

  @override
  String get afSessionOff => 'Выкл.';

  @override
  String afSessionMin(int minutes) {
    return '$minutes мин';
  }

  @override
  String get proFeatAutofill => 'Автозаполнение';

  @override
  String get proFeatAutofillDesc =>
      'Вход одним касанием в приложениях и браузере';

  @override
  String get afSaveTitle => 'Сохранить в MÜHÜR';

  @override
  String afSaveUpdate(String title) {
    return 'Этот аккаунт уже сохранён: $title. Заменить сохранённый пароль новым?';
  }

  @override
  String get afSaveUpdateBtn => 'Обновить пароль';

  @override
  String get afSaveOrNew => 'Или добавьте как новую запись:';

  @override
  String afSaveSame(String title) {
    return 'Эти данные уже сохранены: $title.';
  }

  @override
  String get afSaveFailed => 'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String get afTotpCopied => 'Код 2FA скопирован в буфер обмена';

  @override
  String get rn110 =>
      '• Автозаполнение (Pro): данные для входа в приложениях и браузере заполняются одним касанием. Включить: Настройки → Безопасность → Автозаполнение.\n• При входе в аккаунт, которого нет в MÜHÜR, появится вопрос «Сохранить в MÜHÜR?»; если пароль изменился, запись обновляется одним касанием.\n• Если у записи есть ключ 2FA, код копируется в буфер обмена при заполнении.\n• Упрощённое окно подарочных кодов.';

  @override
  String get trustedTitle => 'Доверенные лица';

  @override
  String get trustedIntro =>
      'Если вы забудете мастер-пароль, близкий человек (супруг или ребёнок) поможет открыть ваше хранилище. Положите телефоны рядом и отсканируйте QR-коды; интернет не используется, это бесплатно.\n\nУ этого человека должно быть своё хранилище MÜHÜR. Один он не сможет открыть ваше хранилище: нужен и ваш телефон. Добавляйте только тех, кому полностью доверяете.\n\nЭто действует только на этом телефоне. Если вы смените телефон или переустановите приложение, добавьте их заново.';

  @override
  String get trustedMine => 'Кто может мне помочь';

  @override
  String get trustedNoneMine => 'Вы ещё никого не добавили.';

  @override
  String get trustedAdd => 'Добавить доверенное лицо';

  @override
  String get trustedTheirs => 'Кому я могу помочь';

  @override
  String get trustedNoneTheirs =>
      'Вы не храните ничью часть для восстановления.';

  @override
  String get trustedBecome => 'Стать доверенным лицом';

  @override
  String get trustedHelp => 'Помочь восстановить';

  @override
  String get trustedRemove => 'Удалить';

  @override
  String trustedRemoveMineBody(String name) {
    return '$name больше не сможет помочь вам восстановить хранилище. Часть на другом телефоне станет бесполезной.';
  }

  @override
  String trustedRemoveTheirsBody(String name) {
    return 'Часть для восстановления, которую вы храните ($name), будет удалена. Если $name забудет пароль, вы больше не сможете помочь.';
  }

  @override
  String get trustedGuardianName => 'Имя доверенного лица';

  @override
  String get trustedOwnerName => 'Ваше имя на другом телефоне';

  @override
  String get trustedStep1 =>
      'Доверенное лицо открывает на своём телефоне MÜHÜR → Настройки → Защита → Доверенные лица → «Стать доверенным лицом» и показывает вам QR-код. Затем отсканируйте его кнопкой ниже.';

  @override
  String get trustedScan => 'Сканировать QR-код';

  @override
  String get trustedStep2 =>
      'Теперь доверенное лицо сканирует этот QR-код своим телефоном. Затем на его экране появится код подтверждения; отсканируйте его кнопкой ниже, чтобы завершить.';

  @override
  String trustedAdded(String name) {
    return 'Доверенное лицо добавлено: $name.';
  }

  @override
  String get trustedUnknown =>
      'Код не распознан. Убедитесь, что сканируете QR-код с нужного экрана, и попробуйте снова.';

  @override
  String get trustedBecomeStep =>
      'Покажите этот QR-код человеку, который добавляет вас как доверенное лицо. Затем он покажет вам QR-код; отсканируйте его кнопкой ниже.';

  @override
  String get trustedBecomeScanHint => 'Отсканируйте QR-код с другого экрана';

  @override
  String trustedSaved(String name) {
    return 'Сохранено. Если $name забудет пароль, теперь вы сможете помочь.';
  }

  @override
  String get trustedHelpStep1 =>
      'На экране блокировки человек нажимает «Забыли пароль?» и показывает QR-код. Отсканируйте этот код.';

  @override
  String trustedHelpConfirm(String name) {
    return '$name хочет открыть своё хранилище. Это действительно $name делает запрос сейчас, рядом с вами? Если не уверены, не продолжайте.';
  }

  @override
  String trustedHelpStep2(String name) {
    return 'Пусть $name отсканирует этот QR-код своим телефоном. Он работает только на том телефоне и только для этого запроса.';
  }

  @override
  String get recoverTitle => 'Восстановить хранилище';

  @override
  String get recoverPick => 'Кто поможет?';

  @override
  String recoverStep1(String name) {
    return '$name открывает на своём телефоне MÜHÜR → Настройки → Защита → Доверенные лица → «Помочь восстановить» и сканирует этот QR-код. Затем отсканируйте кнопкой ниже QR-код с другого экрана.';
  }

  @override
  String get recoverScanHint => 'Отсканируйте QR-код доверенного лица';

  @override
  String get recoverFailed =>
      'Не удалось восстановить. Код не относится к этому хранилищу или устарел. Начните заново.';

  @override
  String get recoverNewPassword =>
      'Хранилище открыто. Теперь задайте новый мастер-пароль.';

  @override
  String get forgotPassword => 'Забыли пароль?';

  @override
  String get recoverNone =>
      'MÜHÜR не знает ваш мастер-пароль и не может его сбросить. На этом телефоне нет доверенного лица, поэтому без пароля хранилище не открыть.\n\nЕсли вспомните пароль, добавьте близкого человека в разделе Настройки → Защита → Доверенные лица, чтобы это не повторилось.';

  @override
  String get recoverNoneBio =>
      'На этом телефоне нет доверенного лица. Войдите по отпечатку пальца и задайте новый пароль: Настройки → Защита → Сменить мастер-пароль.';

  @override
  String get rn120 =>
      '• Доверенные лица: если вы забудете мастер-пароль, близкий человек, например супруг или ребёнок, поможет открыть хранилище. Два телефона рядом, QR-коды; без интернета и бесплатно. Настройки → Защита → Доверенные лица.\n• На экране блокировки появилась кнопка «Забыли пароль?».';

  @override
  String get importTitle => 'Импорт из другого приложения';

  @override
  String get importDesc =>
      'Менеджер паролей Google, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass и другие — или список из ваших заметок.';

  @override
  String get importProBody =>
      'Перенос записей из другого менеджера паролей или собственного списка в MÜHÜR за один раз — функция Pro.';

  @override
  String get importIntro =>
      'Выберите файл, экспортированный из другого приложения, или вставьте список паролей текстом. Файлы и текст читаются только на этом телефоне; интернет не используется. Сначала вы проверите записи, и ничего не будет добавлено без вашего подтверждения.';

  @override
  String get importPick => 'Выбрать файл';

  @override
  String get importHowTitle => 'Как получить файл?';

  @override
  String get importHowGoogle =>
      'Менеджер паролей Google: откройте Менеджер паролей → Настройки → Экспортировать пароли.';

  @override
  String get importHowOther =>
      'Bitwarden, Proton Pass, 1Password, LastPass, Dashlane, NordPass, Keeper, Пароли Apple, Firefox, Edge: в настройках приложения выберите «Экспорт» и формат CSV.';

  @override
  String get importHowExcel =>
      'Собственный список: сохраните его в Excel как «CSV». Названия столбцов вроде Сайт, Логин и Пароль в первой строке распознаются автоматически.';

  @override
  String get importBadFile =>
      'Не удалось прочитать файл. Выберите файл CSV, текстовый файл, файл Samsung Pass (.spass) или KeePass (.kdbx).';

  @override
  String get importEmpty => 'В файле не найдено записей для импорта.';

  @override
  String importDetected(String source) {
    return 'Распознанный формат: $source';
  }

  @override
  String get importMapTitle => 'Сопоставление столбцов';

  @override
  String get importMapHint =>
      'Названия столбцов не распознаны. Укажите, что содержит каждый столбец; под ним показан пример значения из файла.';

  @override
  String get importHasHeader => 'В первой строке названия столбцов';

  @override
  String importColumnN(int n) {
    return 'Столбец $n';
  }

  @override
  String get importColIgnore => 'Не использовать';

  @override
  String get importColTitle => 'Название';

  @override
  String get importColUrl => 'Веб-адрес';

  @override
  String get importColUser => 'Логин / эл. почта';

  @override
  String get importColPassword => 'Пароль';

  @override
  String get importColTotp => 'Ключ 2FA';

  @override
  String get importColNotes => 'Заметка';

  @override
  String get importNext => 'Продолжить';

  @override
  String get importNeedPassword =>
      'Выберите столбец «Пароль» или столбец «Логин» вместе со столбцом «Название» или «Веб-адрес».';

  @override
  String get importReviewTitle => 'Проверка записей';

  @override
  String get importReviewHint =>
      'Снимите отметку с того, что не нужно добавлять. Чтобы сменить категорию записи, нажмите значок справа.';

  @override
  String get importNew => 'Новые';

  @override
  String get importChanged => 'Другой пароль';

  @override
  String get importChangedHint =>
      'Запись с тем же сайтом и логином уже есть в MÜHÜR, но пароль другой. Если отметить её, пароль обновится; старый останется в истории паролей.';

  @override
  String get importSame => 'Уже есть в MÜHÜR';

  @override
  String get importSameHint =>
      'Эти записи уже есть в MÜHÜR и не будут импортированы.';

  @override
  String get importChangeCategory => 'Сменить категорию';

  @override
  String importGo(int n) {
    return 'Импортировать ($n)';
  }

  @override
  String importWorking(int done, int total) {
    return 'Импорт… $done/$total';
  }

  @override
  String get importDoneTitle => 'Импорт завершён';

  @override
  String importDoneBody(int added, int updated, int skipped) {
    return 'Добавлено: $added · Пароль обновлён: $updated · Пропущено: $skipped';
  }

  @override
  String get importDeleteFile =>
      'Важно: выбранный файл содержит ваши пароли открытым текстом. Удалите его с телефона (например, из папки «Загрузки») и с компьютера, если он есть и там.';

  @override
  String get importUntitled => 'Запись без названия';

  @override
  String get trustedConfirmScan => 'Сканировать код подтверждения';

  @override
  String get trustedConfirmHint =>
      'Отсканируйте код подтверждения на другом телефоне';

  @override
  String trustedConfirmShow(String name) {
    return 'Последний шаг: пусть $name отсканирует этот код подтверждения своим телефоном. Без этого добавление не завершится.';
  }

  @override
  String get trustedConfirmWrong =>
      'Этот код подтверждения не относится к этому добавлению. Отсканируйте код, который сейчас показан на другом телефоне.';

  @override
  String get trustedHelpNone =>
      'Вы пока не храните ничью часть для восстановления. Когда близкий человек добавит вас как доверенное лицо, нажмите на этом экране «Стать доверенным лицом» и выполните шаги.';

  @override
  String get importPaste => 'Вставить текст';

  @override
  String get importPasteTitle => 'Импорт из текста';

  @override
  String get importPasteHint =>
      'Вставьте сюда список паролей из Заметок, WhatsApp или другого места. Записи распознаются лучше, если между ними пустая строка; подписи вроде «Логин:» и «Пароль:» тоже понимаются.';

  @override
  String get importPasteExample =>
      'Gmail\nЛогин: ali@gmail.com\nПароль: ••••••\n\nInstagram - ali_123 - ••••••';

  @override
  String get importPasteFromClipboard => 'Вставить из буфера обмена';

  @override
  String get importNothingFound =>
      'В тексте не найдено записей с паролем или логином.';

  @override
  String get importDeleteText =>
      'Важно: вставленный текст по-прежнему открыт там, откуда вы его скопировали (Заметки, WhatsApp и т. д.). Если импорт прошёл правильно, советуем удалить его там. Буфер обмена очищен.';

  @override
  String get importHowSamsung =>
      'Samsung Pass: в настройках Samsung Pass выберите «Экспорт данных» и задайте пароль; будет создан файл .spass. Выберите этот файл здесь и введите тот же пароль.';

  @override
  String get importHowText =>
      'Список в Заметках или WhatsApp: скопируйте текст и нажмите «Вставить текст».';

  @override
  String get importSpassTitle => 'Файл Samsung Pass';

  @override
  String get importSpassBody =>
      'Файл зашифрован. Введите пароль, заданный при экспорте из Samsung Pass.';

  @override
  String get importSpassPassword => 'Пароль экспорта';

  @override
  String get importSpassOpen => 'Открыть';

  @override
  String get importSpassWrong => 'Неверный пароль или файл повреждён.';

  @override
  String importSpassCardNote(String first, String last) {
    return 'Samsung Pass не экспортирует полный номер карты. Первые 6 цифр: $first, последние 4 цифры: $last.';
  }

  @override
  String get exportTitle => 'Экспорт в другое приложение';

  @override
  String get exportDesc =>
      'В зашифрованный файл KeePass (.kdbx) или в файл CSV.';

  @override
  String get exportProBody =>
      'Экспорт записей в файл, который сможет открыть другой менеджер паролей, — функция Pro. Зашифрованная копия MÜHÜR и экспорт в Excel остаются бесплатными.';

  @override
  String get exportIntro =>
      'Экспортируйте записи в файл, чтобы перенести их в другой менеджер паролей. Записи из корзины не включаются.';

  @override
  String get exportKdbx => 'KeePass (.kdbx) — зашифрован';

  @override
  String get exportKdbxDesc =>
      'Рекомендуется. Открывается в KeePass, KeePassXC, KeePassDX и Strongbox. Сохраняются все поля и категории, а файл шифруется паролем, который вы зададите.';

  @override
  String get exportCsv => 'CSV — без шифрования';

  @override
  String get exportCsvDesc =>
      'Его могут импортировать большинство приложений: менеджер паролей Google, Bitwarden, Proton Pass, 1Password и др. Файл не зашифрован; удалите его, когда закончите.';

  @override
  String get exportFilePassword => 'Пароль файла';

  @override
  String get exportFilePasswordAgain => 'Пароль файла (ещё раз)';

  @override
  String get exportFilePasswordHint =>
      'Этот пароль нужен, чтобы открыть файл. MÜHÜR его не хранит; если вы его забудете, файл не откроется.';

  @override
  String get exportCsvWarn =>
      'Этот файл не будет зашифрован. Любой, кто его откроет, увидит все ваши пароли.';

  @override
  String get exportCsvAgree => 'Понимаю; за сохранность этого файла отвечаю я.';

  @override
  String get exportWorking => 'Подготовка файла…';

  @override
  String get exportSaved => 'Файл сохранён.';

  @override
  String get exportFailed => 'Не удалось создать файл.';

  @override
  String get exportEmpty => 'Нет записей для экспорта.';

  @override
  String get importHowKeepass =>
      'KeePass / KeePassXC: выберите файл .kdbx и введите пароль базы. Базы, которым нужен файл-ключ, не поддерживаются.';

  @override
  String get importKdbxTitle => 'База KeePass';

  @override
  String get importKdbxBody =>
      'Файл зашифрован. Введите мастер-пароль базы KeePass. Файлы с надёжными настройками могут открываться до минуты.';

  @override
  String get importKdbxPassword => 'Пароль базы';

  @override
  String get importKdbxWrong => 'Неверный пароль, или базе нужен файл-ключ.';

  @override
  String get importKdbxFailed => 'Не удалось открыть этот файл KeePass.';

  @override
  String get importKdb1 =>
      'Старый формат KeePass 1 (.kdb) не поддерживается. Сохраните файл в KeePass как .kdbx и попробуйте снова.';

  @override
  String get importOpening => 'Открытие файла… Это может занять время.';

  @override
  String get rn130 =>
      '• Импорт (Pro): перенесите записи за один раз из менеджера паролей Google, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass и других или из списка в Заметках или WhatsApp. Сначала вы проверите записи.\n• Экспорт (Pro): сохраните записи в зашифрованный файл KeePass (.kdbx) или в CSV, который читают другие приложения.\n• Обе функции находятся в разделе Настройки → Резерв.';

  @override
  String get rn140 =>
      '• Автозаполнение стало удобнее: при касании поля входа MÜHÜR открывается небольшой карточкой поверх текущего приложения, и выходить из него не нужно.\n• Биометрическая разблокировка открывается сама, а при одном точном совпадении логин и пароль подставляются сразу.\n• Новая настройка «Сессия автозаполнения» (Настройки → Безопасность): после разблокировки MÜHÜR может заполнять снова 30 с, 1 мин или 5 мин без вопросов. По умолчанию: выкл.';
}
