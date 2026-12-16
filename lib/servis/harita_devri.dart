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

/// Yol tarifini başka bir harita uygulamasına devreden servis.
abstract class HaritaDevri {
  /// Açılamazsa yanlış döner.
  Future<bool> ac(LatLng hedef, DisUlasim tur);
}

class CihazHaritaDevri implements HaritaDevri {
  @override
  Future<bool> ac(LatLng hedef, DisUlasim tur) async {
    try {
      return await launchUrl(
        disHaritaAdresi(hedef, tur),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      return false;
    }
  }
}
