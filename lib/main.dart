import 'package:flutter/material.dart';

void main() {
  runApp(const TeknoKatalogApp());
}

// Global Sepet Listemiz (Uygulama hafızasında tutulur)
List<Urun> sepetListesi = [];

// --- VERİ MODELİ ---
class Urun {
  final String isim;
  final int fiyat; 
  final String resimUrl;
  final String aciklama;

  Urun({
    required this.isim, 
    required this.fiyat, 
    required this.resimUrl,
    required this.aciklama,
  });
}

// --- ÜRÜN VERİTABANIMIZ ---
final List<Urun> urunListesi = [
  Urun(
    isim: 'Oyuncu Kulaklığı', 
    fiyat: 7500, 
    // GÖRSEL GÜNCELLENDİ: Koruma engeline takılmayan, stabil yeni link.
    resimUrl: 'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?auto=format&fit=crop&w=500&q=60',
    aciklama: '7.1 Surround ses, RGB aydınlatma ve kristal netliğinde mikrofon ile oyunların keyfini çıkarın. Uzun süreli kullanımlar için ergonomik tasarım.',
  ),
  Urun(
    isim: 'Akıllı Hoparlör', 
    fiyat: 3000, 
    resimUrl: 'https://images.unsplash.com/photo-1543512214-318c7553f230?auto=format&fit=crop&w=500&q=60',
    aciklama: 'Sesli asistan destekli, 360 derece surround ses sunan akıllı ev hoparlörü.',
  ),
  Urun(
    isim: 'Oyuncu Laptop', 
    fiyat: 45000, 
    resimUrl: 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?auto=format&fit=crop&w=500&q=60',
    aciklama: 'RTX ekran kartı ve yüksek hızlı işlemcisiyle yazılımcılar ve oyuncular için özel tasarlandı.',
  ),
  Urun(
    isim: 'Akıllı Saat', 
    fiyat: 5200, 
    resimUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=500&q=60',
    aciklama: '7/24 sağlık takibi, spor modları ve akıllı bildirimler. Suya dayanıklı kasa tasarımı.',
  ),
  Urun(
    isim: 'Oyun Konsolu', 
    fiyat: 22000, 
    resimUrl: 'https://images.unsplash.com/photo-1486401899868-0e435ed85128?auto=format&fit=crop&w=500&q=60',
    aciklama: 'Yeni nesil grafik mimarisi, ultra hızlı SSD ve dokunsal geri bildirimli kontrolcü.',
  ),
  Urun(
    isim: 'Çizim Tableti', 
    fiyat: 18000, 
    resimUrl: 'https://images.unsplash.com/photo-1585790050230-5dd28404ccb9?auto=format&fit=crop&w=500&q=60',
    aciklama: '11 inç ekran. Çizim yapmak, not almak veya film izlemek için mükemmel taşınabilirlik.',
  ),
  Urun(
    isim: 'Mekanik Klavye', 
    fiyat: 2800, 
    resimUrl: 'https://images.unsplash.com/photo-1595225476474-87563907a212?auto=format&fit=crop&w=500&q=60',
    aciklama: 'Özelleştirilebilir RGB aydınlatma ve hızlı tepki veren mekanik tuş anahtarları (Red Switch).',
  ),
  Urun(
    isim: 'Kablosuz Mouse', 
    fiyat: 1400, 
    resimUrl: 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?auto=format&fit=crop&w=500&q=60',
    aciklama: 'Ergonomik tasarım, ultra düşük gecikme süresi ve tek şarjla haftalarca süren pil ömrü.',
  ),
];

// --- UYGULAMA ÇATISI ---
class TeknoKatalogApp extends StatelessWidget {
  const TeknoKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Premium Katalog',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF8F9FA), 
        fontFamily: 'Roboto',
      ),
      home: const AnaEkran(), 
    );
  }
}

// --- ANA EKRAN VE ARAMA SİSTEMİ ---
class AnaEkran extends StatefulWidget {
  const AnaEkran({super.key});

  @override
  State<AnaEkran> createState() => _AnaEkranState();
}

class _AnaEkranState extends State<AnaEkran> {
  List<Urun> gosterilenUrunler = [];

  @override
  void initState() {
    super.initState();
    gosterilenUrunler = urunListesi;
  }

