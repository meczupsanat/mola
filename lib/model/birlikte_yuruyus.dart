/// Birlikte yürüyüş (25 Aralık 2026): bir saat, bir MOLA yerinde buluşma.
class BirlikteYuruyus {
  const BirlikteYuruyus({
    required this.id,
    required this.mekanId,
    required this.mekanAdi,
    required this.zaman,
    this.rota,
    this.rotaAdi,
    this.not = '',
    this.katilimci = 0,
    this.katildim = false,
    this.benim = false,
    this.olusturma,
  });

  factory BirlikteYuruyus.jsondan(Map<String, dynamic> j) => BirlikteYuruyus(
    id: (j['id'] as num).toInt(),
    mekanId: '${j['mekan_id']}',
    mekanAdi: '${j['mekan_adi']}',
    zaman: DateTime.parse('${j['zaman']}').toLocal(),
    rota: j['rota'] as String?,
    rotaAdi: j['rota_adi'] as String?,
    not: '${j['not'] ?? ''}',
    katilimci: (j['katilimci'] as num?)?.toInt() ?? 0,
    katildim: j['katildim'] == true,
    benim: j['benim'] == true,
    olusturma: DateTime.tryParse('${j['olusturma']}')?.toLocal(),
  );

  final int id;
  final String mekanId;
  final String mekanAdi;

  /// Buluşma saati.
  final DateTime zaman;
  final String? rota;
  final String? rotaAdi;
  final String not;
  final int katilimci;
  final bool katildim;
  final bool benim;

  /// Paylaşıldığı an; eski sunucu göndermiyorsa null.
  final DateTime? olusturma;

  BirlikteYuruyus katilimDegistir() => BirlikteYuruyus(
    id: id,
    mekanId: mekanId,
    mekanAdi: mekanAdi,
    zaman: zaman,
    rota: rota,
    rotaAdi: rotaAdi,
    not: not,
    katilimci: katilimci + (katildim ? -1 : 1),
    katildim: !katildim,
    benim: benim,
    olusturma: olusturma,
  );
}
