import 'dart:async';

import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../servis/konum_kaynagi.dart';
import '../servis/saat.dart';
import 'yer_duzeltmeleri.dart';

/// Kullanıcının konumu ve konum akışı.
///
/// Harita ekranından ayrıldı (19 Aralık 2026): ilk konumu arar, sorun varsa
/// nedenini tutar, akışı kurar; oturulurken ya da molada seyrek okur,
/// kullanıcı isterse takibi durdurur. Gelen her konum [konumGeldi] ile
/// ekrana iletilir; konuma göre ne yapılacağı ekranda kalır.
class KonumKontrol extends ChangeNotifier {
  KonumKontrol({required this.kaynak, required this.konumGeldi});

  final KonumKaynagi kaynak;

  /// Her yeni konumda çağrılır. [ilkMi] ilk aramada bulunan konumdur.
  final void Function(LatLng k, {bool ilkMi}) konumGeldi;

  StreamSubscription<LatLng>? _akis;
  bool _kapandi = false;

  /// Son bilinen konum.
  LatLng? konum;

  /// İlk konum şu an aranıyor mu.
  bool araniyor = false;

  /// Konum gelmiyorsa bilinen nedeni (kapalı, izin yok).
  KonumSorunu? sorun;

  /// İlk konum en çok bu kadar beklenir.
  static const ilkKonumSiniri = Duration(seconds: 25);

  /// Oturulurken ya da molada konum seyrek okunur.
  bool tasarruf = false;

  /// Kullanıcı konum takibini menüden durdurduysa.
  bool duraklatildi = false;

  /// Bekleme modu: kullanıcı uzun süredir kıpırdamıyor, GPS kapalı.
  /// Hareket sensörü yürümeyi anlayınca [uyan] çağrılır.
  bool bekliyor = false;

  /// Akış kurulu mu.
  bool get akisVar => _akis != null;

  /// İlk konumu arar, bulamazsa nedenini sorar, sonra akışı kurar.
  Future<void> baslat() async {
    if (araniyor) return;
    araniyor = true;
    sorun = null;
    notifyListeners();
    // İzin penceresi açılmaz ya da telefon hiç cevap vermezse "aranıyor"
    // yazısı sonsuza dek kalmasın: belli bir süre sonra aramadan vazgeçilir,
    // akış kurulur; konum gelince akış getirir.
    final ilk = await kaynak.ilkKonum().timeout(
      ilkKonumSiniri,
      onTimeout: () => null,
    );
    if (_kapandi) return;
    final neden = ilk == null && konum == null
        ? await kaynak.sorun().timeout(
            const Duration(seconds: 5),
            onTimeout: () => null,
          )
        : null;
    if (_kapandi) return;
    araniyor = false;
    sorun = neden;
    notifyListeners();
    if (ilk != null) konumGeldi(ilk, ilkMi: true);
    akisiKur();
  }

  /// Konum kapalıysa ayarını açar, izin yoksa yeniden ister; sonra yeniden
  /// arar.
  Future<void> sorunuGider() async {
    final s = sorun;
    if (s != null) await kaynak.gider(s);
    if (_kapandi) return;
    await baslat();
  }

  void akisiKur() {
    _akis?.cancel();
    _akis = null;
    if (duraklatildi || bekliyor) return;
    _akis = kaynak.akis(tasarruf: tasarruf).listen(konumGeldi);
  }

  /// Seyrek okumayı açar ya da kapatır; değiştiyse akış yeniden kurulur.
  void tasarrufIste(bool iste) {
    if (iste == tasarruf) return;
    tasarruf = iste;
    if (_akis != null) akisiKur();
  }

  void takibiDegistir() {
    duraklatildi = !duraklatildi;
    // Takibi elle açan kişi konumu hemen görmek ister.
    if (!duraklatildi) bekliyor = false;
    notifyListeners();
    akisiKur();
  }

  /// GPS'i tamamen kapatır; son konum kalır.
  void bekle() {
    if (bekliyor) return;
    bekliyor = true;
    _akis?.cancel();
    _akis = null;
    notifyListeners();
  }

  /// Bekleme modundan çıkar; konum yeniden ve sık okunur.
  void uyan() {
    if (!bekliyor) return;
    bekliyor = false;
    tasarruf = false;
    notifyListeners();
    akisiKur();
  }

  /// Ekran yeni bir konumu işlerken çağırır.
  void guncelle(LatLng k) {
    konum = k;
    sonGercekKonum = (yer: k, zaman: uygulamaSaati());
    sorun = null;
    araniyor = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _kapandi = true;
    _akis?.cancel();
    super.dispose();
  }
}
