import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/durum/hareketsizlik_puani.dart';
import 'package:mola/model/mekan.dart';

/// Enlemde 0,001 derece yaklaşık 111 metre.
const oturulan = LatLng(37.0, 37.38);

LatLng kuzey(double metre) =>
    LatLng(oturulan.latitude + metre / 111000, oturulan.longitude);

Mekan yer(String id, MekanTuru tur, double metre, {int? gezme}) => Mekan(
  id: id,
  ad: id,
  tur: tur,
  konum: kuzey(metre),
  ozet: '',
  hikaye: '',
  kaynak: '',
  gezmeSuresiDk: gezme,
);

void main() {
  final t0 = DateTime(2026, 12, 16, 15);
  DateTime dk(int d) => t0.add(Duration(minutes: d));
  List<OdulTuru> turler(List<Odul> o) => [for (final x in o) x.tur];

  group('yürüyüş puanı', () {
    test('haberden hemen sonra kalkıp 10 dakika yürüyen 100 + 50 alır', () {
      final p = HareketsizlikPuani()..haberVerildi(oturulan, t0, sira: 1);
      expect(p.konum(kuzey(150), dk(3)), isEmpty);
      p.yuruyus(400);
      expect(p.konum(kuzey(550), dk(8)), isEmpty, reason: '10 dk dolmadı');
      p.yuruyus(300);
      final o = p.konum(kuzey(850), dk(13));
      expect(turler(o), [OdulTuru.yuruyus, OdulTuru.hizliKalkis]);
      expect(o[0].puan, 100);
      expect(o[1].puan, 50);
      // Bir kez verilir.
      p.yuruyus(800);
      expect(p.konum(kuzey(1600), dk(30)), isEmpty);
    });

    test('2. ve 3. saatin haberinde 150 alır; geç kalkan ek almaz', () {
      final p = HareketsizlikPuani()..haberVerildi(oturulan, t0, sira: 2);
      p.konum(kuzey(150), dk(20));
      p.yuruyus(800);
      final o = p.konum(kuzey(900), dk(31));
      expect(turler(o), [OdulTuru.yuruyus]);
      expect(o.single.puan, 150);
    });

    test('kısa yürüyüş ya da araçla gitmek puan getirmez', () {
      final p = HareketsizlikPuani()..haberVerildi(oturulan, t0, sira: 1);
      p.konum(kuzey(150), dk(2));
      p.yuruyus(300);
      expect(p.konum(kuzey(3000), dk(20)), isEmpty);
    });

    test('mola bitişinin haberinde yalnız keşif puanı var', () {
      final p = HareketsizlikPuani()..haberVerildi(oturulan, t0);
      p.konum(kuzey(150), dk(2));
      p.yuruyus(1000);
      expect(p.konum(kuzey(1200), dk(20)), isEmpty);
    });

    test('4 saat sonra puan verilmez', () {
      final p = HareketsizlikPuani()..haberVerildi(oturulan, t0, sira: 1);
      p.yuruyus(1000);
      expect(p.konum(kuzey(1200), dk(250)), isEmpty);
      expect(p.suruyor, isFalse);
    });
  });

  group('keşif puanı', () {
    final muze = yer('muze', MekanTuru.muze, 800, gezme: 60);

    test('seçilen yerde gezme süresinin üçte biri kalınca 300 alır', () {
      final p = HareketsizlikPuani()..haberVerildi(oturulan, t0, sira: 1);
      p.hedefSecildi(muze, dk(1));
      p.konum(kuzey(150), dk(2));
      p.yuruyus(700);
      // Varış: yürüyüş puanı da bu adımda gelir.
      expect(turler(p.konum(kuzey(790), dk(12))), [
        OdulTuru.yuruyus,
        OdulTuru.hizliKalkis,
      ]);
      expect(p.konum(kuzey(800), dk(25)), isEmpty, reason: '13 dk < 20 dk');
      final o = p.konum(kuzey(810), dk(32));
      expect(turler(o), [OdulTuru.kesif]);
      expect(o.single.puan, 300);
      expect(o.single.yerAdi, 'muze');
      expect(p.suruyor, isFalse, reason: 'kazanılacak bir şey kalmadı');
    });

    test('içeride konum gelmese de arada ayrılmadıysa süre sayılır', () {
      final p = HareketsizlikPuani()..haberVerildi(oturulan, t0, sira: 1);
      p.hedefSecildi(muze, dk(0));
      p.konum(kuzey(790), dk(10));
      // Müzenin içinde 25 dakika konum yok; çıkarken kapıda görünür.
      final o = p.konum(kuzey(860), dk(35));
      expect(turler(o), contains(OdulTuru.kesif));
    });

    test('erken ayrılan alamaz; dönüp yeniden kalırsa süre baştan sayılır', () {
      final p = HareketsizlikPuani()..haberVerildi(oturulan, t0, sira: 1);
      p.hedefSecildi(muze, dk(0));
      p.konum(kuzey(800), dk(10));
      p.konum(kuzey(800), dk(20));
      p.konum(kuzey(1100), dk(22)); // ayrıldı
      expect(
        turler(p.konum(kuzey(800), dk(35))),
        isNot(contains(OdulTuru.kesif)),
      );
      expect(turler(p.konum(kuzey(800), dk(55))), contains(OdulTuru.kesif));
    });

    test('seçilmeyen yere gitmek keşif puanı getirmez', () {
      final p = HareketsizlikPuani()..haberVerildi(oturulan, t0, sira: 1);
      p.konum(kuzey(800), dk(10));
      expect(
        turler(p.konum(kuzey(800), dk(60))),
        isNot(contains(OdulTuru.kesif)),
      );
    });

    test('seyir noktasında gidiş-dönüş süresi dolunca verilir', () {
      // 800 m: 10 dk yürüme, gidiş-dönüş 20 dk.
      final seyir = yer('seyir', MekanTuru.seyirNoktasi, 800);
      expect(gezilmezMi(seyir), isTrue);
      final p = HareketsizlikPuani()..haberVerildi(oturulan, t0, sira: 1);
      p.hedefSecildi(seyir, dk(0));
      p.konum(kuzey(150), dk(1));
      expect(
        turler(p.konum(kuzey(800), dk(11))),
        isNot(contains(OdulTuru.kesif)),
      );
      // Dönmesi gerekmez; yerde ya da yakınında görülmesi yeter.
      expect(turler(p.konum(kuzey(790), dk(21))), contains(OdulTuru.kesif));
    });

    test('seyir noktasından dönerken de puan verilir', () {
      final seyir = yer('seyir', MekanTuru.seyirNoktasi, 800);
      final p = HareketsizlikPuani()..haberVerildi(oturulan, t0, sira: 1);
      p.hedefSecildi(seyir, dk(0));
      p.konum(kuzey(150), dk(1));
      p.konum(kuzey(800), dk(11));
      // Manzaraya bakıp geri dönüyor; yerden uzaklaştı.
      p.konum(kuzey(500), dk(15));
      expect(turler(p.konum(kuzey(200), dk(21))), contains(OdulTuru.kesif));
    });

    test('kalma süresi gezme süresinin üçte biri, en az 5 dakika', () {
      expect(kalmaDakikasi(muze), 20);
      expect(kalmaDakikasi(yer('k', MekanTuru.tarihiAlan, 0, gezme: 12)), 5);
      expect(gezilmezMi(yer('c', MekanTuru.tarihiAlan, 0, gezme: 10)), isTrue);
    });
  });
}
