import '../autofill/autofill_match.dart' show brandOf, brandOfPackage;
import '../vault/vault_repository.dart' show normalizeDomain;

/// Bir CSV sütununun ne olduğu.
enum ImportColumn {
  ignore,
  title,
  url,
  username,
  email,
  password,
  totp,
  notes,
  folder,
  favorite,
  type,
  cardNumber,
  cardExpiry,
  cardCvv,
  cardPin,
  customFields,
  extra,
}

/// Eşleştirme ekranında kullanıcının seçebildiği sütun türleri.
const manualColumns = [
  ImportColumn.ignore,
  ImportColumn.title,
  ImportColumn.url,
  ImportColumn.username,
  ImportColumn.password,
  ImportColumn.totp,
  ImportColumn.notes,
];

enum ImportStatus { fresh, same, changed }

/// İçe aktarılacak tek kayıt (henüz kasaya yazılmadı).
class ImportItem {
  ImportItem({required this.title});

  String title;
  String? url;
  String? domain;
  String? package;
  String? username;
  String? password;
  String? totp;
  String notes = '';
  String? folder;
  bool favorite = false;
  String? cardNumber;
  String? cardExpiry;
  String? cardCvv;
  String? cardPin;

  String catKey = 'other';
  ImportStatus status = ImportStatus.fresh;
  bool selected = true;

  /// Eşleşen mevcut kaydın id'si (status != fresh ise).
  int? existingId;

  bool get hasCard => (cardNumber ?? '').isNotEmpty;
}

/// Sütun adını karşılaştırılabilir biçime getirir: "Kullanıcı Adı" → "kullaniciadi".
String normHeader(String s) => s
    .toLowerCase()
    .replaceAll('ı', 'i')
    .replaceAll('ş', 's')
    .replaceAll('ğ', 'g')
    .replaceAll('ü', 'u')
    .replaceAll('ö', 'o')
    .replaceAll('ç', 'c')
    .replaceAll(RegExp(r'[^a-z0-9]'), '');

const Map<ImportColumn, Set<String>> _aliases = {
  ImportColumn.title: {
    'name', 'title', 'account', 'accountname', 'sitename', 'itemname',
    'entryname', 'service', 'servicename', 'baslik', 'ad', 'adi', 'isim',
    'hesap', 'hesapadi', 'kayit', 'kayitadi', 'servis',
  },
  ImportColumn.url: {
    'url', 'uri', 'website', 'websiteaddress', 'webaddress', 'weburl',
    'site', 'siteurl', 'loginuri', 'loginurl', 'hostname', 'origin', 'link',
    'webadresi', 'siteadresi', 'websitesi', 'adres',
  },
  ImportColumn.username: {
    'username', 'user', 'login', 'loginname', 'loginusername', 'userid',
    'usernameemail', 'kullanici', 'kullaniciadi', 'kullaniciid',
    'kullaniciadieposta', 'kimlik', 'musterino', 'tckimlikno', 'tc',
  },
  ImportColumn.email: {
    'email', 'emailaddress', 'mail', 'eposta', 'epostaadresi', 'mailadresi',
  },
  ImportColumn.password: {
    'password', 'pass', 'passwd', 'pwd', 'loginpassword', 'sifre', 'parola',
  },
  ImportColumn.totp: {
    'totp', 'otp', 'otpauth', 'otpsecret', 'otpurl', 'logintotp', 'twofactor',
    '2fa', 'twofa', 'mfa', 'authenticator', '2fasecret', '2faanahtari',
  },
  ImportColumn.notes: {
    'note', 'notes', 'comment', 'comments', 'extra', 'description',
    'aciklama', 'not', 'notlar',
  },
  ImportColumn.folder: {
    'folder', 'grouping', 'group', 'vault', 'collection', 'category',
    'klasor', 'kategori', 'grup', 'tags', 'etiket', 'etiketler',
  },
  ImportColumn.favorite: {'favorite', 'favourite', 'fav', 'starred', 'favori'},
  ImportColumn.type: {'type'},
  ImportColumn.cardNumber: {'cardnumber', 'kartno', 'kartnumarasi'},
  ImportColumn.cardExpiry: {
    'expirydate', 'expiry', 'expiration', 'expirationdate', 'sonkullanma',
    'sonkullanmatarihi', 'skt',
  },
  ImportColumn.cardCvv: {'cvc', 'cvv', 'securitycode', 'guvenlikkodu'},
  ImportColumn.cardPin: {'pin'},
  ImportColumn.customFields: {'fields'},
  ImportColumn.ignore: {
    'guid', 'id', 'uuid', 'timecreated', 'timelastused',
    'timepasswordchanged', 'httprealm', 'formactionorigin', 'reprompt',
    'archived', 'createtime', 'modifytime', 'lastmodified', 'created',
    'modified', 'icon', 'passwordhistory', 'lastused', 'createdat',
    'updatedat', 'modifiedat',
  },
};

/// Sütun / etiket adının türü ("Şifre" → password); tanınmazsa null.
ImportColumn? columnOf(String header) {
  final n = normHeader(header);
  if (n.isEmpty) return null;
  for (final e in _aliases.entries) {
    if (e.value.contains(n)) return e.key;
  }
  return null;
}

