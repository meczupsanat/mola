import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/arka_muzik.dart';
import 'package:mola/servis/ses_kontrol.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/veri/yer_sarkilari.dart';

class _SahteCalar implements MuzikCalar {
  final olaylar = <String>[];
  @override
  Future<void> baslat(String asset) async => olaylar.add('baslat $asset');
  @override
  Future<void> duraklat() async => olaylar.add('duraklat');
  @override
  Future<void> durdur() async => olaylar.add('durdur');
}

Mekan _yer(String id) => pilotMekanlar.firstWhere((m) => m.id == id);

void main() {
  test('yerin şehrine göre müzik seçilir', () {
    expect(sehirMuzigi(_yer('gaziantep-kalesi')), 'assets/muzik/gaziantep.mp3');
    expect(sehirMuzigi(_yer('ayasofya')), 'assets/muzik/istanbul.mp3');
    final uzak = Mekan(
      id: 'x',
      ad: 'Uzak',
      tur: MekanTuru.tarihiAlan,
      konum: const LatLng(39.9, 32.8),
      ozet: '',
      hikaye: '',
      kaynak: '',
    );
    expect(sehirMuzigi(uzak), isNull);
  });

  test('müzik yalnız anlatım çalarken çalar, duraklayınca durur', () {
    final c = _SahteCalar();
    final ayar = ValueNotifier(true);
    final m = ArkaMuzik(calar: c, ayar: ayar);
    final yer = _yer('ayasofya');
    m.durumDegisti(SesDurumu.hazir, yer);
    expect(c.olaylar, isEmpty);
    m.durumDegisti(SesDurumu.caliyor, yer);
    m.durumDegisti(SesDurumu.duraklatildi, yer);
    m.durumDegisti(SesDurumu.caliyor, yer);
    m.durumDegisti(SesDurumu.bitti, yer);
    expect(c.olaylar, [
      'baslat assets/muzik/istanbul.mp3',
      'duraklat',
      'baslat assets/muzik/istanbul.mp3',
      'durdur',
    ]);
  });

  test('"Arkada müzik" kapalıysa hiç çalmaz', () {
    final c = _SahteCalar();
    final m = ArkaMuzik(calar: c, ayar: ValueNotifier(false));
    m.durumDegisti(SesDurumu.caliyor, _yer('ayasofya'));
    expect(c.olaylar, isEmpty);
  });

  test('Üsküdar\'daki yerlerde Kâtibim notu çıkar, başka yerde çıkmaz', () {
    final uskudar = pilotMekanlar.where(
      (m) => sarkilar(m).any((s) => s.ad.contains('Kâtibim')),
    );
    expect(uskudar, isNotEmpty);
    expect(sarkilar(_yer('gaziantep-kalesi')), isEmpty);
  });
}
