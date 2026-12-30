import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../durum/listelerim.dart';
import '../model/anlik_not.dart';
import '../model/birlikte_yuruyus.dart';
import '../model/mekan.dart';
import '../model/paylasilan_rota.dart';
import '../model/pilot_bolge.dart';
import '../model/sehir_sarkisi.dart';
import '../model/yerel_yer.dart';
import '../servis/mesafe.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'anlik_notlar.dart';
import 'bilesenler.dart';
import 'birlikte_yuruyus.dart';

/// Şehrin nabzındaki "Tümü" birleşik akışı: şehrin değerli paylaşımlarını
/// (anlatım, rota, yürüyüş, fotoğraf, ses ve yerel yer) tek sosyal akışta
/// karıştırarak gösterir.
class NabizTumuAkisi extends StatefulWidget {
  const NabizTumuAkisi({
    super.key,
    required this.sehir,
    required this.sunucu,
    required this.mekanlar,
    required this.listelerim,
    required this.rotaAl,
    required this.sekmeAc,
    this.konum,
    this.yereGit,
  });

  final PilotBolge sehir;
  final Sunucu sunucu;
  final List<Mekan> mekanlar;
  final Listelerim listelerim;
  final LatLng? konum;
  final ValueChanged<Mekan>? yereGit;
  final void Function(PaylasilanRota rota, List<Mekan> duraklar) rotaAl;
  final ValueChanged<int> sekmeAc;

  @override
  State<NabizTumuAkisi> createState() => _NabizTumuAkisiState();
}

class _NabizTumuAkisiState extends State<NabizTumuAkisi> {
  static const double _fotoCevre = 500;

  bool _yukleniyor = true;
  List<AnlikNot> _notlar = const [];
  List<PaylasilanRota> _rotalar = const [];
  List<BirlikteYuruyus> _yuruyusler = const [];
  List<(String yol, String mekanId)> _fotograflar = const [];
  List<SehirSarkisi> _sarkilar = const [];
  List<YerelYer> _yereller = const [];

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  List<Mekan> get _fotoMekanlari {
    final k = widget.konum;
    if (k == null) return widget.mekanlar;
    return [
      for (final m in widget.mekanlar)
        if (metreArasi(k, m.konum) <= _fotoCevre ||
            widget.listelerim.ugradiMi(m.id))
          m,
    ];
  }

  Mekan? _yerBul(String id) {
    for (final m in widget.mekanlar) {
      if (m.id == id) return m;
    }
    return null;
  }

  String _enYakinYerAdi() {
    final k = widget.konum;
    if (k != null && widget.mekanlar.isNotEmpty) {
      Mekan? enYakin;
      var enKisa = double.infinity;
      for (final m in widget.mekanlar) {
        final d = metreArasi(k, m.konum);
        if (d < enKisa) {
          enKisa = d;
          enYakin = m;
        }
      }
      if (enYakin != null && enKisa <= 2000) return enYakin.ad;
    }
    return widget.sehir.ad;
  }

  Future<void> _yukle() async {
    final fotoIds = [for (final m in _fotoMekanlari) m.id];
    final sonuclar = await Future.wait<Object>([
      widget.sunucu
          .anlikNotlar(widget.sehir.id)
          .catchError((Object _) => const <AnlikNot>[]),
      widget.sunucu
          .sehirRotalari(widget.sehir.id)
          .catchError((Object _) => const <PaylasilanRota>[]),
      widget.sunucu
          .sehirYuruyusleri(widget.sehir.id)
          .catchError((Object _) => const <BirlikteYuruyus>[]),
      (fotoIds.isEmpty
              ? Future.value(const <(String, String)>[])
              : widget.sunucu.sehirFotograflari(fotoIds))
          .catchError((Object _) => const <(String, String)>[]),
      widget.sunucu
          .sehirSarkilari(widget.sehir.id)
          .catchError((Object _) => const <SehirSarkisi>[]),
      widget.sunucu
          .sehirYerelYerleri(widget.sehir.id)
          .catchError((Object _) => const <YerelYer>[]),
    ]);
    if (!mounted) return;
    setState(() {
      _notlar = sonuclar[0] as List<AnlikNot>;
      _rotalar = sonuclar[1] as List<PaylasilanRota>;
      _yuruyusler = sonuclar[2] as List<BirlikteYuruyus>;
      _fotograflar = sonuclar[3] as List<(String, String)>;
      _sarkilar = sonuclar[4] as List<SehirSarkisi>;
      _yereller = sonuclar[5] as List<YerelYer>;
      _yukleniyor = false;
    });
  }

