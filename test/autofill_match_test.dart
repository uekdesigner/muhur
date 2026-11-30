import 'package:flutter_test/flutter_test.dart';
import 'package:muhurpm/features/autofill/autofill_match.dart';
import 'package:muhurpm/features/vault/vault_models.dart';

VaultEntry e(String title, [String? domain]) =>
    VaultEntry(categoryId: 1, title: title, domain: domain);

void main() {
  test('marka çıkarma', () {
    expect(brandOf('akbank.com.tr'), 'akbank');
    expect(brandOf('https://mail.google.com/login'), 'google');
    expect(brandOf('bbc.co.uk'), 'bbc');
    expect(brandOf('192.168.1.1'), '192.168.1.1');
    expect(brandOf(null), isNull);
  });

  test('site eşleştirme', () {
    expect(matchScore(e('Instagram', 'instagram.com'), domain: 'www.instagram.com'), 100);
    expect(matchScore(e('Google', 'google.com'), domain: 'accounts.google.com'), 90);
    expect(matchScore(e('Akbank', 'akbank.com'), domain: 'akbank.com.tr'), 70);
    expect(matchScore(e('Trendyol'), domain: 'm.trendyol.com'), 40);
    expect(matchScore(e('Akbank', 'akbank.com'), domain: 'instagram.com'), 0);
  });

  test('uygulama eşleştirme', () {
    expect(matchScore(e('Insta', 'instagram.com'), package: 'com.instagram.android'), 80);
    expect(matchScore(e('e-Devlet'), package: 'tr.gov.turkiye.edevlet.kapisi'), 50);
    expect(matchScore(e('Akbank Direkt'), package: 'com.akbank.android.apps.akbank_direkt'), 50);
    expect(matchScore(e('Netflix', 'netflix.com'), package: 'com.instagram.android'), 0);
  });

  test('giriş bilgisi seçimi', () {
    final bank = [
      FieldData(key: 'cardPin', label: 'PIN', value: '1234', type: 'password'),
      FieldData(key: 'customerNoTc', label: 'TC', value: '12345678901'),
      FieldData(key: 'internetBankingPassword', label: 'Şifre', value: 'gizli', type: 'password'),
    ];
    final r = loginOf(bank);
    expect(r.username, '12345678901');
    expect(r.password, 'gizli');

    final onlyPin = [FieldData(key: 'cardPin', label: 'PIN', value: '1234', type: 'password')];
    expect(loginOf(onlyPin).password, isNull);
  });

  test('paket markası', () {
    expect(brandOfPackage('com.akbank.android.apps'), 'akbank');
    expect(brandOfPackage('com.instagram.android'), 'instagram');
    expect(brandOfPackage(null), isNull);
  });
}
