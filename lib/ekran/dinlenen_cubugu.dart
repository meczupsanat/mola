import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../durum/calan_hikaye.dart';
import '../servis/ses_kontrol.dart';
import '../tema.dart';
import 'bilesenler.dart';

/// Haritanın altında duran küçük çubuk: hangi hikâyenin dinlendiğini
/// gösterir; duraklat, sürdür ve durdur. Dokununca hikâye sayfası açılır.
class DinlenenCubugu extends StatelessWidget {
  const DinlenenCubugu({super.key, this.kaynak, required this.ac});

  /// Testte ayrı bir dinleme yeri verilir.
  final CalanHikaye? kaynak;

  /// Hikâye sayfasını açar.
  final VoidCallback ac;

  @override
  Widget build(BuildContext context) {
    final c = kaynak ?? calanHikaye;
    return ListenableBuilder(
      listenable: c,
      builder: (context, _) {
        final m = c.mekan;
        if (!c.etkin || m == null) return const SizedBox.shrink();
        final caliyor = c.ses?.durum == SesDurumu.caliyor;
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              key: const ValueKey('dinlenen-cubugu'),
              borderRadius: BorderRadius.circular(18),
              onTap: ac,
              child: CamKutu(
                bulanik: false,
                dolgu: const EdgeInsetsDirectional.fromSTEB(14, 4, 4, 4),
                child: Row(
                  children: [
                    Icon(Icons.headphones, size: 18, color: MolaRenk.altin),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        caliyor
                            ? ceviri.dinleniyor0(m.ad)
                            : ceviri.duraklatildi0(m.ad),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      key: const ValueKey('dinlenen-degistir'),
                      tooltip: caliyor ? ceviri.duraklat : ceviri.surdur,
                      onPressed: c.degistir,
                      icon: Icon(caliyor ? Icons.pause : Icons.play_arrow),
                    ),
                    IconButton(
                      key: const ValueKey('dinlenen-durdur'),
                      tooltip: ceviri.durdur,
                      onPressed: c.durdur,
                      icon: const Icon(Icons.stop),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