  Future<void> _notTesekkur(AnlikNot n) async {
    try {
      final yeni = await widget.sunucu.anlikNotTepki(n.id, yanlis: false);
      if (!mounted) return;
      setState(() {
        _notlar = [
          for (final x in _notlar)
            x.id == n.id ? x.tepkiyle(tesekkurEtti: yeni) : x,
        ];
      });
    } catch (_) {
      ScaffoldMessenger.maybeOf(
        context,
      )?.showSnackBar(SnackBar(content: Text(ceviri.suAnOlmadiBirazSonraDene)));
    }
  }

  List<Widget> _karisikAkis() {
    final anlatimlar = <Widget>[
      for (final n in _notlar) _anlatimKarti(n),
    ];
    final rotalar = <Widget>[
      for (final r in _rotalar)
        if ([for (final id in r.duraklar) ?_yerBul(id)]
            case final duraklar when duraklar.length >= 2)
          _rotaKarti(r, duraklar),
    ];
    final fotograflar = <Widget>[
      for (final f in _fotograflar) _fotoKarti(f.$1, f.$2),
    ];
    final yuruyusler = <Widget>[
      for (final y in _yuruyusler) _yuruyusKarti(y),
    ];
    final sarkilar = <Widget>[
      for (final s in _sarkilar) _sesKarti(s),
    ];
    final yereller = <Widget>[
      for (final y in _yereller) _yerelKarti(y),
    ];

    // Türleri dönüşümlü dizerek tek bakışta şehrin bütün rengini gösterir.
    final gruplar = [
      anlatimlar,
      rotalar,
      fotograflar,
      yuruyusler,
      sarkilar,
      yereller,
    ];
    final out = <Widget>[];
    var enUzun = 0;
    for (final g in gruplar) {
      if (g.length > enUzun) enUzun = g.length;
    }
    for (var i = 0; i < enUzun; i++) {
      for (final g in gruplar) {
        if (i < g.length) out.add(g[i]);
      }
    }
    return out;
  }

  String _kisaSure(List<Mekan> duraklar) {
    var metre = 0.0;
    for (var i = 1; i < duraklar.length; i++) {
      metre += metreArasi(duraklar[i - 1].konum, duraklar[i].konum);
    }
    final dkToplam =
        yuruyusDakikasi(metre) +
        duraklar.fold<int>(0, (t, m) => t + m.gezmeSuresi);
    final yuvarlak = (dkToplam / 5).round() * 5;
    final s = yuvarlak ~/ 60;
    final dk = yuvarlak % 60;
    if (s == 0) return arapcaMi ? '$dk د' : dil('$dk dk', '$dk min');
    if (dk == 0) return arapcaMi ? '$s س' : dil('$s sa', '$s hr');
    return arapcaMi
        ? '$s س $dk د'
        : dil('$s sa $dk dk', '$s hr $dk min');
  }

