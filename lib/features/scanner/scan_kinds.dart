/// Kamerada okunan bir satırdan, alanın beklediği biçimdeki değeri ayıklar.
///
/// [kind]: 'card' (kart no), 'expiry' (son kullanma), 'cvv', 'phone',
/// 'swift', 'number' (müşteri no / TC), 'email', 'url'. Uygun değer yoksa
/// null döner; böylece tarayıcı çerçevedeki alakasız yazıları önermez.
String? scanExtract(String kind, String text) {
  switch (kind) {
    case 'card':
      return _card(text);
    case 'expiry':
      return _expiry(text);
    case 'cvv':
      return _cvv(text);
    case 'phone':
      return _phone(text);
    case 'swift':
      return _swift(text);
    case 'number':
      return _number(text);
    case 'email':
      return _email(text);
    case 'url':
      return _url(text);
  }
  return null;
}

/// 13–19 hane, Luhn sağlaması tutmalı; 4'lü gruplar halinde döner.
String? _card(String s) {
  for (final m in RegExp(r'\d[\d \-]{11,26}\d').allMatches(s)) {
    final d = m.group(0)!.replaceAll(RegExp(r'\D'), '');
    if (d.length < 13 || d.length > 19 || !_luhn(d)) continue;
    return [
      for (var i = 0; i < d.length; i += 4)
        d.substring(i, i + 4 > d.length ? d.length : i + 4),
    ].join(' ');
  }
  return null;
}

bool _luhn(String digits) {
  var sum = 0;
  var dbl = false;
  for (var i = digits.length - 1; i >= 0; i--) {
    var n = digits.codeUnitAt(i) - 48;
    if (dbl) {
      n *= 2;
      if (n > 9) n -= 9;
    }
    sum += n;
    dbl = !dbl;
  }
  return sum % 10 == 0;
}

/// "12/28", "12-2028", "12 / 28" → "12/28".
String? _expiry(String s) {
  final m = RegExp(
    r'(?<!\d)(0[1-9]|1[0-2])\s?[/\-.]\s?(20\d{2}|\d{2})(?!\d)',
  ).firstMatch(s);
  if (m == null) return null;
  final y = m.group(2)!;
  return '${m.group(1)}/${y.length == 4 ? y.substring(2) : y}';
}

/// Satırda yalnızca 3–4 haneli kod olmalı. İmza şeridindeki
/// "son 4 hane + CVV" ("1234 567") biçiminde son 3 hane alınır.
String? _cvv(String s) {
  final t = s.trim();
  final strip = RegExp(r'^\d{4}\s+(\d{3})$').firstMatch(t);
  if (strip != null) return strip.group(1);
  final m = RegExp(
    r'^(?:CVV2?|CVC2?|CID)?\s*:?\s*(\d{3,4})$',
    caseSensitive: false,
  ).firstMatch(t);
  return m?.group(1);
}

/// 7–15 haneli telefon: "444 0 333", "0850 222 0 600", "+90 (212) 555 12 34".
String? _phone(String s) {
  for (final m in RegExp(r'\+?\(?\d[\d\s().\-]{5,}\d').allMatches(s)) {
    final raw = m.group(0)!.trim();
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 7 || digits.length > 15) continue;
    return raw.replaceAll(RegExp(r'\s+'), ' ');
  }
  return null;
}

/// Satırın kendisi SWIFT/BIC olmalı (8 veya 11 karakter): "TCZBTR2A",
/// "SWIFT: ISBKTRISXXX". Böylece sıradan büyük harfli kelimeler alınmaz.
String? _swift(String s) {
  final t = s
      .toUpperCase()
      .replaceAll(RegExp(r'SWIFT|BIC|KODU|CODE|[:\s]'), '');
  return RegExp(r'^[A-Z]{6}[A-Z0-9]{2}(?:[A-Z0-9]{3})?$').hasMatch(t)
      ? t
      : null;
}

/// Müşteri no / TC kimlik no: 5–20 haneli sayı (boşluklar atılır).
String? _number(String s) {
  for (final m in RegExp(r'\d[\d ]{3,}\d').allMatches(s)) {
    final d = m.group(0)!.replaceAll(' ', '');
    if (d.length >= 5 && d.length <= 20) return d;
  }
  return null;
}

/// "Ali.Veli @ Firma.com" → "ali.veli@firma.com".
String? _email(String s) {
  final t = s.replaceAll(RegExp(r'\s*@\s*'), '@');
  final m = RegExp(
    r'[A-Za-z0-9._%+\-]+@[A-Za-z0-9\-]+(?:\.[A-Za-z0-9\-]+)*\.[A-Za-z]{2,}',
  ).firstMatch(t);
  return m?.group(0)!.toLowerCase();
}

/// Web adresi ya da panel IP'si: "www.site.com", "https://site.com/giris",
/// "192.168.1.1". E-posta adresinin parçaları alınmaz.
String? _url(String s) {
  final re = RegExp(
    r'(?:https?://)?[A-Za-z0-9\-]+(?:\.[A-Za-z0-9\-]+)+(?::\d+)?(?:/\S*)?',
    caseSensitive: false,
  );
  for (final m in re.allMatches(s)) {
    if (m.start > 0 && s[m.start - 1] == '@') continue;
    if (s.substring(m.end).startsWith('@')) continue;
    final v = m.group(0)!.replaceAll(RegExp(r'[.,;)]+$'), '');
    final host = v
        .replaceFirst(RegExp(r'^https?://', caseSensitive: false), '')
        .split(RegExp(r'[/:]'))
        .first;
    final ip = RegExp(r'^\d{1,3}(?:\.\d{1,3}){3}$').hasMatch(host);
    if (ip || RegExp(r'\.[A-Za-z]{2,}$').hasMatch(host)) return v;
  }
  return null;
}
