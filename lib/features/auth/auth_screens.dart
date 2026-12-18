import 'package:flutter/material.dart';

import '../../core/constants/app_theme.dart';
import '../../core/entitlements/entitlements.dart';
import '../../core/utils/haptics.dart';
import '../../core/utils/motion.dart';
import '../../core/widgets/dialog_parts.dart';
import '../../core/widgets/muhur_widgets.dart';
import '../../l10n/app_localizations.dart';
import '../password_gen/strength_bar.dart';
import '../recovery/recover_screen.dart';
import '../recovery/recovery_service.dart';
import 'auth_service.dart';
import 'password_policy.dart';
import 'password_requirements.dart';

// ---------------------------------------------------------------------------
// İlk kurulum: ana parola oluşturma
// ---------------------------------------------------------------------------
class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key, required this.auth, required this.onDone});
  final AuthService auth;
  final VoidCallback onDone;
  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final _pw = TextEditingController();
  final _pw2 = TextEditingController();
  bool _show = false;
  bool _ack = false;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _pw.dispose();
    _pw2.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final t = AppLocalizations.of(context)!;
    final checks = checkPassword(_pw.text);
    if (!checks.ok) {
      setState(
        () => _error = checks.length ? t.passwordNeedsMix : t.passwordTooShort,
      );
      return;
    }
    if (_pw.text != _pw2.text) {
      setState(() => _error = t.passwordsDontMatch);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      try {
        await widget.auth.createVault(_pw.text);
      } on OrphanVaultException {
        if (!mounted) return;
        final replace = await showDialog<bool>(
          context: context,
          animationStyle: Motion.style,
          builder: (c) => ScrollDialog(
            title: Text(t.orphanVaultTitle),
            content: Text(t.orphanVaultBody),
            actions: [
              RoundIconButton(
                icon: Icons.close,
                tooltip: t.cancel,
                onPressed: () => Navigator.pop(c, false),
              ),
              RoundIconButton(
                icon: Icons.delete_forever,
                tooltip: t.orphanVaultReplace,
                danger: true,
                onPressed: () => Navigator.pop(c, true),
              ),
            ],
          ),
        );
        if (replace != true) {
          if (mounted) setState(() => _busy = false);
          return;
        }
        await widget.auth.createVault(_pw.text, replaceExisting: true);
      }

      if (Entitlements.instance.isPro &&
          await widget.auth.biometricAvailable() &&
          mounted) {
        final enable = await showDialog<bool>(
          context: context,
          animationStyle: Motion.style,
          builder: (c) => ScrollDialog(
            title: Text(t.enableBiometricsQ),
            content: Text(t.how7B),
            actions: [
              RoundIconButton(
                icon: Icons.close,
                tooltip: t.notNow,
                onPressed: () => Navigator.pop(c, false),
              ),
              RoundIconButton(
                icon: Icons.fingerprint,
                tooltip: t.enable,
                primary: true,
                onPressed: () => Navigator.pop(c, true),
              ),
            ],
          ),
        );
        if (enable == true) {
          await widget.auth.enableBiometrics(t.biometricReason);
        }
      }
      widget.onDone();
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = '$e';
          _busy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Scaffold(
      body: MuhurBackground(
        showLanguageButton: true,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const MuhurSeal(size: 120),
                  const SizedBox(height: 16),
                  Text(
                    t.setupTitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: MuhurColors.bronzeLight,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    t.setupInfo,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: MuhurColors.cream,
                    ),
                  ),
                  const SizedBox(height: 14),
                  PasswordRuleChips(_pw.text, alignment: WrapAlignment.center),
                  const SizedBox(height: 18),
                  TextField(
                    controller: _pw,
                    obscureText: !_show,
                    enableSuggestions: false,
                    autocorrect: false,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: t.masterPassword,
                      isDense: true,
                      contentPadding: kDenseFieldPadding,
                      suffixIcon: PasswordToggleButton(
                        shown: _show,
                        onPressed: () => setState(() => _show = !_show),
                      ),
                    ),
                  ),
                  StrengthBar(_pw.text),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _pw2,
                    obscureText: !_show,
                    enableSuggestions: false,
                    autocorrect: false,
                    decoration: InputDecoration(
                      labelText: t.confirmPassword,
                      isDense: true,
                      contentPadding: kDenseFieldPadding,
                    ),
                  ),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    value: _ack,
                    onChanged: (v) => setState(() => _ack = v ?? false),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      t.understandNoRecovery,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: MuhurColors.cream,
                      ),
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      _error!,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ],
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: (_busy || !_ack) ? null : _submit,
                      child: _busy
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(t.createVault),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Kilit açma (ana giriş ekranı)
// ---------------------------------------------------------------------------
class UnlockScreen extends StatefulWidget {
  const UnlockScreen({
    super.key,
    required this.auth,
    required this.onDone,
    this.autoBiometric = false,
    this.compact = false,
  });
  final AuthService auth;
  final VoidCallback onDone;

