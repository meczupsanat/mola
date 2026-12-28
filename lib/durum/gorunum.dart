import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../harita/gun_isigi.dart';
import '../tema.dart';

/// Ekranın görünümü (Müslüm, 28 Aralık 2026): gündüz paleti güneşte okunmak
/// için, gece paleti MOLA'nın gece mavisi; "Güneşe göre" bulunulan yerde
/// güneş doğunca gündüze, batınca geceye geçer.
enum Gorunum { gunduz, gece, gunese }

class GorunumAyari extends ValueNotifier<Gorunum> {
  GorunumAyari([super.value = Gorunum.gece]);

  static const _anahtar = 'mola.gorunum';

  /// "Güneşe göre" için son bilinen yer; yokken İstanbul.
  LatLng yer = const LatLng(41.01, 28.97);

  Future<void> yukle() async {
    try {
      final ad = (await SharedPreferences.getInstance()).getString(_anahtar);
      value = Gorunum.values.firstWhere(
        (g) => g.name == ad,
        orElse: () => Gorunum.gece,
      );
    } catch (_) {}
  }

  Future<void> sec(Gorunum g) async {
    value = g;
    try {
      await (await SharedPreferences.getInstance()).setString(_anahtar, g.name);
    } catch (_) {}
  }

  /// Haritanın ışığı: gündüz ve gece seçiliyse sabit, "Güneşe göre"de
  /// gerçek ışık (şafak ve akşam dahil).
  GunIsigi haritaIsigi(DateTime an, LatLng k) => switch (value) {
    Gorunum.gunduz => GunIsigi.gunduz,
    Gorunum.gece => GunIsigi.gece,
    Gorunum.gunese => gunIsigi(an, k.latitude, k.longitude),
  };

  /// Ekranın gündüz paletiyle mi çizileceği.
  bool gunduzMu(DateTime an) => switch (value) {
    Gorunum.gunduz => true,
    Gorunum.gece => false,
    Gorunum.gunese =>
      gunIsigi(an, yer.latitude, yer.longitude) == GunIsigi.gunduz,
  };
}

final gorunumAyari = GorunumAyari();

/// Ekranın şu an gündüz paletinde olup olmadığı; değişince bütün ekran
/// yeni renklerle yeniden çizilir.
final ekranGunduz = ValueNotifier<bool>(false);

/// Paleti seçilen görünüme ve saate göre ayarlar.
void paletiGuncelle(DateTime an) {
  final gunduz = gorunumAyari.gunduzMu(an);
  paletiSec(gunduz ? MolaPalet.gunduzPaleti : MolaPalet.gece);
  ekranGunduz.value = gunduz;
}

/// Bir renk değişiminden sonra ağaçtaki her öğeyi yeniden kurar ve boyar;
/// renkleri doğrudan [MolaRenk]'ten okuyan çizimler de yeni renge geçer.
void hepsiniYenidenCiz(BuildContext context) {
  void kur(Element e) {
    e.markNeedsBuild();
    e.visitChildren(kur);
  }

  (context as Element).visitChildren(kur);
  void boya(RenderObject r) {
    r.markNeedsPaint();
    r.visitChildren(boya);
  }

  for (final v in WidgetsBinding.instance.renderViews) {
    boya(v);
  }
}
