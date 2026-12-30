/// Yöneticinin onay ekranında baktığı, şikâyet edilmiş bir içerik.
class SikayetEdilen {
  const SikayetEdilen({
    required this.tur,
    required this.id,
    required this.baslik,
    this.sehir = '',
    this.metin = '',
    this.sikayet = 0,
    this.gizli = false,
  });

  factory SikayetEdilen.jsondan(Map<String, dynamic> j) => SikayetEdilen(
    tur: '${j['tur'] ?? ''}',
    id: '${j['id'] ?? ''}',
    baslik: '${j['baslik'] ?? ''}',
    sehir: '${j['sehir'] ?? ''}',
    metin: '${j['metin'] ?? ''}',
    sikayet: (j['sikayet'] as num?)?.toInt() ?? 0,
    gizli: j['gizli'] == true,
  );

  /// rota, yuruyus, yer, sarki ya da not.
  final String tur;
  final String id;
  final String baslik;
  final String sehir;
  final String metin;
  final int sikayet;

  /// Şikâyetle kendiliğinden gizlendi mi.
  final bool gizli;
}

/// Yayın korumasının durumu; yalnız yönetici görür.
class KorumaDurumu {
  const KorumaDurumu({this.yayinda = false, this.kodUzun = true});

  factory KorumaDurumu.jsondan(Map<String, dynamic> j) => KorumaDurumu(
    yayinda: j['yayinda'] == true,
    kodUzun: j['kod_uzun'] != false,
  );

  final bool yayinda;
  final bool kodUzun;
}
