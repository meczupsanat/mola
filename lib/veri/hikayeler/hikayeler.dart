import '../../model/uzun_hikaye.dart';
import 'gaziantep.dart';
import 'istanbul_hatti.dart';
import 'istanbul_simge.dart';
import 'mersin.dart';
import 'mersin_il.dart';
import 'osm.dart';
import 'tarihi_yarimada.dart';

/// Yer kimliğine göre uzun hikâyeler. Olmayan yerde kısa hikâye okunur.
const Map<String, UzunHikaye> uzunHikayeler = {
  ...gaziantepHikayeleri,
  ...tarihiYarimadaHikayeleri,
  ...istanbulHattiHikayeleri,
  ...istanbulSimgeHikayeleri,
  ...mersinHikayeleri,
  ...mersinIlHikayeleri,
  ...osmHikayeleri,
};
