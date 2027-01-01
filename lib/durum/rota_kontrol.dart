import 'dart:async';

import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../servis/mesafe.dart';
import '../servis/yol_sade.dart';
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

  /// Durağa bu kadar yaklaşınca uğranmış sayılır.
  static const durakMetresi = 40.0;

  RotaHedefi? hedef;

  /// Hedefe giderken uğranacak duraklar, yoldaki sırasıyla. "Yolda"
  /// sırasındaki bir yer rotaya eklenince buraya girer ve yol hemen onun
  /// üzerinden çizilir (Müslüm, 1 Ocak 2027).
  List<RotaHedefi> get araDuraklar => _araDuraklar;
  List<RotaHedefi> _araDuraklar = const [];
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

  /// Haritada gösterilen yollar (en çok üç); seçili olan [yol]'dur. Yol
  /// bulunmadıysa boştur.
  List<Yol> get secenekler => yol == null ? const [] : _secenekler;
  List<Yol> _secenekler = const [];

  /// Yeni bir yol takımı geldiğinde artar; ekran rotayı buna bakarak
  /// haritaya sığdırır.
  int get yolNesli => _yolNesli;
  int _yolNesli = 0;

  /// Bu hedef için bulunmuş yollar. Ulaşım türü değişince yeniden
  /// sorulmaz; öbür türlerin süresi de buradan okunur.
  final _onbellek = <UlasimTuru, List<Yol>>{};
  LatLng? _onbellekBasi;

  /// Bu türle kaç dakika sürer; bilinmiyorsa boş.
  int? dakika(UlasimTuru t) =>
      t == ulasim && yol != null ? yol!.dakika : _onbellek[t]?.first.dakika;

  static const enCokYol = 3;

  /// Rotayı kurar ve yolu arar. Bulunan yol hâlâ geçerliyse döner;
  /// arama yoksa, eskidiyse ya da bulunamadıysa boş döner.
  Future<Yol?> basla(
    RotaHedefi yeni, {
    required LatLng? baslangic,
    UlasimTuru? tur,
    required bool uzun,
  }) async {
    final s = servis;
    if (hedef != yeni) _araDuraklar = const [];
    final ara = _araDuraklar;
    // Yeni bir gidiş ya da başka bir başlangıç: eski yollar geçersizdir.
    final bas = _onbellekBasi;
    if (tur == null ||
        hedef != yeni ||
        baslangic == null ||
        bas == null ||
        metreArasi(bas, baslangic) > 50) {
      _onbellek.clear();
      _onbellekBasi = baslangic;
    }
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
    bool eskidi() =>
        _kapandi ||
        hedef != yeni ||
        ulasim != istenen ||
        !identical(ara, _araDuraklar);
    final hazir = _onbellek[istenen];
    var yollar = hazir ?? await _sor(s, baslangic, yeni, istenen);
    if (eskidi()) return null;
    yollar = yollar.take(enCokYol).toList();
    if (yollar.isNotEmpty) _sakla(istenen, yollar);
    final y = yukseklik;
    Yol? bulunan;
    if (yollar.isNotEmpty) {
      if (istenen == UlasimTuru.yuruyus &&
          (yokussuzMu?.call() ?? false) &&
          y != null) {
        // Hangisinin düz olduğu bilinmeden yol seçilemez: önce ölçülür.
        // Hepsi aynı sıklıkta ölçülür ki karşılaştırma doğru olsun.
        final hamlar = yollar;
        final olculen = [
          for (final x in yollar)
            if (x.yokus != null)
              x
            else
              switch (await yokusOlc(y, x, enFazla: 100)) {
                final o? => x.yokusla(o),
                null => x,
              },
        ];
        if (eskidi()) return null;
        yollar = olculen;
        bulunan = _enAzYokusluYol(yollar);
        // Uzun yolda bu ölçüm seyrektir, tırmanışı az gösterir: ekrana
        // yazılmaz, seçilen yol aşağıda sık noktalarla yeniden ölçülür.
        final secilen = yollar.indexOf(bulunan);
        yollar = [
          for (final (i, x) in hamlar.indexed)
            x.yokus == null && x.metre > seyrekYokusMetresi ? x : yollar[i],
        ];
        bulunan = yollar[secilen];
      } else {
        bulunan = _enAydinlikYol(yollar);
      }
    }
    _secenekler = yollar;
    yol = bulunan;
    araniyor = false;
    _yolNesli++;
    if (tarif != null && bulunan != null) tarif = YolTarifi(bulunan.adimlar);
    notifyListeners();
    if (bulunan == null) return null;
    unawaited(_oburTurler(s, yeni, baslangic));
    // Yokuş ayrıca ölçülür; ekran yolu beklemeden gösterir. Önce seçili
    // yol, sonra öbürleri.
    if (y != null) {
      final sira = [bulunan, ...yollar.where((x) => !identical(x, bulunan))];
      for (final x in sira) {
        // Uzun yolun ölçümü birkaç istek ister; öbür yollar seçilince
        // ölçülür.
        if (!identical(x, bulunan) && x.metre > seyrekYokusMetresi) continue;
        await _yokusunuOlc(y, x);
        if (eskidi()) return bulunan;
      }
      return yol;
    }
    return bulunan;
  }

  /// Hedefe giden yollar; durak varsa her parça ayrı sorulup birleşir.
  Future<List<Yol>> _sor(
    YolServisi s,
    LatLng bas,
    RotaHedefi h,
    UlasimTuru t,
  ) async {
    final ara = _araDuraklar;
    if (ara.isEmpty) return s.yollarBul(bas, h.konum, t);
    final noktalar = [bas, for (final d in ara) d.konum, h.konum];
    final parcalar = await Future.wait([
      for (var i = 0; i + 1 < noktalar.length; i++)
        s.yollarBul(noktalar[i], noktalar[i + 1], t),
    ]);
    if (parcalar.any((p) => p.isEmpty)) return const [];
    return [
      yollariBirlestir(
        [for (final p in parcalar) _enAydinlikYol(p)],
        [for (final d in ara) d.ad],
      ),
    ];
  }

  /// Bu yer yolun üstünde bir durak mı?
  bool duraktaMi(String mekanId) =>
      _araDuraklar.any((d) => d.mekanId == mekanId);

  /// Yere uğrar ya da durak olmaktan çıkarır; yol hemen yeniden çizilir.
  /// Uğrayan bir yol bulunamazsa eski yol kalır ve yanlış döner.
  Future<bool> durakDegistir(
    RotaHedefi durak, {
    required LatLng? baslangic,
  }) async {
    final h = hedef;
    if (h == null || durak.mekanId == h.mekanId) return false;
    final eski = _araDuraklar;
    final eskiYol = yol;
    final eskiSecenekler = _secenekler;
    final List<RotaHedefi> yeni;
    if (eski.any((d) => d.mekanId == durak.mekanId)) {
      yeni = [
        for (final d in eski)
          if (d.mekanId != durak.mekanId) d,
      ];
    } else {
      // Duraklar eklenme sırasıyla değil, yolda karşılaşılma sırasıyla.
      final cizgi = sadeCizgi(yol?.noktalar ?? [?baslangic, h.konum]);
      double sira(RotaHedefi d) => cizgiyeUzaklik(d.konum, cizgi).sira;
      yeni = [...eski, durak]..sort((a, b) => sira(a).compareTo(sira(b)));
    }
    _araDuraklar = yeni;
    _onbellek.clear();
    final y = await basla(h, baslangic: baslangic, tur: ulasim, uzun: false);
    if (y != null) return true;
    // Bu arada rota değiştiyse eskisine dönülmez.
    if (_kapandi || hedef != h || !identical(_araDuraklar, yeni)) return true;
    _araDuraklar = eski;
    _onbellek.clear();
    yol = eskiYol;
    _secenekler = eskiSecenekler;
    if (eskiYol != null) _sakla(ulasim, eskiSecenekler);
    notifyListeners();
    return false;
  }

  /// [x] yolunun yokuşunu ölçer ve yerine ölçülmüşünü koyar.
  Future<void> _yokusunuOlc(YukseklikServisi y, Yol x) async {
    if (x.yokus != null) return;
    final tur = ulasim;
    final o = await yokusOlc(y, x);
    if (o == null || _kapandi || ulasim != tur) return;
    final i = _secenekler.indexWhere((e) => identical(e, x));
    if (i < 0) return;
    final olculu = x.yokusla(o);
    _secenekler = [..._secenekler]..[i] = olculu;
    if (identical(yol, x)) yol = olculu;
    _sakla(tur, _secenekler);
    notifyListeners();
  }

  /// Yolları saklar. Aynı yolları kullanan öbür tür (bisiklet ve scooter)
  /// yalnız süresiyle ayrılır; onun için ayrıca sorulmaz.
  void _sakla(UlasimTuru t, List<Yol> yollar) {
    _onbellek[t] = yollar;
    for (final u in UlasimTuru.values) {
      if (u == t || u.mapboxAdi != t.mapboxAdi) continue;
      _onbellek[u] = [
        for (final y in yollar)
          y.sureyle(y.saniye * u.sureCarpani / t.sureCarpani),
      ];
    }
  }

  /// Öbür ulaşım türlerinin süresi pencerede hazır dursun diye arkadan
  /// sorulur; gelmezse o türün altında süre yazmaz.
  Future<void> _oburTurler(YolServisi s, RotaHedefi h, LatLng bas) async {
    for (final t in UlasimTuru.values) {
      if (_onbellek.containsKey(t)) continue;
      if (_kapandi || hedef != h || _onbellekBasi != bas) return;
      final ara = _araDuraklar;
      final y = await _sor(s, bas, h, t);
      if (_kapandi || hedef != h || _onbellekBasi != bas) return;
      if (!identical(ara, _araDuraklar)) return;
      if (y.isEmpty || _onbellek.containsKey(t)) continue;
      _sakla(t, y.take(enCokYol).toList());
      notifyListeners();
    }
  }

  /// Haritadaki yollardan [i]. yolu seçer.
  void yolSec(int i) {
    if (tarif != null || i < 0 || i >= secenekler.length) return;
    if (identical(yol, _secenekler[i])) return;
    yol = _secenekler[i];
    notifyListeners();
    if (yukseklik case final y?) unawaited(_yokusunuOlc(y, yol!));
  }

  Yol _enAzYokusluYol(List<Yol> yollar) {
    final olculen = [
      for (final x in yollar)
        if (x.yokus != null) x,
    ];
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
  Yol _enAydinlikYol(List<Yol> yollar) {
    final ilk = yollar.first;
    final oran = aydinlikOrani;
    final ilkOran = oran?.call(ilk);
    if (oran == null || ilkOran == null) return ilk;
    var enIyi = ilk;
    var enIyiOran = ilkOran;
    for (final y in yollar.skip(1)) {
      if (y.metre > ilk.metre * 1.3) continue;
      // Daha aydınlık diye uzun bir vapura bindirilmez.
      if (y.vapurMetre > ilk.vapurMetre + 3000) continue;
      final o = oran(y);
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
    _araDuraklar = const [];
    yol = null;
    tarif = null;
    tarifSerbest = false;
    notifyListeners();
  }

  /// Rotayı tamamen kapatır (kamera ve ses için ekrandan da bitirilmelidir).
  void kapat() {
    hedef = null;
    _araDuraklar = const [];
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

  /// Hedefe kalan yol ve süre (saniye); yol yoksa boş. Süre, yolun
  /// başındaki tahminle aynı hızda ilerlendiği varsayılarak bulunur.
  ({double metre, double saniye})? get kalan {
    final y = yol;
    if (y == null) return null;
    final m = tarif?.kalanYol ?? y.metre;
    return (metre: m, saniye: y.metre <= 0 ? 0 : y.saniye * m / y.metre);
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
    // Uğranan durak düşer: yol yeniden sorulursa geri dönülmez.
    if (_araDuraklar.firstOrNull case final d?
        when metreArasi(k, d.konum) <= durakMetresi) {
      _araDuraklar = _araDuraklar.sublist(1);
    }
    notifyListeners();
    return TarifAdimi(soz: soz);
  }
}

/// Bundan uzun yolda 100 nokta seyrek kalır (60 metreden aralıklı), aradaki
/// yokuşlar kaybolur (metre).
const double seyrekYokusMetresi = 6000;

/// Yolun yokuşunu ölçer; servis cevap vermezse boş döner. Yalnız yüksekliği
/// yolla birlikte gelmeyen yollar için (bisiklet, scooter, yedek yürüyüş).
Future<YokusOzeti?> yokusOlc(
  YukseklikServisi y,
  Yol yol, {
  int enFazla = 300,
}) async {
  final ornek = yoluOrnekle(yol.noktalar, aralik: 60, enFazla: enFazla);
  if (ornek.length < 2) return null;
  final h = await y.yukseklikler(ornek);
  if (h == null) return null;
  return yokusOzeti(ornek, yukseltiyiYumusat(h));
}
