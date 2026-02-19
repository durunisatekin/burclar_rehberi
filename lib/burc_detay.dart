import 'package:flutter/material.dart'; // flutter'ın hazır UI araç kutusu
import 'package:burclar_rehberi/burc.dart';

class BurcDetay extends StatefulWidget {
  // yeni bir ekran oluşturuyoruz stateful= değişebilen ekran
  final Burc secilenBurc;
  // önceki sayfadan gelen veri
  // statefulwidget içindeki tüm değişkenler final olmak zorunda
  const BurcDetay({required this.secilenBurc, Key? key}) : super(key: key);

  @override
  createState() => _BurcDetayState();
  // bir kez atanır derleme anında sabitir ve flıutterı yenıden olusturmaz ,doğru performans ve mimari için kullanılır
}

class _BurcDetayState extends State<BurcDetay> {
  Color appbarRengi = Colors.pink; // palette olmadığı için sabit renk verdik

  @override
  void initState() {
    super.initState();
    print('init state çalıstı');
  } // ekran ilk açıldığında sadece 1 kez çalışır
  // genelde api çağrılır hesaplama yapılır, renk belirlenir

  @override
  Widget build(BuildContext context) {
    //  flutter her ekranı yenilediğinde burayı çalıştırır , context= widget'ın uygylamadakı konumu
    print('build çalıstı');
    return Scaffold(
      // sayfa iskeleti olmazsa; snackbar çalışmaz appbar düzgün davranmaz
      body: CustomScrollView(
        // özel kaydırılablir ekran
        // normal column değil gelişmiş scroll sistemi
        slivers: [
          // scroll içindekini parçalar
          // sliver = kaydırıldıkça davranışı değişen widget
          SliverAppBar(
            // kaydırınca küçülen üst bar
            expandedHeight: 250, // açık halde yüksekliği
            pinned: true, // yukarı çıkınca sabit kalır
            backgroundColor: appbarRengi,
            flexibleSpace: FlexibleSpaceBar(
              // büyüyüp küçülen AppBar içeriği
              title: Text(
                  "${widget.secilenBurc.burcAdi} Burcu ve Özellikleri"), // widget. = statefulwidgettan gelen veri
              centerTitle: true, // ortala
              background: Image.asset(
                'images/${widget.secilenBurc.burcBuyukResim}',
                fit: BoxFit.cover,
              ), // telefona gömülü resmi göster
            ),
          ),
          SliverToBoxAdapter(
            // normal widget'ı sliver içine koyamaya yarar
            child: Container(
              child: Text(
                widget.secilenBurc
                    .burcDetayi, // burç açıklaması ekrana yazdırılıyor
                style: Theme.of(context)
                    .textTheme
                    .titleMedium, // uygulamanın temasındaki yazı stilini kullan
              ),
            ),
          ),
        ],
      ),
    );
  }
}
