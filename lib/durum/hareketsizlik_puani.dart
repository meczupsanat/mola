import 'package:latlong2/latlong.dart';

import '../model/mekan.dart';
import '../servis/hareket.dart';
import '../servis/mesafe.dart';

/// Öneri haberinden sonra kazanılan puanın bir parçası.
enum OdulTuru { yuruyus, hizliKalkis, kesif }

class Odul {
  const Odul(this.tur, this.puan, {this.yerAdi, this.mekan});

  final OdulTuru tur;
  final int puan;

  /// Yalnız keşif ödülünde: gezilen yerin adı ve kendisi.
  final String? yerAdi;
  final Mekan? mekan;

  @override
  String toString() => '$tur $puan ${yerAdi ?? ''}';
}

/// Uzun oturuştan sonra gelen öneri haberinin puanları.
///
/// - Yürüyüş: haberden sonra yerinden kalkıp 10 dakika yürüyen alır; öneri
///   seçmese de. 1. saatin haberinde 100, 2. ve 3. saatinkinde 150.
/// - Hızlı kalkış: haberden sonraki 10 dakika içinde yola çıkana 50 ek.
/// - Keşif: önerilerden birini "Beni oraya götür" ile seçip oraya varan ve
///   gezme süresinin üçte biri kadar orada kalan 300 alır. İçinde
///   gezilmeyen yerlerde (seyir noktası gibi) varıp gidiş-dönüş yürüme
///   süresi dolunca verilir. Başladığı yere dönmesi gerekmez.
///
/// İlk uğrama puanı ayrıca [UgramaIzleyici] ile verilir.
class HareketsizlikPuani {
  static const yuruyusPuanlari = [100, 150, 150];
  static const hizliKalkisPuani = 50;
  static const kesifPuani = 300;

  /// Yürüyüş puanı için yola çıktıktan sonra geçmesi gereken süre.
  static const yuruyusSuresi = Duration(minutes: 10);

  /// Bu sürede yürüme hızında en az bu kadar yol gidilmeli; telefonu
  /// cebinde yan odaya götürmek ya da araçla gitmek sayılmaz.
  static const enAzYuruyusMetresi = 500.0;

  /// Haberden sonra bu süre içinde yola çıkan hızlı kalkış puanı alır.
  static const hizliKalkisSuresi = Duration(minutes: 10);

  /// Seçilen yerin bu kadar yakını "orada" sayılır. Kalın duvarlı yapıların
  /// içinde konum kayabildiği için uğrama çemberinden geniş tutulur.
  static const yerdeMetre = 100.0;

  /// Bundan uzakta görülen kullanıcı yerden ayrılmış sayılır; arada konum
  /// gelmemesi (müze içi, uyuyan GPS) ayrılmak sayılmaz.
  static const ayrildiMetre = 150.0;

  /// Bundan uzun süre konum gelmezse kullanıcının kapalı bir yerde (müze
  /// içi) olduğu düşünülür.
  static const sessizKonum = Duration(minutes: 2);

  /// Haberden sonra puanların geçerli kaldığı süre.
  static const gecerlilik = Duration(hours: 4);

  LatLng? _capa;
  DateTime? _haber;
  int? _sira;
  DateTime? _kalkis;
  double _metre = 0;
  bool _yuruyusVerildi = false;

  Mekan? _hedef;
  DateTime? _secildi;
  DateTime? _yerdeIlk;
  DateTime? _yerdeSon;
  bool _kesifVerildi = false;

  /// Haber verildi mi ve puanlar hâlâ geçerli mi.
  bool get suruyor => _haber != null;

  Mekan? get hedef => _hedef;

  /// Yeni öneri haberi. [sira] oturuşun kaçıncı saatinin haberi olduğunu
  /// söyler; mola bitişi gibi oturuşa bağlı olmayan haberlerde null'dır ve
  /// yalnız keşif puanı verilir.
  void haberVerildi(LatLng capa, DateTime simdi, {int? sira}) {
    _capa = capa;
    _haber = simdi;
    _sira = sira;
    _kalkis = null;
    _metre = 0;
    _yuruyusVerildi = sira == null;
    _hedef = null;
    _secildi = null;
    _yerdeIlk = null;
    _yerdeSon = null;
    _kesifVerildi = false;
  }

