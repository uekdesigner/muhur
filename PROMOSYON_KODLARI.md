# MÜHÜR – Hediye (promosyon) kodları rehberi

Google Play Console'da hediye kodu üretme, kodu verme, kullanıcıda açılması ve
**süresiz** hediye. Kod üretirken adımları hatırlamazsan buradan bak.

Son güncelleme: Aralık 2026 · Uygulama sürümü: 1.4.0

> ⚠️ Üretilen kodları (CSV dosyalarını) **asla** bu depoya koyma; depo gizli
> olsa bile. Bir kod, birine bedava Pro demektir. Kodları ve kime verdiğini
> depo dışında (ör. kendi bilgisayarında ya da gizli bir tabloda) tut.

---

## 1. Kısa özet

| Ürün kimliği (Product ID) | Kullanana verdiği | Süre ne zaman başlar |
|---|---|---|
| `muhur_gift_3m` | 3 ay Pro | Kodun kullanıldığı an |
| `muhur_gift_6m` | 6 ay Pro | Kodun kullanıldığı an |
| `muhur_gift_1y` | 12 ay Pro | Kodun kullanıldığı an |
| `muhur_gift_life` | **Süresiz** Pro | Kodun kullanıldığı an, bitmez |

- Bunların hepsi Play'de **tek seferlik ürün** (one-time product). Abonelik değil.
- Kod tipi her zaman **tek kullanımlık kod** (one-time use code). Her kod bir kez kullanılır.
- Abonelikler (`muhur_pro_yearly`, `muhur_pro_monthly`) için kod **üretme**. Nedeni 8. bölümde.
- Tek seferlik ürünler için kota: **çeyrek başına toplam 500 kod**. Dört hediye ürünü bu 500'ü paylaşır.

---

## 2. Uygulamanın içinde nasıl çalışıyor

Kod: `lib/core/entitlements/billing_service.dart` → `gifts` tablosu ve `refresh()`.

1. Kullanıcı kodu Play Store'da kullanır. Play, hesabına 0 TL'lik bir "satın alma" ekler.
2. MÜHÜR açılırken ve uygulamaya her dönüldüğünde (en sık dakikada bir) Play'deki
   satın almaları okur. Play'in imzasını telefonda doğrular.
3. Hediye ürünü bulunca:
   - **3 ay / 6 ay / 1 yıl:** Satın alma anına (kodun kullanıldığı ana) 3, 6 ya da 12 **takvim ayı** eklenir.
     Örnek: 17 Aralık 14:30'da kullanılan 3 aylık kod → 17 Mart 14:30'a kadar Pro.
   - **Süresiz:** Pro hiç kapanmaz.
4. Pro ekranında görünen durum:
   - "Hediye Pro: X gün kaldı" (süreli hediye)
   - "Hediye Pro: süresiz" (süresiz hediye)
5. Süreli hediye **bitince**, uygulama o satın almayı Play'de "tüketir". Böylece aynı
   hediye aynı hesaba **sonra yeniden** verilebilir.
6. Süresiz hediye hiçbir zaman tüketilmez. Google hesabında kalıcı olarak durur.

Bilinmesi gerekenler:

- **Hediyeler toplanmaz.** Bir hesapta birden fazla hediye varsa en geç biten geçerlidir.
  3 aylık kodun üstüne 6 aylık kod kullanılırsa 9 ay değil, 6 ay olur
  (6 aylık kodun kullanıldığı günden itibaren).
- **Aynı ürün süresi bitmeden ikinci kez kullanılamaz.** Hesapta etkin bir
  `muhur_gift_3m` varken ikinci bir 3 aylık kodu Play "zaten sahipsiniz" diye kabul etmez.
  Gerekirse farklı bir ürünün kodunu ver (ör. 6 ay ya da 1 yıl).
- **Pro Google hesabına bağlıdır, telefona değil.** Uygulama silinip yeniden kurulsa
  ya da telefon değişse de aynı Google hesabıyla Pro geri gelir. Gerekirse Pro
  ekranında **"Satın alımı geri yükle"**ye basılır.
- Play Store'u olmayan telefonlarda kod kullanılamaz (ör. Google hizmetleri olmayan
  yeni Huawei'ler).

---

## 3. Ön koşul: ürünler Play'de hazır mı? (bir kez kontrol)

