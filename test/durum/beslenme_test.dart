import 'package:flutter_test/flutter_test.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/model/alerjen.dart';
import 'package:mola/servis/alerjen.dart';
import 'package:mola/veri/yemek_turleri.dart';

void main() {
  test('vejetaryen seçince etli yemekler uymaz, humus uyar', () {
    final l = Listelerim()..beslenmeSec(Beslenme.vejetaryen);
    expect(l.hassasiyetler, contains(Alerjen.et));
    expect(l.seciliAlerjenler, isEmpty);
    // Löküs Ciğer: yalnız ciğer kebabı biliniyor, et içerir.
    expect(
      mekanUyumu('lokus-ciger', l.hassasiyetler),
      MekanUyumu.hepsiIcerir,
    );
    // Firik: bey kebabı ve humus; humus vejetaryene uyar.
    expect(
      mekanUyumu('firik-by-acioglu', l.hassasiyetler),
      MekanUyumu.uygunYemekVar,
    );
  });

  test('vegan süt ve yumurtadan da kaçınır', () {
    final l = Listelerim()..beslenmeSec(Beslenme.vegan);
    expect(l.hassasiyetler, containsAll([Alerjen.sut, Alerjen.yumurta]));
    // Güllüoğlu: yalnız baklava; tereyağlı.
    expect(
      mekanUyumu('elmacipazari-gulluoglu', l.hassasiyetler),
      MekanUyumu.hepsiIcerir,
    );
  });

  test('alkol seçeneği yalnız önerilerden çıkarır, haritadan değil', () {
    final l = Listelerim();
    expect(l.onerilmeyecekler, isEmpty);
    l.alkolsuzDegistir(true);
    expect(l.onerilmeyecekler, containsAll(alkolluYerler));
    expect(l.istenmeyenler, isEmpty);
  });

  test('et alerjen listesinde seçenek olarak görünmez', () {
    expect(Alerjen.values.where((a) => a.secilebilir).length, 14);
  });
}
