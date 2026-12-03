import 'import_parser.dart';

/// Notlar, WhatsApp, TXT ya da Markdown metninden kayıt çıkarır.
///
/// Tanıdıkları:
/// * Etiketli satırlar: "Şifre: …", "Kullanıcı adı = …", "**E-posta:** …"
/// * Tek satırlık kayıtlar: "Instagram - ali_123 - sifre", "facebook.com ali@x.com pw"
/// * Alt alta yazılmış kayıtlar: başlık, kullanıcı adı, şifre
/// * Markdown başlıkları (# Gmail) ve tabloları (| Site | Şifre |)
/// * WhatsApp'tan kopyalanan "[03.12.2026 09:00] Ali: …" önekleri
///
/// Boş satır kaydı bitirir. Kesin olmayan durumlar inceleme ekranında
/// kullanıcıya gösterilir; şifresi ya da kullanıcı adı olmayan parçalar atlanır.
List<ImportItem> parseFreeText(String text, {required String untitled}) =>
    _TextParser(untitled).run(text);

class _Acc {
  String? title;
  String? url;
  String? user;
  bool userGuessed = false;
  String? pass;
  String? totp;
  String? folder;
  String? cardNumber;
  String? cardExpiry;
  String? cardCvv;
  String? cardPin;
  final notes = <String>[];

  bool get blank =>
      title == null && url == null && user == null && pass == null && totp == null;
}

final _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
final _scheme = RegExp(r'^[a-zA-Z][a-zA-Z0-9+.-]*://');
final _domain = RegExp(r'^(www\.)?[a-z0-9-]+(\.[a-z0-9-]+)*\.[a-z]{2,12}(:\d+)?(/\S*)?$', caseSensitive: false);
final _label = RegExp(r'^([^:=：]{1,40}?)\s*[:=：]\s*(.+)$');
final _bullet = RegExp(r'^([-*+•>]|\d{1,3}[.)])\s+');
final _whatsapp = RegExp(r'^\[[^\]]{4,30}\]\s*[^:]{1,40}:\s*');
final _rule = RegExp(r'^(-{3,}|\*{3,}|_{3,}|={3,})$');
final _heading = RegExp(r'^#{1,6}\s+(.*)$');
final _sep = RegExp(r'\s+[-–—/|]\s+|\t+');

/// Metinde CSV'den farklı anlaşılan etiketler.
const _textColumns = {
  'id': ImportColumn.username,
  'web': ImportColumn.url,
  'websayfasi': ImportColumn.url,
  'giris': ImportColumn.username,
};

/// Uygulamanın dillerinde sık kullanılan etiketler (küçük harf, olduğu gibi).
const _multiLabels = {
  // şifre
  'пароль': ImportColumn.password, 'كلمة المرور': ImportColumn.password,
  'كلمة السر': ImportColumn.password, 'पासवर्ड': ImportColumn.password,
  'パスワード': ImportColumn.password, '비밀번호': ImportColumn.password,
  'รหัสผ่าน': ImportColumn.password, 'mật khẩu': ImportColumn.password,
  'kata sandi': ImportColumn.password, 'sandi': ImportColumn.password,
  'passwort': ImportColumn.password, 'kennwort': ImportColumn.password,
  'contraseña': ImportColumn.password, 'clave': ImportColumn.password,
  'mot de passe': ImportColumn.password, 'mdp': ImportColumn.password,
  'senha': ImportColumn.password, 'wachtwoord': ImportColumn.password,
  'lösenord': ImportColumn.password, 'hasło': ImportColumn.password,
  // kullanıcı adı
  'логин': ImportColumn.username, 'имя пользователя': ImportColumn.username,
  'пользователь': ImportColumn.username, 'اسم المستخدم': ImportColumn.username,
  'यूज़रनेम': ImportColumn.username, 'उपयोगकर्ता नाम': ImportColumn.username,
  'ユーザー名': ImportColumn.username, 'ユーザーid': ImportColumn.username,
  '아이디': ImportColumn.username, '사용자 이름': ImportColumn.username,
  'ชื่อผู้ใช้': ImportColumn.username, 'tên đăng nhập': ImportColumn.username,
  'tên người dùng': ImportColumn.username, 'nama pengguna': ImportColumn.username,
  'benutzername': ImportColumn.username, 'benutzer': ImportColumn.username,
  'usuario': ImportColumn.username, 'nombre de usuario': ImportColumn.username,
  'usuário': ImportColumn.username, "nom d'utilisateur": ImportColumn.username,
  'identifiant': ImportColumn.username, 'nome utente': ImportColumn.username,
  'gebruikersnaam': ImportColumn.username, 'användarnamn': ImportColumn.username,
  'nazwa użytkownika': ImportColumn.username,
  // e-posta
  'почта': ImportColumn.email, 'эл. почта': ImportColumn.email,
  'البريد': ImportColumn.email, 'البريد الإلكتروني': ImportColumn.email,
  'ईमेल': ImportColumn.email, 'メール': ImportColumn.email,
  '이메일': ImportColumn.email, 'อีเมล': ImportColumn.email,
  'courriel': ImportColumn.email, 'correo': ImportColumn.email,
  // adres
  'сайт': ImportColumn.url, 'الموقع': ImportColumn.url, 'साइट': ImportColumn.url,
  'サイト': ImportColumn.url, '사이트': ImportColumn.url,
  'เว็บไซต์': ImportColumn.url, 'trang web': ImportColumn.url,
  'situs': ImportColumn.url, 'webseite': ImportColumn.url,
  'sitio': ImportColumn.url, 'sito': ImportColumn.url,
  // not
  'заметка': ImportColumn.notes, 'ملاحظة': ImportColumn.notes,
  'नोट': ImportColumn.notes, 'メモ': ImportColumn.notes, '메모': ImportColumn.notes,
  'บันทึก': ImportColumn.notes, 'ghi chú': ImportColumn.notes,
  'catatan': ImportColumn.notes, 'notiz': ImportColumn.notes,
  'nota': ImportColumn.notes, 'anteckning': ImportColumn.notes,
  'notatka': ImportColumn.notes, 'notitie': ImportColumn.notes,
};

