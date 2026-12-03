import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_theme.dart';
import '../../core/utils/motion.dart';
import '../../core/widgets/dialog_parts.dart';
import '../../l10n/app_localizations.dart';
import '../auth/auth_service.dart';
import '../vault/vault_repository.dart';
import 'export_service.dart';
import 'keepass.dart';

/// Ayarlar → Yedekleme → Başka uygulamaya dışa aktar (Pro).
///
/// KeePass (.kdbx, şifreli) ya da CSV (şifresiz, Google biçimi).
/// İkisinde de önce ana parola sorulur.
class ExportScreen extends StatefulWidget {
  const ExportScreen({super.key, required this.auth, required this.repo});

  final AuthService auth;
  final VaultRepository repo;

  @override
  State<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends State<ExportScreen> {
  bool _busy = false;

  void _snack(String text) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(text)),
    snackBarAnimationStyle: Motion.style,
  );

  String _fileName(String ext) {
    final n = DateTime.now();
    String two(int v) => v.toString().padLeft(2, '0');
    return 'muhur-${n.year}-${two(n.month)}-${two(n.day)}.$ext';
  }

  Future<void> _export({required bool kdbx}) async {
    final t = AppLocalizations.of(context)!;
    final filePassword = await showDialog<String>(
      context: context,
      animationStyle: Motion.style,
      barrierDismissible: false,
      builder: (_) => _ExportAuthDialog(auth: widget.auth, kdbx: kdbx),
    );
    if (filePassword == null || !mounted) return;
    setState(() => _busy = true);
    try {
      final entries = await ExportService(widget.repo).collect(t);
      if (entries.isEmpty) {
        if (mounted) _snack(t.exportEmpty);
        return;
      }
      final Uint8List bytes = kdbx
          ? await Keepass.write(entries, filePassword, name: 'MÜHÜR')
          : ExportService.csv(entries);
      final saved = await widget.auth.runExternal(
        () => FilePicker.saveFile(
          fileName: _fileName(kdbx ? 'kdbx' : 'csv'),
          bytes: bytes,
          dialogTitle: t.exportTitle,
        ),
      );
      if (saved != null && mounted) _snack(t.exportSaved);
    } catch (_) {
      if (mounted) _snack(t.exportFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final text = TextStyle(color: MuhurColors.cream, height: 1.45);
    Widget option({
      required IconData icon,
      required String title,
      required String desc,
      required VoidCallback onTap,
    }) => Card(
      margin: const EdgeInsets.only(top: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: _busy ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: MuhurColors.bronzeLight, size: 28),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: MuhurColors.cream,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(desc, style: text.copyWith(fontSize: 13)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return PopScope(
      canPop: !_busy,
      child: Scaffold(
        appBar: AppBar(title: Text(t.exportTitle)),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Icon(Icons.outbox_outlined, size: 56, color: MuhurColors.bronzeLight),
            const SizedBox(height: 16),
            Text(t.exportIntro, style: text),
            option(
              icon: Icons.lock_outline,
              title: t.exportKdbx,
              desc: t.exportKdbxDesc,
              onTap: () => _export(kdbx: true),
            ),
            option(
              icon: Icons.description_outlined,
              title: t.exportCsv,
              desc: t.exportCsvDesc,
              onTap: () => _export(kdbx: false),
            ),
            if (_busy) ...[
              const SizedBox(height: 20),
              const LinearProgressIndicator(),
              const SizedBox(height: 8),
              Text(t.exportWorking, style: text, textAlign: TextAlign.center),
            ],
          ],
        ),
      ),
    );
  }
}

/// KDBX: dosya parolası (iki kez) + ana parola.
/// CSV: şifresiz dosya uyarısı + sorumluluk onayı + ana parola.
/// Başarılıysa dosya parolasını (CSV'de boş metin) döndürür.
class _ExportAuthDialog extends StatefulWidget {
  const _ExportAuthDialog({required this.auth, required this.kdbx});

  final AuthService auth;
  final bool kdbx;

  @override
  State<_ExportAuthDialog> createState() => _ExportAuthDialogState();
}

class _ExportAuthDialogState extends State<_ExportAuthDialog> {
  final _file1 = TextEditingController();
  final _file2 = TextEditingController();
  final _master = TextEditingController();
  bool _agree = false;
  bool _show = false;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _file1.dispose();
    _file2.dispose();
    _master.dispose();
    super.dispose();
  }

  bool get _ready =>
      !_busy &&
      _master.text.isNotEmpty &&
      (widget.kdbx ? _file1.text.isNotEmpty : _agree);

  Future<void> _submit() async {
    if (!_ready) return;
    final t = AppLocalizations.of(context)!;
    if (widget.kdbx) {
      if (_file1.text.length < 8) {
        setState(() => _error = t.passwordTooShort);
        return;
      }
      if (_file1.text != _file2.text) {
        setState(() => _error = t.passwordsDontMatch);
        return;
      }
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    String? error;
    try {
      await widget.auth.verifyPassword(_master.text);
    } on WrongPasswordException {
      error = t.wrongPassword;
    } on LockedOutException catch (e) {
      error = t.lockedOut(e.remaining.inSeconds);
    } catch (_) {
      error = t.exportFailed;
    }
    if (!mounted) return;
    if (error == null) {
      Navigator.pop(context, widget.kdbx ? _file1.text : '');
      return;
    }
    setState(() {
      _busy = false;
      _error = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    InputDecoration deco(String label) => InputDecoration(
      labelText: label,
      suffixIcon: PasswordToggleButton(
        shown: _show,
        onPressed: () => setState(() => _show = !_show),
      ),
    );
    Widget field(TextEditingController c, String label) => Padding(
      padding: const EdgeInsets.only(top: 10),
      child: TextField(
        controller: c,
        obscureText: !_show,
        enableSuggestions: false,
        autocorrect: false,
        enabled: !_busy,
        onChanged: (_) => setState(() => _error = null),
        decoration: deco(label),
      ),
    );

    return ScrollDialog(
      title: Text(widget.kdbx ? t.exportKdbx : t.exportCsv),
      actions: [
        RoundIconButton(
          icon: Icons.close,
          tooltip: t.cancel,
          onPressed: _busy ? null : () => Navigator.pop(context),
        ),
        RoundIconButton(
          icon: Icons.outbox_outlined,
          tooltip: t.exportTitle,
          primary: true,
          busy: _busy,
          onPressed: _ready ? _submit : null,
        ),
      ],
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.kdbx) ...[
            Text(t.exportFilePasswordHint),
            field(_file1, t.exportFilePassword),
            field(_file2, t.exportFilePasswordAgain),
          ] else ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.warning_amber_rounded, color: Colors.amber),
                const SizedBox(width: 10),
                Expanded(child: Text(t.exportCsvWarn)),
              ],
            ),
            CheckboxListTile(
              value: _agree,
              onChanged: _busy ? null : (v) => setState(() => _agree = v ?? false),
              title: Text(t.exportCsvAgree, style: const TextStyle(fontSize: 14)),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
              dense: true,
            ),
          ],
          field(_master, t.masterPassword),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
        ],
      ),
    );
  }
}
