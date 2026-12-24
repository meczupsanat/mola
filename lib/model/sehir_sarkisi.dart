/// Şehrin şarkısı için gönderilen bir kayıt.
class SehirSarkisi {
  const SehirSarkisi({
    required this.id,
    required this.eserAdi,
    required this.gorunenAd,
    required this.ozgun,
    required this.yol,
    this.oy = 0,
    this.oyladim = false,
    this.benim = false,
    this.sehir,
    this.durum = 'oylamada',
    this.telif = 0,
  });

  factory SehirSarkisi.jsondan(Map<String, dynamic> j) => SehirSarkisi(
    id: (j['id'] as num).toInt(),
    eserAdi: '${j['eser_adi'] ?? ''}',
    gorunenAd: '${j['gorunen_ad'] ?? ''}',
    ozgun: j['tur'] == 'ozgun',
    yol: '${j['yol']}',
    oy: (j['oy'] as num?)?.toInt() ?? 0,
    oyladim: j['oyladim'] == true,
    benim: j['benim'] == true,
    sehir: j['sehir'] as String?,
    durum: '${j['durum'] ?? 'oylamada'}',
    telif: (j['telif'] as num?)?.toInt() ?? 0,
  );

  final int id;
  final String eserAdi;
  final String gorunenAd;
  final bool ozgun;
  final String yol;
  final int oy;
  final bool oyladim;
  final bool benim;
  final String? sehir;
  final String durum;
  final int telif;

  SehirSarkisi oyuDegistir(bool v) => SehirSarkisi(
    id: id,
    eserAdi: eserAdi,
    gorunenAd: gorunenAd,
    ozgun: ozgun,
    yol: yol,
    oy: oy + (v == oyladim ? 0 : (v ? 1 : -1)),
    oyladim: v,
    benim: benim,
    sehir: sehir,
    durum: durum,
    telif: telif,
  );
}
