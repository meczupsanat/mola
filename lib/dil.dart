import 'dart:ui' show Locale;

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'l10n/metinler.dart';
import 'veri/arapca.dart';

export 'l10n/metinler.dart' show Metinler;

/// Uygulamanın dili. Türkçe asıl dildir; telefon başka bir dildeyse ya da
/// kullanıcı menüden seçerse İngilizce ya da Arapça gösterilir. Arapçada
/// çevrilmemiş metin ve yer hikâyeleri İngilizce kalır.
enum Dil { tr, en, ar }

class DilAyari extends ValueNotifier<Dil> {
  DilAyari([super.value = Dil.tr]);

  static const _anahtar = 'mola.dil';

  /// Kayıtlı seçim yoksa telefonun diline bakar.
  Future<void> yukle({bool cihaz = true}) async {
    if (!cihaz) return;
    try {
      final kayit = (await SharedPreferences.getInstance()).getString(_anahtar);
      final secilen = Dil.values.where((d) => d.name == kayit).firstOrNull;
      final cihazDili = PlatformDispatcher.instance.locale.languageCode;
      value =
          secilen ??
          switch (cihazDili) {
            'tr' => Dil.tr,
            'ar' => Dil.ar,
            _ => Dil.en,
          };
    } catch (_) {}
  }

  Future<void> sec(Dil d, {bool kaydet = true}) async {
    value = d;
    if (!kaydet) return;
    try {
      await (await SharedPreferences.getInstance()).setString(_anahtar, d.name);
    } catch (_) {}
  }
}

/// Uygulamanın tek dil ayarı.
final dilAyari = DilAyari();

/// Türkçe dışındaki her dil. Arapçada çevirisi olmayan içerik (yer
/// hikâyeleri, kaynaklar) İngilizce gösterilir.
/// Seçili dildeki uygulama yazıları (lib/l10n/metin_*.arb dosyalarından).
Metinler get ceviri =>
    _ceviriler[dilAyari.value] ??= lookupMetinler(Locale(dilAyari.value.name));
final _ceviriler = <Dil, Metinler>{};

bool get ingilizceMi => dilAyari.value != Dil.tr;

/// Uygulama Arapça; ekran sağdan sola akar.
bool get arapcaMi => dilAyari.value == Dil.ar;

/// Ekrandaki bir metnin Türkçesi ve İngilizcesi. Arapçada önce çeviri
/// tablosuna, sonra şablonlara bakılır; bulunamazsa İngilizce gösterilir.
String dil(String turkce, String ingilizce) {
  if (dilAyari.value == Dil.tr) return turkce;
  if (dilAyari.value == Dil.en) return ingilizce;
  return arapcaMetinler[turkce] ?? arapcaSablondan(turkce) ?? ingilizce;
}

final List<(RegExp, String)> _sablonlar = [
  for (final e in arapcaSablonlar.entries)
    (
      RegExp(
        '^${e.key.split(RegExp(r'\{\d\}')).map(RegExp.escape).join('(.*?)')}\$',
        dotAll: true,
      ),
      e.value,
    ),
]..sort((a, b) => b.$1.pattern.length.compareTo(a.$1.pattern.length));

/// Değişken içeren bir Türkçe metni Arapça şablona yerleştirir. Türkçe
/// şablonda yer tutucular hep {0}, {1}… sırasıyla geçer.
String? arapcaSablondan(String turkce) {
  for (final (desen, arapca) in _sablonlar) {
    final m = desen.firstMatch(turkce);
    if (m == null) continue;
    var sonuc = arapca;
    for (var i = 0; i < m.groupCount; i++) {
      sonuc = sonuc.replaceAll('{$i}', m.group(i + 1)!);
    }
    return sonuc;
  }
  return null;
}

/// İngilizce sayı + ad: "1 place", "3 places". Türkçede ad hep tekildir.
String sayili(int n, String tekil, [String? cogul]) =>
    '$n ${n == 1 ? tekil : (cogul ?? '${tekil}s')}';

/// Türkçe yönelme eki ile özel ad: "Gaziantep'e", "İstanbul'a",
/// "Bursa'ya". Son ünlüye göre e/a seçilir; ünlüyle bitiyorsa araya y girer.
String yonelmeEki(String ad) {
  const ince = 'eiöü';
  const kalin = 'aıou';
  final kucuk = ad.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();
  String? son;
  for (var i = kucuk.length - 1; i >= 0; i--) {
    final c = kucuk[i];
    if (ince.contains(c) || kalin.contains(c)) {
      son = c;
      break;
    }
  }
  final ek = son != null && kalin.contains(son) ? 'a' : 'e';
  final unluyleBiter =
      kucuk.isNotEmpty && (ince + kalin).contains(kucuk[kucuk.length - 1]);
  return "$ad'${unluyleBiter ? 'y' : ''}$ek";
}
