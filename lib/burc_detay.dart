import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';
import 'burc.dart';

class BurcDetay extends StatefulWidget {
  final Burc secilenBurc;

  const BurcDetay({super.key, required this.secilenBurc});

  @override
  State<BurcDetay> createState() => _BurcDetayState();
}

class _BurcDetayState extends State<BurcDetay> {
  Color appbarRengi = Colors.pink;

  @override
  void initState() {
    super.initState();
    _appBarRenginiBul();
  }

  Future<void> _appBarRenginiBul() async {
    final PaletteGenerator paletteGenerator =
        await PaletteGenerator.fromImageProvider(
      AssetImage("images/${widget.secilenBurc.burcBuyukResim}"),
    );

    setState(() {
      appbarRengi =
          paletteGenerator.vibrantColor?.color ??
          paletteGenerator.dominantColor?.color ??
          Colors.pink;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textColor =
        ThemeData.estimateBrightnessForColor(appbarRengi) ==
                Brightness.dark
            ? Colors.white
            : Colors.black;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: appbarRengi,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Text(
                "${widget.secilenBurc.burcAdi} Burcu",
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                ),
                
              ),
              background: Hero(
                tag: widget.secilenBurc.burcAdi,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      "images/${widget.secilenBurc.burcBuyukResim}",
                      fit: BoxFit.cover,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            appbarRengi.withOpacity(0.8),
                            appbarRengi.withOpacity(0.2),
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                widget.secilenBurc.burcDetayi,
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(height: 1.6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}