import 'urun.dart';

/// Türkçe: Sepet Öğesi Modeli
/// Sepette bulunan ürünlerin bilgilerini tutar
class SepetOgesi {
  // Ürün bilgisi
  final Urun urun;
  
  // Sepette kaç adet olduğu
  int adet;
  
  // Constructor
  SepetOgesi({
    required this.urun,
    this.adet = 1,
  });
  
  /// Türkçe: Bu öğenin toplam fiyatını hesapla
  double get toplamFiyat => urun.fiyat * adet;
  
  /// Türkçe: Aynı ürün sepete eklenirse adetini artır
  void adetArtir({int miktar = 1}) {
    adet += miktar;
  }
  
  /// Türkçe: Aynı ürünün adetini azalt
  void adetAzalt({int miktar = 1}) {
    if (adet > 1) {
      adet -= miktar;
    }
  }
}
