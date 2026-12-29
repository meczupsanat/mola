import 'package:material_ui/material_ui.dart';

import '../dil.dart';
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
}) async {
  final donus = MenuDonusu.al();
  final sonuc = await showModalBottomSheet<Object?>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: backgroundColor,
    builder: (ctx) => KlavyePayi(child: _panelIcerigi(ctx, builder, donus)),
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

Widget _panelIcerigi(
  BuildContext ctx,
  WidgetBuilder builder,
  void Function()? donus,
) {
  final icerik = DesenliUst(child: builder(ctx));
  if (donus == null) return icerik;
  return PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) Navigator.of(ctx).pop(_menuyeDon);
    },
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: IconButton(
              key: const ValueKey('panel-geri'),
              tooltip: dil('Menüye dön', 'Back to menu'),
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.of(ctx).pop(_menuyeDon),
            ),
          ),
        ),
        Flexible(child: icerik),
      ],
    ),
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
