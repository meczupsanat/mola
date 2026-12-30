import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../dil.dart';
import '../model/mekan.dart';

/// Müzekart'ın geçtiği yerler. Değer, kartın geçmediği bölüm (yoksa boş).
///
/// Kaynaklar: Kültür ve Turizm Bakanlığı 2027 müze ve ören yeri tarife
/// listesi ("MüzeKart ile girilebilir" notları); Millî Saraylar için
/// ziyaret usul ve esasları (Mayıs 2026): kart saray, köşk, kasır ve
/// müzelerde geçer; Topkapı'da Harem ile Aya İrini, Dolmabahçe'de
/// Selamlık, Yıldız'da Harem, Hasbahçe ve Küçük Mabeyn hariç.
/// Müzekart Türkiye Cumhuriyeti ve KKTC vatandaşları içindir.
/// Ücretsiz yerler listede yok, çünkü kart orada bir şey değiştirmez.
const Map<String, (String, String)?> muzekartYerleri = {
  // Bakanlık müzeleri ve ören yerleri
  'arkeoloji-muzeleri': null,
  'turk-islam-eserleri-muzesi': null,
  'osm-w23236783': null, // Galata Kulesi
  'osm-w1153966162': null, // Büyük Saray Mozaikleri Müzesi
  'osm-w165718178': null, // Galata Mevlevihanesi
  'osm-r7318154': null, // Rumeli Hisarı
  'osm-n5113620695': null, // İslam Bilim ve Teknoloji Tarihi Müzesi
  'zeugma-mozaik-muzesi': null,
  'arkeoloji-muzesi': null, // Gaziantep
  'mersin-arkeoloji-muzesi': null,
  'tarsus-muzesi': null,
  'aziz-pavlus-kilisesi-tarsus': null,
  'aziz-pavlus-su-kuyusu': null,
  'kanlidivane': null,
  'elaiussa-sebaste': null,
  'kiz-kalesi-mersin': null,
  'cennet-cehennem-obruklari': null,
  'astim-magarasi': null,
  'narlikuyu-mozaik-muzesi': null,
  'uzuncaburc-diocaesarea': null,
  'silifke-muzesi': null,
  'alahan-manastiri': null,
  'mamure-kalesi': null,
  'anemurium': null,
  'osm-w103339340': null, // Eski Şark Eserleri (Arkeoloji Müzeleri)
  // Millî Saraylar
  'topkapi-sarayi': (
    'Harem ve Aya İrini hariç',
    'except the Harem and Hagia Irene',
  ),
  'osm-w24826707': ('Selamlık hariç', 'except the Selamlık'), // Dolmabahçe
  'osm-w61736367': null, // Beylerbeyi Sarayı
  'osm-w230687140': null, // Küçüksu Kasrı
  'osm-w312484207': null, // Ihlamur Kasrı
  'osm-w48733129': null, // Maslak Kasrı
  'osm-w324022454': null, // Büyük Mabeyn Köşkü
  'osm-w175523076': null, // Resim Müzesi
  'osm-n6180706492': null, // Saray Koleksiyonları Müzesi
  'florya-ataturk-deniz-kosku': null,
};

/// Kullanıcının Müzekart'ı var mı. Menüden seçilir, telefonda kalır.
class MuzekartAyari extends ValueNotifier<bool> {
  MuzekartAyari([super.value = false]);

  static const _anahtar = 'mola.muzekart';

  Future<void> yukle() async {
    try {
      value =
          (await SharedPreferences.getInstance()).getBool(_anahtar) ?? false;
    } catch (_) {}
  }

  Future<void> sec(bool var_, {bool kaydet = true}) async {
    value = var_;
    if (!kaydet) return;
    try {
      await (await SharedPreferences.getInstance()).setBool(_anahtar, var_);
    } catch (_) {}
  }
}

final muzekartAyari = MuzekartAyari();

/// Yer kartındaki Müzekart satırı; kart geçmiyorsa boş.
String? muzekartYazisi(Mekan m, {bool? kartVar}) {
  if (!muzekartYerleri.containsKey(m.id)) return null;
  final haric = muzekartYerleri[m.id];
  final var_ = kartVar ?? muzekartAyari.value;
  final ek = haric == null ? '' : ' (${dil(haric.$1, haric.$2)})';
  return var_
      ? dil('Müzekart ile ücretsiz giriş$ek', 'Free entry with Müzekart$ek')
      : dil('Müzekart geçerli$ek', 'Müzekart accepted$ek');
}
