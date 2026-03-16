import 'package:flutter/material.dart';
import '../models/urun.dart';

/// Türkçe: Ürün Detay Sayfası
/// Seçilen ürünün tüm detaylarını gösterir
class UrunDetay extends StatefulWidget {
  final Urun urun;
  final Function(int, bool)? onSatinAl;

  const UrunDetay({
    Key? key,
    required this.urun,
    this.onSatinAl,
  }) : super(key: key);

  @override
  State<UrunDetay> createState() => _UrunDetayState();
}

class _UrunDetayState extends State<UrunDetay> {
  // Türkçe: Seçilen adet sayısı
  int secilenAdet = 1;
  
  // Türkçe: Ürün favorilere eklenmiş mi
  bool favoriMi = false;

  @override
  Widget build(BuildContext context) {
    // Toplam fiyat hesapla
    double toplamFiyat = widget.urun.fiyat * secilenAdet;

    return Scaffold(
      // Türkçe: Geri butonu ile başlık
      appBar: AppBar(
        title: const Text('Ürün Detayları', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      // Türkçe: Detay sayfası içeriği
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Türkçe: Ürün görseli ve favori butonu
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 300,
                  color: Colors.grey[200],
                  child: Image.network(
                    widget.urun.gorselUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.image_not_supported,
                      size: 80,
                    ),
                  ),
                ),
                // Türkçe: Favori butonu
                Positioned(
                  top: 16,
                  right: 16,
                  child: FloatingActionButton(
                    mini: true,
                    backgroundColor: Colors.white,
                    onPressed: () {
                      setState(() {
                        favoriMi = !favoriMi;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            favoriMi
                                ? '${widget.urun.ad} favorilere eklendi'
                                : '${widget.urun.ad} favorilerden kaldırıldı',
                          ),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    child: Icon(
                      favoriMi ? Icons.favorite : Icons.favorite_border,
                      color: Colors.red,
                    ),
                  ),
                ),
              ],
            ),
            // Türkçe: Ürün bilgileri
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ürün adı ve kategori
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.urun.ad,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.deepPurple.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          widget.urun.kategori,
                          style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Derecelendirme ve fiyat
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 6),
                      Text(
                        '${widget.urun.derece} / 5.0',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '₺${widget.urun.fiyat.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Türkçe: Stok durumu
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: widget.urun.satinAlinabilirMi()
                          ? Colors.green.withOpacity(0.1)
                          : Colors.black,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: widget.urun.satinAlinabilirMi()
                          ? Colors.green
                          : Colors.white),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          widget.urun.satinAlinabilirMi()
                              ? Icons.check_circle
                              : Icons.cancel,
                          color: widget.urun.satinAlinabilirMi()
                              ? Colors.green
                              : Colors.red,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            widget.urun.satinAlinabilirMi()
                                ? 'Stokta mevcuttur - ${widget.urun.stok} adet kaldı'
                                : 'Ürün stokta yok',
                            style: TextStyle(
                              color: widget.urun.satinAlinabilirMi()
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Türkçe: Ürün açıklaması
                  const Text(
                    'Ürün Açıklaması',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.urun.aciklama,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Türkçe: Adet seçimi
                  const Text(
                    'Adet Seç',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      // Azalt butonu
                      ElevatedButton(
                        onPressed: secilenAdet > 1
                            ? () {
                                setState(() {
                                  secilenAdet--;
                                });
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        child: const Text('-', style: TextStyle(fontSize: 18, color: Colors.white)),
                      ),
                      const SizedBox(width: 16),
                      // Adet göstergesi
                      Container(
                        width: 60,
                        height: 48,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            '$secilenAdet',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Artır butonu
                      ElevatedButton(
                        onPressed: secilenAdet < widget.urun.stok
                            ? () {
                                setState(() {
                                  secilenAdet++;
                                });
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        child: const Text('+', style: TextStyle(fontSize: 18, color: Colors.white)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Türkçe: Ödeme özeti
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Toplam Fiyat:',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '₺${toplamFiyat.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
      // Türkçe: Satın Al butonu
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SizedBox(
          height: 56,
          child: ElevatedButton(
            onPressed: widget.urun.satinAlinabilirMi()
                ? () {
                    // Türkçe: Sepete ekle ve sepet sayfasına git
                    widget.onSatinAl?.call(secilenAdet, true);
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              disabledBackgroundColor: Colors.grey,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Sepete Ekle',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
