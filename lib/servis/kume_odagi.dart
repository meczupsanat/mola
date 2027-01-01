import 'dart:ui';

import 'package:flutter/widgets.dart' show EdgeInsets;
import 'package:latlong2/latlong.dart';

import '../harita/gorunen_alan.dart';
import '../harita/kamera_boslugu.dart';
import 'kumeleme.dart';
import 'mesafe.dart';
import 'yol_sade.dart';

/// Bu kadar yere kadar grubun hepsi ekrana sığdırılır.
const kumeSigdirmaSiniri = 12;

/// Kümeye dokununca ekrana sığdırılacak yerler.
///
/// Küçük grubun hepsi sığdırılır ("Yavuzeli · 5 yer"); kalabalık grup da
/// sığınca dağılıyorsa öyle. Dağılmıyorsa yaklaşma boşa gider: Şahinbey'in
/// 148 yeri bütün ilçeye yayıldığı için her dokunuşta harita biraz
/// yaklaşıyor, pin aynı kalıyor, Gaziantep Kalesi'ne yedi dokunuşla
/// varılıyordu (Müslüm, 1 Ocak 2027). Orada harita doğrudan pindeki yerin
/// çevresine, yanındakilerden ayrıldığı en geniş ölçeğe iner. [uyeler] önem
/// sırasıyladır, ilki pindeki yerdir.
List<T> kumeOdagi<T>(
  List<T> uyeler,
  LatLng Function(T) konum,
  (String?, String?)? Function(T) semt,
  Size ekran,
  EdgeInsets bosluk,
) {
  if (uyeler.length <= kumeSigdirmaSiniri) return uyeler;
  final bas = uyeler.first;

  /// [l] sığdırılınca pindeki yerin yanında kalanlar ve ekrandaki pinler.
  ({int kalan, int pin}) bak(List<T> l) {
    final k = sigdirmaKamerasi(kutuKoseleri(l.map(konum)), ekran, bosluk);
    if (k == null) return (kalan: 1, pin: 1);
    final kumeler = semtleKumele<T>(
      uyeler,
      konum,
      semt,
      yakinlik: k.yakinlik,
      pikselEsigi: kumeEsigi(k.yakinlik),
    );
    final alan = GorunenAlan(
      merkez: k.merkez,
      yakinlik: k.yakinlik,
      ekran: ekran,
    );
    return (
      kalan: kumeler.firstWhere((k) => k.uyeler.contains(bas)).uyeler.length,
      pin: kumeler.where((k) => alan.iceriyorMu(konum(k.bas))).length,
    );
  }

  if (bak(uyeler).kalan <= uyeler.length ~/ 3) return uyeler;
  final yakindan = [
    for (final u in uyeler) (u, metreArasi(konum(bas), konum(u))),
  ]..sort((a, b) => a.$2.compareTo(b.$2));
  var l = [for (final y in yakindan) y.$1];
  List<T>? sonuc;
  var sinir = 8;
  while (l.length > 2) {
    l = l.sublist(0, (l.length * 0.8).floor());
    final b = bak(l);
    if (b.kalan > sinir) continue;
    // Yerleri seyrek ilçede (ör. Erdemli) tek pinin dibine inilmez.
    if (sonuc != null && b.pin < 5) break;
    sonuc = l;
    if (b.kalan <= 2) break;
    sinir = b.kalan <= 4 ? 2 : 4;
  }
  return sonuc ?? l;
}

/// Yerler en yakın ölçekte de üst üste mi kalıyor (ör. kale ve içindeki
/// müze)? Öyleyse yaklaşmak boşunadır, seçim listesi hemen açılır.
bool ayrilmazMi(List<LatLng> uyeler) =>
    kumele(uyeler, (p) => p, yakinlik: 17).length == 1;
