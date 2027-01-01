import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/degerlendirmeler.dart';
import 'package:mola/durum/ziyaret_sayaci.dart';
import 'package:mola/ekran/degerlendirme.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/model/ziyaretci_puani.dart';
import 'package:mola/servis/sunucu.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

const ayar = SunucuAyari(adres: 'https://ornek.supabase.co', anahtar: 'acik');

Map<String, dynamic> oturum() => {
  'access_token': 'e1',
  'refresh_token': 'y1',
  'expires_in': 3600,
  'user': {'id': 'k1', 'is_anonymous': true},
};

Sunucu sunucu(
  Map<String, dynamic> ozet, {
  List<String>? kayit,
  http.Response Function()? degerlendir,
}) => Sunucu(
  ayar: ayar,
  istemci: MockClient((r) async {
    if (r.url.path == '/auth/v1/signup') {
      return http.Response(jsonEncode(oturum()), 200);
    }
    final islev = r.url.pathSegments.last;
    kayit?.add('$islev ${r.body}');
    if (islev == 'degerlendir') {
      return degerlendir?.call() ?? http.Response('2', 200);
    }
    return http.Response(jsonEncode(ozet), 200);
  }),
);

Future<void> bekle(WidgetTester t) async {
  await t.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 50)),
  );
  await t.pump();
}

void main() {
  final muze = pilotMekanlar.firstWhere(
    (m) => m.tur == MekanTuru.muze && m.puan != null,
  );
  final lokanta = pilotMekanlar.firstWhere(
    (m) => m.tur == MekanTuru.molaNoktasi,
  );

  test('yeme-içme yerlerinde Lezzet de sorulur', () {
    expect(
      sorulanBasliklar(muze),
      isNot(contains(DegerlendirmeBasligi.lezzet)),
    );
    expect(sorulanBasliklar(lokanta), contains(DegerlendirmeBasligi.lezzet));
  });

  test('gönderilen başlıklar sunucuya adlarıyla gider', () async {
    final kayit = <String>[];
    final d = DegerlendirmeDeposu(sunucu(const {}, kayit: kayit));
    final s = await d.gonder('ayasofya', {
      DegerlendirmeBasligi.kultur: 4,
      DegerlendirmeBasligi.fiyat: 2,
    });
    expect(s, DegerlendirmeSonucu.tamam);
    final g = kayit.firstWhere((x) => x.startsWith('degerlendir '));
    expect(g, contains('"p_mekan_id":"ayasofya"'));
    expect(g, contains('"kultur":4'));
    expect(g, contains('"fiyat":2'));
  });

  test('ziyaret kaydı yoksa sebebi söylenir', () async {
    final d = DegerlendirmeDeposu(
      sunucu(
        const {},
        degerlendir: () => http.Response(
          '{"code":"P0001","message":"Önce ziyaret gerekli"}',
          400,
        ),
      ),
    );
    expect(
      await d.gonder('ayasofya', {DegerlendirmeBasligi.kultur: 3}),
      DegerlendirmeSonucu.ziyaretGerekli,
    );
  });

  testWidgets('3 kişiden fazlaysa özet ve birleşik puan görünür', (t) async {
    final depo = DegerlendirmeDeposu(
      sunucu({
        'kisi': 20,
        'basliklar': {'kultur': 4, 'deneyim': 4},
        'benim': {},
      }),
    );
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              MolaPuanRozeti(mekan: muze, depo: depo),
              ZiyaretciDegerlendirmesi(mekan: muze, depo: depo),
            ],
          ),
        ),
      ),
    );
    await bekle(t);
    expect(find.text('Ziyaretçiler (20 kişi)'), findsOneWidget);
    expect(find.text('Çok iyi'), findsNWidgets(2));
    final p = molaPuani(
      baslangic: muze.puan!.toplam,
      ozet: const DegerlendirmeOzeti(
        kisi: 20,
        basliklar: {
          DegerlendirmeBasligi.kultur: 4,
          DegerlendirmeBasligi.deneyim: 4,
        },
      ),
    )!;
    expect(find.text('MOLA ${p.round()}/10'), findsOneWidget);
    expect(find.byKey(const ValueKey('degerlendir')), findsOneWidget);
  });

  testWidgets('uğranan yerde form açılır ve seçim gönderilir', (t) async {
    final kayit = <String>[];
    final depo = DegerlendirmeDeposu(
      sunucu({'kisi': 0, 'basliklar': {}, 'benim': {}}, kayit: kayit),
    );
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ZiyaretciDegerlendirmesi(mekan: muze, depo: depo),
        ),
      ),
    );
    await bekle(t);
    expect(find.text('Burayı değerlendir'), findsOneWidget);
    await t.tap(find.byKey(const ValueKey('degerlendir')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('deger-kultur-3')));
    await t.pump();
    await t.tap(find.byKey(const ValueKey('degerlendirme-gonder')));
    await t.pumpAndSettle();
    await bekle(t);
    expect(
      kayit.where((x) => x.startsWith('degerlendir ')).single,
      contains('"kultur":3'),
    );
    expect(
      find.text('Teşekkürler, değerlendirmen kaydedildi.'),
      findsOneWidget,
    );
  });

  testWidgets('puansız işletmede düğme ve ilk puan çağrısı durur', (t) async {
    final depo = DegerlendirmeDeposu(
      sunucu({'kisi': 0, 'basliklar': {}, 'benim': {}}),
    );
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ZiyaretciDegerlendirmesi(mekan: lokanta, depo: depo),
        ),
      ),
    );
    await bekle(t);
    expect(find.text('Henüz puan yok, ilk puanı sen ver.'), findsOneWidget);
    expect(find.text('Burayı değerlendir'), findsOneWidget);
  });

  testWidgets('gidilmemiş yerde düğme ne gerektiğini söyler', (t) async {
    ziyaretSayaci = ZiyaretSayaci(sunucu(const {}));
    addTearDown(() => ziyaretSayaci = null);
    final depo = DegerlendirmeDeposu(
      sunucu({'kisi': 1, 'basliklar': {}, 'benim': {}}),
    );
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ZiyaretciDegerlendirmesi(mekan: lokanta, depo: depo),
        ),
      ),
    );
    await bekle(t);
    expect(find.text('Puan, 3 kişi değerlendirince görünür.'), findsOneWidget);
    await t.tap(find.byKey(const ValueKey('degerlendir')));
    await t.pumpAndSettle();
    expect(
      find.textContaining('Buraya gidince değerlendirebilirsin'),
      findsOneWidget,
    );
    // Yazı düğmenin hemen altında: alttan açılan yer penceresi örtmez.
    expect(find.byType(SnackBar), findsNothing);
    final dugme = t.getRect(find.byKey(const ValueKey('degerlendir')));
    final bilgi = t.getRect(
      find.byKey(const ValueKey('degerlendirme-bilgisi')),
    );
    expect(bilgi.top - dugme.bottom, inInclusiveRange(-4, 12));
    expect(find.byKey(const ValueKey('degerlendirme-gonder')), findsNothing);
  });
}