Play Console → MÜHÜR → **Monetize with Play** (Türkçe arayüzde "Play ile para kazanma")
→ **Products → One-time products** (Ürünler → Tek seferlik ürünler)

Her hediye ürünü için kontrol et:

- [ ] Ürün kimliği yukarıdaki tabloyla **birebir** aynı (`muhur_gift_3m` …).
- [ ] Ürün durumu **Active** (etkin). Etkin olmayan ürün için kod üretilmez.
- [ ] Ürünün etkin bir **satın alma seçeneği** (buy purchase option) ve fiyatı var.
      Fiyat herhangi bir tutar olabilir. Kod ürünü kullanıcıya bedava verir; fiyat yalnızca Play'de görünür.
- [ ] Ürünü **silme ve devre dışı bırakma**. Bırakırsan elinde kodu olan kişiler kullanamaz.
      Süresiz hediye alanların durumunu da bozabilir.

---

## 4. Kod üretme – adım adım

1. Play Console'a gir ve **MÜHÜR** uygulamasını seç.
2. Sol menü: **Monetize with Play → Promo codes**
   (Türkçe arayüzde "Play ile para kazanma → Promosyon kodları").
3. **Create promo code** (Promosyon kodu oluştur) düğmesine bas.
4. İlk seferde **Promosyon Kodları Hizmet Şartları**'nı onayla.
5. Formu doldur:

   | Alan | Ne yazılır |
   |---|---|
   | **Promotion name** (Promosyon adı) | Sadece sende görünür. Önerilen biçim: `2026-12 Hediye 3 ay – Aile`, `2027-01 Süresiz – Test ekibi` |
   | **Start date** (Başlangıç) | Kodların kullanılmaya başlayacağı an. **Saat GMT'dir** (aşağıya bak). |
   | **End date** (Bitiş) | Kodların **son kullanma** anı. En fazla 1 yıl sonrası. |
   | **Promotion type** (Promosyon türü) | **One-time product** (Tek seferlik ürün / uygulama içi ürün) |
   | **Product** (Ürün) | `muhur_gift_3m`, `muhur_gift_6m`, `muhur_gift_1y` ya da `muhur_gift_life` |
   | **Code type** (Kod türü) | **One-time use** (Tek kullanımlık). Tek seferlik ürünlerde özel kod seçeneği yok. |
   | **Number of codes** (Kod sayısı) | Kaç kişiye vereceksen o kadar. Gereğinden fazla üretme, kota boşa gider. |
   | **Status** (Durum) | **On** (Açık) |

6. **Create** (Oluştur) düğmesine bas.
7. Birkaç saniye bekle, sonra **Download** (İndir) düğmesine bas. Kodlar **.CSV** dosyası olarak iner.
8. CSV'yi depo dışında güvenli bir yere kaydet. Kime hangi kodu verdiğini not et (bkz. 9. bölüm).

### Saat dilimi: GMT, Türkiye GMT+3

Play Console tarih ve saatleri GMT (UTC) olarak ister. Türkiye saatinden **3 saat çıkar**.

| İstediğin Türkiye saati | Console'a yazacağın (GMT) |
|---|---|
| 18 Aralık 09:00 | 18 Aralık 06:00 |
| 18 Aralık 02:00 | 17 Aralık 23:00 |
| Hemen başlasın | Şu anki GMT saatinden birkaç dakika sonrası (ya da bugünün tarihi) |

Başlangıç saati gelmeden kod "geçersiz" görünür. İlk denemede sorun varsa önce buna bak.

### Bitiş tarihi ≠ Pro süresi

- **Bitiş tarihi:** Kodun en geç ne zamana kadar **kullanılabileceği**.
- **Pro süresi:** Kodun **ürününe** bağlıdır (3 ay, 6 ay, 1 yıl, süresiz) ve kod kullanıldığı an başlar.

Örnek: 31 Aralık'ta biten bir promosyondan alınan 1 yıllık kod 30 Aralık'ta kullanılırsa
Pro, ertesi yılın 30 Aralık'ına kadar sürer.

Öneri: Bitiş tarihini kısa tut (ör. 30 gün). Kullanılmayan kodlar böylece kendiliğinden geçersiz olur.

---

## 5. Kotalar ve sınırlar

- Tek seferlik ürünler: Uygulamada **çeyrek başına toplam 500 kod**. Dört hediye
  ürünü bu sayıyı paylaşır (ör. 300 tane 3 aylık + 200 tane süresiz).
