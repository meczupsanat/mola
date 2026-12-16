import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../dil.dart';

/// MOLA'nın kendisi çizmediği uzun yol türleri. Bunlar için aynı hedef
/// telefonun harita uygulamasında açılır; varınca MOLA haber verir.
enum DisUlasim {
  toplu('Toplu taşıma', 'transit', 'Public transport'),
  araba('Araba', 'driving', 'Car');

  const DisUlasim(this._etiket, this.googleAdi, this._etiketEn);
  final String _etiket;
  final String _etiketEn;
  String get etiket => dil(_etiket, _etiketEn);
  final String googleAdi;
}

/// Telefonun harita uygulamasını hedefe yol tarifiyle açan adres.
/// Android'de Google Haritalar yüklüyse doğrudan onda, değilse tarayıcıda açılır.
Uri disHaritaAdresi(LatLng hedef, DisUlasim tur) =>
    Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      'destination': '${hedef.latitude},${hedef.longitude}',
      'travelmode': tur.googleAdi,
    });

/// Android'de "hangi uygulamayla açayım" sorusunu çıkaran adres. Kullanıcı
/// Google Haritalar, Yandex ya da başka bir harita seçebilir; ulaşım türünü
/// orada kendisi seçer.
Uri geoAdresi(LatLng hedef, {String? ad}) {
  final konum = '${hedef.latitude},${hedef.longitude}';
  final etiket = ad == null ? '' : '(${ad.replaceAll(RegExp(r'[()]'), '')})';
  return Uri.parse('geo:$konum?q=${Uri.encodeComponent('$konum$etiket')}');
}

/// Yol tarifini başka bir harita uygulamasına devreden servis.
abstract class HaritaDevri {
  /// Açılamazsa yanlış döner.
  Future<bool> ac(LatLng hedef, DisUlasim tur, {String? ad});
}

class CihazHaritaDevri implements HaritaDevri {
  @override
  Future<bool> ac(LatLng hedef, DisUlasim tur, {String? ad}) async {
    // Android'de önce telefonun kendi seçimi; açılmazsa Google Haritalar.
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      if (await _dene(geoAdresi(hedef, ad: ad))) return true;
    }
    return _dene(disHaritaAdresi(hedef, tur));
  }

  Future<bool> _dene(Uri adres) async {
    try {
      return await launchUrl(adres, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }
}
