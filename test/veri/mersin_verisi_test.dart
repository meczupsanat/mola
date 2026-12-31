import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/model/calisma_saatleri.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/veri/calisma_saatleri.dart';
import 'package:mola/veri/mekan_fotograflari.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/veri/ucret_ekleri.dart';

Mekan _yer(String id) => pilotMekanlar.firstWhere((m) => m.id == id);

Acik? _durum(String id, DateTime turkiyeSaati) => calismaSaatleri[id]
    ?.durum(turkiyeSaati.subtract(const Duration(hours: 3)))
    ?.acik;

void main() {
  test('Mersin müzelerinde kış ve yaz kapanışı ayrı', () {
    // Kış, çarşamba 17.30: Narlıkuyu 16.45'te kapanmış olur.
    final kisAksam = DateTime.utc(2026, 12, 30, 17, 30);
    expect(_durum('narlikuyu-mozaik-muzesi', kisAksam), Acik.kapali);
    // Pazartesi de açık.
    expect(
      _durum('narlikuyu-mozaik-muzesi', DateTime.utc(2026, 12, 28, 12)),
      Acik.acik,
    );
    // Yaz akşamı Cennet ve Cehennem 20.45'e kadar açık.
    expect(
      _durum('cennet-cehennem-obruklari', DateTime.utc(2027, 7, 14, 19)),
      Acik.acik,
    );
    expect(_durum('cennet-cehennem-obruklari', kisAksam), Acik.kapali);
  });

  test('resmî kaynakların çeliştiği yerde Google kaydı esas alınır', () {
    final s = calismaSaatleri['mersin-ataturk-evi']!;
    expect(s.kaynak, 'Google Haritalar');
    expect(s.kis.containsKey(DateTime.sunday), isFalse);
  });

  test('ücretli Mersin müzelerinde ücret yazıyor', () {
    for (final id in ['kiz-kalesi-mersin', 'mamure-kalesi', 'tarsus-muzesi']) {
      expect(ucretEkleri[id]?.$1, contains('200 TL'), reason: id);
    }
  });

  test('Olba kendi tiyatrosunun yanında, Uzuncaburç\'ta değil', () {
    const tiyatro = LatLng(36.584649, 33.96493);
    expect(
      const Distance()(_yer('olba-antik-kenti').konum, tiyatro),
      lessThan(300),
    );
    expect(gomuluFotograflar['olba-antik-kenti'], isNull);
  });

  test('Cemilli Kalesi haritada bir kez var', () {
    final cemilli = pilotMekanlar.where(
      (m) =>
          m.ad.contains('Cemilli Kalesi') || m.ozet.contains('Cemilli Kalesi'),
    );
    expect(cemilli, hasLength(1));
  });
}
