// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'MÜHÜR';

  @override
  String get catBanks => 'Banken';

  @override
  String get catWebsites => 'Websites';

  @override
  String get catEmails => 'E-mails';

  @override
  String get catSocial => 'Social media';

  @override
  String get catBusiness => 'Werk';

  @override
  String get catOther => 'Overig';

  @override
  String get setupTitle => 'Hoofdwachtwoord maken';

  @override
  String get setupInfo =>
      'Dit wachtwoord kan niet worden hersteld. Als je het vergeet, kunnen je gegevens nooit meer worden geopend.';

  @override
  String get masterPassword => 'Hoofdwachtwoord';

  @override
  String get confirmPassword => 'Wachtwoord bevestigen';

  @override
  String get changeMasterPassword => 'Hoofdwachtwoord wijzigen';

  @override
  String get currentPassword => 'Huidig wachtwoord';

  @override
  String get newPassword => 'Nieuw wachtwoord';

  @override
  String get newPasswordSame =>
      'Het nieuwe wachtwoord moet anders zijn dan het huidige.';

  @override
  String get change => 'Wijzigen';

  @override
  String get masterPasswordChanged => 'Hoofdwachtwoord gewijzigd.';

  @override
  String get changePasswordFailed =>
      'Wachtwoord kon niet worden gewijzigd. Probeer het opnieuw.';

  @override
  String get passwordTooShort => 'Gebruik minstens 8 tekens.';

  @override
  String get passwordNeedsMix =>
      'Gebruik kleine letters, hoofdletters en een cijfer.';

  @override
  String get reqLength => 'Minstens 8 tekens';

  @override
  String get reqLower => 'Een kleine letter';

  @override
  String get reqUpper => 'Een hoofdletter';

  @override
  String get reqDigit => 'Een cijfer';

  @override
  String get reqSpecial => 'Een speciaal teken (!@#...) – optioneel';

  @override
  String get reqOptional => 'optioneel';

  @override
  String get passwordsDontMatch => 'Wachtwoorden komen niet overeen.';

  @override
  String get createVault => 'Maken';

  @override
  String get unlock => 'Openen';

  @override
  String get wrongPassword => 'Onjuist hoofdwachtwoord.';

  @override
  String lockedOut(int seconds) {
    return 'Te veel pogingen. Probeer het over $seconds seconden opnieuw.';
  }

  @override
  String get enableBiometricsQ => 'Biometrisch ontgrendelen inschakelen?';

  @override
  String get enable => 'Inschakelen';

  @override
  String get notNow => 'Niet nu';

  @override
  String get biometricReason => 'MÜHÜR ontgrendelen';

  @override
  String get lockNow => 'Vergrendel';

  @override
  String get all => 'Alles';

  @override
  String get noEntries => 'Nog geen items';

  @override
  String get searchHint => 'Zoek titel, domein, tag';

  @override
  String get addEntry => 'Nieuw item';

  @override
  String get editEntry => 'Item bewerken';

  @override
  String get title => 'Titel';

  @override
  String get category => 'Categorie';

  @override
  String get domain => 'Domein (bijv. example.com)';

  @override
  String get tags => 'Tag';

  @override
  String get fields => 'Velden';

  @override
  String get addField => 'Nieuw veld';

  @override
  String get typeText => 'Tekst';

  @override
  String get sensitive => 'Waarde verbergen';

  @override
  String get save => 'Opslaan';

  @override
  String get delete => 'Verwijderen';

  @override
  String get moveToTrash => 'Naar prullenbak';

  @override
  String get trash => 'Prullenbak';

  @override
  String get trashKeepFor => 'Bewaren in prullenbak';

  @override
  String get trashHint =>
      'Verwijderde items blijven versleuteld in de prullenbak en kunnen worden hersteld. Na dit aantal dagen worden ze definitief verwijderd, de volgende keer dat de kluis wordt ontgrendeld. Een kortere periode verwijdert ook oudere items uit de prullenbak. Het legen van de prullenbak kan niet ongedaan worden gemaakt.';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get openTrash => 'Prullenbak';

  @override
  String get trashEmpty => 'De prullenbak is leeg.';

  @override
  String get restore => 'Herstellen';

  @override
  String get deleteForever => 'Wissen';

  @override
  String get deleteForeverConfirm =>
      'Dit item definitief verwijderen? Dit kan niet ongedaan worden gemaakt.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nog $count dagen',
      one: 'nog 1 dag',
    );
    return '$_temp0';
  }

  @override
  String get emptyTrashNow => 'Legen';

  @override
  String emptyTrashConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0 definitief uit de prullenbak verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get cancel => 'Annuleren';

  @override
  String get deleteConfirm =>
      'Dit item naar de prullenbak verplaatsen? Je kunt het herstellen totdat de prullenbak wordt geleegd.';

  @override
  String get titleRequired => 'Titel is verplicht.';

  @override
  String get fieldUsername => 'Gebruikersnaam';

  @override
  String get fieldPassword => 'Wachtwoord';

  @override
  String get fieldIban => 'IBAN';

  @override
  String get fieldNote => 'Notities';

  @override
  String get copy => 'Kopiëren';

  @override
  String get settings => 'Instellingen';

  @override
  String get settingsSecurity => 'Beveiliging';

  @override
  String get settingsBackup => 'Back-up';

  @override
  String get settingsGeneral => 'Algemeen';

  @override
  String get settingsAbout => 'Over';

  @override
  String get autoLock => 'Auto-vergrendeling';

  @override
  String get immediately => 'Direct';

  @override
  String get copyTimer => 'Kopieertimer';

  @override
  String get copyTimerHint =>
      'Gekopieerde gegevens worden na deze tijd van het klembord gewist, en de kluis blijft tot dan ontgrendeld.';

  @override
  String secondsShort(int seconds) {
    return '$seconds sec';
  }

  @override
  String get biometricUnlock => 'Biometrie';

  @override
  String get generator => 'Generator';

  @override
  String get generate => 'Genereren';

  @override
  String get length => 'Lengte';

  @override
  String get lowercase => 'Kleine letters (a-z)';

  @override
  String get uppercase => 'Hoofdletters (A-Z)';

  @override
  String get digits => 'Cijfers (0-9)';

  @override
  String get symbols => 'Symbolen (!@#...)';

  @override
  String get avoidAmbiguous => 'Geen gelijkende tekens (O/0, l/1)';

  @override
  String get regenerate => 'Nieuw';

  @override
  String get usePassword => 'Gebruiken';

  @override
  String get strengthWeak => 'Zwak';

  @override
  String get strengthFair => 'Matig';

  @override
  String get strengthGood => 'Goed';

  @override
  String get strengthStrong => 'Sterk';

  @override
  String get scan => 'Scannen';

  @override
  String get scanHint =>
      'Houd de camera stil boven de tekst. In IBAN-modus wordt deze automatisch herkend.';

  @override
  String get scanning => 'Scannen...';

  @override
  String get ibanCorrected =>
      'Mogelijk gecorrigeerd na een OCR-fout. Controleer zorgvuldig.';

  @override
  String get cameraError =>
      'Camera is niet beschikbaar. Controleer de cameratoestemming.';

  @override
  String get editBeforeUse => 'Controleren en bewerken';

  @override
  String get useValue => 'Gebruiken';

  @override
  String get scanIsThis => 'Is dit het?';

  @override
  String get scanNo => 'Nee';

  @override
  String get scanYes => 'Ja';

  @override
  String get brandName => 'MÜHÜR';

  @override
  String get brandSubtitle => 'Wachtwoordbeheerder';

  @override
  String get tagline =>
      'VERZEGEL je digitale gegevens.\nGeen servers. Alleen jij en je gegevens.\nMÜHÜR: het veiligste slot voor je digitale geheugen.';

  @override
  String get login => 'OPENEN';

  @override
  String get infoTitle => 'Over MÜHÜR';

  @override
  String get infoBody =>
      'MÜHÜR bewaart je wachtwoorden versleuteld, alleen op dit apparaat. Er is geen account en geen server.\n\nJe hoofdwachtwoord kan niet worden hersteld. Als je het vergeet, kunnen je gegevens niet worden geopend, dus bewaar een versleutelde back-up.';

  @override
  String get understandNoRecovery =>
      'Ik begrijp dat een vergeten hoofdwachtwoord niet kan worden hersteld.';

  @override
  String get close => 'Sluiten';

  @override
  String get language => 'Taal';

  @override
  String get languageSystem => 'Systeemstandaard';

  @override
  String get sectionLanguage => 'TAAL';

  @override
  String get sectionExperience => 'ERVARING';

  @override
  String get sectionAppearance => 'WEERGAVE';

  @override
  String get panelDarkness => 'Paneeldonkerte';

  @override
  String get panelDarknessDesc =>
      'Maakt panelen en kaarten meer of minder doorzichtig';

  @override
  String get backgroundTitle => 'Achtergrond';

  @override
  String get backgroundDim => 'Dimmen';

  @override
  String get backgroundDimDesc =>
      'Maakt de achtergrondafbeelding donkerder of lichter';

  @override
  String get bgBronze => 'Brons';

  @override
  String get bgEmber => 'Gloed';

  @override
  String get bgSapphire => 'Saffier';

  @override
  String get bgObsidian => 'Obsidiaan';

  @override
  String get bgLumen => 'Lumen';

  @override
  String get smartGuide => 'Slimme tips';

  @override
  String get smartGuideDesc =>
      'Toont korte tips wanneer je een functie voor het eerst gebruikt';

  @override
  String get haptics => 'Trillen';

  @override
  String get hapticsDesc =>
      'Korte trilling bij ontgrendelen met vingerafdruk en bij kopiëren';

  @override
  String get reduceAnimations => 'Geen animaties';

  @override
  String get reduceAnimationsDesc =>
      'Schakelt alle animaties in de app uit: het wiebelen en gloeien van het help-icoon, het helpmenu, paginaovergangen, dialogen en de scannerlijn. Handig op tragere apparaten en voor mensen die gevoelig zijn voor beweging.';

  @override
  String get resetTips => 'Tips resetten';

  @override
  String get resetTipsDesc => 'Help-animatie en alle tips opnieuw tonen';

  @override
  String get tipsResetDone => 'Tips worden opnieuw getoond';

  @override
  String get tipLongPress =>
      'Tip: houd een item ingedrukt om het te selecteren en verwijder er dan meerdere tegelijk.';

  @override
  String get statTotal => 'Totaal';

  @override
  String get statReused => 'Hergebruikt';

  @override
  String get planFree => 'GRATIS';

  @override
  String get screenshotAllow => 'Screenshots toestaan';

  @override
  String get screenshotAllowHint =>
      'Schermbeveiliging wordt uitgeschakeld voor de hieronder ingestelde tijd en daarna automatisch weer ingeschakeld.';

  @override
  String get backupSection => 'VERSLEUTELDE BACK-UP';

  @override
  String get backupExport => 'Back-up maken';

  @override
  String get backupExportDesc =>
      'Slaat alle items op, inclusief de prullenbak, in een bestand dat beschermd is met een back-upwachtwoord. Bewaar het bestand op een veilige plek.';

  @override
  String get backupImport => 'Herstellen';

  @override
  String get backupImportDesc =>
      'Voegt de items uit een back-upbestand toe. Bestaande items worden nooit overschreven of verwijderd.';

  @override
  String get backupPasswordTitle => 'Back-upwachtwoord';

  @override
  String get backupPasswordInfo =>
      'Dit wachtwoord beschermt het back-upbestand. Het mag anders zijn dan je hoofdwachtwoord. Als je het vergeet, kan de back-up niet worden geopend.';

  @override
  String get backupEnterPassword => 'Voer het back-upwachtwoord in';

  @override
  String get backupContinue => 'Volgende';

  @override
  String get backupSaved => 'Back-up opgeslagen';

  @override
  String get backupFailed => 'Back-up kon niet worden gemaakt';

  @override
  String backupRestored(int added, int skipped) {
    return '$added toegevoegd, $skipped bestonden al';
  }

  @override
  String get backupWrongPassword => 'Onjuist back-upwachtwoord';

  @override
  String get backupInvalidFile => 'Dit is geen geldig MÜHÜR-back-upbestand';

  @override
  String get backupReminderTitle => 'Back-upherinnering';

  @override
  String get backupReminderDesc =>
      'Herinnert je op het startscherm wanneer je laatste back-up ouder is dan dit. Zet op 0 om uit te schakelen.';

  @override
  String get backupReminderOff => 'Uit';

  @override
  String get backupReminderNever =>
      'Je hebt nog geen back-up gemaakt. Maak er nu een, zodat je je wachtwoorden niet kwijtraakt.';

  @override
  String backupReminderAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Je laatste back-up was $days dagen geleden.',
      one: 'Je laatste back-up was 1 dag geleden.',
    );
    return '$_temp0';
  }

  @override
  String get backupReminderNow => 'Back-up';

  @override
  String get backupReminderLater => 'Later';

  @override
  String get statusScreenOn =>
      'Schermbeveiliging aan: screenshots en schermopnames zijn geblokkeerd';

  @override
  String get statusScreenOff =>
      'Schermbeveiliging tijdelijk uit: screenshots zijn toegestaan';

  @override
  String get statusBackupNever =>
      'Nog geen back-up. Maak er een via Instellingen > Back-up';

  @override
  String statusBackupOk(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Laatste back-up: $days dagen geleden',
      one: 'Laatste back-up: gisteren',
      zero: 'Vandaag geback-upt',
    );
    return '$_temp0';
  }

  @override
  String statusBackupOverdue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Back-up te laat: de laatste was $days dagen geleden',
      one: 'Back-up te laat: de laatste was 1 dag geleden',
    );
    return '$_temp0';
  }

  @override
  String statusTrash(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items in prullenbak',
      one: '1 item in prullenbak',
      zero: 'Prullenbak is leeg',
    );
    return '$_temp0';
  }

  @override
  String get statusBiometricOn => 'Biometrisch ontgrendelen staat aan';

  @override
  String get statusBiometricOff =>
      'Biometrisch ontgrendelen staat uit (tik om in te stellen)';

  @override
  String get helpStatusScreen =>
      'Schildicoon: schermbeveiliging (groen = aan, vaag = uit)';

  @override
  String get helpStatusBackup =>
      'Back-upicoon: back-upstatus (groen = recente back-up, vaag = back-up nodig)';

  @override
  String get helpStatusTrash =>
      'Prullenbakicoon: verwijderde items (getal = wachtende items, tik om te openen)';

  @override
  String get helpStatusBiometric =>
      'Vingerafdrukicoon: biometrisch ontgrendelen (groen = aan, tik om te wijzigen)';

  @override
  String get helpTitle => 'Help';

  @override
  String get helpMenuTitle => 'Hoe gebruik je het?';

  @override
  String get helpAdd => '+-knop: nieuw item toevoegen';

  @override
  String get helpTap => 'Tik op een kaart: details bekijken';

  @override
  String get helpLongPress => 'Lang indrukken: selecteren en verwijderen';

  @override
  String get helpSearch => 'Zoeken: snel vinden';

  @override
  String get helpCategories => 'Categorieën: items filteren';

  @override
  String get helpLock => 'Slot-icoon: kluis nu vergrendelen';

  @override
  String get helpSettings =>
      'Instellingen: back-up, auto-vergrendeling en meer';

  @override
  String get helpStats => 'Onderste paneel: kluisoverzicht';

  @override
  String deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geselecteerde items naar de prullenbak verplaatsen?',
      one: 'Geselecteerd item naar de prullenbak verplaatsen?',
    );
    return '$_temp0';
  }

  @override
  String get fcBankName => 'Banknaam';

  @override
  String get fcInternetBankingPassword => 'Wachtwoord internetbankieren';

  @override
  String get fcCardPin => 'Pincode kaart';

  @override
  String get fcCardNumber => 'Kaartnummer';

  @override
  String get fcExpiryDate => 'Vervaldatum';

  @override
  String get fcCvv => 'CVV / CVC';

  @override
  String get fcCustomerServiceNo => 'Klantenservicenr.';

  @override
  String get fcCustomerNoTc => 'Klantnr. / ID';

  @override
  String get fcAccountType => 'Rekeningtype';

  @override
  String get fcPhoneBankingPassword => 'Telefonisch wachtwoord';

  @override
  String get fcSwiftBic => 'SWIFT / BIC';

  @override
  String get fcCardStatementDate => 'Afschrift / Vervaldag';

  @override
  String get fcAccountTitle => 'Rekeninghouder';

  @override
  String get fcEmailAddress => 'E-mailadres';

  @override
  String get fcRecoveryEmail => 'Herstel-e-mail';

  @override
  String get fcRecoveryPhone => 'Herstelnummer';

  @override
  String get fc2faBackupCodes => '2FA / Back-upcodes';

  @override
  String get fcSecurityQA => 'Beveiligingsvraag';

  @override
  String get fcPasswordChangeDate => 'Wachtwoord gewijzigd';

  @override
  String get fcPlatformTitle => 'Platform / Titel';

  @override
  String get fcUsernameProfileId => 'Gebruikersnaam / Profiel-ID';

  @override
  String get fcRegisteredEmail => 'Geregistreerd e-mailadres';

  @override
  String get fcRegisteredPhone => 'Geregistreerd nummer';

  @override
  String get fcProfileUrl => 'Profiel-URL';

  @override
  String get fcAccountTypeStatus => 'Accounttype / Status';

  @override
  String get fcLinkedMainAccount => 'Gekoppeld account';

  @override
  String get fc2faSecretKey => '2FA-geheime sleutel';

  @override
  String get fcServiceName => 'Organisatie';

  @override
  String get fcCompanyName => 'Bedrijfsnaam';

  @override
  String get fcCorporateUserId => 'Gebruikersnaam / Bedrijfs-ID';

  @override
  String get fcPanelUrl => 'Panel-URL';

  @override
  String get fcDepartmentPosition => 'Afdeling / Functie';

  @override
  String get fcLicenseCode => 'Klant / Licentie';

  @override
  String get fcSupportContact => 'Supportcontact';

  @override
  String get fcSiteName => 'Sitenaam';

  @override
  String get fcWebAddress => 'Website-URL';

  @override
  String get fcUsernameEmail => 'Gebruikersnaam / E-mail';

  @override
  String get pickFieldTitle => 'Kies een veld';

  @override
  String get generatorSettings => 'Generatorinstellingen';

  @override
  String get saveAndExit => 'Opslaan';

  @override
  String get customField => 'Eigen veld';

  @override
  String get customFieldName => 'Veldnaam';

  @override
  String get customFieldType => 'Veldtype';

  @override
  String get customTypeText => 'Tekst';

  @override
  String get customTypeNote => 'Notitie';

  @override
  String get customTypePassword => 'Wachtwoord';

  @override
  String get customTypeDate => 'Datum';

  @override
  String get customTypePhone => 'Telefoon';

  @override
  String get orphanVaultTitle => 'Oude kluis gevonden';

  @override
  String get orphanVaultBody =>
      'Er staat een oud kluisbestand op dit apparaat, maar de sleutels kunnen niet worden gelezen, dus het kan niet worden geopend. Als je doorgaat, worden die oude gegevens verwijderd. Heb je een back-up, maak dan een nieuwe kluis en herstel de back-up daarna.';

  @override
  String get orphanVaultReplace => 'Verwijderen en doorgaan';

  @override
  String get forgotOldPassword => 'Ik weet mijn huidige wachtwoord niet meer';

  @override
  String get useCurrentPassword => 'Toch mijn huidige wachtwoord gebruiken';

  @override
  String get forgotPasswordBioHint =>
      'Bevestig met je vingerafdruk om een nieuw hoofdwachtwoord in te stellen. Je items blijven zoals ze zijn.';

  @override
  String get bioConfirmFailed =>
      'Biometrische bevestiging mislukt of geannuleerd.';

  @override
  String get biometricChangedBody =>
      'Je vingerafdruk- of gezichtsinstellingen zijn gewijzigd, dus biometrisch inloggen is voor je veiligheid uitgeschakeld.';

  @override
  String get limitReachedTitle => 'Gratis limiet bereikt';

  @override
  String limitReachedBody(int count) {
    return 'De gratis versie bewaart tot $count items per categorie. Verwijder een item of stap over op Pro voor onbeperkte items.';
  }

  @override
  String get scanLimitTitle => 'Gratis scans opgebruikt';

  @override
  String scanLimitBody(int count) {
    return 'Je hebt je $count gratis scans gebruikt. Stap over op Pro om onbeperkt te scannen.';
  }

  @override
  String backupRestoreLimited(int added, int limited) {
    return '$added toegevoegd, $limited niet hersteld (gratis limiet bereikt). Je back-upbestand is niet gewijzigd.';
  }

  @override
  String get aboutProtectionTitle => 'Zo worden je gegevens beschermd';

  @override
  String get aboutProtectionBody =>
      'Alles wat je opslaat, wordt op deze telefoon met sterke versleuteling vergrendeld. Alleen je hoofdwachtwoord kan het openen; het wordt nergens opgeslagen, ook niet door MÜHÜR. Zonder dat wachtwoord zijn de gegevens onleesbaar.';

  @override
  String get aboutOfflineTitle => 'Werkt offline';

  @override
  String get aboutOfflineBody =>
      'MÜHÜR maakt nooit verbinding met internet. Er is geen account, geen server en geen cloud. Je wachtwoorden blijven op deze telefoon, tenzij je ze zelf exporteert, als versleutelde back-up of als Excel-bestand.';

  @override
  String get aboutRights => 'Alle rechten voorbehouden.';

  @override
  String statusClipboard(int seconds) {
    return 'Klembord wordt over $seconds sec gewist. Tik om nu te wissen.';
  }

  @override
  String get helpStatusClipboard =>
      'Klembordicoon: gekopieerde waarde (getal = seconden tot wissen, tik om nu te wissen)';

  @override
  String aboutVersionLine(String version) {
    return 'Versie $version';
  }

  @override
  String get aboutReleaseNotes => 'Release-opmerkingen';

  @override
  String get aboutHowTitle => 'Zo werkt het';

  @override
  String get aboutStoryTitle => 'Het verhaal van MÜHÜR';

  @override
  String get aboutDeveloperTitle => 'Wie zit er achter MÜHÜR';

  @override
  String get aboutPrivacySection => 'PRIVACYBELEID';

  @override
  String get aboutPermissionsTitle => 'Toestemmingen en gegevens';

  @override
  String get aboutSupportSection => 'ONDERSTEUNING';

  @override
  String get aboutRate => 'Beoordelen op Google Play';

  @override
  String get aboutRateDesc =>
      'Geef een beoordeling of schrijf een review op de Store-pagina';

  @override
  String get aboutInBrief => 'In het kort';

  @override
  String get aboutTechnical => 'Technische details';

  @override
  String get aboutProtectionTech =>
      '• De kluis wordt versleuteld met een willekeurige sleutel van 256 bits. Die sleutel wordt verzegeld met AES-256-GCM, met een sleutel die met Argon2id (32 MiB geheugen, 3 rondes) uit je hoofdwachtwoord wordt afgeleid. De afleidingsinstellingen zijn aan het zegel gekoppeld, dus knoeien wordt opgemerkt.\n• De database is versleuteld met SQLCipher; de sleutel wordt met HKDF-SHA256 uit de kluissleutel afgeleid.\n• Gevoelige velden worden nogmaals versleuteld met AES-256-GCM en gekoppeld aan hun item en veld.\n• Na 5 verkeerde wachtwoorden wacht de app 30 seconden, telkens het dubbele, tot maximaal 1 uur. De klok van de telefoon verzetten maakt het wachten niet korter.\n• Biometrisch ontgrendelen accepteert alleen sterke biometrie (klasse 3) en schakelt zichzelf uit als er een nieuwe vingerafdruk of een nieuw gezicht wordt toegevoegd. Op de meeste telefoons haalt gezichtsherkenning dit niveau niet, dus meestal kan alleen de vingerafdruk worden gebruikt.\n• Screenshots en schermopnames worden geblokkeerd, de kluis vergrendelt zodra je de app verlaat, en gekopieerde waarden worden als gevoelig gemarkeerd en automatisch gewist.';

  @override
  String get aboutOfflineTech =>
      '• De gepubliceerde versie van de app heeft geen internet- of netwerktoestemming; die wordt verwijderd, zelfs als een bibliotheek erom vraagt.\n• Cloudback-up en overzetten naar een ander apparaat staan uit: de gegevens van de app worden niet van de telefoon gekopieerd.\n• Tekstherkenning gebruikt een model dat in de app zit en draait op de telefoon; camerabeelden worden in het geheugen verwerkt en nooit opgeslagen.\n• Gegevens verlaten de telefoon alleen als je ze zelf exporteert: als versleuteld back-upbestand of als onversleuteld Excel-bestand waarvan de veiligheid jouw verantwoordelijkheid is.';

  @override
  String get aboutPermissionsBody =>
      'MÜHÜR verzamelt geen persoonsgegevens, toont geen advertenties, gebruikt geen analysetools en deelt niets met anderen. De app vraagt alleen om de camera (om tekst te scannen) en biometrie (om te ontgrendelen). Abonnementen worden door Google Play beheerd; de app ziet je betaalgegevens nooit. Als je de app verwijdert, worden al haar gegevens verwijderd. Daarvoor kun je je items naar Excel exporteren; de veiligheid van dat bestand is jouw verantwoordelijkheid.';

  @override
  String get aboutPermissionsTech =>
      '• Camera: alleen gebruikt als de scanner open is; er worden geen foto\'s bewaard en geen geluid opgenomen.\n• Biometrie: je vingerafdruk of gezicht wordt gecontroleerd door het systeemvenster van de telefoon; MÜHÜR krijgt die gegevens nooit.\n• Bestanden: alleen toegang als je zelf een plek kiest om een back-up of Excel-bestand op te slaan of te openen.\n• Geen account, geen server, geen tracking- of advertentie-ID\'s.\n• Downloaden en een abonnement kopen verloopt via Google Play, volgens het privacybeleid van Google.';

  @override
  String get how1T => 'Kluis en hoofdwachtwoord';

  @override
  String get how1B =>
      'Alles staat in een versleutelde kluis op deze telefoon. Alleen je hoofdwachtwoord opent hem. Het is niet te herstellen: kies er een die je onthoudt en maak een back-up.';

  @override
  String get how2T => 'Items en categorieën';

  @override
  String get how2B =>
      'De categorieën liggen vast: Banken, Websites, E-mails, Social media, Werk en Overig. Als je met de +-knop een item toevoegt, kies je de categorie; die brengt de passende velden mee. Nieuwe categorieën kun je niet maken, maar met \'Nieuw veld\' voeg je velden aan een item toe: kies er een uit de lijst of maak een \'Eigen veld\' met een zelfgekozen naam.';

  @override
  String get how3T => 'Veilig kopiëren';

  @override
  String get how3B =>
      'Tik op een veld om het te kopiëren. Het klembord wist zichzelf na de ingestelde tijd. Het icoon op het startscherm telt af; tik erop om meteen te wissen.';

  @override
  String get how4T => 'Scannen met de camera';

  @override
  String get how4B =>
      'Richt de camera op een kaart of document om een IBAN of tekst te lezen in plaats van te typen. Controleer het resultaat voordat je opslaat.';

  @override
  String get how5T => 'Prullenbak';

  @override
  String get how5B =>
      'Verwijderde items wachten versleuteld in de prullenbak en zijn te herstellen tot de ingestelde periode voorbij is.';

  @override
  String get how6T => 'Back-up en herstel';

  @override
  String get how6B =>
      'Maak een versleuteld back-upbestand met een eigen wachtwoord en bewaar het op een veilige plek. Herstellen voegt alleen items toe; bestaande worden nooit overschreven.';

  @override
  String get how7T => 'Vergrendeling en biometrie';

  @override
  String get how7B =>
      'De kluis vergrendelt zodra je de app verlaat. Zet biometrie aan om hem met je vingerafdruk te openen (of met je gezicht op telefoons die dat ondersteunen).';

  @override
  String get storyBody =>
      'Elke grote uitvinding begint met iemand die een klein probleem in het eigen leven wil oplossen. Het verhaal van MÜHÜR is precies dat: een oprechte maar vastberaden reis, geboren uit een geheugen dat verdwaalt in de chaos van de digitale wereld en uit het instinct om te beschermen wat van jou is.\n\nHet begon allemaal met die vervelende pauze door één vergeten wachtwoord. Ik ontwierp MÜHÜR als een persoonlijke schuilplaats die alleen op mijn eigen apparaat draait, zonder afhankelijk te zijn van andermans cloudservers. Na verloop van tijd besefte ik dat meer mensen hun digitale privacy terug wilden.\n\nVandaag is MÜHÜR er voor iedereen die zijn gegevens volledig in eigen hand wil houden, zonder ze aan een server toe te vertrouwen.\n\nVerzegel het veiligste slot op je digitale geheugen.';

  @override
  String get devBody =>
      'MÜHÜR is een onafhankelijk project van UEK DESIGNER, ontworpen en ontwikkeld in Turkije. Bedankt dat je MÜHÜR gebruikt.';

  @override
  String get rn100 =>
      '• Eerste versie.\n• Versleutelde kluis op de telefoon, geopend met een hoofdwachtwoord (Argon2id + AES-256).\n• Kant-en-klare velden voor banken, websites, e-mail, sociale media en zakelijke accounts.\n• Wachtwoordgenerator met sterkte-indicator.\n• IBAN\'s en tekst scannen met de camera.\n• Ontgrendelen met vingerafdruk (en gezicht op ondersteunde telefoons).\n• Versleutelde back-up en herstel.\n• Exporteren naar Excel (onversleuteld, op eigen verantwoordelijkheid).\n• Prullenbak die zichzelf opruimt.\n• Kluisoverzicht met hergebruikte wachtwoorden.\n• Codes voor tweestapsverificatie, toe te voegen via QR-code.\n• Wachtwoordgeschiedenis en kluiscontrole.\n• 14 dagen Pro gratis proberen, zonder kaart.\n• Automatische vergrendeling, schermbeveiliging en aftellen van het klembord.\n• Werkt volledig offline.\n• 18 talen.';

  @override
  String get excelExport => 'Exporteren naar Excel';

  @override
  String get excelExportDesc =>
      'Onversleuteld .xlsx-bestand van je items, bijvoorbeeld voordat je de app verwijdert';

  @override
  String get excelExportWarnTitle => 'Onversleutelde export';

  @override
  String get excelExportWarn =>
      'Het Excel-bestand is NIET versleuteld. Iedereen die het bestand in handen krijgt, kan al je wachtwoorden lezen. Waar je het bewaart, met wie je het deelt en het daarna verwijderen zijn volledig jouw verantwoordelijkheid. Items in de prullenbak worden niet meegenomen.';

  @override
  String get excelExportAgree =>
      'Ik begrijp het: de veiligheid van het bestand is mijn verantwoordelijkheid.';

  @override
  String get excelExportSaved =>
      'Excel-bestand opgeslagen. Verwijder het als je het niet meer nodig hebt.';

  @override
  String get excelExportFailed => 'Het Excel-bestand kon niet worden gemaakt.';

  @override
  String get excelColDomain => 'Domein';

  @override
  String get excelColUpdated => 'Laatst gewijzigd';

  @override
  String get how8T => 'Exporteren naar Excel';

  @override
  String get how8B =>
      '\'Exporteren naar Excel\' in de back-upinstellingen schrijft al je items (behalve de prullenbak) naar een .xlsx-bestand, met één tabblad per categorie. Het bestand is niet versleuteld: je bevestigt met je hoofdwachtwoord en accepteert dat de veiligheid ervan jouw verantwoordelijkheid is. Verwijder het als je het niet meer nodig hebt.';

  @override
  String get proFeatureTitle => 'Pro-functie';

  @override
  String get proFieldsBody =>
      'Extra velden aan een item toevoegen is een Pro-functie. Velden die je al hebt toegevoegd blijven staan en kun je nog bewerken.';

  @override
  String get proBiometricBody =>
      'Ontgrendelen met vingerafdruk is een Pro-functie. Je kunt altijd ontgrendelen met je hoofdwachtwoord.';

  @override
  String get proBackgroundsBody =>
      'Extra achtergronden zijn een Pro-functie. De standaardachtergrond is altijd beschikbaar.';

  @override
  String bioGraceWarn(String days) {
    return 'Ontgrendelen met vingerafdruk blijft nog $days aan en wordt daarna uitgeschakeld. Zorg dat je je hoofdwachtwoord weet. Ben je het vergeten, stel dan met je vingerafdruk een nieuw in via \'Hoofdwachtwoord wijzigen\' in Instellingen.';
  }

  @override
  String get genNewPassword => 'Nieuw wachtwoord genereren';

  @override
  String fieldRemoved(String label) {
    return 'Veld \'$label\' verwijderd';
  }

  @override
  String get undo => 'Ongedaan maken';

  @override
  String get proStatusActive => 'Je Pro-abonnement is actief';

  @override
  String proStatusTrial(String days) {
    return 'Gratis proefperiode: nog $days';
  }

  @override
  String get proStatusFree => 'Gratis versie';

  @override
  String get proTrialInfo =>
      'Na de proefperiode ga je automatisch naar de gratis versie. Geen kaart nodig en er wordt niets verwijderd.';

  @override
  String get proFeatEntries => 'Onbeperkt items';

  @override
  String get proFeatEntriesDesc => 'Gratis: 3 per categorie';

  @override
  String get proFeatScan => 'Onbeperkt scannen met de camera';

  @override
  String get proFeatScanDesc =>
      'Kaarten, IBAN, QR, notities en meer · gratis: 3 scans';

  @override
  String get proFeatFields => 'Extra en eigen velden';

  @override
  String get proFeatFieldsDesc => 'Voeg elk veld toe dat je nodig hebt';

  @override
  String get proFeatBio => 'Ontgrendelen met vingerafdruk';

  @override
  String get proFeatBioDesc => 'Open je kluis met één aanraking';

  @override
  String get proFeatBg => 'Alle achtergronden';

  @override
  String get proFeatBgDesc => 'Alle 5 achtergronden';

  @override
  String get proFeatHealth => 'Kluiscontrole';

  @override
  String get proFeatHealthDesc =>
      'Zie welke wachtwoorden zwak of hergebruikt zijn en ga direct naar het item';

  @override
  String get proFeatTotp => 'Codes voor tweestapsverificatie';

  @override
  String get proFeatTotpDesc => 'Codes worden offline in je kluis gemaakt';

  @override
  String get proFeatHistory => 'Wachtwoordgeschiedenis';

  @override
  String get proFeatHistoryDesc =>
      'Oude wachtwoorden blijven bewaard om terug te kijken';

  @override
  String get proYearly => 'Jaarlijks';

  @override
  String get proMonthly => 'Maandelijks';

  @override
  String get proPerYear => '/ jaar';

  @override
  String get proPerMonth => '/ maand';

  @override
  String get proBestValue => 'Voordeligst';

  @override
  String get proSubscribe => 'Abonneren';

  @override
  String get proRestore => 'Aankoop herstellen';

  @override
  String get proManage => 'Abonnement beheren';

  @override
  String get proFinePrint =>
      'Je betaalt via Google Play. Het abonnement wordt automatisch verlengd tot je het opzegt; dat kan altijd in Google Play. Als je abonnement afloopt, worden je items niet verwijderd.';

  @override
  String get proComingSoon =>
      'Aankopen worden mogelijk zodra MÜHÜR in Google Play verschijnt.';

  @override
  String get proSeePlans => 'Bekijk Pro';

  @override
  String get proHealthBody =>
      'Zien welke items zwakke of hergebruikte wachtwoorden hebben is een Pro-functie. De aantallen zijn altijd zichtbaar.';

  @override
  String get healthWeakHint =>
      'Kort of makkelijk te raden. Vervang ze met de wachtwoordgenerator.';

  @override
  String get healthReusedHint =>
      'Hetzelfde wachtwoord wordt in meerdere items gebruikt. Lekt er één uit, dan lopen de andere ook risico.';

  @override
  String get healthFairHint => 'Acceptabel, maar kan langer en gevarieerder.';

  @override
  String get healthAllGood =>
      'Geen zwakke of hergebruikte wachtwoorden. Je kluis is in goede staat.';

  @override
  String get proHistoryBody =>
      'Eerdere waarden van een wachtwoord bekijken is een Pro-functie. Wachtwoorden die je met Pro wijzigt, worden hier bewaard.';

  @override
  String get historyEmpty =>
      'Dit wachtwoord is nog niet gewijzigd. Als je het wijzigt, verschijnt de oude waarde hier.';

  @override
  String get historyNote =>
      'Per wachtwoordveld worden de laatste 10 waarden bewaard, versleuteld zoals de rest van je kluis. De geschiedenis zit niet in back-ups.';

  @override
  String get historyClearQ =>
      'Tik nog een keer op Verwijderen om de geschiedenis van dit veld te wissen.';

  @override
  String get totpHint => 'Instelsleutel of otpauth://-link';

  @override
  String get totpInvalid =>
      'Deze sleutel is ongeldig. Plak de instelsleutel van de website.';

  @override
  String get qrScan => 'QR-code scannen';

  @override
  String get qrScanHint =>
      'Richt de camera op de QR-code die de site toont bij het instellen van tweestapsverificatie.';

  @override
  String get qrNot2fa => 'Deze QR-code is geen 2FA-instelcode.';

  @override
  String get qrMigration =>
      'Dit is een overdrachtscode van Google Authenticator. Scan in plaats daarvan de instel-QR-code van elke site.';

  @override
  String get totpEmpty =>
      'Nog geen sleutel. Scan de QR-code om hem toe te voegen.';

  @override
  String get how9T => 'Tweestapsverificatie (2FA)';

  @override
  String get how9B =>
      'Tik in een item op \'Nieuw veld\' en kies \'2FA-geheime sleutel\'. Scan met het pictogram naast het veld de QR-code die de site toont bij het instellen van 2FA, of plak de instelsleutel. Sla je het veld leeg op, dan blijft het in de details van het item staan en kun je de QR-code daar scannen. De details tonen een code van 6 cijfers en de resterende tijd; kopieer hem en vul hem in op de site. Codes worden offline gemaakt op basis van de klok van je telefoon; klopt de klok niet, dan kloppen de codes ook niet. Bestaande codes blijven werken, ook als Pro afloopt.';

  @override
  String get how10T => 'Wachtwoordgeschiedenis en kluiscontrole';

  @override
  String get how10B =>
      'Met Pro wordt bij het wijzigen van een wachtwoord het oude versleuteld bewaard; het geschiedenispictogram in de details van het item toont de laatste 10. Het schildpictogram in het overzichtspaneel van het startscherm opent de kluiscontrole: zwakke en hergebruikte wachtwoorden worden getoond en met een tik ga je naar het item.';

  @override
  String get how11T => 'Pro en de gratis proefperiode';

  @override
  String get how11B =>
      'Na de eerste installatie zijn alle Pro-functies 14 dagen gratis, zonder kaart. Na de proefperiode ga je naar het gratis abonnement: maximaal 3 items per categorie en 3 camerascans. Er wordt niets verwijderd, bestaande 2FA-codes blijven werken en ontgrendelen met vingerafdruk blijft nog 7 dagen aan. Pro-functies herken je aan het kleine PRO-label in de hoek.';

  @override
  String get showValue => 'Tonen';

  @override
  String get hideValue => 'Verbergen';

  @override
  String get favoriteAdd => 'Toevoegen aan favorieten';

  @override
  String get favoriteRemove => 'Verwijderen uit favorieten';

  @override
  String get proRedeem => 'Cadeaucode inwisselen';

  @override
  String get proThanks => 'Bedankt! MÜHÜR Pro is actief.';

  @override
  String get proPending =>
      'De betaling is in behandeling. Pro gaat vanzelf aan zodra die rond is.';

  @override
  String get proBuyError =>
      'De aankoop kon niet worden voltooid. Probeer het later opnieuw.';

  @override
  String get proRestoreDone => 'MÜHÜR Pro is actief.';

  @override
  String get proRestoreNone =>
      'Er is geen actief Pro gevonden voor dit Google-account.';

  @override
  String get proStoreUnavailable =>
      'Google Play is niet bereikbaar. Controleer of de Play Store is geïnstalleerd en je bent ingelogd.';

  @override
  String proStatusGift(String days) {
    return 'Cadeau-Pro: nog $days';
  }

  @override
  String get proStatusGiftLife => 'Cadeau-Pro: onbeperkt';

  @override
  String get scanCodesTitle => 'Back-upcodes scannen';

  @override
  String get scanCodesHint =>
      'Richt de camera op de lijst met back-upcodes van de site. Gelezen codes verzamelen zich hier; bevestig als ze er allemaal zijn.';

  @override
  String scanCodesCount(int count) {
    return 'Gelezen codes: $count';
  }

  @override
  String get scanCodesClear => 'Lijst wissen';

  @override
  String get totpRemoveTitle => '2FA-sleutel verwijderen?';

  @override
  String get totpRemoveBody =>
      'Als tweestapsverificatie op de site nog aan staat, kun je zonder deze sleutel mogelijk niet meer inloggen op dat account. Zet het eerst uit op de site of controleer of je back-upcodes zijn opgeslagen.';

  @override
  String get proBannerTrial => 'Ga door na je proefperiode';

  @override
  String get proBannerFree => 'Alle functies, onbeperkt';

  @override
  String proBannerPrice(String yearly, String month) {
    return '$yearly per jaar · $month per maand';
  }

  @override
  String get aboutPolicyLink => 'Privacybeleid (webpagina)';

  @override
  String get aboutTermsLink => 'Gebruiksvoorwaarden (webpagina)';

  @override
  String get scanNoteTitle => 'Tekst scannen';

  @override
  String get scanNoteHint =>
      'Beweeg de camera langzaam van boven naar beneden over de tekst. Gelezen regels verzamelen zich hier; bevestig als je klaar bent.';

  @override
  String scanNoteCount(int count) {
    return 'Gelezen regels: $count';
  }

  @override
  String whatsNewTitle(String version) {
    return 'Nieuw in $version';
  }

  @override
  String get rn101 =>
      '• Slim scannen: kaartnummer, vervaldatum, CVV, telefoon, e-mail, webadres, SWIFT en klantnummer worden nu correct met de camera gelezen.\n• Scan lange teksten naar notities; ook namen van items en labels kun je scannen.\n• Cadeaucodes openen direct in Google Play.\n• Vernieuwd Pro-scherm met duidelijkere prijzen.\n• Gebruiksvoorwaarden toegevoegd aan het onderdeel Over.\n• Bugfixes en verbeteringen.';

  @override
  String get rn102 =>
      '• Ondersteuning voor tablets en vouwbare toestellen: op grote schermen staat de app in het midden, op telefoonbreedte.';

  @override
  String get redeemSteps =>
      'Google Play wordt geopend.\n1. Tik rechtsboven op je profielfoto.\n2. Kies Betalingen en abonnementen → Code inwisselen.\n3. Voer de code in en bevestig, ga dan terug naar MÜHÜR; Pro wordt vanzelf actief.';

  @override
  String get redeemOpenPlay => 'Google Play openen';

  @override
  String get rn103 =>
      '• Cadeaucodes inwisselen is eenvoudiger: de stappen worden getoond en de code wordt direct in Google Play ingewisseld.';

  @override
  String get afTitle => 'Invullen met MÜHÜR';

  @override
  String get afSearch => 'Items zoeken';

  @override
  String get afMatches => 'Voor deze app / site';

  @override
  String get afAll => 'Alle items';

  @override
  String get afNoLogin => 'Dit item heeft geen gebruikersnaam of wachtwoord.';

  @override
  String get afNoVault => 'Open eerst MÜHÜR en maak je kluis aan.';

  @override
  String get afProTitle => 'Automatisch invullen is een Pro-functie';

  @override
  String get afProBody =>
      'Inloggegevens in apps en de browser met één tik invullen is een functie van MÜHÜR Pro.';

  @override
  String get afOpenApp => 'MÜHÜR openen';

  @override
  String get afEmpty => 'Je kluis heeft nog geen items.';

  @override
  String get afSettingTitle => 'Automatisch invullen';

  @override
  String get afSettingHint =>
      'Als dit aan staat, verschijnt de suggestie ‘MÜHÜR’ wanneer je op een inlogveld in een app of de browser tikt. Tik erop, ontgrendel de kluis en kies het item; gebruikersnaam en wachtwoord worden ingevuld.\n\nZet in Chrome ook aan: Chrome → Instellingen → Services voor automatisch invullen → ‘Automatisch invullen via een andere service’.';

  @override
  String get afSessionTitle => 'Invulsessie';

  @override
  String get afSessionHint =>
      'Na het ontgrendelen met vingerafdruk, gezicht of hoofdwachtwoord kan MÜHÜR gedurende de gekozen tijd zonder te vragen opnieuw invullen en vergrendelt daarna zichzelf. “Uit” vraagt elke keer om verificatie. Korter is veiliger: de sleutel staat alleen in het geheugen en wordt gewist als de tijd om is.';

  @override
  String get afSessionOff => 'Uit';

  @override
  String afSessionMin(int minutes) {
    return '$minutes min';
  }

  @override
  String get proFeatAutofill => 'Automatisch invullen';

  @override
  String get proFeatAutofillDesc => 'Inloggen met één tik in apps en browser';

  @override
  String get afSaveTitle => 'Opslaan in MÜHÜR';

  @override
  String afSaveUpdate(String title) {
    return 'Dit account is al opgeslagen: $title. Opgeslagen wachtwoord vervangen door het nieuwe?';
  }

  @override
  String get afSaveUpdateBtn => 'Wachtwoord bijwerken';

  @override
  String get afSaveOrNew => 'Of voeg het toe als nieuw item:';

  @override
  String afSaveSame(String title) {
    return 'Deze gegevens zijn al opgeslagen: $title.';
  }

  @override
  String get afSaveFailed => 'Opslaan mislukt. Probeer het opnieuw.';

  @override
  String get afTotpCopied => '2FA-code gekopieerd naar klembord';

  @override
  String get rn110 =>
      '• Automatisch invullen (Pro): vul inloggegevens in apps en de browser in met één tik. Aanzetten: Instellingen → Beveiliging → Automatisch invullen.\n• Log je in op een account dat niet in MÜHÜR staat, dan wordt gevraagd ‘Opslaan in MÜHÜR?’; is het wachtwoord gewijzigd, dan werk je het item met één tik bij.\n• Heeft het item een 2FA-sleutel, dan wordt de code bij het invullen naar het klembord gekopieerd.\n• Eenvoudiger venster voor cadeaucodes.';

  @override
  String get trustedTitle => 'Vertrouwde personen';

  @override
  String get trustedIntro =>
      'Als je je hoofdwachtwoord vergeet, kan iemand die dicht bij je staat (je partner of kind) je helpen je kluis te openen. Houd de twee telefoons naast elkaar en scan QR-codes; er wordt geen internet gebruikt en het is gratis.\n\nDie persoon heeft een eigen MÜHÜR-kluis nodig. Diegene kan je kluis niet alleen openen: jouw telefoon is ook nodig. Voeg alleen mensen toe die je volledig vertrouwt.\n\nDit geldt alleen op deze telefoon. Wissel je van telefoon of installeer je de app opnieuw, voeg ze dan opnieuw toe.';

  @override
  String get trustedMine => 'Wie mij kan helpen';

  @override
  String get trustedNoneMine => 'Je hebt nog niemand toegevoegd.';

  @override
  String get trustedAdd => 'Vertrouwde persoon toevoegen';

  @override
  String get trustedTheirs => 'Wie ik kan helpen';

  @override
  String get trustedNoneTheirs => 'Je bewaart voor niemand een herstelstuk.';

  @override
  String get trustedBecome => 'Vertrouwde persoon worden';

  @override
  String get trustedHelp => 'Helpen met herstel';

  @override
  String get trustedRemove => 'Verwijderen';

  @override
  String trustedRemoveMineBody(String name) {
    return '$name kan je dan niet meer helpen je kluis te herstellen. Het stuk op de andere telefoon wordt nutteloos.';
  }

  @override
  String trustedRemoveTheirsBody(String name) {
    return 'Het herstelstuk dat je voor $name bewaart, wordt verwijderd. Als $name het wachtwoord vergeet, kun je niet meer helpen.';
  }

  @override
  String get trustedGuardianName => 'Naam van de vertrouwde persoon';

  @override
  String get trustedOwnerName => 'Jouw naam op het andere scherm';

  @override
  String get trustedStep1 =>
      'De vertrouwde persoon opent op de eigen telefoon MÜHÜR → Instellingen → Beveiliging → Vertrouwde personen → “Vertrouwde persoon worden” en laat je de QR-code zien. Scan die daarna met de knop hieronder.';

  @override
  String get trustedScan => 'QR-code scannen';

  @override
  String get trustedStep2 =>
      'Laat de vertrouwde persoon nu deze QR-code scannen met de eigen telefoon. Daarna verschijnt daar een bevestigingscode; scan die met de knop hieronder om af te ronden.';

  @override
  String trustedAdded(String name) {
    return '$name is toegevoegd als vertrouwde persoon.';
  }

  @override
  String get trustedUnknown =>
      'Deze code wordt niet herkend. Controleer of je de QR-code van het juiste scherm scant en probeer het opnieuw.';

  @override
  String get trustedBecomeStep =>
      'Laat deze QR-code zien aan degene die je toevoegt als vertrouwde persoon. Daarna laat diegene jou een QR-code zien; scan die met de knop hieronder.';

  @override
  String get trustedBecomeScanHint => 'Scan de QR-code op het andere scherm';

  @override
  String trustedSaved(String name) {
    return 'Opgeslagen. Als $name het wachtwoord vergeet, kun je nu helpen.';
  }

  @override
  String get trustedHelpStep1 =>
      'Op het vergrendelscherm tikt de persoon op “Wachtwoord vergeten” en laat een QR-code zien. Scan die code.';

  @override
  String trustedHelpConfirm(String name) {
    return '$name wil de eigen kluis openen. Doet $name dit verzoek nu zelf, naast je? Twijfel je, ga dan niet verder.';
  }

  @override
  String trustedHelpStep2(String name) {
    return 'Laat $name deze QR-code scannen met de eigen telefoon. Hij werkt alleen op die telefoon en alleen voor dit verzoek.';
  }

  @override
  String get recoverTitle => 'Kluis herstellen';

  @override
  String get recoverPick => 'Wie helpt je?';

  @override
  String recoverStep1(String name) {
    return '$name opent op de eigen telefoon MÜHÜR → Instellingen → Beveiliging → Vertrouwde personen → “Helpen met herstel” en scant deze QR-code. Scan daarna met de knop hieronder de QR-code op het andere scherm.';
  }

  @override
  String get recoverScanHint => 'Scan de QR-code van de vertrouwde persoon';

  @override
  String get recoverFailed =>
      'Herstel mislukt. De code hoort niet bij deze kluis of is verlopen. Begin opnieuw.';

  @override
  String get recoverNewPassword =>
      'Je kluis is open. Stel nu een nieuw hoofdwachtwoord in.';

  @override
  String get forgotPassword => 'Wachtwoord vergeten';

  @override
  String get recoverNone =>
      'MÜHÜR kent je hoofdwachtwoord niet en kan het niet resetten. Op deze telefoon is geen vertrouwde persoon ingesteld, dus de kluis gaat zonder wachtwoord niet open.\n\nWeet je het weer, voeg dan bij Instellingen → Beveiliging → Vertrouwde personen iemand toe die dicht bij je staat, zodat dit niet nog eens gebeurt.';

  @override
  String get recoverNoneBio =>
      'Op deze telefoon is geen vertrouwde persoon ingesteld. Log in met je vingerafdruk en stel een nieuw wachtwoord in via Instellingen → Beveiliging → Hoofdwachtwoord wijzigen.';

  @override
  String get rn120 =>
      '• Vertrouwde personen: als je je hoofdwachtwoord vergeet, kan iemand die dicht bij je staat, zoals je partner of kind, je helpen je kluis te openen. Twee telefoons naast elkaar, met QR-codes; zonder internet en gratis. Instellingen → Beveiliging → Vertrouwde personen.\n• “Wachtwoord vergeten” is toegevoegd aan het vergrendelscherm.';

  @override
  String get importTitle => 'Importeren uit andere app';

  @override
  String get importDesc =>
      'Google Wachtwoordmanager, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass en andere, of een lijst uit je notities.';

  @override
  String get importProBody =>
      'Je items uit een andere wachtwoordmanager of je eigen lijst in één keer naar MÜHÜR overzetten is een Pro-functie.';

  @override
  String get importIntro =>
      'Kies een bestand dat uit een andere app is geëxporteerd, of plak je wachtwoordlijst als tekst. Bestanden en tekst worden alleen op deze telefoon gelezen; er wordt geen internet gebruikt. Je controleert de items eerst en er wordt niets toegevoegd zonder jouw bevestiging.';

  @override
  String get importPick => 'Bestand kiezen';

  @override
  String get importHowTitle => 'Hoe krijg ik het bestand?';

  @override
  String get importHowGoogle =>
      'Google Wachtwoordmanager: open Wachtwoordmanager → Instellingen → Wachtwoorden exporteren.';

  @override
  String get importHowOther =>
      'Bitwarden, Proton Pass, 1Password, LastPass, Dashlane, NordPass, Keeper, Apple Wachtwoorden, Firefox, Edge: gebruik “Exporteren” in de instellingen van de app en kies CSV.';

  @override
  String get importHowExcel =>
      'Je eigen lijst: sla hem in Excel op als “CSV”. Kolomnamen zoals Site, Gebruikersnaam en Wachtwoord in de eerste rij worden automatisch herkend.';

  @override
  String get importBadFile =>
      'Dit bestand kan niet worden gelezen. Kies een CSV-, tekst-, Samsung Pass- (.spass) of KeePass-bestand (.kdbx).';

  @override
  String get importEmpty =>
      'Er zijn geen items om te importeren gevonden in het bestand.';

  @override
  String importDetected(String source) {
    return 'Herkend formaat: $source';
  }

  @override
  String get importMapTitle => 'Kolommen koppelen';

  @override
  String get importMapHint =>
      'De kolomnamen worden niet herkend. Kies wat elke kolom bevat; eronder staat een voorbeeldwaarde uit het bestand.';

  @override
  String get importHasHeader => 'Eerste rij bevat kolomnamen';

  @override
  String importColumnN(int n) {
    return 'Kolom $n';
  }

  @override
  String get importColIgnore => 'Niet gebruiken';

  @override
  String get importColTitle => 'Titel';

  @override
  String get importColUrl => 'Webadres';

  @override
  String get importColUser => 'Gebruikersnaam / e-mail';

  @override
  String get importColPassword => 'Wachtwoord';

  @override
  String get importColTotp => '2FA-sleutel';

  @override
  String get importColNotes => 'Notitie';

  @override
  String get importNext => 'Doorgaan';

  @override
  String get importNeedPassword =>
      'Kies een kolom Wachtwoord, of een kolom Gebruikersnaam samen met een kolom Titel of Webadres.';

  @override
  String get importReviewTitle => 'Items controleren';

  @override
  String get importReviewHint =>
      'Vink uit wat je niet wilt toevoegen. Tik rechts op het pictogram om de categorie van een item te wijzigen.';

  @override
  String get importNew => 'Nieuw';

  @override
  String get importChanged => 'Ander wachtwoord';

  @override
  String get importChangedHint =>
      'Staat al in MÜHÜR met dezelfde site en gebruikersnaam, maar met een ander wachtwoord. Als je het aanvinkt, wordt het wachtwoord bijgewerkt; het oude blijft in de wachtwoordgeschiedenis.';

  @override
  String get importSame => 'Al in MÜHÜR';

  @override
  String get importSameHint =>
      'Deze items staan al in MÜHÜR en worden niet geïmporteerd.';

  @override
  String get importChangeCategory => 'Categorie wijzigen';

  @override
  String importGo(int n) {
    return 'Importeren ($n)';
  }

  @override
  String importWorking(int done, int total) {
    return 'Bezig met importeren… $done/$total';
  }

  @override
  String get importDoneTitle => 'Importeren voltooid';

  @override
  String importDoneBody(int added, int updated, int skipped) {
    return 'Toegevoegd: $added · Wachtwoord bijgewerkt: $updated · Overgeslagen: $skipped';
  }

  @override
  String get importDeleteFile =>
      'Belangrijk: het gekozen bestand bevat je wachtwoorden als leesbare tekst. Verwijder het van je telefoon (bijvoorbeeld uit de map Downloads) en ook van je computer als het daar staat.';

  @override
  String get importUntitled => 'Item zonder titel';

  @override
  String get trustedConfirmScan => 'Bevestigingscode scannen';

  @override
  String get trustedConfirmHint =>
      'Scan de bevestigingscode op de andere telefoon';

  @override
  String trustedConfirmShow(String name) {
    return 'Laatste stap: laat $name deze bevestigingscode scannen met de eigen telefoon. Pas dan is het toevoegen voltooid.';
  }

  @override
  String get trustedConfirmWrong =>
      'Deze bevestigingscode hoort niet bij deze toevoeging. Scan de code die nu op de andere telefoon staat.';

  @override
  String get trustedHelpNone =>
      'Je bewaart nog voor niemand een herstelstuk. Als iemand die dicht bij je staat jou toevoegt als vertrouwde persoon, tik dan op dit scherm op “Vertrouwde persoon worden” en volg de stappen.';

  @override
  String get importPaste => 'Tekst plakken';

  @override
  String get importPasteTitle => 'Importeren uit tekst';

  @override
  String get importPasteHint =>
      'Plak hier je wachtwoordlijst uit Notities, WhatsApp of ergens anders. Items worden het best herkend als een lege regel ze scheidt; labels zoals “Gebruikersnaam:” en “Wachtwoord:” worden ook begrepen.';

  @override
  String get importPasteExample =>
      'Gmail\nGebruikersnaam: ali@gmail.com\nWachtwoord: ••••••\n\nInstagram - ali_123 - ••••••';

  @override
  String get importPasteFromClipboard => 'Plakken van klembord';

  @override
  String get importNothingFound =>
      'Er zijn geen items met een wachtwoord of gebruikersnaam in de tekst gevonden.';

  @override
  String get importDeleteText =>
      'Belangrijk: de geplakte tekst staat nog leesbaar op de plek waar je hem hebt gekopieerd (Notities, WhatsApp enz.). Als het importeren klopt, raden we aan hem daar te verwijderen. Het klembord is gewist.';

  @override
  String get importHowSamsung =>
      'Samsung Pass: gebruik “Gegevens exporteren” in de instellingen van Samsung Pass en stel een wachtwoord in; er ontstaat een .spass-bestand. Kies dat bestand hier en voer hetzelfde wachtwoord in.';

  @override
  String get importHowText =>
      'Een lijst in Notities of WhatsApp: kopieer de tekst en tik op “Tekst plakken”.';

  @override
  String get importSpassTitle => 'Samsung Pass-bestand';

  @override
  String get importSpassBody =>
      'Dit bestand is versleuteld. Voer het wachtwoord in dat je bij het exporteren uit Samsung Pass hebt ingesteld.';

  @override
  String get importSpassPassword => 'Exportwachtwoord';

  @override
  String get importSpassOpen => 'Openen';

  @override
  String get importSpassWrong => 'Verkeerd wachtwoord of beschadigd bestand.';

  @override
  String importSpassCardNote(String first, String last) {
    return 'Samsung Pass exporteert niet het volledige kaartnummer. Eerste 6 cijfers: $first, laatste 4 cijfers: $last.';
  }

  @override
  String get exportTitle => 'Exporteren naar andere app';

  @override
  String get exportDesc =>
      'Als versleuteld KeePass-bestand (.kdbx) of als CSV-bestand.';

  @override
  String get exportProBody =>
      'Je items exporteren naar een bestand dat een andere wachtwoordmanager kan openen is een Pro-functie. De versleutelde MÜHÜR-back-up en de Excel-export blijven gratis.';

  @override
  String get exportIntro =>
      'Exporteer je items naar een bestand om ze naar een andere wachtwoordmanager over te zetten. Items in de prullenbak worden niet meegenomen.';

  @override
  String get exportKdbx => 'KeePass (.kdbx) – versleuteld';

  @override
  String get exportKdbxDesc =>
      'Aanbevolen. Opent in KeePass, KeePassXC, KeePassDX en Strongbox. Alle velden en categorieën blijven behouden en het bestand wordt versleuteld met een wachtwoord dat jij kiest.';

  @override
  String get exportCsv => 'CSV – niet versleuteld';

  @override
  String get exportCsvDesc =>
      'De meeste apps kunnen het importeren, zoals Google Wachtwoordmanager, Bitwarden, Proton Pass en 1Password. Het bestand is niet versleuteld; verwijder het als je klaar bent.';

  @override
  String get exportFilePassword => 'Bestandswachtwoord';

  @override
  String get exportFilePasswordAgain => 'Bestandswachtwoord (opnieuw)';

  @override
  String get exportFilePasswordHint =>
      'Dit wachtwoord is nodig om het bestand te openen. MÜHÜR bewaart het niet; als je het vergeet, kan het bestand niet worden geopend.';

  @override
  String get exportCsvWarn =>
      'Dit bestand wordt niet versleuteld. Iedereen die het opent, kan al je wachtwoorden zien.';

  @override
  String get exportCsvAgree =>
      'Ik begrijp het; ik ben verantwoordelijk voor de veiligheid van dit bestand.';

  @override
  String get exportWorking => 'Bestand wordt voorbereid…';

  @override
  String get exportSaved => 'Bestand opgeslagen.';

  @override
  String get exportFailed => 'Het bestand kon niet worden gemaakt.';

  @override
  String get exportEmpty => 'Er zijn geen items om te exporteren.';

  @override
  String get importHowKeepass =>
      'KeePass / KeePassXC: kies je .kdbx-bestand en voer het databasewachtwoord in. Databases die een sleutelbestand nodig hebben, worden niet ondersteund.';

  @override
  String get importKdbxTitle => 'KeePass-database';

  @override
  String get importKdbxBody =>
      'Dit bestand is versleuteld. Voer het hoofdwachtwoord van de KeePass-database in. Bestanden met sterke instellingen kunnen tot een minuut nodig hebben om te openen.';

  @override
  String get importKdbxPassword => 'Databasewachtwoord';

  @override
  String get importKdbxWrong =>
      'Verkeerd wachtwoord, of de database heeft een sleutelbestand nodig.';

  @override
  String get importKdbxFailed => 'Dit KeePass-bestand kon niet worden geopend.';

  @override
  String get importKdb1 =>
      'Het oude formaat KeePass 1 (.kdb) wordt niet ondersteund. Sla het bestand in KeePass op als .kdbx en probeer het opnieuw.';

  @override
  String get importOpening => 'Bestand wordt geopend… Dit kan even duren.';

  @override
  String get rn130 =>
      '• Importeren (Pro): zet je items in één keer over uit Google Wachtwoordmanager, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass en andere, of uit een lijst in Notities of WhatsApp. Je controleert de items eerst.\n• Exporteren (Pro): sla je items op in een versleuteld KeePass-bestand (.kdbx) of in een CSV-bestand dat andere apps kunnen lezen.\n• Je vindt beide onder Instellingen → Back-up.';

  @override
  String get rn140 =>
      '• Automatisch invullen is soepeler: tik je op een inlogveld, dan opent MÜHÜR als een kleine kaart boven de app waarin je zit, zodat je die niet verlaat.\n• Biometrisch ontgrendelen start vanzelf en bij één duidelijke overeenkomst worden gebruikersnaam en wachtwoord meteen ingevuld.\n• Nieuwe instelling “Invulsessie” (Instellingen → Beveiliging): na het ontgrendelen kan MÜHÜR 30 sec, 1 min of 5 min zonder te vragen opnieuw invullen. Standaard: uit.';
}
