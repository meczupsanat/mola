import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../durum/ziyaret_sayaci.dart';
import '../servis/saat.dart';
import '../tema.dart';

/// "Bugün N kişi buradaydı": sunucu en az 3 kişi derse görünür, yoksa
/// hiçbir şey çizmez.
class BugunBuradaydilar extends StatefulWidget {
  const BugunBuradaydilar({super.key, required this.mekanId, this.sayac});

  final String mekanId;

  /// Testler için; verilmezse uygulamanın sayacı kullanılır.
  final ZiyaretSayaci? sayac;

  @override
  State<BugunBuradaydilar> createState() => _BugunBuradaydilarState();
}

class _BugunBuradaydilarState extends State<BugunBuradaydilar> {
  int _sayi = 0;

  @override
  void initState() {
    super.initState();
    final s = widget.sayac ?? ziyaretSayaci;
    s?.bugun(widget.mekanId, uygulamaSaati()).then((n) {
      if (mounted && n >= 3) setState(() => _sayi = n);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_sayi < 3) return const SizedBox.shrink();
    final yazi = Theme.of(context).textTheme;
    return Padding(
      key: const ValueKey('bugun-buradaydilar'),
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          const Icon(
            Icons.people_alt_outlined,
            size: 18,
            color: MolaRenk.altin,
          ),
          const SizedBox(width: 8),
          Text(
            dil('Bugün $_sayi kişi buradaydı', '$_sayi people were here today'),
            style: yazi.bodyMedium,
          ),
        ],
      ),
    );
  }
}
