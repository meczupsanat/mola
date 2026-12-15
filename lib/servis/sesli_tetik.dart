import 'package:latlong2/latlong.dart';

import '../model/mekan.dart';
import 'mesafe.dart';

/// Yürürken bir mekânın [yaricapMetre] çevresine girildiğini bulur.
///
/// Her mekân, içeri girildiğinde bir kez tetiklenir. Konum hassasiyeti
/// sınırda gidip gelince aynı sesin tekrar tekrar başlamaması için çıkış,
/// yarıçapın [cikisPayiMetre] kadar dışına çıkınca sayılır.
class SesliTetik {
  SesliTetik({this.yaricapMetre = 50, this.cikisPayiMetre = 15});

  final double yaricapMetre;
  final double cikisPayiMetre;
  final Set<String> _icerde = {};

  /// Yeni konumla çağrılır; bu adımda yeni girilen mekânları döndürür.
  List<Mekan> guncelle(LatLng konum, List<Mekan> mekanlar) {
    final yeniGirilen = <Mekan>[];
    for (final m in mekanlar) {
      final d = metreArasi(konum, m.konum);
      final icerdeydi = _icerde.contains(m.id);
      if (!icerdeydi && d <= yaricapMetre) {
        _icerde.add(m.id);
        yeniGirilen.add(m);
      } else if (icerdeydi && d > yaricapMetre + cikisPayiMetre) {
        _icerde.remove(m.id);
      }
    }
    return yeniGirilen;
  }

  bool icerdeMi(String mekanId) => _icerde.contains(mekanId);
}