bool _isEmail(String s) => _email.hasMatch(s);
bool _isUrl(String s) =>
    !_isEmail(s) &&
    (s.toLowerCase().startsWith('http://') ||
        s.toLowerCase().startsWith('https://') ||
        s.toLowerCase().startsWith('android://') ||
        _domain.hasMatch(s));

class _TextParser {
  _TextParser(this.untitled);

  final String untitled;
  final out = <ImportItem>[];
  var cur = _Acc();

  List<ImportItem> run(String text) {
    final lines = text.replaceAll('\r\n', '\n').replaceAll('\r', '\n').split('\n');
    var i = 0;
    while (i < lines.length) {
      final raw = lines[i].trim();
      if (raw.startsWith('|')) {
        i = _table(lines, i);
        continue;
      }
      i++;
      if (raw.isEmpty || _rule.hasMatch(raw)) {
        _flush();
        continue;
      }
      final h = _heading.firstMatch(raw);
      if (h != null) {
        _flush();
        final title = _clean(h.group(1)!);
        if (title.isNotEmpty) cur.title = title;
        continue;
      }
      final line = _clean(raw);
      if (line.isNotEmpty) _line(line);
    }
    _flush();
    return out;
  }

  /// Markdown tablosu: CSV gibi sütun adlarıyla okunur.
  int _table(List<String> lines, int start) {
    _flush();
    final rows = <List<String>>[];
    var i = start;
    while (i < lines.length && lines[i].trim().startsWith('|')) {
      final l = lines[i].trim();
      final cells = l.split('|');
      final row = cells
          .sublist(1, l.endsWith('|') && cells.length > 1 ? cells.length - 1 : cells.length)
          .map(_clean)
          .toList();
      final separator = row.every((c) => c.isEmpty || RegExp(r'^:?-{2,}:?$').hasMatch(c));
      if (!separator) rows.add(row);
      i++;
    }
    if (rows.length >= 2) {
      final map = autoMap(rows.first);
      if (isUsable(map)) {
        out.addAll(buildItems(rows, map, hasHeader: true, untitled: untitled));
      }
    }
    return i;
  }

  static String _clean(String s) {
    var v = s.trim().replaceFirst(_whatsapp, '');
    v = v.replaceFirst(_bullet, '');
    v = v.replaceAll('**', '').replaceAll('__', '').replaceAll('`', '');
    return v.trim();
  }

  void _line(String line) {
    final m = _scheme.hasMatch(line) ? null : _label.firstMatch(line);
    if (m != null) {
      final label = m.group(1)!.trim();
      final value = m.group(2)!.trim();
      // "ali@x.com:şifre" ya da "gmail.com: ali / şifre"
      if (_isEmail(label) || _isUrl(label)) {
        if (cur.pass != null) _flush();
        _token(label);
        for (final t in _tokens(value)) {
          _token(t);
        }
        return;
      }
      final col = _multiLabels[label.toLowerCase()] ??
          _textColumns[normHeader(label)] ??
          columnOf(label);
      if (col != null && col != ImportColumn.ignore) {
        _labeled(col, label, value);
        return;
      }
      // Tanınmayan etiket: "Netflix: ali@x.com / şifre" → başlık + değerler.
      if (_sep.hasMatch(value) || _isEmail(value) || _isUrl(value)) {
        if (cur.title != null || cur.pass != null || cur.user != null) _flush();
        cur.title = label;
        for (final t in _tokens(value)) {
          _token(t);
        }
        return;
      }
      cur.notes.add('$label: $value');
      return;
    }
    final tokens = _tokens(line);
    // Tek satırlık kayıt ("Instagram - ali - şifre") kendi başına bir kayıttır.
    if (tokens.length >= 2 && cur.pass != null) _flush();
    for (final t in tokens) {
      _token(t);
    }
  }

