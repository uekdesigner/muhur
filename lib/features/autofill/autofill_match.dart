import '../vault/vault_models.dart';
import '../vault/vault_repository.dart' show normalizeDomain;

/// Paket adlarında anlam taşımayan parçalar ("com.instagram.android").
const _noise = {
  'com', 'org', 'net', 'www', 'm', 'mobile', 'android', 'app', 'apps', 'tr',
  'co', 'io', 'gov', 'edu', 'client', 'prod', 'release', 'application',
  'main', 'phone', 'mobil',
};

/// Alan adlarında ülke kodundan önce gelen ikinci düzey ekler ("com.tr").
const _sld = {
  'com', 'net', 'org', 'gov', 'edu', 'co', 'ac', 'gen', 'biz', 'info',
  'bel', 'k12', 'av', 'dr', 'pol', 'tsk', 'web', 'name', 'or', 'ne', 'go',
};

/// Küçük harf, Türkçe karakterler sadeleşmiş, yalnızca harf ve rakam.
String _plain(String s) => s
    .toLowerCase()
    .replaceAll('ı', 'i')
    .replaceAll('ş', 's')
    .replaceAll('ğ', 'g')
    .replaceAll('ü', 'u')
    .replaceAll('ö', 'o')
    .replaceAll('ç', 'c')
    .replaceAll(RegExp(r'[^a-z0-9]'), '');

/// Alan adının marka kısmı: "akbank.com.tr" → "akbank",
/// "mail.google.com" → "google", "bbc.co.uk" → "bbc".
String? brandOf(String? domain) {
  final d = normalizeDomain(domain)?.split(':').first;
  if (d == null || d.isEmpty) return null;
  if (RegExp(r'^\d+(\.\d+){3}$').hasMatch(d)) return d;
  final parts = d.split('.')..removeWhere((p) => p.isEmpty);
  if (parts.length > 1) parts.removeLast();
  if (parts.length > 1 && _sld.contains(parts.last)) parts.removeLast();
  return parts.isEmpty ? null : parts.last;
}

/// Kaydın, otomatik doldurma isteyen siteye ([domain]) ya da uygulamaya
/// ([package]) uygunluk puanı. 0: eşleşmez; büyük olan daha iyi.
/// Tarayıcılarda site adı bilindiği için yalnızca [domain] verilmelidir.
int matchScore(VaultEntry e, {String? domain, String? package}) {
  final ed = normalizeDomain(e.domain);
  final eb = brandOf(e.domain);
  final title = _plain(e.title);
  var best = 0;
  void up(int s) {
    if (s > best) best = s;
  }

  final d = normalizeDomain(domain);
  if (d != null) {
    if (ed != null) {
      if (ed == d) {
        up(100);
      } else if (d.endsWith('.$ed') || ed.endsWith('.$d')) {
        up(90);
      }
    }
    final b = brandOf(d);
    if (b != null && b.length >= 3) {
      final pb = _plain(b);
      if (eb != null && _plain(eb) == pb) up(70);
      if (title.contains(pb)) up(40);
    }
  }

  if (package != null && package.isNotEmpty) {
    final tokens = [
      for (final p in package.toLowerCase().split('.'))
        if (!_noise.contains(p)) _plain(p),
    ].where((p) => p.length >= 3).toList();
    if (eb != null && tokens.contains(_plain(eb))) up(80);
    for (final tk in tokens) {
      if (title.isNotEmpty && (tk == title || (title.length >= 4 && tk.contains(title)))) {
        up(50);
      } else if (tk.length >= 4 && title.contains(tk)) {
        up(30);
      }
    }
  }
  return best;
}

/// Doldurulacak kullanıcı adı alanları (öncelik sırasıyla).
const _userKeys = [
  'username',
  'usernameEmail',
  'emailAddress',
  'usernameProfileId',
  'corporateUserId',
  'customerNoTc',
  'registeredEmail',
];

/// Doldurulacak şifre alanları (öncelik sırasıyla). Kart PIN'i hiç verilmez.
const _passKeys = ['password', 'internetBankingPassword', 'phoneBankingPassword'];

/// Kayıttan giriş bilgisi: kullanıcı adı ve şifre (yoksa null).
({String? username, String? password}) loginOf(List<FieldData> fields) {
  String? pick(List<String> keys) {
    for (final k in keys) {
      for (final f in fields) {
        if (f.key == k && f.value.trim().isNotEmpty) return f.value;
      }
    }
    return null;
  }

  var pass = pick(_passKeys);
  if (pass == null) {
    for (final f in fields) {
      if (f.type == 'password' && f.key != 'cardPin' && f.value.trim().isNotEmpty) {
        pass = f.value;
        break;
      }
    }
  }
  return (username: pick(_userKeys), password: pass);
}
