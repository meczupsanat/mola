import 'package:material_ui/material_ui.dart';

import '../durum/calan_hikaye.dart';
import '../durum/okuma_hizi.dart';
import '../model/mekan.dart';
import '../servis/arka_muzik.dart';
import '../servis/gercek_ses_kontrol.dart';
import '../servis/ses_kontrol.dart';
import '../servis/ses_imzasi.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'onay_ekrani.dart';
import '../dil.dart';

/// Testte gerçek oynatıcı yerine sahtesi verilir.
typedef SesKontrolKurucu = SesKontrol Function(Mekan mekan);

SesKontrol _varsayilanKurucu(Mekan m) => sesKontrolKur(
  sesUrl: m.sesYolu,
  metin: m.hikayeYazisi,
  acilis: () => sesImzasiCal(m),
  acilisiKes: sesImzasiniKes,
);

/// Sunumdaki "Sesli Kapsül": üstte büyük görsel alan, ortada ses dalgası
/// ve düğmeler, altta okunan cümleyle birlikte akan metin.
class SesliKapsulEkrani extends StatefulWidget {
  const SesliKapsulEkrani({
    super.key,
    required this.mekan,
    this.kurucu = _varsayilanKurucu,
    this.kendiliginBasla = false,
    this.bitince,
  });

  /// Hikâye sonuna kadar dinlenince bir kez çağrılır (şehir defteri için).
  final VoidCallback? bitince;

  final Mekan mekan;
  final SesKontrolKurucu kurucu;

  /// Yanına gelince açıldıysa hikâye kendiliğinden başlar.
  final bool kendiliginBasla;

  @override
  State<SesliKapsulEkrani> createState() => _SesliKapsulEkraniState();
}

class _SesliKapsulEkraniState extends State<SesliKapsulEkrani> {
  // Oynatıcı sayfada değil, uygulamanın ortak dinleme yerinde durur:
  // sayfadan çıkınca, ekran kapanınca dinleme sürer.
  late SesKontrol _ses = _al();

  SesKontrol _al() =>
      calanHikaye.al(widget.mekan, widget.kurucu, bitince: widget.bitince);

  /// Dinleme kilit ekranından ya da başka bir hikâyeden durdurulduysa bu
  /// sayfanın oynatıcısı kapanmıştır; sayfa yeni bir oynatıcıya geçer.
  void _ortakDegisti() {
    if (!mounted || identical(calanHikaye.ses, _ses)) return;
    // Başka bir yer dinleniyorsa ona dokunulmaz; dinle'ye basınca geçilir.
    if (calanHikaye.ses != null) return;
    _yeniOynatici();
  }

  void _yeniOynatici() {
    _ses.removeListener(_okunanaKaydir);
    setState(() => _ses = _al());
    _ses.addListener(_okunanaKaydir);
  }

  /// Cihaz sesinde bir önceki ya da sonraki cümleden okur.
  void _cumleyeGec(int fark) {
    if (!identical(calanHikaye.ses, _ses)) _yeniOynatici();
    final hedef = (_ses.okunanParca + fark).clamp(0, _ses.parcalar.length - 1);
    _ses.cumledenBasla(hedef);
  }

  /// Dinle düğmesi: oynatıcı kapanmışsa önce yenisi alınır.
  void _degistir() {
    if (!identical(calanHikaye.ses, _ses)) {
      _yeniOynatici();
      _ses.oynat();
      return;
    }
    _ses.degistir();
  }

  final _cumleAnahtarlari = <int, GlobalKey>{};
  int _sonOkunan = -1;

  @override
  void initState() {
    super.initState();
    _ses.addListener(_okunanaKaydir);
    calanHikaye.addListener(_ortakDegisti);
    if (widget.kendiliginBasla && _ses.durum != SesDurumu.caliyor) {
      _ses.oynat();
    }
  }

  /// Okunan cümle ekranın dışına kayınca görünür yere getirilir.
  /// Kullanıcı elle kaydırınca otomatik kaydırma 4 saniye bekler; okumak
  /// istediği yeri elinden almaz.
  DateTime? _elleKaydirdi;

