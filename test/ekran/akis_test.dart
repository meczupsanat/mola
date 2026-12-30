import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/nabiz_tumu.dart';
import 'package:mola/ekran/sehir_fotograflari.dart';
import 'package:mola/ekran/yerel_anlatimlar.dart';
import 'package:mola/model/birlikte_yuruyus.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import '../yolculuk/sahte_sunucu.dart';

/// Akış: bağlantı yokken "paylaşım yok" demez, sıralama bütün kartlara
/// uygulanır.
void main() {
  final kale = pilotMekanlar.firstWhere((m) => m.id == 'gaziantep-kalesi');
  final bedesten = pilotMekanlar.firstWhere((m) => m.id == 'zincirli-bedesten');
  const bosYazi = 'Bu şehirde henüz yeni bir paylaşım yok.';
  const hataYazi = 'Paylaşımlar yüklenemedi. İnternet bağlantını kontrol et.';

  setUp(() => dilAyari.value = Dil.tr);
  tearDown(() => dilAyari.value = Dil.tr);

  Widget akis(SahteSupabase s, {bool konumlu = true}) => NabizTumuAkisi(
    sehir: gaziantep,
    sunucu: s.sunucu(),
    mekanlar: pilotMekanlar,
    listelerim: Listelerim(),
    konum: konumlu ? kale.konum : null,
    rotaAl: (_, _) {},
    sekmeAc: (_) {},
  );

  Future<void> kur(WidgetTester t, Widget w, {double yazi = 1}) async {
    await t.pumpWidget(
      MaterialApp(
        builder: (c, child) => MediaQuery(
          data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(yazi)),
          child: Directionality(
            textDirection: arapcaMi ? TextDirection.rtl : TextDirection.ltr,
            child: child!,
          ),
        ),
        home: Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: w,
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
  }

  Map<String, dynamic> not(int id, Duration once, {int tesekkur = 0}) => {
    'id': id,
    'sehir': 'gaziantep',
    'yer_adi': bedesten.ad,
    'enlem': bedesten.konum.latitude,
    'boylam': bedesten.konum.longitude,
    'metin': 'Not $id',
    'olusturma': DateTime.now().toUtc().subtract(once).toIso8601String(),
    'tesekkur': tesekkur,
    'yanlis': 0,
    'benim': false,
  };

  String dosya(Duration once, String uzanti) =>
      'u1/${DateTime.now().subtract(once).millisecondsSinceEpoch}-ab.$uzanti';

  testWidgets('bağlantı yokken hata ve yeniden dene; sonra akış gelir', (
    t,
  ) async {
    final s = SahteSupabase()..bozuk.add('*');
    s.notlar.add(not(1, const Duration(hours: 1)));
    await kur(t, akis(s));
    expect(find.text(hataYazi), findsOneWidget);
    expect(find.text(bosYazi), findsNothing);

    s.bozuk.clear();
    await t.tap(find.byKey(const ValueKey('yeniden-yukle')));
    await t.pumpAndSettle();
    expect(find.text(hataYazi), findsNothing);
    expect(find.text('Not 1'), findsOneWidget);
  });

  testWidgets('bir tür gelmezse gelenler durur ve bu söylenir', (t) async {
    final s = SahteSupabase()..bozuk.add('sehir_rotalari');
    s.notlar.add(not(1, const Duration(hours: 1)));
    await kur(t, akis(s));
    expect(find.text('Not 1'), findsOneWidget);
    expect(find.text('Bazı paylaşımlar yüklenemedi.'), findsOneWidget);
  });

  testWidgets('gerçekten boşken "paylaşım yok" yazar', (t) async {
    await kur(t, akis(SahteSupabase()));
    expect(find.text(bosYazi), findsOneWidget);
    expect(find.text(hataYazi), findsNothing);
  });

  /// Her türden bir iki kart. [paylasmaAni] kapalıyken sunucunun eski sürümü
  /// gibi yürüyüş ve yerel anlatım ne zaman paylaşıldığını söylemez.
  final foto = dosya(const Duration(hours: 1), 'jpg');
  SahteSupabase doluSunucu({required bool paylasmaAni}) {
    String once(Duration d) =>
        DateTime.now().toUtc().subtract(d).toIso8601String();
    final s = SahteSupabase();
    s.notlar.addAll([
      not(1, const Duration(hours: 5), tesekkur: 2),
      not(2, const Duration(minutes: 5)),
    ]);
    s.fotograflar.add({'yol': foto, 'mekan_id': kale.id});
    s.rotalar.add({
      'id': 'r1',
      'sehir': 'gaziantep',
      'ad': 'Rota',
      'duraklar': [bedesten.id, 'bakircilar-carsisi', kale.id],
      'oy': 7,
      'zaman': once(const Duration(days: 9)),
    });
    s.sarkilar.add({
      'id': 3,
      'eser_adi': 'Türkü',
      'yol': dosya(const Duration(days: 2), 'mp3'),
      'oy': 4,
    });
    s.yuruyusler.add({
      'id': 4,
      'sehir': 'gaziantep',
      'mekan_id': bedesten.id,
      'mekan_adi': bedesten.ad,
      // Buluşma ileri bir tarihte; sıralama buna bakmaz.
      'zaman': once(const Duration(days: -20)),
      'katilimci': 1,
      if (paylasmaAni) 'olusturma': once(const Duration(hours: 3)),
    });
    s.yereller.addAll([
      for (final (id, gun) in [(5, 1), (6, 30)])
        {
          'id': id,
          'ad': 'Yerel $id',
          'anlatim': 'Yirmi harften uzun bir anlatım.',
          'enlem': bedesten.konum.latitude,
          'boylam': bedesten.konum.longitude,
          'durum': 'onaylandi',
          'dogrulama': 3,
          if (paylasmaAni) 'olusturma': once(Duration(days: gun)),
        },
    ]);
    return s;
  }

  List<String> sira(WidgetTester t) {
    final anahtarlar = {
      'tumu-anlatim-1': 'not1',
      'tumu-anlatim-2': 'not2',
      'tumu-foto-$foto': 'foto',
      'tumu-rota-r1': 'rota',
      'tumu-ses-3': 'ses',
      'tumu-yuruyus-4': 'yuruyus',
      'tumu-yerel-5': 'yerel5',
      'tumu-yerel-6': 'yerel6',
    };
    final yer = {
      for (final e in anahtarlar.entries)
        e.value: t.getTopLeft(find.byKey(ValueKey(e.key))).dy,
    };
    return yer.keys.toList()..sort((a, b) => yer[a]!.compareTo(yer[b]!));
  }

  testWidgets('sıralama bütün kartlara uygulanır', (t) async {
    await kur(t, akis(doluSunucu(paylasmaAni: true)));
    expect(sira(t), [
      'not2',
      'foto',
      'yuruyus',
      'not1',
      'yerel5',
      'ses',
      'rota',
      'yerel6',
    ]);

    await t.tap(find.byKey(const ValueKey('anlik-sirala-faydali')));
    await t.pumpAndSettle();
    expect(sira(t), [
      'rota',
      'ses',
      'yerel5',
      'yerel6',
      'not1',
      'yuruyus',
      'not2',
      'foto',
    ]);

    await t.tap(find.byKey(const ValueKey('anlik-sirala-yakin')));
    await t.pumpAndSettle();
    // Kalede duran biri: fotoğraf ve rota kalede, şarkının yeri yok. Aynı
    // uzaklıktakiler kendi içinde yeniden eskiye dizilir.
    expect(sira(t), [
      'foto',
      'rota',
      'not2',
      'yuruyus',
      'not1',
      'yerel5',
      'yerel6',
      'ses',
    ]);
  });

  testWidgets('paylaşma anını bilmeyen eski sunucuyla da çalışır', (t) async {
    await kur(t, akis(doluSunucu(paylasmaAni: false)));
    expect(sira(t), [
      'not2',
      'foto',
      'not1',
      'ses',
      'rota',
      'yuruyus',
      'yerel5',
      'yerel6',
    ]);
    expect(find.text('Bazı paylaşımlar yüklenemedi.'), findsNothing);
  });

  test('yürüyüşe katılınca paylaşma anı kaybolmaz', () {
    final y = BirlikteYuruyus.jsondan(const {
      'id': 1,
      'mekan_id': 'a',
      'mekan_adi': 'A',
      'zaman': '2027-01-05T10:00:00+00:00',
      'olusturma': '2026-12-30T09:00:00+00:00',
    });
    expect(y.olusturma!.toUtc(), DateTime.utc(2026, 12, 30, 9));
    expect(y.katilimDegistir().olusturma, y.olusturma);
  });

  testWidgets('Foto ve Anlatım sekmeleri de "yok" yerine hata der', (t) async {
    final s = SahteSupabase()..bozuk.add('*');
    await kur(
      t,
      Column(
        children: [
          SehirFotograflari(
            sunucu: s.sunucu(),
            mekanlar: pilotMekanlar,
            listelerim: Listelerim(),
          ),
          YerelAnlatimlar(sehir: gaziantep, sunucu: s.sunucu(), konum: null),
        ],
      ),
    );
    expect(find.text(hataYazi), findsNWidgets(2));
    s.bozuk.clear();
    await t.tap(find.byKey(const ValueKey('yeniden-yukle')).first);
    await t.pumpAndSettle();
    expect(find.text(hataYazi), findsOneWidget);
  });

  testWidgets('hata satırı küçük ekran, büyük yazı ve Arapçada taşmaz', (
    t,
  ) async {
    t.view.physicalSize = const Size(320, 640);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    for (final d in Dil.values) {
      dilAyari.value = d;
      final s = SahteSupabase()..bozuk.add('*');
      await kur(t, KeyedSubtree(key: ValueKey(d), child: akis(s)), yazi: 2);
      expect(find.byKey(const ValueKey('yeniden-yukle')), findsOneWidget);
      expect(t.takeException(), isNull, reason: d.name);
    }
  });

  test('dosyaZamani yalnız yükleme anını okur', () {
    expect(
      dosyaZamani('u/1767091200000-ab.jpg'),
      DateTime.fromMillisecondsSinceEpoch(1767091200000),
    );
    expect(dosyaZamani('u/kapak.jpg'), isNull);
    expect(dosyaZamani('u/12-ab.jpg'), isNull);
  });
}
