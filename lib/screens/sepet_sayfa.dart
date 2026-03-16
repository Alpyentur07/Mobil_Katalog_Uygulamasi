import 'package:flutter/material.dart';
import '../models/sepet_ogesi.dart';

/// Türkçe: Sepet Sayfası Widget'ı
/// Sepette bulunan tüm ürünleri gösterir ve ödeme simülasyonu yapılır
class SepetSayfa extends StatefulWidget {
  // Sepetteki ürünler
  final List<SepetOgesi> sepetOgeleri;
  
  // Sepet güncellendiğinde callback
  final VoidCallback onSepetGuncelle;

  const SepetSayfa({
    Key? key,
    required this.sepetOgeleri,
    required this.onSepetGuncelle,
  }) : super(key: key);

  @override
  State<SepetSayfa> createState() => _SepetSayfaState();
}

class _SepetSayfaState extends State<SepetSayfa> {
  /// Türkçe: Sepetten ürün kaldır
  void urunuKaldir(int index) {
    setState(() {
      widget.sepetOgeleri.removeAt(index);
    });
    widget.onSepetGuncelle();
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ürün sepetten kaldırıldı'),
        duration: Duration(seconds: 1),
      ),
    );
  }
  
  /// Türkçe: Toplam fiyatı hesapla
  double get toplamFiyat {
    return widget.sepetOgeleri.fold(
      0.0,
      (toplam, oge) => toplam + oge.toplamFiyat,
    );
  }
  
  /// Türkçe: KDV hesapla (%18)
  double get kdvTutari => toplamFiyat * 0.18;
  
  /// Türkçe: Son toplam (KDV dahil)
  double get sonToplam => toplamFiyat + kdvTutari;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Türkçe: Başlık
      appBar: AppBar(
        title: const Text('Sepetim', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      // Türkçe: Sepet içeriği
      body: widget.sepetOgeleri.isEmpty
          ? _bosSepetEkrani()
          : Column(
              children: [
                // Ürün listesi
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: widget.sepetOgeleri.length,
                    itemBuilder: (context, index) {
                      final sepetOgesi = widget.sepetOgeleri[index];
                      return _sepetOgesiKarti(context, sepetOgesi, index);
                    },
                  ),
                ),
                // Özet ve ödeme
                _odemeOzeti(),
              ],
            ),
    );
  }
  
  /// Türkçe: Boş sepet ekranı
  Widget _bosSepetEkrani() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            'Sepetiniz Boş',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Alışverişe başlamak için ürün ekleyin',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(
                horizontal: 32,
                vertical: 12,
              ),
            ),
            child: const Text('Alışverişe Geri Dön'),
          ),
        ],
      ),
    );
  }
  
  /// Türkçe: Sepet öğesi kartı
  Widget _sepetOgesiKarti(
    BuildContext context,
    SepetOgesi sepetOgesi,
    int index,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Ürün görseli
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey[200],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  sepetOgesi.urun.gorselUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Ürün bilgileri
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ürün adı
                  Text(
                    sepetOgesi.urun.ad,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Birim fiyat
                  Text(
                    '₺${sepetOgesi.urun.fiyat.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Adet kontrolleri
                  Row(
                    children: [
                      // Azalt butonu
                      SizedBox(
                        width: 28,
                        height: 28,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          icon: const Icon(Icons.remove),
                          iconSize: 16,
                          onPressed: () {
                            setState(() {
                              sepetOgesi.adetAzalt();
                            });
                            widget.onSepetGuncelle();
                          },
                        ),
                      ),
                      // Adet göstergesi
                      SizedBox(
                        width: 30,
                        child: Text(
                          '${sepetOgesi.adet}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      // Artır butonu
                      SizedBox(
                        width: 28,
                        height: 28,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          icon: const Icon(Icons.add),
                          iconSize: 16,
                          onPressed: () {
                            setState(() {
                              sepetOgesi.adetArtir();
                            });
                            widget.onSepetGuncelle();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Toplam fiyat ve sil butonu
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Toplam fiyat
                Text(
                  '₺${sepetOgesi.toplamFiyat.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                // Sil butonu
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  iconSize: 20,
                  onPressed: () => urunuKaldir(index),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  /// Türkçe: Ödeme özeti bölümü
  Widget _odemeOzeti() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        border: Border(
          top: BorderSide(color: Colors.grey[300]!),
        ),
      ),
      child: Column(
        children: [
          // Ara toplam
          _odemeHesabi('Ara Toplam', '₺${toplamFiyat.toStringAsFixed(2)}'),
          const SizedBox(height: 8),
          // KDV
          _odemeHesabi('KDV (%18)', '₺${kdvTutari.toStringAsFixed(2)}'),
          const SizedBox(height: 8),
          // Kargo
          _odemeHesabi('Kargo', 'Ücretsiz'),
          const Divider(height: 16),
          // Son toplam
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Ödenecek Toplam:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                '₺${sonToplam.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Ödeme butonu
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '✓ Siparişiniz oluşturuldu! Toplam: ₺${sonToplam.toStringAsFixed(2)}',
                    ),
                    duration: const Duration(seconds: 3),
                    backgroundColor: Colors.green,
                  ),
                );
                
                // 2 saniye sonra sepeti temizle ve geri dön
                Future.delayed(const Duration(seconds: 2), () {
                  setState(() {
                    widget.sepetOgeleri.clear();
                  });
                  widget.onSepetGuncelle();
                  Navigator.pop(context);
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Ödemeyi Tamamla',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  /// Türkçe: Ödeme sırasında bir satır (başlık + değer)
  Widget _odemeHesabi(String baslik, String deger) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          baslik,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        Text(
          deger,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
