import 'dart:async';

import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../model/mekan.dart';
import '../servis/mesafe.dart';
import '../servis/yol_servisi.dart';

/// Aramada büyük-küçük harf, Türkçe İ/I/ı/i ve şapka farkını yok sayan biçim:
/// "Istanbul" İstanbul'u, "kiz" Kız Kulesi'ni bulur.
String aramaBicimi(String s) => s
    .replaceAll('İ', 'i')
    .replaceAll('I', 'i')
    .toLowerCase()
    .replaceAll('ı', 'i')
    .replaceAll('â', 'a')
    .replaceAll('î', 'i')
    .replaceAll('û', 'u')
    .trim();

/// Harita ekranındaki arama: adres sonuçları ve seçilen adres.
///
/// Harita ekranından ayrıldı (19 Aralık 2026). Yazı kutusu ve odak ekranda
/// kalır; ekran yazı değiştikçe [yaziDegisti]'yi çağırır ve bu nesneyi dinler.
class AramaKontrol extends ChangeNotifier {
  AramaKontrol({this.servis, this.bekleme = const Duration(milliseconds: 400)});

  final YolServisi? servis;

  /// Yazmayı bırakınca adres aramadan önce beklenen süre.
  final Duration bekleme;

  Timer? _zamanlayici;
  bool _kapandi = false;
  String _sonYazi = '';

  /// Yazıya uyan adresler.
  List<Adres> adresler = const [];

  /// Haritada işaretlenen adres.
  Adres? secilen;

  /// Yazı değişti: seçili adres bırakılır, en az üç harfte adres aranır.
  void yaziDegisti(String yazi, {required LatLng yakin}) {
    _sonYazi = yazi;
    secilen = null;
    _zamanlayici?.cancel();
    final s = servis;
    if (s == null || yazi.trim().length < 3) {
      adresler = const [];
      notifyListeners();
      return;
    }
    notifyListeners();
    _zamanlayici = Timer(bekleme, () async {
      final sonuc = await s.adresAra(yazi, yakin: yakin);
      if (_kapandi || _sonYazi != yazi) return;
      adresler = sonuc;
      notifyListeners();
    });
  }

  /// Bir adres seçildi: sonuçlar kapanır, adres haritada işaretlenir.
  void sec(Adres a) {
    _zamanlayici?.cancel();
    _sonYazi = '';
    secilen = a;
    adresler = const [];
    notifyListeners();
  }

  /// Sonuç listesini kapatır (yazı temizlendi ya da bir yer seçildi).
  void sonuclariKapat() {
    _zamanlayici?.cancel();
    _sonYazi = '';
    adresler = const [];
    notifyListeners();
  }

  /// Seçili adresi bırakır.
  void secimiBirak() {
    if (secilen == null) return;
    secilen = null;
    notifyListeners();
  }

  /// Aramaya uyan MOLA yerleri, yakından uzağa; en çok üç tane.
  static List<Mekan> molaEslesen(
    String yazi,
    Iterable<Mekan> mekanlar, {
    LatLng? merkez,
  }) {
    final aranan = aramaBicimi(yazi);
    if (aranan.length < 2) return const [];
    final uyan = mekanlar
        .where((m) => aramaBicimi(m.ad).contains(aranan))
        .toList();
    // Adı aranan kelimeyle tutan (ek alsa da: "kale" -> "Kalesi") önce,
    // kelimenin başında geçen sonra, ortasında geçen en son; eşitte yakın önce.
    int derece(Mekan m) {
      var en = 2;
      for (final k in aramaBicimi(m.ad).split(RegExp(r'[\s\-]+'))) {
        if (k.startsWith(aranan)) {
          final d = k.length - aranan.length <= 3 ? 0 : 1;
          if (d < en) en = d;
        }
      }
      return en;
    }

    uyan.sort((a, b) {
      final d = derece(a).compareTo(derece(b));
      if (d != 0 || merkez == null) return d;
      return metreArasi(merkez, a.konum).compareTo(metreArasi(merkez, b.konum));
    });
    return uyan.take(3).toList();
  }

  @override
  void dispose() {
    _kapandi = true;
    _zamanlayici?.cancel();
    super.dispose();
  }
}
