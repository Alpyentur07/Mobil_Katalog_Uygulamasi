/// Türkçe: Ürün Modeli Sınıfı
/// Bu sınıf, e-ticaret uygulamasında kullanılan ürünlerin veri yapısını tanımlar
class Urun {
  // Ürünün benzersiz kimliği
  final int id;
  
  // Ürünün adı
  final String ad;
  
  // Ürünün açıklaması
  final String aciklama;
  
  // Ürünün fiyatı (TL cinsinden)
  final double fiyat;
  
  // Ürünün görsel URL'i
  final String gorselUrl;
  
  // Ürün stoğu (kaç adet kaldığı)
  final int stok;
  
  // Ürünün kategorisi
  final String kategori;
  
  // Ürünün derecelendirmesi (1-5 arası)
  final double derece;
  
  // Constructor: Ürün nesnesi oluşturu
  Urun({
    required this.id,
    required this.ad,
    required this.aciklama,
    required this.fiyat,
    required this.gorselUrl,
    required this.stok,
    required this.kategori,
    required this.derece,
  });
  
  /// Türkçe: JSON formatından Ürün nesnesi oluşturma
  /// API'den veya dosyadan veri çekelirken kullanılır
  factory Urun.jsondanOlustur(Map<String, dynamic> json) {
    return Urun(
      id: json['id'] as int? ?? 0,
      ad: json['ad'] as String? ?? 'Bilinmeyen Ürün',
      aciklama: json['aciklama'] as String? ?? '',
      fiyat: (json['fiyat'] as num?)?.toDouble() ?? 0.0,
      gorselUrl: json['gorselUrl'] as String? ?? '',
      stok: json['stok'] as int? ?? 0,
      kategori: json['kategori'] as String? ?? 'Diğer',
      derece: (json['derece'] as num?)?.toDouble() ?? 0.0,
    );
  }
  
  /// Türkçe: Ürün nesnesini JSON formatına dönüştürme
  Map<String, dynamic> jsoneAyir() {
    return {
      'id': id,
      'ad': ad,
      'aciklama': aciklama,
      'fiyat': fiyat,
      'gorselUrl': gorselUrl,
      'stok': stok,
      'kategori': kategori,
      'derece': derece,
    };
  }
  
  /// Türkçe: Stok durumunu kontrol etme
  /// Eğer stok 0'dan büyükse, ürün satın alınabilir
  bool satinAlinabilirMi() {
    return stok > 0;
  }
}
