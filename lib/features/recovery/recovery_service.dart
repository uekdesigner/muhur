import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'recovery_crypto.dart';

/// Kodu bu kasaya ait değil, bozuk ya da süresi geçmiş.
class RecoveryException implements Exception {}

/// Sahibin tanımladığı güvenilir kişi (kurtarma yuvası).
class RecoverySlot {
  const RecoverySlot(this.id, this.name, this.at);
  final String id;
  final String name;
  final DateTime at;
}

/// Güvenilir kişinin sakladığı, başkasına ait kurtarma parçası.
class HeldShare {
  const HeldShare(this.slot, this.owner, this.at);
  final String slot;
  final String owner;
  final DateTime at;
}

/// Güvenilir kişi tarafı: eşleşme süresince geçici anahtar ve gösterilecek QR.
class GuardianPairing {
  GuardianPairing(this.keyPair, this.qr);
  final SimpleKeyPair keyPair;
  final String qr;
}

/// Sahip tarafı: güvenilir kişi parçayı kaydedene kadar bekleyen yuva.
class PendingSlot {
  PendingSlot(this.id, this.name, this.phone, this.wrap, this.qr, this.confirm);
  final String id;
  final String name;
  final List<int> phone;
  final List<int> wrap;
  final String qr;

  /// Güvenilir kişinin telefonunda çıkacak onay kodu (MUHUR-P3:…).
  final String confirm;
}

/// Sahip tarafı: kurtarma sırasında geçici anahtar ve gösterilecek QR.
class RecoveryRequest {
  RecoveryRequest(this.slotId, this.keyPair, this.qr);
  final String slotId;
  final SimpleKeyPair keyPair;
  final String qr;
}

/// Güvenilir kişiyle kurtarma.
///
/// Sahip: kasa anahtarını (DEK) iki parçadan türeyen bir anahtarla ayrıca
/// kilitler. Telefon parçası bu cihazda, güvenli depoda durur (ana parola
/// unutulsa da okunabilmesi için). Diğer parça güvenilir kişiye QR ile
/// verilir ve onun kasasında, onun kasa anahtarıyla şifreli saklanır.
///
/// Kurtarma: iki telefon yan yana; istek ve cevap QR'ları o işleme özel
/// şifrelenir. İnternet kullanılmaz.
class RecoveryService {
  RecoveryService._();

  static final RecoveryService instance = RecoveryService._();

  static const prefixPair = 'MUHUR-P1:';
  static const prefixShare = 'MUHUR-P2:';
  static const prefixConfirm = 'MUHUR-P3:';
  static const prefixRequest = 'MUHUR-R1:';
  static const prefixAnswer = 'MUHUR-R2:';

  static const _kSlots = 'muhur_rec_slots';
  static const _kHeld = 'muhur_rec_held';
  static const _kOwnerName = 'muhur_rec_owner';
  static const _storage = FlutterSecureStorage();

  final RecoveryCrypto _c = RecoveryCrypto();

  static String _b64(List<int> b) => RecoveryCrypto.b64(b);
  static List<int> _unb64(String s) => RecoveryCrypto.unb64(s);
  static int _now() => DateTime.now().millisecondsSinceEpoch;

  Future<List<Map<String, dynamic>>> _list(String key) async {
    try {
      final s = await _storage.read(key: key);
      if (s == null) return [];
      return (jsonDecode(s) as List).cast<Map<String, dynamic>>();
    } catch (_) {
      return [];
    }
  }

  Future<void> _save(String key, List<Map<String, dynamic>> v) =>
      _storage.write(key: key, value: jsonEncode(v));

  // ---------------- Sahip ----------------

  Future<List<RecoverySlot>> slots() async => [
    for (final m in await _list(_kSlots))
      RecoverySlot(
        m['id'] as String,
        m['name'] as String,
        DateTime.fromMillisecondsSinceEpoch(m['at'] as int),
      ),
  ];

  /// Son kullanılan ad (güvenilir kişinin ekranında görünür).
  Future<String?> ownerName() => _storage.read(key: _kOwnerName);

  /// Güvenilir kişinin eşleşme QR'ını okuyup yeni bir yuva hazırlar ve ona
  /// gösterilecek QR'ı üretir. Yuva [commit] çağrılana kadar kaydedilmez.
  Future<PendingSlot> prepareSlot({
    required String pairQr,
    required String guardianName,
    required String ownerName,
    required SecretKey dek,
  }) async {
    if (!pairQr.startsWith(prefixPair)) throw RecoveryException();
    try {
      final gPub = _unb64(pairQr.substring(prefixPair.length));
      final id = _b64(_c.random(9));
      final phone = _c.random(32);
      final guardian = _c.random(32);
      final key = await _c.slotKey(phone, guardian, id);
      final wrap = await _c.wrap(await dek.extractBytes(), key, 'muhur-slot:$id');
      final qr = await _c.seal(prefixShare, gPub, {
        'v': 1,
        'slot': id,
        'owner': ownerName,
        'share': _b64(guardian),
      });
      final confirm = '$prefixConfirm$id.${await _c.confirmTag(guardian)}';
      await _storage.write(key: _kOwnerName, value: ownerName);
      return PendingSlot(id, guardianName, phone, wrap, qr, confirm);
    } catch (_) {
      throw RecoveryException();
    }
  }

