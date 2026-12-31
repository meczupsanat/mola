import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../durum/sevenler.dart';
import '../tema.dart';

/// "12 kişi sevdi": yerin sayfasında, kimse sevmediyse hiç görünmez.
class KacKisiSevdi extends StatefulWidget {
  const KacKisiSevdi({super.key, required this.mekanId, this.depo});

  final String mekanId;

  /// Testler için; verilmezse uygulamanın deposu kullanılır.
  final SevgiDeposu? depo;

  @override
  State<KacKisiSevdi> createState() => _KacKisiSevdiState();
}

class _KacKisiSevdiState extends State<KacKisiSevdi> {
  int _sayi = 0;
  late final SevgiDeposu? _depo = widget.depo ?? sevgiDeposu;

  @override
  void initState() {
    super.initState();
    _depo?.degisti.addListener(_yukle);
    _yukle();
  }

  @override
  void didUpdateWidget(KacKisiSevdi eski) {
    super.didUpdateWidget(eski);
    if (eski.mekanId != widget.mekanId) {
      _sayi = 0;
      _yukle();
    }
  }

  @override
  void dispose() {
    _depo?.degisti.removeListener(_yukle);
    super.dispose();
  }

  void _yukle() {
    final id = widget.mekanId;
    _depo?.sayi(id).then((n) {
      if (mounted && widget.mekanId == id && n != _sayi) {
        setState(() => _sayi = n);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_sayi < 1) return const SizedBox.shrink();
    return Padding(
      key: const ValueKey('kac-kisi-sevdi'),
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Icon(Icons.favorite, size: 18, color: MolaRenk.mercan),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              ceviri.m0KisiSevdi(_sayi),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
