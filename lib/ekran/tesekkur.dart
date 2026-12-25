import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../servis/sunucu.dart';
import '../tema.dart';

/// "Beğen" yerine "Teşekkürler" (Müslüm, 25 Aralık 2026). Kimin kaç
/// teşekkür aldığı sıralanmaz; paylaşana yalnız haber gider.
class TesekkurDugmesi extends StatefulWidget {
  const TesekkurDugmesi({
    super.key,
    required this.tur,
    required this.hedef,
    required this.sunucu,
    this.sayi = 0,
    this.benim = false,
    this.kucuk = false,
    this.kapali,
  });

  /// 'foto' ya da 'ses'.
  final String tur;
  final String hedef;
  final Sunucu sunucu;
  final int sayi;
  final bool benim;

  /// Fotoğrafın altındaki gibi dar yerlerde yalnız işaret ve sayı.
  final bool kucuk;

  /// Doluysa teşekkür edilemez; dokununca bu söz gösterilir.
  final String? kapali;

  @override
  State<TesekkurDugmesi> createState() => _TesekkurDugmesiState();
}

class _TesekkurDugmesiState extends State<TesekkurDugmesi> {
  late int _sayi = widget.sayi;
  late bool _benim = widget.benim;

  @override
  void didUpdateWidget(TesekkurDugmesi eski) {
    super.didUpdateWidget(eski);
    if (eski.sayi != widget.sayi || eski.benim != widget.benim) {
      _sayi = widget.sayi;
      _benim = widget.benim;
    }
  }

  Future<void> _degistir() async {
    if (widget.kapali case final neden?) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(neden)));
      return;
    }
    final ver = !_benim;
    setState(() {
      _benim = ver;
      _sayi += ver ? 1 : -1;
    });
    try {
      await widget.sunucu.tesekkurEt(widget.tur, widget.hedef, ver);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _benim = !ver;
        _sayi += ver ? -1 : 1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final ikon = Icon(
      _benim ? Icons.volunteer_activism : Icons.volunteer_activism_outlined,
      size: widget.kucuk ? 16 : 18,
      color: MolaRenk.altin,
    );
    final yazi = widget.kucuk
        ? (_sayi > 0 ? '$_sayi' : '')
        : (_sayi > 0
              ? dil('Teşekkürler · $_sayi', 'Thanks · $_sayi')
              : dil('Teşekkürler', 'Thanks'));
    return Semantics(
      button: true,
      toggled: _benim,
      label: dil('Teşekkür et', 'Say thanks'),
      child: TextButton.icon(
        key: ValueKey('tesekkur-${widget.tur}-${widget.hedef}'),
        onPressed: _degistir,
        style: widget.kucuk
            ? TextButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                minimumSize: const Size(48, 32),
              )
            : null,
        icon: ikon,
        label: Text(yazi),
      ),
    );
  }
}

/// Bir yığın içerik için teşekkür sayılarını bir kerede yükler.
Future<Map<String, (int, bool)>> tesekkurleriYukle(
  Sunucu sunucu,
  String tur,
  List<String> hedefler,
) async {
  if (hedefler.isEmpty) return const {};
  try {
    return await sunucu.tesekkurSayilari(tur, hedefler);
  } catch (_) {
    return const {};
  }
}
