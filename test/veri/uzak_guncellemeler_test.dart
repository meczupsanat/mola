import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/dil.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/veri/uzak_guncellemeler.dart';

Mekan _yer(String id, {String? ucret}) => Mekan(
  id: id,
  ad: 'Eski ad',
  tur: MekanTuru.muze,
  konum: const LatLng(37, 37),
  ozet: 'özet',
  hikaye: 'hikâye',
  kaynak: 'kaynak',
  ucret: ucret,
);

void main() {
  tearDown(() {
    uzakSaatler.clear();
    uzakUcretler.clear();
    uzakUcretlerEn.clear();
    dilAyari.value = Dil.tr;
  });

  test('bilinmeyen sürüm ve bozuk dosya uygulanmaz', () {
    expect(YerGuncellemesi.coz('{"surum": 2}'), isNull);
    expect(YerGuncellemesi.coz('bozuk'), isNull);
  });

  test('düzeltmeler, yeni yer, kaldırma, saat ve ücret uygulanır', () {
    final g = YerGuncellemesi.coz('''
{
  "surum": 1,
  "yerler": {"a": {"ad": "Yeni ad", "kapali": true, "kapaliNedeni": "Onarımda"}},
  "yeni": [{"id": "c", "ad": "Yeni müze", "tur": "muze", "enlem": 37.1,
            "boylam": 37.2, "kaynak": "muze.gov.tr"}],
  "kaldir": ["b"],
  "saatler": {"a": {"kis": {"hergun": ["09:00-17:00"], "kapali": [1]},
                    "kaynak": "muze.gov.tr", "dogrulandi": "25 Aralık 2026"},
              "c": null},
  "ucretler": {"a": "200 TL", "c": null}
}
''')!;
    final l = guncellemeyiUygula([_yer('a'), _yer('b', ucret: '50 TL')], g);
    expect(l.map((m) => m.id), ['a', 'c']);
    final a = l.first;
    expect((a.ad, a.kapali, a.kapaliNedeni), ('Yeni ad', true, 'Onarımda'));
    expect(a.ozet, 'özet');
    expect(a.saatler, isNotNull);
    expect(a.saatler!.kis[1] ?? const [], isEmpty);
    expect(a.saatler!.kis[2]!.single.acilis, 9 * 60);
    expect(a.ucretYazisi, '200 TL');
    final c = l.last;
    expect(c.saatler, isNull);
    expect(c.ucretBiliniyor, isFalse);
  });

  test('çok dilli uzak ücret ve uzak saat bilgisi yok kontrolü', () {
    final g = YerGuncellemesi.coz('''
{
  "surum": 1,
  "saatler": {"a": {"kis": {"hergun": ["09:00-17:00"]},
                    "kaynak": "muze.gov.tr", "dogrulandi": "29 Aralık 2026"}},
  "ucretler": {"a": {"tr": "Yetişkin 200 TL", "en": "Adults 200 TL"}}
}
''')!;
    final l = guncellemeyiUygula([_yer('a')], g);
    final a = l.single;
    expect(a.saatBilgisiYok, isFalse);
    expect(a.ucretYazisi, 'Yetişkin 200 TL');
    dilAyari.value = Dil.en;
    expect(a.ucretYazisi, 'Adults 200 TL');
    dilAyari.value = Dil.ar;
    expect(a.ucretYazisi, 'Adults 200 TL');
  });
}
