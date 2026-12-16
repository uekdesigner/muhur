// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'MÜHÜR';

  @override
  String get catBanks => 'Bancos';

  @override
  String get catWebsites => 'Sitios web';

  @override
  String get catEmails => 'Correos';

  @override
  String get catSocial => 'Redes sociales';

  @override
  String get catBusiness => 'Trabajo';

  @override
  String get catOther => 'Otros';

  @override
  String get setupTitle => 'Crear contraseña maestra';

  @override
  String get setupInfo =>
      'Esta contraseña no se puede recuperar. Si la olvidas, tus datos nunca podrán abrirse.';

  @override
  String get masterPassword => 'Contraseña maestra';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get changeMasterPassword => 'Cambiar contraseña maestra';

  @override
  String get currentPassword => 'Contraseña actual';

  @override
  String get newPassword => 'Nueva contraseña';

  @override
  String get newPasswordSame =>
      'La nueva contraseña debe ser distinta de la actual.';

  @override
  String get change => 'Cambiar';

  @override
  String get masterPasswordChanged => 'Contraseña maestra cambiada.';

  @override
  String get changePasswordFailed =>
      'No se pudo cambiar la contraseña. Inténtalo de nuevo.';

  @override
  String get passwordTooShort => 'Usa al menos 8 caracteres.';

  @override
  String get passwordNeedsMix => 'Usa minúsculas, mayúsculas y un número.';

  @override
  String get reqLength => 'Al menos 8 caracteres';

  @override
  String get reqLower => 'Una minúscula';

  @override
  String get reqUpper => 'Una mayúscula';

  @override
  String get reqDigit => 'Un número';

  @override
  String get reqSpecial => 'Un carácter especial (!@#...) – opcional';

  @override
  String get reqOptional => 'opcional';

  @override
  String get passwordsDontMatch => 'Las contraseñas no coinciden.';

  @override
  String get createVault => 'Crear';

  @override
  String get unlock => 'Abrir';

  @override
  String get wrongPassword => 'Contraseña maestra incorrecta.';

  @override
  String lockedOut(int seconds) {
    return 'Demasiados intentos. Vuelve a intentarlo en $seconds segundos.';
  }

  @override
  String get enableBiometricsQ => '¿Activar el desbloqueo biométrico?';

  @override
  String get enable => 'Activar';

  @override
  String get notNow => 'Ahora no';

  @override
  String get biometricReason => 'Desbloquear MÜHÜR';

  @override
  String get lockNow => 'Bloquear';

  @override
  String get all => 'Todo';

  @override
  String get noEntries => 'Aún no hay entradas';

  @override
  String get searchHint => 'Buscar título, dominio, etiqueta';

  @override
  String get addEntry => 'Nueva entrada';

  @override
  String get editEntry => 'Editar entrada';

  @override
  String get title => 'Título';

  @override
  String get category => 'Categoría';

  @override
  String get domain => 'Dominio (p. ej. example.com)';

  @override
  String get tags => 'Etiqueta';

  @override
  String get fields => 'Campos';

  @override
  String get addField => 'Nuevo campo';

  @override
  String get typeText => 'Texto';

  @override
  String get sensitive => 'Ocultar valor';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get moveToTrash => 'A la papelera';

  @override
  String get trash => 'Papelera';

  @override
  String get trashKeepFor => 'Guardar en la papelera';

  @override
  String get trashHint =>
      'Las entradas eliminadas permanecen cifradas en la papelera y se pueden restaurar. Se borran definitivamente tras este número de días, la próxima vez que se desbloquee la bóveda. Acortar el plazo también elimina de la papelera los elementos más antiguos. Vaciar la papelera no se puede deshacer.';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get openTrash => 'Papelera';

  @override
  String get trashEmpty => 'La papelera está vacía.';

  @override
  String get restore => 'Restaurar';

  @override
  String get deleteForever => 'Borrar';

  @override
  String get deleteForeverConfirm =>
      '¿Borrar definitivamente esta entrada? No se puede deshacer.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count días',
      one: 'Queda 1 día',
    );
    return '$_temp0';
  }

  @override
  String get emptyTrashNow => 'Vaciar';

  @override
  String emptyTrashConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas',
      one: '1 entrada',
    );
    return '¿Borrar definitivamente $_temp0 de la papelera? No se puede deshacer.';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get deleteConfirm =>
      '¿Mover esta entrada a la papelera? Podrás restaurarla hasta que se vacíe la papelera.';

  @override
  String get titleRequired => 'El título es obligatorio.';

  @override
  String get fieldUsername => 'Usuario';

  @override
  String get fieldPassword => 'Contraseña';

  @override
  String get fieldIban => 'IBAN';

  @override
  String get fieldNote => 'Notas';

  @override
  String get copy => 'Copiar';

  @override
  String get settings => 'Ajustes';

  @override
  String get settingsSecurity => 'Seguridad';

  @override
  String get settingsBackup => 'Copia';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get autoLock => 'Bloqueo automático';

  @override
  String get immediately => 'Al instante';

  @override
  String get copyTimer => 'Tiempo de copia';

  @override
  String get copyTimerHint =>
      'Los datos copiados se borran del portapapeles tras este tiempo, y la bóveda sigue desbloqueada hasta entonces.';

  @override
  String secondsShort(int seconds) {
    return '$seconds s';
  }

  @override
  String get biometricUnlock => 'Biometría';

  @override
  String get generator => 'Generador';

  @override
  String get generate => 'Generar';

  @override
  String get length => 'Longitud';

  @override
  String get lowercase => 'Minúsculas (a-z)';

  @override
  String get uppercase => 'Mayúsculas (A-Z)';

  @override
  String get digits => 'Números (0-9)';

  @override
  String get symbols => 'Símbolos (!@#...)';

  @override
  String get avoidAmbiguous => 'Sin caracteres parecidos (O/0, l/1)';

  @override
  String get regenerate => 'Nueva';

  @override
  String get usePassword => 'Usar';

  @override
  String get strengthWeak => 'Débil';

  @override
  String get strengthFair => 'Aceptable';

  @override
  String get strengthGood => 'Buena';

  @override
  String get strengthStrong => 'Fuerte';

  @override
  String get scan => 'Escanear';

  @override
  String get scanHint =>
      'Mantén la cámara quieta sobre el texto. En modo IBAN se detecta automáticamente.';

  @override
  String get scanning => 'Escaneando...';

  @override
  String get ibanCorrected =>
      'Posiblemente corregido tras un error de OCR. Revísalo con atención.';

  @override
  String get cameraError =>
      'La cámara no está disponible. Revisa el permiso de cámara.';

  @override
  String get editBeforeUse => 'Revisar y editar';

  @override
  String get useValue => 'Usar';

  @override
  String get scanIsThis => '¿Es este?';

  @override
  String get scanNo => 'No';

  @override
  String get scanYes => 'Sí';

  @override
  String get brandName => 'MÜHÜR';

  @override
  String get brandSubtitle => 'Gestor de contraseñas';

  @override
  String get tagline =>
      'SELLA tus datos digitales.\nSin servidores. Solo tú y tus datos.\nMÜHÜR: el candado más seguro para tu memoria digital.';

  @override
  String get login => 'ENTRAR';

  @override
  String get infoTitle => 'Acerca de MÜHÜR';

  @override
  String get infoBody =>
      'MÜHÜR guarda tus contraseñas cifradas solo en este dispositivo. No hay cuenta ni servidor.\n\nTu contraseña maestra no se puede recuperar. Si la olvidas, tus datos no podrán abrirse, así que guarda una copia de seguridad cifrada.';

  @override
  String get understandNoRecovery =>
      'Entiendo que una contraseña maestra olvidada no se puede recuperar.';

  @override
  String get close => 'Cerrar';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Idioma del sistema';

  @override
  String get sectionLanguage => 'IDIOMA';

  @override
  String get sectionExperience => 'EXPERIENCIA';

  @override
  String get sectionAppearance => 'APARIENCIA';

  @override
  String get panelDarkness => 'Opacidad de paneles';

  @override
  String get panelDarknessDesc =>
      'Hace que paneles y tarjetas sean más o menos transparentes';

  @override
  String get backgroundTitle => 'Fondo';

  @override
  String get backgroundDim => 'Oscurecer';

  @override
  String get backgroundDimDesc =>
      'Hace la imagen de fondo más oscura o más clara';

  @override
  String get bgBronze => 'Bronce';

  @override
  String get bgEmber => 'Brasa';

  @override
  String get bgSapphire => 'Zafiro';

  @override
  String get bgObsidian => 'Obsidiana';

  @override
  String get bgLumen => 'Lumen';

  @override
  String get smartGuide => 'Consejos';

  @override
  String get smartGuideDesc =>
      'Muestra consejos breves la primera vez que usas una función';

  @override
  String get haptics => 'Vibración';

  @override
  String get hapticsDesc =>
      'Vibración breve al desbloquear con huella y al copiar';

  @override
  String get reduceAnimations => 'Sin animaciones';

  @override
  String get reduceAnimationsDesc =>
      'Desactiva todas las animaciones de la app: el movimiento y brillo del icono de ayuda, el menú de ayuda, las transiciones de página, los diálogos y la línea del escáner. Útil en dispositivos lentos y para personas sensibles al movimiento.';

  @override
  String get resetTips => 'Restablecer consejos';

  @override
  String get resetTipsDesc =>
      'Volver a mostrar la animación de ayuda y todos los consejos';

  @override
  String get tipsResetDone => 'Los consejos se volverán a mostrar';

  @override
  String get tipLongPress =>
      'Consejo: mantén pulsada una entrada para seleccionarla y luego elimina varias a la vez.';

  @override
  String get statTotal => 'Total';

  @override
  String get statReused => 'Repetidas';

  @override
  String get planFree => 'GRATIS';

  @override
  String get screenshotAllow => 'Permitir capturas';

  @override
  String get screenshotAllowHint =>
      'La protección de pantalla se desactiva durante el tiempo indicado abajo y luego se vuelve a activar sola.';

  @override
  String get backupSection => 'COPIA CIFRADA';

  @override
  String get backupExport => 'Crear copia';

  @override
  String get backupExportDesc =>
      'Guarda todas las entradas, incluida la papelera, en un archivo protegido con una contraseña de copia. Guarda el archivo en un lugar seguro.';

  @override
  String get backupImport => 'Restaurar';

  @override
  String get backupImportDesc =>
      'Añade las entradas de un archivo de copia. Las entradas existentes nunca se sobrescriben ni se eliminan.';

  @override
  String get backupPasswordTitle => 'Contraseña de la copia';

  @override
  String get backupPasswordInfo =>
      'Esta contraseña protege el archivo de copia. Puede ser distinta de tu contraseña maestra. Si la olvidas, la copia no podrá abrirse.';

  @override
  String get backupEnterPassword => 'Introduce la contraseña de la copia';

  @override
  String get backupContinue => 'Siguiente';

  @override
  String get backupSaved => 'Copia guardada';

  @override
  String get backupFailed => 'No se pudo crear la copia';

  @override
  String backupRestored(int added, int skipped) {
    return '$added añadidas, $skipped ya existían';
  }

  @override
  String get backupWrongPassword => 'Contraseña de la copia incorrecta';

  @override
  String get backupInvalidFile =>
      'Este no es un archivo de copia de MÜHÜR válido';

  @override
  String get backupReminderTitle => 'Recordatorio de copia';

  @override
  String get backupReminderDesc =>
      'Te avisa en la pantalla de inicio cuando tu última copia es más antigua que esto. Pon 0 para desactivarlo.';

  @override
  String get backupReminderOff => 'Apagado';

  @override
  String get backupReminderNever =>
      'Aún no has hecho ninguna copia. Hazla ahora para no perder tus contraseñas.';

  @override
  String backupReminderAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tu última copia fue hace $days días.',
      one: 'Tu última copia fue hace 1 día.',
    );
    return '$_temp0';
  }

  @override
  String get backupReminderNow => 'Hacer copia';

  @override
  String get backupReminderLater => 'Más tarde';

  @override
  String get statusScreenOn =>
      'Protección de pantalla activada: capturas y grabación de pantalla bloqueadas';

  @override
  String get statusScreenOff =>
      'Protección de pantalla desactivada por ahora: se permiten capturas';

  @override
  String get statusBackupNever =>
      'Aún no hay copia. Crea una en Ajustes > Copia';

  @override
  String statusBackupOk(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Última copia: hace $days días',
      one: 'Última copia: ayer',
      zero: 'Copia hecha hoy',
    );
    return '$_temp0';
  }

  @override
  String statusBackupOverdue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Copia atrasada: la última fue hace $days días',
      one: 'Copia atrasada: la última fue hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String statusTrash(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos en la papelera',
      one: '1 elemento en la papelera',
      zero: 'La papelera está vacía',
    );
    return '$_temp0';
  }

  @override
  String get statusBiometricOn => 'Desbloqueo biométrico activado';

  @override
  String get statusBiometricOff =>
      'Desbloqueo biométrico desactivado (toca para configurarlo)';

  @override
  String get helpStatusScreen =>
      'Icono de escudo: protección de pantalla (verde = activada, tenue = desactivada)';

  @override
  String get helpStatusBackup =>
      'Icono de copia: estado de la copia (verde = reciente, tenue = toca hacer copia)';

  @override
  String get helpStatusTrash =>
      'Icono de papelera: entradas eliminadas (número = elementos en espera, toca para abrir)';

  @override
  String get helpStatusBiometric =>
      'Icono de huella: desbloqueo biométrico (verde = activado, toca para cambiar)';

  @override
  String get helpTitle => 'Ayuda';

  @override
  String get helpMenuTitle => '¿Cómo se usa?';

  @override
  String get helpAdd => 'Botón +: añadir una entrada';

  @override
  String get helpTap => 'Toca una tarjeta: ver detalles';

  @override
  String get helpLongPress => 'Pulsación larga: seleccionar y eliminar';

  @override
  String get helpSearch => 'Búsqueda: encuentra rápido';

  @override
  String get helpCategories => 'Categorías: filtra tus entradas';

  @override
  String get helpLock => 'Icono de candado: bloquear la bóveda ya';

  @override
  String get helpSettings => 'Ajustes: copia, bloqueo automático y más';

  @override
  String get helpStats => 'Panel inferior: resumen de la bóveda';

  @override
  String deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Mover las $count entradas seleccionadas a la papelera?',
      one: '¿Mover la entrada seleccionada a la papelera?',
    );
    return '$_temp0';
  }

  @override
  String get fcBankName => 'Nombre del banco';

  @override
  String get fcInternetBankingPassword => 'Contraseña de banca online';

  @override
  String get fcCardPin => 'PIN de la tarjeta';

  @override
  String get fcCardNumber => 'N.º de tarjeta';

  @override
  String get fcExpiryDate => 'Caducidad';

  @override
  String get fcCvv => 'CVV / CVC';

  @override
  String get fcCustomerServiceNo => 'N.º de atención';

  @override
  String get fcCustomerNoTc => 'N.º de cliente / ID';

  @override
  String get fcAccountType => 'Tipo de cuenta';

  @override
  String get fcPhoneBankingPassword => 'Contraseña telefónica';

  @override
  String get fcSwiftBic => 'SWIFT / BIC';

  @override
  String get fcCardStatementDate => 'Extracto / Vencimiento';

  @override
  String get fcAccountTitle => 'Titular';

  @override
  String get fcEmailAddress => 'Correo electrónico';

  @override
  String get fcRecoveryEmail => 'Correo de recuperación';

  @override
  String get fcRecoveryPhone => 'Teléfono de recuperación';

  @override
  String get fc2faBackupCodes => '2FA / Códigos de respaldo';

  @override
  String get fcSecurityQA => 'Pregunta de seguridad';

  @override
  String get fcPasswordChangeDate => 'Contraseña cambiada';

  @override
  String get fcPlatformTitle => 'Plataforma / Título';

  @override
  String get fcUsernameProfileId => 'Usuario / ID de perfil';

  @override
  String get fcRegisteredEmail => 'Correo registrado';

  @override
  String get fcRegisteredPhone => 'Teléfono registrado';

  @override
  String get fcProfileUrl => 'URL del perfil';

  @override
  String get fcAccountTypeStatus => 'Tipo / Estado de cuenta';

  @override
  String get fcLinkedMainAccount => 'Cuenta vinculada';

  @override
  String get fc2faSecretKey => 'Clave secreta 2FA';

  @override
  String get fcServiceName => 'Organización';

  @override
  String get fcCompanyName => 'Nombre de la empresa';

  @override
  String get fcCorporateUserId => 'Usuario / ID corporativo';

  @override
  String get fcPanelUrl => 'URL del panel';

  @override
  String get fcDepartmentPosition => 'Departamento / Cargo';

  @override
  String get fcLicenseCode => 'Cliente / Licencia';

  @override
  String get fcSupportContact => 'Contacto de soporte';

  @override
  String get fcSiteName => 'Nombre del sitio';

  @override
  String get fcWebAddress => 'URL del sitio';

  @override
  String get fcUsernameEmail => 'Usuario / Correo';

  @override
  String get pickFieldTitle => 'Elige un campo';

  @override
  String get generatorSettings => 'Ajustes del generador';

  @override
  String get saveAndExit => 'Guardar y salir';

  @override
  String get customField => 'Campo personalizado';

  @override
  String get customFieldName => 'Nombre del campo';

  @override
  String get customFieldType => 'Tipo de campo';

  @override
  String get customTypeText => 'Texto';

  @override
  String get customTypeNote => 'Nota';

  @override
  String get customTypePassword => 'Contraseña';

  @override
  String get customTypeDate => 'Fecha';

  @override
  String get customTypePhone => 'Teléfono';

  @override
  String get orphanVaultTitle => 'Se encontró una bóveda antigua';

  @override
  String get orphanVaultBody =>
      'En este dispositivo hay un archivo de bóveda antiguo, pero sus claves no se pueden leer, así que no se puede abrir. Si continúas, esos datos antiguos se eliminarán. Si tienes una copia, crea una bóveda nueva y restáurala después.';

  @override
  String get orphanVaultReplace => 'Eliminar y seguir';

  @override
  String get forgotOldPassword => 'No recuerdo mi contraseña actual';

  @override
  String get useCurrentPassword => 'Usar mi contraseña actual';

  @override
  String get forgotPasswordBioHint =>
      'Confirma con tu huella para crear una nueva contraseña maestra. Tus entradas no cambian.';

  @override
  String get bioConfirmFailed =>
      'La confirmación biométrica falló o se canceló.';

  @override
  String get biometricChangedBody =>
      'Tu huella o tu cara cambiaron en los ajustes, así que el acceso biométrico se desactivó por tu seguridad.';

  @override
  String get limitReachedTitle => 'Límite gratuito alcanzado';

  @override
  String limitReachedBody(int count) {
    return 'La versión gratuita admite hasta $count entradas por categoría. Elimina una entrada o pásate a Pro para tener entradas ilimitadas.';
  }

  @override
  String get scanLimitTitle => 'Escaneos gratuitos agotados';

  @override
  String scanLimitBody(int count) {
    return 'Has usado tus $count escaneos gratuitos. Pásate a Pro para escanear sin límite.';
  }

  @override
  String backupRestoreLimited(int added, int limited) {
    return '$added añadidas, $limited sin restaurar (límite gratuito alcanzado). Tu archivo de copia no ha cambiado.';
  }

  @override
  String get aboutProtectionTitle => 'Cómo se protegen tus datos';

  @override
  String get aboutProtectionBody =>
      'Todo lo que guardas queda protegido con un cifrado fuerte en este teléfono. Solo tu contraseña maestra puede abrirlo; no se guarda en ningún sitio, ni siquiera en MÜHÜR. Sin ella, los datos son ilegibles.';

  @override
  String get aboutOfflineTitle => 'Funciona sin conexión';

  @override
  String get aboutOfflineBody =>
      'MÜHÜR nunca se conecta a Internet. No hay cuenta, ni servidor, ni nube. Tus contraseñas se quedan en este teléfono, salvo que las exportes tú mismo, como copia cifrada o como archivo de Excel.';

  @override
  String get aboutRights => 'Todos los derechos reservados.';

  @override
  String statusClipboard(int seconds) {
    return 'El portapapeles se borrará en $seconds s. Toca para borrarlo ya.';
  }

  @override
  String get helpStatusClipboard =>
      'Icono de portapapeles: valor copiado (número = segundos hasta borrarse, toca para borrar ya)';

  @override
  String aboutVersionLine(String version) {
    return 'Versión $version';
  }

  @override
  String get aboutReleaseNotes => 'Notas de la versión';

  @override
  String get aboutHowTitle => 'Cómo funciona';

  @override
  String get aboutStoryTitle => 'La historia de MÜHÜR';

  @override
  String get aboutDeveloperTitle => 'Quién está detrás de MÜHÜR';

  @override
  String get aboutPrivacySection => 'POLÍTICA DE PRIVACIDAD';

  @override
  String get aboutPermissionsTitle => 'Permisos y datos';

  @override
  String get aboutSupportSection => 'SOPORTE';

  @override
  String get aboutRate => 'Valorar en Google Play';

  @override
  String get aboutRateDesc =>
      'Deja una valoración o reseña en la página de la tienda';

  @override
  String get aboutInBrief => 'En resumen';

  @override
  String get aboutTechnical => 'Detalles técnicos';

  @override
  String get aboutProtectionTech =>
      '• La bóveda se cifra con una clave aleatoria de 256 bits. Esa clave se sella con AES-256-GCM usando una clave derivada de tu contraseña maestra con Argon2id (32 MiB de memoria, 3 pasadas). Los ajustes de derivación van ligados al sello, así que cualquier manipulación se detecta.\n• La base de datos se cifra con SQLCipher; su clave se deriva de la clave de la bóveda con HKDF-SHA256.\n• Los campos sensibles se cifran de nuevo con AES-256-GCM y quedan ligados a su entrada y su campo.\n• Tras 5 contraseñas incorrectas, la app espera 30 segundos y duplica la espera cada vez, hasta 1 hora. Cambiar la hora del teléfono no acorta la espera.\n• El desbloqueo biométrico solo acepta biometría fuerte (clase 3) y se desactiva si se añade una huella o una cara nueva. En la mayoría de los teléfonos el reconocimiento facial no alcanza este nivel, por lo que normalmente solo se puede usar la huella.\n• Se bloquean las capturas y grabaciones de pantalla, la bóveda se bloquea al salir de la app y los valores copiados se marcan como sensibles y se borran solos.';

  @override
  String get aboutOfflineTech =>
      '• La versión publicada de la app no tiene permiso de Internet ni de red; se eliminan aunque una biblioteca los pida.\n• La copia en la nube y la transferencia a otro dispositivo están desactivadas: los datos de la app no se copian fuera del teléfono.\n• El reconocimiento de texto usa un modelo incluido en la app y funciona en el teléfono; las imágenes de la cámara se procesan en memoria y nunca se guardan.\n• Los datos solo salen del teléfono si los exportas tú: como archivo de copia cifrado o como archivo de Excel sin cifrar, cuya seguridad es tu responsabilidad.';

  @override
  String get aboutPermissionsBody =>
      'MÜHÜR no recopila datos personales, no muestra anuncios, no usa herramientas de análisis y no comparte nada con nadie. Solo pide la cámara (para escanear texto) y la biometría (para desbloquear). Las suscripciones las gestiona Google Play; la app nunca ve tus datos de pago. Al borrar la app se borran todos sus datos. Antes puedes exportar tus entradas a Excel; la seguridad de ese archivo es tu responsabilidad.';

  @override
  String get aboutPermissionsTech =>
      '• Cámara: solo se usa con el escáner abierto; no se guardan fotos ni se graba sonido.\n• Biometría: tu huella o tu cara las comprueba la ventana del sistema del teléfono; MÜHÜR nunca recibe esos datos.\n• Archivos: solo se accede cuando eliges dónde guardar o abrir una copia o un archivo de Excel.\n• Sin cuenta, sin servidor y sin identificadores de seguimiento o publicidad.\n• La descarga y la compra de suscripciones las gestiona Google Play según la política de privacidad de Google.';

  @override
  String get how1T => 'Bóveda y contraseña maestra';

  @override
  String get how1B =>
      'Todo se guarda en una bóveda cifrada en este teléfono. Solo tu contraseña maestra la abre. No se puede recuperar: elige una que recuerdes y haz una copia de seguridad.';

  @override
  String get how2T => 'Entradas y categorías';

  @override
  String get how2B =>
      'Las categorías son fijas: Bancos, Sitios web, Correos, Redes sociales, Trabajo y Otros. Al añadir una entrada con el botón +, eliges su categoría, que trae los campos adecuados. No se pueden crear categorías nuevas, pero con «Nuevo campo» puedes añadir campos a una entrada: elige uno de la lista o crea un «Campo personalizado» con el nombre que quieras.';

  @override
  String get how3T => 'Copiar con seguridad';

  @override
  String get how3B =>
      'Toca un campo para copiarlo. El portapapeles se borra solo tras el tiempo que elijas. El icono de la pantalla de inicio muestra la cuenta atrás; tócalo para borrarlo al instante.';

  @override
  String get how4T => 'Escanear con la cámara';

  @override
  String get how4B =>
      'Apunta la cámara a una tarjeta o documento para leer un IBAN o texto en lugar de escribirlo. Revisa el resultado antes de guardar.';

  @override
  String get how5T => 'Papelera';

  @override
  String get how5B =>
      'Las entradas eliminadas esperan cifradas en la papelera y se pueden restaurar hasta que acabe el plazo que elijas.';

  @override
  String get how6T => 'Copia y restauración';

  @override
  String get how6B =>
      'Crea un archivo de copia cifrado con su propia contraseña y guárdalo en un lugar seguro. Restaurar solo añade entradas; las existentes nunca se sobrescriben.';

  @override
  String get how7T => 'Bloqueo y biometría';

  @override
  String get how7B =>
      'La bóveda se bloquea sola al salir de la app. Activa la biometría para abrirla con tu huella (o con tu cara en los teléfonos compatibles).';

  @override
  String get storyBody =>
      'Todo gran invento empieza cuando alguien intenta resolver un pequeño problema de su propia vida. La historia de MÜHÜR es exactamente eso: un viaje sincero pero decidido, nacido de una memoria que se pierde en el caos del mundo digital y del instinto de proteger lo que es tuyo.\n\nTodo empezó con esa molesta pausa que provoca una sola contraseña olvidada. Diseñé MÜHÜR como un refugio personal que funciona solo en mi propio dispositivo, sin depender de servidores en la nube ajenos. Con el tiempo me di cuenta de que otras personas también querían recuperar su privacidad digital.\n\nHoy MÜHÜR es para todos los que quieren mantener sus datos totalmente bajo su control, sin confiarlos a ningún servidor.\n\nSella el candado más seguro de tu memoria digital.';

  @override
  String get devBody =>
      'MÜHÜR es un proyecto independiente de UEK DESIGNER, diseñado y desarrollado en Turquía. Gracias por usar MÜHÜR.';

  @override
  String get rn100 =>
      '• Primera versión.\n• Bóveda cifrada en el teléfono, abierta con una contraseña maestra (Argon2id + AES-256).\n• Campos listos para bancos, sitios web, correo, redes sociales y cuentas de trabajo.\n• Generador de contraseñas con indicador de seguridad.\n• Escaneo de IBAN y texto con la cámara.\n• Desbloqueo con huella (y cara en teléfonos compatibles).\n• Copia de seguridad y restauración cifradas.\n• Exportación a Excel (sin cifrar, bajo tu responsabilidad).\n• Papelera con limpieza automática.\n• Resumen de la bóveda con las contraseñas repetidas.\n• Códigos de verificación en dos pasos, añadidos con código QR.\n• Historial de contraseñas y salud de la bóveda.\n• Prueba gratuita de Pro de 14 días, sin tarjeta.\n• Bloqueo automático, protección de pantalla y cuenta atrás del portapapeles.\n• Funciona totalmente sin conexión.\n• 18 idiomas.';

  @override
  String get excelExport => 'Exportar a Excel';

  @override
  String get excelExportDesc =>
      'Archivo .xlsx sin cifrar con tus entradas, por ejemplo antes de borrar la app';

  @override
  String get excelExportWarnTitle => 'Exportación sin cifrar';

  @override
  String get excelExportWarn =>
      'El archivo de Excel NO está cifrado. Cualquiera que lo obtenga puede leer todas tus contraseñas. Dónde lo guardas, con quién lo compartes y borrarlo después son exclusivamente tu responsabilidad. Las entradas de la papelera no se incluyen.';

  @override
  String get excelExportAgree =>
      'Lo entiendo: la seguridad del archivo es mi responsabilidad.';

  @override
  String get excelExportSaved =>
      'Archivo de Excel guardado. Bórralo cuando ya no lo necesites.';

  @override
  String get excelExportFailed => 'No se pudo crear el archivo de Excel.';

  @override
  String get excelColDomain => 'Dominio';

  @override
  String get excelColUpdated => 'Última modificación';

  @override
  String get how8T => 'Exportar a Excel';

  @override
  String get how8B =>
      '«Exportar a Excel», en los ajustes de copia de seguridad, guarda todas tus entradas (salvo la papelera) en un archivo .xlsx, con una hoja por categoría. El archivo no está cifrado: confirmas con tu contraseña maestra y aceptas que su seguridad es tu responsabilidad. Bórralo cuando ya no lo necesites.';

  @override
  String get proFeatureTitle => 'Función Pro';

  @override
  String get proFieldsBody =>
      'Añadir campos extra a una entrada es una función Pro. Los campos que ya añadiste se mantienen y se pueden seguir editando.';

  @override
  String get proBiometricBody =>
      'Desbloquear con huella es una función Pro. Siempre puedes desbloquear con tu contraseña maestra.';

  @override
  String get proBackgroundsBody =>
      'Los fondos adicionales son una función Pro. El fondo predeterminado siempre está disponible.';

  @override
  String bioGraceWarn(String days) {
    return 'El desbloqueo con huella seguirá activo $days más y luego se desactivará. Asegúrate de recordar tu contraseña maestra. Si la olvidaste, crea una nueva con tu huella en Ajustes, en «Cambiar contraseña maestra».';
  }

  @override
  String get genNewPassword => 'Generar contraseña nueva';

  @override
  String fieldRemoved(String label) {
    return 'Campo «$label» eliminado';
  }

  @override
  String get undo => 'Deshacer';

  @override
  String get proStatusActive => 'Tu suscripción Pro está activa';

  @override
  String proStatusTrial(String days) {
    return 'Prueba gratis: quedan $days';
  }

  @override
  String get proStatusFree => 'Plan gratuito';

  @override
  String get proTrialInfo =>
      'Al terminar la prueba pasas automáticamente al plan gratuito. No se pide tarjeta y no se borra nada.';

  @override
  String get proFeatEntries => 'Entradas ilimitadas';

  @override
  String get proFeatEntriesDesc => 'Gratis: 3 por categoría';

  @override
  String get proFeatScan => 'Escaneo ilimitado con la cámara';

  @override
  String get proFeatScanDesc =>
      'Tarjetas, IBAN, QR, notas y más · plan gratis: 3 escaneos';

  @override
  String get proFeatFields => 'Campos extra y personalizados';

  @override
  String get proFeatFieldsDesc =>
      'Añade a una entrada todos los campos que necesites';

  @override
  String get proFeatBio => 'Desbloqueo con huella';

  @override
  String get proFeatBioDesc => 'Abre tu bóveda con un toque';

  @override
  String get proFeatBg => 'Todos los fondos';

  @override
  String get proFeatBgDesc => 'Los 5 fondos';

  @override
  String get proFeatHealth => 'Salud de la bóveda';

  @override
  String get proFeatHealthDesc =>
      'Mira qué contraseñas son débiles o repetidas y ve directo a la entrada';

  @override
  String get proFeatTotp => 'Códigos de verificación en dos pasos';

  @override
  String get proFeatTotpDesc =>
      'Códigos generados sin conexión dentro de tu bóveda';

  @override
  String get proFeatHistory => 'Historial de contraseñas';

  @override
  String get proFeatHistoryDesc =>
      'Las contraseñas antiguas se guardan para consultarlas';

  @override
  String get proYearly => 'Anual';

  @override
  String get proMonthly => 'Mensual';

  @override
  String get proPerYear => '/ año';

  @override
  String get proPerMonth => '/ mes';

  @override
  String get proBestValue => 'La mejor opción';

  @override
  String get proSubscribe => 'Suscribirse';

  @override
  String get proRestore => 'Restaurar compra';

  @override
  String get proManage => 'Gestionar suscripción';

  @override
  String get proFinePrint =>
      'El pago se hace a través de Google Play. La suscripción se renueva automáticamente hasta que la canceles, cuando quieras, en Google Play. Si la suscripción termina, tus entradas no se borran.';

  @override
  String get proComingSoon =>
      'Las compras se activarán cuando MÜHÜR se publique en Google Play.';

  @override
  String get proSeePlans => 'Ver Pro';

  @override
  String get proHealthBody =>
      'Ver qué entradas tienen contraseñas débiles o repetidas es una función Pro. Los totales siempre están visibles.';

  @override
  String get healthWeakHint =>
      'Cortas o fáciles de adivinar. Cámbialas con el generador de contraseñas.';

  @override
  String get healthReusedHint =>
      'La misma contraseña se usa en varias entradas. Si una se filtra, las demás también corren riesgo.';

  @override
  String get healthFairHint =>
      'Aceptables, pero podrían ser más largas y variadas.';

  @override
  String get healthAllGood =>
      'No hay contraseñas débiles ni repetidas. Tu bóveda está en buen estado.';

  @override
  String get proHistoryBody =>
      'Ver los valores anteriores de una contraseña es una función Pro. Las contraseñas que cambies con Pro se guardan aquí.';

  @override
  String get historyEmpty =>
      'Esta contraseña aún no se ha cambiado. Cuando la cambies, el valor anterior aparecerá aquí.';

  @override
  String get historyNote =>
      'Se guardan los últimos 10 valores de cada campo de contraseña, cifrados como el resto de tu bóveda. El historial no se incluye en las copias de seguridad.';

  @override
  String get historyClearQ =>
      'Toca Eliminar otra vez para borrar el historial de este campo.';

  @override
  String get totpHint => 'Clave de configuración o enlace otpauth://';

  @override
  String get totpInvalid =>
      'Esta clave no es válida. Pega la clave de configuración que te dio el sitio.';

  @override
  String get qrScan => 'Escanear código QR';

  @override
  String get qrScanHint =>
      'Apunta la cámara al código QR que muestra el sitio al configurar la verificación en dos pasos.';

  @override
  String get qrNot2fa => 'Este código QR no es un código de configuración 2FA.';

  @override
  String get qrMigration =>
      'Este es un código de transferencia de Google Authenticator. Escanea en su lugar el código QR de configuración de cada sitio.';

  @override
  String get totpEmpty =>
      'Aún no hay clave. Escanea el código QR para añadirla.';

  @override
  String get how9T => 'Verificación en dos pasos (2FA)';

  @override
  String get how9B =>
      'En una entrada, toca «Nuevo campo» y elige «Clave secreta 2FA». Escanea con el icono junto al campo el código QR que muestra el sitio al configurar la 2FA, o pega la clave de configuración. Si guardas el campo vacío, se queda en los detalles de la entrada y puedes escanear el código QR desde allí. Los detalles muestran un código de 6 dígitos y el tiempo restante; cópialo e introdúcelo en el sitio. Los códigos se generan sin internet según el reloj del teléfono; si la hora es incorrecta, los códigos no coincidirán. Los códigos existentes siguen funcionando aunque termine Pro.';

  @override
  String get how10T => 'Historial de contraseñas y salud de la bóveda';

  @override
  String get how10B =>
      'Con Pro, al cambiar una contraseña la anterior se guarda cifrada; el icono de historial en los detalles de la entrada muestra las 10 últimas. El icono del escudo en el panel de resumen de la pantalla principal abre la salud de la bóveda: se listan las contraseñas débiles y repetidas, y al tocar una vas a su entrada.';

  @override
  String get how11T => 'Pro y la prueba gratuita';

  @override
  String get how11B =>
      'Tras la primera configuración, todas las funciones Pro son gratis durante 14 días, sin tarjeta. Al terminar la prueba pasas al plan gratuito: hasta 3 entradas por categoría y 3 escaneos con la cámara. No se borra nada, los códigos 2FA existentes siguen funcionando y el desbloqueo con huella sigue activo 7 días más. Reconocerás las funciones Pro por la pequeña etiqueta PRO en su esquina.';

  @override
  String get showValue => 'Mostrar';

  @override
  String get hideValue => 'Ocultar';

  @override
  String get favoriteAdd => 'Añadir a favoritos';

  @override
  String get favoriteRemove => 'Quitar de favoritos';

  @override
  String get proRedeem => 'Canjear código de regalo';

  @override
  String get proThanks => '¡Gracias! MÜHÜR Pro está activo.';

  @override
  String get proPending =>
      'El pago está pendiente. Pro se activará solo cuando se complete.';

  @override
  String get proBuyError =>
      'No se pudo completar la compra. Inténtalo de nuevo más tarde.';

  @override
  String get proRestoreDone => 'MÜHÜR Pro está activo.';

  @override
  String get proRestoreNone =>
      'No se encontró ningún Pro activo en esta cuenta de Google.';

  @override
  String get proStoreUnavailable =>
      'No se pudo conectar con Google Play. Asegúrate de que Play Store esté instalado y de haber iniciado sesión.';

  @override
  String proStatusGift(String days) {
    return 'Pro de regalo: quedan $days';
  }

  @override
  String get proStatusGiftLife => 'Pro de regalo: sin caducidad';

  @override
  String get scanCodesTitle => 'Escanear códigos de respaldo';

  @override
  String get scanCodesHint =>
      'Apunta la cámara a la lista de códigos de respaldo que te dio el sitio. Los códigos leídos se acumulan aquí; confirma cuando estén todos.';

  @override
  String scanCodesCount(int count) {
    return 'Códigos leídos: $count';
  }

  @override
  String get scanCodesClear => 'Vaciar lista';

  @override
  String get totpRemoveTitle => '¿Eliminar la clave 2FA?';

  @override
  String get totpRemoveBody =>
      'Si la verificación en dos pasos sigue activa en el sitio, quizá no puedas entrar en esa cuenta sin esta clave. Desactívala primero en el sitio o asegúrate de tener guardados tus códigos de respaldo.';

  @override
  String get proBannerTrial => 'Sigue después de la prueba';

  @override
  String get proBannerFree => 'Todas las funciones, sin límites';

  @override
  String proBannerPrice(String yearly, String month) {
    return '$yearly al año · $month al mes';
  }

  @override
  String get aboutPolicyLink => 'Política de privacidad (página web)';

  @override
  String get aboutTermsLink => 'Condiciones de uso (página web)';

  @override
  String get scanNoteTitle => 'Escanear texto';

  @override
  String get scanNoteHint =>
      'Mueve la cámara despacio sobre el texto, de arriba abajo. Las líneas leídas se acumulan aquí; confirma cuando termines.';

  @override
  String scanNoteCount(int count) {
    return 'Líneas leídas: $count';
  }

  @override
  String whatsNewTitle(String version) {
    return 'Novedades · $version';
  }

  @override
  String get rn101 =>
      '• Escaneo inteligente: número de tarjeta, fecha de caducidad, CVV, teléfono, correo, dirección web, SWIFT y número de cliente se leen correctamente con la cámara.\n• Escanea textos largos en las notas; también puedes escanear nombres de entradas y etiquetas.\n• Los códigos de regalo se abren directamente en Google Play.\n• Pantalla Pro renovada con precios más claros.\n• Condiciones de uso añadidas en la sección Acerca de.\n• Corrección de errores y mejoras.';

  @override
  String get rn102 =>
      '• Compatibilidad con tabletas y plegables: en pantallas grandes la app se muestra centrada, con ancho de teléfono.';

  @override
  String get redeemSteps =>
      'Se abrirá Google Play.\n1. Toca tu foto de perfil arriba a la derecha.\n2. Elige Pagos y suscripciones → Canjear código.\n3. Introduce el código y confirma; luego vuelve a MÜHÜR y Pro se activará solo.';

  @override
  String get redeemOpenPlay => 'Abrir Google Play';

  @override
  String get rn103 =>
      '• Canjear códigos de regalo es más fácil: se muestran los pasos y el código se canjea directamente en Google Play.';

  @override
  String get afTitle => 'Rellenar con MÜHÜR';

  @override
  String get afSearch => 'Buscar entradas';

  @override
  String get afMatches => 'Para esta app / sitio';

  @override
  String get afAll => 'Todas las entradas';

  @override
  String get afNoLogin => 'Esta entrada no tiene usuario ni contraseña.';

  @override
  String get afNoVault => 'Abre MÜHÜR y crea tu bóveda primero.';

  @override
  String get afProTitle => 'El autocompletado es una función Pro';

  @override
  String get afProBody =>
      'Rellenar tus datos de acceso en apps y en el navegador con un toque es una función de MÜHÜR Pro.';

  @override
  String get afOpenApp => 'Abrir MÜHÜR';

  @override
  String get afEmpty => 'Tu bóveda aún no tiene entradas.';

  @override
  String get afSettingTitle => 'Autocompletar';

  @override
  String get afSettingHint =>
      'Al activarlo, aparece la sugerencia «MÜHÜR» al tocar un campo de inicio de sesión en apps y en el navegador. Tócala, desbloquea la bóveda y elige la entrada; se rellenan el usuario y la contraseña.\n\nEn Chrome activa también: Chrome → Configuración → Servicios de autocompletar → «Autocompletar con otro servicio».';

  @override
  String get afSessionTitle => 'Sesión de autocompletado';

  @override
  String get afSessionHint =>
      'Tras desbloquear con tu huella, tu rostro o la contraseña maestra, MÜHÜR puede volver a rellenar durante el tiempo elegido sin preguntar y después se bloquea solo. «Desactivado» pide verificación cada vez. Cuanto menos tiempo, más seguro: la clave solo se guarda en la memoria y se borra al terminar el tiempo.';

  @override
  String get afSessionOff => 'Desactivado';

  @override
  String afSessionMin(int minutes) {
    return '$minutes min';
  }

  @override
  String get proFeatAutofill => 'Autocompletar';

  @override
  String get proFeatAutofillDesc =>
      'Inicio de sesión con un toque en apps y navegador';

  @override
  String get afSaveTitle => 'Guardar en MÜHÜR';

  @override
  String afSaveUpdate(String title) {
    return 'Esta cuenta ya está guardada: $title. ¿Actualizar la contraseña guardada con la nueva?';
  }

  @override
  String get afSaveUpdateBtn => 'Actualizar contraseña';

  @override
  String get afSaveOrNew => 'O añádela como entrada nueva:';

  @override
  String afSaveSame(String title) {
    return 'Estos datos ya están guardados: $title.';
  }

  @override
  String get afSaveFailed => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get afTotpCopied => 'Código 2FA copiado al portapapeles';

  @override
  String get rn110 =>
      '• Autocompletar (Pro): rellena tus datos de acceso en apps y en el navegador con un toque. Para activarlo: Ajustes → Seguridad → Autocompletar.\n• Al iniciar sesión en una cuenta que no está en MÜHÜR, se pregunta «¿Guardar en MÜHÜR?»; si la contraseña cambió, la entrada se actualiza con un toque.\n• Si la entrada tiene una clave 2FA, el código se copia al portapapeles al rellenar.\n• Ventana de códigos de regalo más sencilla.';

  @override
  String get trustedTitle => 'Personas de confianza';

  @override
  String get trustedIntro =>
      'Si olvidas tu contraseña maestra, alguien cercano (tu pareja o tu hijo) puede ayudarte a abrir tu bóveda. Pon los dos teléfonos juntos y escanea códigos QR; no se usa internet y es gratis.\n\nEsa persona necesita su propia bóveda de MÜHÜR. No puede abrir tu bóveda por sí sola: también hace falta tu teléfono. Añade solo a personas de total confianza.\n\nSolo funciona en este teléfono. Si cambias de teléfono o reinstalas la app, vuelve a añadirlas.';

  @override
  String get trustedMine => 'Quién puede ayudarme';

  @override
  String get trustedNoneMine => 'Aún no has añadido a nadie.';

  @override
  String get trustedAdd => 'Añadir persona de confianza';

  @override
  String get trustedTheirs => 'A quién puedo ayudar';

  @override
  String get trustedNoneTheirs =>
      'No guardas la pieza de recuperación de nadie.';

  @override
  String get trustedBecome => 'Ser persona de confianza';

  @override
  String get trustedHelp => 'Ayudar a recuperar';

  @override
  String get trustedRemove => 'Quitar';

  @override
  String trustedRemoveMineBody(String name) {
    return '$name ya no podrá ayudarte a recuperar tu bóveda. La pieza de su teléfono dejará de servir.';
  }

  @override
  String trustedRemoveTheirsBody(String name) {
    return 'Se borrará la pieza de recuperación que guardas para $name. Si $name olvida su contraseña, ya no podrás ayudar.';
  }

  @override
  String get trustedGuardianName => 'Nombre de la persona de confianza';

  @override
  String get trustedOwnerName => 'Tu nombre, tal como aparecerá en su pantalla';

  @override
  String get trustedStep1 =>
      'En su teléfono, la persona de confianza abre MÜHÜR → Ajustes → Seguridad → Personas de confianza → “Ser persona de confianza” y te muestra el código QR. Después escanéalo con el botón de abajo.';

  @override
  String get trustedScan => 'Escanear código QR';

  @override
  String get trustedStep2 =>
      'Ahora la persona de confianza escanea este código QR con su teléfono. Luego su pantalla mostrará un código de confirmación; escanéalo con el botón de abajo para terminar.';

  @override
  String trustedAdded(String name) {
    return '$name se añadió como persona de confianza.';
  }

  @override
  String get trustedUnknown =>
      'No se reconoció este código. Asegúrate de escanear el código QR de la pantalla correcta e inténtalo de nuevo.';

  @override
  String get trustedBecomeStep =>
      'Muestra este código QR a la persona que te añade como persona de confianza. Después te mostrará un código QR; escanéalo con el botón de abajo.';

  @override
  String get trustedBecomeScanHint => 'Escanea el código QR de su pantalla';

  @override
  String trustedSaved(String name) {
    return 'Guardado. Si $name olvida su contraseña, ahora puedes ayudar.';
  }

  @override
  String get trustedHelpStep1 =>
      'En su pantalla de bloqueo, la persona toca “Olvidé mi contraseña” y muestra un código QR. Escanea ese código.';

  @override
  String trustedHelpConfirm(String name) {
    return '$name quiere abrir su bóveda. ¿Está $name a tu lado haciendo esta solicitud ahora mismo? Si no estás seguro, no continúes.';
  }

  @override
  String trustedHelpStep2(String name) {
    return 'Que $name escanee este código QR con su propio teléfono. Solo funciona en ese teléfono y solo para esta solicitud.';
  }

  @override
  String get recoverTitle => 'Recuperar bóveda';

  @override
  String get recoverPick => '¿Quién te ayudará?';

  @override
  String recoverStep1(String name) {
    return 'En su teléfono, $name abre MÜHÜR → Ajustes → Seguridad → Personas de confianza → “Ayudar a recuperar” y escanea este código QR. Después escanea con el botón de abajo el código QR de su pantalla.';
  }

  @override
  String get recoverScanHint =>
      'Escanea el código QR de la persona de confianza';

  @override
  String get recoverFailed =>
      'La recuperación falló. El código no pertenece a esta bóveda o ha caducado. Empieza de nuevo.';

  @override
  String get recoverNewPassword =>
      'Tu bóveda está abierta. Ahora crea una nueva contraseña maestra.';

  @override
  String get forgotPassword => 'Olvidé mi contraseña';

  @override
  String get recoverNone =>
      'MÜHÜR no conoce tu contraseña maestra y no puede restablecerla. No hay ninguna persona de confianza en este teléfono, así que la bóveda no se puede abrir sin la contraseña.\n\nSi la recuerdas, añade a alguien cercano en Ajustes → Seguridad → Personas de confianza para que no vuelva a pasar.';

  @override
  String get recoverNoneBio =>
      'No hay ninguna persona de confianza en este teléfono. Entra con tu huella y crea una nueva contraseña en Ajustes → Seguridad → Cambiar contraseña maestra.';

  @override
  String get rn120 =>
      '• Personas de confianza: si olvidas tu contraseña maestra, alguien cercano, como tu pareja o tu hijo, puede ayudarte a abrir tu bóveda. Dos teléfonos juntos, con códigos QR; sin internet y gratis. Ajustes → Seguridad → Personas de confianza.\n• Se añadió “Olvidé mi contraseña” a la pantalla de bloqueo.';

  @override
  String get importTitle => 'Importar desde otra app';

  @override
  String get importDesc =>
      'Gestor de contraseñas de Google, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass y otros, o una lista de tus notas.';

  @override
  String get importProBody =>
      'Pasar de una vez a MÜHÜR tus entradas de otro gestor de contraseñas o de tu propia lista es una función Pro.';

  @override
  String get importIntro =>
      'Elige un archivo exportado desde otra app o pega tu lista de contraseñas como texto. Los archivos y el texto solo se leen en este teléfono; no se usa internet. Primero revisas las entradas y no se añade nada sin tu confirmación.';

  @override
  String get importPick => 'Elegir archivo';

  @override
  String get importHowTitle => '¿Cómo consigo el archivo?';

  @override
  String get importHowGoogle =>
      'Gestor de contraseñas de Google: abre el Gestor de contraseñas → Ajustes → Exportar contraseñas.';

  @override
  String get importHowOther =>
      'Bitwarden, Proton Pass, 1Password, LastPass, Dashlane, NordPass, Keeper, Contraseñas de Apple, Firefox, Edge: usa “Exportar” en los ajustes de la app y elige CSV.';

  @override
  String get importHowExcel =>
      'Tu propia lista: guárdala desde Excel como “CSV”. Los nombres de columna como Sitio, Usuario y Contraseña en la primera fila se reconocen automáticamente.';

  @override
  String get importBadFile =>
      'No se pudo leer este archivo. Elige un archivo CSV, de texto, de Samsung Pass (.spass) o de KeePass (.kdbx).';

  @override
  String get importEmpty =>
      'No se encontraron entradas para importar en el archivo.';

  @override
  String importDetected(String source) {
    return 'Formato reconocido: $source';
  }

  @override
  String get importMapTitle => 'Asignar columnas';

  @override
  String get importMapHint =>
      'No se reconocieron los nombres de las columnas. Elige qué contiene cada columna; debajo se muestra un valor de ejemplo del archivo.';

  @override
  String get importHasHeader => 'La primera fila tiene los nombres de columna';

  @override
  String importColumnN(int n) {
    return 'Columna $n';
  }

  @override
  String get importColIgnore => 'No usar';

  @override
  String get importColTitle => 'Título';

  @override
  String get importColUrl => 'Dirección web';

  @override
  String get importColUser => 'Usuario / correo';

  @override
  String get importColPassword => 'Contraseña';

  @override
  String get importColTotp => 'Clave 2FA';

  @override
  String get importColNotes => 'Nota';

  @override
  String get importNext => 'Continuar';

  @override
  String get importNeedPassword =>
      'Elige una columna de Contraseña, o una de Usuario junto con una de Título o Dirección web.';

  @override
  String get importReviewTitle => 'Revisar entradas';

  @override
  String get importReviewHint =>
      'Desmarca lo que no quieras añadir. Para cambiar la categoría de una entrada, toca el icono de la derecha.';

  @override
  String get importNew => 'Nuevas';

  @override
  String get importChanged => 'Contraseña distinta';

  @override
  String get importChangedHint =>
      'Ya está en MÜHÜR con el mismo sitio y usuario, pero la contraseña es distinta. Si la marcas, se actualiza la contraseña; la anterior queda en el historial.';

  @override
  String get importSame => 'Ya están en MÜHÜR';

  @override
  String get importSameHint =>
      'Estas entradas ya están en MÜHÜR y no se importarán.';

  @override
  String get importChangeCategory => 'Cambiar categoría';

  @override
  String importGo(int n) {
    return 'Importar ($n)';
  }

  @override
  String importWorking(int done, int total) {
    return 'Importando… $done/$total';
  }

  @override
  String get importDoneTitle => 'Importación completada';

  @override
  String importDoneBody(int added, int updated, int skipped) {
    return 'Añadidas: $added · Contraseña actualizada: $updated · Omitidas: $skipped';
  }

  @override
  String get importDeleteFile =>
      'Importante: el archivo que elegiste contiene tus contraseñas en texto sin cifrar. Bórralo del teléfono (por ejemplo, de la carpeta Descargas) y también del ordenador si está allí.';

  @override
  String get importUntitled => 'Entrada sin título';

  @override
  String get trustedConfirmScan => 'Escanear código de confirmación';

  @override
  String get trustedConfirmHint =>
      'Escanea el código de confirmación del otro teléfono';

  @override
  String trustedConfirmShow(String name) {
    return 'Último paso: que $name escanee este código de confirmación con su propio teléfono. Hasta entonces no se completa el proceso.';
  }

  @override
  String get trustedConfirmWrong =>
      'Este código de confirmación no pertenece a este proceso. Escanea el código que se muestra ahora en el otro teléfono.';

  @override
  String get trustedHelpNone =>
      'Todavía no guardas la pieza de recuperación de nadie. Cuando alguien cercano te añada como persona de confianza, toca “Ser persona de confianza” en esta pantalla y sigue los pasos.';

  @override
  String get importPaste => 'Pegar texto';

  @override
  String get importPasteTitle => 'Importar desde texto';

  @override
  String get importPasteHint =>
      'Pega aquí tu lista de contraseñas de Notas, WhatsApp o cualquier otro sitio. Las entradas se reconocen mejor si las separa una línea vacía; también se entienden etiquetas como “Usuario:” y “Contraseña:”.';

  @override
  String get importPasteExample =>
      'Gmail\nUsuario: ali@gmail.com\nContraseña: ••••••\n\nInstagram - ali_123 - ••••••';

  @override
  String get importPasteFromClipboard => 'Pegar del portapapeles';

  @override
  String get importNothingFound =>
      'No se encontraron entradas con contraseña o usuario en el texto.';

  @override
  String get importDeleteText =>
      'Importante: el texto que pegaste sigue sin cifrar en el lugar de donde lo copiaste (Notas, WhatsApp, etc.). Si la importación está bien, te recomendamos borrarlo allí. Se vació el portapapeles.';

  @override
  String get importHowSamsung =>
      'Samsung Pass: en los ajustes de Samsung Pass usa “Exportar datos” y define una contraseña; se crea un archivo .spass. Elige ese archivo aquí e introduce la misma contraseña.';

  @override
  String get importHowText =>
      'Una lista en Notas o WhatsApp: copia el texto y toca “Pegar texto”.';

  @override
  String get importSpassTitle => 'Archivo de Samsung Pass';

  @override
  String get importSpassBody =>
      'Este archivo está cifrado. Introduce la contraseña que definiste al exportar desde Samsung Pass.';

  @override
  String get importSpassPassword => 'Contraseña de exportación';

  @override
  String get importSpassOpen => 'Abrir';

  @override
  String get importSpassWrong => 'Contraseña incorrecta o archivo dañado.';

  @override
  String importSpassCardNote(String first, String last) {
    return 'Samsung Pass no exporta el número completo de la tarjeta. Primeros 6 dígitos: $first, últimos 4 dígitos: $last.';
  }

  @override
  String get exportTitle => 'Exportar a otra app';

  @override
  String get exportDesc =>
      'Como archivo cifrado de KeePass (.kdbx) o como archivo CSV.';

  @override
  String get exportProBody =>
      'Exportar tus entradas a un archivo que otro gestor de contraseñas pueda abrir es una función Pro. La copia de seguridad cifrada de MÜHÜR y la exportación a Excel siguen siendo gratis.';

  @override
  String get exportIntro =>
      'Exporta tus entradas a un archivo para pasarlas a otro gestor de contraseñas. No se incluyen las entradas de la papelera.';

  @override
  String get exportKdbx => 'KeePass (.kdbx): cifrado';

  @override
  String get exportKdbxDesc =>
      'Recomendado. Se abre en KeePass, KeePassXC, KeePassDX y Strongbox. Se conservan todos los campos y categorías, y el archivo se cifra con la contraseña que elijas.';

  @override
  String get exportCsv => 'CSV: sin cifrar';

  @override
  String get exportCsvDesc =>
      'La mayoría de las apps pueden importarlo, como el Gestor de contraseñas de Google, Bitwarden, Proton Pass y 1Password. El archivo no está cifrado; bórralo cuando termines.';

  @override
  String get exportFilePassword => 'Contraseña del archivo';

  @override
  String get exportFilePasswordAgain => 'Contraseña del archivo (otra vez)';

  @override
  String get exportFilePasswordHint =>
      'Esta contraseña es necesaria para abrir el archivo. MÜHÜR no la guarda; si la olvidas, el archivo no se podrá abrir.';

  @override
  String get exportCsvWarn =>
      'Este archivo no estará cifrado. Cualquiera que lo abra podrá ver todas tus contraseñas.';

  @override
  String get exportCsvAgree =>
      'Lo entiendo; mantener seguro este archivo es mi responsabilidad.';

  @override
  String get exportWorking => 'Preparando el archivo…';

  @override
  String get exportSaved => 'Archivo guardado.';

  @override
  String get exportFailed => 'No se pudo crear el archivo.';

  @override
  String get exportEmpty => 'No hay entradas para exportar.';

  @override
  String get importHowKeepass =>
      'KeePass / KeePassXC: elige tu archivo .kdbx e introduce la contraseña de la base de datos. No se admiten bases de datos que necesiten un archivo de clave.';

  @override
  String get importKdbxTitle => 'Base de datos de KeePass';

  @override
  String get importKdbxBody =>
      'Este archivo está cifrado. Introduce la contraseña maestra de la base de datos de KeePass. Los archivos creados con ajustes fuertes pueden tardar hasta un minuto en abrirse.';

  @override
  String get importKdbxPassword => 'Contraseña de la base de datos';

  @override
  String get importKdbxWrong =>
      'Contraseña incorrecta, o la base de datos necesita un archivo de clave.';

  @override
  String get importKdbxFailed => 'No se pudo abrir este archivo de KeePass.';

  @override
  String get importKdb1 =>
      'El antiguo formato KeePass 1 (.kdb) no es compatible. Guárdalo como .kdbx en KeePass e inténtalo de nuevo.';

  @override
  String get importOpening => 'Abriendo el archivo… Puede tardar un poco.';

  @override
  String get rn130 =>
      '• Importar (Pro): pasa tus entradas de una vez desde el Gestor de contraseñas de Google, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass y otros, o desde una lista en Notas o WhatsApp. Primero revisas las entradas.\n• Exportar (Pro): guarda tus entradas en un archivo cifrado de KeePass (.kdbx) o en un CSV que otras apps puedan leer.\n• Ambas opciones están en Ajustes → Copia.';

  @override
  String get rn140 =>
      '• Autocompletar es más cómodo: al tocar un campo de inicio de sesión, MÜHÜR se abre como una pequeña tarjeta sobre la app en la que estás, sin salir de ella.\n• El desbloqueo biométrico se abre solo y, si hay una única coincidencia clara, el usuario y la contraseña se rellenan al instante.\n• Nuevo ajuste «Sesión de autocompletado» (Ajustes → Seguridad): tras desbloquear, MÜHÜR puede rellenar de nuevo durante 30 s, 1 min o 5 min sin preguntar. Por defecto: desactivado.';
}
