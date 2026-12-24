import '../dil.dart';

/// Puanla alınan bir ödül. Test döneminde hepsi "deneme"dir: kodun bir
/// işletmede karşılığı yoktur.
class Odul {
  const Odul({
    required this.id,
    required this.adTr,
    required this.adEn,
    required this.puan,
    this.deneme = true,
  });

  factory Odul.jsondan(Map<String, dynamic> j) => Odul(
    id: j['id'] as String,
    adTr: j['ad'] as String,
    adEn: (j['ad_en'] as String?) ?? j['ad'] as String,
    puan: (j['puan'] as num).toInt(),
    deneme: j['deneme'] != false,
  );

  final String id;
  final String adTr;
  final String adEn;
  final int puan;
  final bool deneme;

  String get ad => dil(adTr, adEn);
}

class AlinanOdul {
  const AlinanOdul({required this.ad, required this.kod, required this.zaman});

  factory AlinanOdul.jsondan(Map<String, dynamic> j) => AlinanOdul(
    ad: j['ad'] as String,
    kod: j['kod'] as String,
    zaman: DateTime.parse(j['zaman'] as String).toLocal(),
  );

  final String ad;
  final String kod;
  final DateTime zaman;
}
