import 'package:flutter_test/flutter_test.dart';
import 'package:mola/durum/test_notlari.dart';

void main() {
  test('ölçüm oranları hesaplanır ve dışa aktarılır', () {
    var simdi = DateTime(2026, 12, 16, 14);
    final n = TestNotlari(saat: () => simdi);
    expect(n.kalkisOrani, isNull);
    n.olay(OlayTuru.molaBasladi, mekanAdi: 'Tahmis');
    n.olay(OlayTuru.molaBasladi);
    simdi = simdi.add(const Duration(minutes: 47));
    n.olay(OlayTuru.masadanKalkti, dakika: 47, sayacBitti: true);
    n.olay(OlayTuru.oneriGosterildi, mekanAdi: 'Bayazhan');
    n.olay(OlayTuru.oneriyeGidildi, mekanAdi: 'Bayazhan');
    n.bildir(
      GeriBildirimTuru.kulturelDegil,
      mekanAdi: 'Bir kafe',
      not: '  zincir dükkân ',
    );
    expect(n.kalkisOrani, 50);
    expect(n.oneriOrani, 100);
    final metin = n.disaAktar();
    expect(metin, contains('Masadan kalkış: 1 (%50)'));
    expect(metin, contains('Ortalama kalkış: molanın 47. dakikası'));
    expect(metin, contains('Sayaç bitince kalkan: 1 / 1'));
    expect(
      metin,
      contains('Bu yer kültürel değil · Bir kafe · "zincir dükkân"'),
    );
  });

  test('notlar kaydedilir ve yeniden yüklenir', () async {
    final depo = BellekTestNotlariDeposu();
    final a = TestNotlari(depo: depo);
    a.bildir(
      GeriBildirimTuru.eksikYer,
      mekanAdi: 'Yesemek',
      enlem: 37,
      boylam: 36.6,
    );
    a.olay(OlayTuru.molaBasladi);
    await Future<void>.delayed(Duration.zero);
    final b = TestNotlari(depo: depo);
    await b.yukle();
    expect(b.bildirimler.single.mekanAdi, 'Yesemek');
    expect(b.bildirimler.single.enlem, 37);
    expect(b.sayi(OlayTuru.molaBasladi), 1);
    b.sifirla();
    expect(b.bildirimler, isEmpty);
    expect(b.olaylar, isEmpty);
  });
}
