import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/hava.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

/// [saat]'ten başlayarak her saat için aynı havayı veren bir gün.
List<HavaSaati> gun(
  DateTime t, {
  double hissedilen = 20,
  double sicaklik = 20,
  double uv = 1,
  int yagis = 0,
  double ruzgar = 5,
  Map<int, double> saatlik = const {},
}) => [
  for (var s = 0; s < 24; s++)
    HavaSaati(
      zaman: DateTime(t.year, t.month, t.day, s),
      sicaklik: sicaklik,
      hissedilen: saatlik[s] ?? hissedilen,
      uv: uv,
      yagisOlasiligi: yagis,
      ruzgar: ruzgar,
    ),
];

void main() {
  test('sıcak riski NWS sınıflarına göre', () {
    expect(sicakRiskiBul(26.9), SicakRiski.yok);
    expect(sicakRiskiBul(27), SicakRiski.dikkat);
    expect(sicakRiskiBul(32), SicakRiski.asiriDikkat);
    expect(sicakRiskiBul(39), SicakRiski.tehlike);
    expect(sicakRiskiBul(52), SicakRiski.asiriTehlike);
  });

  test('rüzgâr soğuğu yalnız 0 °C altı ve 5 km/sa üstü rüzgârda, '
      'ECCC sınıflarıyla', () {
    expect(ruzgarSoguguHesapla(2, 30), isNull);
    expect(ruzgarSoguguHesapla(-5, 3), isNull);
    // ECCC tablosu: -10 °C, 20 km/sa rüzgâr yaklaşık -18.
    expect(ruzgarSoguguHesapla(-10, 20)!, closeTo(-17.9, 0.3));
    expect(sogukRiskiBul(-5), SogukRiski.dusuk);
    expect(sogukRiskiBul(-10), SogukRiski.orta);
    expect(sogukRiskiBul(-30), SogukRiski.yuksek);
    expect(sogukRiskiBul(-45), SogukRiski.cokYuksek);
    expect(sogukRiskiBul(null), SogukRiski.yok);
  });

  test('yazın sıcak öğleden sonra için su ve gölge notu', () {
    final simdi = DateTime(2027, 7, 20, 8);
    final not = hazirlikNotu(
      gun(simdi, hissedilen: 28, uv: 9, saatlik: {13: 37, 14: 41, 15: 38}),
      simdi,
    )!;
    expect(not.baslik, 'Bugün çıkmadan önce');
    expect(not.satirlar.first, contains('13.00-16.00 arası'));
    expect(not.satirlar.first, contains('41°C'));
    expect(not.satirlar.first, contains('sana iyi gelecektir'));
    expect(not.satirlar.first, contains('Uzun yürüyüşleri'));
    expect(not.satirlar.any((s) => s.contains('UV 9')), isTrue);
  });

  test('kışın soğuk ve yağmurlu gün için giyinme ve şemsiye notu', () {
    final simdi = DateTime(2027, 1, 10, 9);
    final not = hazirlikNotu(
      gun(simdi, hissedilen: 3, sicaklik: 4, yagis: 70, saatlik: {19: -2}),
      simdi,
    )!;
    expect(not.satirlar.any((s) => s.contains('Kat kat giyin')), isTrue);
    expect(not.satirlar.any((s) => s.contains('-2°C')), isTrue);
    expect(not.satirlar.any((s) => s.contains('Şemsiye al')), isTrue);
  });

  test('güzel günde gezmeye uygun der; akşam yarını hazırlar', () {
    final simdi = DateTime(2027, 5, 3, 10);
    final not = hazirlikNotu(gun(simdi, hissedilen: 21), simdi)!;
    expect(not.satirlar.single, contains('gezmeye çok uygun'));

    final aksam = DateTime(2027, 5, 3, 21);
    final yarin = [
      ...gun(aksam),
      ...gun(aksam.add(const Duration(days: 1)), saatlik: {14: 35}),
    ];
    final y = hazirlikNotu(yarin, aksam)!;
    expect(y.baslik, 'Yarın çıkmadan önce');
    expect(y.satirlar.first, contains('35°C'));
  });

  test('hava zorluğu: 32 °C ve üstü sıcak, 0 °C ve altı soğuk', () {
    HavaSaati h(double his, {double s = 20, double r = 5}) => HavaSaati(
      zaman: DateTime(2027),
      sicaklik: s,
      hissedilen: his,
      ruzgar: r,
    );
    expect(havaZorlugu(h(31)), HavaZorlugu.yok);
    expect(havaZorlugu(h(33)), HavaZorlugu.sicak);
    expect(havaZorlugu(h(4, s: 6)), HavaZorlugu.yok);
    expect(havaZorlugu(h(-1, s: 1)), HavaZorlugu.soguk);
  });

  test('sığınak: en yakın açık müze ve mola noktası, en fazla iki', () {
    final kale = pilotMekanlar.firstWhere((m) => m.id == 'gaziantep-kalesi');
    final s = havaSiginaklari(kale.konum, pilotMekanlar);
    expect(s, isNotEmpty);
    expect(s.length, lessThanOrEqualTo(2));
    expect(s.every((m) => m.tur != MekanTuru.tarihiAlan), isTrue);
    expect(s.every((m) => !m.kapali), isTrue);
    expect(s.every((m) => metreArasi(kale.konum, m.konum) <= 800), isTrue);
    final o = havaOnerisi(
      HavaSaati(zaman: DateTime(2027), sicaklik: 38, hissedilen: 40),
      kale.konum,
      s,
    );
    expect(o.baslik, contains('40°C'));
    expect(o.govde, contains(s.first.ad));
    expect(o.govde, contains('sana iyi gelecektir'));
    // Çevrede yer yoksa yalnız dinlen ve su iç.
    final bos = havaOnerisi(
      HavaSaati(zaman: DateTime(2027), sicaklik: 38, hissedilen: 40),
      const LatLng(0, 0),
      const [],
    );
    expect(bos.govde, contains('su içmek'));
  });

  test('Open-Meteo yanıtı saatlere çevrilir', () {
    final s = openMeteoCoz({
      'hourly': {
        'time': ['2027-07-20T13:00', '2027-07-20T14:00'],
        'temperature_2m': [35.1, 36.0],
        'apparent_temperature': [38.4, null],
        'uv_index': [8.5, 8.0],
        'precipitation_probability': [0, 5],
        'wind_speed_10m': [10.0, 12.0],
      },
    })!;
    expect(s, hasLength(1), reason: 'hissedileni olmayan saat atlanır');
    expect(s.first.zaman, DateTime(2027, 7, 20, 13));
    expect(s.first.hissedilen, 38.4);
    expect(s.first.uv, 8.5);
    // Sıcaklığı boş gelen saat 0 derece sayılmaz.
    final t = openMeteoCoz({
      'hourly': {
        'time': ['2027-07-20T13:00'],
        'temperature_2m': [null],
        'apparent_temperature': [30.0],
      },
    })!;
    expect(t, isEmpty);
  });

  test('anlık durum: yürüyüş, bisiklet ve keşif', () {
    HavaSaati h({
      double s = 22,
      double his = 22,
      double r = 8,
      int yagis = 0,
      double uv = 3,
    }) => HavaSaati(
      zaman: DateTime(2027),
      sicaklik: s,
      hissedilen: his,
      ruzgar: r,
      yagisOlasiligi: yagis,
      uv: uv,
    );
    var d = anlikDurum(h());
    expect(
      [d.yuruyus, d.bisiklet, d.kesif],
      [Uygunluk.iyi, Uygunluk.iyi, Uygunluk.iyi],
    );
    expect(anlikOzet(d), 'Keşif için iyi.');

    // Sıcak: yürüyüş sınırlı, keşif içeride sürer.
    d = anlikDurum(h(s: 33, his: 34));
    expect(d.yuruyus, Uygunluk.sinirli);
    expect(d.kesif, Uygunluk.sinirli);
    expect(anlikOzet(d), contains('hissedilen 34°C'));
    d = anlikDurum(h(s: 37, his: 41));
    expect(d.yuruyus, Uygunluk.kotu);
    expect(d.kesif, Uygunluk.sinirli);

    // Rüzgâr yalnız bisikleti etkiler.
    d = anlikDurum(h(r: 33));
    expect(d.yuruyus, Uygunluk.iyi);
    expect(d.bisiklet, Uygunluk.sinirli);
    d = anlikDurum(h(r: 45));
    expect(d.bisiklet, Uygunluk.kotu);
    expect(d.nedenler, ['rüzgâr 45 km/sa']);

    // Yağmur ve buzlanma.
    d = anlikDurum(h(yagis: 45));
    expect(d.yuruyus, Uygunluk.sinirli);
    expect(d.bisiklet, Uygunluk.sinirli);
    d = anlikDurum(h(s: 0.5, his: -2, yagis: 45));
    expect(d.bisiklet, Uygunluk.kotu);
    expect(d.nedenler, contains('buzlanma olabilir'));

    // En aşırı soğukta keşif de kötü.
    d = anlikDurum(h(s: -30, his: -45, r: 30));
    expect(d.kesif, Uygunluk.kotu);
  });

  test(
    'yağmur: ayrı saatler birleşmez, en yüksek olasılığın saati yazılır',
    () {
      final t = DateTime(2027, 3, 10, 7);
      final saatler = [
        for (var s = 8; s < 22; s++)
          HavaSaati(
            zaman: DateTime(2027, 3, 10, s),
            sicaklik: 15,
            hissedilen: 15,
            yagisOlasiligi: s == 10 ? 60 : (s == 18 ? 95 : 10),
          ),
      ];
      final not = hazirlikNotu(saatler, t)!;
      final satir = not.satirlar.firstWhere((x) => x.contains('yağmur'));
      expect(satir, contains('%95 (18.00)'));
      expect(satir, contains('10.00 civarı ve 18.00 civarı'));
    },
  );

  test('bisiklet: yürüyüş zaten kötüyken de buzlanma nedeni yazılır', () {
    final d = anlikDurum(
      HavaSaati(
        zaman: DateTime(2027),
        sicaklik: 0,
        hissedilen: -12,
        ruzgar: 20,
        yagisOlasiligi: 80,
      ),
    );
    expect(d.yuruyus, Uygunluk.kotu);
    expect(d.nedenler, contains('buzlanma olabilir'));
  });
}