  Widget _turRozeti(IconData ikon, String yazi, Color renk) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: renk.withValues(alpha: 0.16),
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: renk.withValues(alpha: 0.35)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(ikon, size: 13, color: renk),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            buyukHarf(yazi),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: renk,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _anlatimKarti(AnlikNot n) {
    final mekan = notMekaniBul(n, widget.mekanlar);
    final yereGit = (widget.yereGit != null && mekan != null)
        ? () => widget.yereGit!(mekan)
        : null;
    return Opacity(
      opacity: n.soldu ? 0.55 : 1,
      child: CamKutu(
        key: ValueKey('tumu-anlatim-${n.id}'),
        dolgu: const EdgeInsets.fromLTRB(14, 11, 14, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _turRozeti(
                  Icons.edit_note,
                  arapcaMi ? 'حكاية' : dil('Anlatım', 'Story'),
                  MolaRenk.altin,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: yereGit,
                    child: Text(
                      buyukHarf(n.yerAdi),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: MolaRenk.altin,
                        fontWeight: FontWeight.w700,
                        fontSize: 11.5,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  anlikNotZamani(n.zaman),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(n.metin, style: const TextStyle(height: 1.4)),
            const SizedBox(height: 4),
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 2,
                children: [
                  if (!n.benim)
                    TextButton.icon(
                      key: ValueKey('tumu-tesekkur-${n.id}'),
                      onPressed: () => _notTesekkur(n),
                      style: TextButton.styleFrom(
                        foregroundColor: n.benimTesekkur
                            ? MolaRenk.altinParlak
                            : MolaRenk.altin,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        visualDensity: VisualDensity.compact,
                      ),
                      icon: Icon(
                        n.benimTesekkur
                            ? Icons.favorite
                            : Icons.favorite_border,
                        size: 16,
                      ),
                      label: Text(
                        n.tesekkur > 0
                            ? ceviri.tesekkur0(n.tesekkur)
                            : ceviri.tesekkur,
                        style: const TextStyle(fontSize: 12.5),
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Text(
                        n.tesekkur > 0
                            ? ceviri.seninNotun0Tesekkur(n.tesekkur)
                            : ceviri.seninNotun,
                        style: TextStyle(
                          color: MolaRenk.metinIkincil,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  if (yereGit != null)
                    TextButton(
                      key: ValueKey('tumu-yere-git-${n.id}'),
                      onPressed: yereGit,
                      style: TextButton.styleFrom(
                        foregroundColor: MolaRenk.altin,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        visualDensity: VisualDensity.compact,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              yereGitYazisi(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12.5),
                            ),
                          ),
                          const Icon(Icons.chevron_right, size: 16),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rotaKarti(PaylasilanRota r, List<Mekan> duraklar) {
    final yazi = Theme.of(context).textTheme;
    return CamKutu(
      key: ValueKey('tumu-rota-${r.id}'),
      dolgu: const EdgeInsets.fromLTRB(14, 11, 14, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _turRozeti(
                Icons.route,
                arapcaMi ? 'مسار' : dil('Rota', 'Route'),
                MolaRenk.zumrut,
              ),
              const Spacer(),
              Text(
                arapcaMi
                    ? '${_kisaSure(duraklar)} · ${duraklar.length} محطات'
                    : dil(
                        '${_kisaSure(duraklar)} · ${duraklar.length} durak',
                        '${_kisaSure(duraklar)} · ${duraklar.length} stops',
                      ),
                style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(r.ad, style: yazi.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 3),
          Text(
            [for (final m in duraklar) m.ad].join(' → '),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                r.oyum ? Icons.favorite : Icons.favorite_border,
                size: 16,
                color: MolaRenk.metinIkincil,
              ),
              const SizedBox(width: 5),
              Text(
                r.oy > 0 ? ceviri.tesekkur0(r.oy) : ceviri.tesekkur,
                style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12.5),
              ),
              const Spacer(),
              OutlinedButton(
                key: ValueKey('tumu-rota-al-${r.id}'),
                onPressed: () => widget.rotaAl(r, duraklar),
                style: OutlinedButton.styleFrom(
                  foregroundColor: MolaRenk.altin,
                  side: BorderSide(color: MolaRenk.altin.withValues(alpha: 0.7)),
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                ),
                child: Text(
                  arapcaMi ? 'خذ المسار' : dil('Rotama al', 'Take route'),
                  style: const TextStyle(fontSize: 12.5),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _fotoKarti(String yol, String mekanId) {
    final mekan = _yerBul(mekanId);
    final ad = mekan?.ad ?? widget.sehir.ad;
    return GestureDetector(
      key: ValueKey('tumu-foto-$yol'),
      onTap: () => widget.sekmeAc(4),
      child: CamKutu(
        dolgu: const EdgeInsets.fromLTRB(14, 11, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _turRozeti(
                  Icons.photo_library_outlined,
                  arapcaMi ? 'صورة' : dil('Fotoğraf', 'Photo'),
                  MolaRenk.gok,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    buyukHarf(ad),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: MolaRenk.altin,
                      fontWeight: FontWeight.w700,
                      fontSize: 11.5,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                height: 150,
                width: double.infinity,
                child: _ImzaliFoto(sunucu: widget.sunucu, yol: yol),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _yuruyusKarti(BirlikteYuruyus y) => GestureDetector(
    key: ValueKey('tumu-yuruyus-${y.id}'),
    onTap: () => widget.sekmeAc(3),
    child: CamKutu(
      dolgu: const EdgeInsets.fromLTRB(14, 11, 14, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _turRozeti(
                Icons.groups_outlined,
                arapcaMi ? 'مشي جماعي' : dil('Yürüyüş', 'Walk'),
                MolaRenk.zumrut,
              ),
              const Spacer(),
              Text(
                yuruyusZamani(y.zaman),
                style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            y.rotaAdi?.isNotEmpty == true ? y.rotaAdi! : y.mekanAdi,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  arapcaMi
                      ? '${y.mekanAdi} · ${y.katilimci} مشارك'
                      : dil(
                          '${y.mekanAdi} · ${y.katilimci} kişi',
                          '${y.mekanAdi} · ${y.katilimci} going',
                        ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12.5),
                ),
              ),
              Text(
                arapcaMi ? 'استعراض' : dil('İncele', 'View'),
                style: TextStyle(
                  color: MolaRenk.altin,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Icon(Icons.chevron_right, size: 16, color: MolaRenk.altin),
            ],
          ),
        ],
      ),
    ),
  );

  Widget _sesKarti(SehirSarkisi s) => GestureDetector(
    key: ValueKey('tumu-ses-${s.id}'),
    onTap: () => widget.sekmeAc(5),
    child: CamKutu(
      dolgu: const EdgeInsets.fromLTRB(14, 11, 14, 11),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: MolaRenk.erguvan.withValues(alpha: 0.2),
              border: Border.all(
                color: MolaRenk.erguvan.withValues(alpha: 0.5),
              ),
            ),
            child: Icon(Icons.play_arrow_rounded, color: MolaRenk.erguvan),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _turRozeti(
                  Icons.mic_none_outlined,
                  arapcaMi ? 'صوت' : dil('Ses', 'Audio'),
                  MolaRenk.erguvan,
                ),
                const SizedBox(height: 5),
                Text(
                  s.eserAdi,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                if (s.gorunenAd.isNotEmpty)
                  Text(
                    s.gorunenAd,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: MolaRenk.metinIkincil,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, size: 18, color: MolaRenk.metinIkincil),
        ],
      ),
    ),
  );

  Widget _yerelKarti(YerelYer y) => GestureDetector(
    key: ValueKey('tumu-yerel-${y.id}'),
    onTap: () => widget.sekmeAc(1),
    child: CamKutu(
      dolgu: const EdgeInsets.fromLTRB(14, 11, 14, 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _turRozeti(
            Icons.record_voice_over_outlined,
            arapcaMi ? 'مكان محلي' : dil('Yerel anlatım', 'Local story'),
            MolaRenk.erguvan,
          ),
          const SizedBox(height: 6),
          Text(
            y.ad,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            y.anlatim,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 13),
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final toplamTesekkur = _notlar
        .where((n) => n.benim)
        .fold<int>(0, (t, n) => t + n.tesekkur);
    final kartlar = _karisikAkis();
    final yakinYer = _enYakinYerAdi();

    return Column(
      key: const ValueKey('nabiz-tumu-akisi'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (toplamTesekkur > 0) ...[
          Container(
            key: const ValueKey('tumu-tesekkur-ozeti'),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: MolaRenk.zumrut.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: MolaRenk.zumrut.withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.favorite_outline, size: 17, color: MolaRenk.zumrut),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    tesekkurOzetiYazisi(toplamTesekkur),
                    style: TextStyle(
                      color: MolaRenk.zumrut,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
        CamKutu(
          key: const ValueKey('tumu-hizli-paylas'),
          dolgu: const EdgeInsetsDirectional.fromSTEB(12, 4, 4, 4),
          child: Row(
            children: [
              Icon(
                Icons.add_circle_outline,
                size: 20,
                color: MolaRenk.altin,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => widget.sekmeAc(1),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      arapcaMi
                          ? 'شارك شيئًا قيّمًا حول $yakinYer...'
                          : dil(
                              '$yakinYer çevresinden değerli bir şey paylaş...',
                              'Share something valuable around $yakinYer...',
                            ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: MolaRenk.metinIkincil,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ),
              IconButton(
                key: const ValueKey('tumu-paylas-foto'),
                tooltip: arapcaMi ? 'صور' : dil('Fotoğraflar', 'Photos'),
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  Icons.photo_camera_outlined,
                  size: 20,
                  color: MolaRenk.gok,
                ),
                onPressed: () => widget.sekmeAc(4),
              ),
              IconButton(
                key: const ValueKey('tumu-paylas-ses'),
                tooltip: arapcaMi ? 'صوت' : dil('Ses', 'Audio'),
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  Icons.mic_none_outlined,
                  size: 20,
                  color: MolaRenk.erguvan,
                ),
                onPressed: () => widget.sekmeAc(5),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (_yukleniyor)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator(),
            ),
          )
        else if (kartlar.isEmpty)
          CamKutu(
            dolgu: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  arapcaMi
                      ? 'لم تتم مشاركة أي شيء هنا بعد.'
                      : dil(
                          'Bu şehirde henüz yeni bir paylaşım yok.',
                          'No recent shares in this city yet.',
                        ),
                  style: TextStyle(color: MolaRenk.metinIkincil),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: () => widget.sekmeAc(1),
                  icon: const Icon(Icons.edit_note, size: 19),
                  label: Text(
                    arapcaMi
                        ? 'ابدأ بأول حكاية'
                        : dil('İlk anlatımı sen bırak', 'Share the first story'),
                  ),
                ),
              ],
            ),
          )
        else
          for (final k in kartlar)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: k,
            ),
      ],
    );
  }
}

class _ImzaliFoto extends StatefulWidget {
  const _ImzaliFoto({required this.sunucu, required this.yol});

  final Sunucu sunucu;
  final String yol;

  @override
  State<_ImzaliFoto> createState() => _ImzaliFotoState();
}

class _ImzaliFotoState extends State<_ImzaliFoto> {
  late final Future<String?> _adres = widget.sunucu
      .fotoAdresi(widget.yol)
      .then<String?>((v) => v)
      .catchError((Object _) => null);

  Widget _yerTutucu() => ColoredBox(
    color: MolaRenk.gok.withValues(alpha: 0.12),
    child: Center(
      child: Icon(Icons.photo_outlined, size: 32, color: MolaRenk.gok),
    ),
  );

  @override
  Widget build(BuildContext context) => FutureBuilder<String?>(
    future: _adres,
    builder: (context, s) {
      final url = s.data;
      if (url == null || url.isEmpty) return _yerTutucu();
      return Image.network(
        url,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _yerTutucu(),
      );
    },
  );
}
