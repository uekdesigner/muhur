import 'package:cryptography/cryptography.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_theme.dart';
import '../../core/widgets/dialog_parts.dart';
import '../../l10n/app_localizations.dart';
import '../auth/auth_service.dart';
import '../auth/password_policy.dart';
import '../auth/password_requirements.dart';
import '../password_gen/strength_bar.dart';
import 'recovery_service.dart';
import 'recovery_widgets.dart';

/// Kilit ekranı → "Parolamı unuttum": güvenilir kişiyle kasayı açıp yeni
/// ana parola belirleme. Başarılı olursa `true` ile kapanır; kasa açıktır.
class RecoverScreen extends StatefulWidget {
  const RecoverScreen({super.key, required this.auth});

  final AuthService auth;

  @override
  State<RecoverScreen> createState() => _RecoverScreenState();
}

class _RecoverScreenState extends State<RecoverScreen> {
  List<RecoverySlot>? _slots;
  RecoverySlot? _slot;
  RecoveryRequest? _req;
  SecretKey? _dek;
  final _pw1 = TextEditingController();
  final _pw2 = TextEditingController();
  bool _show = false;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _pw1.dispose();
    _pw2.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final slots = await RecoveryService.instance.slots();
    if (!mounted) return;
    setState(() => _slots = slots);
    if (slots.length == 1) await _start(slots.first);
  }

  Future<void> _start(RecoverySlot s) async {
    final req = await RecoveryService.instance.startRecovery(s.id);
    if (!mounted) return;
    setState(() {
      _slot = s;
      _req = req;
      _error = null;
    });
  }

  Future<void> _scan() async {
    final t = AppLocalizations.of(context)!;
    final req = _req;
    if (req == null) return;
    final qr = await scanRecoveryQr(
      context,
      prefix: RecoveryService.prefixAnswer,
      title: t.recoverTitle,
      hint: t.recoverScanHint,
    );
    if (qr == null || !mounted) return;
    setState(() => _busy = true);
    try {
      final dek = await RecoveryService.instance.finishRecovery(req, qr);
      if (mounted) setState(() => _dek = dek);
    } on RecoveryException {
      if (mounted) setState(() => _error = t.recoverFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _save() async {
    final t = AppLocalizations.of(context)!;
    final dek = _dek;
    if (dek == null) return;
    final checks = checkPassword(_pw1.text);
    if (!checks.ok) {
      setState(
        () => _error = checks.length ? t.passwordNeedsMix : t.passwordTooShort,
      );
      return;
    }
    if (_pw1.text != _pw2.text) {
      setState(() => _error = t.passwordsDontMatch);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.auth.recoverWithKey(dek, _pw1.text);
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) setState(() => _error = t.recoverFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final slots = _slots;
    final req = _req;
    final List<Widget> body;

    if (slots == null) {
      body = [const Center(child: CircularProgressIndicator())];
    } else if (_dek != null) {
      body = [
        RecoveryText(t.recoverNewPassword),
        const SizedBox(height: 12),
        PasswordRuleChips(_pw1.text),
        const SizedBox(height: 12),
        TextField(
          controller: _pw1,
          obscureText: !_show,
          enableSuggestions: false,
          autocorrect: false,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: t.newPassword,
            suffixIcon: PasswordToggleButton(
              shown: _show,
              onPressed: () => setState(() => _show = !_show),
            ),
          ),
        ),
        StrengthBar(_pw1.text),
        const SizedBox(height: 12),
        TextField(
          controller: _pw2,
          obscureText: !_show,
          enableSuggestions: false,
          autocorrect: false,
          decoration: InputDecoration(labelText: t.confirmPassword),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: _busy ? null : _save,
          child: Text(t.save),
        ),
      ];
    } else if (req == null) {
      body = [
        RecoveryHeader(t.recoverPick),
        for (final s in slots)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.person_outline, color: MuhurColors.bronzeLight),
            title: Text(s.name, style: TextStyle(color: MuhurColors.cream)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _start(s),
          ),
      ];
    } else {
      body = [
        RecoveryText(t.recoverStep1(_slot?.name ?? '')),
        const SizedBox(height: 20),
        RecoveryQr(req.qr),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: _busy ? null : _scan,
          icon: const Icon(Icons.qr_code_scanner),
          label: Text(t.trustedScan),
        ),
      ];
    }

    return Scaffold(
      appBar: AppBar(title: Text(t.recoverTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...body,
          if (_busy) ...[const SizedBox(height: 12), const LinearProgressIndicator()],
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(
              _error!,
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
        ],
      ),
    );
  }
}
