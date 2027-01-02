import 'dart:convert';

import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/mekan.dart';
import '../servis/mesafe.dart';
import '../servis/sunucu.dart';

// "Ben buradayım, yerini düzelt" (Müslüm, 2 Ocak 2027). Yalnız MOLA'nın kendi
// yerleri düzeltilir: düğme yer sayfasındadır, aramadan gelen kafe ya da
// adresin sayfası yoktur. Onaylanan nokta bir sonraki açılışta uygulanır.

const _anahtar = 'mola.yer_duzeltmeleri';

/// Yer bundan yakın görünüyorsa düzeltilecek bir şey yoktur; bundan uzaksa
/// kullanıcı yerin başında değildir (metre).
const duzeltmeEnAz = 30.0;
const duzeltmeEnCok = 1000.0;

/// Telefonun son gerçek konumu; haritada elle seçilen nokta sayılmaz.
({LatLng yer, DateTime zaman})? sonGercekKonum;

/// [m] haritada yanlış duruyor olabilir mi: kullanıcının on dakikadan yeni
/// konumu yere 30 metreden uzak, 1 kilometreden yakınsa o konum döner.
LatLng? duzeltmeNoktasi(Mekan m, DateTime simdi) {
  final s = sonGercekKonum;
  if (s == null || simdi.difference(s.zaman).inMinutes >= 10) return null;
  final d = metreArasi(s.yer, m.konum);
  return d >= duzeltmeEnAz && d <= duzeltmeEnCok ? s.yer : null;
}

/// Yönetici ekranındaki bir öneri.
class YerDuzeltmesi {
  const YerDuzeltmesi({
    required this.id,
    required this.mekanId,
    required this.mekanAdi,
    required this.yeni,
    required this.eski,
    required this.metre,
    required this.kisi,
  });

  factory YerDuzeltmesi.jsondan(Map<String, dynamic> j) {
    double s(String k) => (j[k] as num).toDouble();
    return YerDuzeltmesi(
      id: (j['id'] as num?)?.toInt() ?? 0,
      mekanId: '${j['mekan_id']}',
      mekanAdi: '${j['mekan_adi'] ?? ''}',
      yeni: LatLng(s('enlem'), s('boylam')),
      eski: LatLng(s('eski_enlem'), s('eski_boylam')),
      metre: (j['metre'] as num?)?.toInt() ?? 0,
      kisi: (j['kisi'] as num?)?.toInt() ?? 1,
    );
  }

  final int id;
  final String mekanId;
  final String mekanAdi;
  final LatLng yeni;
  final LatLng eski;
  final int metre;
  final int kisi;
}

/// Onaylı noktaları yerlere uygular. Yerin noktası sonradan kaynakta da
/// değiştiyse eski öneri uygulanmaz.
List<Mekan> noktalariDuzelt(List<Mekan> yerler, List<YerDuzeltmesi> onayli) {
  final d = {for (final x in onayli) x.mekanId: x};
  if (d.isEmpty) return yerler;
  return [
    for (final m in yerler)
      switch (d[m.id]) {
        final x? when metreArasi(m.konum, x.eski) < duzeltmeEnAz => m.konumla(
          x.yeni,
        ),
        _ => m,
      },
  ];
}

List<YerDuzeltmesi> _coz(String ham) => [
  for (final j in jsonDecode(ham) as List)
    YerDuzeltmesi.jsondan(Map<String, dynamic>.from(j as Map)),
];

/// Açılışta, bir önceki açılışta inen onaylı noktalar uygulanır; internet
/// beklenmez.
Future<List<Mekan>> kayitliNoktalariUygula(List<Mekan> yerler) async {
  try {
    final ham = (await SharedPreferences.getInstance()).getString(_anahtar);
    return ham == null ? yerler : noktalariDuzelt(yerler, _coz(ham));
  } catch (_) {
    return yerler;
  }
}

/// Onaylı noktaları bir sonraki açılış için indirir.
Future<void> onayliNoktalariIndir(Sunucu sunucu) async {
  try {
    if (!await sunucu.hazirla()) return;
    final ham = jsonEncode(await sunucu.onayliYerDuzeltmeleri());
    _coz(ham);
    await (await SharedPreferences.getInstance()).setString(_anahtar, ham);
  } catch (_) {
    // İnternet yok ya da sunucu eski: eldeki noktalar kalır.
  }
}
