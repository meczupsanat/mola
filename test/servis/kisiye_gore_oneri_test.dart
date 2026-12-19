import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/gunes.dart';
import 'package:mola/servis/hareket.dart';
import 'package:mola/servis/liste_deposu.dart';
import 'package:mola/veri/ozel_gunler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

/// Enlemde 0,001 derece yaklaşık 111 metre.
const oturulan = LatLng(37.0, 37.38);

Mekan yer(String id, MekanTuru tur, double metre) => Mekan(
  id: id,
  ad: id,
  tur: tur,
  konum: LatLng(oturulan.latitude + metre / 111000, oturulan.longitude),
  ozet: '',
  hikaye: '',
  kaynak: '',
);

void main() {
  // Öğleden sonra, gün batımından uzak; kapılı yerler saatsiz önerilmediği
  // için örneklerde açık hava ve tarihî alanlar kullanılır.
  final ogle = DateTime.utc(2026, 12, 16, 9);

  group('gün batımı', () {
    const istanbul = LatLng(41.01, 28.97);
    test('İstanbul\'da yaz ve kış gün batımı birkaç dakika içinde doğru', () {
      // Yaklaşık değerler: 21 Haziran 20.39, 21 Aralık 17.41 (UTC+3).
      final yaz = gunBatimi(istanbul, DateTime.utc(2026, 6, 21))!;
      final kis = gunBatimi(istanbul, DateTime.utc(2026, 12, 21))!;
      expect(
        yaz.difference(DateTime.utc(2026, 6, 21, 17, 39)).inMinutes.abs(),
        lessThan(6),
      );
      expect(
        kis.difference(DateTime.utc(2026, 12, 21, 14, 41)).inMinutes.abs(),
        lessThan(6),
      );
    });

    test('batıştan önceki bir saat', () {
      final b = gunBatimi(istanbul, DateTime.utc(2026, 12, 21))!;
      expect(
        gunBatimiYakinMi(istanbul, b.subtract(const Duration(minutes: 30))),
        isTrue,
      );
      expect(
        gunBatimiYakinMi(istanbul, b.subtract(const Duration(minutes: 90))),
        isFalse,
      );
      expect(
        gunBatimiYakinMi(istanbul, b.add(const Duration(minutes: 5))),
        isFalse,
      );
    });
  });

  test('yağmurda ve sert rüzgârda kapalı, güzel havada açık hava', () {
    expect(oneriHavasi(yagisOlasiligi: 70, ruzgar: 5), OneriHavasi.kapali);
    expect(oneriHavasi(yagisOlasiligi: 0, ruzgar: 45), OneriHavasi.kapali);
    expect(oneriHavasi(yagisOlasiligi: 10, ruzgar: 10), OneriHavasi.guzel);
    expect(oneriHavasi(yagisOlasiligi: 40, ruzgar: 10), OneriHavasi.bilinmiyor);
  });

  group('öneri sırası', () {
    final park = yer('park', MekanTuru.dogaAlani, 300);
    final kale = yer('kale', MekanTuru.tarihiAlan, 280);
    final seyir = yer('seyir', MekanTuru.seyirNoktasi, 600);
    final hepsi = [park, kale, seyir];

    test('güzel havada park öne geçer', () {
      expect(hareketOnerileri(oturulan, hepsi, simdi: ogle).first.id, 'kale');
      expect(
        hareketOnerileri(
          oturulan,
          hepsi,
          simdi: ogle,
          hava: OneriHavasi.guzel,
        ).first.id,
        'park',
      );
    });

    test('yağmurda açık hava geriye düşer', () {
      final o = hareketOnerileri(
        oturulan,
        hepsi,
        simdi: ogle,
        hava: OneriHavasi.kapali,
      );
      expect(o.last.id, 'seyir');
      expect(o.indexWhere((m) => m.id == 'park'), greaterThan(0));
    });

    test('keşif puanı alınan tür iki kat öne çıkar', () {
      final baskaKale = yer('baska-kale', MekanTuru.tarihiAlan, -900);
      final baskaPark = yer('baska-park', MekanTuru.dogaAlani, -900);
      final o = hareketOnerileri(
        oturulan,
        [park, kale, baskaKale, baskaPark],
        simdi: ogle,
        ugranan: {'baska-kale', 'baska-park'},
        kesfedilen: {'baska-park'},
      );
      expect(o.first.id, 'park');
    });

    test('özel güne bağlı yer uzakta da olsa ilk sıraya geçer', () {
      final o = hareketOnerileri(
        oturulan,
        hepsi,
        simdi: ogle,
        oneCikan: {'seyir'},
      );
      expect(o.first.id, 'seyir');
    });

    test('gün batımından önce seyir noktası öne çıkar', () {
      final b = gunBatimi(oturulan, DateTime.utc(2026, 12, 16))!;
      final o = hareketOnerileri(
        oturulan,
        hepsi,
        simdi: b.subtract(const Duration(minutes: 40)),
      );
      expect(o.first.id, 'seyir');
    });
  });

  test('özel günde bildirim o günle açılır', () {
    final panorama = pilotMekanlar.firstWhere(
      (m) => m.id == 'panorama-25-aralik-muzesi',
    );
    final metin = oneriCumlesi(panorama.konum, [
      panorama,
    ], simdi: DateTime(2026, 12, 25, 14));
    expect(
      metin,
      startsWith(
        'Bugün Gaziantep\'in kurtuluşunun yıl dönümü (25 Aralık 1921). '
        'Panorama 25 Aralık',
      ),
    );
    expect(
      oneriCumlesi(panorama.konum, [panorama], simdi: DateTime(2026, 12, 24)),
      startsWith('Panorama 25 Aralık'),
    );
  });

  test('özel günlerin yerleri haritada var', () {
    final idler = {for (final m in pilotMekanlar) m.id};
    for (final g in ozelGunler) {
      expect(g.kaynak, isNotEmpty);
      for (final id in g.mekanlar) {
        expect(idler, contains(id), reason: '${g.ay}/${g.gun}');
      }
    }
    expect(bugunkuOzelGunler(DateTime(2027, 1, 3)).single.ay, 1);
    expect(bugunkuOzelGunler(DateTime(2027, 1, 4)), isEmpty);
  });

  test('keşfedilen yerler kaydedilir', () async {
    final depo = BellekListeDeposu();
    Listelerim(depo: depo).kesfedildi('kale');
    final yeni = Listelerim(depo: depo);
    await yeni.yukle();
    expect(yeni.kesfedilenler, {'kale'});
  });
}
