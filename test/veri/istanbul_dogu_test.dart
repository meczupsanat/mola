import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/dil.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/guvenlik.dart';
import 'package:mola/veri/mekanlar/istanbul_koklu.dart';
import 'package:mola/veri/mekanlar/istanbul_simge.dart';
import 'package:mola/veri/mekanlar/osm_dogu.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/veri/pilot_mekanlar_en.dart';
import 'package:mola/veri/semtler.dart';
import 'package:mola/veri/yemek_turleri.dart';

void main() {
  test('İstanbul\'un doğusu, kuzeyi ve Adalar boş değil', () {
    final ilceler = <String, int>{};
    for (final m in osmDoguMekanlari) {
      final ilce = yerSemtleri[m.id]?.$2;
      expect(ilce, isNotNull, reason: m.id);
      ilceler[ilce!] = (ilceler[ilce] ?? 0) + 1;
    }
    for (final ilce in [
      'Adalar',
      'Maltepe',
      'Kartal',
      'Pendik',
      'Tuzla',
      'Ataşehir',
      'Ümraniye',
      'Sancaktepe',
      'Çekmeköy',
      'Beykoz',
      'Şile',
      'Çatalca',
    ]) {
      expect(ilceler[ilce] ?? 0, greaterThan(2), reason: ilce);
    }
  });

  test('yeni yerlerin İngilizcesi var; kent lokantası yok', () {
    for (final m in [...osmDoguMekanlari, ...kokluLezzetler]) {
      expect(mekanCevirileri[m.id], isNotNull, reason: m.id);
      expect(m.ad.toLowerCase(), isNot(contains('kent lokanta')));
    }
  });

  test('köklü lezzetlerin türü ve semti yazılı, markanın tek dükkânı var', () {
    for (final m in kokluLezzetler) {
      expect(m.tur, MekanTuru.molaNoktasi);
      expect(yemekTurleri[m.id], isNotNull, reason: m.id);
      expect(yerSemtleri[m.id]?.$2, isNotNull, reason: m.id);
      expect(m.puan!.toplam, greaterThanOrEqualTo(7), reason: m.id);
    }
    // Zincirleşen markanın yalnız en eski dükkânı haritada.
    for (final marka in [
      'Hacı Bekir',
      'Cafer Erol',
      'Baylan',
      'Güllüoğlu',
      'Cemilzade',
      'Hafız Mustafa',
      'Beyaz Fırın',
    ]) {
      final sayi = pilotMekanlar
          .where((m) => yerSemtleri[m.id]?.$2 != null)
          .where((m) => m.konum.longitude < 30 && m.ad.contains(marka))
          .length;
      expect(sayi, 1, reason: marka);
    }
  });

  test('yeme içme türlerinin Arapçası var, meyhaneler alkollü sayılır', () {
    final once = dilAyari.value;
    addTearDown(() => dilAyari.value = once);
    for (final e in yemekTurleri.entries) {
      dilAyari.value = Dil.ar;
      expect(
        dil(e.value.$1, e.value.$2),
        isNot(e.value.$2),
        reason: e.value.$1,
      );
      if (e.value.$1.contains('Meyhane')) {
        expect(alkolluYerler, contains(e.key));
      }
    }
  });

  test('şehrin simgesi olan yerler haritada', () {
    final adlar = pilotMekanlar.map((m) => m.ad).join('\n');
    for (final ad in [
      'Kız Kulesi',
      'Galata Kulesi',
      'Galata Köprüsü',
      'Yıldız Sarayı',
      'Dolmabahçe Sarayı',
      'Topkapı Sarayı',
      'Ayasofya',
      'Rumeli Hisarı',
      'Çiçek Pasajı',
      'Feshane',
      'Yerebatan Sarnıcı',
      'Splendid Palas',
      'Turing Yüzyıllık Markalar Müzesi',
    ]) {
      expect(adlar, contains(ad), reason: ad);
    }
    for (final m in simgeYerler) {
      expect(mekanCevirileri[m.id], isNotNull, reason: m.id);
      expect(yerSemtleri[m.id], isNotNull, reason: m.id);
    }
  });

  test('sokak aydınlatması bütün ili kapsar', () {
    final i = AydinlatmaIzgarasi.json(
      jsonDecode(File('assets/aydinlatma/istanbul.json').readAsStringSync())
          as Map<String, dynamic>,
    );
    for (final p in const [
      LatLng(41.177, 29.61), // Şile
      LatLng(40.875, 29.235), // Pendik
      LatLng(40.873, 29.128), // Büyükada
      LatLng(41.142, 28.463), // Çatalca
    ]) {
      expect(i.iceriyor(p), isTrue);
    }
    expect(i.acik.length, greaterThan(40000));
  });
}
