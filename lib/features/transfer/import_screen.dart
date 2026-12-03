import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_theme.dart';
import '../../core/utils/motion.dart';
import '../../core/widgets/dialog_parts.dart';
import '../../l10n/app_localizations.dart';
import '../auth/auth_service.dart';
import '../vault/vault_models.dart';
import '../vault/vault_repository.dart';
import 'csv_reader.dart';
import 'import_parser.dart';
import 'import_service.dart';

enum _Step { intro, mapping, review }

/// Ayarlar → Yedekleme → Başka uygulamadan içe aktar (Pro).
///
/// CSV dosyası seçilir → sütunlar tanınmazsa eşleştirilir → kayıtlar
/// incelenir (yeni / şifresi farklı / zaten var) → onaylananlar yazılır.
/// Dosya yalnızca telefonda okunur.
class ImportScreen extends StatefulWidget {
  const ImportScreen({super.key, required this.auth, required this.repo});

  final AuthService auth;
  final VaultRepository repo;

  @override
  State<ImportScreen> createState() => _ImportScreenState();
}

class _ImportScreenState extends State<ImportScreen> {
  static const _maxBytes = 20 * 1024 * 1024;

  late final ImportService _service = ImportService(widget.repo);
  _Step _step = _Step.intro;
  bool _busy = false;
  int _done = 0;
  int _total = 0;

  List<List<String>> _rows = const [];
  List<ImportColumn> _map = const [];
  bool _hasHeader = true;
  String? _source;
  List<ImportItem> _items = const [];
  List<Category> _cats = const [];

  int get _width {
    var w = 0;
    for (final r in _rows.take(30)) {
      if (r.length > w) w = r.length;
    }
    return w;
  }

