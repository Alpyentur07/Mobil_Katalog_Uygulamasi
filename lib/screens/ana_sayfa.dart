import 'package:flutter/material.dart';
import '../models/urun.dart';
import '../models/sepet_ogesi.dart';
import 'urun_detay.dart';
import 'sepet_sayfa.dart';

/// Türkçe: Ana Sayfa Widget'ı
/// Uygulamanın ana sayfası - ürün listesini GridView formatında gösterir
class AnaSayfa extends StatefulWidget {
  const AnaSayfa({Key? key}) : super(key: key);

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  // Türkçe: Sepet öğeleri
  List<SepetOgesi> sepetOgeleri = [];
  
  // Türkçe: Arama terimi
  String aramaYazisi = '';
  
  // Türkçe: Örnek ürün listesi (normalde API'den çekilir)
  List<Urun> tumUrunler = [
    Urun(
      id: 1,
      ad: 'HomePod Mini',
      aciklama: 'Akıllı Ev Hoparlörü - 360 derece Sesle Tasarlanmış',
      fiyat: 1499.0,
      gorselUrl: 'https://picsum.photos/seed/homepod/400/400.jpg',
      stok: 5,
      kategori: 'Elektronik',
      derece: 4.5,
    ),
    Urun(
      id: 2,
      ad: 'AirPods Max',
      aciklama: 'Yüksek Kaliteli Kablosuz Kulaklık',
      fiyat: 12999.0,
      gorselUrl: 'https://picsum.photos/seed/homepod/400/400.jpg',
      stok: 3,
      kategori: 'Aksesuar',
      derece: 4.8,
    ),
    Urun(
      id: 3,
      ad: 'MacBook Pro 14"',
      aciklama: 'Güçlü Dizüstü Bilgisayar - M3 Chip',
      fiyat: 25999.0,
      gorselUrl: 'https://picsum.photos/seed/homepod/400/400.jpg',
      stok: 2,
      kategori: 'Bilgisayar',
      derece: 5.0,
    ),
    Urun(
      id: 4,
      ad: 'iPad Air',
      aciklama: 'Tablet - 11 inç Ekran',
      fiyat: 8999.0,
      gorselUrl: 'https://picsum.photos/seed/homepod/400/400.jpg',
      stok: 7,
      kategori: 'Tablet',
      derece: 4.6,
    ),
    Urun(
      id: 5,
      ad: 'Apple Watch',
      aciklama: 'Akıllı Saat - Sağlık Takibi',
      fiyat: 4999.0,
      gorselUrl: 'https://picsum.photos/seed/homepod/400/400.jpg',
      stok: 6,
      kategori: 'Aksesuar',
      derece: 4.7,
    ),
    Urun(
      id: 6,
      ad: 'AirPods Pro',
      aciklama: 'Gürültü Engelleme Kulaklığı',
      fiyat: 2999.0,
      gorselUrl: 'https://picsum.photos/seed/homepod/400/400.jpg',
      stok: 8,
      kategori: 'Aksesuar',
      derece: 4.9,
    ),
  ];
  
  /// Türkçe: Arama sonuçlarına göre filtrelenmiş ürün listesi
  List<Urun> get filtrelenmisurunler {
    if (aramaYazisi.isEmpty) {
      return tumUrunler;
    }
    return tumUrunler
        .where((urun) =>
            urun.ad.toLowerCase().contains(aramaYazisi.toLowerCase()) ||
            urun.kategori.toLowerCase().contains(aramaYazisi.toLowerCase()))
        .toList();
  }
  
  /// Türkçe: Sepete ürün ekleme
  void sepeteUrunEkle(Urun urun, int adet) {
    setState(() {
      final mevcutOge = sepetOgeleri.firstWhere(
        (oge) => oge.urun.id == urun.id,
        orElse: () => SepetOgesi(urun: urun, adet: 0),
      );
      
      if (mevcutOge.adet > 0) {
        mevcutOge.adetArtir(miktar: adet);
      } else {
        sepetOgeleri.add(SepetOgesi(urun: urun, adet: adet));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Türkçe: Uygulama başlığı
      appBar: AppBar(
        title: const Text(
          'Mini Katalog E-Ticaret',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        actions: [
          // Türkçe: Sepet ikonu ve ürün sayısı
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SepetSayfa(
                        sepetOgeleri: sepetOgeleri,
                        onSepetGuncelle: () {
                          setState(() {});
                        },
                      ),
                    ),
                  ).then((_) {
                    setState(() {});
                  });
                },
              ),
              if (sepetOgeleri.isNotEmpty)
                Positioned(
                  right: 2,
                  top: 2,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${sepetOgeleri.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      // Türkçe: Ana sayfa içeriği
      body: Column(
        children: [
          // Türkçe: Arama çubuğu
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (deger) {
                setState(() {
                  aramaYazisi = deger;
                });
              },
              decoration: InputDecoration(
                hintText: 'Ürün ara...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),
          // Türkçe: Ürün sayısı bilgisi
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              '${filtrelenmisurunler.length} ürün bulundu',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ),
          // Türkçe: Ürün listesi (Grid)
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: filtrelenmisurunler.length,
                  itemBuilder: (context, index) {
                    final urun = filtrelenmisurunler[index];
                    return UrunKart(
                      urun: urun,
                      onDetayGit: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => UrunDetay(
                              urun: urun,
                              onSatinAl: (adet, gotoCart) {
                                sepeteUrunEkle(urun, adet);
                                if (gotoCart) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SepetSayfa(
                                        sepetOgeleri: sepetOgeleri,
                                        onSepetGuncelle: () {
                                          setState(() {});
                                        },
                                      ),
                                    ),
                                  ).then((_) {
                                    setState(() {});
                                  });
                                }
                              },
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Türkçe: Ürün Kartı Widget'ı
/// Her bir ürünü kartlı formatta gösterir
class UrunKart extends StatelessWidget {
  final Urun urun;
  final VoidCallback onDetayGit;

  const UrunKart({
    Key? key,
    required this.urun,
    required this.onDetayGit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Türkçe: Ürün görseli
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
                color: Colors.grey[200],
              ),
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.network(
                  urun.gorselUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported, size: 40),
                ),
              ),
            ),
          ),
          // Türkçe: Ürün bilgileri
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Ürün adı
                Text(
                  urun.ad,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                // Ürün fiyatı
                Text(
                  '₺${urun.fiyat.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.deepPurple,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                // Ürün derecelendirmesi
                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(
                      '${urun.derece}',
                      style:
                          const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Türkçe: Detay butonu
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onDetayGit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(12),
                  ),
                ),
              ),
              child: const Text(
                'Detaylar',
                style: TextStyle(fontSize: 11, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
