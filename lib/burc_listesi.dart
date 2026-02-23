import 'package:flutter/material.dart';
import 'burc.dart';
import 'burc_item.dart';
import 'strings.dart';

class BurcListesi extends StatelessWidget {
  const BurcListesi({super.key});

  @override
  Widget build(BuildContext context) {
    final tumBurclar = veriKaynaginiHazirla();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Burçlar Listesi"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: tumBurclar.length,
        itemBuilder: (context, index) {
          return BurcItem(
            listelenenBurc: tumBurclar[index],
          );
        },
      ),
    );
  }
}

 List<Burc> veriKaynaginiHazirla() {
  return List.generate(12, (i) {
    return Burc(
      burcAdi: Strings.BURC_ADLARI[i],
      burcTarihi: Strings.BURC_TARIHLERI[i],
      burcDetayi: Strings.BURC_GENEL_OZELLIKLERI[i],
      burcKucukResim: Strings.BURC_KUCUK_RESIMLER[i],
      burcBuyukResim: Strings.BURC_BUYUK_RESIMLER[i],
    );
  });
}