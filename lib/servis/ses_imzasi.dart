import 'dart:async';

import 'package:just_audio/just_audio.dart';

import '../model/mekan.dart';

/// Ses imzası: kullanıcı bir hikâyeye "Dinle" deyince anlatımdan önce iki
/// notalık MOLA sesi ve yere uygunsa birkaç saniyelik ortam sesi çalar.
/// Kendiliğinden hiç çalmaz.
///
/// MOLA sesi MOLA için üretildi. Ortam sesleri Wikimedia Commons'tan,
/// kamu malı kayıtlardan: martı "Gull 1" (avphillips), kuş "Turdus merula
/// 2" (Oona Räisänen), su "Hemlock stream" (Dirtslayer).
const String molaSesi = 'assets/ses/mola.mp3';

const _deniz = [
  'sahil',
  'deniz',
  'boğaz',
  'fener',
  'iskele',
  'burnu',
  'rıhtım',
  'kordon',
  'liman',
  'plaj',
  'vapur',
];
const _yesil = ['park', 'koru', 'bahçe', 'mesire', 'orman', 'tabiat'];
const _su = ['çeşme', 'sebil', 'şelale', 'dere', 'pınar'];

/// Yere uygun ortam sesi; uygun ses yoksa null.
String? ortamSesi(Mekan m) {
  // Türkçe büyük İ ve I doğru küçülsün: "İskele" de martı sesini alır.
  final ad = m.ad.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();
  bool icerir(List<String> k) => k.any(ad.contains);
  if (icerir(_deniz)) return 'assets/ses/marti.mp3';
  if (icerir(_su)) return 'assets/ses/su.mp3';
  if (m.tur == MekanTuru.dogaAlani || icerir(_yesil)) {
    return 'assets/ses/kus.mp3';
  }
  return null;
}

/// İmzayı çalar ve bitince döner; bir sorun olursa sessizce geçer.
Future<void> sesImzasiCal(Mekan m) async {
  final calar = AudioPlayer();
  try {
    await calar.setAsset(molaSesi);
    await calar.play().timeout(const Duration(seconds: 4));
    final ortam = ortamSesi(m);
    if (ortam != null) {
      await calar.setAsset(ortam);
      await calar.setVolume(0.7);
      await calar.play().timeout(const Duration(seconds: 9));
    }
  } catch (_) {
    // Ses çalınamazsa anlatım yine başlar.
  } finally {
    unawaited(calar.dispose());
  }
}
