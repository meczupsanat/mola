import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/model/alerjen.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/alerjen.dart';
import 'package:mola/servis/hareket.dart';
import 'package:mola/servis/hava.dart';
import 'package:mola/servis/liste_deposu.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/veri/yemekler.dart';

Mekan yer(String id) => pilotMekanlar.firstWhere((m) => m.id == id);

void main() {
  test('her yemek kataloğa, her yer verimize bağlı', () {
    final idler = {for (final m in pilotMekanlar) m.id};
    for (final e in mekanYemekleri.entries) {
      expect(idler, contains(e.key));
      for (final y in e.value) {
        expect(yemekKatalogu.keys, contains(y), reason: e.key);
      }
    }
    for (final id in menusuDegisenler) {
      expect(idler, contains(id));
    }
  });

  test('yerin yemekleri seçilen alerjenle karşılaştırılır', () {
    const fistik = {Alerjen.kuruyemis};
    expect(
      mekanUyumu('elmacipazari-gulluoglu', fistik),
      MekanUyumu.hepsiIcerir,
    );
    expect(mekanUyumu('imam-cagdas', fistik), MekanUyumu.uygunYemekVar);
    expect(icermeyenYemekler('imam-cagdas', fistik).map((y) => y.id), [
      'alinazik',
      'patlican-kebabi',
      'lahmacun',
    ]);
    expect(mekanUyumu('imam-cagdas', const {}), MekanUyumu.bilinmiyor);
    expect(mekanUyumu('havara-gogus-mutfagi', fistik), MekanUyumu.bilinmiyor);
    expect(alerjenIpucu('elmacipazari-gulluoglu', fistik), isNull);
    expect(alerjenIpucu('lokus-ciger', const {Alerjen.sut}), contains('sor'));
  });

  test('"bazen" içerilen alerjen de hesaba katılır', () {
    const gluten = {Alerjen.gluten};
    // Boza yalnız "bazen" gluten içerir: "uyar" denmez, "sor" denir.
    expect(mekanUyumu('vefa-bozacisi', gluten), MekanUyumu.sorulmali);
    expect(icermeyenYemekler('vefa-bozacisi', gluten), isEmpty);
    final ipucu = alerjenIpucu('vefa-bozacisi', gluten)!;
    expect(ipucu, contains('içerebilir'));
    expect(ipucu, isNot(contains('uyar')));
    // Süt ve gluten: Alinazik genelde süt, lavaşı bazen gluten içerir.
    const sutGluten = {Alerjen.sut, Alerjen.gluten};
    expect(mekanUyumu('imam-cagdas', sutGluten), MekanUyumu.sorulmali);
    // Yumurta: baklava yalnız bazen yumurta içerir.
    expect(
      mekanUyumu('elmacipazari-gulluoglu', const {Alerjen.yumurta}),
      MekanUyumu.sorulmali,
    );
    // Menüsü değişen yerde elimizdeki yemeklerle "uyar" denmez.
    expect(
      mekanUyumu('yesemek-gaziantep-mutfagi', const {Alerjen.sut}),
      MekanUyumu.bilinmiyor,
    );
  });

  test('Mersin tatlıcısında dondurma, humusçuda tereyağı gizlenmez', () {
    const sut = {Alerjen.sut};
    // Asıl ürün dondurma: sütten kaçınana "uyar" denen yemekler arasında yok.
    expect(
      yemekleri('dondurmaci-halil').map((y) => y.id),
      contains('dondurma'),
    );
    expect(
      icermeyenYemekler('dondurmaci-halil', sut).map((y) => y.id),
      isNot(contains('dondurma')),
    );
    // Humus tereyağlı servis ediliyor: süt seçene ve vegana önerilmez.
    expect(mekanUyumu('kervan-humus-tarsus', sut), MekanUyumu.hepsiIcerir);
    expect(alerjenIpucu('kervan-humus-tarsus', sut), isNull);
    // Pastırmalısı da var: vejetaryene "uyar" değil "sor" denir.
    expect(
      mekanUyumu('kervan-humus-tarsus', const {Alerjen.et}),
      MekanUyumu.sorulmali,
    );
  });

  test('hassasiyete uymayan mola noktası yerine bir başkası önerilir', () {
    final baklavaci = yer('elmacipazari-gulluoglu');
    final cigerci = yer('lokus-ciger');
    // Baklavacıya yakın, ciğerciye uzak bir nokta.
    final k = LatLng(
      baklavaci.konum.latitude + 0.0012,
      baklavaci.konum.longitude,
    );
    final yakin = metre(k, baklavaci.konum);
    expect(yakin, lessThan(metre(k, cigerci.konum)));
    final mekanlar = [baklavaci, cigerci];
    final hassasiyetsiz = hareketOnerileri(k, mekanlar, enUzak: 3000);
    expect(hassasiyetsiz.single.id, baklavaci.id);
    final fistikli = hareketOnerileri(
      k,
      mekanlar,
      enUzak: 3000,
      hassasiyet: const {Alerjen.kuruyemis},
    );
    expect(fistikli.single.id, cigerci.id);
    // Tek aday seçilenleri her yemeğinde içeriyorsa hiç önerilmez.
    expect(
      hareketOnerileri(
        k,
        [baklavaci],
        enUzak: 3000,
        hassasiyet: const {Alerjen.kuruyemis},
      ),
      isEmpty,
    );

    final siginak = havaSiginaklari(
      k,
      mekanlar,
      enUzak: 3000,
      hassasiyet: const {Alerjen.kuruyemis},
    );
    expect(siginak.single.id, cigerci.id);
    // Uygun başka yer yoksa yine en yakın gösterilir.
    expect(
      havaSiginaklari(
        k,
        [baklavaci],
        enUzak: 3000,
        hassasiyet: const {Alerjen.kuruyemis},
      ).single.id,
      baklavaci.id,
    );
  });

  test('hassasiyetler telefonda saklanır ve geri okunur', () async {
    final depo = BellekListeDeposu();
    final l = Listelerim(depo: depo)
      ..hassasiyetDegistir(Alerjen.gluten)
      ..hassasiyetDegistir(Alerjen.susam);
    expect(l.hassasiyetler, {Alerjen.gluten, Alerjen.susam});
    final yeni = Listelerim(depo: depo);
    await yeni.yukle();
    expect(yeni.hassasiyetler, {Alerjen.gluten, Alerjen.susam});
    yeni.hassasiyetDegistir(Alerjen.gluten);
    expect(yeni.hassasiyetler, {Alerjen.susam});
  });

  test('Arapçada alerjen ipucu İngilizce yemek adını kullanır', () {
    dilAyari.value = Dil.ar;
    addTearDown(() => dilAyari.value = Dil.tr);
    final yemek = icermeyenYemekler('imam-cagdas', const {Alerjen.sut}).first;
    final ipucu = alerjenIpucu('imam-cagdas', const {Alerjen.sut})!;
    expect(ipucu, contains(yemek.adEn));
    expect(ipucu, isNot(contains(yemek.ad)));
  });
}

double metre(LatLng a, LatLng b) => const Distance().as(LengthUnit.Meter, a, b);
