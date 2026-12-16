// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'MÜHÜR';

  @override
  String get catBanks => 'Banche';

  @override
  String get catWebsites => 'Siti web';

  @override
  String get catEmails => 'Email';

  @override
  String get catSocial => 'Social';

  @override
  String get catBusiness => 'Lavoro';

  @override
  String get catOther => 'Altro';

  @override
  String get setupTitle => 'Crea la password principale';

  @override
  String get setupInfo =>
      'Questa password non può essere recuperata. Se la dimentichi, i tuoi dati non potranno mai essere aperti.';

  @override
  String get masterPassword => 'Password principale';

  @override
  String get confirmPassword => 'Conferma password';

  @override
  String get changeMasterPassword => 'Cambia password principale';

  @override
  String get currentPassword => 'Password attuale';

  @override
  String get newPassword => 'Nuova password';

  @override
  String get newPasswordSame =>
      'La nuova password deve essere diversa da quella attuale.';

  @override
  String get change => 'Cambia';

  @override
  String get masterPasswordChanged => 'Password principale cambiata.';

  @override
  String get changePasswordFailed =>
      'Impossibile cambiare la password. Riprova.';

  @override
  String get passwordTooShort => 'Usa almeno 8 caratteri.';

  @override
  String get passwordNeedsMix =>
      'Usa lettere minuscole e maiuscole e una cifra.';

  @override
  String get reqLength => 'Almeno 8 caratteri';

  @override
  String get reqLower => 'Una minuscola';

  @override
  String get reqUpper => 'Una maiuscola';

  @override
  String get reqDigit => 'Una cifra';

  @override
  String get reqSpecial => 'Un carattere speciale (!@#...) – facoltativo';

  @override
  String get reqOptional => 'facoltativo';

  @override
  String get passwordsDontMatch => 'Le password non coincidono.';

  @override
  String get createVault => 'Crea';

  @override
  String get unlock => 'Apri';

  @override
  String get wrongPassword => 'Password principale errata.';

  @override
  String lockedOut(int seconds) {
    return 'Troppi tentativi. Riprova tra $seconds secondi.';
  }

  @override
  String get enableBiometricsQ => 'Attivare lo sblocco biometrico?';

  @override
  String get enable => 'Attiva';

  @override
  String get notNow => 'Non ora';

  @override
  String get biometricReason => 'Sblocca MÜHÜR';

  @override
  String get lockNow => 'Blocca';

  @override
  String get all => 'Tutte';

  @override
  String get noEntries => 'Ancora nessuna voce';

  @override
  String get searchHint => 'Cerca titolo, dominio, tag';

  @override
  String get addEntry => 'Nuova voce';

  @override
  String get editEntry => 'Modifica voce';

  @override
  String get title => 'Titolo';

  @override
  String get category => 'Categoria';

  @override
  String get domain => 'Dominio (es. example.com)';

  @override
  String get tags => 'Tag';

  @override
  String get fields => 'Campi';

  @override
  String get addField => 'Nuovo campo';

  @override
  String get typeText => 'Testo';

  @override
  String get sensitive => 'Nascondi valore';

  @override
  String get save => 'Salva';

  @override
  String get delete => 'Elimina';

  @override
  String get moveToTrash => 'Nel cestino';

  @override
  String get trash => 'Cestino';

  @override
  String get trashKeepFor => 'Conserva nel cestino per';

  @override
  String get trashHint =>
      'Le voci eliminate restano cifrate nel cestino e possono essere ripristinate. Vengono eliminate definitivamente dopo questo numero di giorni, al successivo sblocco della cassaforte. Ridurre il periodo rimuove anche le voci più vecchie dal cestino. Svuotare il cestino è irreversibile.';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get openTrash => 'Cestino';

  @override
  String get trashEmpty => 'Il cestino è vuoto.';

  @override
  String get restore => 'Ripristina';

  @override
  String get deleteForever => 'Cancella';

  @override
  String get deleteForeverConfirm =>
      'Eliminare definitivamente questa voce? L\'azione è irreversibile.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni rimasti',
      one: '1 giorno rimasto',
    );
    return '$_temp0';
  }

  @override
  String get emptyTrashNow => 'Svuota';

  @override
  String emptyTrashConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voci',
      one: '1 voce',
    );
    return 'Eliminare definitivamente $_temp0 dal cestino? L\'azione è irreversibile.';
  }

  @override
  String get cancel => 'Annulla';

  @override
  String get deleteConfirm =>
      'Spostare questa voce nel cestino? Potrai ripristinarla finché il cestino non viene svuotato.';

  @override
  String get titleRequired => 'Il titolo è obbligatorio.';

  @override
  String get fieldUsername => 'Nome utente';

  @override
  String get fieldPassword => 'Password';

  @override
  String get fieldIban => 'IBAN';

  @override
  String get fieldNote => 'Note';

  @override
  String get copy => 'Copia';

  @override
  String get settings => 'Impostazioni';

  @override
  String get settingsSecurity => 'Sicurezza';

  @override
  String get settingsBackup => 'Backup';

  @override
  String get settingsGeneral => 'Generali';

  @override
  String get settingsAbout => 'Info';

  @override
  String get autoLock => 'Blocco automatico';

  @override
  String get immediately => 'Subito';

  @override
  String get copyTimer => 'Timer copia';

  @override
  String get copyTimerHint =>
      'I dati copiati vengono cancellati dagli appunti dopo questo tempo e la cassaforte resta sbloccata fino ad allora.';

  @override
  String secondsShort(int seconds) {
    return '$seconds s';
  }

  @override
  String get biometricUnlock => 'Biometria';

  @override
  String get generator => 'Generatore';

  @override
  String get generate => 'Genera';

  @override
  String get length => 'Lunghezza';

  @override
  String get lowercase => 'Minuscole (a-z)';

  @override
  String get uppercase => 'Maiuscole (A-Z)';

  @override
  String get digits => 'Cifre (0-9)';

  @override
  String get symbols => 'Simboli (!@#...)';

  @override
  String get avoidAmbiguous => 'Senza caratteri simili (O/0, l/1)';

  @override
  String get regenerate => 'Nuova';

  @override
  String get usePassword => 'Usa';

  @override
  String get strengthWeak => 'Debole';

  @override
  String get strengthFair => 'Discreta';

  @override
  String get strengthGood => 'Buona';

  @override
  String get strengthStrong => 'Forte';

  @override
  String get scan => 'Scansiona';

  @override
  String get scanHint =>
      'Tieni la fotocamera ferma sopra il testo. In modalità IBAN viene rilevato automaticamente.';

  @override
  String get scanning => 'Scansione...';

  @override
  String get ibanCorrected =>
      'Forse corretto dopo un errore OCR. Controlla con attenzione.';

  @override
  String get cameraError =>
      'Fotocamera non disponibile. Controlla l\'autorizzazione della fotocamera.';

  @override
  String get editBeforeUse => 'Controlla e modifica';

  @override
  String get useValue => 'Usa';

  @override
  String get scanIsThis => 'È questo?';

  @override
  String get scanNo => 'No';

  @override
  String get scanYes => 'Sì';

  @override
  String get brandName => 'MÜHÜR';

  @override
  String get brandSubtitle => 'Gestore di password';

  @override
  String get tagline =>
      'SIGILLA i tuoi dati digitali.\nNessun server. Solo tu e i tuoi dati.\nMÜHÜR: il lucchetto più sicuro per la tua memoria digitale.';

  @override
  String get login => 'ENTRA';

  @override
  String get infoTitle => 'Info su MÜHÜR';

  @override
  String get infoBody =>
      'MÜHÜR conserva le tue password cifrate solo su questo dispositivo. Nessun account, nessun server.\n\nLa password principale non può essere recuperata. Se la dimentichi, i tuoi dati non potranno essere aperti: conserva quindi un backup cifrato.';

  @override
  String get understandNoRecovery =>
      'Ho capito che una password principale dimenticata non può essere recuperata.';

  @override
  String get close => 'Chiudi';

  @override
  String get language => 'Lingua';

  @override
  String get languageSystem => 'Lingua di sistema';

  @override
  String get sectionLanguage => 'LINGUA';

  @override
  String get sectionExperience => 'ESPERIENZA';

  @override
  String get sectionAppearance => 'ASPETTO';

  @override
  String get panelDarkness => 'Opacità pannelli';

  @override
  String get panelDarknessDesc =>
      'Rende pannelli e schede più o meno trasparenti';

  @override
  String get backgroundTitle => 'Sfondo';

  @override
  String get backgroundDim => 'Oscuramento';

  @override
  String get backgroundDimDesc =>
      'Rende l\'immagine di sfondo più scura o più chiara';

  @override
  String get bgBronze => 'Bronzo';

  @override
  String get bgEmber => 'Brace';

  @override
  String get bgSapphire => 'Zaffiro';

  @override
  String get bgObsidian => 'Ossidiana';

  @override
  String get bgLumen => 'Lumen';

  @override
  String get smartGuide => 'Suggerimenti';

  @override
  String get smartGuideDesc =>
      'Mostra brevi suggerimenti la prima volta che usi una funzione';

  @override
  String get haptics => 'Vibrazione';

  @override
  String get hapticsDesc =>
      'Breve vibrazione allo sblocco con impronta e durante la copia';

  @override
  String get reduceAnimations => 'Senza animazioni';

  @override
  String get reduceAnimationsDesc =>
      'Disattiva tutte le animazioni dell\'app: il movimento e il bagliore dell\'icona di aiuto, il menu di aiuto, le transizioni di pagina, le finestre di dialogo e la linea dello scanner. Utile sui dispositivi più lenti e per chi è sensibile al movimento.';

  @override
  String get resetTips => 'Ripristina suggerimenti';

  @override
  String get resetTipsDesc =>
      'Mostra di nuovo l\'animazione di aiuto e tutti i suggerimenti';

  @override
  String get tipsResetDone => 'I suggerimenti verranno mostrati di nuovo';

  @override
  String get tipLongPress =>
      'Suggerimento: tieni premuta una voce per selezionarla, poi eliminane più di una insieme.';

  @override
  String get statTotal => 'Totale';

  @override
  String get statReused => 'Riusate';

  @override
  String get planFree => 'GRATIS';

  @override
  String get screenshotAllow => 'Consenti screenshot';

  @override
  String get screenshotAllowHint =>
      'La protezione dello schermo viene disattivata per il tempo impostato qui sotto, poi si riattiva automaticamente.';

  @override
  String get backupSection => 'BACKUP CIFRATO';

  @override
  String get backupExport => 'Crea backup';

  @override
  String get backupExportDesc =>
      'Salva tutte le voci, cestino compreso, in un file protetto da una password di backup. Conserva il file in un posto sicuro.';

  @override
  String get backupImport => 'Ripristina';

  @override
  String get backupImportDesc =>
      'Aggiunge le voci da un file di backup. Le voci esistenti non vengono mai sovrascritte né eliminate.';

  @override
  String get backupPasswordTitle => 'Password del backup';

  @override
  String get backupPasswordInfo =>
      'Questa password protegge il file di backup. Può essere diversa dalla password principale. Se la dimentichi, il backup non potrà essere aperto.';

  @override
  String get backupEnterPassword => 'Inserisci la password del backup';

  @override
  String get backupContinue => 'Avanti';

  @override
  String get backupSaved => 'Backup salvato';

  @override
  String get backupFailed => 'Impossibile creare il backup';

  @override
  String backupRestored(int added, int skipped) {
    return '$added aggiunte, $skipped già presenti';
  }

  @override
  String get backupWrongPassword => 'Password del backup errata';

  @override
  String get backupInvalidFile => 'Questo non è un file di backup MÜHÜR valido';

  @override
  String get backupReminderTitle => 'Promemoria backup';

  @override
  String get backupReminderDesc =>
      'Te lo ricorda nella schermata iniziale quando l\'ultimo backup è più vecchio di così. Imposta 0 per disattivarlo.';

  @override
  String get backupReminderOff => 'Off';

  @override
  String get backupReminderNever =>
      'Non hai ancora fatto un backup. Fallo ora per non perdere le tue password.';

  @override
  String backupReminderAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Il tuo ultimo backup risale a $days giorni fa.',
      one: 'Il tuo ultimo backup risale a 1 giorno fa.',
    );
    return '$_temp0';
  }

  @override
  String get backupReminderNow => 'Backup';

  @override
  String get backupReminderLater => 'Più tardi';

  @override
  String get statusScreenOn =>
      'Protezione schermo attiva: screenshot e registrazione schermo bloccati';

  @override
  String get statusScreenOff =>
      'Protezione schermo disattivata per ora: screenshot consentiti';

  @override
  String get statusBackupNever =>
      'Nessun backup. Creane uno in Impostazioni > Backup';

  @override
  String statusBackupOk(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ultimo backup: $days giorni fa',
      one: 'Ultimo backup: ieri',
      zero: 'Backup fatto oggi',
    );
    return '$_temp0';
  }

  @override
  String statusBackupOverdue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Backup in ritardo: l\'ultimo risale a $days giorni fa',
      one: 'Backup in ritardo: l\'ultimo risale a 1 giorno fa',
    );
    return '$_temp0';
  }

  @override
  String statusTrash(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voci nel cestino',
      one: '1 voce nel cestino',
      zero: 'Cestino vuoto',
    );
    return '$_temp0';
  }

  @override
  String get statusBiometricOn => 'Sblocco biometrico attivo';

  @override
  String get statusBiometricOff =>
      'Sblocco biometrico disattivato (tocca per configurarlo)';

  @override
  String get helpStatusScreen =>
      'Icona scudo: protezione schermo (verde = attiva, sbiadita = disattivata)';

  @override
  String get helpStatusBackup =>
      'Icona backup: stato del backup (verde = recente, sbiadita = da fare)';

  @override
  String get helpStatusTrash =>
      'Icona cestino: voci eliminate (numero = voci in attesa, tocca per aprire)';

  @override
  String get helpStatusBiometric =>
      'Icona impronta: sblocco biometrico (verde = attivo, tocca per cambiare)';

  @override
  String get helpTitle => 'Aiuto';

  @override
  String get helpMenuTitle => 'Come si usa?';

  @override
  String get helpAdd => 'Pulsante +: aggiungi una voce';

  @override
  String get helpTap => 'Tocca una scheda: vedi i dettagli';

  @override
  String get helpLongPress => 'Pressione lunga: seleziona ed elimina';

  @override
  String get helpSearch => 'Ricerca: trova in fretta';

  @override
  String get helpCategories => 'Categorie: filtra le voci';

  @override
  String get helpLock => 'Icona lucchetto: blocca subito la cassaforte';

  @override
  String get helpSettings => 'Impostazioni: backup, blocco automatico e altro';

  @override
  String get helpStats => 'Pannello in basso: riepilogo della cassaforte';

  @override
  String deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spostare le $count voci selezionate nel cestino?',
      one: 'Spostare la voce selezionata nel cestino?',
    );
    return '$_temp0';
  }

  @override
  String get fcBankName => 'Nome banca';

  @override
  String get fcInternetBankingPassword => 'Password home banking';

  @override
  String get fcCardPin => 'PIN carta';

  @override
  String get fcCardNumber => 'N. carta';

  @override
  String get fcExpiryDate => 'Scadenza';

  @override
  String get fcCvv => 'CVV / CVC';

  @override
  String get fcCustomerServiceNo => 'N. assistenza';

  @override
  String get fcCustomerNoTc => 'N. cliente / ID';

  @override
  String get fcAccountType => 'Tipo di conto';

  @override
  String get fcPhoneBankingPassword => 'Password telefono';

  @override
  String get fcSwiftBic => 'SWIFT / BIC';

  @override
  String get fcCardStatementDate => 'Estratto / Scadenza';

  @override
  String get fcAccountTitle => 'Intestatario';

  @override
  String get fcEmailAddress => 'Indirizzo email';

  @override
  String get fcRecoveryEmail => 'Email di recupero';

  @override
  String get fcRecoveryPhone => 'Telefono di recupero';

  @override
  String get fc2faBackupCodes => '2FA / Codici di backup';

  @override
  String get fcSecurityQA => 'Domanda di sicurezza';

  @override
  String get fcPasswordChangeDate => 'Password cambiata';

  @override
  String get fcPlatformTitle => 'Piattaforma / Titolo';

  @override
  String get fcUsernameProfileId => 'Utente / ID profilo';

  @override
  String get fcRegisteredEmail => 'Email registrata';

  @override
  String get fcRegisteredPhone => 'Telefono registrato';

  @override
  String get fcProfileUrl => 'URL profilo';

  @override
  String get fcAccountTypeStatus => 'Tipo / Stato account';

  @override
  String get fcLinkedMainAccount => 'Account collegato';

  @override
  String get fc2faSecretKey => 'Chiave segreta 2FA';

  @override
  String get fcServiceName => 'Ente';

  @override
  String get fcCompanyName => 'Nome azienda';

  @override
  String get fcCorporateUserId => 'Utente / ID aziendale';

  @override
  String get fcPanelUrl => 'URL pannello';

  @override
  String get fcDepartmentPosition => 'Reparto / Ruolo';

  @override
  String get fcLicenseCode => 'Cliente / Licenza';

  @override
  String get fcSupportContact => 'Contatto assistenza';

  @override
  String get fcSiteName => 'Nome sito';

  @override
  String get fcWebAddress => 'URL sito';

  @override
  String get fcUsernameEmail => 'Utente / Email';

  @override
  String get pickFieldTitle => 'Scegli un campo';

  @override
  String get generatorSettings => 'Impostazioni generatore';

  @override
  String get saveAndExit => 'Salva ed esci';

  @override
  String get customField => 'Campo personalizzato';

  @override
  String get customFieldName => 'Nome campo';

  @override
  String get customFieldType => 'Tipo campo';

  @override
  String get customTypeText => 'Testo';

  @override
  String get customTypeNote => 'Nota';

  @override
  String get customTypePassword => 'Password';

  @override
  String get customTypeDate => 'Data';

  @override
  String get customTypePhone => 'Telefono';

  @override
  String get orphanVaultTitle => 'Trovata una vecchia cassaforte';

  @override
  String get orphanVaultBody =>
      'Su questo dispositivo c\'è un vecchio file della cassaforte, ma le sue chiavi non sono leggibili e non può essere aperto. Se continui, quei vecchi dati verranno eliminati. Se hai un backup, crea una nuova cassaforte e poi ripristinalo.';

  @override
  String get orphanVaultReplace => 'Elimina e continua';

  @override
  String get forgotOldPassword => 'Non ricordo la password attuale';

  @override
  String get useCurrentPassword => 'Usa invece la password attuale';

  @override
  String get forgotPasswordBioHint =>
      'Conferma con l\'impronta per impostare una nuova password principale. Le tue voci restano invariate.';

  @override
  String get bioConfirmFailed =>
      'Conferma biometrica non riuscita o annullata.';

  @override
  String get biometricChangedBody =>
      'Le impostazioni di impronta o volto sono cambiate, quindi per sicurezza l\'accesso biometrico è stato disattivato.';

  @override
  String get limitReachedTitle => 'Limite gratuito raggiunto';

  @override
  String limitReachedBody(int count) {
    return 'La versione gratuita consente fino a $count voci per categoria. Elimina una voce o passa a Pro per voci illimitate.';
  }

  @override
  String get scanLimitTitle => 'Scansioni gratuite esaurite';

  @override
  String scanLimitBody(int count) {
    return 'Hai usato le tue $count scansioni gratuite. Passa a Pro per scansioni illimitate.';
  }

  @override
  String backupRestoreLimited(int added, int limited) {
    return '$added aggiunte, $limited non ripristinate (limite gratuito raggiunto). Il file di backup non è cambiato.';
  }

  @override
  String get aboutProtectionTitle => 'Come sono protetti i tuoi dati';

  @override
  String get aboutProtectionBody =>
      'Tutto ciò che salvi è protetto da una crittografia robusta su questo telefono. Solo la tua password principale può aprirlo: non viene salvata da nessuna parte, nemmeno da MÜHÜR. Senza di essa i dati sono illeggibili.';

  @override
  String get aboutOfflineTitle => 'Funziona offline';

  @override
  String get aboutOfflineBody =>
      'MÜHÜR non si collega mai a Internet. Niente account, niente server, niente cloud. Le tue password restano su questo telefono, a meno che non le esporti tu stesso, come backup cifrato o come file Excel.';

  @override
  String get aboutRights => 'Tutti i diritti riservati.';

  @override
  String statusClipboard(int seconds) {
    return 'Gli appunti verranno cancellati tra $seconds s. Tocca per cancellarli ora.';
  }

  @override
  String get helpStatusClipboard =>
      'Icona appunti: valore copiato (numero = secondi alla cancellazione, tocca per cancellare ora)';

  @override
  String aboutVersionLine(String version) {
    return 'Versione $version';
  }

  @override
  String get aboutReleaseNotes => 'Note di versione';

  @override
  String get aboutHowTitle => 'Come funziona';

  @override
  String get aboutStoryTitle => 'La storia di MÜHÜR';

  @override
  String get aboutDeveloperTitle => 'Chi c\'è dietro MÜHÜR';

  @override
  String get aboutPrivacySection => 'INFORMATIVA SULLA PRIVACY';

  @override
  String get aboutPermissionsTitle => 'Autorizzazioni e dati';

  @override
  String get aboutSupportSection => 'SUPPORTO';

  @override
  String get aboutRate => 'Valuta su Google Play';

  @override
  String get aboutRateDesc =>
      'Lascia un voto o una recensione nella pagina dello Store';

  @override
  String get aboutInBrief => 'In breve';

  @override
  String get aboutTechnical => 'Dettagli tecnici';

  @override
  String get aboutProtectionTech =>
      '• La cassaforte è cifrata con una chiave casuale a 256 bit. Questa chiave è sigillata con AES-256-GCM usando una chiave derivata dalla password principale con Argon2id (32 MiB di memoria, 3 passaggi). I parametri di derivazione sono legati al sigillo: ogni manomissione viene rilevata.\n• Il database è cifrato con SQLCipher; la sua chiave deriva da quella della cassaforte tramite HKDF-SHA256.\n• I campi sensibili sono cifrati una seconda volta con AES-256-GCM e legati alla loro voce e al loro campo.\n• Dopo 5 password errate l\'app attende 30 secondi, raddoppiando ogni volta fino a 1 ora. Cambiare l\'ora del telefono non accorcia l\'attesa.\n• Lo sblocco biometrico accetta solo biometria forte (classe 3) e si disattiva se viene aggiunta una nuova impronta o un nuovo volto. Sulla maggior parte dei telefoni il riconoscimento del volto non raggiunge questo livello, quindi di solito si può usare solo l\'impronta.\n• Screenshot e registrazioni dello schermo sono bloccati, la cassaforte si blocca quando esci dall\'app e i valori copiati sono contrassegnati come sensibili e cancellati automaticamente.';

  @override
  String get aboutOfflineTech =>
      '• La versione pubblicata dell\'app non ha autorizzazioni Internet o di rete; vengono rimosse anche se una libreria le richiede.\n• Il backup nel cloud e il trasferimento su un altro dispositivo sono disattivati: i dati dell\'app non vengono copiati fuori dal telefono.\n• Il riconoscimento del testo usa un modello incluso nell\'app e funziona sul telefono; le immagini della fotocamera sono elaborate in memoria e mai salvate.\n• I dati lasciano il telefono solo se li esporti tu: come file di backup cifrato o come file Excel non cifrato, la cui sicurezza è una tua responsabilità.';

  @override
  String get aboutPermissionsBody =>
      'MÜHÜR non raccoglie dati personali, non mostra pubblicità, non usa strumenti di analisi e non condivide nulla con nessuno. Chiede solo la fotocamera (per scansionare testo) e la biometria (per sbloccare). Gli abbonamenti sono gestiti da Google Play; l\'app non vede mai i tuoi dati di pagamento. Disinstallando l\'app ne elimini tutti i dati. Prima puoi esportare le tue voci in Excel; la sicurezza di quel file è una tua responsabilità.';

  @override
  String get aboutPermissionsTech =>
      '• Fotocamera: usata solo quando lo scanner è aperto; non vengono salvate foto né registrato audio.\n• Biometria: impronta o volto sono verificati dalla finestra di sistema del telefono; MÜHÜR non riceve mai questi dati.\n• File: accesso solo quando scegli dove salvare o aprire un backup o un file Excel.\n• Nessun account, nessun server, nessun identificativo di tracciamento o pubblicitario.\n• Il download e l\'acquisto di un abbonamento sono gestiti da Google Play secondo l\'informativa sulla privacy di Google.';

  @override
  String get how1T => 'Cassaforte e password principale';

  @override
  String get how1B =>
      'Tutto è conservato in una cassaforte cifrata su questo telefono. Solo la password principale la apre. Non è recuperabile: scegline una che ricorderai e fai un backup.';

  @override
  String get how2T => 'Voci e categorie';

  @override
  String get how2B =>
      'Le categorie sono fisse: Banche, Siti web, Email, Social, Lavoro e Altro. Quando aggiungi una voce con il pulsante +, ne scegli la categoria, che porta con sé i campi adatti. Non puoi creare nuove categorie, ma con «Nuovo campo» puoi aggiungere campi a una voce: scegline uno dall\'elenco o crea un «Campo personalizzato» con il nome che preferisci.';

  @override
  String get how3T => 'Copiare in sicurezza';

  @override
  String get how3B =>
      'Tocca un campo per copiarlo. Gli appunti si svuotano da soli dopo il tempo impostato. L\'icona nella schermata principale mostra il conto alla rovescia; toccala per svuotarli subito.';

  @override
  String get how4T => 'Scansione con la fotocamera';

  @override
  String get how4B =>
      'Inquadra una carta o un documento per leggere un IBAN o del testo invece di digitarlo. Controlla il risultato prima di salvare.';

  @override
  String get how5T => 'Cestino';

  @override
  String get how5B =>
      'Le voci eliminate restano cifrate nel cestino e possono essere ripristinate fino alla fine del periodo impostato.';

  @override
  String get how6T => 'Backup e ripristino';

  @override
  String get how6B =>
      'Crea un file di backup cifrato con una sua password e conservalo in un posto sicuro. Il ripristino aggiunge soltanto voci; quelle esistenti non vengono mai sovrascritte.';

  @override
  String get how7T => 'Blocco e biometria';

  @override
  String get how7B =>
      'La cassaforte si blocca appena esci dall\'app. Attiva la biometria per aprirla con l\'impronta (o con il volto sui telefoni compatibili).';

  @override
  String get storyBody =>
      'Ogni grande invenzione nasce dal tentativo di risolvere un piccolo problema della propria vita. La storia di MÜHÜR è proprio questa: un viaggio sincero ma deciso, nato da una memoria che si perde nel caos del mondo digitale e dall\'istinto di proteggere ciò che è nostro.\n\nTutto è cominciato con quella fastidiosa pausa causata da una sola password dimenticata. Ho progettato MÜHÜR come un rifugio personale che funziona solo sul mio dispositivo, senza dipendere dai server cloud di altri. Col tempo ho capito che anche altri volevano riavere la propria privacy digitale.\n\nOggi MÜHÜR è per chiunque voglia tenere i propri dati completamente sotto il proprio controllo, senza affidarli a nessun server.\n\nSigilla il lucchetto più sicuro della tua memoria digitale.';

  @override
  String get devBody =>
      'MÜHÜR è un progetto indipendente di UEK DESIGNER, progettato e sviluppato in Turchia. Grazie per usare MÜHÜR.';

  @override
  String get rn100 =>
      '• Prima versione.\n• Cassaforte cifrata sul telefono, aperta con una password principale (Argon2id + AES-256).\n• Campi pronti per banche, siti web, email, social e account di lavoro.\n• Generatore di password con indicatore di robustezza.\n• Scansione di IBAN e testo con la fotocamera.\n• Sblocco con impronta (e volto sui telefoni compatibili).\n• Backup e ripristino cifrati.\n• Esportazione in Excel (non cifrata, sotto la tua responsabilità).\n• Cestino con pulizia automatica.\n• Riepilogo della cassaforte con le password riutilizzate.\n• Codici di verifica in due passaggi, aggiunti tramite codice QR.\n• Cronologia password e salute della cassaforte.\n• Prova gratuita di Pro per 14 giorni, senza carta.\n• Blocco automatico, protezione dello schermo e conto alla rovescia degli appunti.\n• Funziona completamente offline.\n• 18 lingue.';

  @override
  String get excelExport => 'Esporta in Excel';

  @override
  String get excelExportDesc =>
      'File .xlsx non cifrato delle tue voci, ad esempio prima di disinstallare l\'app';

  @override
  String get excelExportWarnTitle => 'Esportazione non cifrata';

  @override
  String get excelExportWarn =>
      'Il file Excel NON è cifrato. Chiunque ottenga il file può leggere tutte le tue password. Dove lo conservi, con chi lo condividi e la sua eliminazione sono interamente sotto la tua responsabilità. Le voci nel cestino non sono incluse.';

  @override
  String get excelExportAgree =>
      'Ho capito: la sicurezza del file è una mia responsabilità.';

  @override
  String get excelExportSaved =>
      'File Excel salvato. Eliminalo quando non ti serve più.';

  @override
  String get excelExportFailed => 'Impossibile creare il file Excel.';

  @override
  String get excelColDomain => 'Dominio';

  @override
  String get excelColUpdated => 'Ultima modifica';

  @override
  String get how8T => 'Esportare in Excel';

  @override
  String get how8B =>
      '«Esporta in Excel», nelle impostazioni di backup, scrive tutte le tue voci (escluso il cestino) in un file .xlsx, con un foglio per categoria. Il file non è cifrato: confermi con la password principale e accetti che la sua sicurezza sia una tua responsabilità. Eliminalo quando non ti serve più.';

  @override
  String get proFeatureTitle => 'Funzione Pro';

  @override
  String get proFieldsBody =>
      'Aggiungere campi extra a una voce è una funzione Pro. I campi già aggiunti restano e si possono ancora modificare.';

  @override
  String get proBiometricBody =>
      'Lo sblocco con impronta è una funzione Pro. Puoi sempre sbloccare con la password principale.';

  @override
  String get proBackgroundsBody =>
      'Gli sfondi aggiuntivi sono una funzione Pro. Lo sfondo predefinito è sempre disponibile.';

  @override
  String bioGraceWarn(String days) {
    return 'Lo sblocco con impronta resta attivo ancora per $days, poi si disattiva. Assicurati di ricordare la password principale. Se l\'hai dimenticata, impostane una nuova con l\'impronta in Impostazioni, da «Cambia password principale».';
  }

  @override
  String get genNewPassword => 'Genera nuova password';

  @override
  String fieldRemoved(String label) {
    return 'Campo «$label» rimosso';
  }

  @override
  String get undo => 'Annulla';

  @override
  String get proStatusActive => 'Il tuo abbonamento Pro è attivo';

  @override
  String proStatusTrial(String days) {
    return 'Prova gratuita: ancora $days';
  }

  @override
  String get proStatusFree => 'Piano gratuito';

  @override
  String get proTrialInfo =>
      'Alla fine della prova passi automaticamente al piano gratuito. Nessuna carta richiesta e nulla viene eliminato.';

  @override
  String get proFeatEntries => 'Voci illimitate';

  @override
  String get proFeatEntriesDesc => 'Gratis: 3 per categoria';

  @override
  String get proFeatScan => 'Scansioni illimitate con la fotocamera';

  @override
  String get proFeatScanDesc =>
      'Carte, IBAN, QR, note e altro · piano gratuito: 3 scansioni';

  @override
  String get proFeatFields => 'Campi extra e personalizzati';

  @override
  String get proFeatFieldsDesc =>
      'Aggiungi a una voce tutti i campi che ti servono';

  @override
  String get proFeatBio => 'Sblocco con impronta';

  @override
  String get proFeatBioDesc => 'Apri la cassaforte con un tocco';

  @override
  String get proFeatBg => 'Tutti gli sfondi';

  @override
  String get proFeatBgDesc => 'Tutti e 5 gli sfondi';

  @override
  String get proFeatHealth => 'Salute della cassaforte';

  @override
  String get proFeatHealthDesc =>
      'Scopri quali password sono deboli o riutilizzate e apri subito la voce';

  @override
  String get proFeatTotp => 'Codici di verifica in due passaggi';

  @override
  String get proFeatTotpDesc => 'Codici generati offline nella cassaforte';

  @override
  String get proFeatHistory => 'Cronologia password';

  @override
  String get proFeatHistoryDesc =>
      'Le vecchie password restano salvate per poterle rivedere';

  @override
  String get proYearly => 'Annuale';

  @override
  String get proMonthly => 'Mensile';

  @override
  String get proPerYear => '/ anno';

  @override
  String get proPerMonth => '/ mese';

  @override
  String get proBestValue => 'Il più conveniente';

  @override
  String get proSubscribe => 'Abbonati';

  @override
  String get proRestore => 'Ripristina acquisto';

  @override
  String get proManage => 'Gestisci abbonamento';

  @override
  String get proFinePrint =>
      'Il pagamento avviene tramite Google Play. L\'abbonamento si rinnova automaticamente finché non lo annulli, in qualsiasi momento, da Google Play. Se l\'abbonamento termina, le tue voci non vengono eliminate.';

  @override
  String get proComingSoon =>
      'Gli acquisti saranno disponibili quando MÜHÜR sarà pubblicato su Google Play.';

  @override
  String get proSeePlans => 'Scopri Pro';

  @override
  String get proHealthBody =>
      'Vedere quali voci hanno password deboli o riutilizzate è una funzione Pro. I totali sono sempre visibili.';

  @override
  String get healthWeakHint =>
      'Corte o facili da indovinare. Sostituiscile con il generatore di password.';

  @override
  String get healthReusedHint =>
      'La stessa password è usata in più voci. Se una viene violata, anche le altre sono a rischio.';

  @override
  String get healthFairHint =>
      'Accettabili, ma potrebbero essere più lunghe e varie.';

  @override
  String get healthAllGood =>
      'Nessuna password debole o riutilizzata. La tua cassaforte è in buona salute.';

  @override
  String get proHistoryBody =>
      'Vedere i valori precedenti di una password è una funzione Pro. Le password che modifichi con Pro vengono conservate qui.';

  @override
  String get historyEmpty =>
      'Questa password non è ancora stata modificata. Quando la cambi, il valore precedente compare qui.';

  @override
  String get historyNote =>
      'Per ogni campo password vengono conservati gli ultimi 10 valori, cifrati come il resto della cassaforte. La cronologia non è inclusa nei backup.';

  @override
  String get historyClearQ =>
      'Tocca di nuovo Elimina per cancellare la cronologia di questo campo.';

  @override
  String get totpHint => 'Chiave di configurazione o link otpauth://';

  @override
  String get totpInvalid =>
      'Questa chiave non è valida. Incolla la chiave di configurazione fornita dal sito.';

  @override
  String get qrScan => 'Scansiona codice QR';

  @override
  String get qrScanHint =>
      'Inquadra il codice QR che il sito mostra quando configuri la verifica in due passaggi.';

  @override
  String get qrNot2fa =>
      'Questo codice QR non è un codice di configurazione 2FA.';

  @override
  String get qrMigration =>
      'Questo è un codice di trasferimento di Google Authenticator. Scansiona invece il codice QR di configurazione di ciascun sito.';

  @override
  String get totpEmpty =>
      'Nessuna chiave per ora. Scansiona il codice QR per aggiungerla.';

  @override
  String get how9T => 'Verifica in due passaggi (2FA)';

  @override
  String get how9B =>
      'In una voce, tocca «Nuovo campo» e scegli «Chiave segreta 2FA». Scansiona con l\'icona accanto al campo il codice QR che il sito mostra durante la configurazione della 2FA, oppure incolla la chiave di configurazione. Se salvi il campo vuoto, resta nei dettagli della voce e puoi scansionare il codice QR da lì. I dettagli mostrano un codice di 6 cifre e il tempo rimanente; copialo e inseriscilo nel sito. I codici vengono generati offline in base all\'orologio del telefono: se l\'ora è sbagliata, i codici non funzionano. I codici esistenti continuano a funzionare anche dopo la fine di Pro.';

  @override
  String get how10T => 'Cronologia password e salute della cassaforte';

  @override
  String get how10B =>
      'Con Pro, quando cambi una password la precedente viene conservata cifrata; l\'icona della cronologia nei dettagli della voce mostra le ultime 10. L\'icona a scudo nel pannello di riepilogo della schermata principale apre la salute della cassaforte: vengono elencate le password deboli e riutilizzate, e toccandone una si apre la voce.';

  @override
  String get how11T => 'Pro e la prova gratuita';

  @override
  String get how11B =>
      'Dopo la prima configurazione, tutte le funzioni Pro sono gratuite per 14 giorni, senza carta. Alla fine della prova passi al piano gratuito: fino a 3 voci per categoria e 3 scansioni con la fotocamera. Non viene eliminato nulla, i codici 2FA esistenti continuano a funzionare e lo sblocco con impronta resta attivo per altri 7 giorni. Riconosci le funzioni Pro dalla piccola etichetta PRO nell\'angolo.';

  @override
  String get showValue => 'Mostra';

  @override
  String get hideValue => 'Nascondi';

  @override
  String get favoriteAdd => 'Aggiungi ai preferiti';

  @override
  String get favoriteRemove => 'Rimuovi dai preferiti';

  @override
  String get proRedeem => 'Riscatta codice regalo';

  @override
  String get proThanks => 'Grazie! MÜHÜR Pro è attivo.';

  @override
  String get proPending =>
      'Il pagamento è in attesa. Pro si attiverà da solo al termine.';

  @override
  String get proBuyError =>
      'Impossibile completare l\'acquisto. Riprova più tardi.';

  @override
  String get proRestoreDone => 'MÜHÜR Pro è attivo.';

  @override
  String get proRestoreNone =>
      'Nessun Pro attivo trovato su questo account Google.';

  @override
  String get proStoreUnavailable =>
      'Impossibile raggiungere Google Play. Verifica che il Play Store sia installato e di aver effettuato l\'accesso.';

  @override
  String proStatusGift(String days) {
    return 'Pro in regalo: $days rimanenti';
  }

  @override
  String get proStatusGiftLife => 'Pro in regalo: senza scadenza';

  @override
  String get scanCodesTitle => 'Scansiona codici di backup';

  @override
  String get scanCodesHint =>
      'Inquadra l\'elenco dei codici di backup fornito dal sito. I codici letti si raccolgono qui; conferma quando ci sono tutti.';

  @override
  String scanCodesCount(int count) {
    return 'Codici letti: $count';
  }

  @override
  String get scanCodesClear => 'Svuota elenco';

  @override
  String get totpRemoveTitle => 'Eliminare la chiave 2FA?';

  @override
  String get totpRemoveBody =>
      'Se la verifica in due passaggi è ancora attiva sul sito, senza questa chiave potresti non riuscire ad accedere a quell\'account. Disattivala prima sul sito o assicurati di aver salvato i codici di backup.';

  @override
  String get proBannerTrial => 'Continua dopo la prova';

  @override
  String get proBannerFree => 'Tutte le funzioni, senza limiti';

  @override
  String proBannerPrice(String yearly, String month) {
    return '$yearly all\'anno · $month al mese';
  }

  @override
  String get aboutPolicyLink => 'Informativa sulla privacy (pagina web)';

  @override
  String get aboutTermsLink => 'Termini di utilizzo (pagina web)';

  @override
  String get scanNoteTitle => 'Scansiona testo';

  @override
  String get scanNoteHint =>
      'Muovi lentamente la fotocamera sul testo, dall\'alto verso il basso. Le righe lette si raccolgono qui; conferma quando hai finito.';

  @override
  String scanNoteCount(int count) {
    return 'Righe lette: $count';
  }

  @override
  String whatsNewTitle(String version) {
    return 'Novità · $version';
  }

  @override
  String get rn101 =>
      '• Scansione intelligente: numero di carta, data di scadenza, CVV, telefono, e-mail, indirizzo web, SWIFT e numero cliente vengono letti correttamente con la fotocamera.\n• Scansiona testi lunghi nelle note; puoi scansionare anche nomi delle voci ed etichette.\n• I codici regalo si aprono direttamente in Google Play.\n• Schermata Pro rinnovata con prezzi più chiari.\n• Termini di utilizzo aggiunti nella sezione Informazioni.\n• Correzioni di bug e miglioramenti.';

  @override
  String get rn102 =>
      '• Supporto per tablet e pieghevoli: sugli schermi grandi l\'app viene mostrata al centro, con larghezza da telefono.';

  @override
  String get redeemSteps =>
      'Si aprirà Google Play.\n1. Tocca la tua immagine del profilo in alto a destra.\n2. Scegli Pagamenti e abbonamenti → Utilizza codice.\n3. Inserisci il codice e conferma, poi torna su MÜHÜR; Pro si attiva da solo.';

  @override
  String get redeemOpenPlay => 'Apri Google Play';

  @override
  String get rn103 =>
      '• Riscatto dei codici regalo più semplice: vengono mostrati i passaggi e il codice si usa direttamente in Google Play.';

  @override
  String get afTitle => 'Compila con MÜHÜR';

  @override
  String get afSearch => 'Cerca voci';

  @override
  String get afMatches => 'Per questa app / sito';

  @override
  String get afAll => 'Tutte le voci';

  @override
  String get afNoLogin => 'Questa voce non ha nome utente né password.';

  @override
  String get afNoVault => 'Apri prima MÜHÜR e crea la tua cassaforte.';

  @override
  String get afProTitle => 'La compilazione automatica è una funzione Pro';

  @override
  String get afProBody =>
      'Compilare i dati di accesso nelle app e nel browser con un tocco è una funzione di MÜHÜR Pro.';

  @override
  String get afOpenApp => 'Apri MÜHÜR';

  @override
  String get afEmpty => 'La tua cassaforte non ha ancora voci.';

  @override
  String get afSettingTitle => 'Compilazione automatica';

  @override
  String get afSettingHint =>
      'Se attiva, toccando un campo di accesso nelle app e nel browser compare il suggerimento «MÜHÜR». Toccalo, sblocca la cassaforte e scegli la voce: nome utente e password vengono inseriti.\n\nIn Chrome attiva anche: Chrome → Impostazioni → Servizi di compilazione automatica → «Compila automaticamente con un altro servizio».';

  @override
  String get afSessionTitle => 'Sessione di compilazione';

  @override
  String get afSessionHint =>
      'Dopo lo sblocco con impronta, volto o password principale, MÜHÜR può compilare di nuovo per il tempo scelto senza chiedere e poi si blocca da solo. «Disattivata» chiede la verifica ogni volta. Più breve è, più è sicuro: la chiave resta solo in memoria e viene cancellata allo scadere del tempo.';

  @override
  String get afSessionOff => 'Disattivata';

  @override
  String afSessionMin(int minutes) {
    return '$minutes min';
  }

  @override
  String get proFeatAutofill => 'Compilazione automatica';

  @override
  String get proFeatAutofillDesc =>
      'Accesso con un tocco nelle app e nel browser';

  @override
  String get afSaveTitle => 'Salva in MÜHÜR';

  @override
  String afSaveUpdate(String title) {
    return 'Questo account è già salvato: $title. Aggiornare la password salvata con quella nuova?';
  }

  @override
  String get afSaveUpdateBtn => 'Aggiorna password';

  @override
  String get afSaveOrNew => 'Oppure aggiungilo come nuova voce:';

  @override
  String afSaveSame(String title) {
    return 'Questi dati sono già salvati: $title.';
  }

  @override
  String get afSaveFailed => 'Salvataggio non riuscito. Riprova.';

  @override
  String get afTotpCopied => 'Codice 2FA copiato negli appunti';

  @override
  String get rn110 =>
      '• Compilazione automatica (Pro): compila i dati di accesso nelle app e nel browser con un tocco. Per attivarla: Impostazioni → Sicurezza → Compilazione automatica.\n• Quando accedi a un account non presente in MÜHÜR ti viene chiesto «Salvare in MÜHÜR?»; se la password è cambiata, la voce si aggiorna con un tocco.\n• Se la voce ha una chiave 2FA, il codice viene copiato negli appunti durante la compilazione.\n• Finestra dei codici regalo più semplice.';

  @override
  String get trustedTitle => 'Persone di fiducia';

  @override
  String get trustedIntro =>
      'Se dimentichi la password principale, una persona cara (il partner o un figlio) può aiutarti ad aprire la cassaforte. Avvicina i due telefoni e scansiona i codici QR; non si usa Internet ed è gratis.\n\nQuesta persona deve avere una propria cassaforte MÜHÜR. Da sola non può aprire la tua cassaforte: serve anche il tuo telefono. Aggiungi solo persone di cui ti fidi completamente.\n\nVale solo su questo telefono. Se cambi telefono o reinstalli l\'app, aggiungile di nuovo.';

  @override
  String get trustedMine => 'Chi può aiutarmi';

  @override
  String get trustedNoneMine => 'Non hai ancora aggiunto nessuno.';

  @override
  String get trustedAdd => 'Aggiungi persona di fiducia';

  @override
  String get trustedTheirs => 'Chi posso aiutare';

  @override
  String get trustedNoneTheirs =>
      'Non custodisci il pezzo di recupero di nessuno.';

  @override
  String get trustedBecome => 'Diventa persona di fiducia';

  @override
  String get trustedHelp => 'Aiuta a recuperare';

  @override
  String get trustedRemove => 'Rimuovi';

  @override
  String trustedRemoveMineBody(String name) {
    return '$name non potrà più aiutarti a recuperare la cassaforte. Il pezzo sul suo telefono diventa inutile.';
  }

  @override
  String trustedRemoveTheirsBody(String name) {
    return 'Il pezzo di recupero che custodisci per $name verrà eliminato. Se $name dimentica la password, non potrai più aiutare.';
  }

  @override
  String get trustedGuardianName => 'Nome della persona di fiducia';

  @override
  String get trustedOwnerName => 'Il tuo nome, come apparirà sul suo schermo';

  @override
  String get trustedStep1 =>
      'Sul suo telefono, la persona di fiducia apre MÜHÜR → Impostazioni → Sicurezza → Persone di fiducia → “Diventa persona di fiducia” e ti mostra il codice QR. Poi scansionalo con il pulsante qui sotto.';

  @override
  String get trustedScan => 'Scansiona codice QR';

  @override
  String get trustedStep2 =>
      'Ora la persona di fiducia scansiona questo codice QR con il suo telefono. Poi sul suo schermo apparirà un codice di conferma; scansionalo con il pulsante qui sotto per finire.';

  @override
  String trustedAdded(String name) {
    return '$name ora è una persona di fiducia.';
  }

  @override
  String get trustedUnknown =>
      'Codice non riconosciuto. Assicurati di scansionare il codice QR dello schermo giusto e riprova.';

  @override
  String get trustedBecomeStep =>
      'Mostra questo codice QR alla persona che ti aggiunge come persona di fiducia. Poi ti mostrerà un codice QR; scansionalo con il pulsante qui sotto.';

  @override
  String get trustedBecomeScanHint => 'Scansiona il codice QR sul suo schermo';

  @override
  String trustedSaved(String name) {
    return 'Salvato. Se $name dimentica la password, ora puoi aiutare.';
  }

  @override
  String get trustedHelpStep1 =>
      'Sulla schermata di blocco, la persona tocca “Password dimenticata” e mostra un codice QR. Scansiona quel codice.';

  @override
  String trustedHelpConfirm(String name) {
    return '$name vuole aprire la sua cassaforte. La richiesta arriva davvero da $name, accanto a te, in questo momento? Se hai dubbi, non continuare.';
  }

  @override
  String trustedHelpStep2(String name) {
    return 'Fai scansionare questo codice QR a $name con il proprio telefono. Funziona solo su quel telefono e solo per questa richiesta.';
  }

  @override
  String get recoverTitle => 'Recupera cassaforte';

  @override
  String get recoverPick => 'Chi ti aiuterà?';

  @override
  String recoverStep1(String name) {
    return 'Sul suo telefono, $name apre MÜHÜR → Impostazioni → Sicurezza → Persone di fiducia → “Aiuta a recuperare” e scansiona questo codice QR. Poi scansiona con il pulsante qui sotto il codice QR sul suo schermo.';
  }

  @override
  String get recoverScanHint =>
      'Scansiona il codice QR della persona di fiducia';

  @override
  String get recoverFailed =>
      'Recupero non riuscito. Il codice non appartiene a questa cassaforte o è scaduto. Ricomincia.';

  @override
  String get recoverNewPassword =>
      'La cassaforte è aperta. Ora imposta una nuova password principale.';

  @override
  String get forgotPassword => 'Password dimenticata';

  @override
  String get recoverNone =>
      'MÜHÜR non conosce la tua password principale e non può reimpostarla. Su questo telefono non c\'è nessuna persona di fiducia, quindi la cassaforte non si apre senza password.\n\nSe te la ricordi, aggiungi una persona cara in Impostazioni → Sicurezza → Persone di fiducia perché non succeda di nuovo.';

  @override
  String get recoverNoneBio =>
      'Su questo telefono non c\'è nessuna persona di fiducia. Accedi con l\'impronta e imposta una nuova password in Impostazioni → Sicurezza → Cambia password principale.';

  @override
  String get rn120 =>
      '• Persone di fiducia: se dimentichi la password principale, una persona cara, come il partner o un figlio, può aiutarti ad aprire la cassaforte. Due telefoni vicini, con codici QR; senza Internet e gratis. Impostazioni → Sicurezza → Persone di fiducia.\n• Aggiunto “Password dimenticata” alla schermata di blocco.';

  @override
  String get importTitle => 'Importa da un\'altra app';

  @override
  String get importDesc =>
      'Gestore delle password di Google, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass e altri, oppure una lista dalle tue note.';

  @override
  String get importProBody =>
      'Trasferire in un colpo solo in MÜHÜR le voci da un altro gestore di password o dalla tua lista è una funzione Pro.';

  @override
  String get importIntro =>
      'Scegli un file esportato da un\'altra app oppure incolla la tua lista di password come testo. File e testo vengono letti solo su questo telefono; non si usa Internet. Prima controlli le voci, e nulla viene aggiunto senza la tua conferma.';

  @override
  String get importPick => 'Scegli file';

  @override
  String get importHowTitle => 'Come ottengo il file?';

  @override
  String get importHowGoogle =>
      'Gestore delle password di Google: apri il Gestore delle password → Impostazioni → Esporta password.';

  @override
  String get importHowOther =>
      'Bitwarden, Proton Pass, 1Password, LastPass, Dashlane, NordPass, Keeper, Password di Apple, Firefox, Edge: usa “Esporta” nelle impostazioni dell\'app e scegli CSV.';

  @override
  String get importHowExcel =>
      'La tua lista: salvala da Excel come “CSV”. Nomi di colonna come Sito, Nome utente e Password nella prima riga vengono riconosciuti automaticamente.';

  @override
  String get importBadFile =>
      'Impossibile leggere questo file. Scegli un file CSV, di testo, di Samsung Pass (.spass) o di KeePass (.kdbx).';

  @override
  String get importEmpty => 'Nel file non ci sono voci da importare.';

  @override
  String importDetected(String source) {
    return 'Formato riconosciuto: $source';
  }

  @override
  String get importMapTitle => 'Abbina le colonne';

  @override
  String get importMapHint =>
      'I nomi delle colonne non sono stati riconosciuti. Scegli cosa contiene ogni colonna; sotto vedi un valore di esempio dal file.';

  @override
  String get importHasHeader => 'La prima riga contiene i nomi delle colonne';

  @override
  String importColumnN(int n) {
    return 'Colonna $n';
  }

  @override
  String get importColIgnore => 'Non usare';

  @override
  String get importColTitle => 'Titolo';

  @override
  String get importColUrl => 'Indirizzo web';

  @override
  String get importColUser => 'Nome utente / email';

  @override
  String get importColPassword => 'Password';

  @override
  String get importColTotp => 'Chiave 2FA';

  @override
  String get importColNotes => 'Nota';

  @override
  String get importNext => 'Continua';

  @override
  String get importNeedPassword =>
      'Scegli una colonna Password, oppure una colonna Nome utente insieme a una colonna Titolo o Indirizzo web.';

  @override
  String get importReviewTitle => 'Controlla le voci';

  @override
  String get importReviewHint =>
      'Togli la spunta a ciò che non vuoi aggiungere. Per cambiare categoria a una voce, tocca l\'icona a destra.';

  @override
  String get importNew => 'Nuove';

  @override
  String get importChanged => 'Password diversa';

  @override
  String get importChangedHint =>
      'Già salvata in MÜHÜR con lo stesso sito e nome utente, ma con password diversa. Se selezionata, la password viene aggiornata; la vecchia resta nella cronologia.';

  @override
  String get importSame => 'Già in MÜHÜR';

  @override
  String get importSameHint =>
      'Queste voci sono già in MÜHÜR e non verranno importate.';

  @override
  String get importChangeCategory => 'Cambia categoria';

  @override
  String importGo(int n) {
    return 'Importa ($n)';
  }

  @override
  String importWorking(int done, int total) {
    return 'Importazione… $done/$total';
  }

  @override
  String get importDoneTitle => 'Importazione completata';

  @override
  String importDoneBody(int added, int updated, int skipped) {
    return 'Aggiunte: $added · Password aggiornate: $updated · Saltate: $skipped';
  }

  @override
  String get importDeleteFile =>
      'Importante: il file scelto contiene le tue password in chiaro. Eliminalo dal telefono (ad esempio dalla cartella Download) e anche dal computer, se c\'è.';

  @override
  String get importUntitled => 'Voce senza titolo';

  @override
  String get trustedConfirmScan => 'Scansiona codice di conferma';

  @override
  String get trustedConfirmHint =>
      'Scansiona il codice di conferma sull\'altro telefono';

  @override
  String trustedConfirmShow(String name) {
    return 'Ultimo passo: $name scansiona questo codice di conferma con il proprio telefono. Finché non lo fa, l\'aggiunta non è completata.';
  }

  @override
  String get trustedConfirmWrong =>
      'Questo codice di conferma non appartiene a questa aggiunta. Scansiona il codice mostrato ora sull\'altro telefono.';

  @override
  String get trustedHelpNone =>
      'Non custodisci ancora il pezzo di recupero di nessuno. Quando una persona cara ti aggiunge come persona di fiducia, tocca “Diventa persona di fiducia” in questa schermata e segui i passaggi.';

  @override
  String get importPaste => 'Incolla testo';

  @override
  String get importPasteTitle => 'Importa da testo';

  @override
  String get importPasteHint =>
      'Incolla qui la tua lista di password da Note, WhatsApp o altrove. Le voci vengono riconosciute meglio se separate da una riga vuota; si capiscono anche etichette come “Nome utente:” e “Password:”.';

  @override
  String get importPasteExample =>
      'Gmail\nNome utente: ali@gmail.com\nPassword: ••••••\n\nInstagram - ali_123 - ••••••';

  @override
  String get importPasteFromClipboard => 'Incolla dagli appunti';

  @override
  String get importNothingFound =>
      'Nel testo non ci sono voci con password o nome utente.';

  @override
  String get importDeleteText =>
      'Importante: il testo incollato è ancora in chiaro nel punto da cui l\'hai copiato (Note, WhatsApp, ecc.). Se l\'importazione è corretta, ti consigliamo di eliminarlo lì. Gli appunti sono stati svuotati.';

  @override
  String get importHowSamsung =>
      'Samsung Pass: nelle impostazioni di Samsung Pass usa “Esporta dati” e imposta una password; viene creato un file .spass. Scegli quel file qui e inserisci la stessa password.';

  @override
  String get importHowText =>
      'Una lista in Note o WhatsApp: copia il testo e tocca “Incolla testo”.';

  @override
  String get importSpassTitle => 'File di Samsung Pass';

  @override
  String get importSpassBody =>
      'Questo file è crittografato. Inserisci la password impostata durante l\'esportazione da Samsung Pass.';

  @override
  String get importSpassPassword => 'Password di esportazione';

  @override
  String get importSpassOpen => 'Apri';

  @override
  String get importSpassWrong => 'Password errata o file danneggiato.';

  @override
  String importSpassCardNote(String first, String last) {
    return 'Samsung Pass non esporta il numero completo della carta. Prime 6 cifre: $first, ultime 4 cifre: $last.';
  }

  @override
  String get exportTitle => 'Esporta in un\'altra app';

  @override
  String get exportDesc =>
      'Come file KeePass crittografato (.kdbx) o come file CSV.';

  @override
  String get exportProBody =>
      'Esportare le voci in un file che un altro gestore di password può aprire è una funzione Pro. Il backup crittografato di MÜHÜR e l\'esportazione in Excel restano gratuiti.';

  @override
  String get exportIntro =>
      'Esporta le voci in un file per trasferirle in un altro gestore di password. Le voci nel cestino non sono incluse.';

  @override
  String get exportKdbx => 'KeePass (.kdbx) – crittografato';

  @override
  String get exportKdbxDesc =>
      'Consigliato. Si apre con KeePass, KeePassXC, KeePassDX e Strongbox. Tutti i campi e le categorie vengono conservati e il file è protetto dalla password che scegli.';

  @override
  String get exportCsv => 'CSV – non crittografato';

  @override
  String get exportCsvDesc =>
      'La maggior parte delle app può importarlo, come Gestore delle password di Google, Bitwarden, Proton Pass e 1Password. Il file non è crittografato; eliminalo quando hai finito.';

  @override
  String get exportFilePassword => 'Password del file';

  @override
  String get exportFilePasswordAgain => 'Password del file (di nuovo)';

  @override
  String get exportFilePasswordHint =>
      'Questa password serve per aprire il file. MÜHÜR non la conserva; se la dimentichi, il file non potrà essere aperto.';

  @override
  String get exportCsvWarn =>
      'Questo file non sarà crittografato. Chiunque lo apra potrà vedere tutte le tue password.';

  @override
  String get exportCsvAgree =>
      'Ho capito; la sicurezza di questo file è una mia responsabilità.';

  @override
  String get exportWorking => 'Preparazione del file…';

  @override
  String get exportSaved => 'File salvato.';

  @override
  String get exportFailed => 'Impossibile creare il file.';

  @override
  String get exportEmpty => 'Non ci sono voci da esportare.';

  @override
  String get importHowKeepass =>
      'KeePass / KeePassXC: scegli il file .kdbx e inserisci la password del database. I database che richiedono un file chiave non sono supportati.';

  @override
  String get importKdbxTitle => 'Database KeePass';

  @override
  String get importKdbxBody =>
      'Questo file è crittografato. Inserisci la password principale del database KeePass. I file creati con impostazioni robuste possono richiedere fino a un minuto per aprirsi.';

  @override
  String get importKdbxPassword => 'Password del database';

  @override
  String get importKdbxWrong =>
      'Password errata, oppure il database richiede un file chiave.';

  @override
  String get importKdbxFailed => 'Impossibile aprire questo file KeePass.';

  @override
  String get importKdb1 =>
      'Il vecchio formato KeePass 1 (.kdb) non è supportato. Salva il file come .kdbx in KeePass e riprova.';

  @override
  String get importOpening => 'Apertura del file… Potrebbe volerci un po\'.';

  @override
  String get rn130 =>
      '• Importazione (Pro): trasferisci in un colpo solo le voci da Gestore delle password di Google, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass e altri, oppure da una lista in Note o WhatsApp. Prima controlli le voci.\n• Esportazione (Pro): salva le voci in un file KeePass crittografato (.kdbx) o in un file CSV leggibile da altre app.\n• Trovi entrambe in Impostazioni → Backup.';

  @override
  String get rn140 =>
      '• La compilazione automatica è più comoda: toccando un campo di accesso, MÜHÜR si apre come una piccola scheda sopra l\'app in uso, senza farti uscire.\n• Lo sblocco biometrico si apre da solo e, se c\'è una sola corrispondenza chiara, nome utente e password vengono inseriti subito.\n• Nuova impostazione «Sessione di compilazione» (Impostazioni → Sicurezza): dopo lo sblocco, MÜHÜR può compilare di nuovo per 30 s, 1 min o 5 min senza chiedere. Predefinito: disattivata.';
}