  /// Satırı parçalara ayırır: " - ", " / ", " | ", sekme; ya da içinde
  /// e-posta / adres olan kısa satırlarda boşluk.
  static List<String> _tokens(String line) {
    if (_sep.hasMatch(line)) {
      return line.split(_sep).map((t) => t.trim()).where((t) => t.isNotEmpty).toList();
    }
    final words = line.split(RegExp(r'\s+'));
    if (words.length >= 2 &&
        words.length <= 4 &&
        words.any((w) => _isEmail(w) || _isUrl(w))) {
      return words;
    }
    return [line];
  }

  void _labeled(ImportColumn col, String label, String value) {
    switch (col) {
      case ImportColumn.title:
        if (!cur.blank) _flush();
        cur.title = value;
      case ImportColumn.url:
        if (!_isUrl(value)) {
          // "Site: Instagram" → başlık
          if (cur.title == null) {
            cur.title = value;
          } else {
            cur.notes.add('$label: $value');
          }
          return;
        }
        if (cur.url != null) _flush();
        cur.url = value;
      case ImportColumn.username:
      case ImportColumn.email:
        if (cur.user != null && !cur.userGuessed) {
          if (cur.pass == null) {
            cur.notes.add('$label: $value');
            return;
          }
          _flush();
        }
        if (cur.user != null && cur.userGuessed) {
          if (cur.title == null) {
            cur.title = cur.user;
          } else {
            cur.notes.add(cur.user!);
          }
        }
        cur.user = value;
        cur.userGuessed = false;
      case ImportColumn.password:
        if (cur.pass != null) _flush();
        cur.pass = value;
      case ImportColumn.totp:
        cur.totp = value;
      case ImportColumn.folder:
        cur.folder = value;
      case ImportColumn.cardNumber:
        cur.cardNumber = value;
      case ImportColumn.cardExpiry:
        cur.cardExpiry = value;
      case ImportColumn.cardCvv:
        cur.cardCvv = value;
      case ImportColumn.cardPin:
        cur.cardPin = value;
      case ImportColumn.notes:
        cur.notes.add(value);
      default:
        cur.notes.add('$label: $value');
    }
  }

  void _token(String t) {
    if (t.isEmpty) return;
    if (t.toLowerCase().startsWith('otpauth://')) {
      cur.totp = t;
      return;
    }
    if (_isEmail(t)) {
      if (cur.user != null && !cur.userGuessed) {
        if (cur.pass != null) {
          _flush();
        } else {
          cur.notes.add(t);
          return;
        }
      }
      if (cur.user != null && cur.userGuessed) {
        if (cur.title == null) {
          cur.title = cur.user;
        } else {
          cur.notes.add(cur.user!);
        }
      }
      cur.user = t;
      cur.userGuessed = false;
      return;
    }
    if (_isUrl(t)) {
      if (cur.url != null) _flush();
      cur.url = t;
      return;
    }
    if (cur.blank) {
      cur.title = t;
      return;
    }
    // Boşluk içeren düz metin şifreden çok başlık ya da nottur.
    if (t.contains(' ')) {
      if (cur.user != null || cur.pass != null) {
        _flush();
        cur.title = t;
      } else {
        cur.notes.add(t);
      }
      return;
    }
    if (cur.user == null && cur.pass == null) {
      cur.user = t;
      cur.userGuessed = true;
      return;
    }
    if (cur.pass == null) {
      cur.pass = t;
      return;
    }
    _flush();
    cur.title = t;
  }

  void _flush() {
    final a = cur;
    cur = _Acc();
    // Başlığın altındaki tek etiketsiz değer büyük olasılıkla şifredir.
    if (a.pass == null && a.user != null && a.userGuessed) {
      a.pass = a.user;
      a.user = null;
    }
    if (a.pass == null && a.user == null) return;
    final item = ImportItem(title: a.title ?? '')
      ..url = a.url
      ..username = a.user
      ..password = a.pass
      ..totp = a.totp
      ..folder = a.folder
      ..cardNumber = a.cardNumber
      ..cardExpiry = a.cardExpiry
      ..cardCvv = a.cardCvv
      ..cardPin = a.cardPin;
    out.add(finishItem(item, a.notes, untitled));
  }
}
