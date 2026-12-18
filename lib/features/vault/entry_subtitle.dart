import 'package:flutter/material.dart';

import '../autofill/autofill_match.dart' show loginOf;
import 'vault_models.dart';
import 'vault_repository.dart';

/// Kayıt listelerinde başlığın altındaki satır: kullanıcı adı · alan adı.
///
/// Kullanıcı adı şifreli alanlardan okunur. Bu yüzden önce yalnızca alan adı
/// görünür, kullanıcı adı çözülünce eklenir. Her kayıt nesnesi için bir kez
/// çözülür; liste yeniden yüklenince (kayıt düzenlenince) yeniden okunur.
class EntrySubtitle extends StatefulWidget {
  const EntrySubtitle({super.key, required this.entry, required this.repo});

  final VaultEntry entry;
  final VaultRepository repo;

  @override
  State<EntrySubtitle> createState() => _EntrySubtitleState();
}

class _EntrySubtitleState extends State<EntrySubtitle> {
  static final _cache = Expando<String>('entryUsername');
  String? _user;

  @override
  void initState() {
    super.initState();
    _read();
  }

  @override
  void didUpdateWidget(EntrySubtitle old) {
    super.didUpdateWidget(old);
    if (!identical(old.entry, widget.entry)) _read();
  }

  void _read() {
    final e = widget.entry;
    _user = _cache[e];
    if (_user != null || e.id == null) return;
    widget.repo.fields(e.id!).then((f) {
      final u = (loginOf(f).username ?? '').trim();
      _cache[e] = u;
      if (mounted && identical(widget.entry, e)) setState(() => _user = u);
    }).catchError((Object _) {});
  }

  @override
  Widget build(BuildContext context) {
    final e = widget.entry;
    final user = _user ?? '';
    final parts = [
      if (user.isNotEmpty && user != e.title) user,
      if (e.domain != null && e.domain!.isNotEmpty && e.domain != user) e.domain!,
    ];
    if (parts.isEmpty) return const SizedBox.shrink();
    return Text(
      parts.join(' · '),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
