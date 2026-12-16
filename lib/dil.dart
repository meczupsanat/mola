import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Uygulamanın dili. Türkçe asıl dildir; telefon başka bir dildeyse ya da
/// kullanıcı menüden seçerse İngilizce gösterilir.
enum Dil { tr, en }

class DilAyari extends ValueNotifier<Dil> {
  DilAyari([super.value = Dil.tr]);

  static const _anahtar = 'mola.dil';

  /// Kayıtlı seçim yoksa telefonun diline bakar.
  Future<void> yukle({bool cihaz = true}) async {
    if (!cihaz) return;
    try {
      final kayit = (await SharedPreferences.getInstance()).getString(_anahtar);
      final secilen = Dil.values.where((d) => d.name == kayit).firstOrNull;
      value =
          secilen ??
          (PlatformDispatcher.instance.locale.languageCode == 'tr'
              ? Dil.tr
              : Dil.en);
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

bool get ingilizceMi => dilAyari.value == Dil.en;

/// Ekrandaki bir metnin Türkçesi ve İngilizcesi.
String dil(String turkce, String ingilizce) => ingilizceMi ? ingilizce : turkce;

/// İngilizce sayı + ad: "1 place", "3 places". Türkçede ad hep tekildir.
String sayili(int n, String tekil, [String? cogul]) =>
    '$n ${n == 1 ? tekil : (cogul ?? '${tekil}s')}';
