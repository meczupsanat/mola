import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/anlik_notlar.dart';
import 'package:mola/ekran/nabiz_tumu.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/model/paylasilan_rota.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import '../yolculuk/sahte_sunucu.dart';

Mekan _yer(String id) => pilotMekanlar.firstWhere((m) => m.id == id);

void main() {
  setUp(() => dilAyari.value = Dil.tr);

  testWidgets('AnlikNotlar teşekkür özeti, sıralama ve Yere git çalışır', (
    t,
  ) async {
    final kale = _yer('gaziantep-kalesi');
    final bedesten = _yer('zincirli-bedesten');
    final zeugma = _yer('zeugma-mozaik-muzesi');
    final simdi = DateTime.now().toUtc();
    final sahte = SahteSupabase();
    sahte.notlar.addAll([
      {
        'id': 1,
        'sehir': 'gaziantep',
        'yer_adi': kale.ad,
        'enlem': kale.konum.latitude,
        'boylam': kale.konum.longitude,
        'metin': 'En yeni ama 1 teşekkürlü not.',
        'olusturma': simdi
            .subtract(const Duration(minutes: 5))
            .toIso8601String(),
        'tesekkur': 1,
        'yanlis': 0,
        'benim': false,
      },
      {
        'id': 2,
        'sehir': 'gaziantep',
        'yer_adi': bedesten.ad,
        'enlem': bedesten.konum.latitude,
        'boylam': bedesten.konum.longitude,
        'metin': 'Benim çok teşekkür alan notum.',
        'olusturma': simdi.subtract(const Duration(hours: 1)).toIso8601String(),
        'tesekkur': 5,
        'yanlis': 0,
        'benim': true,
      },
      {
        'id': 3,
        'sehir': 'gaziantep',
        'yer_adi': zeugma.ad,
        'enlem': zeugma.konum.latitude,
        'boylam': zeugma.konum.longitude,
        'metin': 'Uzaktaki en faydalı not.',
        'olusturma': simdi.subtract(const Duration(hours: 2)).toIso8601String(),
        'tesekkur': 9,
        'yanlis': 0,
        'benim': false,
      },
    ]);

    Mekan? secilen;
    Mekan? rotali;
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AnlikNotlar(
                sehir: gaziantep,
                sunucu: sahte.sunucu(),
                mekanlar: pilotMekanlar,
                konum: bedesten.konum,
                yereGit: (m) => secilen = m,
                rotaCiz: (m) => rotali = m,
              ),
            ],
          ),
        ),
      ),
    );
    await t.pumpAndSettle();

    expect(find.byKey(const ValueKey('anlik-tesekkur-ozeti')), findsOneWidget);
    expect(find.text('Notlarına 5 teşekkür geldi'), findsOneWidget);
    expect(find.byKey(const ValueKey('anlik-siralama')), findsOneWidget);

    // En yeni: 1 en üstte.
    expect(
      t.getTopLeft(find.byKey(const ValueKey('anlik-not-1'))).dy,
      lessThan(t.getTopLeft(find.byKey(const ValueKey('anlik-not-3'))).dy),
    );

    // En faydalı: 3 (9 teşekkür) en üstte.
    await t.tap(find.byKey(const ValueKey('anlik-sirala-faydali')));
    await t.pumpAndSettle();
    expect(
      t.getTopLeft(find.byKey(const ValueKey('anlik-not-3'))).dy,
      lessThan(t.getTopLeft(find.byKey(const ValueKey('anlik-not-1'))).dy),
    );

    // Yakınımda: 2 (bedesten konumunda) en üstte.
    await t.tap(find.byKey(const ValueKey('anlik-sirala-yakin')));
    await t.pumpAndSettle();
    expect(
      t.getTopLeft(find.byKey(const ValueKey('anlik-not-2'))).dy,
      lessThan(t.getTopLeft(find.byKey(const ValueKey('anlik-not-3'))).dy),
    );

    // "Yere git" rota çizer, yerin adı sayfasını açar.
    final yereGit = find.byKey(const ValueKey('anlik-yere-git-1'));
    await t.ensureVisible(yereGit);
    await t.pumpAndSettle();
    await t.tap(yereGit);
    await t.pump();
    expect(rotali?.id, kale.id);
    expect(secilen, isNull);
    await t.tap(
      find.descendant(
        of: find.byKey(const ValueKey('anlik-not-1')),
        matching: find.byIcon(Icons.chevron_right),
      ),
    );
    expect(secilen?.id, kale.id);
  });

  testWidgets(
    'YerAnlikNotlari tek kompakt kart gösterir, tümü ayrı panelde açılır',
    (t) async {
      final kale = _yer('gaziantep-kalesi');
      final sahte = SahteSupabase();

      // Uzak ve notsuzken gizli.
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: YerAnlikNotlari(
              mekan: kale,
              sunucu: sahte.sunucu(),
              yakinda: false,
            ),
          ),
        ),
      );
      await t.pumpAndSettle();
      expect(find.byKey(const ValueKey('yer-anlik-notlari')), findsNothing);
      await t.pumpWidget(const SizedBox());

      // 5 not ekle; yer panelinde yalnız en çok teşekkür alan görünmeli.
      final simdi = DateTime.now().toUtc();
      for (var i = 1; i <= 5; i++) {
        sahte.notlar.add({
          'id': i,
          'sehir': 'gaziantep',
          'yer_adi': kale.ad,
          'enlem': kale.konum.latitude,
          'boylam': kale.konum.longitude,
          'metin': 'Kale anlatımı #$i',
          'olusturma': simdi
              .subtract(Duration(minutes: i * 10))
              .toIso8601String(),
          'tesekkur': i == 3 ? 6 : 1,
          'yanlis': 0,
          'benim': false,
        });
      }

      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                YerAnlikNotlari(
                  mekan: kale,
                  sunucu: sahte.sunucu(),
                  yakinda: true,
                ),
              ],
            ),
          ),
        ),
      );
      await t.pumpAndSettle();

      expect(find.byKey(const ValueKey('yer-anlik-notlari')), findsOneWidget);
      expect(find.text('Gezginlerden · 5'), findsOneWidget);
      expect(find.text('Kale anlatımı #3'), findsOneWidget);
      expect(find.text('Kale anlatımı #1'), findsNothing);
      expect(find.text('Kale anlatımı #2'), findsNothing);
      expect(find.text('Kale anlatımı #5'), findsNothing);

      // "Tümünü gör" ayrı kaydırılabilir pencereyi açar ve tüm 5 notu gösterir.
      await t.tap(find.byKey(const ValueKey('yer-not-tumu')));
      await t.pumpAndSettle();
      expect(find.byKey(const ValueKey('yer-notlari-paneli')), findsOneWidget);
      expect(find.byKey(const ValueKey('anlik-not-1')), findsOneWidget);
      await t.scrollUntilVisible(
        find.byKey(const ValueKey('anlik-not-5')),
        200,
        scrollable: find.descendant(
          of: find.byKey(const ValueKey('yer-notlari-paneli')),
          matching: find.byType(Scrollable),
        ),
      );
      expect(find.byKey(const ValueKey('anlik-not-5')), findsOneWidget);
      expect(find.byKey(const ValueKey('yer-notlari-kapat')), findsNothing);
      await t.binding.handlePopRoute();
      await t.pumpAndSettle();

      // "Anlatım bırak" pencereyi yazma alanı açık başlatır ve paylaşır.
      await t.tap(find.byKey(const ValueKey('yer-not-ac')));
      await t.pumpAndSettle();
      expect(find.byKey(const ValueKey('yer-not-alani')), findsOneWidget);
      await t.tap(find.byKey(const ValueKey('not-ipucu-0')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const ValueKey('yer-not-paylas')));
      await t.pumpAndSettle();

      expect(sahte.notlar, hasLength(6));
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('yer-notlari-paneli')),
          matching: find.text('Sakin ve huzurlu'),
        ),
        findsOneWidget,
      );
      // Yer sayfasında en çok teşekkür alan not kalır, sayı artar.
      expect(find.text('Kale anlatımı #3'), findsWidgets);
      expect(find.text('Gezginlerden · 6'), findsOneWidget);

      // Uzaktan bakan notu ve "Tümünü gör"ü görür, paylaşma düğmelerini görmez.
      await t.pumpWidget(const SizedBox());
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: YerAnlikNotlari(
              mekan: kale,
              sunucu: sahte.sunucu(),
              yakinda: false,
            ),
          ),
        ),
      );
      await t.pumpAndSettle();
      expect(find.text('Kale anlatımı #3'), findsOneWidget);
      expect(find.byKey(const ValueKey('yer-not-ac')), findsNothing);
      expect(find.byKey(const ValueKey('yer-ses-anlat')), findsNothing);
      await t.tap(find.byKey(const ValueKey('yer-not-tumu')));
      await t.pumpAndSettle();
      expect(find.byKey(const ValueKey('yer-notlari-paneli')), findsOneWidget);
      expect(find.byKey(const ValueKey('yer-not-form-ac')), findsNothing);
    },
  );

  testWidgets('NabizTumuAkisi birleşik akışı ve aksiyonları çalıştırır', (
    t,
  ) async {
    final kale = _yer('gaziantep-kalesi');
    final bedesten = _yer('zincirli-bedesten');
    final simdi = DateTime.now().toUtc();
    final sahte = SahteSupabase();
    sahte.notlar.addAll([
      {
        'id': 10,
        'sehir': 'gaziantep',
        'yer_adi': kale.ad,
        'enlem': kale.konum.latitude,
        'boylam': kale.konum.longitude,
        'metin': 'Benim 5 teşekkürlü anlatımım.',
        'olusturma': simdi
            .subtract(const Duration(minutes: 10))
            .toIso8601String(),
        'tesekkur': 5,
        'yanlis': 0,
        'benim': true,
      },
      {
        'id': 11,
        'sehir': 'gaziantep',
        'yer_adi': bedesten.ad,
        'enlem': bedesten.konum.latitude,
        'boylam': bedesten.konum.longitude,
        'metin': 'En faydalı not.',
        'olusturma': simdi.subtract(const Duration(hours: 2)).toIso8601String(),
        'tesekkur': 9,
        'yanlis': 0,
        'benim': false,
      },
      {
        'id': 12,
        'sehir': 'gaziantep',
        'yer_adi': kale.ad,
        'enlem': kale.konum.latitude,
        'boylam': kale.konum.longitude,
        'metin': 'Eski not.',
        'olusturma': simdi.subtract(const Duration(hours: 4)).toIso8601String(),
        'tesekkur': 1,
        'yanlis': 0,
        'benim': false,
      },
    ]);
    sahte.rotalar.add({
      'id': 'r1',
      'sehir': 'gaziantep',
      'ad': 'Tarihî Kale Hattı',
      'duraklar': [kale.id, bedesten.id],
      'oy': 7,
      'yuruyen': 3,
      'oyum': false,
      'benim': false,
    });
    sahte.yuruyusler.add({
      'id': 20,
      'sehir': 'gaziantep',
      'mekan_id': bedesten.id,
      'mekan_adi': bedesten.ad,
      'zaman': simdi.add(const Duration(hours: 3)).toIso8601String(),
      'not': 'Akşam yürüyüşü',
      'katilimci': 4,
      'katildim': false,
      'benim': false,
    });

    Mekan? gidilen;
    Mekan? rotali;
    PaylasilanRota? alinanRota;
    int? acilanSekme;

    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              NabizTumuAkisi(
                sehir: gaziantep,
                sunucu: sahte.sunucu(),
                mekanlar: pilotMekanlar,
                listelerim: Listelerim(),
                konum: kale.konum,
                yereGit: (m) => gidilen = m,
                rotaCiz: (m) => rotali = m,
                rotaAl: (r, _) => alinanRota = r,
                sekmeAc: (i) => acilanSekme = i,
              ),
            ],
          ),
        ),
      ),
    );
    await t.pumpAndSettle();

    expect(find.byKey(const ValueKey('tumu-tesekkur-ozeti')), findsOneWidget);
    expect(find.text('Notlarına 5 teşekkür geldi'), findsOneWidget);
    expect(find.byKey(const ValueKey('anlik-siralama')), findsOneWidget);
    expect(find.byKey(const ValueKey('tumu-anlatim-10')), findsOneWidget);
    expect(find.byKey(const ValueKey('tumu-rota-r1')), findsOneWidget);
    expect(find.byKey(const ValueKey('tumu-yuruyus-20')), findsOneWidget);

    await t.tap(find.byKey(const ValueKey('tumu-paylas-foto')));
    expect(acilanSekme, 4);
    await t.tap(find.byKey(const ValueKey('tumu-paylas-ses')));
    expect(acilanSekme, 5);

    // Inline anlık not yazma kutusu Akış içinde açılır ve paylaşır.
    await t.tap(find.textContaining('anlık bir not'));
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('tumu-yaz-kutusu')), findsOneWidget);
    await t.tap(find.byKey(const ValueKey('not-ipucu-0')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('anlik-not-paylas')));
    await t.pumpAndSettle();
    expect(sahte.notlar, hasLength(4));
    expect(find.text('Sakin ve huzurlu'), findsOneWidget);

    // Sıralama: En faydalı seçilince 11 (9 teşekkür) en üstteki anlık kart olur.
    await t.tap(find.byKey(const ValueKey('anlik-sirala-faydali')));
    await t.pumpAndSettle();
    expect(
      t.getTopLeft(find.byKey(const ValueKey('tumu-anlatim-11'))).dy,
      lessThan(t.getTopLeft(find.byKey(const ValueKey('tumu-anlatim-10'))).dy),
    );

    final yereGit = find.byKey(const ValueKey('tumu-yere-git-10'));
    await t.ensureVisible(yereGit);
    await t.pumpAndSettle();
    await t.tap(yereGit);
    expect(rotali?.id, kale.id);
    expect(gidilen, isNull);
    await t.tap(
      find.descendant(
        of: find.byKey(const ValueKey('tumu-anlatim-10')),
        matching: find.byIcon(Icons.chevron_right),
      ),
    );
    expect(gidilen?.id, kale.id);

    final rotaAl = find.byKey(const ValueKey('tumu-rota-al-r1'));
    await t.ensureVisible(rotaAl);
    await t.pumpAndSettle();
    await t.tap(rotaAl);
    expect(alinanRota?.id, 'r1');

    final yuruyus = find.byKey(const ValueKey('tumu-yuruyus-20'));
    await t.ensureVisible(yuruyus);
    await t.pumpAndSettle();
    await t.tap(yuruyus);
    expect(acilanSekme, 2);
  });
}
