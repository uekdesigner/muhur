# MÜHÜR

Parolaları ve hassas kayıtları **yalnızca cihazda** saklayan, hesabı ve sunucusu olmayan bir Android parola yöneticisi (Flutter). Yayın sürümünde internet izni yoktur.

- Paket adı: `com.uekdesigner.muhur`
- Sürüm: `pubspec.yaml` içindeki `version` alanı
- Güvenlik tasarımı ve tehdit analizi: [`docs/TEHDIT_MODELI.md`](docs/TEHDIT_MODELI.md)

## Özellikler

- **Kasa:** parola, kart, IBAN, not gibi kategoriler; kayıtlar SQLCipher veritabanında ve alan düzeyinde (AES-256-GCM) şifrelenir.
- **Kilit:** ana parola (Argon2id), güçlü biyometri (parmak izi), hatalı denemede artan bekleme, otomatik kilit, ekran görüntüsü koruması, pano temizleme.
- **2FA kodları:** RFC 6238 TOTP, tamamen cihazda üretilir.
- **Parola üretici** ve güç göstergesi; kayıt başına parola geçmişi (Pro).
- **Akıllı tarama:** kamerayla metin ve QR tanıma (ML Kit, cihazda).
- **Otomatik doldurma:** Android doldurma hizmeti; giriş ve kaydetme/güncelleme, 2FA kodunu kopyalama.
- **Yedekleme:** ayrı parolayla şifreli yedek dosyası (Argon2id + AES-256-GCM), geri yüklemede mevcut kayıtlar silinmez.
- **İçe aktarma (Pro):** CSV (Google, Bitwarden, Proton…), Samsung Pass (`.spass`), KeePass (KDBX/XML), düz metin.
- **Dışa aktarma (Pro):** KeePass (parolayla şifreli KDBX 4), CSV ve Excel (şifresiz; uyarı ve ana parola doğrulamasıyla).
- **Güvenilir kişiyle kurtarma:** ana parola unutulursa iki telefonun yan yana gelmesiyle, internetsiz.
- **Pro:** Google Play Billing ile abonelik ve hediye kodları, 14 günlük kartsız deneme.
- **18 dil** (`lib/l10n`), tablet ve geniş ekran desteği.

## Geliştirme

Gereksinimler: Flutter (Dart SDK `^3.13.4`), Android SDK.

```bash
flutter pub get
flutter run
```

Pro özelliklerini Play Billing olmadan denemek için:

```bash
flutter run --dart-define=MUHUR_PRO=true
```

Testler ve analiz:

```bash
flutter test
flutter analyze
```

### Çeviriler

Metinler `lib/l10n/app_*.arb` dosyalarındadır; şablon dosya `app_en.arb`'dir (`l10n.yaml`). Dil dosyalarını `flutter gen-l10n` yeniden üretir. Yeni bir metin eklerken 18 dilin hepsine eklenmelidir.

## Yayın

1. `android/key.properties` dosyasını yükleme anahtarı bilgileriyle oluşturun (`keyAlias`, `keyPassword`, `storeFile`, `storePassword`). Bu dosya ve `*.jks` / `*.keystore` dosyaları `.gitignore`'dadır; depoya girmemelidir.
2. `pubspec.yaml` içinde `version` değerini artırın (`+` sonrası sürüm kodu her yüklemede artmalıdır).
3. `flutter build appbundle --release`
4. Yayından önce [`docs/TEHDIT_MODELI.md`](docs/TEHDIT_MODELI.md) sonundaki **"Her yayından önce kontrol"** listesini uygulayın.

## Klasör yapısı

| Yol | İçerik |
|---|---|
| `lib/core/crypto` | Anahtar türetme, şifreleme, TOTP |
| `lib/core/storage` | Veritabanı, kasa başlığı (`muhur_vault.json`), ayarlar |
| `lib/core/entitlements` | Pro / deneme / limitler, Play Billing |
| `lib/features/auth` | Kilit ekranları, ana parola, biyometri, parola kuralları |
| `lib/features/vault` | Kayıt listesi, ayrıntı, düzenleme, çöp kutusu |
| `lib/features/settings` | Ayarlar, yedekleme, Hakkında |
| `lib/features/transfer` | İçe ve dışa aktarma |
| `lib/features/recovery` | Güvenilir kişiyle kurtarma |
| `lib/features/autofill` | Otomatik doldurma ekranları (Android hizmeti: `android/app/src/main/kotlin/com/muhur/app`) |
| `docs/` | Tehdit modeli |
