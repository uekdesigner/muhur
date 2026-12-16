import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';

import '../../core/crypto/crypto_service.dart';
import '../../core/storage/database_manager.dart';
import '../../core/storage/vault_header_store.dart';
import '../../core/utils/mono_clock.dart';
import '../recovery/recovery_service.dart';

class WrongPasswordException implements Exception {}

class LockedOutException implements Exception {
  LockedOutException(this.remaining);
  final Duration remaining;
}

class OrphanVaultException implements Exception {}

class AuthService {
  /// Sistem biyometri penceresindeki iptal düğmesi (Android sadece metin kabul eder).
  /// Dil değişince main.dart'taki onGenerateTitle günceller.
  static String bioCancelLabel = 'Cancel';
  AuthService(this._crypto, this._db);

  final CryptoService _crypto;
  final DatabaseManager _db;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  final VaultHeaderStore _header = VaultHeaderStore();
  final LocalAuthentication _localAuth = LocalAuthentication();

  static const _kSalt = 'muhur_salt';
  static const _kWrapped = 'muhur_wrapped_dek';
  static const _kBioDek = 'muhur_bio_dek';
  static const _kFails = 'muhur_fail_count';
  static const _kLockUntil = 'muhur_lock_until';
  static const _kLockMono = 'muhur_lock_mono';
  static const _kPendingSalt = 'muhur_salt_pending';
  static const _kPendingWrapped = 'muhur_wrapped_pending';
  static const _kKdfM = 'muhur_kdf_m';
  static const _kKdfT = 'muhur_kdf_t';
  static const _kBioEnabled = 'muhur_bio_enabled';
  static const _kBioNs = 'muhur_bio_ns';
  static const _kBioReset = 'muhur_bio_reset';
  static const _kWrapV = 'muhur_wrap_v';

  SecretKey? _dek;
  bool _dialogOpen = false;
  final _grace = Stopwatch();

  /// Sistem biyometrik penceresi açıkken (veya hemen sonrasında) true.
  bool get systemDialogActive =>
      _dialogOpen ||
      (_grace.isRunning && _grace.elapsed < const Duration(seconds: 2));

  /// Dosya seçici gibi sistem pencereleri açıkken kasa kilitlenmesin.
  Future<T> runExternal<T>(Future<T> Function() action) async {
    _dialogOpen = true;
    try {
      return await action();
    } finally {
      _dialogOpen = false;
      _grace
        ..reset()
        ..start();
    }
  }

  DatabaseManager get database => _db;
  bool get isUnlocked => _dek != null && _db.isOpen;
  SecretKey get dek => _dek ?? (throw StateError('Kasa kilitli.'));

  /// Eski sürümde secure storage'a yazılmış başlığı dosyaya taşır (bir kez).
  Future<void> _migrateLegacyHeader() async {
    if (await _header.containsKey(_kSalt)) return;
    try {
      final salt = await _storage.read(key: _kSalt);
      final wrapped = await _storage.read(key: _kWrapped);
      if (salt == null || wrapped == null) return;
      final pSalt = await _storage.read(key: _kPendingSalt);
      final pWrapped = await _storage.read(key: _kPendingWrapped);
      await _header.replace({
        _kSalt: salt,
        _kWrapped: wrapped,
        if (pSalt != null && pWrapped != null) ...{
          _kPendingSalt: pSalt,
          _kPendingWrapped: pWrapped,
        },
      });
      // Diskten yeniden okuyup doğrula, sonra eski kopyaları sil.
      _header.invalidate();
      if (await _header.read(_kSalt) == salt &&
          await _header.read(_kWrapped) == wrapped) {
        for (final k in [_kSalt, _kWrapped, _kPendingSalt, _kPendingWrapped]) {
          await _storage.delete(key: k);
        }
      }
    } catch (_) {
      // Secure storage okunamadı: taşınacak bir şey yok.
    }
  }

  /// Keystore sıfırlanmış/okunamaz ise secure storage'ı temizleyip null döner.
  Future<String?> _secureRead(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (_) {
      try {
        await _storage.deleteAll();
      } catch (_) {}
      return null;
    }
  }

  Future<bool> vaultExists() async {
    await _migrateLegacyHeader();
    return _header.containsKey(_kSalt);
  }