/// Başlık satırından otomatik sütun eşleştirmesi. Tanınmayan sütunlar
/// "extra" olur (değeri başlığıyla birlikte nota eklenir).
List<ImportColumn> autoMap(List<String> header) =>
    [for (final h in header) columnOf(h) ?? ImportColumn.extra];

/// Otomatik eşleştirme yeterli mi? (şifre ya da kullanıcı adı + adres)
bool isUsable(List<ImportColumn> map) =>
    map.contains(ImportColumn.password) ||
    ((map.contains(ImportColumn.username) || map.contains(ImportColumn.email)) &&
        (map.contains(ImportColumn.url) || map.contains(ImportColumn.title)));

/// İlk satır büyük olasılıkla veri mi (başlıksız dosya)?
bool looksLikeData(List<String> row) => row.any((c) {
  final v = c.trim().toLowerCase();
  return v.contains('://') || v.contains('@') || v.startsWith('www.');
});

/// Elle eşleştirmenin başlangıç önerisi: tanınan sütunlar, geri kalanı "Kullanma".
List<ImportColumn> suggestManual(List<String> header, int width) {
  final out = <ImportColumn>[];
  for (var i = 0; i < width; i++) {
    final c = i < header.length ? columnOf(header[i]) : null;
    out.add(c != null && manualColumns.contains(c) ? c : ImportColumn.ignore);
  }
  return out;
}

/// Başlık satırına bakarak dosyayı hangi uygulamanın ürettiğini tahmin eder.
String? detectSource(List<String> header) {
  final h = header.map(normHeader).toSet();
  bool has(List<String> keys) => keys.every(h.contains);
  if (has(['loginuri', 'loginpassword'])) return 'Bitwarden';
  if (has(['httprealm', 'formactionorigin'])) return 'Firefox';
  if (has(['vault', 'createtime', 'modifytime'])) return 'Proton Pass';
  if (has(['username2', 'otpsecret'])) return 'Dashlane';
  if (has(['grouping', 'extra', 'fav'])) return 'LastPass';
  if (has(['cardholdername', 'cardnumber', 'cvc'])) return 'NordPass';
  if (has(['otpauth', 'archived'])) return '1Password';
  if (has(['otpauth', 'title', 'url'])) return 'Apple';
  if (has(['group', 'title', 'totp', 'lastmodified'])) return 'KeePassXC';
  if (h.length <= 5 && has(['name', 'url', 'username', 'password'])) {
    return 'Google / Chrome';
  }
  return null;
}

/// Satırları içe aktarma kayıtlarına çevirir.
List<ImportItem> buildItems(
  List<List<String>> rows,
  List<ImportColumn> map, {
  required bool hasHeader,
  required String untitled,
}) {
  final header = hasHeader && rows.isNotEmpty ? rows.first : const <String>[];
  final data = hasHeader ? rows.skip(1) : rows;
  final out = <ImportItem>[];

  for (final row in data) {
    String? first(ImportColumn c) {
      for (var i = 0; i < map.length && i < row.length; i++) {
        if (map[i] == c && row[i].trim().isNotEmpty) return row[i].trim();
      }
      return null;
    }

    final notes = <String>[];
    final used = <int>{};
    int? indexOf(ImportColumn c) {
      for (var i = 0; i < map.length && i < row.length; i++) {
        if (map[i] == c && row[i].trim().isNotEmpty) return i;
      }
      return null;
    }

    String? take(ImportColumn c) {
      final i = indexOf(c);
      if (i == null) return null;
      used.add(i);
      return row[i].trim();
    }

    final type = (first(ImportColumn.type) ?? '').toLowerCase();
    final title = take(ImportColumn.title);
    final url = take(ImportColumn.url);
    var user = take(ImportColumn.username);
    final email = take(ImportColumn.email);
    if (user == null && email != null) {
      user = email;
    } else if (email != null && email != user) {
      notes.add('${_label(header, indexOf(ImportColumn.email))}$email');
    }
    final pass = take(ImportColumn.password);

    final item = ImportItem(title: title ?? '')
      ..url = url
      ..username = user
      ..password = pass
      ..totp = take(ImportColumn.totp)
      ..folder = take(ImportColumn.folder)
      ..favorite = _truthy(take(ImportColumn.favorite))
      ..cardNumber = take(ImportColumn.cardNumber)
      ..cardExpiry = take(ImportColumn.cardExpiry)
      ..cardCvv = take(ImportColumn.cardCvv)
      ..cardPin = take(ImportColumn.cardPin);

    // Not sütunları (birden fazla olabilir), Bitwarden özel alanları ve
    // tanınmayan sütunlar.
    for (var i = 0; i < map.length && i < row.length; i++) {
      final v = row[i].trim();
      if (v.isEmpty || used.contains(i)) continue;
      switch (map[i]) {
        case ImportColumn.notes:
        case ImportColumn.customFields:
          notes.add(v);
        case ImportColumn.extra:
          notes.add('${_label(header, i)}$v');
        case ImportColumn.username:
        case ImportColumn.email:
        case ImportColumn.url:
        case ImportColumn.password:
        case ImportColumn.title:
          // Aynı türden ikinci sütun (ör. Dashlane username2): kaybolmasın.
          notes.add('${_label(header, i)}$v');
        default:
          break;
      }
    }

    // Kart / not türündeki kayıtlarda şifre olmayabilir.
    final isNote = type.contains('note');
    if (!isNote &&
        (item.username ?? '').isEmpty &&
        (item.password ?? '').isEmpty &&
        (item.url ?? '').isEmpty &&
        !item.hasCard &&
        notes.isEmpty &&
        title == null) {
      continue;
    }

    out.add(finishItem(item, notes, untitled));
  }
  return out;
}

