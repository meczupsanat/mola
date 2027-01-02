import 'package:latlong2/latlong.dart';

import '../model/mekan.dart';
import 'mekanlar/bati_kiyisi.dart';
import 'mekanlar/gaziantep.dart';
import 'mekanlar/istanbul_hatti.dart';
import 'mekanlar/istanbul_koklu.dart';
import 'mekanlar/istanbul_lezzet.dart';
import 'mekanlar/istanbul_simge.dart';
import 'mekanlar/lezzet_2027.dart';
import 'mekanlar/mersin.dart';
import 'mekanlar/mersin_il.dart';
import 'mekanlar/osm.dart';
import 'mekanlar/osm_dogu.dart';
import 'mekanlar/tarihi_yarimada.dart';
import 'mekanlar/yemek.dart';
import 'ornek_mekanlar.dart';

export 'mekanlar/gaziantep.dart';
export 'mekanlar/istanbul_hatti.dart';
export 'mekanlar/mersin.dart';
export 'mekanlar/mersin_il.dart';
export 'mekanlar/osm.dart' show osmMekanlari;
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
  ...mersinIlMekanlari,
  ...istanbulHattiMekanlari,
  // OpenStreetMap'ten toplu çekilip ölçülerden geçenler (18 Aralık 2026).
  ...osmMekanlari,
  // İstanbul'un doğusu, kuzeyi ve Adalar (31 Aralık 2026).
  ...osmDoguMekanlari,
  // Belediye sosyal tesisleri (27 Aralık 2026).
  ...yemekMekanlari,
  // Köklü lokanta, şekerci ve kahveler (31 Aralık 2026).
  ...kokluLezzetler,
  ...degerliLezzetler,
  ...lezzet2027,
  ...simgeYerler,
  // Silivri'den Avcılar'a yeni yerler (2 Ocak 2027).
  ...batiKiyisiMekanlari,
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

final List<ElleBakilacak> elleBakilacaklar = [
  for (final e in osmElleBakilacaklar)
    ElleBakilacak(id: e.id, ad: e.ad, konum: e.konum, neden: e.neden),
];