  /// İlk kurulum. Diskte eski bir veritabanı varsa [replaceExisting] olmadan silmez.
  Future<void> createVault(
    String password, {
    bool replaceExisting = false,
  }) async {
    if (await vaultExists()) throw StateError('Kasa zaten var.');
    if (!replaceExisting && await _db.hasDatabaseFile()) {
      throw OrphanVaultException();
    }
    final m = await _crypto.createVault(password);
    await _db.deleteFile();
    await _header.replace({
      _kSalt: base64Encode(m.salt),
      _kWrapped: base64Encode(m.wrappedDek),
      _kKdfM: '${m.memoryKiB}',
      _kKdfT: '${m.iterations}',
      _kWrapV: '${m.wrapVersion}',
      _kPendingSalt: null,
      _kPendingWrapped: null,
    });
    try {
      await _clearFailures();
      await _storage.delete(key: _kBioDek);
      await _storage.delete(key: _kBioEnabled);
      await RecoveryService.instance.clearAll();
    } catch (_) {
      try {
        await _storage.deleteAll();
      } catch (_) {}
    }
    await _openWith(m.dek);
  }

  /// Ana parola ile kilit açma.
  Future<void> unlockWithPassword(String password) async {
    final remaining = await lockoutRemaining();
    if (remaining > Duration.zero) throw LockedOutException(remaining);

    SecretKey key;
    try {
      key = await _unwrap(password);
    } catch (_) {
      _registerFailure().catchError((_) {});
      throw WrongPasswordException();
    }
    // Eski sürümden kalan korumasız biyometrik DEK kopyasını sil;
    // kullanıcı biyometriği bir kez yeniden etkinleştirmeli.
    try {
      await _storage.delete(key: _kBioDek);
    } catch (_) {}
    await _clearFailures();
    await _openWith(key);
  }

  /// Parolayla DEK'i açar. Eski sürümden kalan yarım parola değişimini de toparlar.
  /// Başlıkta KDF ayarı yoksa eski varsayılanlar geçerlidir; başarılı girişte
  /// DEK güncel ayarlarla otomatik yeniden sarılır.
  Future<SecretKey> _unwrap(String password) async {
    await _migrateLegacyHeader();
    final salt = await _header.read(_kSalt);
    final wrapped = await _header.read(_kWrapped);
    SecretKey? key;
    if (salt != null && wrapped != null) {
      try {
        key = await _crypto.unlock(
          password,
          base64Decode(salt),
          base64Decode(wrapped),
          wrapVersion: await _headerInt(_kWrapV, 1),
          memoryKiB: await _headerInt(_kKdfM, CryptoService.legacyMemoryKiB),
          iterations: await _headerInt(_kKdfT, CryptoService.legacyIterations),
        );
      } catch (_) {
        key = null; // Asıl çift açılmadı; geçici çift varsa onu dene.
      }
      if (key != null) {
        await _dropPending();
        try {
          await _upgradeKdfIfNeeded(key, password);
        } catch (_) {
          // Yeniden sarma opsiyonel: eski başlık hâlâ geçerli, sonra tekrar dener.
        }
        return key;
      }
    }
    final pSalt = await _header.read(_kPendingSalt);
    final pWrapped = await _header.read(_kPendingWrapped);
    if (pSalt == null || pWrapped == null) throw WrongPasswordException();
    // Geçici çift her zaman eski biçimdedir (yalnızca eski sürümden kalma).
    final pKey = await _crypto.unlock(
      password,
      base64Decode(pSalt),
      base64Decode(pWrapped),
    );
    await _header.replace({
      _kSalt: pSalt,
      _kWrapped: pWrapped,
      _kPendingSalt: null,
      _kPendingWrapped: null,
    });
    return pKey;
  }

  Future<void> _dropPending() async {
    if (!await _header.containsKey(_kPendingSalt)) return;
    await _header.replace({_kPendingSalt: null, _kPendingWrapped: null});
  }

  Future<int> _headerInt(String key, int fallback) async =>
      int.tryParse(await _header.read(key) ?? '') ?? fallback;

