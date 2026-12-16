// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'MÜHÜR';

  @override
  String get catBanks => 'Bancos';

  @override
  String get catWebsites => 'Sites';

  @override
  String get catEmails => 'E-mails';

  @override
  String get catSocial => 'Redes sociais';

  @override
  String get catBusiness => 'Trabalho';

  @override
  String get catOther => 'Outros';

  @override
  String get setupTitle => 'Criar senha mestra';

  @override
  String get setupInfo =>
      'Esta senha não pode ser recuperada. Se você esquecê-la, seus dados nunca poderão ser abertos.';

  @override
  String get masterPassword => 'Senha mestra';

  @override
  String get confirmPassword => 'Confirmar senha';

  @override
  String get changeMasterPassword => 'Alterar senha mestra';

  @override
  String get currentPassword => 'Senha atual';

  @override
  String get newPassword => 'Nova senha';

  @override
  String get newPasswordSame => 'A nova senha deve ser diferente da atual.';

  @override
  String get change => 'Alterar';

  @override
  String get masterPasswordChanged => 'Senha mestra alterada.';

  @override
  String get changePasswordFailed =>
      'Não foi possível alterar a senha. Tente novamente.';

  @override
  String get passwordTooShort => 'Use pelo menos 8 caracteres.';

  @override
  String get passwordNeedsMix =>
      'Use letras minúsculas e maiúsculas e um número.';

  @override
  String get reqLength => 'Pelo menos 8 caracteres';

  @override
  String get reqLower => 'Uma minúscula';

  @override
  String get reqUpper => 'Uma maiúscula';

  @override
  String get reqDigit => 'Um número';

  @override
  String get reqSpecial => 'Um caractere especial (!@#...) – opcional';

  @override
  String get reqOptional => 'opcional';

  @override
  String get passwordsDontMatch => 'As senhas não coincidem.';

  @override
  String get createVault => 'Criar';

  @override
  String get unlock => 'Abrir';

  @override
  String get wrongPassword => 'Senha mestra incorreta.';

  @override
  String lockedOut(int seconds) {
    return 'Muitas tentativas. Tente novamente em $seconds segundos.';
  }

  @override
  String get enableBiometricsQ => 'Ativar o desbloqueio biométrico?';

  @override
  String get enable => 'Ativar';

  @override
  String get notNow => 'Agora não';

  @override
  String get biometricReason => 'Desbloquear o MÜHÜR';

  @override
  String get lockNow => 'Bloquear';

  @override
  String get all => 'Tudo';

  @override
  String get noEntries => 'Nenhum item ainda';

  @override
  String get searchHint => 'Buscar título, domínio, tag';

  @override
  String get addEntry => 'Novo item';

  @override
  String get editEntry => 'Editar item';

  @override
  String get title => 'Título';

  @override
  String get category => 'Categoria';

  @override
  String get domain => 'Domínio (ex.: example.com)';

  @override
  String get tags => 'Tag';

  @override
  String get fields => 'Campos';

  @override
  String get addField => 'Novo campo';

  @override
  String get typeText => 'Texto';

  @override
  String get sensitive => 'Ocultar valor';

  @override
  String get save => 'Salvar';

  @override
  String get delete => 'Excluir';

  @override
  String get moveToTrash => 'Para a lixeira';

  @override
  String get trash => 'Lixeira';

  @override
  String get trashKeepFor => 'Manter na lixeira por';

  @override
  String get trashHint =>
      'Os itens excluídos ficam criptografados na lixeira e podem ser restaurados. Eles são apagados de vez após esse número de dias, na próxima vez que o cofre for desbloqueado. Encurtar o prazo também remove itens mais antigos da lixeira. Esvaziar a lixeira não pode ser desfeito.';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '$count dia',
    );
    return '$_temp0';
  }

  @override
  String get openTrash => 'Lixeira';

  @override
  String get trashEmpty => 'A lixeira está vazia.';

  @override
  String get restore => 'Restaurar';

  @override
  String get deleteForever => 'Apagar';

  @override
  String get deleteForeverConfirm =>
      'Apagar este item de vez? Não é possível desfazer.';

  @override
  String trashDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count dias',
      one: 'Falta $count dia',
    );
    return '$_temp0';
  }

  @override
  String get emptyTrashNow => 'Esvaziar';

  @override
  String emptyTrashConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '$count item',
    );
    return 'Apagar de vez $_temp0 da lixeira? Não é possível desfazer.';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get deleteConfirm =>
      'Mover este item para a lixeira? Você poderá restaurá-lo até a lixeira ser esvaziada.';

  @override
  String get titleRequired => 'O título é obrigatório.';

  @override
  String get fieldUsername => 'Usuário';

  @override
  String get fieldPassword => 'Senha';

  @override
  String get fieldIban => 'IBAN';

  @override
  String get fieldNote => 'Notas';

  @override
  String get copy => 'Copiar';

  @override
  String get settings => 'Ajustes';

  @override
  String get settingsSecurity => 'Segurança';

  @override
  String get settingsBackup => 'Backup';

  @override
  String get settingsGeneral => 'Geral';

  @override
  String get settingsAbout => 'Sobre';

  @override
  String get autoLock => 'Bloqueio automático';

  @override
  String get immediately => 'Imediato';

  @override
  String get copyTimer => 'Tempo de cópia';

  @override
  String get copyTimerHint =>
      'Os dados copiados são apagados da área de transferência após esse tempo, e o cofre fica desbloqueado até lá.';

  @override
  String secondsShort(int seconds) {
    return '$seconds s';
  }

  @override
  String get biometricUnlock => 'Biometria';

  @override
  String get generator => 'Gerador';

  @override
  String get generate => 'Gerar';

  @override
  String get length => 'Tamanho';

  @override
  String get lowercase => 'Minúsculas (a-z)';

  @override
  String get uppercase => 'Maiúsculas (A-Z)';

  @override
  String get digits => 'Números (0-9)';

  @override
  String get symbols => 'Símbolos (!@#...)';

  @override
  String get avoidAmbiguous => 'Sem caracteres parecidos (O/0, l/1)';

  @override
  String get regenerate => 'Nova';

  @override
  String get usePassword => 'Usar';

  @override
  String get strengthWeak => 'Fraca';

  @override
  String get strengthFair => 'Razoável';

  @override
  String get strengthGood => 'Boa';

  @override
  String get strengthStrong => 'Forte';

  @override
  String get scan => 'Escanear';

  @override
  String get scanHint =>
      'Mantenha a câmera parada sobre o texto. No modo IBAN, ele é detectado automaticamente.';

  @override
  String get scanning => 'Escaneando...';

  @override
  String get ibanCorrected =>
      'Possivelmente corrigido após um erro de OCR. Confira com atenção.';

  @override
  String get cameraError =>
      'Câmera indisponível. Verifique a permissão da câmera.';

  @override
  String get editBeforeUse => 'Conferir e editar';

  @override
  String get useValue => 'Usar';

  @override
  String get scanIsThis => 'É este?';

  @override
  String get scanNo => 'Não';

  @override
  String get scanYes => 'Sim';

  @override
  String get brandName => 'MÜHÜR';

  @override
  String get brandSubtitle => 'Gerenciador de senhas';

  @override
  String get tagline =>
      'SELE seus dados digitais.\nSem servidores. Só você e seus dados.\nMÜHÜR: o cadeado mais seguro para sua memória digital.';

  @override
  String get login => 'ENTRAR';

  @override
  String get infoTitle => 'Sobre o MÜHÜR';

  @override
  String get infoBody =>
      'O MÜHÜR guarda suas senhas criptografadas somente neste dispositivo. Não há conta nem servidor.\n\nSua senha mestra não pode ser recuperada. Se você esquecê-la, seus dados não poderão ser abertos, então mantenha um backup criptografado.';

  @override
  String get understandNoRecovery =>
      'Entendo que uma senha mestra esquecida não pode ser recuperada.';

  @override
  String get close => 'Fechar';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Padrão do sistema';

  @override
  String get sectionLanguage => 'IDIOMA';

  @override
  String get sectionExperience => 'EXPERIÊNCIA';

  @override
  String get sectionAppearance => 'APARÊNCIA';

  @override
  String get panelDarkness => 'Opacidade dos painéis';

  @override
  String get panelDarknessDesc =>
      'Deixa painéis e cartões mais ou menos transparentes';

  @override
  String get backgroundTitle => 'Fundo';

  @override
  String get backgroundDim => 'Escurecer';

  @override
  String get backgroundDimDesc =>
      'Deixa a imagem de fundo mais escura ou mais clara';

  @override
  String get bgBronze => 'Bronze';

  @override
  String get bgEmber => 'Brasa';

  @override
  String get bgSapphire => 'Safira';

  @override
  String get bgObsidian => 'Obsidiana';

  @override
  String get bgLumen => 'Lumen';

  @override
  String get smartGuide => 'Dicas';

  @override
  String get smartGuideDesc =>
      'Mostra dicas curtas na primeira vez que você usa um recurso';

  @override
  String get haptics => 'Vibração';

  @override
  String get hapticsDesc =>
      'Vibração curta ao desbloquear com a digital e ao copiar';

  @override
  String get reduceAnimations => 'Sem animações';

  @override
  String get reduceAnimationsDesc =>
      'Desativa todas as animações do app: o balanço e o brilho do ícone de ajuda, o menu de ajuda, as transições de página, as caixas de diálogo e a linha do scanner. Útil em aparelhos mais lentos e para pessoas sensíveis a movimento.';

  @override
  String get resetTips => 'Redefinir dicas';

  @override
  String get resetTipsDesc =>
      'Mostrar de novo a animação de ajuda e todas as dicas';

  @override
  String get tipsResetDone => 'As dicas serão mostradas de novo';

  @override
  String get tipLongPress =>
      'Dica: toque e segure um item para selecioná-lo e depois exclua vários de uma vez.';

  @override
  String get statTotal => 'Total';

  @override
  String get statReused => 'Repetidas';

  @override
  String get planFree => 'GRÁTIS';

  @override
  String get screenshotAllow => 'Permitir capturas';

  @override
  String get screenshotAllowHint =>
      'A proteção de tela é desligada pelo tempo definido abaixo e depois volta a ligar sozinha.';

  @override
  String get backupSection => 'BACKUP CRIPTOGRAFADO';

  @override
  String get backupExport => 'Criar backup';

  @override
  String get backupExportDesc =>
      'Salva todos os itens, incluindo a lixeira, em um arquivo protegido por uma senha de backup. Guarde o arquivo em um lugar seguro.';

  @override
  String get backupImport => 'Restaurar';

  @override
  String get backupImportDesc =>
      'Adiciona os itens de um arquivo de backup. Itens existentes nunca são substituídos nem excluídos.';

  @override
  String get backupPasswordTitle => 'Senha do backup';

  @override
  String get backupPasswordInfo =>
      'Esta senha protege o arquivo de backup. Ela pode ser diferente da sua senha mestra. Se você esquecê-la, o backup não poderá ser aberto.';

  @override
  String get backupEnterPassword => 'Digite a senha do backup';

  @override
  String get backupContinue => 'Avançar';

  @override
  String get backupSaved => 'Backup salvo';

  @override
  String get backupFailed => 'Não foi possível criar o backup';

  @override
  String backupRestored(int added, int skipped) {
    return '$added adicionados, $skipped já existiam';
  }

  @override
  String get backupWrongPassword => 'Senha do backup incorreta';

  @override
  String get backupInvalidFile =>
      'Este não é um arquivo de backup válido do MÜHÜR';

  @override
  String get backupReminderTitle => 'Lembrete de backup';

  @override
  String get backupReminderDesc =>
      'Avisa na tela inicial quando seu último backup for mais antigo que isso. Use 0 para desativar.';

  @override
  String get backupReminderOff => 'Desligado';

  @override
  String get backupReminderNever =>
      'Você ainda não fez nenhum backup. Faça agora para não perder suas senhas.';

  @override
  String backupReminderAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Seu último backup foi há $days dias.',
      one: 'Seu último backup foi há $days dia.',
    );
    return '$_temp0';
  }

  @override
  String get backupReminderNow => 'Fazer backup';

  @override
  String get backupReminderLater => 'Depois';

  @override
  String get statusScreenOn =>
      'Proteção de tela ativada: capturas e gravação de tela bloqueadas';

  @override
  String get statusScreenOff =>
      'Proteção de tela desativada por enquanto: capturas permitidas';

  @override
  String get statusBackupNever =>
      'Nenhum backup ainda. Crie um em Ajustes > Backup';

  @override
  String statusBackupOk(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Último backup: há $days dias',
      one: 'Último backup: ontem',
      zero: 'Backup feito hoje',
    );
    return '$_temp0';
  }

  @override
  String statusBackupOverdue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Backup atrasado: o último foi há $days dias',
      one: 'Backup atrasado: o último foi há $days dia',
    );
    return '$_temp0';
  }

  @override
  String statusTrash(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens na lixeira',
      one: '$count item na lixeira',
      zero: 'A lixeira está vazia',
    );
    return '$_temp0';
  }

  @override
  String get statusBiometricOn => 'Desbloqueio biométrico ativado';

  @override
  String get statusBiometricOff =>
      'Desbloqueio biométrico desativado (toque para configurar)';

  @override
  String get helpStatusScreen =>
      'Ícone de escudo: proteção de tela (verde = ativada, apagado = desativada)';

  @override
  String get helpStatusBackup =>
      'Ícone de backup: status do backup (verde = recente, apagado = backup pendente)';

  @override
  String get helpStatusTrash =>
      'Ícone da lixeira: itens excluídos (número = itens aguardando, toque para abrir)';

  @override
  String get helpStatusBiometric =>
      'Ícone de digital: desbloqueio biométrico (verde = ativado, toque para mudar)';

  @override
  String get helpTitle => 'Ajuda';

  @override
  String get helpMenuTitle => 'Como usar?';

  @override
  String get helpAdd => 'Botão +: adicionar um item';

  @override
  String get helpTap => 'Toque em um cartão: ver detalhes';

  @override
  String get helpLongPress => 'Toque longo: selecionar e excluir';

  @override
  String get helpSearch => 'Busca: encontre rápido';

  @override
  String get helpCategories => 'Categorias: filtre seus itens';

  @override
  String get helpLock => 'Ícone de cadeado: bloquear o cofre agora';

  @override
  String get helpSettings => 'Ajustes: backup, bloqueio automático e mais';

  @override
  String get helpStats => 'Painel inferior: resumo do cofre';

  @override
  String deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mover os $count itens selecionados para a lixeira?',
      one: 'Mover o item selecionado para a lixeira?',
    );
    return '$_temp0';
  }

  @override
  String get fcBankName => 'Nome do banco';

  @override
  String get fcInternetBankingPassword => 'Senha do internet banking';

  @override
  String get fcCardPin => 'PIN do cartão';

  @override
  String get fcCardNumber => 'Nº do cartão';

  @override
  String get fcExpiryDate => 'Validade';

  @override
  String get fcCvv => 'CVV / CVC';

  @override
  String get fcCustomerServiceNo => 'Nº do suporte';

  @override
  String get fcCustomerNoTc => 'Nº do cliente / CPF';

  @override
  String get fcAccountType => 'Tipo de conta';

  @override
  String get fcPhoneBankingPassword => 'Senha do telefone';

  @override
  String get fcSwiftBic => 'SWIFT / BIC';

  @override
  String get fcCardStatementDate => 'Fatura / Vencimento';

  @override
  String get fcAccountTitle => 'Titular da conta';

  @override
  String get fcEmailAddress => 'E-mail';

  @override
  String get fcRecoveryEmail => 'E-mail de recuperação';

  @override
  String get fcRecoveryPhone => 'Telefone de recuperação';

  @override
  String get fc2faBackupCodes => '2FA / Códigos de backup';

  @override
  String get fcSecurityQA => 'Pergunta de segurança';

  @override
  String get fcPasswordChangeDate => 'Senha alterada em';

  @override
  String get fcPlatformTitle => 'Plataforma / Título';

  @override
  String get fcUsernameProfileId => 'Usuário / ID do perfil';

  @override
  String get fcRegisteredEmail => 'E-mail cadastrado';

  @override
  String get fcRegisteredPhone => 'Telefone cadastrado';

  @override
  String get fcProfileUrl => 'URL do perfil';

  @override
  String get fcAccountTypeStatus => 'Tipo / Status da conta';

  @override
  String get fcLinkedMainAccount => 'Conta vinculada';

  @override
  String get fc2faSecretKey => 'Chave secreta 2FA';

  @override
  String get fcServiceName => 'Instituição';

  @override
  String get fcCompanyName => 'Nome da empresa';

  @override
  String get fcCorporateUserId => 'Usuário / ID corporativo';

  @override
  String get fcPanelUrl => 'URL do painel';

  @override
  String get fcDepartmentPosition => 'Departamento / Cargo';

  @override
  String get fcLicenseCode => 'Cliente / Licença';

  @override
  String get fcSupportContact => 'Contato de suporte';

  @override
  String get fcSiteName => 'Nome do site';

  @override
  String get fcWebAddress => 'URL do site';

  @override
  String get fcUsernameEmail => 'Usuário / E-mail';

  @override
  String get pickFieldTitle => 'Escolha um campo';

  @override
  String get generatorSettings => 'Ajustes do gerador';

  @override
  String get saveAndExit => 'Salvar e sair';

  @override
  String get customField => 'Campo personalizado';

  @override
  String get customFieldName => 'Nome do campo';

  @override
  String get customFieldType => 'Tipo do campo';

  @override
  String get customTypeText => 'Texto';

  @override
  String get customTypeNote => 'Nota';

  @override
  String get customTypePassword => 'Senha';

  @override
  String get customTypeDate => 'Data';

  @override
  String get customTypePhone => 'Telefone';

  @override
  String get orphanVaultTitle => 'Cofre antigo encontrado';

  @override
  String get orphanVaultBody =>
      'Há um arquivo de cofre antigo neste dispositivo, mas as chaves dele não podem ser lidas, então ele não pode ser aberto. Se você continuar, esses dados antigos serão apagados. Se tiver um backup, crie um novo cofre e restaure-o depois.';

  @override
  String get orphanVaultReplace => 'Apagar e continuar';

  @override
  String get forgotOldPassword => 'Não lembro minha senha atual';

  @override
  String get useCurrentPassword => 'Usar minha senha atual';

  @override
  String get forgotPasswordBioHint =>
      'Confirme com sua digital para definir uma nova senha mestra. Seus itens continuam como estão.';

  @override
  String get bioConfirmFailed =>
      'A confirmação biométrica falhou ou foi cancelada.';

  @override
  String get biometricChangedBody =>
      'Suas configurações de digital ou rosto mudaram, então o login biométrico foi desativado para sua segurança.';

  @override
  String get limitReachedTitle => 'Limite gratuito atingido';

  @override
  String limitReachedBody(int count) {
    return 'A versão gratuita guarda até $count itens por categoria. Exclua um item ou assine o Pro para ter itens ilimitados.';
  }

  @override
  String get scanLimitTitle => 'Escaneamentos grátis esgotados';

  @override
  String scanLimitBody(int count) {
    return 'Você usou seus $count escaneamentos grátis. Assine o Pro para escanear sem limite.';
  }

  @override
  String backupRestoreLimited(int added, int limited) {
    return '$added adicionados, $limited não restaurados (limite gratuito atingido). Seu arquivo de backup não foi alterado.';
  }

  @override
  String get aboutProtectionTitle => 'Como seus dados são protegidos';

  @override
  String get aboutProtectionBody =>
      'Tudo o que você salva fica protegido por criptografia forte neste celular. Só a sua senha mestra pode abrir; ela não é guardada em lugar nenhum, nem pelo MÜHÜR. Sem ela, os dados são ilegíveis.';

  @override
  String get aboutOfflineTitle => 'Funciona offline';

  @override
  String get aboutOfflineBody =>
      'O MÜHÜR nunca se conecta à internet. Não há conta, servidor nem nuvem. Suas senhas ficam neste celular, a menos que você mesmo as exporte, como backup criptografado ou como arquivo do Excel.';

  @override
  String get aboutRights => 'Todos os direitos reservados.';

  @override
  String statusClipboard(int seconds) {
    return 'A área de transferência será limpa em $seconds s. Toque para limpar agora.';
  }

  @override
  String get helpStatusClipboard =>
      'Ícone da área de transferência: valor copiado (número = segundos até limpar, toque para limpar agora)';

  @override
  String aboutVersionLine(String version) {
    return 'Versão $version';
  }

  @override
  String get aboutReleaseNotes => 'Notas da versão';

  @override
  String get aboutHowTitle => 'Como funciona';

  @override
  String get aboutStoryTitle => 'A história do MÜHÜR';

  @override
  String get aboutDeveloperTitle => 'Quem está por trás do MÜHÜR';

  @override
  String get aboutPrivacySection => 'POLÍTICA DE PRIVACIDADE';

  @override
  String get aboutPermissionsTitle => 'Permissões e dados';

  @override
  String get aboutSupportSection => 'SUPORTE';

  @override
  String get aboutRate => 'Avaliar no Google Play';

  @override
  String get aboutRateDesc =>
      'Deixe uma nota ou um comentário na página da loja';

  @override
  String get aboutInBrief => 'Em resumo';

  @override
  String get aboutTechnical => 'Detalhes técnicos';

  @override
  String get aboutProtectionTech =>
      '• O cofre é criptografado com uma chave aleatória de 256 bits. Essa chave é selada com AES-256-GCM usando uma chave derivada da sua senha mestra com Argon2id (32 MiB de memória, 3 passagens). As configurações de derivação ficam ligadas ao selo, então qualquer adulteração é detectada.\n• O banco de dados é criptografado com SQLCipher; a chave dele é derivada da chave do cofre com HKDF-SHA256.\n• Campos sensíveis são criptografados de novo com AES-256-GCM e ligados ao seu item e campo.\n• Depois de 5 senhas erradas, o app espera 30 segundos, dobrando a cada vez, até 1 hora. Mudar o relógio do celular não encurta a espera.\n• O desbloqueio biométrico só aceita biometria forte (classe 3) e é desativado se uma nova digital ou um novo rosto for cadastrado. Na maioria dos celulares, o reconhecimento facial não atinge esse nível, por isso normalmente só a digital pode ser usada.\n• Capturas e gravações de tela são bloqueadas, o cofre é bloqueado quando você sai do app e os valores copiados são marcados como sensíveis e apagados automaticamente.';

  @override
  String get aboutOfflineTech =>
      '• A versão publicada do app não tem permissão de internet nem de rede; elas são removidas mesmo que uma biblioteca as peça.\n• O backup na nuvem e a transferência para outro aparelho estão desativados: os dados do app não são copiados para fora do celular.\n• O reconhecimento de texto usa um modelo incluído no app e funciona no celular; as imagens da câmera são processadas na memória e nunca salvas.\n• Os dados só saem do celular se você mesmo os exportar: como arquivo de backup criptografado ou como arquivo do Excel sem criptografia, cuja segurança é sua responsabilidade.';

  @override
  String get aboutPermissionsBody =>
      'O MÜHÜR não coleta dados pessoais, não mostra anúncios, não usa ferramentas de análise e não compartilha nada com ninguém. Ele só pede a câmera (para escanear texto) e a biometria (para desbloquear). As assinaturas são gerenciadas pelo Google Play; o app nunca vê seus dados de pagamento. Ao excluir o app, todos os dados dele são apagados. Antes disso, você pode exportar seus itens para o Excel; a segurança desse arquivo é sua responsabilidade.';

  @override
  String get aboutPermissionsTech =>
      '• Câmera: usada só com o scanner aberto; nenhuma foto é salva e nenhum som é gravado.\n• Biometria: sua digital ou seu rosto são verificados pela janela do sistema do celular; o MÜHÜR nunca recebe esses dados.\n• Arquivos: acesso só quando você escolhe onde salvar ou abrir um backup ou um arquivo do Excel.\n• Sem conta, sem servidor, sem identificadores de rastreamento ou publicidade.\n• O download e a compra de assinaturas são feitos pelo Google Play, conforme a política de privacidade do Google.';

  @override
  String get how1T => 'Cofre e senha mestra';

  @override
  String get how1B =>
      'Tudo fica guardado em um cofre criptografado neste celular. Só a sua senha mestra abre o cofre. Ela não pode ser recuperada: escolha uma que você vá lembrar e faça um backup.';

  @override
  String get how2T => 'Itens e categorias';

  @override
  String get how2B =>
      'As categorias são fixas: Bancos, Sites, E-mails, Redes sociais, Trabalho e Outros. Ao adicionar um item com o botão +, você escolhe a categoria dele, que traz os campos adequados. Não é possível criar novas categorias, mas com \"Novo campo\" você adiciona campos a um item: escolha um da lista ou crie um \"Campo personalizado\" com o nome que quiser.';

  @override
  String get how3T => 'Copiar com segurança';

  @override
  String get how3B =>
      'Toque em um campo para copiá-lo. A área de transferência se limpa sozinha depois do tempo que você definir. O ícone na tela inicial mostra a contagem regressiva; toque nele para limpar na hora.';

  @override
  String get how4T => 'Escanear com a câmera';

  @override
  String get how4B =>
      'Aponte a câmera para um cartão ou documento para ler um IBAN ou texto em vez de digitar. Confira o resultado antes de salvar.';

  @override
  String get how5T => 'Lixeira';

  @override
  String get how5B =>
      'Os itens excluídos ficam criptografados na lixeira e podem ser restaurados até o fim do prazo que você definir.';

  @override
  String get how6T => 'Backup e restauração';

  @override
  String get how6B =>
      'Crie um arquivo de backup criptografado com senha própria e guarde-o em um lugar seguro. A restauração só adiciona itens; os existentes nunca são substituídos.';

  @override
  String get how7T => 'Bloqueio e biometria';

  @override
  String get how7B =>
      'O cofre é bloqueado assim que você sai do app. Ative a biometria para abri-lo com a digital (ou com o rosto nos celulares compatíveis).';

  @override
  String get storyBody =>
      'Toda grande invenção começa com alguém tentando resolver um pequeno problema da própria vida. A história do MÜHÜR é exatamente assim: uma jornada sincera, mas determinada, nascida de uma memória que se perde no caos do mundo digital e do instinto de proteger o que é seu.\n\nTudo começou com aquela pausa irritante causada por uma única senha esquecida. Projetei o MÜHÜR como um refúgio pessoal que funciona só no meu próprio aparelho, sem depender de servidores de nuvem de terceiros. Com o tempo, percebi que outras pessoas também queriam a privacidade digital de volta.\n\nHoje o MÜHÜR existe para todos que querem manter seus dados totalmente sob o próprio controle, sem confiá-los a nenhum servidor.\n\nSele o cadeado mais seguro da sua memória digital.';

  @override
  String get devBody =>
      'O MÜHÜR é um projeto independente de UEK DESIGNER, criado e desenvolvido na Turquia. Obrigado por usar o MÜHÜR.';

  @override
  String get rn100 =>
      '• Primeira versão.\n• Cofre criptografado no celular, aberto com uma senha mestra (Argon2id + AES-256).\n• Campos prontos para bancos, sites, e-mail, redes sociais e contas de trabalho.\n• Gerador de senhas com indicador de força.\n• Leitura de IBAN e texto com a câmera.\n• Desbloqueio com digital (e rosto nos celulares compatíveis).\n• Backup e restauração criptografados.\n• Exportação para Excel (sem criptografia, sob sua responsabilidade).\n• Lixeira com limpeza automática.\n• Resumo do cofre mostrando senhas repetidas.\n• Códigos de verificação em duas etapas, adicionados por código QR.\n• Histórico de senhas e saúde do cofre.\n• Teste grátis do Pro por 14 dias, sem cartão.\n• Bloqueio automático, proteção de tela e contagem regressiva da área de transferência.\n• Funciona totalmente offline.\n• 18 idiomas.';

  @override
  String get excelExport => 'Exportar para Excel';

  @override
  String get excelExportDesc =>
      'Arquivo .xlsx sem criptografia com seus itens, por exemplo antes de excluir o app';

  @override
  String get excelExportWarnTitle => 'Exportação sem criptografia';

  @override
  String get excelExportWarn =>
      'O arquivo do Excel NÃO é criptografado. Qualquer pessoa que tiver o arquivo pode ler todas as suas senhas. Onde você o guarda, com quem compartilha e excluí-lo depois são inteiramente sua responsabilidade. Os itens da lixeira não são incluídos.';

  @override
  String get excelExportAgree =>
      'Entendi: a segurança do arquivo é minha responsabilidade.';

  @override
  String get excelExportSaved =>
      'Arquivo do Excel salvo. Exclua-o quando não precisar mais dele.';

  @override
  String get excelExportFailed => 'Não foi possível criar o arquivo do Excel.';

  @override
  String get excelColDomain => 'Domínio';

  @override
  String get excelColUpdated => 'Última alteração';

  @override
  String get how8T => 'Exportar para Excel';

  @override
  String get how8B =>
      '\"Exportar para Excel\", nas configurações de backup, grava todos os seus itens (exceto a lixeira) em um arquivo .xlsx, com uma planilha por categoria. O arquivo não é criptografado: você confirma com a senha mestra e aceita que a segurança dele é sua responsabilidade. Exclua-o quando não precisar mais.';

  @override
  String get proFeatureTitle => 'Recurso Pro';

  @override
  String get proFieldsBody =>
      'Adicionar campos extras a um item é um recurso Pro. Os campos que você já adicionou continuam e podem ser editados.';

  @override
  String get proBiometricBody =>
      'Desbloquear com digital é um recurso Pro. Você sempre pode desbloquear com a senha mestra.';

  @override
  String get proBackgroundsBody =>
      'Fundos extras são um recurso Pro. O fundo padrão está sempre disponível.';

  @override
  String bioGraceWarn(String days) {
    return 'O desbloqueio com digital continua ativo por mais $days e depois é desativado. Confira se você lembra da sua senha mestra. Se esqueceu, crie uma nova com a digital em Configurações, em \"Alterar senha mestra\".';
  }

  @override
  String get genNewPassword => 'Gerar nova senha';

  @override
  String fieldRemoved(String label) {
    return 'Campo \"$label\" removido';
  }

  @override
  String get undo => 'Desfazer';

  @override
  String get proStatusActive => 'Sua assinatura Pro está ativa';

  @override
  String proStatusTrial(String days) {
    return 'Teste grátis: faltam $days';
  }

  @override
  String get proStatusFree => 'Plano gratuito';

  @override
  String get proTrialInfo =>
      'Quando o teste acabar, você passa automaticamente para o plano gratuito. Nenhum cartão é pedido e nada é apagado.';

  @override
  String get proFeatEntries => 'Itens ilimitados';

  @override
  String get proFeatEntriesDesc => 'Grátis: 3 por categoria';

  @override
  String get proFeatScan => 'Leitura ilimitada com a câmera';

  @override
  String get proFeatScanDesc =>
      'Cartões, IBAN, QR, notas e mais · plano grátis: 3 digitalizações';

  @override
  String get proFeatFields => 'Campos extras e personalizados';

  @override
  String get proFeatFieldsDesc =>
      'Adicione a um item todos os campos de que precisar';

  @override
  String get proFeatBio => 'Desbloqueio com digital';

  @override
  String get proFeatBioDesc => 'Abra seu cofre com um toque';

  @override
  String get proFeatBg => 'Todos os fundos';

  @override
  String get proFeatBgDesc => 'Os 5 fundos';

  @override
  String get proFeatHealth => 'Saúde do cofre';

  @override
  String get proFeatHealthDesc =>
      'Veja quais senhas são fracas ou repetidas e vá direto ao item';

  @override
  String get proFeatTotp => 'Códigos de verificação em duas etapas';

  @override
  String get proFeatTotpDesc => 'Códigos gerados offline dentro do cofre';

  @override
  String get proFeatHistory => 'Histórico de senhas';

  @override
  String get proFeatHistoryDesc =>
      'Senhas antigas ficam guardadas para consulta';

  @override
  String get proYearly => 'Anual';

  @override
  String get proMonthly => 'Mensal';

  @override
  String get proPerYear => '/ ano';

  @override
  String get proPerMonth => '/ mês';

  @override
  String get proBestValue => 'Melhor custo-benefício';

  @override
  String get proSubscribe => 'Assinar';

  @override
  String get proRestore => 'Restaurar compra';

  @override
  String get proManage => 'Gerenciar assinatura';

  @override
  String get proFinePrint =>
      'O pagamento é feito pelo Google Play. A assinatura é renovada automaticamente até você cancelar, o que pode ser feito a qualquer momento no Google Play. Se a assinatura terminar, seus itens não são apagados.';

  @override
  String get proComingSoon =>
      'As compras serão liberadas quando o MÜHÜR for publicado no Google Play.';

  @override
  String get proSeePlans => 'Conhecer o Pro';

  @override
  String get proHealthBody =>
      'Ver quais itens têm senhas fracas ou repetidas é um recurso Pro. Os totais ficam sempre visíveis.';

  @override
  String get healthWeakHint =>
      'Curtas ou fáceis de adivinhar. Troque-as usando o gerador de senhas.';

  @override
  String get healthReusedHint =>
      'A mesma senha é usada em mais de um item. Se uma vazar, as outras também ficam em risco.';

  @override
  String get healthFairHint =>
      'Aceitáveis, mas poderiam ser mais longas e variadas.';

  @override
  String get healthAllGood =>
      'Nenhuma senha fraca ou repetida. Seu cofre está saudável.';

  @override
  String get proHistoryBody =>
      'Ver os valores anteriores de uma senha é um recurso Pro. As senhas que você altera no Pro ficam guardadas aqui.';

  @override
  String get historyEmpty =>
      'Esta senha ainda não foi alterada. Quando você alterá-la, o valor antigo aparecerá aqui.';

  @override
  String get historyNote =>
      'Os últimos 10 valores de cada campo de senha são guardados, criptografados como o resto do cofre. O histórico não entra nos backups.';

  @override
  String get historyClearQ =>
      'Toque em Excluir mais uma vez para apagar o histórico deste campo.';

  @override
  String get totpHint => 'Chave de configuração ou link otpauth://';

  @override
  String get totpInvalid =>
      'Esta chave não é válida. Cole a chave de configuração fornecida pelo site.';

  @override
  String get qrScan => 'Escanear código QR';

  @override
  String get qrScanHint =>
      'Aponte a câmera para o código QR que o site mostra ao configurar a verificação em duas etapas.';

  @override
  String get qrNot2fa => 'Este código QR não é um código de configuração 2FA.';

  @override
  String get qrMigration =>
      'Este é um código de transferência do Google Authenticator. Escaneie o código QR de configuração de cada site.';

  @override
  String get totpEmpty =>
      'Ainda não há chave. Escaneie o código QR para adicioná-la.';

  @override
  String get how9T => 'Verificação em duas etapas (2FA)';

  @override
  String get how9B =>
      'Em um item, toque em \"Novo campo\" e escolha \"Chave secreta 2FA\". Escaneie com o ícone ao lado do campo o código QR que o site mostra ao configurar a 2FA, ou cole a chave de configuração. Se você salvar o campo vazio, ele continua nos detalhes do item e você pode escanear o código QR por lá. Os detalhes mostram um código de 6 dígitos e o tempo restante; copie-o e digite no site. Os códigos são gerados sem internet a partir do relógio do celular; se o horário estiver errado, os códigos não vão funcionar. Os códigos existentes continuam funcionando mesmo depois que o Pro termina.';

  @override
  String get how10T => 'Histórico de senhas e saúde do cofre';

  @override
  String get how10B =>
      'Com o Pro, ao trocar uma senha a antiga é guardada criptografada; o ícone de histórico nos detalhes do item mostra as 10 últimas. O ícone de escudo no painel de resumo da tela inicial abre a saúde do cofre: as senhas fracas e repetidas são listadas, e ao tocar em uma você vai para o item.';

  @override
  String get how11T => 'Pro e o teste grátis';

  @override
  String get how11B =>
      'Depois da primeira configuração, todos os recursos Pro ficam grátis por 14 dias, sem cartão. Quando o teste termina, você passa para o plano grátis: até 3 itens por categoria e 3 escaneamentos com a câmera. Nada é apagado, os códigos 2FA existentes continuam funcionando e o desbloqueio com digital fica ativo por mais 7 dias. Você reconhece os recursos Pro pela pequena etiqueta PRO no canto.';

  @override
  String get showValue => 'Mostrar';

  @override
  String get hideValue => 'Ocultar';

  @override
  String get favoriteAdd => 'Adicionar aos favoritos';

  @override
  String get favoriteRemove => 'Remover dos favoritos';

  @override
  String get proRedeem => 'Resgatar código de presente';

  @override
  String get proThanks => 'Obrigado! O MÜHÜR Pro está ativo.';

  @override
  String get proPending =>
      'O pagamento está pendente. O Pro será ativado automaticamente quando concluir.';

  @override
  String get proBuyError =>
      'Não foi possível concluir a compra. Tente novamente mais tarde.';

  @override
  String get proRestoreDone => 'O MÜHÜR Pro está ativo.';

  @override
  String get proRestoreNone =>
      'Nenhum Pro ativo foi encontrado nesta conta do Google.';

  @override
  String get proStoreUnavailable =>
      'Não foi possível acessar o Google Play. Verifique se a Play Store está instalada e se você fez login.';

  @override
  String proStatusGift(String days) {
    return 'Pro de presente: faltam $days';
  }

  @override
  String get proStatusGiftLife => 'Pro de presente: sem prazo';

  @override
  String get scanCodesTitle => 'Escanear códigos de backup';

  @override
  String get scanCodesHint =>
      'Aponte a câmera para a lista de códigos de backup que o site forneceu. Os códigos lidos se acumulam aqui; confirme quando todos aparecerem.';

  @override
  String scanCodesCount(int count) {
    return 'Códigos lidos: $count';
  }

  @override
  String get scanCodesClear => 'Limpar lista';

  @override
  String get totpRemoveTitle => 'Excluir a chave 2FA?';

  @override
  String get totpRemoveBody =>
      'Se a verificação em duas etapas ainda estiver ativa no site, talvez você não consiga entrar nessa conta sem esta chave. Desative-a primeiro no site ou confirme que seus códigos de backup estão salvos.';

  @override
  String get proBannerTrial => 'Continue depois do teste';

  @override
  String get proBannerFree => 'Todos os recursos, sem limites';

  @override
  String proBannerPrice(String yearly, String month) {
    return '$yearly por ano · $month por mês';
  }

  @override
  String get aboutPolicyLink => 'Política de privacidade (página da web)';

  @override
  String get aboutTermsLink => 'Termos de uso (página da web)';

  @override
  String get scanNoteTitle => 'Digitalizar texto';

  @override
  String get scanNoteHint =>
      'Mova a câmera devagar sobre o texto, de cima para baixo. As linhas lidas se acumulam aqui; confirme quando terminar.';

  @override
  String scanNoteCount(int count) {
    return 'Linhas lidas: $count';
  }

  @override
  String whatsNewTitle(String version) {
    return 'Novidades · $version';
  }

  @override
  String get rn101 =>
      '• Digitalização inteligente: número do cartão, validade, CVV, telefone, e-mail, endereço web, SWIFT e número de cliente agora são lidos corretamente com a câmera.\n• Digitalize textos longos nas notas; nomes de registros e etiquetas também podem ser digitalizados.\n• Os códigos de presente abrem diretamente no Google Play.\n• Tela Pro renovada, com preços mais claros.\n• Termos de uso adicionados à seção Sobre.\n• Correções de bugs e melhorias.';

  @override
  String get rn102 =>
      '• Suporte a tablets e dobráveis: em telas grandes o app aparece centralizado, na largura de um celular.';

  @override
  String get redeemSteps =>
      'O Google Play será aberto.\n1. Toque na sua foto de perfil no canto superior direito.\n2. Escolha Pagamentos e assinaturas → Resgatar código.\n3. Digite o código e confirme; depois volte ao MÜHÜR e o Pro será ativado sozinho.';

  @override
  String get redeemOpenPlay => 'Abrir o Google Play';

  @override
  String get rn103 =>
      '• Resgatar códigos de presente ficou mais fácil: os passos são exibidos e o código é resgatado direto no Google Play.';

  @override
  String get afTitle => 'Preencher com MÜHÜR';

  @override
  String get afSearch => 'Buscar registros';

  @override
  String get afMatches => 'Para este app / site';

  @override
  String get afAll => 'Todos os registros';

  @override
  String get afNoLogin => 'Este registro não tem usuário nem senha.';

  @override
  String get afNoVault => 'Abra o MÜHÜR e crie seu cofre primeiro.';

  @override
  String get afProTitle => 'O preenchimento automático é um recurso Pro';

  @override
  String get afProBody =>
      'Preencher seus dados de login em apps e no navegador com um toque é um recurso do MÜHÜR Pro.';

  @override
  String get afOpenApp => 'Abrir o MÜHÜR';

  @override
  String get afEmpty => 'Seu cofre ainda não tem registros.';

  @override
  String get afSettingTitle => 'Preenchimento automático';

  @override
  String get afSettingHint =>
      'Quando ativado, a sugestão “MÜHÜR” aparece ao tocar em um campo de login em apps e no navegador. Toque nela, desbloqueie o cofre e escolha o registro; o usuário e a senha são preenchidos.\n\nNo Chrome ative também: Chrome → Configurações → Serviços de preenchimento automático → “Preencher automaticamente com outro serviço”.';

  @override
  String get afSessionTitle => 'Sessão de preenchimento';

  @override
  String get afSessionHint =>
      'Depois de desbloquear com impressão digital, rosto ou senha mestra, o MÜHÜR pode preencher de novo durante o tempo escolhido sem perguntar e depois se bloqueia sozinho. “Desativado” pede verificação sempre. Quanto menor o tempo, mais seguro: a chave fica só na memória e é apagada quando o tempo acaba.';

  @override
  String get afSessionOff => 'Desativado';

  @override
  String afSessionMin(int minutes) {
    return '$minutes min';
  }

  @override
  String get proFeatAutofill => 'Preenchimento automático';

  @override
  String get proFeatAutofillDesc => 'Login com um toque em apps e no navegador';

  @override
  String get afSaveTitle => 'Salvar no MÜHÜR';

  @override
  String afSaveUpdate(String title) {
    return 'Esta conta já está salva: $title. Atualizar a senha salva com a nova?';
  }

  @override
  String get afSaveUpdateBtn => 'Atualizar senha';

  @override
  String get afSaveOrNew => 'Ou adicione como novo registro:';

  @override
  String afSaveSame(String title) {
    return 'Estes dados já estão salvos: $title.';
  }

  @override
  String get afSaveFailed => 'Não foi possível salvar. Tente novamente.';

  @override
  String get afTotpCopied => 'Código 2FA copiado para a área de transferência';

  @override
  String get rn110 =>
      '• Preenchimento automático (Pro): preencha seus dados de login em apps e no navegador com um toque. Para ativar: Configurações → Segurança → Preenchimento automático.\n• Ao entrar em uma conta que não está no MÜHÜR, aparece “Salvar no MÜHÜR?”; se a senha mudou, o registro é atualizado com um toque.\n• Se o registro tiver uma chave 2FA, o código é copiado para a área de transferência ao preencher.\n• Janela de códigos de presente mais simples.';

  @override
  String get trustedTitle => 'Pessoas de confiança';

  @override
  String get trustedIntro =>
      'Se você esquecer a senha mestra, alguém próximo (seu cônjuge ou filho) pode ajudar a abrir o seu cofre. Aproxime os dois telefones e leia os códigos QR; a internet não é usada e é grátis.\n\nEssa pessoa precisa ter o próprio cofre MÜHÜR. Sozinha, ela não consegue abrir o seu cofre: o seu telefone também é necessário. Adicione apenas pessoas em quem você confia totalmente.\n\nIsso vale só neste telefone. Se trocar de telefone ou reinstalar o app, adicione-as de novo.';

  @override
  String get trustedMine => 'Quem pode me ajudar';

  @override
  String get trustedNoneMine => 'Você ainda não adicionou ninguém.';

  @override
  String get trustedAdd => 'Adicionar pessoa de confiança';

  @override
  String get trustedTheirs => 'Quem eu posso ajudar';

  @override
  String get trustedNoneTheirs =>
      'Você não guarda a parte de recuperação de ninguém.';

  @override
  String get trustedBecome => 'Ser pessoa de confiança';

  @override
  String get trustedHelp => 'Ajudar na recuperação';

  @override
  String get trustedRemove => 'Remover';

  @override
  String trustedRemoveMineBody(String name) {
    return '$name não poderá mais ajudar você a recuperar o cofre. A parte guardada no outro telefone deixa de servir.';
  }

  @override
  String trustedRemoveTheirsBody(String name) {
    return 'A parte de recuperação que você guarda para $name será apagada. Se $name esquecer a senha, você não poderá mais ajudar.';
  }

  @override
  String get trustedGuardianName => 'Nome da pessoa de confiança';

  @override
  String get trustedOwnerName => 'Seu nome, como aparecerá na outra tela';

  @override
  String get trustedStep1 =>
      'No próprio telefone, a pessoa de confiança abre MÜHÜR → Ajustes → Segurança → Pessoas de confiança → “Ser pessoa de confiança” e mostra o código QR para você. Depois leia o código com o botão abaixo.';

  @override
  String get trustedScan => 'Ler código QR';

  @override
  String get trustedStep2 =>
      'Agora a pessoa de confiança lê este código QR com o próprio telefone. Depois a tela dela mostrará um código de confirmação; leia-o com o botão abaixo para concluir.';

  @override
  String trustedAdded(String name) {
    return '$name agora é uma pessoa de confiança.';
  }

  @override
  String get trustedUnknown =>
      'Código não reconhecido. Confira se você está lendo o código QR da tela certa e tente de novo.';

  @override
  String get trustedBecomeStep =>
      'Mostre este código QR para quem está adicionando você como pessoa de confiança. Depois essa pessoa mostrará um código QR; leia-o com o botão abaixo.';

  @override
  String get trustedBecomeScanHint => 'Leia o código QR na outra tela';

  @override
  String trustedSaved(String name) {
    return 'Salvo. Se $name esquecer a senha, agora você pode ajudar.';
  }

  @override
  String get trustedHelpStep1 =>
      'Na tela de bloqueio, a pessoa toca em “Esqueci a senha” e mostra um código QR. Leia esse código.';

  @override
  String trustedHelpConfirm(String name) {
    return '$name quer abrir o próprio cofre. Esse pedido vem mesmo de $name, ao seu lado, agora? Se não tiver certeza, não continue.';
  }

  @override
  String trustedHelpStep2(String name) {
    return 'Peça para $name ler este código QR com o próprio telefone. Ele só funciona naquele telefone e só para este pedido.';
  }

  @override
  String get recoverTitle => 'Recuperar cofre';

  @override
  String get recoverPick => 'Quem vai ajudar?';

  @override
  String recoverStep1(String name) {
    return 'No próprio telefone, $name abre MÜHÜR → Ajustes → Segurança → Pessoas de confiança → “Ajudar na recuperação” e lê este código QR. Depois leia com o botão abaixo o código QR na outra tela.';
  }

  @override
  String get recoverScanHint => 'Leia o código QR da pessoa de confiança';

  @override
  String get recoverFailed =>
      'A recuperação falhou. O código não pertence a este cofre ou expirou. Comece de novo.';

  @override
  String get recoverNewPassword =>
      'Seu cofre está aberto. Agora defina uma nova senha mestra.';

  @override
  String get forgotPassword => 'Esqueci a senha';

  @override
  String get recoverNone =>
      'O MÜHÜR não conhece sua senha mestra e não pode redefini-la. Não há pessoa de confiança neste telefone, então o cofre não abre sem a senha.\n\nSe você lembrar, adicione alguém próximo em Ajustes → Segurança → Pessoas de confiança para que isso não aconteça de novo.';

  @override
  String get recoverNoneBio =>
      'Não há pessoa de confiança neste telefone. Entre com sua digital e defina uma nova senha em Ajustes → Segurança → Alterar senha mestra.';

  @override
  String get rn120 =>
      '• Pessoas de confiança: se você esquecer a senha mestra, alguém próximo, como seu cônjuge ou filho, pode ajudar a abrir o cofre. Dois telefones lado a lado, com códigos QR; sem internet e grátis. Ajustes → Segurança → Pessoas de confiança.\n• “Esqueci a senha” foi adicionado à tela de bloqueio.';

  @override
  String get importTitle => 'Importar de outro app';

  @override
  String get importDesc =>
      'Gerenciador de senhas do Google, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass e outros, ou uma lista das suas notas.';

  @override
  String get importProBody =>
      'Trazer de uma vez para o MÜHÜR seus itens de outro gerenciador de senhas ou da sua própria lista é um recurso Pro.';

  @override
  String get importIntro =>
      'Escolha um arquivo exportado de outro app ou cole sua lista de senhas como texto. Arquivos e texto são lidos só neste telefone; a internet não é usada. Você revisa os itens antes, e nada é adicionado sem a sua confirmação.';

  @override
  String get importPick => 'Escolher arquivo';

  @override
  String get importHowTitle => 'Como consigo o arquivo?';

  @override
  String get importHowGoogle =>
      'Gerenciador de senhas do Google: abra o Gerenciador de senhas → Configurações → Exportar senhas.';

  @override
  String get importHowOther =>
      'Bitwarden, Proton Pass, 1Password, LastPass, Dashlane, NordPass, Keeper, Senhas da Apple, Firefox, Edge: use “Exportar” nas configurações do app e escolha CSV.';

  @override
  String get importHowExcel =>
      'Sua própria lista: salve no Excel como “CSV”. Nomes de coluna como Site, Usuário e Senha na primeira linha são reconhecidos automaticamente.';

  @override
  String get importBadFile =>
      'Não foi possível ler este arquivo. Escolha um arquivo CSV, de texto, do Samsung Pass (.spass) ou do KeePass (.kdbx).';

  @override
  String get importEmpty =>
      'Nenhum item para importar foi encontrado no arquivo.';

  @override
  String importDetected(String source) {
    return 'Formato reconhecido: $source';
  }

  @override
  String get importMapTitle => 'Associar colunas';

  @override
  String get importMapHint =>
      'Os nomes das colunas não foram reconhecidos. Escolha o que cada coluna contém; abaixo aparece um valor de exemplo do arquivo.';

  @override
  String get importHasHeader => 'A primeira linha tem os nomes das colunas';

  @override
  String importColumnN(int n) {
    return 'Coluna $n';
  }

  @override
  String get importColIgnore => 'Não usar';

  @override
  String get importColTitle => 'Título';

  @override
  String get importColUrl => 'Endereço web';

  @override
  String get importColUser => 'Usuário / e-mail';

  @override
  String get importColPassword => 'Senha';

  @override
  String get importColTotp => 'Chave 2FA';

  @override
  String get importColNotes => 'Nota';

  @override
  String get importNext => 'Continuar';

  @override
  String get importNeedPassword =>
      'Escolha uma coluna de Senha, ou uma de Usuário junto com uma de Título ou Endereço web.';

  @override
  String get importReviewTitle => 'Revisar itens';

  @override
  String get importReviewHint =>
      'Desmarque o que você não quer adicionar. Para mudar a categoria de um item, toque no ícone à direita.';

  @override
  String get importNew => 'Novos';

  @override
  String get importChanged => 'Senha diferente';

  @override
  String get importChangedHint =>
      'Já está no MÜHÜR com o mesmo site e usuário, mas a senha é diferente. Se marcado, a senha é atualizada; a antiga fica no histórico de senhas.';

  @override
  String get importSame => 'Já estão no MÜHÜR';

  @override
  String get importSameHint =>
      'Estes itens já estão no MÜHÜR e não serão importados.';

  @override
  String get importChangeCategory => 'Mudar categoria';

  @override
  String importGo(int n) {
    return 'Importar ($n)';
  }

  @override
  String importWorking(int done, int total) {
    return 'Importando… $done/$total';
  }

  @override
  String get importDoneTitle => 'Importação concluída';

  @override
  String importDoneBody(int added, int updated, int skipped) {
    return 'Adicionados: $added · Senha atualizada: $updated · Ignorados: $skipped';
  }

  @override
  String get importDeleteFile =>
      'Importante: o arquivo escolhido contém suas senhas em texto aberto. Apague-o do telefone (por exemplo, da pasta Downloads) e do computador, se estiver lá também.';

  @override
  String get importUntitled => 'Item sem título';

  @override
  String get trustedConfirmScan => 'Ler código de confirmação';

  @override
  String get trustedConfirmHint =>
      'Leia o código de confirmação do outro telefone';

  @override
  String trustedConfirmShow(String name) {
    return 'Último passo: peça para $name ler este código de confirmação com o próprio telefone. Sem isso, a adição não é concluída.';
  }

  @override
  String get trustedConfirmWrong =>
      'Este código de confirmação não pertence a esta adição. Leia o código que aparece agora no outro telefone.';

  @override
  String get trustedHelpNone =>
      'Você ainda não guarda a parte de recuperação de ninguém. Quando alguém próximo adicionar você como pessoa de confiança, toque em “Ser pessoa de confiança” nesta tela e siga os passos.';

  @override
  String get importPaste => 'Colar texto';

  @override
  String get importPasteTitle => 'Importar de texto';

  @override
  String get importPasteHint =>
      'Cole aqui sua lista de senhas do Notas, WhatsApp ou de outro lugar. Os itens são reconhecidos melhor quando separados por uma linha vazia; rótulos como “Usuário:” e “Senha:” também são entendidos.';

  @override
  String get importPasteExample =>
      'Gmail\nUsuário: ali@gmail.com\nSenha: ••••••\n\nInstagram - ali_123 - ••••••';

  @override
  String get importPasteFromClipboard => 'Colar da área de transferência';

  @override
  String get importNothingFound =>
      'Nenhum item com senha ou usuário foi encontrado no texto.';

  @override
  String get importDeleteText =>
      'Importante: o texto colado continua aberto no lugar de onde você o copiou (Notas, WhatsApp etc.). Se a importação estiver certa, recomendamos apagá-lo lá. A área de transferência foi limpa.';

  @override
  String get importHowSamsung =>
      'Samsung Pass: nas configurações do Samsung Pass, use “Exportar dados” e defina uma senha; um arquivo .spass é criado. Escolha esse arquivo aqui e digite a mesma senha.';

  @override
  String get importHowText =>
      'Uma lista no Notas ou WhatsApp: copie o texto e toque em “Colar texto”.';

  @override
  String get importSpassTitle => 'Arquivo do Samsung Pass';

  @override
  String get importSpassBody =>
      'Este arquivo é criptografado. Digite a senha definida ao exportar do Samsung Pass.';

  @override
  String get importSpassPassword => 'Senha de exportação';

  @override
  String get importSpassOpen => 'Abrir';

  @override
  String get importSpassWrong => 'Senha incorreta ou arquivo danificado.';

  @override
  String importSpassCardNote(String first, String last) {
    return 'O Samsung Pass não exporta o número completo do cartão. Primeiros 6 dígitos: $first, últimos 4 dígitos: $last.';
  }

  @override
  String get exportTitle => 'Exportar para outro app';

  @override
  String get exportDesc =>
      'Como arquivo criptografado do KeePass (.kdbx) ou como arquivo CSV.';

  @override
  String get exportProBody =>
      'Exportar seus itens para um arquivo que outro gerenciador de senhas consiga abrir é um recurso Pro. O backup criptografado do MÜHÜR e a exportação para Excel continuam grátis.';

  @override
  String get exportIntro =>
      'Exporte seus itens para um arquivo para levá-los a outro gerenciador de senhas. Itens da lixeira não são incluídos.';

  @override
  String get exportKdbx => 'KeePass (.kdbx) – criptografado';

  @override
  String get exportKdbxDesc =>
      'Recomendado. Abre no KeePass, KeePassXC, KeePassDX e Strongbox. Todos os campos e categorias são mantidos, e o arquivo é protegido pela senha que você definir.';

  @override
  String get exportCsv => 'CSV – sem criptografia';

  @override
  String get exportCsvDesc =>
      'A maioria dos apps consegue importar, como o Gerenciador de senhas do Google, Bitwarden, Proton Pass e 1Password. O arquivo não é criptografado; apague-o quando terminar.';

  @override
  String get exportFilePassword => 'Senha do arquivo';

  @override
  String get exportFilePasswordAgain => 'Senha do arquivo (de novo)';

  @override
  String get exportFilePasswordHint =>
      'Esta senha é necessária para abrir o arquivo. O MÜHÜR não a guarda; se você esquecer, o arquivo não poderá ser aberto.';

  @override
  String get exportCsvWarn =>
      'Este arquivo não será criptografado. Qualquer pessoa que abri-lo verá todas as suas senhas.';

  @override
  String get exportCsvAgree =>
      'Entendi; manter este arquivo seguro é minha responsabilidade.';

  @override
  String get exportWorking => 'Preparando o arquivo…';

  @override
  String get exportSaved => 'Arquivo salvo.';

  @override
  String get exportFailed => 'Não foi possível criar o arquivo.';

  @override
  String get exportEmpty => 'Não há itens para exportar.';

  @override
  String get importHowKeepass =>
      'KeePass / KeePassXC: escolha seu arquivo .kdbx e digite a senha do banco de dados. Bancos que exigem arquivo-chave não são suportados.';

  @override
  String get importKdbxTitle => 'Banco de dados do KeePass';

  @override
  String get importKdbxBody =>
      'Este arquivo é criptografado. Digite a senha mestra do banco de dados do KeePass. Arquivos criados com configurações fortes podem levar até um minuto para abrir.';

  @override
  String get importKdbxPassword => 'Senha do banco de dados';

  @override
  String get importKdbxWrong =>
      'Senha incorreta, ou o banco de dados exige um arquivo-chave.';

  @override
  String get importKdbxFailed =>
      'Não foi possível abrir este arquivo do KeePass.';

  @override
  String get importKdb1 =>
      'O antigo formato KeePass 1 (.kdb) não é suportado. Salve o arquivo como .kdbx no KeePass e tente de novo.';

  @override
  String get importOpening => 'Abrindo o arquivo… Isso pode demorar um pouco.';

  @override
  String get rn130 =>
      '• Importação (Pro): traga de uma vez seus itens do Gerenciador de senhas do Google, Samsung Pass, Bitwarden, Proton Pass, 1Password, KeePass e outros, ou de uma lista no Notas ou WhatsApp. Você revisa os itens antes.\n• Exportação (Pro): salve seus itens em um arquivo criptografado do KeePass (.kdbx) ou em um CSV que outros apps conseguem ler.\n• Os dois ficam em Ajustes → Backup.';

  @override
  String get rn140 =>
      '• O preenchimento automático ficou mais fluido: ao tocar em um campo de login, o MÜHÜR abre como um pequeno cartão sobre o app em que você está, sem tirar você dele.\n• O desbloqueio biométrico abre sozinho e, havendo uma única correspondência clara, usuário e senha são preenchidos na hora.\n• Nova configuração “Sessão de preenchimento” (Configurações → Segurança): depois de desbloquear, o MÜHÜR pode preencher de novo por 30 s, 1 min ou 5 min sem perguntar. Padrão: desativado.';
}