- Çeyrekler: 1 Ocak, 1 Nisan, 1 Temmuz, 1 Ekim'de başlar.
- Kullanılmayan kota bir sonraki çeyreğe **devretmez**.
- Çeyreğin ilk günü kod oluşturulamazsa 24 saat bekleyip tekrar dene.
- Oluşturduktan sonra promosyonun kod sayısını ya da türünü **değiştiremezsin**. Gerekirse yeni promosyon aç.
- Bir promosyon en fazla 1 yıl sürer.

---

## 6. Kodu kullanıcıya verme

İki yol var:

1. **Kodun kendisi:** ör. `ABCD1234EFGH5678`
2. **Doğrudan bağlantı:** Kod kutusu dolu gelir:
   `https://play.google.com/redeem?code=ABCD1234EFGH5678`

Kullanıcı kodu üç yerden kullanabilir:

- **MÜHÜR içinden:** Pro ekranı → **"Hediye kodu kullan"** → adımlar gösterilir →
  **"Play Store'u aç"**.
- **Play Store'dan:** Sağ üstte profil resmi → **Ödemeler ve abonelikler → Kod kullan**.
- **Bağlantıdan:** Yukarıdaki redeem bağlantısına dokunur.

Kod kullanıldıktan sonra MÜHÜR'e dönmek yeterli; Pro birkaç saniye içinde açılır.
Açılmazsa Pro ekranında **"Satın alımı geri yükle"**ye basılır.

### Gönderilecek hazır mesaj (Türkçe)

```
Merhaba! MÜHÜR için sana {SÜRE} Pro hediye ediyorum.

Kodun: {KOD}
Tek dokunuşla kullan: https://play.google.com/redeem?code={KOD}

Ya da MÜHÜR → Pro → "Hediye kodu kullan" → "Play Store'u aç" → Kod kullan.
Kodu MÜHÜR'ü kullandığın Google hesabıyla kullan.
Kod {SON TARİH} tarihine kadar geçerli ve tek kullanımlık.
```

### Ready-to-send message (English)

```
Hi! Here is {DURATION} of MÜHÜR Pro as a gift.

Your code: {CODE}
Redeem with one tap: https://play.google.com/redeem?code={CODE}

Or open MÜHÜR → Pro → "Redeem a gift code" → "Open Google Play" → Redeem code.
Use the same Google account you use for MÜHÜR.
The code is single-use and valid until {END DATE}.
```

---

## 7. Süresiz kullanım (`muhur_gift_life`)

Süresiz hediye, Pro'yu o Google hesabına **kalıcı** olarak açar.

### Üretme

4. bölümdeki adımların aynısı. Yalnızca **Product** alanında `muhur_gift_life`'ı seç.
Promosyon adında süresiz olduğu açıkça yazsın, ör. `2027-01 SÜRESİZ – Aile`.

### Kullanıcıda ne olur

- Kod kullanıldığı an Pro açılır. Pro ekranında **"Hediye Pro: süresiz"** yazar.
- Uygulama silinip yeniden kurulsa, telefon değişse ya da yıllar geçse de aynı
  Google hesabıyla Pro geri gelir. Gerekirse **"Satın alımı geri yükle"**ye basılır.
- Uygulama bu satın almayı hiçbir zaman tüketmez. Yani süresiz hediye **bitmez ve
  sıfırlanmaz**.
- Süresiz hediyesi olan birine başka bir hediye kodu vermenin anlamı yok. Zaten süresiz Pro.

### Dikkat: geri almak pratikte mümkün değil

- Süresiz kodu yanlış kişiye verirsen geri alman çok zor.
- Play Console → **Order management** (Sipariş yönetimi) bölümünde o siparişi bulup
  "geri ödeme / hakkı kaldır" (refund / revoke) seçeneği varsa kullanılabilir.
  Ancak kodla alınan 0 TL'lik siparişlerde bu seçenek çıkmayabilir. Bunu **geri alınamaz** say.
- Play hakkı kaldırırsa uygulama bunu bir sonraki açılışta görür ve Pro kapanır.
- Bu yüzden süresiz kodu yalnızca güvendiğin kişilere ver (aile, yakın arkadaş,
  uzun süre yardım eden testçiler). Mümkünse kişi başına **tam bir kod** üret.
  Bitiş tarihini kısa tut (ör. 7–30 gün) ki kullanılmayan kod ortada kalmasın.
