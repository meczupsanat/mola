import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

import '../dil.dart';
import '../durum/semt_sayfalari.dart';
import '../model/mekan.dart';
import '../veri/semtler.dart';
import 'mesafe.dart';

/// Sürüklen: belli bir yer yerine bir yön önerisi. Etraftaki gezilmemiş
/// yerler sekiz yöne ayrılır, en kalabalık yön seçilir.
class YonOnerisi {
  const YonOnerisi({
    required this.yon,
    required this.ad,
    required this.yerler,
    required this.dakika,
  });

  /// 0 kuzey, 1 kuzeydoğu, ... 7 kuzeybatı.
  final int yon;

  /// O yöndeki semtin adı; bulunamazsa null, cümle yön adıyla kurulur.
  final String? ad;

  /// O yöndeki yerler, yakından uzağa.
  final List<Mekan> yerler;

  /// En uzak yere yürüme süresi (dk).
  final int dakika;
}

/// Yön önerisinde aranan en yakın ve en uzak yer.
const double suruklenEnYakin = 150;
const double suruklenEnUzak = 1500;

/// Bir yön önerisi için o yönde en az bu kadar yer olmalı.
const int suruklenEnAz = 2;

/// [k]'dan [hedef]e pusula açısı (derece, kuzey 0, saat yönünde).
double pusulaAcisi(LatLng k, LatLng hedef) {
  final f1 = k.latitudeInRad, f2 = hedef.latitudeInRad;
  final dl = hedef.longitudeInRad - k.longitudeInRad;
  final y = math.sin(dl) * math.cos(f2);
  final x =
      math.cos(f1) * math.sin(f2) - math.sin(f1) * math.cos(f2) * math.cos(dl);
  return (math.atan2(y, x) * 180 / math.pi + 360) % 360;
}

/// Açının sekiz yönden hangisine düştüğü.
int yonDilimi(double aci) => ((aci + 22.5) % 360 ~/ 45);

YonOnerisi? yonOnerisi(
  LatLng k,
  Iterable<Mekan> mekanlar, {
  Set<String> ugranan = const {},
  Set<String> istenmeyen = const {},
  DateTime? simdi,
  Map<String, (String?, String?)> semtler = yerSemtleri,
}) {
  final dilimler = List.generate(8, (_) => <(Mekan, double)>[]);
  Mekan? enYakinYer;
  var enYakin = double.infinity;
  for (final m in mekanlar) {
    final d = metreArasi(k, m.konum);
    if (d < enYakin) {
      enYakin = d;
      enYakinYer = m;
    }
    if (m.kapali || ugranan.contains(m.id) || istenmeyen.contains(m.id)) {
      continue;
    }
    if (simdi != null && !m.onerilirMi(simdi)) continue;
    if (d < suruklenEnYakin || d > suruklenEnUzak) continue;
    dilimler[yonDilimi(pusulaAcisi(k, m.konum))].add((m, d));
  }
  var secilen = -1;
  for (var i = 0; i < 8; i++) {
    final n = dilimler[i].length;
    if (n < suruklenEnAz) continue;
    if (secilen < 0 || n > dilimler[secilen].length) secilen = i;
  }
  if (secilen < 0) return null;
  final yerler = dilimler[secilen]..sort((a, b) => a.$2.compareTo(b.$2));
  // Bulunulan semt dışındaki en sık semt, yönün adı olur.
  final buradaki = enYakinYer == null ? null : semtler[enYakinYer.id]?.$1;
  final sayilar = <String, int>{};
  for (final (m, _) in yerler) {
    final s = semtler[m.id]?.$1;
    if (s == null || s == buradaki) continue;
    sayilar[s] = (sayilar[s] ?? 0) + 1;
  }
  String? ad;
  if (sayilar.isNotEmpty) {
    final enSik = sayilar.entries.reduce((a, b) => b.value > a.value ? b : a);
    ad = semtAdi(enSik.key);
  }
  return YonOnerisi(
    yon: secilen,
    ad: ad,
    yerler: [for (final (m, _) in yerler) m],
    dakika: yuruyusDakikasi(yerler.last.$2),
  );
}

/// "kuzeye", "güneydoğuya" gibi.
String yonYazisi(int yon) => dil(
  const [
    'kuzeye',
    'kuzeydoğuya',
    'doğuya',
    'güneydoğuya',
    'güneye',
    'güneybatıya',
    'batıya',
    'kuzeybatıya',
  ][yon],
  const [
    'north',
    'north-east',
    'east',
    'south-east',
    'south',
    'south-west',
    'west',
    'north-west',
  ][yon],
);

/// Yön önerisinin cümlesi.
String yonCumlesi(YonOnerisi o) {
  final n = o.yerler.length;
  final ad = o.ad;
  if (ad != null) {
    return dil(
      'Bugün bir yer seçmek yerine $ad yönüne yürü; ${o.dakika} dakikada '
          '$n MOLA yerinin önünden geçeceksin.',
      'Instead of picking a place today, walk towards $ad; in ${o.dakika} '
          'minutes you will pass $n MOLA places.',
    );
  }
  return dil(
    'Bugün bir yer seçmek yerine ${yonYazisi(o.yon)} doğru yürü; '
        '${o.dakika} dakikada $n MOLA yerinin önünden geçeceksin.',
    'Instead of picking a place today, head ${yonYazisi(o.yon)}; in '
        '${o.dakika} minutes you will pass $n MOLA places.',
  );
}
