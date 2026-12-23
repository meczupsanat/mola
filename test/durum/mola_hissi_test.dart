import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/puanlar.dart';
import 'package:mola/ekran/puanlarim.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/durum/mola_hissi.dart';
import 'package:mola/durum/seri.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/hareket.dart';

const merkez = LatLng(37.0, 37.38);

Mekan yer(String id, MekanTuru tur, double metre) => Mekan(
  id: id,
  ad: id,
  tur: tur,
  konum: LatLng(merkez.latitude + metre / 111000, merkez.longitude),
  ozet: '',
  hikaye: '',
  kaynak: '',
);

LatLng kuzeye(double metre) =>
    LatLng(merkez.latitude + metre / 111000, merkez.longitude);

void main() {
  final pazartesi = DateTime(2026, 12, 21, 10);

  group('izleyici', () {
    test('uğranan yerden 150 metre uzaklaşınca bir kez sorar', () {
      final iz = MolaHissiIzleyici();
      final park = yer('park', MekanTuru.dogaAlani, 0);
      iz.ugradi(park, pazartesi);
      expect(iz.konum(kuzeye(50), pazartesi), isNull);
      expect(iz.konum(kuzeye(200), pazartesi)?.id, 'park');
      expect(iz.konum(kuzeye(400), pazartesi), isNull);
    });

    test('günde en çok bir kez sorar, ertesi gün yeniden', () {
      final iz = MolaHissiIzleyici();
      final a = yer('a', MekanTuru.muze, 0);
      iz.ugradi(a, pazartesi);
      expect(iz.konum(kuzeye(300), pazartesi), isNotNull);
      final ikinci = pazartesi.add(const Duration(hours: 2));
      iz.ugradi(a, ikinci);
      expect(iz.konum(kuzeye(300), ikinci), isNull);
      final yarin = pazartesi.add(const Duration(days: 1));
      iz.ugradi(a, yarin);
      expect(iz.konum(kuzeye(300), yarin), isNotNull);
    });
  });

  group('cevaplar', () {
    MolaHissiKaydi k(DateTime z, MekanTuru t, MolaHissi h) =>
        MolaHissiKaydi(zaman: z, tur: t, his: h);

    test('haftalık cümle sayıyı ve en çok iyi gelen türleri söyler', () {
      final hafta = [
        k(pazartesi, MekanTuru.dogaAlani, MolaHissi.dahaIyi),
        k(pazartesi, MekanTuru.dogaAlani, MolaHissi.dahaIyi),
        k(pazartesi, MekanTuru.muze, MolaHissi.dahaIyi),
        k(pazartesi, MekanTuru.tarihiAlan, MolaHissi.dahaIyi),
        k(pazartesi, MekanTuru.carsiPazar, MolaHissi.dahaYorgun),
      ];
      expect(
        haftalikMolaCumlesi(hafta),
        'Bu hafta 5 molanın 4\'ü iyi geldi; en çok parklar ve müzeler.',
      );
      expect(haftalikMolaCumlesi([]), isNull);
    });

    test('iyi gelen türler yorgun bırakanlardan fazla olmalı', () {
      final h = MolaHisleri();
      h.ekle(k(pazartesi, MekanTuru.dogaAlani, MolaHissi.dahaIyi));
      h.ekle(k(pazartesi, MekanTuru.dogaAlani, MolaHissi.dahaIyi));
      h.ekle(k(pazartesi, MekanTuru.carsiPazar, MolaHissi.dahaIyi));
      h.ekle(k(pazartesi, MekanTuru.carsiPazar, MolaHissi.dahaYorgun));
      expect(h.iyiGelenTurler(), {MekanTuru.dogaAlani: 2});
    });

    test('son cevap "Daha yorgun" ise üç saat yorgun sayılır', () {
      final h = MolaHisleri();
      h.ekle(k(pazartesi, MekanTuru.muze, MolaHissi.dahaYorgun));
      expect(h.yorgunMu(pazartesi.add(const Duration(hours: 1))), isTrue);
      expect(h.yorgunMu(pazartesi.add(const Duration(hours: 4))), isFalse);
    });

    test('kayıt telefonda saklanır ve geri yüklenir', () async {
      final depo = BellekMolaHissiDeposu();
      final h = MolaHisleri(depo: depo)
        ..ekle(k(pazartesi, MekanTuru.muze, MolaHissi.ayni));
      h.izleyici.konum(merkez, pazartesi);
      final yeni = MolaHisleri(depo: depo);
      await yeni.yukle();
      expect(yeni.kayitlar.single.his, MolaHissi.ayni);
      expect(yeni.kayitlar.single.tur, MekanTuru.muze);
    });

    test('gün sonu özetine bugünkü iyi molalar eklenir', () {
      final metin = gunSonuOzeti(
        metre: 3000,
        gezilen: 1,
        puan: 400,
        haftalik: 2,
        molaCumlesi: gunlukMolaCumlesi([
          k(pazartesi, MekanTuru.dogaAlani, MolaHissi.dahaIyi),
        ]),
      );
      expect(metin, contains('Bugünkü molan iyi geldi.'));
    });
  });

  group('öneriler', () {
    test('yorgunken uzak yerler önerilmez, oturulacak yer öne geçer', () {
      final mekanlar = [
        yer('uzak-tarih', MekanTuru.tarihiAlan, 900),
        yer('yakin-seyir', MekanTuru.seyirNoktasi, 300),
        yer('park', MekanTuru.dogaAlani, 400),
      ];
      final normal = hareketOnerileri(merkez, mekanlar);
      expect(normal.map((m) => m.id), contains('uzak-tarih'));
      final yorgun = hareketOnerileri(merkez, mekanlar, yorgun: true);
      expect(yorgun.map((m) => m.id), isNot(contains('uzak-tarih')));
      expect(yorgun.first.id, 'park');
    });

    test('molası iyi gelen tür daha uzakta olsa da öne çıkar', () {
      final mekanlar = [
        yer('seyir', MekanTuru.seyirNoktasi, 300),
        yer('park', MekanTuru.dogaAlani, 450),
      ];
      expect(hareketOnerileri(merkez, mekanlar).first.id, 'seyir');
      expect(
        hareketOnerileri(
          merkez,
          mekanlar,
          iyiGelen: {MekanTuru.dogaAlani: 2},
        ).first.id,
        'park',
      );
    });
  });

  testWidgets('Puanlarım bu haftanın mola tablosunu gösterir', (t) async {
    final simdi = DateTime(2026, 12, 23, 18);
    final h = MolaHisleri()
      ..ekle(
        MolaHissiKaydi(
          zaman: simdi,
          tur: MekanTuru.dogaAlani,
          his: MolaHissi.dahaIyi,
        ),
      );
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PuanlarimSayfasi(
            puanlar: Puanlar(),
            molaHisleri: h,
            saat: () => simdi,
          ),
        ),
      ),
    );
    final yazi = t.widget<Text>(find.byKey(const ValueKey('mola-hissi-ozeti')));
    expect(yazi.data, contains('1 molanın 1'));
  });
}