  Future<void> commit(PendingSlot s) async {
    final l = await _list(_kSlots)
      ..add({
        'id': s.id,
        'name': s.name,
        'at': _now(),
        'phone': _b64(s.phone),
        'wrap': _b64(s.wrap),
      });
    await _save(_kSlots, l);
  }

  /// Yeni kasa kurulurken: eski kasa anahtarına bağlı her şeyi siler.
  Future<void> clearAll() async {
    await _storage.delete(key: _kSlots);
    await _storage.delete(key: _kHeld);
  }

  Future<void> removeSlot(String id) async {
    final l = await _list(_kSlots)..removeWhere((m) => m['id'] == id);
    await _save(_kSlots, l);
  }

  Future<RecoveryRequest> startRecovery(String slotId) async {
    final kp = await _c.newKeyPair();
    final pub = await _c.publicOf(kp);
    return RecoveryRequest(slotId, kp, '$prefixRequest$slotId.${_b64(pub)}');
  }

  /// Güvenilir kişinin cevap QR'ından parçayı alır, telefondaki parçayla
  /// birleştirip kasa anahtarını çözer.
  Future<SecretKey> finishRecovery(RecoveryRequest r, String answerQr) async {
    try {
      final data = await _c.open(prefixAnswer, r.keyPair, answerQr);
      if (data['slot'] != r.slotId) throw RecoveryException();
      final m = (await _list(_kSlots)).firstWhere((x) => x['id'] == r.slotId);
      final key = await _c.slotKey(
        _unb64(m['phone'] as String),
        _unb64(data['share'] as String),
        r.slotId,
      );
      final dek = await _c.unwrap(_unb64(m['wrap'] as String), key, 'muhur-slot:${r.slotId}');
      return SecretKey(dek);
    } catch (_) {
      throw RecoveryException();
    }
  }

  // ---------------- Güvenilir kişi ----------------

  Future<List<HeldShare>> held() async => [
    for (final m in await _list(_kHeld))
      HeldShare(
        m['slot'] as String,
        m['owner'] as String,
        DateTime.fromMillisecondsSinceEpoch(m['at'] as int),
      ),
  ];

  Future<GuardianPairing> startPairing() async {
    final kp = await _c.newKeyPair();
    return GuardianPairing(kp, '$prefixPair${_b64(await _c.publicOf(kp))}');
  }

  /// Sahibin gösterdiği QR'daki parçayı kendi kasa anahtarımızla ([dek])
  /// şifreleyip saklar; sahibin adını döner.
  /// Parçayı kendi kasasıyla şifreleyip saklar. Dönen kayıttaki onay kodu
  /// sahibin telefonuna okutulur; ekleme orada ancak bununla tamamlanır.
  Future<({String owner, String confirm})> acceptShare(
    GuardianPairing p,
    String shareQr,
    SecretKey dek,
  ) async {
    try {
      final data = await _c.open(prefixShare, p.keyPair, shareQr);
      final slot = data['slot'] as String;
      final owner = data['owner'] as String;
      final enc = await _c.wrap(_unb64(data['share'] as String), dek, 'muhur-held:$slot');
      final l = await _list(_kHeld)
        ..removeWhere((m) => m['slot'] == slot)
        ..add({'slot': slot, 'owner': owner, 'at': _now(), 'enc': _b64(enc)});
      await _save(_kHeld, l);
      final share = _unb64(data['share'] as String);
      return (owner: owner, confirm: '$prefixConfirm$slot.${await _c.confirmTag(share)}');
    } catch (_) {
      throw RecoveryException();
    }
  }

  Future<void> removeHeld(String slot) async {
    final l = await _list(_kHeld)..removeWhere((m) => m['slot'] == slot);
    await _save(_kHeld, l);
  }

  ({String slot, List<int> pub})? _parseRequest(String qr) {
    if (!qr.startsWith(prefixRequest)) return null;
    final parts = qr.substring(prefixRequest.length).split('.');
    if (parts.length != 2) return null;
    try {
      return (slot: parts[0], pub: _unb64(parts[1]));
    } catch (_) {
      return null;
    }
  }

  /// Okunan kurtarma isteği kime ait? Parçası bizde yoksa null.
  Future<String?> ownerOfRequest(String requestQr) async {
    final r = _parseRequest(requestQr);
    if (r == null) return null;
    for (final m in await _list(_kHeld)) {
      if (m['slot'] == r.slot) return m['owner'] as String;
    }
    return null;
  }

  /// Saklanan parçayı yalnızca bu isteğe şifreleyip cevap QR'ını üretir.
  Future<String> answerRequest(String requestQr, SecretKey dek) async {
    final r = _parseRequest(requestQr);
    if (r == null) throw RecoveryException();
    try {
      final m = (await _list(_kHeld)).firstWhere((x) => x['slot'] == r.slot);
      final share = await _c.unwrap(_unb64(m['enc'] as String), dek, 'muhur-held:${r.slot}');
      return await _c.seal(prefixAnswer, r.pub, {'v': 1, 'slot': r.slot, 'share': _b64(share)});
    } catch (_) {
      throw RecoveryException();
    }
  }
}
