import 'package:mola/veri/calisma_saatleri.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/model/calisma_saatleri.dart';

/// Türkiye saatiyle bir an (UTC+3).
DateTime tr(int ay, int gun, int saat, [int dk = 0]) =>
    DateTime.utc(2026, ay, gun, saat - 3, dk);

void main() {
  tearDown(() => dilAyari.value = Dil.tr);

  // 17 Aralık 2026 perşembe; 21 Aralık pazartesi.
  final muze = CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '17:00', sonGiris: '16:30')],
      kapaliGunler: {1},
    ),
    yaz: herGun(
      [Aralik.saat('09:00', '19:00', sonGiris: '18:30')],
      kapaliGunler: {1},
    ),
    kaynak: 'deneme',
    dogrulandi: '17 Aralık 2026',
  );

  test('açıkken kapanış saatini söyler', () {
    final d = muze.durum(tr(12, 17, 10))!;
    expect(d.acik, Acik.acik);
    expect(d.yazi, 'Açık - kapanış 17:00');
    expect(d.gidilir, isTrue);
  });

  test('son girişe az kala uyarır, sonra girişleri kapatır', () {
    final d = muze.durum(tr(12, 17, 16, 0))!;
    expect(d.acik, Acik.kapanmakUzere);
    expect(d.yazi, 'Son giriş 16:30, 30 dk kaldı');
    final b = muze.durum(tr(12, 17, 16, 40))!;
    expect(b.acik, Acik.girisBitti);
    expect(b.gidilir, isFalse);
  });

  test('kapalıyken bir sonraki açılışı söyler', () {
    expect(muze.durum(tr(12, 17, 20))!.yazi, 'Kapalı - açılış 09:00');
    expect(muze.durum(tr(12, 17, 7))!.yazi, 'Kapalı - açılış 09:00');
    // Pazartesi sabahı gün boyu kapalı: bir saat sonra açılacak sanılmasın.
    expect(muze.durum(tr(12, 21, 8))!.yazi, 'Kapalı - açılış yarın 09:00');
    // Pazar akşamı: pazartesi kapalı, salı açılır.
    expect(muze.durum(tr(12, 20, 18))!.yazi, 'Kapalı - açılış salı 09:00');
  });

  test('yazın yaz saatleri geçerli', () {
    expect(muze.durum(tr(7, 16, 17))!.acik, Acik.acik);
    expect(muze.durum(tr(12, 17, 18))!.acik, Acik.kapali);
  });

  test('gece yarısını geçen aralık', () {
    final kahve = CalismaSaatleri(
      kis: herGun([Aralik.saat('10:00', '01:00')]),
      kaynak: 'deneme',
      dogrulandi: '17 Aralık 2026',
    );
    expect(kahve.durum(tr(12, 17, 23, 30))!.acik, Acik.acik);
    expect(kahve.durum(tr(12, 18, 0, 30))!.acik, Acik.kapanmakUzere);
    expect(kahve.durum(tr(12, 18, 2))!.acik, Acik.kapali);
  });

  test('gece yarısını geçen aralıkta son giriş ertesi gün', () {
    final sahne = CalismaSaatleri(
      kis: herGun([Aralik.saat('18:00', '02:00', sonGiris: '01:00')]),
      kaynak: 'deneme',
      dogrulandi: '29 Aralık 2026',
    );
    expect(sahne.durum(tr(12, 17, 19))!.acik, Acik.acik);
    final uyari = sahne.durum(tr(12, 18, 0, 30))!;
    expect(uyari.acik, Acik.kapanmakUzere);
    expect(uyari.yazi, contains('01:00'));
    expect(uyari.yazi, isNot(contains('25:00')));
    expect(sahne.durum(tr(12, 18, 1, 30))!.acik, Acik.girisBitti);
  });

  test('yaz saati bilinmiyorsa yazın açılışı yazılmaz', () {
    final yer = CalismaSaatleri(
      kis: herGun([Aralik.saat('09:00', '17:00')]),
      yazBilinmiyor: true,
      kaynak: 'deneme',
      dogrulandi: '29 Aralık 2026',
    );
    // 31 Mart akşamı kapalı; ertesi gün 1 Nisan, yaz.
    final d = yer.durum(tr(3, 31, 20))!;
    expect(d.acik, Acik.kapali);
    expect(d.saat, isNull);
  });

  test('her zaman açık yer', () {
    const meydan = CalismaSaatleri.herZamanAcik(
      kaynak: 'deneme',
      dogrulandi: '17 Aralık 2026',
    );
    expect(meydan.durum(tr(12, 17, 3))!.acik, Acik.acik);
    expect(meydan.durum(tr(12, 17, 3))!.yazi, 'Açık');
  });

  test('cihaz saati başka dilimde olsa da Türkiye saatine bakar', () {
    // Londra'da 07:30 = Türkiye'de 10:30.
    final d = muze.durum(DateTime.utc(2026, 12, 17, 7, 30))!;
    expect(d.acik, Acik.acik);
  });

  test('yalnız kış saati biliniyorsa yazın saat bilinmez', () {
    final kisCalisan = CalismaSaatleri(
      kis: herGun([Aralik.saat('09:00', '17:00')]),
      yazIlkAy: 4,
      yazSonAy: 9,
      yazBilinmiyor: true,
      kaynak: 'deneme',
      dogrulandi: '17 Aralık 2026',
    );
    expect(kisCalisan.durum(tr(12, 17, 10))!.acik, Acik.acik);
    expect(kisCalisan.durum(tr(7, 16, 10)), isNull);
  });

  test('Arapçada kapalı açılış yazısı Türkçe sızdırmaz', () {
    dilAyari.value = Dil.ar;
    final yarin = const SaatDurumu(
      Acik.kapali,
      saat: 540,
      gunSonra: 1,
      gunYaz: true,
    ).yazi;
    expect(yarin, contains('غدًا'));
    expect(yarin, isNot(contains('yarın')));
    final pazartesi = const SaatDurumu(
      Acik.kapali,
      saat: 540,
      gunSonra: 2,
      gun: 1,
      gunYaz: true,
    ).yazi;
    expect(pazartesi, contains('الاثنين'));
    expect(pazartesi, isNot(contains('pazartesi')));
  });

  group('tatil günleri', () {
    DateTime tr(int y, int a, int g, int s) => DateTime.utc(y, a, g, s - 3);
    SaatDurumu? durum(String id, DateTime t) => calismaSaatleri[id]!.durum(t);

    test('1 Ocak kapalı diyen yer o gün kapalı, ertesi gün açık', () {
      final d = durum('topkapi-sarayi', tr(2027, 1, 1, 12))!;
      expect(d.acik, Acik.kapali);
      expect(d.gunSonra, 1);
      expect(d.saat, 9 * 60);
      expect(durum('topkapi-sarayi', tr(2027, 1, 2, 12))!.gidilir, isTrue);
    });

    test('yılbaşından önceki akşam açılış 2 Ocak diye yazar', () {
      final d = durum('osm-n5081442512', tr(2026, 12, 31, 20))!;
      expect(d.acik, Acik.kapali);
      expect(d.gunSonra, 2);
      expect(d.gunYaz, isTrue);
    });

    test('bayramın ilk günü kapalı; Topkapı Kurban Bayramı\'nda açık', () {
      // 9 Mart 2027 salı, 16 Mayıs 2027 pazar.
      expect(durum('osm-n5081442512', tr(2027, 3, 9, 12))!.acik, Acik.kapali);
      expect(durum('osm-n5081442512', tr(2027, 5, 16, 12))!.acik, Acik.kapali);
      expect(durum('topkapi-sarayi', tr(2027, 5, 16, 12))!.gidilir, isTrue);
      expect(durum('osm-n5081442512', tr(2027, 3, 10, 12))!.gidilir, isTrue);
    });

    test('resmî tatillerde kapalı yer ulusal günde de kapalı', () {
      expect(durum('osm-w685291099', tr(2027, 10, 29, 12))!.acik, Acik.kapali);
      expect(durum('osm-w685291099', tr(2027, 3, 11, 12))!.acik, Acik.kapali);
      expect(durum('osm-w685291099', tr(2027, 10, 28, 12))!.gidilir, isTrue);
    });

    test('tatil bilgisi olmayan yerin saati değişmez', () {
      final s = CalismaSaatleri(
        kis: herGun([Aralik.saat('09:00', '18:00')]),
        kaynak: 'x',
        dogrulandi: 'x',
      );
      expect(s.durum(tr(2027, 1, 1, 12))!.gidilir, isTrue);
    });

    test('notunda yılbaşı ya da 1 Ocak kapalı yazan her yer işaretli', () {
      for (final MapEntry(:key, :value) in calismaSaatleri.entries) {
        final n = value.not?.toLowerCase() ?? '';
        if (n.contains('kapalı') &&
            (n.contains('1 ocak') || n.contains('yılbaşı'))) {
          expect(value.kapaliTatiller, contains(Tatil.yilbasi), reason: key);
        }
      }
    });
  });
}
