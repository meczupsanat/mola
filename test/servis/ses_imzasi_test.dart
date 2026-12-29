import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/ses_imzasi.dart';
import 'package:mola/servis/ses_kontrol.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

class _Sahte extends SesKontrol {
  _Sahte() : super('Bir. İki.');
  int konusma = 0;

  @override
  bool get ileriGeriVar => false;
  @override
  String get kaynakYazisi => '';

  @override
  Future<void> oynat() async {
    if (!await acilisiCal()) return;
    konusma++;
  }

  @override
  Future<void> duraklat() async {}
}

void main() {
  test('ses dosyaları uygulamada', () {
    for (final y in [
      molaSesi,
      'assets/ses/marti.mp3',
      'assets/ses/kus.mp3',
      'assets/ses/su.mp3',
    ]) {
      expect(File(y).existsSync(), isTrue, reason: y);
    }
  });

  test('ortam sesi yere göre seçilir', () {
    String? ses(String id) =>
        ortamSesi(pilotMekanlar.firstWhere((m) => m.id == id));
    expect(ses('gulhane-parki'), 'assets/ses/kus.mp3');
    expect(ses('fenerbahce-feneri'), 'assets/ses/marti.mp3');
    expect(ses('ayasofya'), isNull);
    // Türkçe büyük İ: "İskele" geçen yer de martı sesini alır.
    const iskele = Mekan(
      id: 'iskele',
      ad: 'Kadıköy İskelesi',
      tur: MekanTuru.tarihiAlan,
      konum: LatLng(40.99, 29.02),
      ozet: '',
      hikaye: '',
      kaynak: '',
    );
    expect(ortamSesi(iskele), 'assets/ses/marti.mp3');
  });

  test(
    'açılış bir kez çalar; sürerken ikinci dokunuş anlatımı ikiletmez',
    () async {
      var acilis = 0;
      final k = _Sahte()
        ..acilis = () async {
          acilis++;
          await Future<void>.delayed(const Duration(milliseconds: 30));
        };
      final ilk = k.oynat();
      await k.oynat();
      await ilk;
      await k.oynat();
      expect(acilis, 1);
      expect(k.konusma, 2);
    },
  );

  test('açılış sürerken durdurulursa anlatım başlamaz', () async {
    var kesildi = 0;
    late void Function() bitir;
    final k = _Sahte()
      ..acilis = () {
        final c = Completer<void>();
        bitir = c.complete;
        return c.future;
      }
      ..acilisiKes = () async {
        kesildi++;
        bitir();
      };
    final ilk = k.degistir();
    await Future<void>.delayed(Duration.zero);
    expect(k.durum, SesDurumu.caliyor, reason: 'durdur düğmesi görünür');
    await k.degistir();
    await ilk;
    expect(kesildi, 1);
    expect(k.konusma, 0);
    expect(k.durum, SesDurumu.duraklatildi);
    // Sonraki dokunuşta açılışsız başlar.
    await k.degistir();
    expect(k.konusma, 1);
  });
}
