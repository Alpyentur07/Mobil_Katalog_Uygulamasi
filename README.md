# Mini Katalog E-Ticaret Uygulaması

## Proje Açıklaması

"Mini Katalog E-Ticaret", Flutter kullanarak geliştirilen profesyonel bir e-ticaret mobil uygulamasıdır. Uygulamada ürün listeleme, detaylı ürün inceleme, sepete ürün ekleme ve favori özelliği gibi temel e-ticaret işlevleri bulunmaktadır.

## Kullanılan Teknolojiler

- **Flutter**: 3.11.1
- **Dart SDK**: 3.11.1
- **Geliştirme Ortamı**: Visual Studio Code + Android Studio Emulator
- **Android API Level**: 29 (Android 10)

## Özellikler

✅ **Ürün Listeleme** - GridView formatında ürün kartları
✅ **Arama Fonksiyonu** - Ürün adı ve kategoriye göre arama
✅ **Ürün Detayları** - Detaylı ürün bilgileri ve açıklaması
✅ **Adet Seçimi** - Ürün detayında adet artırma/azaltma
✅ **Favoriler** - Seçilen ürünleri favori olarak işaretleme
✅ **Sepet Sistemi** - Sepete ürün ekleme (simülasyon)
✅ **Stok Yönetimi** - Stok durumuna göre satın alma seçeneği
✅ **Responsive Tasarım** - Farklı ekran boyutlarına uyum
✅ **Material Design 3** - Modern UI tasarımı

## Proje Yapısı

```
mini_katalog_app/
├── lib/
│   ├── main.dart                    # Uygulama giriş noktası
│   ├── models/
│   │   └── urun.dart              # Ürün veri modeli
│   └── screens/
│       ├── ana_sayfa.dart         # Ana sayfa (ürün listesi)
│       └── urun_detay.dart        # Ürün detay sayfası
├── assets/
│   └── images/                     # Ürün görselleri
├── pubspec.yaml                    # Proje bağımlılıkları
└── README.md                       # Bu dosya
```

## Kurulum ve Çalıştırma Adımları

### Gerekli Araçlar

1. **Flutter SDK** - [https://flutter.dev](https://flutter.dev)
2. **Android Studio** - Android Emulator için
3. **Visual Studio Code** - Code editor

### Adım 1: Projeyi Açın

```bash
cd mini_katalog_app
```

### Adım 2: Bağımlılıkları Yükleyin

```bash
flutter pub get
```

### Adım 3: Android Emulator'ü Başlatın

```bash
flutter emulators --launch Pixel_8_Pro_API_29
```

### Adım 4: Uygulamayı Çalıştırın

```bash
flutter run
```

## Uygulamanın Özellikleri Detaylı

### Ana Sayfa (Ana Katalog)
- Ürünler 2 sütunlu GridView'de gösterilir
- Her ürün kartında: görsel, ad, fiyat, derecelendirme
- Üst kısımda arama çubuğu
- Sağ üstte sepet butonu (ürün sayısı gösterilir)
- Filtrelenmiş ürün sayısı

### Ürün Detay Sayfası
- Tam ekran ürün görseli
- Favori butonu (kalp ikonu)
- Ürün adı ve kategorisi
- Fiyat ve derecelendirme
- Stok durumu göstergesi
- Detaylı açıklama
- Adet seçim kontrolleri (-/+ butonları)
- Toplam fiyat hesaplaması
- "Sepete Ekle" butonu

### Ürün Modeli
```dart
class Urun {
  int id;              // Ürün ID
  String ad;           // Adı
  String aciklama;     // Açıklaması
  double fiyat;        // Fiyatı (TL)
  String gorselUrl;    // Görsel URL
  int stok;            // Stok miktarı
  String kategori;     // Kategorisi
  double derece;       // Derecelendirmesi (1-5)
}
```

## Mock Veriler

Uygulama şu anda test amaçlı 6 ürün içermektedir:

| Ürün | Fiyat | Stok | Kategori |
|------|-------|------|----------|
| HomePod Mini | 1.499 TL | 5 | Elektronik |
| AirPods Max | 12.999 TL | 3 | Aksesuar |
| MacBook Pro 14" | 25.999 TL | 2 | Bilgisayar |
| iPad Air | 8.999 TL | 7 | Tablet |
| Apple Watch | 4.999 TL | 6 | Aksesuar |
| AirPods Pro | 2.999 TL | 8 | Aksesuar |

## Kodu Çalıştırma

### Windows'ta
```bash
C:\flutter\bin\flutter.bat run
```

### macOS/Linux'ta
```bash
flutter run
```

## Derleme

### APK Oluşturma (Release)
```bash
flutter build apk --release
```

Oluşturulan APK: `build/app/outputs/flutter-apk/app-release.apk`

## Sorun Giderme

### "Flutter command not found" hatası
Flutter SDK'nın PATH'e eklendiğinden emin olun.

### Emülatör bulunamadı
```bash
flutter emulators
flutter emulators --create --name test_device
```

### Görsel yüklenmiyor
İnternet bağlantısını kontrol edin. Uygulama, ürün görsellerini URL'den yüklemektedir.

## Türkçe Açıklamalar

Kodda tüm değişkenler, fonksiyonlar ve yorum satırları Türkçede yazılmıştır:

- `urun` - Ürün nesnesi
- `fiyat` - Ürün fiyatı
- `sepet` - Sepet sistemi
- `aramaYazisi` - Arama kutusundaki yazı
- `secilenAdet` - Seçilen ürün adeti

## Öğrenilen Konseptler

1. **Widget Mimarisi** - Stateless ve Stateful widgets
2. **Material Design 3** - Modern tasarım prensipleeri
3. **Navigation** - Sayfalar arası geçiş
4. **State Management** - setState ile durum yönetimi
5. **ListVie/GridView** - Dinamik listeleme
6. **JSON Modelleme** - Veri yapıları
7. **Responsive Design** - Ekran uyumluluğu

## Gelecek Geliştirmeler

- 🌐 Real API entegrasyonu
- 💳 Ödeme sistemi
- 🔐 Kullanıcı girilişi
- 📱 Push notifications
- 🌙 Dark mode
- 🌍 Çokdil desteği

## Lisans

Eğitim amaçlı olarak geliştirilmiştir.

---

**Son Güncelleme**: 12 Mart 2026  
**Flutter Sürümü**: 3.11.1  
**Dart Sürümü**: 3.11.1
