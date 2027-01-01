import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mola/servis/hata_kaydi.dart';
import 'package:mola/servis/sunucu.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  final gidenler = <List<Map<String, Object>>>[];
  HataKaydi kur({Object? hata}) {
    gidenler.clear();
    final k = HataKaydi(
      gonder: (l) async {
        if (hata != null) throw hata;
        gidenler.add(l);
      },
      surum: 'abc1234',
      sistem: 'Android 16',
    );
    addTearDown(k.temizle);
    return k;
  }

  final iz = StackTrace.fromString(
    '#0      _Harita.ciz (package:mola/ekran/harita.dart:12)\n'
    '<asynchronous suspension>\n'
    '#1      main (package:mola/main.dart:5)\n',
  );

  test('tür, kodun yeri ve sürüm gider; hesap ve konum alanı yok', () async {
    final k = kur()..ekle(StateError('No element'), iz);
    await k.simdiGonder();
    final g = gidenler.single.single;
    expect(g.keys.toSet(), {'tur', 'mesaj', 'yer', 'surum', 'sistem', 'adet'});
    expect(g['tur'], 'StateError');
    expect(g['mesaj'], 'Bad state: No element');
    expect(
      g['yer'],
      '_Harita.ciz (package:mola/ekran/harita.dart:12)\n'
      'main (package:mola/main.dart:5)',
    );
    expect(k.bekleyenler, isEmpty);
  });

  test('kişisel bilgi taşıyabilen metin kayda girmez', () {
    String m(Object h) => HataKaydi.mesajiAyikla(h);
    expect(m(const FormatException('kötü', 'adım Ayşe')), '');
    expect(m(ArgumentError.value('gizli not', 'metin')), 'metin');
    expect(m(Exception('ali@ornek.com')), '');
    expect(m(PlatformException(code: 'izin', message: 'Ayşe')), 'izin');
    final t = m(
      StateError(
        'yer 41.00858, 28.980171 https://a.b/c?k=1 ali@ornek.com\nikinci',
      ),
    );
    expect(t, 'Bad state: yer #, # <adres> <e-posta>');
  });

  test('internet kesintisi hata sayılmaz', () {
    final k = kur()
      ..ekle(const SocketException('x'), iz)
      ..ekle(TimeoutException('x'), iz)
      ..ekle(http.ClientException('x'), iz)
      ..ekle(const SunucuHatasi(500, 'x'), iz);
    expect(k.bekleyenler, isEmpty);
  });

  test('aynı hata bir kez yazılır ve sayılır; sıra sınırlıdır', () {
    final k = kur();
    for (var i = 0; i < 60; i++) {
      k.ekle(StateError('aynı'), iz);
    }
    expect(k.bekleyenler.single['adet'], 60);
    for (var i = 0; i < 40; i++) {
      k.ekle(StateError('farklı ${'x' * i}'), iz);
    }
    expect(k.bekleyenler.length, HataKaydi.enCok);
  });

  test('internet yokken bekler, açılışta yeniden gider', () async {
    final k = kur(hata: const SocketException('yok'))
      ..ekle(StateError('a'), iz);
    await k.simdiGonder();
    expect(k.bekleyenler, hasLength(1));
    final y = kur();
    await y.baslat();
    expect(y.bekleyenler, hasLength(1));
    await y.simdiGonder();
    expect(gidenler.single, hasLength(1));
    final z = kur();
    await z.baslat();
    expect(z.bekleyenler, isEmpty);
  });

  test('sunucunun almadığı kayıt sırayı kilitlemez', () async {
    final k = kur(hata: const SunucuHatasi(400, ''))..ekle(StateError('a'), iz);
    await k.simdiGonder();
    expect(k.bekleyenler, isEmpty);
  });

  test('çökme ve donma bir kez yazılır', () async {
    final k = kur();
    final liste = [
      {'neden': 'donma', 'zaman': 2000, 'yer': 'at a.b.C.d'},
      {'neden': 'cokme-yerel', 'zaman': 1000, 'yer': ''},
    ];
    await k.kapanislariEkle(liste);
    expect(
      [for (final e in k.bekleyenler) e['tur']],
      ['kapanış: donma', 'kapanış: cokme-yerel'],
    );
    await k.simdiGonder();
    await k.kapanislariEkle(liste);
    expect(k.bekleyenler, isEmpty);
  });

  test('sunucudaki kayıtta kişi yok, 30 günde silinir', () {
    final sql = File('supabase/migrations/20270101210000_hata_kayitlari.sql')
        .readAsStringSync();
    final tablo = sql.substring(
      sql.indexOf('create table'),
      sql.indexOf('create index'),
    );
    expect(tablo, isNot(contains('kullanici')));
    expect(tablo, isNot(contains('auth.users')));
    expect(sql, contains('hata_kayitlari where gun < bugun - 30'));
  });
}
