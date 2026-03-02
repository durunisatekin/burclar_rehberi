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

153.Stepper Widget Temel Özellikleri 
stepper = adım adım ilerleyen form yapısıdır

Ne işe yarar ? 
uzun formları bölmek , kullanıcıyı yönlendirmek , adım adım veri almak 

Temel yapısı : 
stepper(
  currentStep: 0 ,
  steps: [
    Step(
      title: Text("adım 1"),
      content: Text("içerik 1 "),
    ),
    Step(
      title: Text("adım 2"),
      content: Text("içerik 2"),
    ),
  ],
)
(temel yapı bu şekilde ama bu çalışmaz çünkü stepper state ister)










import 'package:flutter/material.dart';

class GelismisStepper extends StatefulWidget { // yeni bir widget oluşturuyoruz ,adı : GelismisStepper
  @override
  State<GelismisStepper> createState() => _GelismisStepperState(); // flutter diyor ki "bu widget'ın state'i hangi class yönetecek?"
  // cevap=  _GelismisStepperState
}

class _GelismisStepperState extends State<GelismisStepper> { // ekranı çizen , değişkenlerin yaşadığı yer , setState'in çalıştığı yer 

  int aktifAdim = 0; // adım değişiyor -> UI değişiyor -> state gerekiyor.
  // 0 = ad soyad 1 = email 2 = onay 
  final _formKey = GlobalKey<FormState>(); // form'u kontrol etmek için anahtar 

  TextEditingController adController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  // controller = TextField içindeki yazıyı kontrol eden şey 
  @override
  Widget build(BuildContext context) { // ekranı çizen fonksiyon 
  // her setState'te burası tekrar çalışır 
    return Scaffold( //  bu sayfa iskeleti (appbar + body falan burda olur)
      appBar: AppBar(title: Text("Gelişmiş Stepper")),
      body: Stepper( // stepper widget'ı başlıyor 
        currentStep: aktifAdim, // aktifAdim değişkeni belirliyor
        onStepContinue: () { // stepper'daki continue butonuna basınca çalışır 

          if (_formKey.currentState!.validate()) { // tüm validator'ları kontrol ediyor e
          // eğer bir hata varsa = false döner 
          // hata yoksa = true döner 
            setState(() {
              if (aktifAdim < 2) {
                aktifAdim++;
              }
            }); // aktifAdim'i 1 arttırıyor ve setState sayesinde ekran yenileniyor 
          }

        },
        onStepCancel: () { // back butonu 
          setState(() {
            if (aktifAdim > 0) {
              aktifAdim--; // adımı azaltıyor 
            }
          });
        },
        steps: [ // stepper'daki her adım burada 
          Step(
            title: Text("Ad Soyad"), // bu başlık 
            content: Form(
              key: _formKey, // form başlıyor , key neden var ? çünkü validate edeceğiz 
              child: TextFormField(
                controller: adController,
                decoration: InputDecoration(labelText: "Ad Soyad"),
                validator: (value) { // bu ne ? kullanıcı yazınca kontrol eden fonksiyon 
                  if (value == null || value.isEmpty) {
                    return "Bu alan boş olamaz";
                  } // eğer boşsa hata mesajı döndür
                  return null; 
                },
              ),
            ),
          ),
          Step(
            title: Text("Email"),
            content: TextFormField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
              validator: (value) {
                if (value == null || !value.contains("@")) { // @ yoksa hata ver 
                  return "Geçerli bir email gir";
                }
                return null;
              },
            ),
          ),
          Step(
            title: Text("Onay"),
            content: Text("Bilgiler kaydedildi."),
          ),
        ],
      ),
    );
  }
} 



















*/
