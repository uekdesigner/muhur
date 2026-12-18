import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cryptography/cryptography.dart' show SecretKey;

import '../../core/constants/app_theme.dart';
import '../../core/crypto/crypto_service.dart';
import '../../core/crypto/totp.dart';
import '../../core/entitlements/entitlements.dart';
import '../../core/storage/app_settings.dart';
import '../../core/storage/database_manager.dart';
import '../../core/utils/clipboard_service.dart';
import '../../core/widgets/muhur_widgets.dart';
import '../../core/widgets/panel_style.dart';
import '../../core/widgets/tablet_frame.dart';
import '../../l10n/app_localizations.dart';
import '../auth/auth_screens.dart';
import '../auth/auth_service.dart';
import '../vault/entry_subtitle.dart';
import '../vault/field_catalog.dart';
import '../vault/vault_models.dart';
import '../vault/vault_repository.dart';
import 'autofill_links.dart';
import 'autofill_match.dart';

/// Android'deki AutofillActivity ile konuşur: istek bilgisi, doldur, vazgeç.
const _channel = MethodChannel('com.muhur.app/autofill');

Future<void> _cancel() => _channel.invokeMethod('cancel');

/// Kayıtta 2FA anahtarı varsa o anki kod.
Future<String?> _totpNow(List<FieldData> fields) async {
  for (final f in fields) {
    if (f.type != 'totp' || f.value.trim().isEmpty) continue;
    final totp = Totp.parse(f.value);
    if (totp == null) continue;
    final counter =
        DateTime.now().millisecondsSinceEpoch ~/ 1000 ~/ totp.period;
    return totp.codeAt(counter);
  }
  return null;
}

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
  String _mode = 'fill';
  String? _domain;
  String? _package;
  String? _appLabel;
  String? _saveUser;
  String? _savePass;
  bool? _exists;
  bool _unlocked = false;
  int _sessionSecs = 0;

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
    // Doldurma oturumu: süre dolmadıysa kilit açma adımı atlanır.
    final secs = (req['sessionSeconds'] as int?) ?? 0;
    final fill = (req['mode'] as String? ?? 'fill') == 'fill';
    var resumed = false;
    if (secs > 0 && fill && exists && Entitlements.instance.isPro) {
      resumed = await _resumeSession();
    } else if (secs == 0) {
      try {
        await _channel.invokeMethod('sessionClear');
      } catch (_) {}
    }
    if (!mounted) return;
    setState(() {
      _mode = req['mode'] as String? ?? 'fill';
      _package = req['package'] as String?;
      _domain = req['domain'] as String?;
      _appLabel = req['appLabel'] as String?;
      _saveUser = req['username'] as String?;
      _savePass = req['password'] as String?;
      _exists = exists;
      _sessionSecs = fill ? secs : 0;
      _unlocked = resumed;
    });
  }

  Future<bool> _resumeSession() async {
    try {
      final bytes = await _channel.invokeMethod<Uint8List>('sessionGet');
      if (bytes == null) return false;
      await _auth.resumeWithKey(SecretKey(bytes));
      return true;
    } catch (_) {
      try {
        await _channel.invokeMethod('sessionClear');
      } catch (_) {}
      return false;
    }
  }

  Future<void> _startSession() async {
    if (_sessionSecs <= 0) return;
    try {
      final bytes = Uint8List.fromList(await _auth.sessionKeyBytes());
      await _channel.invokeMethod('sessionStart', {
        'key': bytes,
        'seconds': _sessionSecs,
      });
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    // Klavye açılınca pencere klavyenin üstüne kayar, üzerine binmez.
    final inset = mq.viewInsets.bottom;
    final room = mq.size.height - inset - mq.padding.top - 12;
    // Ana parola sorulurken küçük bir pencere; açılınca kayıt listesi.
    final asking = _exists == true && Entitlements.instance.isPro && !_unlocked;
    final want = asking ? 260.0 : mq.size.height * 0.62;
    var height = want < room ? want : room;
    if (height < 160) height = 160;
    return Stack(
      children: [
        // Soluk arka plan: dokununca doldurma iptal olur.
        Positioned.fill(
          child: GestureDetector(
            onTap: _cancel,
            child: const ColoredBox(color: Color(0x73000000)),
          ),
        ),
        AnimatedPadding(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          padding: EdgeInsets.only(bottom: inset),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              height: height,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                // Klavye payı yukarıda verildi; içteki ekranlar ayrıca küçülmesin.
                child: MediaQuery.removeViewInsets(
                  context: context,
                  removeBottom: true,
                  child: _content(context),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _content(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    if (_exists == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (!_exists!) {
      return _Message(
        icon: Icons.lock_outline,
        title: t.appName,
        body: t.afNoVault,
      );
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
        onDone: () async {
          await _startSession();
          if (mounted) setState(() => _unlocked = true);
        },
        autoBiometric: true,
        compact: true,
      );
    }
    final pass = _savePass;
    if (_mode == 'save' && pass != null && pass.isNotEmpty) {
      return _SaveScreen(
        auth: _auth,
        domain: _domain,
        package: _package,
        appLabel: _appLabel,
        username: _saveUser,
        password: pass,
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
  late final VaultRepository _repo = VaultRepository(
    widget.auth,
    CryptoService(),
  );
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

  String get _target =>
      AutofillLinks.targetOf(domain: widget.domain, package: widget.package);

  Future<void> _load() async {
    final all = await _repo.entries();
    // Daha önce bu uygulama / site için seçilen kayıt en üstte gelir.
    final linked = await AutofillLinks.entryFor(_target);
    // Tarayıcıda site adı bilinir; paket adı (ör. Chrome) eşleştirmeye katılmaz.
    final pkg = widget.domain == null ? widget.package : null;
    final scored = [
      for (final e in all)
        (
          e,
          e.id != null && e.id == linked
              ? 1000
              : matchScore(e, domain: widget.domain, package: pkg),
        ),
    ]..removeWhere((x) => x.$2 == 0);
    scored.sort((a, b) => b.$2.compareTo(a.$2));
    if (!mounted) return;
    // Yalnızca tek ve güçlü bir eşleşme varsa liste göstermeden doldurulur.
    // Birden fazla hesap varsa liste açılır; daha önce seçilen kayıt en üstte durur.
    final first = scored.isEmpty ? null : scored.first;
    final auto = first != null && scored.length == 1 && first.$2 >= 70;
    setState(() {
      _all = all;
      _matches = [for (final x in scored) x.$1];
      _loading = auto;
    });
    final pick = auto ? first : null;
    if (pick != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await _pick(pick.$1);
        // Doldurma yapılamadıysa (ör. kayıtta giriş bilgisi yok) liste açılır.
        if (mounted) setState(() => _loading = false);
      });
    }
  }

  Future<void> _pick(VaultEntry e) async {
    final id = e.id;
    if (_busy || id == null) return;
    final t = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    final fields = await _repo.fields(id);
    final login = loginOf(fields);
    if (login.username == null && login.password == null) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(t.afNoLogin)));
      return;
    }
    await AutofillLinks.remember(_target, id);
    // 2FA anahtarı varsa o anki kod panoya kopyalanır (süre dolunca silinir).
    String? toast;
    final code = await _totpNow(fields);
    if (code != null) {
      await ClipboardService.instance.copy(code);
      toast = t.afTotpCopied;
    }
    // Değerler alındı; kasa hemen kilitlenir, sonra Android'e verilir.
    await widget.auth.lock();
    await _channel.invokeMethod('fill', {
      'username': login.username,
      'password': login.password,
      'toast': toast,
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
    subtitle: EntrySubtitle(entry: e, repo: _repo),
    onTap: _busy ? null : () => _pick(e),
  );
}

/// "MÜHÜR'e kaydedilsin mi?" sonrası: elle girilen bilgiler yeni kayıt olur
/// ya da aynı hesabın kayıtlı şifresi güncellenir.
class _SaveScreen extends StatefulWidget {
  const _SaveScreen({
    required this.auth,
    required this.password,
    this.domain,
    this.package,
    this.appLabel,
    this.username,
  });

  final AuthService auth;
  final String password;
  final String? domain;
  final String? package;
  final String? appLabel;
  final String? username;

  @override
  State<_SaveScreen> createState() => _SaveScreenState();
}

class _SaveScreenState extends State<_SaveScreen> {
  late final VaultRepository _repo = VaultRepository(
    widget.auth,
    CryptoService(),
  );
  late final _title = TextEditingController(text: _defaultTitle());
  late final _user = TextEditingController(text: widget.username ?? '');
  List<Category> _cats = [];
  int? _catId;
  VaultEntry? _existing;
  bool _same = false;
  bool _show = false;
  bool _busy = false;
  bool _loading = true;

  String get _target =>
      AutofillLinks.targetOf(domain: widget.domain, package: widget.package);

  String _defaultTitle() {
    final label = widget.appLabel?.trim() ?? '';
    if (label.isNotEmpty) return label;
    final b = brandOf(widget.domain) ?? brandOfPackage(widget.package) ?? '';
    return b.isEmpty ? '' : b[0].toUpperCase() + b.substring(1);
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _title.dispose();
    _user.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final cats = await _repo.categories();
    final all = await _repo.entries();
    final linked = await AutofillLinks.entryFor(_target);
    final pkg = widget.domain == null ? widget.package : null;
    final user = widget.username?.trim() ?? '';
    // Aynı uygulama / siteye ait, aynı kullanıcı adlı kayıt varsa
    // yeni kayıt yerine şifresi güncellenebilir.
    VaultEntry? existing;
    var same = false;
    for (final e in all) {
      final id = e.id;
      if (id == null) continue;
      final related =
          id == linked ||
          matchScore(e, domain: widget.domain, package: pkg) >= 50;
      if (!related) continue;
      final fields = await _repo.fields(id);
      final login = loginOf(fields);
      if (user.isNotEmpty && login.username != user) continue;
      if (login.password == null) continue;
      existing = e;
      same = login.password == widget.password;
      break;
    }
    final wanted = widget.domain != null ? 'websites' : 'other';
    int? catId;
    for (final c in cats) {
      if (c.nameKey == wanted) catId = c.id;
    }
    if (!mounted) return;
    setState(() {
      _cats = cats;
      _catId = catId ?? (cats.isEmpty ? null : cats.first.id);
      _existing = existing;
      _same = same;
      _loading = false;
    });
  }

  Future<void> _finish() async {
    await widget.auth.lock();
    await _cancel();
  }

  Future<void> _run(Future<void> Function() job) async {
    final t = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      await job();
      await _finish();
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(t.afSaveFailed)));
    }
  }

  /// Mevcut kaydın şifresini değiştirir (eski şifre geçmişe düşer).
  Future<void> _update() => _run(() async {
    final e = _existing!;
    final fields = await _repo.fields(e.id!);
    final pf = passFieldOf(fields);
    if (pf == null) throw StateError('şifre alanı yok');
    pf.value = widget.password;
    await _repo.save(e, fields);
    await AutofillLinks.remember(_target, e.id!);
  });

  Future<void> _saveNew() {
    final t = AppLocalizations.of(context)!;
    return _run(() async {
      final cat = _cats.firstWhere((c) => c.id == _catId);
      final keys = loginKeysByCategory[cat.nameKey] ?? ('username', 'password');
      final specs = FieldCatalog.forCategory(cat.nameKey);
      String labelOf(String key, String fallback) {
        for (final s in specs) {
          if (s.key == key) return s.labelOf(t);
        }
        return fallback;
      }

      final user = _user.text.trim();
      final title = _title.text.trim();
      final id = await _repo.save(
        VaultEntry(
          categoryId: cat.id,
          title: title.isNotEmpty
              ? title
              : (widget.domain ??
                    widget.appLabel ??
                    widget.package ??
                    t.appName),
          domain: widget.domain,
        ),
        [
          if (user.isNotEmpty)
            FieldData(
              key: keys.$1,
              label: labelOf(keys.$1, t.fieldUsername),
              value: user,
            ),
          FieldData(
            key: keys.$2,
            label: labelOf(keys.$2, t.fieldPassword),
            value: widget.password,
            type: 'password',
            sensitive: true,
          ),
        ],
      );
      await AutofillLinks.remember(_target, id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final target = widget.appLabel ?? widget.domain ?? widget.package ?? '';
    final existing = _existing;
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.afSaveTitle),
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
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_busy) const LinearProgressIndicator(),
                if (existing != null && _same) ...[
                  _note(
                    Icons.check_circle_outline,
                    t.afSaveSame(existing.title),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _cancel,
                    icon: const Icon(Icons.check),
                    label: Text(t.close),
                  ),
                ] else ...[
                  if (existing != null) ...[
                    _note(Icons.sync, t.afSaveUpdate(existing.title)),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: _busy ? null : _update,
                      icon: const Icon(Icons.sync),
                      label: Text(t.afSaveUpdateBtn),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      t.afSaveOrNew,
                      style: TextStyle(
                        color: MuhurColors.bronzeLight,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  TextField(
                    controller: _title,
                    decoration: InputDecoration(labelText: t.title),
                  ),
                  const SizedBox(height: 12),
                  Text(t.category, style: TextStyle(color: MuhurColors.cream)),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final c in _cats)
                        ChoiceChip(
                          avatar: Icon(c.icon, size: 18),
                          label: Text(c.label(t)),
                          selected: c.id == _catId,
                          onSelected: (_) => setState(() => _catId = c.id),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _user,
                    decoration: InputDecoration(labelText: t.fieldUsername),
                  ),
                  const SizedBox(height: 12),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: t.fieldPassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _show ? Icons.visibility_off : Icons.visibility,
                        ),
                        onPressed: () => setState(() => _show = !_show),
                      ),
                    ),
                    child: Text(
                      _show
                          ? widget.password
                          : '•' * widget.password.length.clamp(6, 16).toInt(),
                      style: TextStyle(color: MuhurColors.cream),
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: _busy || _catId == null ? null : _saveNew,
                    icon: const Icon(Icons.save_outlined),
                    label: Text(t.save),
                  ),
                ],
              ],
            ),
    );
  }

  Widget _note(IconData icon, String text) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, color: MuhurColors.bronzeLight),
      const SizedBox(width: 12),
      Expanded(
        child: Text(
          text,
          style: TextStyle(color: MuhurColors.cream, height: 1.4),
        ),
      ),
    ],
  );
}