  void _snack(String text) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(text)),
    snackBarAnimationStyle: Motion.style,
  );

  Future<void> _pick() async {
    final t = AppLocalizations.of(context)!;
    final file = await widget.auth.runExternal(
      () => FilePicker.pickFile(dialogTitle: t.importPick),
    );
    if (file == null || !mounted) return;
    final size = await file.length();
    if (!mounted) return;
    if (size != null && size > _maxBytes) {
      _snack(t.importBadFile);
      return;
    }
    setState(() => _busy = true);
    try {
      final rows = CsvReader.parse(await file.readAsBytes());
      if (rows.isEmpty) throw const FormatException('boş');
      _rows = rows;
      final header = rows.first;
      final auto = autoMap(header);
      _source = detectSource(header);
      if (isUsable(auto)) {
        _hasHeader = true;
        _map = auto;
        await _review();
      } else {
        _hasHeader = !looksLikeData(header);
        _map = suggestManual(_hasHeader ? header : const [], _width);
        if (mounted) setState(() => _step = _Step.mapping);
      }
    } catch (_) {
      if (mounted) _snack(t.importBadFile);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _review() async {
    final t = AppLocalizations.of(context)!;
    final items = buildItems(
      _rows,
      _map,
      hasHeader: _hasHeader,
      untitled: t.importUntitled,
    );
    if (items.isEmpty) {
      _snack(t.importEmpty);
      return;
    }
    setState(() => _busy = true);
    try {
      await _service.classify(items);
      final cats = await widget.repo.categories();
      if (!mounted) return;
      setState(() {
        _items = items;
        _cats = cats;
        _step = _Step.review;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  int get _selectedCount => _items
      .where((i) => i.selected && i.status != ImportStatus.same)
      .length;

  Future<void> _commit() async {
    final t = AppLocalizations.of(context)!;
    setState(() {
      _busy = true;
      _done = 0;
      _total = _selectedCount;
    });
    final r = await _service.commit(
      _items,
      _cats,
      t,
      onProgress: (d, _) {
        if (mounted) setState(() => _done = d);
      },
    );
    if (!mounted) return;
    setState(() => _busy = false);
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      animationStyle: Motion.style,
      builder: (c) => ScrollDialog(
        title: Text(t.importDoneTitle),
        content: Text(
          '${t.importDoneBody(r.added, r.updated, r.skipped)}\n\n${t.importDeleteFile}',
        ),
        actions: [
          RoundIconButton(
            icon: Icons.check,
            tooltip: t.close,
            primary: true,
            onPressed: () => Navigator.pop(c),
          ),
        ],
      ),
    );
    if (mounted) Navigator.pop(context, r);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final body = switch (_step) {
      _Step.intro => _introView(t),
      _Step.mapping => _mappingView(t),
      _Step.review => _reviewView(t),
    };
    return PopScope(
      canPop: !_busy,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            switch (_step) {
              _Step.intro => t.importTitle,
              _Step.mapping => t.importMapTitle,
              _Step.review => t.importReviewTitle,
            },
          ),
        ),
        body: body,
        bottomNavigationBar: _step == _Step.review ? _bottom(t) : null,
      ),
    );
  }

  TextStyle get _text => TextStyle(color: MuhurColors.cream, height: 1.45);

  Widget _introView(AppLocalizations t) {
    Widget how(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: MuhurColors.bronzeLight),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: _text)),
        ],
      ),
    );

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Icon(Icons.move_to_inbox_outlined, size: 56, color: MuhurColors.bronzeLight),
        const SizedBox(height: 16),
        Text(t.importIntro, style: _text),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: _busy ? null : _pick,
          icon: const Icon(Icons.file_open_outlined),
          label: Text(t.importPick),
        ),
        if (_busy) ...[const SizedBox(height: 12), const LinearProgressIndicator()],
        const SizedBox(height: 28),
        Text(
          t.importHowTitle,
          style: TextStyle(
            color: MuhurColors.bronzeLight,
            fontWeight: FontWeight.w700,
          ),
        ),
        how(Icons.key_outlined, t.importHowGoogle),
        how(Icons.apps, t.importHowOther),
        how(Icons.table_chart_outlined, t.importHowExcel),
      ],
    );
  }

  String _colName(AppLocalizations t, ImportColumn c) => switch (c) {
    ImportColumn.title => t.importColTitle,
    ImportColumn.url => t.importColUrl,
    ImportColumn.username => t.importColUser,
    ImportColumn.password => t.importColPassword,
    ImportColumn.totp => t.importColTotp,
    ImportColumn.notes => t.importColNotes,
    _ => t.importColIgnore,
  };

  Widget _mappingView(AppLocalizations t) {
    final width = _width;
    final header = _hasHeader && _rows.isNotEmpty ? _rows.first : const <String>[];
    final sampleAt = _hasHeader ? 1 : 0;
    final sample = _rows.length > sampleAt ? _rows[sampleAt] : const <String>[];
    final ok = isUsable(_map);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(t.importMapHint, style: _text),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _hasHeader,
          onChanged: (v) => setState(() {
            _hasHeader = v;
            _map = suggestManual(v ? _rows.first : const [], width);
          }),
          title: Text(t.importHasHeader),
        ),
        for (var i = 0; i < width; i++)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              i < header.length && header[i].trim().isNotEmpty
                  ? header[i]
                  : t.importColumnN(i + 1),
              style: TextStyle(color: MuhurColors.cream),
            ),
            subtitle: Text(
              i < sample.length ? sample[i] : '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: DropdownButton<ImportColumn>(
              value: _map[i],
              onChanged: (v) => setState(() => _map[i] = v ?? ImportColumn.ignore),
              items: [
                for (final c in manualColumns)
                  DropdownMenuItem(value: c, child: Text(_colName(t, c))),
              ],
            ),
          ),
        const SizedBox(height: 16),
        if (!ok)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              t.importNeedPassword,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        if (_busy) const LinearProgressIndicator(),
        FilledButton(
          onPressed: ok && !_busy ? _review : null,
          child: Text(t.importNext),
        ),
      ],
    );
  }

  Widget _reviewView(AppLocalizations t) {
    final groups = <(ImportStatus, String, String?)>[
      (ImportStatus.fresh, t.importNew, null),
      (ImportStatus.changed, t.importChanged, t.importChangedHint),
      (ImportStatus.same, t.importSame, t.importSameHint),
    ];
    final rows = <Widget>[
      if (_source != null)
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(
            t.importDetected(_source!),
            style: TextStyle(color: MuhurColors.bronzeLight),
          ),
        ),
      Text(t.importReviewHint, style: _text),
    ];
    for (final (status, title, hint) in groups) {
      final list = _items.where((i) => i.status == status).toList();
      if (list.isEmpty) continue;
      final selectable = status != ImportStatus.same;
      final on = list.where((i) => i.selected).length;
      rows.add(
        Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Row(
            children: [
              if (selectable)
                Checkbox(
                  tristate: true,
                  value: on == 0 ? false : (on == list.length ? true : null),
                  onChanged: _busy
                      ? null
                      : (_) => setState(() {
                          final v = on != list.length;
                          for (final i in list) {
                            i.selected = v;
                          }
                        }),
                ),
              Expanded(
                child: Text(
                  '$title (${list.length})',
                  style: TextStyle(
                    color: MuhurColors.bronzeLight,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
      if (hint != null) {
        rows.add(Text(hint, style: _text.copyWith(fontSize: 13)));
      }
      for (final it in list) {
        rows.add(_tile(t, it, selectable));
      }
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: rows,
    );
  }

  Widget _tile(AppLocalizations t, ImportItem it, bool selectable) {
    final sub = [
      if ((it.username ?? '').isNotEmpty) it.username!,
      if (it.domain != null) it.domain! else if (it.package != null) it.package!,
    ].join(' · ');
    Category? cat;
    for (final c in _cats) {
      if (c.nameKey == it.catKey) cat = c;
    }
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Checkbox(
        value: selectable && it.selected,
        onChanged: !selectable || _busy
            ? null
            : (v) => setState(() => it.selected = v ?? false),
      ),
      title: Text(
        it.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: MuhurColors.cream),
      ),
      subtitle: sub.isEmpty
          ? null
          : Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: it.status == ImportStatus.fresh && cat != null
          ? PopupMenuButton<String>(
              tooltip: t.importChangeCategory,
              enabled: !_busy,
              icon: Icon(cat.icon, color: MuhurColors.bronzeLight),
              onSelected: (k) => setState(() => it.catKey = k),
              itemBuilder: (_) => [
                for (final c in _cats)
                  PopupMenuItem(
                    value: c.nameKey,
                    child: Row(
                      children: [
                        Icon(c.icon, size: 20),
                        const SizedBox(width: 12),
                        Text(c.label(t)),
                      ],
                    ),
                  ),
              ],
            )
          : null,
    );
  }

  Widget _bottom(AppLocalizations t) {
    final count = _selectedCount;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_busy && _total > 0) ...[
              LinearProgressIndicator(value: _done / _total),
              const SizedBox(height: 6),
              Text(t.importWorking(_done, _total), style: _text),
              const SizedBox(height: 6),
            ],
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: count == 0 || _busy ? null : _commit,
                icon: const Icon(Icons.download_done),
                label: Text(t.importGo(count)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
