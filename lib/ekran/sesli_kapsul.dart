import 'package:material_ui/material_ui.dart';

import '../model/mekan.dart';
import '../servis/gercek_ses_kontrol.dart';
import '../servis/ses_kontrol.dart';
import '../tema.dart';

/// Testte gerçek oynatıcı yerine sahtesi verilir.
typedef SesKontrolKurucu = SesKontrol Function(Mekan mekan);

SesKontrol _varsayilanKurucu(Mekan m) =>
    sesKontrolKur(sesUrl: m.sesYolu, metin: m.hikaye);

/// Sunumdaki "Sesli Kapsül": üstte büyük görsel alan, ortada ses dalgası
/// ve düğmeler, altta okunan cümleyle birlikte akan metin.
class SesliKapsulEkrani extends StatefulWidget {
  const SesliKapsulEkrani({
    super.key,
    required this.mekan,
    this.kurucu = _varsayilanKurucu,
    this.kendiliginBasla = false,
  });

  final Mekan mekan;
  final SesKontrolKurucu kurucu;

  /// Yanına gelince açıldıysa hikâye kendiliğinden başlar.
  final bool kendiliginBasla;

  @override
  State<SesliKapsulEkrani> createState() => _SesliKapsulEkraniState();
}

class _SesliKapsulEkraniState extends State<SesliKapsulEkrani> {
  late final SesKontrol _ses = widget.kurucu(widget.mekan);

  @override
  void initState() {
    super.initState();
    if (widget.kendiliginBasla) _ses.oynat();
  }

  @override
  void dispose() {
    _ses.dispose();
    super.dispose();
  }

  String _sureYazisi(Duration d) {
    final dk = d.inMinutes.toString().padLeft(2, '0');
    final sn = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$dk:$sn';
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final yukseklik = MediaQuery.sizeOf(context).height;
    return Scaffold(
      body: ListenableBuilder(
        listenable: _ses,
        builder: (context, _) {
          final caliyor = _ses.durum == SesDurumu.caliyor;
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: yukseklik * 0.4,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(widget.mekan.ad),
                  background: _Kahraman(mekan: widget.mekan),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                sliver: SliverList.list(children: [
                  _Dalga(
                    caliyor: caliyor,
                    ilerleme: _ilerleme(),
                  ),
                  if (_ses.ileriGeriVar && _ses.sure != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        '${_sureYazisi(_ses.konum)} / '
                        '${_sureYazisi(_ses.sure!)}',
                        textAlign: TextAlign.center,
                        style: yazi.bodySmall
                            ?.copyWith(color: MolaRenk.metinIkincil),
                      ),
                    ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        key: const ValueKey('geri-10'),
                        tooltip: '10 saniye geri',
                        iconSize: 36,
                        onPressed: _ses.ileriGeriVar
                            ? () => _ses.atla(const Duration(seconds: -10))
                            : null,
                        icon: const Icon(Icons.replay_10),
                      ),
                      const SizedBox(width: 16),
                      IconButton.filled(
                        key: const ValueKey('oynat'),
                        tooltip: caliyor ? 'Durdur' : 'Dinle',
                        iconSize: 48,
                        onPressed: _ses.durum == SesDurumu.hata
                            ? null
                            : _ses.degistir,
                        icon: Icon(caliyor ? Icons.pause : Icons.play_arrow),
                      ),
                      const SizedBox(width: 16),
                      IconButton(
                        key: const ValueKey('ileri-10'),
                        tooltip: '10 saniye ileri',
                        iconSize: 36,
                        onPressed: _ses.ileriGeriVar
                            ? () => _ses.atla(const Duration(seconds: 10))
                            : null,
                        icon: const Icon(Icons.forward_10),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _ses.durum == SesDurumu.hata
                        ? 'Ses açılamadı. İnternet bağlantını kontrol edip '
                            'yeniden dene.'
                        : _ses.kaynakYazisi,
                    key: const ValueKey('ses-kaynagi'),
                    textAlign: TextAlign.center,
                    style: yazi.bodySmall?.copyWith(
                      color: _ses.durum == SesDurumu.hata
                          ? MolaRenk.altin
                          : MolaRenk.metinIkincil,
                    ),
                  ),
                  const SizedBox(height: 20),
                  for (var i = 0; i < _ses.parcalar.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: AnimatedDefaultTextStyle(
                        key: ValueKey('metin-$i'),
                        duration: const Duration(milliseconds: 250),
                        style: (yazi.bodyLarge ?? const TextStyle()).copyWith(
                          color: _okunuyor(i)
                              ? MolaRenk.metin
                              : MolaRenk.metinIkincil,
                          fontWeight:
                              _okunuyor(i) ? FontWeight.w600 : FontWeight.w400,
                        ),
                        child: Text(_ses.parcalar[i]),
                      ),
                    ),
                  if (widget.mekan.not != null)
                    Text(widget.mekan.not!,
                        style:
                            yazi.bodyMedium?.copyWith(color: MolaRenk.altin)),
                ]),
              ),
            ],
          );
        },
      ),
    );
  }

  bool _okunuyor(int i) =>
      _ses.okunanParca == i &&
      (_ses.durum == SesDurumu.caliyor ||
          _ses.durum == SesDurumu.duraklatildi);

  double _ilerleme() {
    if (_ses.parcalar.isEmpty) return 0;
    if (_ses.durum == SesDurumu.bitti) return 1;
    final s = _ses.sure;
    if (_ses.ileriGeriVar && s != null && s.inMilliseconds > 0) {
      return (_ses.konum.inMilliseconds / s.inMilliseconds).clamp(0, 1);
    }
    return _ses.okunanParca / _ses.parcalar.length;
  }
}

/// Görsel gelene kadar türüne göre renkli bir alan.
class _Kahraman extends StatelessWidget {
  const _Kahraman({required this.mekan});
  final Mekan mekan;

  @override
  Widget build(BuildContext context) {
    final ikon = switch (mekan.tur) {
      MekanTuru.tarihiAlan => Icons.account_balance,
      MekanTuru.muze => Icons.museum,
      MekanTuru.molaNoktasi => Icons.local_cafe,
    };
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [MolaRenk.zumrutKoyu, MolaRenk.zemin],
        ),
      ),
      child: Center(
        child: Icon(ikon,
            size: 96, color: MolaRenk.altin.withValues(alpha: 0.85)),
      ),
    );
  }
}

/// Sade bir ses dalgası: çalınan kısım zümrüt, kalanı soluk.
class _Dalga extends StatelessWidget {
  const _Dalga({required this.caliyor, required this.ilerleme});
  final bool caliyor;
  final double ilerleme;

  static const _boylar = [
    10, 18, 26, 14, 30, 22, 12, 28, 34, 20, 16, 26, 38, 24, 14, 30, 20, 12,
    24, 32, 18, 10, 22, 28, 16, 34, 26, 14, 20, 12,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      key: const ValueKey('ses-dalgasi'),
      height: 44,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          for (var i = 0; i < _boylar.length; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 4,
              height: caliyor ? _boylar[i].toDouble() : _boylar[i] * 0.6,
              decoration: BoxDecoration(
                color: i / _boylar.length <= ilerleme
                    ? MolaRenk.zumrut
                    : MolaRenk.yuzeyAcik,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
        ],
      ),
    );
  }
}
