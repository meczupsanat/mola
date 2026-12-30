import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../tema.dart';
import 'bilesenler.dart';

/// Menüden açılan panel ve sayfaların menüye dönebilmesi için.
///
/// Menü bir satıra dokunulunca [isaretle] çağrılır; hemen ardından
/// [molaPaneliAc] ya da [molaSayfasiAc] ile açılan pencere bu işareti alır.
/// O pencerede geri oku ve telefonun geri tuşu menüyü yeniden açar; paneli
/// aşağı çekmek ise haritaya döndürür.
class MenuDonusu {
  MenuDonusu._();

  static VoidCallback? _menuyuAc;
  static DateTime? _ne;

  static void isaretle(VoidCallback menuyuAc) {
    _menuyuAc = menuyuAc;
    _ne = DateTime.now();
  }

  /// İşareti alır ve siler. Eski kalmış bir işaret (ör. hava bilgisi
  /// gelmediği için açılmayan bir panel) sonraki pencereye taşınmaz.
  static VoidCallback? al() {
    final f = _menuyuAc;
    final t = _ne;
    _menuyuAc = null;
    _ne = null;
    if (f == null || t == null) return null;
    if (DateTime.now().difference(t) > const Duration(seconds: 8)) return null;
    return f;
  }
}

class _MenuyeDon {
  const _MenuyeDon();
}

const _menuyeDon = _MenuyeDon();

/// Tüm alt paneller bununla açılır: içerik kadar yer kaplar, uzunsa
/// ekranın tepesine kadar çekilebilir ve telefonun alt tuşlarının
/// altında kalmaz.
Future<T?> molaPaneliAc<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  Color? backgroundColor,
  bool tutamac = true,
}) async {
  final donus = MenuDonusu.al();
  final sonuc = await showModalBottomSheet<Object?>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: false,
    clipBehavior: Clip.antiAlias,
    backgroundColor: backgroundColor,
    builder: (ctx) =>
        KlavyePayi(child: _panelIcerigi(ctx, builder, donus, tutamac: tutamac)),
  );
  if (identical(sonuc, _menuyeDon)) {
    donus?.call();
    return null;
  }
  return sonuc is T ? sonuc : null;
}

/// Panelde yazı yazılırken klavye açılınca içerik klavyenin üstüne çıkar;
/// yazılan kutu klavyenin altında kalmaz.
class KlavyePayi extends StatelessWidget {
  const KlavyePayi({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedPadding(
    duration: const Duration(milliseconds: 120),
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    // Pay burada verildi; içerik bir daha eklemesin.
    child: MediaQuery.removeViewInsets(
      context: context,
      removeBottom: true,
      child: child,
    ),
  );
}

/// Panelin üstündeki küçük çizgi. Kapatma düğmesi olmayan panelde ekran
/// okuyucu buradan kapatır.
class PanelTutamaci extends StatelessWidget {
  const PanelTutamaci({super.key, required this.kapat});
  final VoidCallback kapat;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: ceviri.kapat,
    onTap: kapat,
    child: Center(
      child: Container(
        key: const ValueKey('panel-tutamac'),
        width: 36,
        height: 4,
        margin: const EdgeInsets.only(top: 10, bottom: 8),
        decoration: BoxDecoration(
          color: MolaRenk.altinSoluk,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    ),
  );
}

Widget _panelIcerigi(
  BuildContext ctx,
  WidgetBuilder builder,
  void Function()? donus, {
  bool tutamac = true,
}) {
  if (!tutamac && donus == null) {
    return DesenliUst(child: builder(ctx));
  }
  final icerik = DesenliUst(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (tutamac) PanelTutamaci(kapat: () => Navigator.of(ctx).maybePop()),
        if (donus != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 8),
              child: IconButton(
                key: const ValueKey('panel-geri'),
                tooltip: ceviri.menuyeDon,
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.of(ctx).pop(_menuyeDon),
              ),
            ),
          ),
        Flexible(child: builder(ctx)),
      ],
    ),
  );
  if (donus == null) return icerik;
  // Telefonun geri tuşu ve geri oku menüye döner; panelin dışına dokunmak
  // ya da aşağı çekmek haritaya döner.
  return _GeriTusu(child: icerik);
}

/// Telefonun geri tuşu paneli "menüye dön" sonucuyla kapatır; panelin
/// dışına dokunmak ise haritaya döner. İkisi de aynı yoldan geldiği için
/// panelin dışına dokunulup dokunulmadığına bakılır.
class _GeriTusu extends StatefulWidget {
  const _GeriTusu({required this.child});
  final Widget child;

  @override
  State<_GeriTusu> createState() => _GeriTusuState();
}

class _GeriTusuState extends State<_GeriTusu> {
  final _kutu = GlobalKey();
  bool _disariDokunuldu = false;

  void _dokunma(PointerEvent e) {
    if (e is! PointerUpEvent) return;
    final k = _kutu.currentContext?.findRenderObject();
    if (k is! RenderBox || !k.hasSize) return;
    final yerel = k.globalToLocal(e.position);
    _disariDokunuldu = !(Offset.zero & k.size).contains(yerel);
  }

  @override
  void initState() {
    super.initState();
    GestureBinding.instance.pointerRouter.addGlobalRoute(_dokunma);
  }

  @override
  void dispose() {
    GestureBinding.instance.pointerRouter.removeGlobalRoute(_dokunma);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) {
      if (didPop) return;
      final disari = _disariDokunuldu;
      _disariDokunuldu = false;
      Navigator.of(context).pop(disari ? null : _menuyeDon);
    },
    child: KeyedSubtree(key: _kutu, child: widget.child),
  );
}

/// Menüden açılan tam sayfalar: sayfanın geri oku ya da telefonun geri
/// tuşu menüye döndürür. Sayfa bir iş yapıp kapanırsa (sonuç döndürürse)
/// menü açılmaz.
Future<T?> molaSayfasiAc<T>(BuildContext context, Route<T> sayfa) async {
  final donus = MenuDonusu.al();
  final sonuc = await Navigator.of(context).push(sayfa);
  if (sonuc == null) donus?.call();
  return sonuc;
}
