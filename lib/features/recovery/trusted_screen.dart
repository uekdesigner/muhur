import 'package:flutter/material.dart';

import '../../core/constants/app_theme.dart';
import '../../core/widgets/dialog_parts.dart';
import '../../l10n/app_localizations.dart';
import '../auth/auth_service.dart';
import 'recovery_service.dart';
import 'recovery_widgets.dart';

/// Ayarlar → Güvenlik → Güvenilir kişiler.
///
/// Üst bölüm: ana parolamı unutursam bana yardım edecek kişiler.
/// Alt bölüm: kurtarma parçasını sakladığım, yardım edebileceğim kişiler.
class TrustedScreen extends StatefulWidget {
  const TrustedScreen({super.key, required this.auth});

  final AuthService auth;

  static Future<void> open(BuildContext context, AuthService auth) =>
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => TrustedScreen(auth: auth)),
      );

  @override
  State<TrustedScreen> createState() => _TrustedScreenState();
}

class _TrustedScreenState extends State<TrustedScreen> {
  final _svc = RecoveryService.instance;
  List<RecoverySlot> _mine = [];
  List<HeldShare> _theirs = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final mine = await _svc.slots();
    final theirs = await _svc.held();
    if (!mounted) return;
    setState(() {
      _mine = mine;
      _theirs = theirs;
    });
  }

  Future<void> _push(Widget page) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
    await _load();
  }

  Future<bool> _confirm(String title, String body) async {
    final t = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => ScrollDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          RoundIconButton(
            icon: Icons.close,
            tooltip: t.cancel,
            onPressed: () => Navigator.pop(c, false),
          ),
          RoundIconButton(
            icon: Icons.delete_outline,
            tooltip: t.trustedRemove,
            danger: true,
            onPressed: () => Navigator.pop(c, true),
          ),
        ],
      ),
    );
    return ok == true;
  }

  /// Sizde kimsenin parçası yokken "Kurtarmaya yardım et": ne yapılacağını anlat.
  Future<void> _explainHelp() async {
    final t = AppLocalizations.of(context)!;
    await showDialog<void>(
      context: context,
      builder: (c) => ScrollDialog(
        title: Text(t.trustedHelp),
        content: Text(t.trustedHelpNone),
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

  Future<void> _removeMine(RecoverySlot s) async {
    final t = AppLocalizations.of(context)!;
    if (!await _confirm(t.trustedRemove, t.trustedRemoveMineBody(s.name))) return;
    await _svc.removeSlot(s.id);
    await _load();
  }

  Future<void> _removeTheirs(HeldShare h) async {
    final t = AppLocalizations.of(context)!;
    if (!await _confirm(t.trustedRemove, t.trustedRemoveTheirsBody(h.owner))) return;
    await _svc.removeHeld(h.slot);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final date = MaterialLocalizations.of(context);
    Widget tile(IconData icon, String title, DateTime at, VoidCallback onRemove) =>
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(icon, color: MuhurColors.bronzeLight),
          title: Text(title, style: TextStyle(color: MuhurColors.cream)),
          subtitle: Text(date.formatMediumDate(at)),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: t.trustedRemove,
            onPressed: onRemove,
          ),
        );

    return Scaffold(
      appBar: AppBar(title: Text(t.trustedTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          RecoveryText(t.trustedIntro),
          const SizedBox(height: 24),
          RecoveryHeader(t.trustedMine),
          if (_mine.isEmpty) RecoveryText(t.trustedNoneMine),
          for (final s in _mine)
            tile(Icons.person_outline, s.name, s.at, () => _removeMine(s)),
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: () => _push(_AddGuardianPage(auth: widget.auth)),
            icon: const Icon(Icons.person_add_alt_1),
            label: Text(t.trustedAdd),
          ),
          const SizedBox(height: 32),
          RecoveryHeader(t.trustedTheirs),
          if (_theirs.isEmpty) RecoveryText(t.trustedNoneTheirs),
          for (final h in _theirs)
            tile(Icons.shield_outlined, h.owner, h.at, () => _removeTheirs(h)),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => _push(_BecomeGuardianPage(auth: widget.auth)),
            icon: const Icon(Icons.qr_code_2),
            label: Text(t.trustedBecome),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _theirs.isEmpty
                ? _explainHelp
                : () => _push(_HelpRecoverPage(auth: widget.auth)),
            icon: const Icon(Icons.lock_open),
            label: Text(t.trustedHelp),
          ),
        ],
      ),
    );
  }
}

