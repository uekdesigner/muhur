import 'dart:convert';
import 'dart:typed_data';

/// CSV / TSV dosyasını satırlara ayırır.
///
/// * Kodlama: UTF-8 (BOM'lu ya da BOM'suz), UTF-16 (BOM'lu; Excel'in
///   "Unicode metin" biçimi) ve Türkçe Excel'in Windows-1254 kodlaması.
/// * Ayırıcı: virgül, noktalı virgül (Türkçe Excel) ya da sekme; ilk satıra
///   bakılarak seçilir.
/// * Tırnaklı alanlar, alan içinde satır sonu ve "" kaçışı desteklenir.
class CsvReader {
  const CsvReader._();

  static List<List<String>> parse(Uint8List bytes) => parseText(decode(bytes));

  static String decode(Uint8List b) {
    if (b.length >= 3 && b[0] == 0xEF && b[1] == 0xBB && b[2] == 0xBF) {
      return utf8.decode(b.sublist(3), allowMalformed: true);
    }
    if (b.length >= 2 && b[0] == 0xFF && b[1] == 0xFE) {
      return _utf16(b, little: true);
    }
    if (b.length >= 2 && b[0] == 0xFE && b[1] == 0xFF) {
      return _utf16(b, little: false);
    }
    try {
      return utf8.decode(b);
    } on FormatException {
      return _windows1254(b);
    }
  }

  static String _utf16(Uint8List b, {required bool little}) {
    final units = <int>[];
    for (var i = 2; i + 1 < b.length; i += 2) {
      units.add(little ? b[i] | (b[i + 1] << 8) : (b[i] << 8) | b[i + 1]);
    }
    return String.fromCharCodes(units);
  }

  static String _windows1254(Uint8List b) {
    final sb = StringBuffer();
    for (final c in b) {
      sb.writeCharCode(c < 0x80 ? c : _cp1254[c - 0x80]);
    }
    return sb.toString();
  }

  /// İlk satırda (tırnak dışında) en çok geçen ayırıcı.
  static String _delimiter(String text) {
    var comma = 0;
    var semi = 0;
    var tab = 0;
    var quoted = false;
    for (var i = 0; i < text.length; i++) {
      final c = text[i];
      if (c == '"') {
        quoted = !quoted;
      } else if (!quoted) {
        if (c == '\n' || c == '\r') break;
        if (c == ',') comma++;
        if (c == ';') semi++;
        if (c == '\t') tab++;
      }
    }
    if (tab > comma && tab > semi) return '\t';
    if (semi > comma) return ';';
    return ',';
  }

  static List<List<String>> parseText(String text) {
    final d = _delimiter(text);
    final rows = <List<String>>[];
    var row = <String>[];
    final field = StringBuffer();
    var quoted = false;
    var fieldStarted = false;

    void endField() {
      row.add(field.toString());
      field.clear();
      fieldStarted = false;
    }

    void endRow() {
      endField();
      if (row.any((c) => c.trim().isNotEmpty)) rows.add(row);
      row = <String>[];
    }

    var i = 0;
    while (i < text.length) {
      final c = text[i];
      if (quoted) {
        if (c == '"') {
          if (i + 1 < text.length && text[i + 1] == '"') {
            field.write('"');
            i += 2;
            continue;
          }
          quoted = false;
        } else {
          field.write(c);
        }
        i++;
        continue;
      }
      if (c == '"' && !fieldStarted) {
        // Yalnızca alanın başındaki tırnak alanı açar; ortadaki tırnak
        // (ör. tırnaksız bir şifrenin içinde) olduğu gibi kalır.
        quoted = true;
        fieldStarted = true;
      } else if (c == d) {
        endField();
      } else if (c == '\r' || c == '\n') {
        endRow();
        if (c == '\r' && i + 1 < text.length && text[i + 1] == '\n') i++;
      } else {
        field.write(c);
        fieldStarted = true;
      }
      i++;
    }
    if (field.isNotEmpty || row.isNotEmpty || fieldStarted) endRow();
    return rows;
  }
}

/// Windows-1254 (Türkçe) kod sayfasının 0x80-0xFF yarısı.
const List<int> _cp1254 = [
  0x20AC, 0xFFFD, 0x201A, 0x0192, 0x201E, 0x2026, 0x2020, 0x2021,
  0x02C6, 0x2030, 0x0160, 0x2039, 0x0152, 0xFFFD, 0xFFFD, 0xFFFD,
  0xFFFD, 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014,
  0x02DC, 0x2122, 0x0161, 0x203A, 0x0153, 0xFFFD, 0xFFFD, 0x0178,
  0x00A0, 0x00A1, 0x00A2, 0x00A3, 0x00A4, 0x00A5, 0x00A6, 0x00A7,
  0x00A8, 0x00A9, 0x00AA, 0x00AB, 0x00AC, 0x00AD, 0x00AE, 0x00AF,
  0x00B0, 0x00B1, 0x00B2, 0x00B3, 0x00B4, 0x00B5, 0x00B6, 0x00B7,
  0x00B8, 0x00B9, 0x00BA, 0x00BB, 0x00BC, 0x00BD, 0x00BE, 0x00BF,
  0x00C0, 0x00C1, 0x00C2, 0x00C3, 0x00C4, 0x00C5, 0x00C6, 0x00C7,
  0x00C8, 0x00C9, 0x00CA, 0x00CB, 0x00CC, 0x00CD, 0x00CE, 0x00CF,
  0x011E, 0x00D1, 0x00D2, 0x00D3, 0x00D4, 0x00D5, 0x00D6, 0x00D7,
  0x00D8, 0x00D9, 0x00DA, 0x00DB, 0x00DC, 0x0130, 0x015E, 0x00DF,
  0x00E0, 0x00E1, 0x00E2, 0x00E3, 0x00E4, 0x00E5, 0x00E6, 0x00E7,
  0x00E8, 0x00E9, 0x00EA, 0x00EB, 0x00EC, 0x00ED, 0x00EE, 0x00EF,
  0x011F, 0x00F1, 0x00F2, 0x00F3, 0x00F4, 0x00F5, 0x00F6, 0x00F7,
  0x00F8, 0x00F9, 0x00FA, 0x00FB, 0x00FC, 0x0131, 0x015F, 0x00FF,
];
