/*
main.dart notları 
-class MyApp extends StatelessWidget 
*flutter'da herşey widgettır.
*ekarana çizilicek bir arayüz tanımlıyor 

-const MyApp({Key? key}) : super(key: key);
*flutter widgetları performans için kimlik(key) kullanır 

-Widget build(BuildContext context) 
*flutter'ın en önemli fonksiyonu , flutter ekrana ne çizeceğini burda öğrenir.

build ne zaman çalışır? 
*uygulama açılınca 
*setState olunca 
*team değişince 
*ekran yenilenince 

BuildContext nedir 
Flutter'ın haritadaki konum bilgisini verir 
Bunu kullanarak :
*tema alırsın 
*navigator kullanırsın
*MediaQuery alırsın 

-MaterialApp
Fllutter uygulamasının iskeleti/motoru 
Şunları yönetir:
*sayfalar arası geçiş 
*tema sisteemi 
*fontlar 
*dil sistemi
*navigator 

-debugShowCheckedModeBanner: false
*sağ üstteki debug yazısını kaldırır 
sadece görüntü amaçlıdır 

-theme: ThemeData(primarySwatch: Colors.pink)
*Uygulamanın genel rengini belirler 
Artık: 
*appbar
*butonlar 
*switchler 
*seçimler 
hepsi pembe tonlarını kullanır 
*Flutter'da tek tek renk verılmez 

-home:BurcListesi() 
*uygulama ilk açıldığında ilk görünen ekran 
main.dart->MyApp->BurcListesi 
-----------------------------
widget=ekrandaki herşey 
stateless= değişmeyen ekran 
stateful= değişen ekran 
build() = ekranı çizen fonksiyon 
context = widget'ın konumu
MaterialApp = uygyulamanın motoru 
ThemeData = uygylamanın tasarım sistemi 
home  =ilk açılan sayfa 


class BurcDetay extends StatefulWidget
*bu ekran değişebilir ekran 
*renk değişebilir
*veri yüklenebilir
*butona basınca ekran güncellenebilir

-final Burc secilenBurc;
*öncek sayfadan veri alma 
*flutter'da sayfalar arası veri gönderme = constructor parametresi

-createState() => _BurcDetayState();
*BurcDetay = sadece kabuk 

State ne demek? 











*/
