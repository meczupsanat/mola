import '../dil.dart';

/// Öneri kutusundaki bir öneri (25 Aralık 2026).
class Oneri {
  const Oneri({
    required this.id,
    required this.baslik,
    this.aciklama = '',
    required this.durum,
    required this.bitis,
    this.evet = 0,
    this.hayir = 0,
    this.esik = 50,
    this.oyum = 0,
    this.benim = false,
    this.kararNotu,
  });

  factory Oneri.jsondan(Map<String, dynamic> j) => Oneri(
    id: (j['id'] as num).toInt(),
    baslik: '${j['baslik']}',
    aciklama: '${j['aciklama'] ?? ''}',
    durum: '${j['durum']}',
    bitis: DateTime.parse('${j['oylama_bitis']}'),
    evet: (j['evet'] as num?)?.toInt() ?? 0,
    hayir: (j['hayir'] as num?)?.toInt() ?? 0,
    esik: (j['esik'] as num?)?.toInt() ?? 50,
    oyum: (j['oyum'] as num?)?.toInt() ?? 0,
    benim: j['benim'] == true,
    kararNotu: j['karar_notu'] as String?,
  );

  final int id;
  final String baslik;
  final String aciklama;

  /// oylamada, gecti, gecmedi, yapiliyor, yapildi, yapilmayacak.
  final String durum;
  final DateTime bitis;
  final int evet;
  final int hayir;

  /// Geçmesi için gereken en az oy.
  final int esik;

  /// Bu hesabın oyu: 1, -1 ya da 0.
  final int oyum;
  final bool benim;
  final String? kararNotu;

  int get toplam => evet + hayir;
  bool get oylamada => durum == 'oylamada';

  /// Şu anki oylarla geçer miydi: oy verenlerin üçte ikisi evet ve eşik.
  bool get gecerDurumda => toplam >= esik && 3 * evet >= 2 * toplam;

  int kalanGun(DateTime simdi) {
    final g = bitis.difference(simdi).inHours / 24;
    return g <= 0 ? 0 : g.ceil();
  }

  (String, String) get durumAdi => switch (durum) {
    'oylamada' => ('Oylamada', 'Voting'),
    'gecti' => (
      'Geçti, MOLA ekibi değerlendiriyor',
      'Passed, MOLA team reviewing',
    ),
    'gecmedi' => ('Geçmedi', 'Did not pass'),
    'yapiliyor' => ('Yapılıyor', 'In progress'),
    'yapildi' => ('Yapıldı', 'Done'),
    'yapilmayacak' => ('Yapılmayacak', 'Will not be done'),
    _ => (durum, durum),
  };

  Oneri oyla(int deger) {
    var e = evet, h = hayir;
    if (oyum == 1) e--;
    if (oyum == -1) h--;
    if (deger == 1) e++;
    if (deger == -1) h++;
    return Oneri(
      id: id,
      baslik: baslik,
      aciklama: aciklama,
      durum: durum,
      bitis: bitis,
      evet: e,
      hayir: h,
      esik: esik,
      oyum: deger,
      benim: benim,
      kararNotu: kararNotu,
    );
  }
}

String _kucuk(String s) =>
    s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();

Set<String> _kelimeler(String s) => {
  for (final w in _kucuk(s).split(RegExp(r'[^\p{L}\p{N}]+', unicode: true)))
    if (w.length >= 3) w.length > 5 ? w.substring(0, 5) : w,
};

/// Yazılan başlığa benzeyen öneriler: aynı fikir iki kez açılmasın.
List<Oneri> benzerOneriler(String baslik, List<Oneri> liste, {int en = 3}) {
  final a = _kelimeler(baslik);
  if (a.isEmpty) return const [];
  final puanli = <(Oneri, int)>[
    for (final o in liste)
      if (o.durum != 'gecmedi')
        if (_kelimeler('${o.baslik} ${o.aciklama}').intersection(a).length
            case final n when n > 0)
          (o, n),
  ]..sort((x, y) => y.$2.compareTo(x.$2));
  final enAz = a.length >= 2 ? 2 : 1;
  return [
    for (final (o, n) in puanli)
      if (n >= enAz) o,
  ].take(en).toList();
}

String oneriSatiri(Oneri o, DateTime simdi) => o.oylamada
    ? dil(
        '${o.toplam} oy · en az ${o.esik} gerekli · ${o.kalanGun(simdi)} gün kaldı',
        '${o.toplam} votes · ${o.esik} needed · ${o.kalanGun(simdi)} days left',
      )
    : dil(o.durumAdi.$1, o.durumAdi.$2);