  void _aramaYap(String arananKelime) {
    setState(() {
      if (arananKelime.isEmpty) {
        gosterilenUrunler = urunListesi;
      } else {
        gosterilenUrunler = urunListesi
            .where((urun) => urun.isim.toLowerCase().contains(arananKelime.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'TechStore',
          style: TextStyle(color: Colors.black87, fontSize: 26, fontWeight: FontWeight.w900, letterSpacing: -1),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const Icon(Icons.shopping_cart, color: Colors.black87, size: 28),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SepetEkrani()),
                ).then((_) => setState(() {})); 
              },
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'En iyi donanımları keşfet.',
              style: TextStyle(color: Colors.black54, fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, spreadRadius: 2),
                ],
              ),
              child: TextField(
                onChanged: _aramaYap,
                decoration: const InputDecoration(
                  icon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  hintText: 'Ürünlerde ara...',
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF212529), Color(0xFF495057)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 5)),
                ],
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Günün Fırsatı', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('Seçili ürünlerde %20 İndirim', style: TextStyle(color: Colors.white70, fontSize: 14)),
                    ],
                  ),
                  Icon(Icons.bolt, color: Colors.amber, size: 48),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            const Text('Tüm Ürünler', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            
            Expanded(
              child: gosterilenUrunler.isEmpty 
              ? const Center(child: Text("Ürün bulunamadı.", style: TextStyle(color: Colors.grey)))
              : GridView.builder(
                  itemCount: gosterilenUrunler.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, 
                    childAspectRatio: 0.65, 
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemBuilder: (context, index) {
                    return _buildProductCard(context, gosterilenUrunler[index]);
                  },
                ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Urun urun) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => UrunDetayEkrani(secilenUrun: urun)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, spreadRadius: 2),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.network(
                  urun.resimUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Center(child: Icon(Icons.broken_image, size: 40)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    urun.isim, 
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Colors.black87),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${urun.fiyat} ₺', 
                    style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w900, fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- ÜRÜN DETAY EKRANI ---
class UrunDetayEkrani extends StatelessWidget {
  final Urun secilenUrun;

  const UrunDetayEkrani({super.key, required this.secilenUrun});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 350,
              width: double.infinity,
              child: Image.network(
                secilenUrun.resimUrl, 
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Center(child: Icon(Icons.broken_image, size: 100)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          secilenUrun.isim,
                          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
                        ),
                      ),
                      Text(
                        '${secilenUrun.fiyat} ₺',
                        style: const TextStyle(fontSize: 24, color: Colors.black87, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('Genel Bakış', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(
                    secilenUrun.aciklama,
                    style: const TextStyle(fontSize: 16, color: Colors.black54, height: 1.6),
                  ),
                  const SizedBox(height: 40),
                  
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF212529),
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: () {
                        sepetListesi.add(secilenUrun);
                        
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${secilenUrun.isim} sepete eklendi! ✨'),
                            backgroundColor: Colors.green.shade600,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      child: const Text('Sepete Ekle', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- SEPET EKRANI ---
class SepetEkrani extends StatefulWidget {
  const SepetEkrani({super.key});

  @override
  State<SepetEkrani> createState() => _SepetEkraniState();
}

class _SepetEkraniState extends State<SepetEkrani> {
  int _toplamTutarHesapla() {
    int toplam = 0;
    for (var urun in sepetListesi) {
      toplam += urun.fiyat;
    }
    return toplam;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text('Sepetim', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: sepetListesi.isEmpty
          ? const Center(
              child: Text('Sepetiniz şu an boş.', style: TextStyle(fontSize: 18, color: Colors.grey)),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: sepetListesi.length,
                    itemBuilder: (context, index) {
                      final urun = sepetListesi[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        elevation: 0,
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(10),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(urun.resimUrl, width: 60, height: 60, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image)),
                          ),
                          title: Text(urun.isim, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('${urun.fiyat} ₺', style: const TextStyle(color: Colors.black87)),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                sepetListesi.removeAt(index);
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -5)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Toplam:', style: TextStyle(fontSize: 20, color: Colors.black54)),
                          Text(
                            '${_toplamTutarHesapla()} ₺',
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          onPressed: () {
                            setState(() { sepetListesi.clear(); });
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Siparişiniz başarıyla alındı! 🎉'), backgroundColor: Colors.green),
                            );
                          },
                          child: const Text('Siparişi Tamamla', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}