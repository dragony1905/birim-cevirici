<div align="center">

<img src="docs/banner.svg" alt="Birim Çevirici" width="100%"/>

<br/>

**Birim, döviz ve hesap makinesi tek uygulamada.**
Sayıyı yaz, sonucu kategorideki bütün birimlerde aynı anda gör. Kurlar internetten iner, internet yoksa son kurlarla çalışır.

<br/>

<a href="https://github.com/dragony1905/birim-cevirici/releases/latest/download/BirimCevirici.apk">
  <img src="docs/download.svg" alt="APK'yı indir / Download APK" width="420"/>
</a>

<br/>

<sub>Doğrudan link: <a href="https://github.com/dragony1905/birim-cevirici/releases/latest/download/BirimCevirici.apk">https://github.com/dragony1905/birim-cevirici/releases/latest/download/BirimCevirici.apk</a></sub>

<br/><br/>

![Android](https://img.shields.io/badge/Android-8.0%2B-2563EB?style=for-the-badge&logo=android&logoColor=white)
![Kotlin](https://img.shields.io/badge/Kotlin-1.9-0EA5E9?style=for-the-badge&logo=kotlin&logoColor=white)
![İzin](https://img.shields.io/badge/izin-sadece%20internet-06B6D4?style=for-the-badge)
![Reklam](https://img.shields.io/badge/reklam-yok-22C55E?style=for-the-badge)

</div>

---

## 📲 Kurulum

1. Yukarıdaki **APK'yı indir** butonuna dokun (ya da doğrudan linki aç).
2. İndirilen `BirimCevirici.apk` dosyasını aç.
3. Telefon sorarsa tarayıcıya / dosya yöneticisine **bilinmeyen uygulamaları yükleme** izni ver
   (Ayarlar → Uygulamalar → özel erişim → *Bilinmeyen uygulamaları yükle*).
4. **Yükle**'ye dokun, sonra uygulamayı aç.

---

<img src="docs/features.svg" alt="Özellikler" width="100%"/>

## ✨ Özellikler

| | |
|---|---|
| 📏 **13 kategori** | Uzunluk, ağırlık, sıcaklık, hacim, alan, hız, veri boyutu, zaman, basınç, enerji, güç, açı, yakıt tüketimi. |
| 🥛 **Mutfak ölçüleri** | Hacimde **su bardağı (200 mL)**, **çay bardağı (100 mL)**, yemek kaşığı, tatlı kaşığı, çay kaşığı. |
| 🌾 **Alan** | Metrekare, hektar ve **dönüm** dahil. |
| 💾 **Veri boyutu** | KB / MB / GB **ve** KiB / MiB / GiB, ayrıca Mbit. |
| 🐎 **Güç ve yakıt** | Beygir gücü; yakıtta **L/100 km**, **km/L** ve **mpg**. |
| ⌨️ **Hızlı giriş** | Sayıyı doğrudan yaz; ondalık için **virgül de nokta da** olur. Sonuç kategorideki **tüm birimlerde aynı anda** görünür. |
| 🔁 **Kolay kullanım** | Birimleri yer değiştir butonu, **aranabilir birim seçici**, sonucu tek dokunuşla **kopyala**. |
| 💱 **Döviz** | Bayraklarıyla **~47 para birimi**. Kurlar 12 saatten eskiyse kendiliğinden yenilenir (kapatılabilir). İnternet yoksa **son indirilen kurlar** kullanılır ve tarihleri gösterilir. |
| 🧮 **Hesap makinesi** | iOS tarzı; **%**, parantez, **√**, üs ve **geçmiş**. Sonucu çeviriciye ya da döviz ekranına gönder. |
| ⭐ **Favoriler ve son çevirmeler** | Sık kullandığın çiftleri yıldızla, son çevirmelere tek dokunuşla dön. |
| 🎨 **Tema** | Sistem, açık, koyu, **düz siyah**, **düz beyaz** + 6 vurgu rengi (Mor, Okyanus, Nane, Gün batımı, Gül, Grafit). Liquid Glass arayüz, Inter yazı tipi. |
| ⚙️ **Ayarlar** | Türkçe / English, ondalık basamak (otomatik, 0, 2, 4, 6, 8), binlik ayırıcı, titreşim, ana para birimi. |

### 💱 Kurlar nereden geliyor?

Kurlar anahtar gerektirmeyen ücretsiz kaynaklardan indirilir:

1. **open.er-api.com** (ExchangeRate-API)
2. **Frankfurter** (Avrupa Merkez Bankası / ECB) – ilki çalışmazsa
3. **fawazahmed0 currency-api** – ikisi de çalışmazsa

> ⚠️ Kurlar bilgi amaçlıdır; alım satım ya da yatırım kararı için kullanma.

## 🔒 Gizlilik

- Tek izin **İnternet**; o da **sadece döviz kurlarını indirmek** için kullanılır.
- Hesap yok, reklam yok, takip yok.
- Favoriler, son çevirmeler, geçmiş ve ayarlar **telefonunda** kalır.

## 🛠️ Derleme

Her push'ta GitHub Actions APK'yı derler ve **Releases** bölümündeki `son-surum` sürümüne `BirimCevirici.apk` olarak ekler.
Yukarıdaki indirme linki her zaman en son sürümü verir.

Her push'ta ayrıca emülatörde kısa bir **duman testi** çalışır; ekran görüntüleri `test-sonuclari` dalına konur.

Yerelde derlemek için Android SDK ve JDK 17 ile:

```
gradle assembleDebug
```

**Teknik:** Kotlin · Android Views · Material 1.12 · Inter yazı tipi · minSdk 26 (Android 8.0+).

## 📄 Lisans notu

Arayüzde kullanılan [Inter](https://rsms.me/inter/) yazı tipi SIL Open Font License 1.1 ile dağıtılır, bkz. [`docs/INTER-LICENSE.txt`](docs/INTER-LICENSE.txt).

---

## 🇬🇧 English

**Birim Çevirici** (Unit & Currency Converter) is a unit converter, currency converter and calculator in one Android app.

[**⬇️ Download the APK**](https://github.com/dragony1905/birim-cevirici/releases/latest/download/BirimCevirici.apk)
· `https://github.com/dragony1905/birim-cevirici/releases/latest/download/BirimCevirici.apk`

**Install:** open the downloaded `BirimCevirici.apk`; if your phone asks, allow your browser or file manager to
**install unknown apps**, then tap **Install**.

**Features**

- **13 categories:** length, weight, temperature, volume (including Turkish kitchen measures: su bardağı 200 mL,
  çay bardağı 100 mL, tablespoon / dessert spoon / teaspoon), area (including dönüm), speed, data size
  (KB/MB/GB and KiB/MiB/GiB, Mbit), time, pressure, energy, power (horsepower), angle and fuel consumption
  (L/100 km, km/L, mpg).
- Type the number directly; both **comma and dot** work as the decimal separator. The result shows in **every unit of
  the category at once**. Swap button, searchable unit picker, copy the result.
- **Currency:** ~47 currencies with flags. Rates come from free, keyless sources: open.er-api.com (ExchangeRate-API),
  with Frankfurter (ECB) and the fawazahmed0 currency-api as fallbacks. Without internet the last downloaded rates are
  used and their date is shown. Rates refresh automatically when older than 12 hours (can be turned off).
  Rates are for information only, not for trading.
- **Calculator:** iOS-style, with %, parentheses, √, power and history; send the result to the converter or the
  currency screen.
- **Favorites** (star a pair) and **recent conversions**.
- **Settings:** System / Light / Dark / Pure black / Pure white themes + 6 accent colors (Violet, Ocean, Mint, Sunset,
  Rose, Graphite), Turkish / English, decimal places (auto, 0, 2, 4, 6, 8), thousands separator, haptics, home currency.

**Privacy:** the only permission is INTERNET, used only to download exchange rates. No account, no ads, no tracking;
all data stays on your phone.

**Tech:** Kotlin · Android Views · Material 1.12 · Inter font · minSdk 26 (Android 8.0+). GitHub Actions builds the
APK on every push and attaches it to the `son-surum` release; an emulator smoke test also runs on every push and stores
screenshots in the `test-sonuclari` branch. The Inter font is licensed under the SIL Open Font License 1.1
([`docs/INTER-LICENSE.txt`](docs/INTER-LICENSE.txt)).
