import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/durum/arama_kontrol.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/yol_servisi.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

class _SayanServis extends YolServisi {
  final sorgular = <String>[];

  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async {
    sorgular.add(sorgu);
    return [Adres(ad: sorgu, ayrinti: '', konum: const LatLng(37.06, 37.38))];
  }

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async => null;
}

void main() {
  const yakin = LatLng(37.06, 37.38);

  test(
    'yazmayı bırakınca bir kez aranır, eski yazının sonucu atılır',
    () async {
      final servis = _SayanServis();
      final arama = AramaKontrol(servis: servis, bekleme: Duration.zero);
      arama.yaziDegisti('Kal', yakin: yakin);
      arama.yaziDegisti('Kale', yakin: yakin);
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(servis.sorgular, ['Kale']);
      expect(arama.adresler.single.ad, 'Kale');
      arama.dispose();
    },
  );

  test('iki harfte adres aranmaz, seçilen adres sonuçları kapatır', () async {
    final servis = _SayanServis();
    final arama = AramaKontrol(servis: servis, bekleme: Duration.zero);
    arama.yaziDegisti('Ka', yakin: yakin);
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect(servis.sorgular, isEmpty);
    arama.yaziDegisti('Kale', yakin: yakin);
    await Future<void>.delayed(const Duration(milliseconds: 10));
    arama.sec(arama.adresler.first);
    expect(arama.secilen?.ad, 'Kale');
    expect(arama.adresler, isEmpty);
    arama.secimiBirak();
    expect(arama.secilen, isNull);
    arama.dispose();
  });

  test('MOLA yerleri Türkçe harfe bakmadan, yakından uzağa eşleşir', () {
    final sonuc = AramaKontrol.molaEslesen(
      'KALE',
      pilotMekanlar,
      merkez: yakin,
    );
    expect(sonuc, isNotEmpty);
    expect(sonuc.length, lessThanOrEqualTo(3));
    expect(aramaBicimi('İSTANBUL'), 'istanbul');
    // Latin harfle yazılan arama da Türkçe adı bulur.
    expect(aramaBicimi('Istanbul'), aramaBicimi('İstanbul'));
    expect(aramaBicimi('Kız Kulesi'), contains(aramaBicimi('kiz')));
    expect(aramaBicimi('Hünkâr'), 'hünkar');
  });

  test(
    'adı aranan kelimeyle tutan yer, kelimenin içinde geçenden önce gelir',
    () {
      Mekan yer(String id, String ad, double enlem) => Mekan(
        id: id,
        ad: ad,
        tur: MekanTuru.tarihiAlan,
        konum: LatLng(enlem, 37.38),
        ozet: 'x',
        hikaye: 'x',
        kaynak: 'x',
      );
      final sonuc = AramaKontrol.molaEslesen('kale', [
        yer('magara', 'Kaleoğlu Mağarası', 37.0601),
        yer('kale', 'Gaziantep Kalesi', 37.07),
      ], merkez: const LatLng(37.06, 37.38));
      expect(sonuc.first.id, 'kale');
    },
  );
}