  /// Otomatik doldurma: ekran açılınca biyometrik sorgu kendiliğinden başlar.
  final bool autoBiometric;

  /// Otomatik doldurma penceresi için kısa giriş: dil düğmesi, bilgi ve
  /// "Parolamı unuttum" yok; giriş, şifre alanındaki ok düğmesiyle yapılır.
  final bool compact;
  @override
  State<UnlockScreen> createState() => _UnlockScreenState();
}

class _UnlockScreenState extends State<UnlockScreen> {
  final _pw = TextEditingController();
  final _focus = FocusNode();
  bool _show = false;
  bool _busy = false;
  bool _bioEnabled = false;
  int? _bioGraceDays; // Pro bitti, biyometri ek sürede: kalan gün
  String? _error;
  bool get _canSubmit =>
      !_busy && _pw.text.runes.length >= kMinMasterPasswordLength;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _initBio());
  }

  @override
  void dispose() {
    _pw.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _initBio() async {
    final ent = Entitlements.instance;
    var enabled = await widget.auth.biometricEnabled();
    if (enabled && !ent.biometricAllowed) {
      // Pro ve 7 günlük ek süre bitti: biyometrik anahtar silinir.
      await widget.auth.disableBiometrics();
      enabled = false;
    }
    if (!mounted) return;
    setState(() {
      _bioEnabled = enabled;
      _bioGraceDays = enabled ? ent.biometricGraceDaysLeft : null;
    });
    // Normal girişte biyometrik sorgu butona dokununca başlar; otomatik
    // doldurmada kendiliğinden açılır.
    if (enabled && widget.autoBiometric) await _bio();
    // Kısa girişte parmak izi yoksa ya da vazgeçildiyse klavye hemen açılır.
    if (widget.compact && mounted && !widget.auth.isUnlocked) {
      _focus.requestFocus();
    }
  }

  Future<void> _bio() async {
    final t = AppLocalizations.of(context)!;
    final ok = await widget.auth.unlockWithBiometrics(t.biometricReason);
    if (ok && mounted) {
      Haptics.medium();
      widget.onDone();
    } else if (mounted && !await widget.auth.biometricEnabled()) {
      // Parmak izi/yüz ayarları değişti: biyometrik giriş kapatıldı.
      setState(() {
        _bioEnabled = false;
        _error = t.biometricChangedBody;
      });
    }
  }

  Future<void> _offerBiometrics() async {
    final t = AppLocalizations.of(context)!;
    final enable = await showDialog<bool>(
      context: context,
      animationStyle: Motion.style,
      builder: (c) => ScrollDialog(
        title: Text(t.enableBiometricsQ),
        content: Text(t.biometricChangedBody),
        actions: [
          RoundIconButton(
            icon: Icons.close,
            tooltip: t.notNow,
            onPressed: () => Navigator.pop(c, false),
          ),
          RoundIconButton(
            icon: Icons.fingerprint,
            tooltip: t.enable,
            primary: true,
            onPressed: () => Navigator.pop(c, true),
          ),
        ],
      ),
    );
    if (enable == true) await widget.auth.enableBiometrics(t.biometricReason);
  }

  Future<void> _submit() async {
    final t = AppLocalizations.of(context)!;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.auth.unlockWithPassword(_pw.text);
      if (mounted &&
          await widget.auth.takeBiometricResetFlag() &&
          Entitlements.instance.isPro) {
        await _offerBiometrics();
      }
      if (mounted) widget.onDone();
    } on WrongPasswordException {
      if (mounted) setState(() => _error = t.wrongPassword);
    } on LockedOutException catch (e) {
      if (mounted) {
        setState(() => _error = t.lockedOut(e.remaining.inSeconds));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// "Parolamı unuttum": güvenilir kişi tanımlıysa kurtarma ekranı,
  /// değilse ne yapılabileceğini anlatan bilgi.
  Future<void> _forgot() async {
    final t = AppLocalizations.of(context)!;
    final slots = await RecoveryService.instance.slots();
    if (!mounted) return;
    if (slots.isEmpty) {
      await showDialog<void>(
        context: context,
        animationStyle: Motion.style,
        builder: (c) => ScrollDialog(
          title: Text(t.forgotPassword),
          content: Text(_bioEnabled ? t.recoverNoneBio : t.recoverNone),
          actions: [
            RoundIconButton(
              icon: Icons.close,
              tooltip: t.close,
              onPressed: () => Navigator.pop(c),
            ),
          ],
        ),
      );
      return;
    }
    final ok = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => RecoverScreen(auth: widget.auth)),
    );
    if (ok == true && mounted) widget.onDone();
  }

  void _showInfo() {
    final t = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      animationStyle: Motion.style,
      builder: (c) => ScrollDialog(
        title: Text(t.infoTitle),
        content: Text(t.infoBody),
        actions: [
          RoundIconButton(
            icon: Icons.close,
            tooltip: t.close,
            onPressed: () => Navigator.pop(c),
          ),
        ],
      ),
    );
  }

  /// Otomatik doldurma penceresindeki kısa giriş (yedekten geri yükleme
  /// penceresi gibi): mühür, şifre alanı (göster / gir oku), parmak izi.
  Widget _compactView(AppLocalizations t, ThemeData theme) => Scaffold(
    body: MuhurBackground(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const MuhurSeal(size: 72),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _pw,
                        focusNode: _focus,
                        obscureText: !_show,
                        enableSuggestions: false,
                        autocorrect: false,
                        textInputAction: TextInputAction.go,
                        onChanged: (_) => setState(() {}),
                        onSubmitted: (_) {
                          if (_canSubmit) _submit();
                        },
                        decoration: InputDecoration(
                          labelText: t.masterPassword,
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: _show ? t.hideValue : t.showValue,
                                icon: Icon(
                                  _show
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                                onPressed: () => setState(() => _show = !_show),
                              ),
                              IconButton(
                                tooltip: t.login,
                                onPressed: _canSubmit ? _submit : null,
                                icon: _busy
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Icon(
                                        Icons.arrow_forward,
                                        color: _canSubmit
                                            ? MuhurColors.bronzeLight
                                            : null,
                                      ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (_bioEnabled) ...[
                      const SizedBox(width: 10),
                      IconButton.outlined(
                        onPressed: _busy ? null : _bio,
                        icon: const Icon(Icons.fingerprint),
                      ),
                    ],
                  ],
                ),
                if (_error != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _error!,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                ],
                if (_bioGraceDays != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    t.bioGraceWarn(t.daysCount(_bioGraceDays!)),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.amber.shade200,
                      fontSize: 12,
                      height: 1.35,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    ),
  );
  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    if (widget.compact) return _compactView(t, theme);
    return Scaffold(
      body: MuhurBackground(
        showLanguageButton: true,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const MuhurSeal(size: 170),
                  const SizedBox(height: 28),
                  TextField(
                    controller: _pw,
                    obscureText: !_show,
                    enableSuggestions: false,
                    autocorrect: false,
                    onChanged: (_) => setState(() {}),
                    onSubmitted: (_) {
                      if (_canSubmit) _submit();
                    },
                    decoration: InputDecoration(
                      labelText: t.masterPassword,
                      suffixIcon: IconButton(
                        tooltip: _show ? t.hideValue : t.showValue,
                        icon: Icon(
                          _show ? Icons.visibility_off : Icons.visibility,
                        ),
                        onPressed: () => setState(() => _show = !_show),
                      ),
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      _error!,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ],
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      SizedBox(
                        width: 56,
                        height: 56,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.zero,
                          ),
                          onPressed: _showInfo,
                          child: const Icon(Icons.info_outline),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          onPressed: _canSubmit ? _submit : null,
                          child: _busy
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(t.login),
                        ),
                      ),
                      if (_bioEnabled) ...[
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 56,
                          height: 56,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              padding: EdgeInsets.zero,
                            ),
                            onPressed: _busy ? null : _bio,
                            child: const Icon(Icons.fingerprint),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  TextButton(
                    onPressed: _busy ? null : _forgot,
                    child: Text(t.forgotPassword),
                  ),
                  if (_bioGraceDays != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      t.bioGraceWarn(t.daysCount(_bioGraceDays!)),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.amber.shade200,
                        fontSize: 12.5,
                        height: 1.4,
                      ),
                    ),
                  ],
                  const SizedBox(height: 32),

                  Text(
                    '${t.brandName} ${t.brandSubtitle}',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: MuhurColors.bronzeLight,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    t.tagline,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: MuhurColors.cream,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