String _label(List<String> header, int? i) {
  if (i == null || i >= header.length) return '';
  final h = header[i].trim();
  return h.isEmpty ? '' : '$h: ';
}

bool _truthy(String? v) =>
    const {'1', 'true', 'yes', 'evet', 'x', '*', 'y'}.contains(
      (v ?? '').trim().toLowerCase(),
    );

String? _pretty(String? s) =>
    s == null || s.isEmpty ? null : s[0].toUpperCase() + s.substring(1);

/// "android://…@com.instagram.android/" → paket adı; web adresi → alan adı.
/// Kaydı tamamlar: adres → alan adı / paket, notlar, başlık ve kategori.
/// CSV, Samsung Pass ve metin ayrıştırıcıları ortak kullanır.
ImportItem finishItem(ImportItem item, List<String> notes, String untitled) {
  _applyUrl(item);
  item.notes = notes.where((n) => n.trim().isNotEmpty).join('\n');
  if (item.title.isEmpty) {
    item.title = item.domain ??
        _pretty(brandOfPackage(item.package)) ??
        item.username ??
        untitled;
  }
  item.catKey = guessCategory(item);
  return item;
}

void _applyUrl(ImportItem it) {
  final u = (it.url ?? '').trim();
  if (u.isEmpty) return;
  final low = u.toLowerCase();
  if (low.startsWith('android://')) {
    var rest = u.substring('android://'.length);
    final at = rest.lastIndexOf('@');
    if (at >= 0) rest = rest.substring(at + 1);
    it.package = rest.split('/').first;
    it.url = null;
    return;
  }
  final d = normalizeDomain(u)?.split(':').first;
  if (d != null && d.contains('.') && !d.contains(' ')) {
    it.domain = d;
  } else {
    // "Site: Instagram" gibi adres olmayan değer: başlık olarak kullan.
    if (it.title.isEmpty) it.title = u;
    it.url = null;
  }
}

/// Kategori tahmini: kart → Bankalar; bilinen marka listeleri; adresi
/// olan diğer her şey → Web siteleri; adressiz → Diğer.
String guessCategory(ImportItem it) {
  if (it.hasCard) return 'banks';
  final brand = brandOf(it.domain) ??
      brandOfPackage(it.package) ??
      normHeader(it.title);
  if (brand.isNotEmpty) {
    if (_banks.contains(brand) ||
        brand.endsWith('bank') ||
        brand.endsWith('banka') ||
        brand.endsWith('bankasi')) {
      return 'banks';
    }
    if (_mail.contains(brand)) return 'emails';
    if (_social.contains(brand)) return 'social';
  }
  if (it.domain != null) return 'websites';
  return 'other';
}

const _banks = {
  'ziraat', 'ziraatbank', 'ziraatkatilim', 'garanti', 'garantibbva', 'isbank',
  'isbankasi', 'akbank', 'yapikredi', 'halkbank', 'vakifbank', 'vakifkatilim',
  'qnb', 'qnbfinansbank', 'finansbank', 'enpara', 'denizbank', 'teb', 'cepteteb',
  'ing', 'ingbank', 'hsbc', 'kuveytturk', 'albaraka', 'turkiyefinans',
  'emlakkatilim', 'odeabank', 'fibabanka', 'sekerbank', 'anadolubank',
  'alternatifbank', 'icbc', 'burgan', 'aktifbank', 'papara', 'ininal',
  'tosla', 'param', 'colendi', 'nkolay', 'paypal', 'revolut', 'wise', 'n26',
  'monzo', 'payoneer', 'bunq', 'chase', 'bankofamerica', 'wellsfargo', 'citi',
  'barclays', 'santander', 'bbva', 'commerzbank', 'sparkasse',
};

const _mail = {
  'google', 'gmail', 'outlook', 'hotmail', 'live', 'yahoo', 'yandex',
  'icloud', 'proton', 'protonmail', 'gmx', 'zoho', 'aol', 'tutanota', 'tuta',
  'yaani', 'mailru', 'msn',
};

const _social = {
  'facebook', 'instagram', 'twitter', 'x', 'tiktok', 'linkedin', 'snapchat',
  'pinterest', 'reddit', 'threads', 'telegram', 'whatsapp', 'discord',
  'twitch', 'youtube', 'tumblr', 'vk', 'eksisozluk', 'bsky', 'bluesky',
  'mastodon', 'quora', 'katana', 'orca',
};
