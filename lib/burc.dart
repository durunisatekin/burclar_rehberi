class Burc {

  final String burcAdi;
  final String burcTarihi;
  final String burcDetayi;
  final String burcKucukResim ;
  final String burcBuyukResim ;

  const Burc ({
    required this.burcAdi,
    required this.burcTarihi,
    required this.burcDetayi,
    required this.burcKucukResim,
    required this.burcBuyukResim,
  });

  @override
  String toString() => "$burcAdi - $burcBuyukResim" ;
  }