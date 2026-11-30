import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_theme.dart';
import '../../core/crypto/crypto_service.dart';
import '../../core/entitlements/entitlements.dart';
import '../../core/storage/app_settings.dart';
import '../../core/storage/database_manager.dart';
import '../../core/widgets/muhur_widgets.dart';
import '../../core/widgets/panel_style.dart';
import '../../core/widgets/tablet_frame.dart';
import '../../l10n/app_localizations.dart';
import '../auth/auth_screens.dart';
import '../auth/auth_service.dart';
import '../vault/vault_models.dart';
import '../vault/vault_repository.dart';
import 'autofill_match.dart';

/// Android'deki AutofillActivity ile konuşur: istek bilgisi, doldur, vazgeç.
const _channel = MethodChannel('com.muhur.app/autofill');

Future<void> _cancel() => _channel.invokeMethod('cancel');

/// Otomatik doldurma ekranı. Ayrı bir Android sürecinde, `autofillMain`
/// girişiyle açılır: kasa kilidi → kayıt seçimi → değerler Android'e verilir.
class AutofillApp extends StatelessWidget {
  const AutofillApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale?>(
      valueListenable: AppSettings.instance.locale,
      builder: (context, loc, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: loc,
        onGenerateTitle: (c) {
          final t = AppLocalizations.of(c)!;
          AuthService.bioCancelLabel = t.cancel;
          return t.appName;
        },
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (c, child) => PanelScope(child: TabletFrame(child: child)),
        theme: buildMuhurTheme(),
        home: const _AutofillFlow(),
      ),
    );
  }
}

class _AutofillFlow extends StatefulWidget {
  const _AutofillFlow();

  @override
  State<_AutofillFlow> createState() => _AutofillFlowState();
}

class _AutofillFlowState extends State<_AutofillFlow> {
  final AuthService _auth = AuthService(CryptoService(), DatabaseManager());
  String? _domain;
  String? _package;
  bool? _exists;
  bool _unlocked = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    Map<String, Object?> req = const {};
    try {
      req = await _channel.invokeMapMethod<String, Object?>('request') ?? req;
    } catch (_) {}
    final exists = await _auth.vaultExists();
    if (!mounted) return;
    setState(() {
      _package = req['package'] as String?;
      _domain = req['domain'] as String?;
      _exists = exists;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    if (_exists == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (!_exists!) {
      return _Message(icon: Icons.lock_outline, title: t.appName, body: t.afNoVault);
    }
    if (!Entitlements.instance.isPro) {
      return _Message(
        icon: Icons.workspace_premium,
        title: t.afProTitle,
        body: t.afProBody,
      );
    }
    if (!_unlocked) {
      return UnlockScreen(
        auth: _auth,
        onDone: () => setState(() => _unlocked = true),
      );
    }
    return _Picker(auth: _auth, domain: _domain, package: _package);
  }
}

/// Kasa yok / Pro gerekli gibi durumlarda bilgi ve iki düğme.
class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.title, required this.body});

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      body: MuhurBackground(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 56, color: MuhurColors.bronzeLight),
                const SizedBox(height: 16),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: MuhurColors.cream,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  body,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: MuhurColors.cream, height: 1.45),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: () => _channel.invokeMethod('openApp'),
                  child: Text(t.afOpenApp),
                ),
                const SizedBox(height: 8),
                TextButton(onPressed: _cancel, child: Text(t.cancel)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Kilit açıldıktan sonra: uygun kayıtlar üstte, aranabilir tüm liste altta.
class _Picker extends StatefulWidget {
  const _Picker({required this.auth, this.domain, this.package});

  final AuthService auth;
  final String? domain;
  final String? package;

  @override
  State<_Picker> createState() => _PickerState();
}

class _PickerState extends State<_Picker> {
  late final VaultRepository _repo = VaultRepository(widget.auth, CryptoService());
  final _q = TextEditingController();
  List<VaultEntry> _all = [];
  List<VaultEntry> _matches = [];
  bool _loading = true;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final all = await _repo.entries();
    // Tarayıcıda site adı bilinir; paket adı (ör. Chrome) eşleştirmeye katılmaz.
    final pkg = widget.domain == null ? widget.package : null;
    final scored = [
      for (final e in all) (e, matchScore(e, domain: widget.domain, package: pkg)),
    ]..removeWhere((x) => x.$2 == 0);
    scored.sort((a, b) => b.$2.compareTo(a.$2));
    if (!mounted) return;
    setState(() {
      _all = all;
      _matches = [for (final x in scored) x.$1];
      _loading = false;
    });
  }

  Future<void> _pick(VaultEntry e) async {
    final id = e.id;
    if (_busy || id == null) return;
    final t = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    final login = loginOf(await _repo.fields(id));
    if (login.username == null && login.password == null) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.afNoLogin)));
      return;
    }
    // Değerler alındı; kasa hemen kilitlenir, sonra Android'e verilir.
    await widget.auth.lock();
    await _channel.invokeMethod('fill', {
      'username': login.username,
      'password': login.password,
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final q = _q.text.trim().toLowerCase();
    final target = widget.domain ?? widget.package ?? '';
    final List<Widget> items;
    if (q.isNotEmpty) {
      items = [
        for (final e in _all)
          if (e.title.toLowerCase().contains(q) ||
              (e.domain ?? '').toLowerCase().contains(q))
            _tile(e),
      ];
    } else {
      final ids = {for (final e in _matches) e.id};
      items = [
        if (_matches.isNotEmpty) _header(t.afMatches),
        for (final e in _matches) _tile(e),
        if (_all.length > _matches.length) _header(t.afAll),
        for (final e in _all)
          if (!ids.contains(e.id)) _tile(e),
      ];
    }

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.afTitle),
            if (target.isNotEmpty)
              Text(
                target,
                style: TextStyle(fontSize: 12, color: MuhurColors.bronzeLight),
                overflow: TextOverflow.ellipsis,
              ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.close),
          tooltip: t.cancel,
          onPressed: _cancel,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _q,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: t.afSearch,
                prefixIcon: const Icon(Icons.search),
                isDense: true,
              ),
            ),
          ),
          if (_busy) const LinearProgressIndicator(),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _all.isEmpty
                ? Center(child: Text(t.afEmpty))
                : ListView(children: items),
          ),
        ],
      ),
    );
  }

  Widget _header(String text) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
    child: Text(
      text,
      style: TextStyle(
        color: MuhurColors.bronzeLight,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
      ),
    ),
  );

  Widget _tile(VaultEntry e) => ListTile(
    leading: Icon(Icons.vpn_key_outlined, color: MuhurColors.bronzeLight),
    title: Text(e.title, style: TextStyle(color: MuhurColors.cream)),
    subtitle: e.domain == null ? null : Text(e.domain!),
    onTap: _busy ? null : () => _pick(e),
  );
}
