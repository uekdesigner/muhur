import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muhurpm/features/recovery/recovery_crypto.dart';

void main() {
  final c = RecoveryCrypto();

  test('kurtarma uçtan uca: eşleşme, kurtarma isteği, cevap', () async {
    final dek = c.random(32);

    // Güvenilir kişi eşleşme anahtarını gösterir (QR1).
    final guardianKp = await c.newKeyPair();

    // Sahip: iki parça, yuva, güvenilir kişiye şifreli parça (QR2).
    const id = 'yuva1';
    final phone = c.random(32);
    final guardian = c.random(32);
    final wrap = await c.wrap(dek, await c.slotKey(phone, guardian, id), 'muhur-slot:$id');
    final qr2 = await c.seal('P2:', await c.publicOf(guardianKp), {
      'slot': id,
      'share': RecoveryCrypto.b64(guardian),
    });

    // Güvenilir kişi parçayı alır.
    final got = await c.open('P2:', guardianKp, qr2);
    expect(got['slot'], id);

    // Kurtarma: sahip geçici anahtar gösterir, güvenilir kişi cevaplar (QR4).
    final ownerKp = await c.newKeyPair();
    final qr4 = await c.seal('R2:', await c.publicOf(ownerKp), {
      'slot': id,
      'share': got['share'],
    });
    final answer = await c.open('R2:', ownerKp, qr4);
    final key = await c.slotKey(phone, RecoveryCrypto.unb64(answer['share'] as String), id);
    expect(await c.unwrap(wrap, key, 'muhur-slot:$id'), dek);
  });

  test('QR yalnızca hedef telefonda açılır', () async {
    final target = await c.newKeyPair();
    final stranger = await c.newKeyPair();
    final qr = await c.seal('P2:', await c.publicOf(target), {'x': 1});
    await expectLater(c.open('P2:', stranger, qr), throwsA(isA<SecretBoxAuthenticationError>()));
  });

  test('tek parça yetmez', () async {
    final dek = c.random(32);
    final phone = c.random(32);
    final wrap = await c.wrap(dek, await c.slotKey(phone, c.random(32), 's'), 'muhur-slot:s');
    final wrong = await c.slotKey(phone, c.random(32), 's');
    await expectLater(c.unwrap(wrap, wrong, 'muhur-slot:s'), throwsA(isA<SecretBoxAuthenticationError>()));
  });

  test('onay etiketi: aynı parça aynı etiket, farklı parça farklı etiket', () async {
    final share = c.random(32);
    expect(await c.confirmTag(share), await c.confirmTag(List.of(share)));
    expect(await c.confirmTag(share), isNot(await c.confirmTag(c.random(32))));
  });

  test('base64 gidiş-dönüş', () {
    final b = c.random(33);
    expect(RecoveryCrypto.unb64(RecoveryCrypto.b64(b)), b);
  });
}
