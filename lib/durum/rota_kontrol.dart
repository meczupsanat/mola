import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../servis/mesafe.dart';
import '../servis/yol_servisi.dart';
import '../servis/yol_tarifi.dart';
import '../servis/yokus.dart';

/// Yol tarifinin gideceği yer: bir MOLA yeri ya da aranan bir adres.
class RotaHedefi {
  const RotaHedefi({required this.ad, required this.konum, this.mekanId});

  final String ad;
  final LatLng konum;

  /// Hedef bir MOLA yeriyse onun kimliği.
  final String? mekanId;
}

/// Tarif açıkken bir konumun sonucu: varıldıysa son söz, değilse söylenecek
/// dönüş cümlesi.
class TarifAdimi {
  const TarifAdimi({this.varisSozu, this.soz});

  /// Hedefe varıldı; tarif biter ve bu söylenir.
  final String? varisSozu;

  /// Sıradaki dönüş için söylenecek cümle.
  final String? soz;

  bool get varildi => varisSozu != null;
}

/// Haritadaki rota ve sesli yol tarifinin durumu.
///
/// Harita ekranından ayrıldı (19 Aralık 2026): hedef, bulunan yol, ulaşım
/// türü ve tarifin ilerleyişi burada tutulur. Kamera, ses ve kartlar ekranda
/// kalır; ekran bu nesneyi dinler.
class RotaKontrol extends ChangeNotifier {
  RotaKontrol({
    this.servis,
    this.yukseklik,
    this.yokussuzMu,
    this.aydinlikOrani,
  });

  final YolServisi? servis;

  /// Yürüyüş yolunun yokuşunu ölçmek için; yoksa yokuş bilinmez.
  final YukseklikServisi? yukseklik;

  /// "Yokuşlardan kaçın" seçili mi? Seçiliyse seçenekli yollar arasından
  /// en az tırmanılanı seçilir.
  final bool Function()? yokussuzMu;

  /// Akşam ve gece bir yürüyüş yolunun aydınlatılmış kısmının oranı (0-1);
  /// gündüzse ya da bilinmiyorsa boş. Doluysa birkaç yol arasından en
  /// aydınlık olanı seçilir.
  final double? Function(Yol)? aydinlikOrani;

  bool _kapandi = false;

  @override
  void dispose() {
    _kapandi = true;
    super.dispose();
  }

  /// Hedefe bu kadar yaklaşınca tarif biter.
  static const varisMetresi = 25.0;

  RotaHedefi? hedef;
  Yol? yol;
  UlasimTuru ulasim = UlasimTuru.yuruyus;
  bool araniyor = false;

  /// Hedef uzak: yürüyüş yerine dış haritaya geçiş önerilir.
  bool uzunOneri = false;

  /// Varışta "geldin mi?" sorusu bekleyen hedef.
  RotaHedefi? varisBekleyen;

  YolTarifi? tarif;
  LatLng? tarifSonKonum;
  double tarifYonu = 0;

  /// Tarifte harita elle kaydırıldı: kamera kullanıcıyı izlemeyi bırakır.
  bool tarifSerbest = false;

  /// Rotayı kurar ve yolu arar. Bulunan yol hâlâ geçerliyse döner;
  /// arama yoksa, eskidiyse ya da bulunamadıysa boş döner.
  Future<Yol?> basla(
    RotaHedefi yeni, {
    required LatLng? baslangic,
    UlasimTuru? tur,
    required bool uzun,
  }) async {
    final s = servis;
    if (hedef != yeni || uzun) {
      tarif = null;
      tarifSerbest = false;
    }
    hedef = yeni;
    if (tur != null) ulasim = tur;
    yol = null;
    uzunOneri = uzun;
    araniyor = !uzun && s != null && baslangic != null;
    notifyListeners();
    if (uzun || s == null || baslangic == null) return null;
    final istenen = ulasim;
    final y = yukseklik;
    final yokussuz =
        istenen == UlasimTuru.yuruyus && (yokussuzMu?.call() ?? false);
    Yol? bulunan;
    if (yokussuz && y != null) {
      bulunan = await _enAzYokusluYol(s, y, baslangic, yeni.konum);
    } else if (istenen == UlasimTuru.yuruyus && aydinlikOrani != null) {
      bulunan = await _enAydinlikYol(s, baslangic, yeni.konum);
    } else {
      bulunan = await s.yolBul(baslangic, yeni.konum, istenen);
    }
    if (_kapandi || hedef != yeni || ulasim != istenen) return null;
    yol = bulunan;
    araniyor = false;
    if (tarif != null && bulunan != null) tarif = YolTarifi(bulunan.adimlar);
    notifyListeners();
    // Yokuş ayrıca ölçülür; ekran yolu beklemeden gösterir.
    if (bulunan != null &&
        bulunan.yokus == null &&
        y != null &&
        istenen == UlasimTuru.yuruyus) {
      final o = await yokusOlc(y, bulunan);
      if (_kapandi || yol != bulunan || o == null) return bulunan;
      yol = bulunan.yokusla(o);
      notifyListeners();
      return yol;
    }
    return bulunan;
  }

