import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../tema.dart';
import 'bilesenler.dart';

/// Haritanın üstünde duran bilgi kutusu. Birkaç saniye tam görünür, sonra
/// haritayı kapatmasın diye küçük bir hapa döner; hapa dokununca yeniden
/// açılır. Kapat düğmesi de hemen küçültür. Metin değişirse kutu yeniden
/// tam açılır, çünkü yeni bir şey söylüyordur.
class KuculenBilgi extends StatefulWidget {
  const KuculenBilgi({
    super.key,
    required this.metin,
    required this.kisa,
    this.eylem,
    this.sure = const Duration(seconds: 8),
  });

  final String metin;

  /// Küçükken görünen birkaç kelime.
  final String kisa;

  /// Tam açıkken metnin yanında duran düğme (ör. "İzin ver").
  final Widget? eylem;
  final Duration sure;

  @override
  State<KuculenBilgi> createState() => _KuculenBilgiState();
}

class _KuculenBilgiState extends State<KuculenBilgi> {
  Timer? _zamanlayici;
  bool _kucuk = false;

  @override
  void initState() {
    super.initState();
    _kur();
  }

  @override
  void didUpdateWidget(KuculenBilgi eski) {
    super.didUpdateWidget(eski);
    if (eski.metin != widget.metin) {
      _kucuk = false;
      _kur();
    }
  }

  void _kur() {
    _zamanlayici?.cancel();
    _zamanlayici = Timer(widget.sure, () {
      if (mounted) setState(() => _kucuk = true);
    });
  }

  void _ac() {
    setState(() => _kucuk = false);
    _kur();
  }

  void _kucult() {
    _zamanlayici?.cancel();
    setState(() => _kucuk = true);
  }

  @override
  void dispose() {
    _zamanlayici?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final simge = Icon(Icons.info_outline, size: 18, color: MolaRenk.altin);
    if (_kucuk) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: Semantics(
          button: true,
          label: widget.metin,
          child: GestureDetector(
            key: const ValueKey('bilgi-hap'),
            onTap: _ac,
            child: CamKutu(
              bulanik: false,
              dolgu: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  simge,
                  const SizedBox(width: 6),
                  Text(
                    widget.kisa,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
    return CamKutu(
      dolgu: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          simge,
          const SizedBox(width: 8),
          Expanded(child: Text(widget.metin)),
          ?widget.eylem,
          IconButton(
            key: const ValueKey('bilgi-kucult'),
            tooltip: ceviri.kucult,
            visualDensity: VisualDensity.compact,
            onPressed: _kucult,
            icon: const Icon(Icons.close, size: 18),
          ),
        ],
      ),
    );
  }
}
