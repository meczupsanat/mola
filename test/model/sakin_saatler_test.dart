import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/harita/gun_isigi.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/model/sakin_saatler.dart';

Mekan _yer(String ad, MekanTuru tur, {LatLng? konum}) => Mekan(
  id: 'deneme',
  ad: ad,
  tur: tur,
  konum: konum ?? const LatLng(41.0086, 28.9802),
  ozet: '',
  hikaye: '',
  kaynak: '',
);

void main() {
  test('İstanbul namaz vakitleri Diyanet takvimine birkaç dakika yakın', () {
    final v = namazVakitleri(DateTime(2026, 12, 23), 41.0086, 28.9802)!;
    // Diyanet, 23 Aralık 2026 (TSİ): imsak 06.47, öğle 13.08, ikindi 15.26.
    void yakin(DateTime t, int saat, int dakika) {
      final beklenen = DateTime.utc(2026, 12, 23, saat - 3, dakika);
      expect(t.toUtc().difference(beklenen).inMinutes.abs(), lessThan(10));
    }

    yakin(v.imsak, 6, 47);
    yakin(v.ogle, 13, 8);
    yakin(v.ikindi, 15, 26);
    // Akşam güneşin batışıdır.
    final g = gunesSaatleri(DateTime.utc(2026, 12, 23, 12), 41.0086, 28.9802)!;
    expect(v.aksam.toUtc().difference(g.batis).inMinutes.abs(), lessThan(3));
    expect(v.yatsi.isAfter(v.aksam), isTrue);
  });

  test('camide vakit girince kalabalık uyarısı, arada yok', () {
    final cami = _yer('Sultanahmet Camii', MekanTuru.tarihiAlan);
    final v = namazVakitleri(DateTime(2026, 12, 23), 41.0086, 28.9802)!;
    final vakitte = sakinlikTahmini(
      cami,
      v.ikindi.add(const Duration(minutes: 5)),
    )!;
    expect(vakitte.simdiTr, contains('ikindi'));
    final arada = sakinlikTahmini(
      cami,
      v.ogle.add(const Duration(minutes: 70)),
    )!;
    expect(arada.simdiTr, isNull);
    expect(arada.genelTr, contains('tahmini'));
  });

  test('cuma öğlesi ayrı uyarı', () {
    final cami = _yer('Ulu Camii', MekanTuru.tarihiAlan);
    // 25 Aralık 2026 cuma.
    final v = namazVakitleri(DateTime(2026, 12, 25), 41.0086, 28.9802)!;
    final t = sakinlikTahmini(cami, v.ogle.add(const Duration(minutes: 20)))!;
    expect(t.simdiTr, contains('cuma'));
  });

  test('türe göre genel kural; sahnede kural yok', () {
    expect(
      sakinlikTahmini(
        _yer('Müze', MekanTuru.muze),
        DateTime(2026, 12, 23),
      )!.genelTr,
      contains('hafta içi'),
    );
    expect(
      sakinlikTahmini(
        _yer('Sahne', MekanTuru.sanatSahne),
        DateTime(2026, 12, 23),
      ),
      isNull,
    );
  });

  test('adında Cami geçen çay bahçesi cami sayılmaz', () {
    expect(camiMi(_yer('Yeni Cami', MekanTuru.tarihiAlan)), isTrue);
    expect(
      camiMi(_yer('Cami Önü Çay Bahçesi', MekanTuru.molaNoktasi)),
      isFalse,
    );
    expect(camiMi(_yer('Sinan Paşa Camisi', MekanTuru.tarihiAlan)), isTrue);
    expect(camiMi(_yer('Cami Manzarası', MekanTuru.seyirNoktasi)), isFalse);
    expect(
      camiMi(_yer('Balıklı Mescidi Kütüphanesi', MekanTuru.tarihiAlan)),
      isFalse,
    );
    expect(
      camiMi(_yer('Selimiye Camii ve Külliyesi', MekanTuru.tarihiAlan)),
      isTrue,
    );
  });
}
