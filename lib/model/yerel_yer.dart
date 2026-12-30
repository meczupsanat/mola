import 'package:latlong2/latlong.dart';

/// Gezginlerin anlattığı, yazılı kaynağı olmayan bir yer.
class YerelYer {
  const YerelYer({
    required this.id,
    required this.ad,
    required this.anlatim,
    required this.konum,
    required this.durum,
    required this.dogrulama,
    this.benim = false,
    this.dogruladim = false,
    this.sehir,
    this.sikayet = 0,
    this.olusturma,
  });

  factory YerelYer.jsondan(Map<String, dynamic> j) => YerelYer(
    id: (j['id'] as num).toInt(),
    ad: '${j['ad'] ?? ''}',
    anlatim: '${j['anlatim'] ?? ''}',
    konum: LatLng(
      (j['enlem'] as num).toDouble(),
      (j['boylam'] as num).toDouble(),
    ),
    durum: '${j['durum'] ?? 'dogrulama'}',
    dogrulama: (j['dogrulama'] as num?)?.toInt() ?? 0,
    benim: j['benim'] == true,
    dogruladim: j['dogruladim'] == true,
    sehir: j['sehir'] as String?,
    sikayet: (j['sikayet'] as num?)?.toInt() ?? 0,
    olusturma: DateTime.tryParse('${j['olusturma']}')?.toLocal(),
  );

  /// Yöneticiye gitmeden önce gereken "Burayı biliyorum" sayısı.
  static const gerekenDogrulama = 3;

  final int id;
  final String ad;
  final String anlatim;
  final LatLng konum;
  final String durum;
  final int dogrulama;
  final bool benim;
  final bool dogruladim;
  final String? sehir;
  final int sikayet;

  /// Paylaşıldığı an; eski sunucu göndermiyorsa null.
  final DateTime? olusturma;

  bool get onaylandi => durum == 'onaylandi';

  /// Bu hesap "Burayı biliyorum" diyebilir mi?
  bool get dogrulanabilir => durum == 'dogrulama' && !benim && !dogruladim;
}
