import 'package:flutter_test/flutter_test.dart';
import 'package:muhurpm/features/scanner/scan_kinds.dart';

void main() {
  test('kart no: Luhn tutan numara 4\'lü gruplanır', () {
    expect(scanExtract('card', '4111 1111 1111 1111'), '4111 1111 1111 1111');
    expect(scanExtract('card', '5555-5555-5555-4444'), '5555 5555 5555 4444');
    expect(scanExtract('card', '4111 1111 1111 1112'), isNull); // sağlama
    expect(scanExtract('card', 'VALID THRU 12/28'), isNull);
  });

  test('son kullanma tarihi', () {
    expect(scanExtract('expiry', 'VALID THRU 12/28'), '12/28');
    expect(scanExtract('expiry', 'SKT 03-2029'), '03/29');
    expect(scanExtract('expiry', '13/28'), isNull);
    expect(scanExtract('expiry', '4111 1111'), isNull);
  });

  test('CVV', () {
    expect(scanExtract('cvv', '123'), '123');
    expect(scanExtract('cvv', 'CVV: 4567'), '4567');
    expect(scanExtract('cvv', '1234 567'), '567');
    expect(scanExtract('cvv', 'VALID 12/28'), isNull);
  });

  test('telefon', () {
    expect(scanExtract('phone', 'Müşteri Hizmetleri: 0850 222 0 600'),
        '0850 222 0 600');
    expect(scanExtract('phone', '444 0 333'), '444 0 333');
    expect(scanExtract('phone', 'Şube 12'), isNull);
  });

  test('SWIFT / BIC', () {
    expect(scanExtract('swift', 'SWIFT: TCZBTR2A'), 'TCZBTR2A');
    expect(scanExtract('swift', 'ISBKTRISXXX'), 'ISBKTRISXXX');
    expect(scanExtract('swift', 'HESAP BİLGİLERİ'), isNull);
  });

  test('müşteri no / TC', () {
    expect(scanExtract('number', 'Müşteri No: 1234 5678'), '12345678');
    expect(scanExtract('number', 'Şube 12'), isNull);
  });

  test('e-posta', () {
    expect(scanExtract('email', 'E-posta: Ali.Veli @ Firma.com.tr'),
        'ali.veli@firma.com.tr');
    expect(scanExtract('email', 'iletişim yok'), isNull);
  });

  test('web adresi', () {
    expect(scanExtract('url', 'www.muhur.app/giris'), 'www.muhur.app/giris');
    expect(scanExtract('url', 'https://Panel.Site.com:8443/admin'),
        'https://Panel.Site.com:8443/admin');
    expect(scanExtract('url', 'Modem: 192.168.1.1'), '192.168.1.1');
    expect(scanExtract('url', 'info@site.com'), isNull);
    expect(scanExtract('url', 'Tutar 12.50 TL'), isNull);
  });
}