  /// Başlıktaki KDF ayarları/sarım sürümü güncel değilse DEK'i yeniden sarar.
  Future<void> _upgradeKdfIfNeeded(SecretKey dek, String password) async {
    final m = await _headerInt(_kKdfM, CryptoService.legacyMemoryKiB);
    final t = await _headerInt(_kKdfT, CryptoService.legacyIterations);
    final v = await _headerInt(_kWrapV, 1);
    if (m == _crypto.memoryKiB &&
        t == _crypto.iterations &&
        v == CryptoService.dekWrapVersion) {
      return;
    }
    final material = await _crypto.rewrap(dek, password);
    // Yazmadan önce yeni çiftin gerçekten açıldığını doğrula.
    await _crypto.unlock(
      password,
      material.salt,
      material.wrappedDek,
      wrapVersion: material.wrapVersion,
      memoryKiB: material.memoryKiB,
      iterations: material.iterations,
    );
    await _header.replace({
      _kSalt: base64Encode(material.salt),
      _kWrapped: base64Encode(material.wrappedDek),
      _kKdfM: '${material.memoryKiB}',
      _kKdfT: '${material.iterations}',
      _kWrapV: '${material.wrapVersion}',
    });
  }

  /// Ana parolayı değiştirir. DEK aynı kalır, yalnızca yeni parolayla yeniden sarılır.
  Future<void> changePassword(String oldPassword, String newPassword) async {
    final remaining = await lockoutRemaining();
    if (remaining > Duration.zero) throw LockedOutException(remaining);
    if (!isUnlocked) throw StateError('Kasa kilitli.');

    SecretKey key;
    try {
      key = await _unwrap(oldPassword);
    } catch (_) {
      _registerFailure().catchError((_) {});
      throw WrongPasswordException();
    }
    await _clearFailures();

    final m = await _crypto.rewrap(key, newPassword);
    // Yazmadan önce yeni çiftin gerçekten açıldığını doğrula.
    await _crypto.unlock(
      newPassword,
      m.salt,
      m.wrappedDek,
      wrapVersion: m.wrapVersion,
      memoryKiB: m.memoryKiB,
      iterations: m.iterations,
    );

    await _header.replace({
      _kSalt: base64Encode(m.salt),
      _kWrapped: base64Encode(m.wrappedDek),
      _kKdfM: '${m.memoryKiB}',
      _kKdfT: '${m.iterations}',
      _kWrapV: '${m.wrapVersion}',
      _kPendingSalt: null,
      _kPendingWrapped: null,
    });
  }

  /// Kasa açıkken ana parolayı yeniden doğrular (şifresiz dışa aktarma gibi
  /// hassas işlemlerden önce). Yanlış denemeler kilitleme sayacına işlenir.
  Future<void> verifyPassword(String password) async {
    final remaining = await lockoutRemaining();
    if (remaining > Duration.zero) throw LockedOutException(remaining);
    if (!isUnlocked) throw StateError('Kasa kilitli.');
    try {
      await _unwrap(password);
    } catch (_) {
      _registerFailure().catchError((_) {});
      throw WrongPasswordException();
    }
    await _clearFailures();
  }

  Future<void> lock() async {
    _dek = null;
    await _db.close();
  }

  Future<void> _openWith(SecretKey key) async {
    final dbKey = await _crypto.deriveDbKey(key);
    await _db.open(dbKey);
    _dek = key;
  }

  /// Otomatik doldurma oturumu: anahtar baytları (yalnızca bellekte tutulur).
  Future<List<int>> sessionKeyBytes() => dek.extractBytes();

  /// Otomatik doldurma oturumu: bellekteki anahtarla kasayı yeniden açar.
  Future<void> resumeWithKey(SecretKey key) => _openWith(key);

  // ---- Biyometrik ----

