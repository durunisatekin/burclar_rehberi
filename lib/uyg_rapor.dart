/*
Bu projeyi yaparken özellikle şu konuları anlamaya odaklandım:

Widget mantığı

Sayfalar arası geçiş

Listeleme

Stateful yapı

Paket kullanımı

-----------------------------------------------
Uygulama nasıl çalışıyor

Uygulama açıldığında burçların olduğu bir liste geliyor.
Her satırda burcun adı ve tarihi var.

Bir burca tıklayınca yeni bir sayfa açılıyor ve o burcun detay bilgileri gösteriliyor.

Detay sayfası düzgün açılıyor ancak görselleri projeye doğru şekilde ekleyemediğim için resimler görünmüyor ve AppBar rengi sabit kalıyor
----------------------------------------------
main.dart → uygulamayı başlatıyor

burc_listesi.dart → ana ekran

burc_item.dart → listede görünen kart tasarımı

burc_detay.dart → detay sayfası

burc.dart → burç veri modeli

strings.dart → hazır veriler

------------------------------------------------------

Detay Sayfasını Neden Stateful Yaptım

İlk başta Stateless yaptım ama çalışmadı.

Çünkü sayfa açıldıktan sonra bazı değerleri değiştirmem gerekiyordu.
Bu yüzden StatefulWidget kullandım.
--------------------------------------------------------
Resimden Renk Alma (Palette Generator Denemesi)

Aslında resimden renk alan özelliği yazdım ama Flutter’da resimleri uygulamaya tanıtma kısmını doğru yapamadım.
O yüzden uygulama açılıyor fakat görseller yüklenmediği için palette generator renk üretemiyor ve üst bar sabit renkte kalıyor.
-------------------------------------------------------
*/