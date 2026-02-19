import 'package:burclar_rehberi/burc.dart';
import 'package:burclar_rehberi/burc_detay.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages

class BurcItem extends StatelessWidget {
  // bu ekrana çizilecek , değişmeyen bir arayüz parçası oluşturuyorum
  final Burc
      listelenenBurc; // Bu widget oluşturulduktan sonra değişmemesi gereken veri

  const BurcItem({required this.listelenenBurc, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var myTextStyle = Theme.of(context).textTheme;
    return Padding(
      // bu widget'ın içine boşluk koymaktır içrik ile kenarı arasına mesafe koymak
      padding: const EdgeInsets.all(
          4.0), // kenarlardan içeri ne kadar gireceğini söyler
      child: Card(
        elevation: 4, // gölge yüksekliği
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListTile(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  // ekranı animasyonlu şekilde açma yöntemi
                  builder: (context) => BurcDetay(secilenBurc: listelenenBurc),
                ),
              );
            },
            leading: Image.asset(
              "images/" + listelenenBurc.burcKucukResim,
            ),
            title: Text(
              listelenenBurc.burcAdi,
              style: myTextStyle.headlineSmall,
            ),
            subtitle: Text(
              listelenenBurc.burcTarihi,
              style: myTextStyle.titleMedium,
            ),
            trailing: Icon(
              Icons.arrow_forward_ios,
              color: Colors.pink,
            ),
          ),
        ),
      ),
    );
  }
}