  /// Telefonda biyometri donanımı var mı? (Ayarlar satırı bunu kullanır.)
  /// Asıl kontrol etkinleştirmede yapılır: kasa yalnızca güçlü biyometriyle
  /// (Android Class 3, iOS Face ID / Touch ID) açılır; yoksa etkinleştirme
  /// başarısız olur ve kullanıcıya söylenir.
  Future<bool> biometricAvailable() async {
    try {
      if (await _localAuth.canCheckBiometrics) return true;
    } catch (_) {}
    try {
      return (await _localAuth.getAvailableBiometrics()).isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  /// Android anahtar adı `storageNamespace`'e bağlı. Yeni parmak izi eklenince
  /// eski anahtar kalıcı geçersiz olur ve eklenti silmez: numarayı artırıp
  /// taze anahtara geçiyoruz.
  Future<FlutterSecureStorage> _bioStorage([String? reason]) async {
    final n = await _secureRead(_kBioNs) ?? '0';
    return FlutterSecureStorage(
      aOptions: AndroidOptions.biometric(
        enforceBiometrics: true,
        requireBiometricsPerOperation: true,
        biometricPromptTitle: reason ?? 'MÜHÜR',
        storageNamespace: 'bs$n',
        biometricType: AndroidBiometricType.strongBiometricOnly,
        biometricPromptNegativeButton: bioCancelLabel,
      ),
      iOptions: const IOSOptions(
        accessibility: KeychainAccessibility.passcode,
        accessControlFlags: [AccessControlFlag.biometryCurrentSet],
      ),
    );
  }

  Future<void> _rotateBioKey() async {
    final n = int.tryParse(await _secureRead(_kBioNs) ?? '0') ?? 0;
    try {
      await _storage.write(key: _kBioNs, value: '${n + 1}');
    } catch (_) {}
  }

  bool _keyInvalidated(Object e) {
    final text = e is PlatformException ? '${e.message} ${e.details}' : '$e';
    return text.contains('KeyPermanentlyInvalidated');
  }

  Future<bool> biometricEnabled() async =>
      await _secureRead(_kBioEnabled) != null;

  /// Kasa açıkken çağrılır: DEK, kullanıcı doğrulamasına bağlı depoya yazılır.
  Future<bool> enableBiometrics(String reason) async {
    if (!isUnlocked) return false;
    final value = base64Encode(await dek.extractBytes());
    for (var attempt = 0; attempt < 2; attempt++) {
      try {
        final store = await _bioStorage(reason);
        await runExternal(() => store.write(key: _kBioDek, value: value));
        await _storage.write(key: _kBioEnabled, value: '1');
        return true;
      } catch (e) {
        // Anahtar geçersizse (yeni parmak izi) taze anahtarla bir kez daha dene.
        if (attempt == 0 && _keyInvalidated(e)) {
          await _rotateBioKey();
          continue;
        }
        return false; // Cihaz güvenliği yok veya kullanıcı vazgeçti.
      }
    }
    return false;
  }

  /// Her kapatmada anahtar numarası artar: sonraki açış her zaman taze anahtar kullanır.
  Future<void> disableBiometrics() async {
    try {
      await _storage.delete(key: _kBioEnabled);
    } catch (_) {}
    try {
      await (await _bioStorage()).delete(key: _kBioDek);
    } catch (_) {
      // Silinemese bile işaret kalktı: DEK'e artık hiç erişilmez.
    }
    await _rotateBioKey();
  }

  Future<bool> unlockWithBiometrics(String reason) async {
    if (!await biometricEnabled()) return false;
    final String? b64;
    try {
      final store = await _bioStorage(reason);
      b64 = await runExternal(() => store.read(key: _kBioDek));
    } catch (e) {
      // Yeni parmak izi/yüz eklendi: eski anahtar bir daha açılmaz.
      if (_keyInvalidated(e)) {
        try {
          await _storage.write(key: _kBioReset, value: '1');
        } catch (_) {}
        await disableBiometrics();
      }
      return false;
    }
    if (b64 == null) {
      await disableBiometrics(); // Anahtar yok: işareti kaldır.
      return false;
    }
    try {
      await _openWith(SecretKey(base64Decode(b64)));
      return true;
    } catch (_) {
      await disableBiometrics();
      return false;
    }
  }

  /// Parmak izi/yüz değişikliği yüzünden kapanan biyometrik girişi bir kez bildirir.
  Future<bool> takeBiometricResetFlag() async {
    if (await _secureRead(_kBioReset) == null) return false;
    try {
      await _storage.delete(key: _kBioReset);
    } catch (_) {}
    return true;
  }

  /// Eski parola gerekmeden yeni ana parola belirler. Kasa açık olmalı ve
  /// biyometrik doğrulama taze alınır (Keystore her okumada ister).
  Future<bool> resetPasswordWithBiometrics(
    String newPassword,
    String reason,
  ) async {
    if (!isUnlocked || !await biometricEnabled()) return false;
    final String? b64;
    try {
      final store = await _bioStorage(reason);
      b64 = await runExternal(() => store.read(key: _kBioDek));
    } catch (_) {
      return false;
    }
    if (b64 == null) return false;
    final stored = base64Decode(b64);
    final current = await dek.extractBytes();
    if (stored.length != current.length) return false;
    var diff = 0;
    for (var i = 0; i < stored.length; i++) {
      diff |= stored[i] ^ current[i];
    }
    if (diff != 0) return false;

    final m = await _crypto.rewrap(dek, newPassword);
    // Yazmadan önce yeni çiftin gerçekten açıldığını doğrula.
    await _crypto.unlock(
      newPassword,
      m.salt,
      m.wrappedDek,
      wrapVersion: m.wrapVersion,
      memoryKiB: m.memoryKiB,
      iterations: m.iterations,
    );
    await _header.replace({
      _kSalt: base64Encode(m.salt),
      _kWrapped: base64Encode(m.wrappedDek),
      _kKdfM: '${m.memoryKiB}',
      _kKdfT: '${m.iterations}',
      _kWrapV: '${m.wrapVersion}',
      _kPendingSalt: null,
      _kPendingWrapped: null,
    });
    await _clearFailures();
    return true;
  }

  /// Güvenilir kişiyle kurtarma: çözülen kasa anahtarıyla kasayı açar ve
  /// yeni ana parolayı belirler. Parmak izi anahtarı geçerli kalır.
  Future<void> recoverWithKey(SecretKey key, String newPassword) async {
    await _openWith(key);
    final m = await _crypto.rewrap(key, newPassword);
    // Yazmadan önce yeni çiftin gerçekten açıldığını doğrula.
    await _crypto.unlock(
      newPassword,
      m.salt,
      m.wrappedDek,
      wrapVersion: m.wrapVersion,
      memoryKiB: m.memoryKiB,
      iterations: m.iterations,
    );
    await _header.replace({
      _kSalt: base64Encode(m.salt),
      _kWrapped: base64Encode(m.wrappedDek),
      _kKdfM: '${m.memoryKiB}',
      _kKdfT: '${m.iterations}',
      _kWrapV: '${m.wrapVersion}',
      _kPendingSalt: null,
      _kPendingWrapped: null,
    });
    await _clearFailures();
  }
  // ---- Yanlış deneme sınırı ----

  Future<Duration> lockoutRemaining() async {
    final raw = await _secureRead(_kLockUntil);
    if (raw == null) return Duration.zero;
    final until = DateTime.fromMillisecondsSinceEpoch(int.parse(raw));
    var left = until.difference(DateTime.now());
    // Aynı açılışta geçen süreyi monotonik saatten al: sistem saatini ileri
    // almak beklemeyi atlatmasın.
    final mono =
        (await _secureRead(_kLockMono))?.split(':') ?? const <String>[];
    final now = await MonoClock.elapsedMs();
    final start = mono.length == 2 ? int.tryParse(mono[0]) : null;
    final secs = mono.length == 2 ? int.tryParse(mono[1]) : null;
    if (now != null && start != null && secs != null) {
      if (now < start) {
        // Cihaz yeniden başlatılmış: geçen süre bilinemez, bekleme baştan.
        await _storage.write(key: _kLockMono, value: '$now:$secs');
        return Duration(seconds: secs);
      }
      left = Duration(milliseconds: secs * 1000 - (now - start));
    }
    if (left > Duration.zero) return left;
    // Süre doldu: kayıtları kaldır (deneme sayısı kalır, ceza artmaya devam eder).
    try {
      await _storage.delete(key: _kLockUntil);
      await _storage.delete(key: _kLockMono);
    } catch (_) {}
    return Duration.zero;
  }

  Future<void> _registerFailure() async {
    final fails = (int.tryParse(await _secureRead(_kFails) ?? '0') ?? 0) + 1;
    await _storage.write(key: _kFails, value: '$fails');
    if (fails >= 5) {
      final exp = min(fails - 5, 7);
      final secs = min(
        3600,
        30 * (1 << exp),
      ); // 30 sn, 60 sn, ... en çok 1 saat
      final until = DateTime.now().add(Duration(seconds: secs));
      await _storage.write(
        key: _kLockUntil,
        value: '${until.millisecondsSinceEpoch}',
      );
      final mono = await MonoClock.elapsedMs();
      if (mono != null) {
        await _storage.write(key: _kLockMono, value: '$mono:$secs');
      }
    }
  }

  Future<void> _clearFailures() async {
    try {
      await _storage.delete(key: _kFails);
      await _storage.delete(key: _kLockUntil);
      await _storage.delete(key: _kLockMono);
    } catch (_) {}
  }
}
