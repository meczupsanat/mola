import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// Sahne sayfasındaki "Bu akşam" bilgisi (Müslüm, 23 Aralık 2026: resmî
/// tiyatro programlarından, bilet sitelerinden değil).
///
/// Program her sabah GitHub'daki bir iş tarafından resmî sitelerden çekilip
/// depodaki `gosteriler` dalına konur; uygulama o dosyayı okur.

/// MOLA yeri -> resmî programdaki sahne. Şimdilik İBB Şehir Tiyatroları.
const sahneKaynaklari = <String, String>{
  'osm-w59595672': 'harbiye-muhsin-ertugrul-sahnesi',
  'osm-w1039501845': 'harbiye-cemil-topuzlu-acikhava-tiyatrosu',
  'osm-w314677393': 'fatih-resat-nuri-sahnesi',
  'osm-w286321642': 'muze-gazhane-prof-dr-sevda-sener-sahnesi',
  // Devlet Tiyatroları (dt- önekli, genel program verisinden)
  'ataturk-kultur-merkezi': 'dt-akm-tiyatro-salonu',
  'dt-mecidiyekoy-sahneleri': 'dt-mecidiyekoy-buyuk-sahne',
  'cennet-kultur-sanat-merkezi': 'dt-kucukcekmece-cksm',
  'mustafa-saffet-kultur-merkezi':
      'dt-atasehir-mustafa-saffet-kultur-merkezi-halit-akcatepe-sahnesi',
  'inal-aydinoglu-kultur-merkezi':
      'dt-atasehir-inal-aydinoglu-kultur-merkezi-sener-sen-sahnesi',
  'aksemsettin-kultur-merkezi': 'dt-aksemsettin-kultur-merkezi',
  'nurettin-topcu-kultur-merkezi':
      'dt-bahcelievler-belediyesi-nurettin-topcu-kultur-merkezi',
  // Gaziantep Büyükşehir Şehir Tiyatrosu (gbb- önekli, belediye etkinlik sayfası)
  'osm-n1654249476': 'gbb-onat-kutlar',
};

/// Gazhane'de iki sahne var; ikisinin programı birlikte gösterilir.
const _ekSahneler = <String, List<String>>{
  'osm-w286321642': ['muze-gazhane-meydan-sahne'],
  'dt-mecidiyekoy-sahneleri': ['dt-mecidiyekoy-studyo-sahne'],
};

const programAdresi =
    'https://raw.githubusercontent.com/meczupsanat/mola/gosteriler/gosteriler.json';

class Gosteri {
  const Gosteri({
    required this.zaman,
    required this.oyun,
    this.tukendi = false,
  });

  final DateTime zaman;
  final String oyun;
  final bool tukendi;
}

class SahneProgrami {
  const SahneProgrami({
    required this.ad,
    required this.adres,
    required this.gosteriler,
    required this.kaynak,
  });

  final String ad;
  final String adres;
  final List<Gosteri> gosteriler;
  final String kaynak;
}

/// Program JSON'ını çözer: sahne -> program.
Map<String, SahneProgrami> programiCoz(String metin) {
  final j = jsonDecode(metin);
  if (j is! Map) return const {};
  final kaynak = '${j['kaynak'] ?? ''}';
  final sonuc = <String, SahneProgrami>{};
  for (final e in ((j['sahneler'] as Map?) ?? const {}).entries) {
    final s = e.value;
    if (s is! Map) continue;
    final g = <Gosteri>[];
    for (final x in (s['gosteriler'] as List?) ?? const []) {
      if (x is! Map) continue;
      final t = DateTime.tryParse('${x['tarih']}T${x['saat']}:00');
      if (t == null) continue;
      g.add(
        Gosteri(
          zaman: t,
          oyun: '${x['oyun'] ?? ''}',
          tukendi: x['tukendi'] == true,
        ),
      );
    }
    sonuc['${e.key}'] = SahneProgrami(
      ad: '${s['ad'] ?? e.key}',
      adres: '${s['adres'] ?? ''}',
      gosteriler: g,
      kaynak: '${s['kaynak'] ?? kaynak}',
    );
  }
  return sonuc;
}

/// Bir MOLA yerinin bugünden sonraki gösterileri, saat sırasıyla.
List<Gosteri> yerinGosterileri(
  String mekanId,
  Map<String, SahneProgrami> program,
  DateTime simdi,
) {
  final sluglar = [?sahneKaynaklari[mekanId], ...?_ekSahneler[mekanId]];
  // Başlamış gösteri bir saat boyunca "şu an" sayılır, sonra düşer.
  final esik = simdi.subtract(const Duration(hours: 1));
  return [
    for (final s in sluglar)
      for (final g in program[s]?.gosteriler ?? const <Gosteri>[])
        if (g.zaman.isAfter(esik)) g,
  ]..sort((a, b) => a.zaman.compareTo(b.zaman));
}

/// Yerin resmî program sayfası; yoksa null.
String? yerinProgramAdresi(String mekanId, Map<String, SahneProgrami> p) =>
    p[sahneKaynaklari[mekanId]]?.adres;

/// Uygulamanın okuduğu program; günde bir kez yenilenir.
final gosteriProgrami = ValueNotifier<Map<String, SahneProgrami>>(const {});
DateTime? _sonOkuma;

Future<void> gosteriPrograminiYenile({
  http.Client? istemci,
  DateTime Function() saat = DateTime.now,
}) async {
  final simdi = saat();
  if (_sonOkuma != null &&
      simdi.difference(_sonOkuma!) < const Duration(hours: 6)) {
    return;
  }
  _sonOkuma = simdi;
  try {
    final c = istemci ?? http.Client();
    final y = await c
        .get(Uri.parse(programAdresi))
        .timeout(const Duration(seconds: 15));
    if (y.statusCode != 200) return;
    gosteriProgrami.value = programiCoz(utf8.decode(y.bodyBytes));
  } catch (_) {
    _sonOkuma = null;
  }
}
