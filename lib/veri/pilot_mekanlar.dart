import 'package:latlong2/latlong.dart';

import '../model/mekan.dart';
import 'mekanlar/gaziantep.dart';
import 'mekanlar/istanbul_hatti.dart';
import 'mekanlar/mersin.dart';
import 'mekanlar/tarihi_yarimada.dart';
import 'ornek_mekanlar.dart';

export 'mekanlar/gaziantep.dart';
export 'mekanlar/istanbul_hatti.dart';
export 'mekanlar/mersin.dart';
export 'mekanlar/tarihi_yarimada.dart';

// Pilot bölgelerin yerleri şehir şehir lib/veri/mekanlar/ altında, elle
// tutuluyor. Her yer kaynak alanındaki sayfalara dayanır; tarihî ve kültürel
// yerler kendiliğinden girer, işletmeler Kültür Kriteri'nden geçer.

/// Haritada görünen bütün pilot yerleri.
final List<Mekan> pilotMekanlar = [
  ...ornekMekanlar,
  ...gaziantepEkleri,
  ...tarihiYarimadaMekanlari,
  ...mersinMekanlari,
  ...istanbulHattiMekanlari,
];

/// Kriterden 6-7 alıp henüz karar verilmemiş yerler; haritaya girmez.
class ElleBakilacak {
  const ElleBakilacak({
    required this.id,
    required this.ad,
    required this.konum,
    required this.neden,
  });

  final String id;
  final String ad;
  final LatLng konum;
  final String neden;
}

const List<ElleBakilacak> elleBakilacaklar = [];
