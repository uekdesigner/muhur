import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:muhurpm/features/transfer/csv_reader.dart';
import 'package:muhurpm/features/transfer/import_parser.dart';

List<ImportItem> _items(String csv) {
  final rows = CsvReader.parseText(csv);
  return buildItems(rows, autoMap(rows.first), hasHeader: true, untitled: '?');
}

void main() {
  test('CSV: tırnak, kaçış, alan içinde satır sonu', () {
    final rows = CsvReader.parseText('a,b,c\r\n"x,1","say ""hi""","l1\nl2"\r\n\r\n');
    expect(rows, [
      ['a', 'b', 'c'],
      ['x,1', 'say "hi"', 'l1\nl2'],
    ]);
  });

  test('CSV: noktalı virgül ve tırnaksız alandaki tırnak', () {
    final rows = CsvReader.parseText('Site;Kullanıcı adı;Şifre\nziraat;123;ab"c');
    expect(rows[1], ['ziraat', '123', 'ab"c']);
  });

  test('Kodlama: UTF-8 BOM ve Windows-1254', () {
    final bom = Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode('şifre')]);
    expect(CsvReader.decode(bom), 'şifre');
    // "Şifre" Windows-1254: Ş=0xDE
    final w = Uint8List.fromList([0xDE, 0x69, 0x66, 0x72, 0x65]);
    expect(CsvReader.decode(w), 'Şifre');
  });

  test('Google / Chrome dışa aktarımı', () {
    const csv = 'name,url,username,password,note\n'
        'accounts.google.com,https://accounts.google.com/,a@gmail.com,pw1,\n'
        'Instagram,android://abc@com.instagram.android/,ali,pw2,\n'
        'isbank.com.tr,https://www.isbank.com.tr/giris,12345,pw3,not\n';
    expect(detectSource(CsvReader.parseText(csv).first), 'Google / Chrome');
    final it = _items(csv);
    expect(it.length, 3);
    expect(it[0].domain, 'accounts.google.com');
    expect(it[0].catKey, 'emails');
    expect(it[1].package, 'com.instagram.android');
    expect(it[1].catKey, 'social');
    expect(it[2].catKey, 'banks');
    expect(it[2].notes, 'not');
  });

  test('Bitwarden: tür, 2FA ve özel alanlar', () {
    const csv = 'folder,favorite,type,name,notes,fields,reprompt,login_uri,'
        'login_username,login_password,login_totp\n'
        'İş,1,login,GitHub,,PIN: 42,0,https://github.com,dev,pw,JBSWY3DPEHPK3PXP\n'
        ',,note,Wi-Fi,şifre: abc,,0,,,,\n';
    final it = _items(csv);
    expect(detectSource(CsvReader.parseText(csv).first), 'Bitwarden');
    expect(it[0].folder, 'İş');
    expect(it[0].favorite, isTrue);
    expect(it[0].totp, 'JBSWY3DPEHPK3PXP');
    expect(it[0].notes, 'PIN: 42');
    expect(it[0].catKey, 'websites');
    expect(it[1].title, 'Wi-Fi');
    expect(it[1].catKey, 'other');
  });

  test('Proton Pass: e-posta ve kullanıcı adı birlikte', () {
    const csv = 'type,name,url,email,username,password,note,totp,createTime,modifyTime,vault\n'
        'login,X,https://x.com,a@b.com,ali,pw,,,1,2,Kişisel\n';
    final it = _items(csv).single;
    expect(it.username, 'ali');
    expect(it.notes, 'email: a@b.com');
    expect(it.catKey, 'social');
  });

  test('Türkçe Excel listesi', () {
    final it = _items('Hesap;Web adresi;Kullanıcı adı;Şifre;Açıklama\n'
        'Garanti BBVA;;111;pw;kart\n').single;
    expect(it.title, 'Garanti BBVA');
    expect(it.username, '111');
    expect(it.catKey, 'banks');
  });

  test('Başlıksız dosya elle eşleştirme ister', () {
    final rows = CsvReader.parseText('Genel,Gmail,ali@gmail.com,pw,https://gmail.com\n');
    expect(isUsable(autoMap(rows.first)), isFalse);
    expect(looksLikeData(rows.first), isTrue);
    final map = [
      ImportColumn.ignore,
      ImportColumn.title,
      ImportColumn.username,
      ImportColumn.password,
      ImportColumn.url,
    ];
    final it = buildItems(rows, map, hasHeader: false, untitled: '?').single;
    expect(it.title, 'Gmail');
    expect(it.catKey, 'emails');
  });
}
