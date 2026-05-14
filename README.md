# TechStore - Mini Katalog Uygulaması

## 📖 Proje Hakkında
Bu proje, Flutter temel eğitimi kapsamında geliştirilmiş bir "Mini Katalog ve E-Ticaret" simülasyonudur. Kullanıcıların çeşitli teknolojik ürünleri görüntüleyebildiği, arama yapabildiği ve ürünleri sepete ekleyebildiği modern bir arayüze sahiptir.

### ✨ Öne Çıkan Özellikler
* **Modern Kullanıcı Arayüzü (UI):** GridView kullanılarak tasarlanmış şık ürün kartları ve sayfa içi yönlendirmeler.
* **Dinamik Arama Motoru:** Ana ekrandaki arama çubuğu ile anlık ürün filtreleme özelliği.
* **Sepet Sistemi Simülasyonu:** Ürünleri global bir listede tutarak sepete ekleme, sepetten silme ve toplam tutar hesaplama işlemleri.
* **Geri Bildirimler:** İşlem başarı durumlarını gösteren anlık bildirimler (SnackBar).
* **Responsive Tasarım:** Stateless ve Stateful widget yapıları harmanlanarak oluşturulmuş optimize edilmiş ekranlar.

---

## 🛠 Kullanılan Teknolojiler ve Sürüm
* **Framework:** Flutter 3.41.9
* **Dil:** Dart 3.11.5
* **Kullanılan Flutter Sürümü:** 3.41.9
* **Paketler:** Sadece varsayılan material.dart kütüphanesi kullanılmıştır (Ekstra paket kullanılmamıştır).

---

## 🚀 Bilgisayarda Çalıştırma Adımları

Bu projeyi yerel bilgisayarınızda derleyip çalıştırmak için aşağıdaki adımları sırasıyla izleyin.

**1. Ön Koşullar**
Sisteminizde Flutter SDK kurulu ve ortam değişkenlerine (Path) eklenmiş olmalıdır. Ayrıca Android Studio ve bağlı bir sanal cihaz (Emulator) veya USB hata ayıklama modu açık bir fiziksel Android cihaz hazır bulunmalıdır.

**2. Kurulum**
Terminal veya komut istemini (CMD) açarak projeyi bilgisayarınıza indirin:
git clone https://github.com/EmirKalkavan/techstore-katalog

İndirme işlemi bittikten sonra proje klasörünün içine girin:
cd techstore-katalog

**3. Çalıştırma**
Projenin ihtiyaç duyduğu yapılandırmaları senkronize etmek için terminalde şu komutu çalıştırın:
flutter pub get

Bağlı bir cihazın veya emülatörün açık olduğundan emin olduktan sonra projeyi derleyip çalıştırmak için son olarak şu komutu girin:
flutter run

---

## 📱 Ekran Görüntüleri

Aşağıdaki ekran görüntüleri, uygulamanın çalışır durumdaki temel özelliklerini göstermektedir:

| Ana Ekran (Vitrin) | Arama Filtreleme |
| :---: | :---: |
| <img src="screenshots/ana_ekran.png" width="250"> | <img src="screenshots/arama.png" width="250"> |

| Ürün Detayı ve Bildirim | Sepetim Ekranı |
| :---: | :---: |
| <img src="screenshots/detay.png" width="250"> | <img src="screenshots/sepet.png" width="250"> |