- Süresiz kodlar da **aynı 500'lük çeyrek kotasından** düşer.

### Kendine süresiz Pro

Kendi hesabın için kod harcamak yerine şu iki yoldan birini kullanabilirsin:

- **Test için:** Play Console → **Setup / Ayarlar → License testing** (Lisans testi)
  listesine kendi Gmail adresini ekle. Bu hesapla yapılan satın almalar test
  ödemesiyle, gerçek para ödenmeden olur.
- **Kalıcı olarak:** Kendine bir tane `muhur_gift_life` kodu üretip kullan.

---

## 8. Neden abonelik kodu değil?

Play'de aboneliklere de kod üretilebilir, ama bu kod **ücretsiz abonelik değil,
ücretsiz deneme** verir:

- Deneme 3–90 gün arasıdır.
- Kullanıcıdan **ödeme yöntemi** istenir.
- Deneme bitince abonelik **otomatik olarak ücretli devam eder**.

Hediye için bu uygun değil. Bu yüzden MÜHÜR'de hediyeler ayrı tek seferlik ürünlerle
(`muhur_gift_*`) yapılıyor. Kullanıcıdan kart istenmez ve süre bitince kendiliğinden
kapanır.

---

## 9. Kayıt tutma (depo DIŞINDA tut)

Promosyonun bitiş tarihinden sonra kodlar Console'da artık görüntülenemez. Kendi
listeni tut. Örnek tablo:

| Tarih | Promosyon adı | Ürün | Kod | Kime | Kanal | Kullanıldı mı |
|---|---|---|---|---|---|---|
| 2026-12-17 | 2026-12 Hediye 3 ay – Aile | muhur_gift_3m | ABCD… | Ahmet | WhatsApp | Evet |

---

## 10. Sorun giderme

| Belirti | Olası neden | Çözüm |
|---|---|---|
| Play "kod geçersiz" diyor | Başlangıç saati henüz gelmedi (GMT!), bitiş geçti, kod kullanılmış ya da promosyon duraklatılmış | Saatleri GMT'ye göre kontrol et. Gerekirse yeni promosyon aç. |
| Play "zaten sahipsiniz" diyor | Hesapta aynı hediye ürünü hâlâ etkin | Farklı ürünün kodunu ver ya da mevcut hediyenin bitmesini bekle |
| Kod kullanıldı ama Pro açılmadı | Play Store farklı Google hesabında, ya da uygulama henüz yenilemedi | MÜHÜR'e dön, 1 dakika bekle, Pro → **Satın alımı geri yükle**. Play Store'daki hesabın, MÜHÜR'ü kuran hesap olduğunu kontrol et. |
| "Bu Google hesabında etkin bir Pro bulunamadı" | Yanlış hesap ya da Play'e o an ulaşılamadı | Play Store'da doğru hesabı seç, internet bağlantısını kontrol et, tekrar dene |
| Console'da kod oluşturulamıyor | Çeyreğin ilk günü ya da 500 kota dolmuş | 24 saat bekle ya da bir sonraki çeyreği bekle |
| Ürün listede görünmüyor | Ürün etkin değil ya da etkin satın alma seçeneği yok | 3. bölümdeki kontrol listesini uygula |
| Telefonda Play Store yok | Google hizmetleri olmayan cihaz | Bu cihazda kod kullanılamaz |

---

## 11. Hızlı kontrol listesi (her kod üretiminde)

- [ ] Doğru ürünü seçtim (`muhur_gift_3m / 6m / 1y / life`).
- [ ] Kod türü: **tek kullanımlık**.
- [ ] Başlangıç ve bitiş saatlerini **GMT'ye çevirdim** (Türkiye saati − 3).
- [ ] Bitiş tarihi kısa ve makul.
- [ ] Gereğinden fazla kod üretmedim (çeyrek kotası 500).
- [ ] CSV'yi indirdim ve **depo dışında** sakladım.
- [ ] Kime hangi kodu verdiğimi listeme yazdım.
- [ ] Süresiz kod veriyorsam, kişiye güveniyorum ve bunun geri alınamayacağını biliyorum.

---

## Kaynaklar

- Google Play Console Yardım – Promosyon oluşturma:
  https://support.google.com/googleplay/android-developer/answer/6321495
- Android Developers – Promo codes:
  https://developer.android.com/google/play/billing/promo
