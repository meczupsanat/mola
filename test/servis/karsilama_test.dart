import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/servis/karsilama.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  final kale = pilotMekanlar.firstWhere((m) => m.id == 'gaziantep-kalesi');
  final bayazhan = pilotMekanlar.firstWhere(
    (m) => m.id == 'bayazhan-kent-muzesi',
  );
  const buyukcekmece = LatLng(41.0207, 28.5856);

  test('radardaki yerlerin şehrine gelince bir kez karşılar', () async {
    final k = Karsilama(depo: BellekKarsilamaDeposu());
    await k.yukle();
    final radar = {kale.id, bayazhan.id};
    // Büyükçekmece İstanbul kapsamında; orada radar yeri yok.
    expect(
      k.sehreGelis(istanbul, pilotMekanlar, radar: radar, ugranan: {}),
      isEmpty,
    );
    final gelis = k.sehreGelis(
      gaziantep,
      pilotMekanlar,
      radar: radar,
      ugranan: {bayazhan.id},
    );
    expect(gelis.map((m) => m.id), [kale.id]);
    // Şehirde kaldıkça tekrar etmez.
    expect(
      k.sehreGelis(gaziantep, pilotMekanlar, radar: radar, ugranan: {}),
      isEmpty,
    );
    expect(istanbul.iceriyorMu(buyukcekmece), isTrue);
  });

  test('şehir kaydı uygulama yeniden açılınca da korunur', () async {
    final depo = BellekKarsilamaDeposu();
    final a = Karsilama(depo: depo);
    await a.yukle();
    a.sehreGelis(gaziantep, pilotMekanlar, radar: {kale.id}, ugranan: {});
    final b = Karsilama(depo: depo);
    await b.yukle();
    expect(
      b.sehreGelis(gaziantep, pilotMekanlar, radar: {kale.id}, ugranan: {}),
      isEmpty,
    );
    // Şehirden çıkıp dönünce yeniden karşılar.
    b.sehreGelis(null, pilotMekanlar, radar: {kale.id}, ugranan: {});
    expect(
      b.sehreGelis(gaziantep, pilotMekanlar, radar: {kale.id}, ugranan: {}),
      hasLength(1),
    );
  });

  test('bir ay sonra favori yerin semtine dönünce hatırlatır', () async {
    final k = Karsilama();
    await k.yukle();
    var simdi = DateTime(2026, 3, 1, 12);
    final yakin = LatLng(kale.konum.latitude - 0.004, kale.konum.longitude);
    // İlk gelişte yalnız kaydedilir.
    expect(k.mudavim(yakin, [kale], simdi), isEmpty);
    simdi = simdi.add(const Duration(days: 29));
    expect(k.mudavim(yakin, [kale], simdi), isEmpty);
    simdi = simdi.add(const Duration(days: 30));
    expect(k.mudavim(yakin, [kale], simdi).single.id, kale.id);
    // Hemen ardından tekrar etmez.
    simdi = simdi.add(const Duration(hours: 2));
    expect(k.mudavim(yakin, [kale], simdi), isEmpty);
    // Semtin dışında hiç sayılmaz.
    expect(k.mudavim(buyukcekmece, [kale], simdi), isEmpty);
    expect(mudavimCumlesi(kale, 450), contains('Uzun zamandır uğramadın'));
  });

  test('şehre gelince o şehirdeki sevilen yerler de bulunur', () async {
    final k = Karsilama(depo: BellekKarsilamaDeposu());
    await k.yukle();
    final gidecek = k.sehreGelis(
      gaziantep,
      pilotMekanlar,
      radar: const {},
      ugranan: const {},
      sevilen: {kale.id, bayazhan.id},
    );
    expect(gidecek, isEmpty);
    expect(k.gelistekiSevilenler.map((m) => m.id).toSet(), {
      kale.id,
      bayazhan.id,
    });
    // Aynı şehirde kaldıkça tekrar bildirilmez.
    k.sehreGelis(
      gaziantep,
      pilotMekanlar,
      radar: const {},
      ugranan: const {},
      sevilen: {kale.id},
    );
    expect(k.gelistekiSevilenler, isEmpty);
  });

  test('sevilen yerlerin cümlesi adları ve kalanı sayar', () {
    expect(sevdiklerCumlesi([kale, bayazhan]), contains(' ve '));
    expect(sevdiklerCumlesi([kale, bayazhan, kale]), contains('1 yer daha'));
  });
}
