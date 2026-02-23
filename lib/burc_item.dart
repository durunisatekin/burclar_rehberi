import 'package:flutter/material.dart';
import 'burc.dart';
import 'burc_detay.dart';

class BurcItem extends StatelessWidget {
  final Burc listelenenBurc ;

  const BurcItem({
    super.key,
    required this.listelenenBurc,
  });

  
   @override
  Widget build(BuildContext context) {
    final TextTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12
      , vertical: 6),
      child: Card(
        elevation: 6,
        shadowColor: Colors.black26,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                  BurcDetay(secilenBurc: listelenenBurc),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Hero(
                tag: listelenenBurc.burcAdi,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "images/${listelenenBurc.burcKucukResim}",
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              title: Text(
                listelenenBurc.burcAdi,
                style: TextTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                listelenenBurc.burcTarihi,
                style: TextTheme.bodyMedium,
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_rounded,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}