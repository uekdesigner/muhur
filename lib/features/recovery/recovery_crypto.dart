import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

/// Güvenilir kişiyle kurtarmanın şifreleme çekirdeği (depolama yok, test
/// edilebilir).
///
/// * Kurtarma anahtarı iki rastgele parçadan türetilir: biri sahibin
///   telefonunda, biri güvenilir kişinin kasasında durur. Tek parça işe
///   yaramaz.
/// * Telefonlar arasında taşınan her QR, o işleme özel geçici bir X25519
///   anahtarıyla şifrelenir; ekranın fotoğrafı başka bir işe yaramaz.
class RecoveryCrypto {
  final _x = X25519();
  final _aes = AesGcm.with256bits();
  final _hkdf = Hkdf(hmac: Hmac.sha256(), outputLength: 32);
  final Random _rnd = Random.secure();

  List<int> random(int n) => [for (var i = 0; i < n; i++) _rnd.nextInt(256)];

  static String b64(List<int> b) => base64Url.encode(b).replaceAll('=', '');
  static List<int> unb64(String s) => base64Url.decode(base64Url.normalize(s));

  Future<SimpleKeyPair> newKeyPair() => _x.newKeyPair();

  Future<List<int>> publicOf(SimpleKeyPair kp) async =>
      (await kp.extractPublicKey()).bytes;

  /// İki parçadan kurtarma anahtarı.
  Future<SecretKey> slotKey(List<int> phone, List<int> guardian, String slotId) =>
      _hkdf.deriveKey(
        secretKey: SecretKey([...phone, ...guardian]),
        nonce: utf8.encode(slotId),
        info: utf8.encode('muhur-recovery-v1'),
      );

  /// AES-256-GCM; çıktı: nonce + şifreli metin + doğrulama etiketi.
  Future<List<int>> wrap(List<int> data, SecretKey key, String aad) async =>
      (await _aes.encrypt(
        data,
        secretKey: key,
        nonce: _aes.newNonce(),
        aad: utf8.encode(aad),
      )).concatenation();

  Future<List<int>> unwrap(List<int> box, SecretKey key, String aad) =>
      _aes.decrypt(
        SecretBox.fromConcatenation(
          box,
          nonceLength: _aes.nonceLength,
          macLength: _aes.macAlgorithm.macLength,
        ),
        secretKey: key,
        aad: utf8.encode(aad),
      );

  /// Güvenilir kişinin parçayı gerçekten aldığını gösteren kısa etiket.
  /// Sahip, karşı telefondaki onay kodunda bu etiketi görmeden eklemeyi
  /// tamamlamaz.
  Future<String> confirmTag(List<int> share) async {
    final h = await Sha256().hash([...utf8.encode('muhur-confirm-v1'), ...share]);
    return b64(h.bytes.sublist(0, 9));
  }

  Future<SecretKey> _qrKey(SimpleKeyPair mine, List<int> remotePub, String prefix) async {
    final shared = await _x.sharedSecretKey(
      keyPair: mine,
      remotePublicKey: SimplePublicKey(remotePub, type: KeyPairType.x25519),
    );
    return _hkdf.deriveKey(secretKey: shared, info: utf8.encode('muhur-qr-v1:$prefix'));
  }

  /// [remotePub] sahibine özel şifreli QR metni:
  /// `prefix + geçiciAçıkAnahtar + "." + şifreliKutu`.
  Future<String> seal(String prefix, List<int> remotePub, Map<String, Object?> data) async {
    final eph = await _x.newKeyPair();
    final key = await _qrKey(eph, remotePub, prefix);
    final box = await wrap(utf8.encode(jsonEncode(data)), key, prefix);
    return '$prefix${b64(await publicOf(eph))}.${b64(box)}';
  }

  /// [seal] ile üretilen metni kendi anahtarımızla ([mine]) açar.
  Future<Map<String, dynamic>> open(String prefix, SimpleKeyPair mine, String text) async {
    if (!text.startsWith(prefix)) throw const FormatException('prefix');
    final parts = text.substring(prefix.length).split('.');
    if (parts.length != 2) throw const FormatException('parts');
    final key = await _qrKey(mine, unb64(parts[0]), prefix);
    final plain = await unwrap(unb64(parts[1]), key, prefix);
    return jsonDecode(utf8.decode(plain)) as Map<String, dynamic>;
  }
}