/// Sahip: güvenilir kişi ekle (iki telefon yan yana).
class _AddGuardianPage extends StatefulWidget {
  const _AddGuardianPage({required this.auth});

  final AuthService auth;

  @override
  State<_AddGuardianPage> createState() => _AddGuardianPageState();
}

class _AddGuardianPageState extends State<_AddGuardianPage> {
  final _name = TextEditingController();
  final _me = TextEditingController();
  PendingSlot? _pending;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    RecoveryService.instance.ownerName().then((v) {
      if (v != null && mounted && _me.text.isEmpty) setState(() => _me.text = v);
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _me.dispose();
    super.dispose();
  }

  bool get _namesOk => _name.text.trim().isNotEmpty && _me.text.trim().isNotEmpty;

  Future<void> _scan() async {
    final t = AppLocalizations.of(context)!;
    final qr = await scanRecoveryQr(
      context,
      prefix: RecoveryService.prefixPair,
      title: t.trustedAdd,
      hint: t.trustedStep1,
    );
    if (qr == null || !mounted) return;
    setState(() => _busy = true);
    try {
      final p = await RecoveryService.instance.prepareSlot(
        pairQr: qr,
        guardianName: _name.text.trim(),
        ownerName: _me.text.trim(),
        dek: widget.auth.dek,
      );
      if (mounted) setState(() => _pending = p);
    } on RecoveryException {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.trustedUnknown)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirm() async {
    final t = AppLocalizations.of(context)!;
    final p = _pending;
    if (p == null) return;
    final qr = await scanRecoveryQr(
      context,
      prefix: RecoveryService.prefixConfirm,
      title: t.trustedAdd,
      hint: t.trustedConfirmHint,
    );
    if (qr == null || !mounted) return;
    if (qr != p.confirm) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t.trustedConfirmWrong)),
      );
      return;
    }
    await RecoveryService.instance.commit(p);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(t.trustedAdded(p.name))),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final p = _pending;
    return Scaffold(
      appBar: AppBar(title: Text(t.trustedAdd)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: p == null
            ? [
                TextField(
                  controller: _name,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(labelText: t.trustedGuardianName),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _me,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(labelText: t.trustedOwnerName),
                ),
                const SizedBox(height: 20),
                RecoveryText(t.trustedStep1),
                const SizedBox(height: 16),
                if (_busy) const LinearProgressIndicator(),
                FilledButton.icon(
                  onPressed: _namesOk && !_busy ? _scan : null,
                  icon: const Icon(Icons.qr_code_scanner),
                  label: Text(t.trustedScan),
                ),
              ]
            : [
                RecoveryText(t.trustedStep2),
                const SizedBox(height: 20),
                RecoveryQr(p.qr),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: _confirm,
                  icon: const Icon(Icons.qr_code_scanner),
                  label: Text(t.trustedConfirmScan),
                ),
              ],
      ),
    );
  }
}

/// Güvenilir kişi: bir yakınının kurtarma parçasını kabul et.
class _BecomeGuardianPage extends StatefulWidget {
  const _BecomeGuardianPage({required this.auth});

  final AuthService auth;

  @override
  State<_BecomeGuardianPage> createState() => _BecomeGuardianPageState();
}

