import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muhurpm/features/transfer/spass_reader.dart';
import 'package:muhurpm/features/transfer/text_parser.dart';

void main() {
  test('Metin: etiketli, tek satırlık, alt alta ve WhatsApp biçimleri', () {
    const text = '''
Gmail
Kullanıcı: ali@gmail.com
Şifre: abc123

Instagram - ali_123 - sifre123
facebook.com ali@gmail.com Pass1234
Netflix: veli@gmail.com / nflx99
ali@yahoo.com:yahoopass

## Banka
- **Müşteri no:** 12345
- **Şifre:** 4321

Wifi
evsifresi

[03.12.2026 09:00] Sezer: Twitter
[03.12.2026 09:00] Sezer: kullanıcı adı: sezer_k
[03.12.2026 09:01] Sezer: şifre: tw!2026
Güvenlik sorusu: kedi

Gmail
ali@gmail.com
sifre1
Instagram
ali_123
sifre2
''';
    final it = parseFreeText(text, untitled: '?');
    final got = [for (final i in it) '${i.title}|${i.username}|${i.password}'];
    expect(got, [
      'Gmail|ali@gmail.com|abc123',
      'Instagram|ali_123|sifre123',
      'facebook.com|ali@gmail.com|Pass1234',
      'Netflix|veli@gmail.com|nflx99',
      'ali@yahoo.com|ali@yahoo.com|yahoopass',
      'Banka|12345|4321',
      'Wifi|null|evsifresi',
      'Twitter|sezer_k|tw!2026',
      'Gmail|ali@gmail.com|sifre1',
      'Instagram|ali_123|sifre2',
    ]);
    expect(it[5].catKey, 'banks');
    expect(it[7].notes, 'Güvenlik sorusu: kedi');
  });

  test('Metin: başka dillerde etiketler ve Markdown tablosu', () {
    final it = parseFreeText('''
Netflix
Benutzername: ali
Passwort: geheim

| Site | Kullanıcı adı | Şifre |
|------|---------------|-------|
| github.com | dev | gh1 |
''', untitled: '?');
    expect(it.length, 2);
    expect(it[0].password, 'geheim');
    expect(it[1].domain, 'github.com');
    expect(it[1].password, 'gh1');
  });

  test('Samsung Pass: şifreli dosya çözülür ve okunur', () async {
    String b(String s) => base64.encode(utf8.encode(s));
    final plain = [
      '1',
      'true;true;false;true',
      'next_table',
      'id;origin_url;username_value;password_value;title;package_name;credential_memo;blacklisted_by_user',
      '${b('1')};${b('https://www.trendyol.com/giris')};${b('ali@x.com')};${b('pw1')};${b('Trendyol')};;${b('not')};${b('0')}',
      '${b('2')};${b('android://h@com.instagram.android/')};${b('ali_ig')};${b('pw2')};;${b('com.instagram.android')};;${b('0')}',
      '${b('3')};${b('https://asla.com')};;;;;;${b('1')}',
      'next_table',
      'id;card_number_encrypted;card_security_code;first_six_digit;last_four_digit;name_on_card;expiration_month;expiration_year',
      '${b('1')};${b('xx')};;${b('454360')};${b('1234')};${b('ALI VELI')};${b('3')};${b('2028')}',
      'next_table',
      'next_table',
      'id;note_title;note_details',
      '${b('1')};${b('Wi-Fi')};${b('ev: 1234')}',
    ].join('\n');

    // .spass ile aynı biçimde şifrele.
    const password = 'Spass2026!';
    final salt = List<int>.generate(20, (i) => i);
    final iv = List<int>.generate(16, (i) => 100 + i);
    final key = await Pbkdf2(macAlgorithm: Hmac.sha256(), iterations: 70000, bits: 256)
        .deriveKeyFromPassword(password: password, nonce: salt);
    final box = await AesCbc.with256bits(macAlgorithm: MacAlgorithm.empty)
        .encrypt(utf8.encode(plain), secretKey: key, nonce: iv);
    final file = Uint8List.fromList(
      ascii.encode(base64.encode([...salt, ...iv, ...box.cipherText])),
    );

    expect(SpassReader.looksLike(file), isTrue);
    await expectLater(
      SpassReader.decrypt(file, 'yanlış'),
      throwsA(isA<SpassException>()),
    );
    final text = await SpassReader.decrypt(file, password);
    final it = SpassReader.parse(text, untitled: '?', cardNote: (f, l) => '$f…$l');

    expect(it.length, 4);
    expect(it[0].title, 'Trendyol');
    expect(it[0].domain, 'trendyol.com');
    expect(it[0].notes, 'not');
    expect(it[1].package, 'com.instagram.android');
    expect(it[1].catKey, 'social');
    expect(it[2].catKey, 'banks');
    expect(it[2].cardExpiry, '03/28');
    expect(it[2].notes, '454360…1234');
    expect(it[3].title, 'Wi-Fi');
    expect(it[3].notes, 'ev: 1234');
  });
}
