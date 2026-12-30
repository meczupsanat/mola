/// Bir gezginin paylaştığı rota (sunucudaki paylasilan_rotalar).
class PaylasilanRota {
  const PaylasilanRota({
    required this.id,
    required this.ad,
    required this.duraklar,
    this.oy = 0,
    this.yuruyen = 0,
    this.oyum = false,
    this.benim = false,
    this.zaman,
  });

  factory PaylasilanRota.jsondan(Map<String, dynamic> j) => PaylasilanRota(
    id: j['id'] as String,
    ad: j['ad'] as String,
    duraklar: [for (final d in (j['duraklar'] as List? ?? const [])) '$d'],
    oy: (j['oy'] as num?)?.toInt() ?? 0,
    yuruyen: (j['yuruyen'] as num?)?.toInt() ?? 0,
    oyum: j['oyum'] == true,
    benim: j['benim'] == true,
    zaman: DateTime.tryParse('${j['zaman']}')?.toLocal(),
  );

  final String id;
  final String ad;

  /// MOLA yer kimlikleri, sırasıyla.
  final List<String> duraklar;
  final int oy;
  final int yuruyen;

  /// Bu kullanıcı oy vermiş mi.
  final bool oyum;

  /// Bu kullanıcının paylaştığı rota mı.
  final bool benim;

  /// Paylaşıldığı an.
  final DateTime? zaman;

  PaylasilanRota oyuDegistir() => PaylasilanRota(
    id: id,
    ad: ad,
    duraklar: duraklar,
    oy: oyum ? oy - 1 : oy + 1,
    yuruyen: yuruyen,
    oyum: !oyum,
    benim: benim,
    zaman: zaman,
  );
}

/// Alınan paylaşılan rotanın en az yarısı gezilince "yürüdü" sayılır
/// (paylaşana 10 puan; sunucu her yürüyen için bir kez yazar).
bool rotaYurunduMu(List<String> duraklar, bool Function(String) ugradiMi) {
  if (duraklar.length < 2) return false;
  final gezilen = duraklar.where(ugradiMi).length;
  return gezilen * 2 >= duraklar.length;
}

/// Rotanın web bağlantısı (uygulaması olmayan biri de açabilir).
String rotaBaglantisi(String id) =>
    'https://meczupsanat.github.io/mola/r/?id=$id';