class _BecomeGuardianPageState extends State<_BecomeGuardianPage> {
  GuardianPairing? _pairing;
  String? _owner;
  String? _confirmQr;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    RecoveryService.instance.startPairing().then((p) {
      if (mounted) setState(() => _pairing = p);
    });
  }

  Future<void> _scan() async {
    final t = AppLocalizations.of(context)!;
    final pairing = _pairing;
    if (pairing == null) return;
    final qr = await scanRecoveryQr(
      context,
      prefix: RecoveryService.prefixShare,
      title: t.trustedBecome,
      hint: t.trustedBecomeScanHint,
    );
    if (qr == null || !mounted) return;
    setState(() => _busy = true);
    try {
      final r = await RecoveryService.instance.acceptShare(pairing, qr, widget.auth.dek);
      if (mounted) {
        setState(() {
          _owner = r.owner;
          _confirmQr = r.confirm;
        });
      }
    } on RecoveryException {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.trustedUnknown)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final owner = _owner;
    final pairing = _pairing;
    return Scaffold(
      appBar: AppBar(title: Text(t.trustedBecome)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: owner != null
            ? [
                const SizedBox(height: 24),
                Icon(Icons.verified_user_outlined, size: 72, color: MuhurColors.bronzeLight),
                const SizedBox(height: 16),
                Text(
                  t.trustedSaved(owner),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: MuhurColors.cream, fontSize: 18, height: 1.4),
                ),
                const SizedBox(height: 16),
                RecoveryText(t.trustedConfirmShow(owner)),
                const SizedBox(height: 16),
                if (_confirmQr != null) RecoveryQr(_confirmQr!),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(t.close),
                ),
              ]
            : [
                RecoveryText(t.trustedBecomeStep),
                const SizedBox(height: 20),
                if (pairing == null)
                  const Center(child: CircularProgressIndicator())
                else
                  RecoveryQr(pairing.qr),
                const SizedBox(height: 24),
                if (_busy) const LinearProgressIndicator(),
                FilledButton.icon(
                  onPressed: pairing == null || _busy ? null : _scan,
                  icon: const Icon(Icons.qr_code_scanner),
                  label: Text(t.trustedScan),
                ),
              ],
      ),
    );
  }
}

/// Güvenilir kişi: yanındaki kişinin kasasını kurtarmasına yardım et.
class _HelpRecoverPage extends StatefulWidget {
  const _HelpRecoverPage({required this.auth});

  final AuthService auth;

  @override
  State<_HelpRecoverPage> createState() => _HelpRecoverPageState();
}

class _HelpRecoverPageState extends State<_HelpRecoverPage> {
  String? _owner;
  String? _answer;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scan());
  }

  Future<void> _scan() async {
    final t = AppLocalizations.of(context)!;
    final qr = await scanRecoveryQr(
      context,
      prefix: RecoveryService.prefixRequest,
      title: t.trustedHelp,
      hint: t.trustedHelpStep1,
    );
    if (qr == null || !mounted) return;
    final owner = await RecoveryService.instance.ownerOfRequest(qr);
    if (!mounted) return;
    if (owner == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.trustedUnknown)));
      return;
    }
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => ScrollDialog(
        title: Text(t.trustedHelp),
        content: Text(t.trustedHelpConfirm(owner)),
        actions: [
          RoundIconButton(
            icon: Icons.close,
            tooltip: t.cancel,
            onPressed: () => Navigator.pop(c, false),
          ),
          RoundIconButton(
            icon: Icons.check,
            tooltip: t.trustedHelp,
            onPressed: () => Navigator.pop(c, true),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _busy = true);
    try {
      final answer = await RecoveryService.instance.answerRequest(qr, widget.auth.dek);
      if (mounted) {
        setState(() {
          _owner = owner;
          _answer = answer;
        });
      }
    } on RecoveryException {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.trustedUnknown)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final answer = _answer;
    return Scaffold(
      appBar: AppBar(title: Text(t.trustedHelp)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: answer == null
            ? [
                RecoveryText(t.trustedHelpStep1),
                const SizedBox(height: 20),
                if (_busy) const LinearProgressIndicator(),
                FilledButton.icon(
                  onPressed: _busy ? null : _scan,
                  icon: const Icon(Icons.qr_code_scanner),
                  label: Text(t.trustedScan),
                ),
              ]
            : [
                RecoveryText(t.trustedHelpStep2(_owner ?? '')),
                const SizedBox(height: 20),
                RecoveryQr(answer),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(t.close),
                ),
              ],
      ),
    );
  }
}