  /// Kullanıcı önerilerden birine "Beni oraya götür" dedi.
  void hedefSecildi(Mekan m, DateTime simdi) {
    if (_haber == null || _kesifVerildi) return;
    if (_hedef?.id == m.id) return;
    _hedef = m;
    _secildi = simdi;
    _yerdeIlk = null;
    _yerdeSon = null;
  }

  /// Yürüme hızında gidilen yol; haberden sonra sayılır.
  void yuruyus(double metre) {
    if (_haber == null || metre <= 0) return;
    _metre += metre;
  }

  void bitir() {
    _haber = null;
    _capa = null;
    _hedef = null;
  }

  /// Yeni konumu işler; bu adımda kazanılan ödülleri döner.
  List<Odul> konum(LatLng k, DateTime simdi) {
    final haber = _haber;
    final capa = _capa;
    if (haber == null || capa == null) return const [];
    if (simdi.difference(haber) > gecerlilik) {
      bitir();
      return const [];
    }
    final oduller = <Odul>[];

    if (_kalkis == null && metreArasi(k, capa) > yerindeCemberi) {
      _kalkis = simdi;
    }

    final kalkis = _kalkis;
    final sira = _sira;
    if (!_yuruyusVerildi &&
        sira != null &&
        kalkis != null &&
        simdi.difference(kalkis) >= yuruyusSuresi &&
        _metre >= enAzYuruyusMetresi) {
      _yuruyusVerildi = true;
      final i = (sira - 1).clamp(0, yuruyusPuanlari.length - 1);
      oduller.add(Odul(OdulTuru.yuruyus, yuruyusPuanlari[i]));
      if (kalkis.difference(haber) <= hizliKalkisSuresi) {
        oduller.add(const Odul(OdulTuru.hizliKalkis, hizliKalkisPuani));
      }
    }

    final hedef = _hedef;
    if (hedef != null && !_kesifVerildi) {
      final d = metreArasi(k, hedef.konum);
      if (d <= yerdeMetre) {
        _yerdeIlk ??= simdi;
        _yerdeSon = simdi;
      } else if (d > ayrildiMetre && !gezilmezMi(hedef)) {
        // Uzun süre konum gelmediyse (müze içinde uyuyan GPS) o süre
        // içeride geçmiş sayılır; ayrılmadan önce süre dolduysa puan verilir.
        final son = _yerdeSon;
        if (son != null && simdi.difference(son) > sessizKonum) {
          _yerdeSon = simdi;
        }
        final tamam = _kesifTamam(hedef, capa, simdi);
        if (!tamam) {
          _yerdeIlk = null;
          _yerdeSon = null;
        }
      }
      // Seyir noktası gibi yerlerde varmak yeter; dönüş yolunda süre dolunca
      // puan verilir, uzaklaşmak varışı silmez.
      if (_kesifTamam(hedef, capa, simdi)) {
        _kesifVerildi = true;
        oduller.add(
          Odul(OdulTuru.kesif, kesifPuani, yerAdi: hedef.ad, mekan: hedef),
        );
      }
    }

    // İkisi de verildiyse kazanılacak bir şey kalmadı. Hedef seçilmediyse
    // sonradan seçilebilir; açık kalır, 4 saat sonra kendiliğinden kapanır.
    if (_yuruyusVerildi && _kesifVerildi) bitir();
    return oduller;
  }

  bool _kesifTamam(Mekan hedef, LatLng capa, DateTime simdi) {
    final ilk = _yerdeIlk;
    final son = _yerdeSon;
    if (ilk == null || son == null) return false;
    if (gezilmezMi(hedef)) {
      final bas = _kalkis ?? _secildi ?? ilk;
      final gidisDonus = 2 * yuruyusDakikasi(metreArasi(capa, hedef.konum));
      return simdi.difference(bas).inMinutes >= gidisDonus;
    }
    return son.difference(ilk).inMinutes >= kalmaDakikasi(hedef);
  }
}

/// İçinde gezilmeyen, bakıp geçilen yerler: keşif puanı gidiş-dönüş
/// süresine göre verilir.
bool gezilmezMi(Mekan m) =>
    m.tur == MekanTuru.seyirNoktasi || m.gezmeSuresi <= 10;

/// Keşif puanı için yerde kalınması gereken süre: gezme süresinin üçte biri,
/// en az 5 dakika.
int kalmaDakikasi(Mekan m) {
  final dk = (m.gezmeSuresi / 3).ceil();
  return dk < 5 ? 5 : dk;
}
