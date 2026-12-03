import 'package:flutter_test/flutter_test.dart';
import 'package:muhurpm/features/transfer/csv_reader.dart';
import 'package:muhurpm/features/transfer/export_service.dart';
import 'package:muhurpm/features/transfer/import_parser.dart';
import 'package:muhurpm/features/transfer/keepass.dart';

final _entries = [
  ExportEntry(
    group: 'Web siteleri',
    title: 'GitHub',
    username: 'dev',
    password: 'p@ss, "1"',
    url: 'https://github.com',
    notes: 'satır 1\nsatır 2',
    totp: 'otpauth://totp/GitHub?secret=JBSWY3DPEHPK3PXP&issuer=GitHub',
    tags: ['iş'],
    extras: [('Kurtarma kodu', 'ABCD-1234', true)],
  ),
  ExportEntry(
    group: 'Bankalar',
    title: 'Ziraat',
    username: '12345678901',
    password: '4321',
    extras: [('IBAN', 'TR00 0000', false)],
  ),
];

void main() {
  test('2FA: Base32 anahtar otpauth adresine çevrilir', () {
    expect(
      ExportService.otpauthOf('jbsw y3dp ehpk 3pxp', 'Git Hub'),
      'otpauth://totp/Git%20Hub?secret=JBSWY3DPEHPK3PXP&issuer=Git%20Hub',
    );
    expect(ExportService.otpauthOf('geçersiz!', 'x'), isNull);
  });

  test('CSV dışa aktarma kendi içe aktarıcımızla geri okunur', () {
    final rows = CsvReader.parse(ExportService.csv(_entries));
    expect(rows.first, ['name', 'url', 'username', 'password', 'note']);
    final items = buildItems(rows, autoMap(rows.first), hasHeader: true, untitled: '?');
    expect(items.length, 2);
    expect(items[0].password, 'p@ss, "1"');
    expect(items[0].notes, contains('satır 2'));
    expect(items[0].notes, contains('Kurtarma kodu: ABCD-1234'));
    expect(items[0].notes, contains('2FA: otpauth://'));
    expect(items[1].catKey, 'banks');
  });

  test('KDBX: yazılan dosya aynı parolayla açılır, yanlış parolayla açılmaz', () async {
    final bytes = await Keepass.write(_entries, 'dosya-parolasi', name: 'MÜHÜR');
    expect(Keepass.isKdbx(bytes), isTrue);

    final wrong = await Keepass.read(bytes, 'yanlis', untitled: '?');
    expect(wrong.error, KeepassError.wrongPassword);

    final r = await Keepass.read(bytes, 'dosya-parolasi', untitled: '?');
    expect(r.error, KeepassError.none);
    expect(r.items.length, 2);
    final gh = r.items.firstWhere((i) => i.title == 'GitHub');
    expect(gh.username, 'dev');
    expect(gh.password, 'p@ss, "1"');
    expect(gh.domain, 'github.com');
    expect(gh.totp, startsWith('otpauth://'));
    expect(gh.folder, 'Web siteleri');
    expect(gh.notes, contains('Kurtarma kodu: ABCD-1234'));
    final z = r.items.firstWhere((i) => i.title == 'Ziraat');
    expect(z.catKey, 'banks');
    expect(z.notes, contains('IBAN: TR00 0000'));
  }, timeout: const Timeout(Duration(minutes: 3)));
}
