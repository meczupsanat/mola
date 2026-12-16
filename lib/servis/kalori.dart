/// Yürüyüşten yakılan enerjinin kaba tahmini.
///
/// 2024 Yetişkin Fiziksel Aktivite Kompendiyumu, kod 17190: düz ve sert
/// zeminde orta tempolu yürüyüş (saatte 4,5-5,5 km) 3,8 MET. Kalori =
/// MET x kilo x saat. Keşif yürüyüşü saatte yaklaşık 5 km sayılır.
/// Bu bir tahmindir; tempo, yokuş ve kişiye göre değişir.
const double yuruyusMet = 3.8;
const double yuruyusHiziKm = 5;
const double ortalamaKilo = 70;

const kaloriKaynagi =
    '2024 Yetişkin Fiziksel Aktivite Kompendiyumu, kod 17190 '
    '(orta tempolu yürüyüş, 3,8 MET)';
const kaloriKaynagiEn =
    '2024 Adult Compendium of Physical Activities, code 17190 '
    '(moderate-pace walking, 3.8 METs)';

int yakilanKalori(double metre, {double? kilo}) {
  if (metre <= 0) return 0;
  final saat = metre / 1000 / yuruyusHiziKm;
  return (yuruyusMet * (kilo ?? ortalamaKilo) * saat).round();
}