  Future<Yol?> _enAzYokusluYol(
    YolServisi s,
    YukseklikServisi y,
    LatLng a,
    LatLng b,
  ) async {
    final yollar = await s.yollarBul(a, b, UlasimTuru.yuruyus);
    if (yollar.isEmpty) return null;
    final olculen = <Yol>[];
    for (final yol in yollar.take(3)) {
      final o = await yokusOlc(y, yol);
      if (o != null) olculen.add(yol.yokusla(o));
    }
    if (olculen.isEmpty) return yollar.first;
    final i = enAzYokuslu([for (final x in olculen) (x.metre, x.yokus!)]);
    var secilen = olculen[i < 0 ? 0 : i];
    // Akşamsa yokuşu bundan fazla olmayan yollar arasında en aydınlığı
    // seçilir: yokuştan kaçmak gece aydınlık yolu bırakmak demek olmasın.
    final oranOlc = aydinlikOrani;
    final secilenOran = oranOlc?.call(secilen);
    if (oranOlc != null && secilenOran != null) {
      var enIyiOran = secilenOran;
      final sy = secilen.yokus!;
      for (final x in olculen) {
        if (identical(x, secilen)) continue;
        final xy = x.yokus!;
        if (x.metre > olculen.first.metre * 1.4) continue;
        if (xy.dikYokusMetre > sy.dikYokusMetre + 20) continue;
        if (xy.tirmanis > sy.tirmanis + 5) continue;
        final o = oranOlc(x);
        if (o != null && o > enIyiOran + 0.1) {
          secilen = x;
          enIyiOran = o;
        }
      }
    }
    return secilen;
  }

  /// Akşamları en aydınlık yol; yol %30'dan fazla uzarsa kısa yolda kalınır.
  /// Gündüzse ilk yol döner.
  Future<Yol?> _enAydinlikYol(YolServisi s, LatLng a, LatLng b) async {
    final yollar = await s.yollarBul(a, b, UlasimTuru.yuruyus);
    if (yollar.isEmpty) return null;
    final ilk = yollar.first;
    final ilkOran = aydinlikOrani!(ilk);
    if (ilkOran == null) return ilk;
    var enIyi = ilk;
    var enIyiOran = ilkOran;
    for (final y in yollar.skip(1).take(2)) {
      if (y.metre > ilk.metre * 1.3) continue;
      final o = aydinlikOrani!(y);
      if (o != null && o > enIyiOran + 0.1) {
        enIyi = y;
        enIyiOran = o;
      }
    }
    return enIyi;
  }

  /// Hedefi ve yolu bırakır; varış durumuna dokunmaz.
  void hedefiBirak() {
    hedef = null;
    yol = null;
    tarif = null;
    tarifSerbest = false;
    notifyListeners();
  }

  /// Rotayı tamamen kapatır (kamera ve ses için ekrandan da bitirilmelidir).
  void kapat() {
    hedef = null;
    yol = null;
    tarif = null;
    tarifSerbest = false;
    araniyor = false;
    uzunOneri = false;
    varisBekleyen = null;
    notifyListeners();
  }

  void varisiBekle(RotaHedefi? h) {
    varisBekleyen = h;
    notifyListeners();
  }

  /// Sesli tarifi başlatır; yol yoksa bir şey yapmaz.
  bool tarifeBasla() {
    final y = yol;
    if (y == null || hedef == null) return false;
    tarif = YolTarifi(y.adimlar);
    tarifSerbest = false;
    tarifSonKonum = null;
    tarifYonu = y.noktalar.length > 1
        ? yonAcisi(y.noktalar.first, y.noktalar[1])
        : 0;
    notifyListeners();
    return true;
  }

  /// Tarifi bitirir; açık değilse yanlış döner.
  bool tarifiBitir() {
    if (tarif == null) return false;
    tarif = null;
    tarifSerbest = false;
    notifyListeners();
    return true;
  }

  /// Harita elle kaydırıldı. Kamera serbest kaldıysa doğru döner.
  bool kaydirildi() {
    if (tarif == null || tarifSerbest) return false;
    tarifSerbest = true;
    notifyListeners();
    return true;
  }

  /// Kamera yeniden kullanıcıyı izler.
  void ortala() {
    tarifSerbest = false;
    notifyListeners();
  }

  /// Tarif açıkken her konumda: sıradaki dönüşü ilerletir ve yönü günceller.
  /// Tarif yoksa boş döner.
  TarifAdimi? konum(LatLng k) {
    final t = tarif;
    final h = hedef;
    if (t == null || h == null) return null;
    if (metreArasi(k, h.konum) <= varisMetresi) {
      return TarifAdimi(varisSozu: ceviri.m0BuradaGercekDunyayaDonVe(h.ad));
    }
    final once = tarifSonKonum;
    if (once == null || metreArasi(once, k) >= 4) {
      if (once != null) tarifYonu = yonAcisi(once, k);
      tarifSonKonum = k;
    }
    final soz = t.konum(k);
    notifyListeners();
    return TarifAdimi(soz: soz);
  }
}

/// Yolun yokuşunu ölçer; servis cevap vermezse boş döner.
Future<YokusOzeti?> yokusOlc(YukseklikServisi y, Yol yol) async {
  final ornek = yoluOrnekle(yol.noktalar);
  if (ornek.length < 2) return null;
  final h = await y.yukseklikler(ornek);
  if (h == null) return null;
  return yokusOzeti(ornek, h);
}
