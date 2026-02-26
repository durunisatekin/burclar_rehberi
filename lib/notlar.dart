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

----------------------------------------------
runApp() = uygulamayı başlatır 
MaterialApp = uygulamanın ana kabuğu 
Scaffold= sayfanın iskeleti 
Center = ortaya hizalama 
text = yazı 
column = alt alta dizmek 
child = tek bir widget alır 
children = birden fazla widget alır, liste ister 
child = tek nesne 
children = Liste(List<Widget>)
column = alt alta dizer(dikey)
row = yan yana dizer (yatay) 
stack = üst üste koyar 
center = ortalar 
column'da boşluk = SizedBox(height: 20) 
row'da boşluk = SizedBo(widht= 20 ) 
dikey = height 
yatay = widht 

column'da dikey eksende ;
start = üst 
center = orta 
end = alt 

row'da yatay eksende ;
start= sol
center = orta 
end = sağ 

column'da ;
main axis = dikey 
cross axis = yatay 

row'da ;
main axis = yatay 
cross axis = dikey 

setState;
*içindeki kodu çalıştırır
*widgetı yeniden build eder 
*UI güncellenir.

----------------------------------------
144.TextField Widget Özellikleri 
Ne işe yarar? 
*kullanıcının yazı yazmasını sağlar 
mesela; kullanıcı  adı , şifre , email, not 

labelText:üstte küçük başlık gibi görünür 
hinText = içeride soluk yazı 
border = çerçeve

145.Controller ve FocusNode Kullanımı 
Controller nedir? 
TextField içindeki yazıyı kontrol etmemizi sağlar.

FocusNode nediir? 
Hangi TextField aktif onu kontrol eder 

146.Validator ve Kontrol
Form doğrulama 
Mesela: 
Email boş mu? 
Şifre 6 karakterden kısa mı ? 

147.Form Kaydetme & GlobalKey 
Formu kontrol etmek için;
final _formKey = GlobalKey<FormState>();
Sonra:
Form(
  key: _formKey,
  child: ...
)
Butona basınca: 
if (_formKey.currentState!.validate()) {
   print("Form doğru");
}

148.GlobalKey nedir? 
Widget'a dışarıdan erişmemizi sağlar 
Normal key sadece kimliktir 
GlobalKey state'e erişim sağlar 

150.Checkbox,Slider,Radio,Switch
CheckBox= işaretleme 
Switch = aç/kapat 
Slider = kaydırmalı değer seçimi
Radio = tek seçenekli seçim 

151.DropdownButton 
Açılır liste 
String secilen = "A";

DropdownButton(
  value: secilen,
  items: ["A", "B", "C"].map((e) {
    return DropdownMenuItem(
      value: e,
      child: Text(e),
    );
  }).toList(),
  onChanged: (value) {
    setState(() {
      secilen = value!;
    });
  },
) 

152.Tarih ve Saat Seçme 
DatePicker kullanılır 
Popup açılır vee tarih seçilir

153-154

















*/
