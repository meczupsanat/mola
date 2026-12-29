import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/dil.dart';
import 'package:mola/model/hizmet.dart';
import 'package:mola/servis/mesafe.dart';

const _merkez = LatLng(41.0086, 28.9802);

const _tuvalet = HizmetNoktasi(
  id: 't1',
  tur: HizmetTuru.tuvalet,
  alt: 'tuvalet',
  ad: '',
  konum: LatLng(41.0090, 28.9806),
  ucretli: true,
  tekerlekli: 'yes',
  bebekBakim: true,
);
const _uzakTuvalet = HizmetNoktasi(
  id: 't2',
  tur: HizmetTuru.tuvalet,
  alt: 'tuvalet',
  ad: '',
  konum: LatLng(41.03, 29.02),
);
const _otogar = HizmetNoktasi(
  id: 'o1',
  tur: HizmetTuru.ulasim,
  alt: 'otogar',
  ad: 'Harem Otogarı',
  konum: LatLng(41.0100, 28.9820),
);

List<HizmetNoktasi> _gor({
  double yakinlik = 16,
  Set<HizmetTuru> secili = const {},
  List<LatLng> rota = const [],
}) => gorunenHizmetler(
  const [_tuvalet, _uzakTuvalet, _otogar],
  merkez: _merkez,
  yaricapMetre: 1000,
  yakinlik: yakinlik,
  secili: secili,
  rota: rota,
  metre: metreArasi,
);

void main() {
  test('çip seçili değilken tuvalet gösterilmez, ulaşım yakında görünür', () {
    expect(_gor().map((h) => h.id), ['o1']);
  });

  test('uzaktan bakarken ulaşım da gizlenir', () {
    expect(_gor(yakinlik: 13), isEmpty);
  });

  test('rotanın yanındaki tuvalet görünür, uzaktaki görünmez', () {
    final ids = _gor(rota: const [LatLng(41.0089, 28.9805)]).map((h) => h.id);
    expect(ids, containsAll(['t1', 'o1']));
    expect(ids, isNot(contains('t2')));
  });

  test('Tümü seçiliyken şarj noktaları uzaktan bakınca da görünür', () {
    const sarj = HizmetNoktasi(
      id: 's1',
      tur: HizmetTuru.sarj,
      alt: 'sarj',
      ad: 'Şarj',
      konum: LatLng(41.0085, 28.9800),
    );
    final ids = gorunenHizmetler(
      const [sarj, _otogar],
      merkez: _merkez,
      yaricapMetre: 1000,
      yakinlik: 12,
      metre: metreArasi,
    ).map((h) => h.id);
    expect(ids, ['s1']);
  });

  test('birden fazla hizmet seçilebilir', () {
    expect(
      _gor(
        yakinlik: 12,
        secili: {HizmetTuru.tuvalet, HizmetTuru.ulasim},
      ).map((h) => h.id),
      containsAll(['t1', 'o1']),
    );
  });

  test('Tuvalet çipi seçilince yalnız çevredeki tuvaletler görünür', () {
    expect(_gor(yakinlik: 12, secili: {HizmetTuru.tuvalet}).map((h) => h.id), [
      't1',
    ]);
  });

  test('pencerede yalnız bilinen bilgiler yazar', () {
    expect(_tuvalet.gorunenAd, 'Umumi tuvalet');
    expect(_tuvalet.bilgiler, [
      'Ücretli',
      'Tekerlekli sandalyeye uygun',
      'Bebek bakım yeri var',
    ]);
    expect(_uzakTuvalet.bilgiler, ['Ücret bilgisi yok']);
    expect(_otogar.bilgiler, isEmpty);
  });

  test('yol boyunca oturacak yer ve tuvalet sayılır', () {
    const yol = [LatLng(41.0080, 28.9800), LatLng(41.0095, 28.9810)];
    expect(
      yolNotu(
        yol,
        oturmaYerleri: const [(41.0081, 28.9801), (41.05, 29.05)],
        hizmetler: const [_tuvalet, _uzakTuvalet, _otogar],
        metre: metreArasi,
      ),
      'Yol boyunca 1 oturacak yer ve 1 tuvalet',
    );
    expect(
      yolNotu(
        yol,
        oturmaYerleri: const [],
        hizmetler: const [],
        metre: metreArasi,
      ),
      isNull,
    );
  });

  test('uzaktan bakarken üst üste binen hizmet pinleri seyrelir', () {
    HizmetNoktasi h(String id, double enlem, HizmetTuru tur) => HizmetNoktasi(
      id: id,
      tur: tur,
      alt: 'x',
      ad: '',
      konum: LatLng(enlem, 28.98),
    );
    final liste = [
      h('a', 41.00000, HizmetTuru.tuvalet),
      h('b', 41.00010, HizmetTuru.tuvalet),
      h('c', 41.00010, HizmetTuru.sarj),
      h('d', 41.05000, HizmetTuru.tuvalet),
    ];
    final uzak = seyrekHizmetler(liste, yakinlik: 12);
    expect(uzak.map((e) => e.id), ['a', 'c', 'd']);
    expect(seyrekHizmetler(liste, yakinlik: 16).length, 4);
  });

  test('Arapçada yolNotu Arapça bağlaç kullanır', () {
    dilAyari.value = Dil.ar;
    addTearDown(() => dilAyari.value = Dil.tr);
    const yol = [LatLng(41.0080, 28.9800), LatLng(41.0095, 28.9810)];
    final not = yolNotu(
      yol,
      oturmaYerleri: const [(41.0081, 28.9801)],
      hizmetler: const [_tuvalet],
      metre: metreArasi,
    )!;
    expect(not, contains(' و'));
    expect(not, isNot(contains(' ve ')));
  });
}
