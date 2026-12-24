import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/servis/aydinlatma_verisi.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/servis/guvenlik.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import '../ekran/varis_test.dart' show universite;
import '../ekran/yakinlik_haberi_test.dart'
    show SahteBildirimci, YuruyusKaynagi;
import '../ekran/yol_tarifi_ekrani_test.dart' show DonusluYol;

/// 41,000-41,010 enlem, 29,000 boylamdan başlayan küçük bir ızgara: alt
/// yarısı aydınlık, üst yarısı aydınlatmasız.
AydinlatmaIzgarasi _izgara() {
  const dla = 0.0005, dlo = 0.00066;
  final acik = <int>{}, kapali = <int>{};
  for (var s = 0; s < 10; s++) {
    (s < 5 ? acik : kapali).add(s * 20 + 0);
  }
  // Dosyadaki gibi fark kodlu: her sayı bir öncekinden ne kadar büyük.
  List<int> fark(Set<int> x) {
    final l = x.toList()..sort();
    return [for (var i = 0; i < l.length; i++) l[i] - (i == 0 ? 0 : l[i - 1])];
  }

  return AydinlatmaIzgarasi.json({
    'g': 41.0,
    'b': 29.0,
    'dla': dla,
    'dlo': dlo,
    'kolon': 20,
    'satir': 20,
    'acik': fark(acik),
    'kapali': fark(kapali),
  });
}

void main() {
  test('rota mesajı hedefi, varış saatini ve iki bağlantıyı içerir', () {
    final m = rotaMesaji(
      hedefAd: 'Gaziantep Kalesi',
      hedef: const LatLng(37.0663, 37.3833),
      konum: const LatLng(37.07, 37.38),
      varis: DateTime(2026, 12, 23, 18, 5),
    );
    expect(m, contains('Gaziantep Kalesi'));
    expect(m, contains('18:05'));
    expect(m, contains('mlat=37.06630&mlon=37.38330'));
    expect(m, contains('Şu an buradayım'));
  });

  test(
    'aydınlatma yol boyunca ölçülür; kaydı olmayan "bilinmiyor" sayılır',
    () {
      final izgara = _izgara();
      final aydinlik = aydinlatmaOlc(
        const [LatLng(41.0001, 29.0001), LatLng(41.0020, 29.0001)],
        [izgara],
      )!;
      expect(aydinlik.aydinlik, greaterThan(0.9));
      expect(aydinlik.yazi, startsWith('Yolun çoğu aydınlatılmış'));

      final karanlik = aydinlatmaOlc(
        const [LatLng(41.0030, 29.0001), LatLng(41.0048, 29.0001)],
        [izgara],
      )!;
      expect(karanlik.aydinlatmasiz, greaterThan(0.5));
      expect(karanlik.yazi, contains('aydınlatmasız olarak kayıtlı'));

      // Kaydı olmayan yol: bir şey söylenmez, "karanlık" denmez.
      expect(
        aydinlatmaOlc(
          const [LatLng(41.0001, 29.0080), LatLng(41.0040, 29.0080)],
          [izgara],
        ),
        isNull,
      );
      // Yarısı kayıtlı yol: bilinmeyen kısım açıkça söylenir.
      final yarim = aydinlatmaOlc(
        const [
          LatLng(41.0001, 29.0001),
          LatLng(41.0012, 29.0001),
          LatLng(41.0012, 29.0040),
        ],
        [izgara],
      )!;
      expect(yarim.yazi, contains('bilinmiyor'));
      expect(yarim.yazi, isNot(contains('karanlık')));

      expect(
        aydinlatmaOlc(const [LatLng(40, 28), LatLng(40.01, 28)], [izgara]),
        isNull,
      );
    },
  );

  testWidgets('Rotamı gönder hedefi ve varış saatini paylaşır', (tester) async {
    tester.view.physicalSize = const Size(2000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final kaynak = YuruyusKaynagi();
    final paylasilan = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: Listelerim(),
          bildirimci: SahteBildirimci(),
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          yolServisi: DonusluYol(),
          aydinlatma: AydinlatmaVerisi(),
          paylas: (m) async => paylasilan.add(m),
        ),
      ),
    );
    await tester.pump();
    kaynak.git(universite);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('arama')), 'Gaziantep K');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('mola-sonuc-gaziantep-kalesi')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('panel-gotur')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('rotami-gonder')));
    await tester.pumpAndSettle();
    expect(paylasilan.single, contains('Gaziantep Kalesi'));
    expect(paylasilan.single, contains('Tahmini varışım'));
  });

  test('İstanbul aydınlatma dosyası okunur; İstiklal Caddesi aydınlık', () {
    final izgara = AydinlatmaIzgarasi.json(
      jsonDecode(File('assets/aydinlatma/istanbul.json').readAsStringSync())
          as Map<String, dynamic>,
    );
    expect(izgara.acik.length, greaterThan(10000));
    final o = aydinlatmaOlc(
      const [LatLng(41.0336, 28.9770), LatLng(41.0369, 28.9851)],
      [izgara],
    );
    expect(o, isNotNull);
    expect(o!.aydinlik, greaterThan(0.5));
  });
}