  void _okunanaKaydir() {
    final i = _ses.okunanParca;
    if (i == _sonOkunan || _ses.durum != SesDurumu.caliyor) return;
    _sonOkunan = i;
    final e = _elleKaydirdi;
    if (e != null &&
        DateTime.now().difference(e) < const Duration(seconds: 4)) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final c = _cumleAnahtarlari[i]?.currentContext;
      if (c == null || !mounted) return;
      Scrollable.ensureVisible(
        c,
        alignment: 0.3,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 350),
        alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
      );
    });
  }

  @override
  void dispose() {
    calanHikaye.removeListener(_ortakDegisti);
    _ses.removeListener(_okunanaKaydir);
    calanHikaye.sayfaKapandi(_ses);
    super.dispose();
  }

  String _sureYazisi(Duration d) {
    final dk = d.inMinutes.toString().padLeft(2, '0');
    final sn = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$dk:$sn';
  }

  /// Fotoğrafın üstündeki yazı geri okunun, durum çubuğunun ve alttaki
  /// başlığın uzağında, sağ üstte durur.
  Widget _sagUstYazi(Widget yazi) => PositionedDirectional(
    top: MediaQuery.paddingOf(context).top + 10,
    start: 56,
    end: 12,
    child: Align(alignment: AlignmentDirectional.topEnd, child: yazi),
  );

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final yukseklik = MediaQuery.sizeOf(context).height;
    return DesenliSayfa(
      body: ListenableBuilder(
        listenable: _ses,
        builder: (context, _) {
          final caliyor = _ses.durum == SesDurumu.caliyor;
          return NotificationListener<UserScrollNotification>(
            onNotification: (_) {
              _elleKaydirdi = DateTime.now();
              return false;
            },
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: yukseklik * 0.4,
                  pinned: true,
                  leading: FotografGeriDugmesi.varsa(context),
                  backgroundColor: GeceRenk.zemin,
                  foregroundColor: GeceRenk.metin,
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(
                      widget.mekan.ad,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: GeceRenk.metin,
                        shadows: const [
                          Shadow(blurRadius: 6, color: Color(0xCC000000)),
                        ],
                      ),
                    ),
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        switch (uygulamaSunucusu) {
                          final sunucu? => AyinKapagi(
                            mekanId: widget.mekan.id,
                            sunucu: sunucu,
                            yaziYeri: _sagUstYazi,
                            yedek: MekanFotografKutusu(
                              mekan: widget.mekan,
                              dolgu: true,
                              yaziYeri: _sagUstYazi,
                              karanlikGolge: true,
                              yedek: TurKahramani(tur: widget.mekan.tur),
                            ),
                          ),
                          null => MekanFotografKutusu(
                            mekan: widget.mekan,
                            dolgu: true,
                            yaziYeri: _sagUstYazi,
                            karanlikGolge: true,
                            yedek: TurKahramani(tur: widget.mekan.tur),
                          ),
                        },
                        const IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color(0x26000000),
                                  Color(0x00000000),
                                  Color(0xCC0A1630),
                                ],
                                stops: [0, 0.45, 1],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    16,
                    20,
                    32 + MediaQuery.viewPaddingOf(context).bottom,
                  ),
                  sliver: SliverList.list(
                    children: [
                      _Dalga(caliyor: caliyor, ilerleme: _ilerleme()),
                      if (_ses.ileriGeriVar && _ses.sure != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            '${_sureYazisi(_ses.konum)} / '
                            '${_sureYazisi(_ses.sure!)}',
                            textAlign: TextAlign.center,
                            style: yazi.bodySmall?.copyWith(
                              color: MolaRenk.metinIkincil,
                            ),
                          ),
                        ),
                      const SizedBox(height: 8),
                      // Oynatıcı düğmeleri her dilde soldan sağa: geri, oynat,
                      // ileri. Arapçada da 10 sn geri solda kalır.
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              key: const ValueKey('geri-10'),
                              // Kayıtta 10 sn geri; cihaz sesinde bir önceki cümle.
                              tooltip: _ses.ileriGeriVar
                                  ? ceviri.m10SaniyeGeri
                                  : ceviri.oncekiCumle,
                              iconSize: 36,
                              onPressed: _ses.ileriGeriVar
                                  ? () =>
                                        _ses.atla(const Duration(seconds: -10))
                                  : _ses.parcalar.isEmpty
                                  ? null
                                  : () => _cumleyeGec(-1),
                              icon: Icon(
                                _ses.ileriGeriVar
                                    ? Icons.replay_10
                                    : Icons.skip_previous,
                              ),
                            ),
                            const SizedBox(width: 16),
                            IconButton.filled(
                              key: const ValueKey('oynat'),
                              tooltip: _ses.durum == SesDurumu.hata
                                  ? ceviri.yenidenDene
                                  : caliyor
                                  ? ceviri.durdur
                                  : ceviri.dinle,
                              iconSize: 48,
                              onPressed: _ses.durum == SesDurumu.hata
                                  ? _ses.yenidenDene
                                  : _degistir,
                              icon: Icon(
                                _ses.durum == SesDurumu.hata
                                    ? Icons.refresh
                                    : caliyor
                                    ? Icons.pause
                                    : Icons.play_arrow,
                              ),
                            ),
                            const SizedBox(width: 16),
                            IconButton(
                              key: const ValueKey('ileri-10'),
                              tooltip: _ses.ileriGeriVar
                                  ? ceviri.m10SaniyeIleri
                                  : ceviri.sonrakiCumle,
                              iconSize: 36,
                              onPressed: _ses.ileriGeriVar
                                  ? () => _ses.atla(const Duration(seconds: 10))
                                  : _ses.parcalar.isEmpty
                                  ? null
                                  : () => _cumleyeGec(1),
                              icon: Icon(
                                _ses.ileriGeriVar
                                    ? Icons.forward_10
                                    : Icons.skip_next,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _ses.durum == SesDurumu.hata
                            ? ceviri.sesAcilamadiInternetBaglantiniKontrolEdip
                            : _ses.kaynakYazisi,
                        key: const ValueKey('ses-kaynagi'),
                        textAlign: TextAlign.center,
                        style: yazi.bodySmall?.copyWith(
                          color: _ses.durum == SesDurumu.hata
                              ? MolaRenk.altin
                              : MolaRenk.metinIkincil,
                        ),
                      ),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          ValueListenableBuilder<OkumaHizi>(
                            valueListenable: okumaHiziAyari,
                            builder: (_, hiz, _) => TextButton.icon(
                              key: const ValueKey('ses-hizi'),
                              onPressed: () {
                                final sonraki = switch (hiz) {
                                  OkumaHizi.yavas => OkumaHizi.normal,
                                  OkumaHizi.normal => OkumaHizi.hizli,
                                  OkumaHizi.hizli => OkumaHizi.yavas,
                                };
                                okumaHiziAyari.sec(sonraki);
                              },
                              icon: const Icon(Icons.speed, size: 18),
                              label: Text(switch (hiz) {
                                OkumaHizi.yavas => '0.8×',
                                OkumaHizi.normal => '1.0×',
                                OkumaHizi.hizli => '1.25×',
                              }),
                            ),
                          ),
                          if (sehirMuzigi(widget.mekan) != null)
                            ValueListenableBuilder<bool>(
                              valueListenable: muzikAyari,
                              builder: (_, acik, _) => TextButton.icon(
                                key: const ValueKey('arka-muzik'),
                                onPressed: () {
                                  muzikAyari.sec(!acik);
                                  final m = calanHikaye.muzik;
                                  if (acik) {
                                    m?.kapat();
                                  } else {
                                    m?.durumDegisti(_ses.durum, widget.mekan);
                                  }
                                },
                                icon: Icon(
                                  acik ? Icons.music_note : Icons.music_off,
                                  size: 18,
                                ),
                                label: Text(
                                  acik
                                      ? ceviri.arkadaMuzikAcik
                                      : ceviri.arkadaMuzikKapali,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      for (var i = 0; i < _ses.parcalar.length; i++)
                        Padding(
                          key: _cumleAnahtarlari.putIfAbsent(i, GlobalKey.new),
                          padding: const EdgeInsets.only(bottom: 10),
                          child: AnimatedDefaultTextStyle(
                            key: ValueKey('metin-$i'),
                            duration: const Duration(milliseconds: 250),
                            style: (yazi.bodyLarge ?? const TextStyle())
                                .copyWith(
                                  color: _okunuyor(i)
                                      ? MolaRenk.metin
                                      : MolaRenk.metinIkincil,
                                  fontWeight: _okunuyor(i)
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                            child: InkWell(
                              key: ValueKey('cumle-$i'),
                              borderRadius: BorderRadius.circular(6),
                              onTap: () {
                                if (!identical(calanHikaye.ses, _ses)) {
                                  _yeniOynatici();
                                }
                                _ses.cumledenBasla(i);
                              },
                              child: Semantics(
                                hint: ceviri.buCumledenDinlemekIcinDokun,
                                child: Text(_ses.parcalar[i]),
                              ),
                            ),
                          ),
                        ),
                      if (widget.mekan.not != null)
                        Text(
                          widget.mekan.notYazisi!,
                          style: yazi.bodyMedium?.copyWith(
                            color: MolaRenk.altin,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  bool _okunuyor(int i) =>
      _ses.okunanParca == i &&
      (_ses.durum == SesDurumu.caliyor || _ses.durum == SesDurumu.duraklatildi);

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

/// Sade bir ses dalgası: çalınan kısım zümrüt, kalanı soluk.
class _Dalga extends StatelessWidget {
  const _Dalga({required this.caliyor, required this.ilerleme});
  final bool caliyor;
  final double ilerleme;

  static const _boylar = [
    10,
    18,
    26,
    14,
    30,
    22,
    12,
    28,
    34,
    20,
    16,
    26,
    38,
    24,
    14,
    30,
    20,
    12,
    24,
    32,
    18,
    10,
    22,
    28,
    16,
    34,
    26,
    14,
    20,
    12,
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
