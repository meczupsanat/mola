import 'package:flutter/foundation.dart' show mergeSort, visibleForTesting;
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
import '../servis/anlik_yer.dart';
import '../servis/mesafe.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'anlik_notlar.dart';
import 'bilesenler.dart';
import 'birlikte_yuruyus.dart';
import 'kasif_adi.dart';

enum _AkisSirasi { yeni, yakin, faydali }

/// Akıştaki bir kart ve sıralamada kullanılan bilgileri.
typedef _AkisKarti = ({
  Widget kart,
  DateTime? zaman,
  double? uzaklik,
  int fayda,
});

/// Fotoğraf ve şarkı dosyalarının adı yüklendiği anla başlar
/// ("hesap/1767091200000-ab12.jpg"); başka biçimdeyse null.
@visibleForTesting
DateTime? dosyaZamani(String yol) {
  final ms = int.tryParse(yol.split('/').last.split('-').first);
  if (ms == null || ms < 1000000000000) return null;
  return DateTime.fromMillisecondsSinceEpoch(ms);
}

/// Şehrin nabzındaki "Akış" sekmesi: anlık not bırakma kutusu, sıralama
/// seçenekleri ve şehrin değerli paylaşımlarını (anlık not, rota, yürüyüş,
/// yerel anlatım, fotoğraf ve ses) bir arada gösteren sosyal akış.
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
    this.rotaCiz,
  });

  final PilotBolge sehir;
  final Sunucu sunucu;
  final List<Mekan> mekanlar;
  final Listelerim listelerim;
  final LatLng? konum;
  final ValueChanged<Mekan>? yereGit;

  /// Nottaki "Yere git": haritada rota çizer.
  final ValueChanged<Mekan>? rotaCiz;
  final void Function(PaylasilanRota rota, List<Mekan> duraklar) rotaAl;
  final ValueChanged<int> sekmeAc;

  @override
  State<NabizTumuAkisi> createState() => _NabizTumuAkisiState();
}

class _NabizTumuAkisiState extends State<NabizTumuAkisi> {
  static const double _fotoCevre = 500;

  final _metin = TextEditingController();
  bool _yukleniyor = true;
  bool _hata = false;
  bool _yazAcik = false;
  bool _gonderiyor = false;
  _AkisSirasi _sira = _AkisSirasi.yeni;
  List<AnlikNot> _notlar = const [];
  List<PaylasilanRota> _rotalar = const [];
  List<BirlikteYuruyus> _yuruyusler = const [];
  List<(String yol, String mekanId)> _fotograflar = const [];
  List<SehirSarkisi> _sarkilar = const [];
  List<YerelYer> _yereller = const [];
  List<YerSesi> _yerSesleri = const [];

  /// Katkıların altında görünen adlar: (tür, hedef) → ad.
  Map<(String, String), String> _kasifler = const {};

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  @override
  void dispose() {
    _metin.dispose();
    super.dispose();
  }

  ({String ad, LatLng nokta})? get _yer {
    final k = widget.konum;
    if (k == null || !widget.sehir.iceriyorMu(k)) return null;
    return anlikNotYeri(k, widget.mekanlar, widget.sehir);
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

  void _soyle(String mesaj) {
    ScaffoldMessenger.maybeOf(context)
        ?.showSnackBar(SnackBar(content: Text(mesaj)));
  }

  Future<void> _yukle() async {
    var hata = false;
    // Gelmeyen türde eldeki liste kalır; "paylaşım yok" denmez.
    Future<List<T>> al<T>(Future<List<T>> istek, List<T> eldeki) async {
      try {
        return await istek;
      } catch (_) {
        hata = true;
        return eldeki;
      }
    }

    final sv = widget.sunucu;
    final sehir = widget.sehir.id;
    final fotoIds = [for (final m in _fotoMekanlari) m.id];
    final (
      notlar,
      rotalar,
      yuruyusler,
      fotograflar,
      sarkilar,
      yereller,
      yerSesleri,
    ) = await (
      al(sv.anlikNotlar(sehir), _notlar),
      al(sv.sehirRotalari(sehir), _rotalar),
      al(sv.sehirYuruyusleri(sehir), _yuruyusler),
      fotoIds.isEmpty
          ? Future.value(const <(String, String)>[])
          : al(sv.sehirFotograflari(fotoIds), _fotograflar),
      al(sv.sehirSarkilari(sehir), _sarkilar),
      al(sv.sehirYerelYerleri(sehir), _yereller),
      widget.mekanlar.isEmpty
          ? Future.value(const <YerSesi>[])
          : al(
              sv.sehirSesleri([for (final m in widget.mekanlar) m.id]),
              _yerSesleri,
            ),
    ).wait;
    if (!mounted) return;
    setState(() {
      _notlar = notlar;
      _rotalar = rotalar;
      _yuruyusler = yuruyusler;
      _fotograflar = fotograflar;
      _sarkilar = sarkilar;
      _yereller = yereller;
      _yerSesleri = yerSesleri;
      _hata = hata;
      _yukleniyor = false;
    });
    // Adlar listeyi bekletmez; sonradan yerine oturur.
    final hedefler = {
      'foto': [for (final f in fotograflar) f.$1],
      'yer': [for (final y in yereller) '${y.id}'],
      'ses': [for (final s in yerSesleri) s.yol],
    };
    final adlar = await Future.wait([
      for (final MapEntry(:key, :value) in hedefler.entries)
        kasifAdlariYukle(sv, key, value),
    ]);
    if (!mounted) return;
    final yeni = {
      for (final (i, tur) in hedefler.keys.indexed)
        for (final MapEntry(:key, :value) in adlar[i].entries)
          (tur, key): value,
    };
    if (yeni.isNotEmpty || _kasifler.isNotEmpty) {
      setState(() => _kasifler = yeni);
    }
  }

  void _yenidenYukle() {
    setState(() => _yukleniyor = true);
    _yukle();
  }

  Future<void> _paylas() async {
    final yer = _yer;
    final metin = _metin.text.trim();
    if (yer == null || metin.isEmpty || _gonderiyor) return;
    setState(() => _gonderiyor = true);
    try {
      await widget.sunucu.anlikNotYaz(
        sehir: widget.sehir.id,
        yerAdi: yer.ad,
        nokta: yer.nokta,
        metin: metin,
      );
      _metin.clear();
      FocusManager.instance.primaryFocus?.unfocus();
      if (mounted) setState(() => _yazAcik = false);
      await _yukle();
    } catch (e) {
      final s = '$e';
      _soyle(
        s.contains('Biraz bekle')
            ? ceviri.ikiNotArasindaBirDakikaOlmali
            : s.contains('uygunsuz')
            ? ceviri.nottaUygunOlmayanBirSozVar
            : sinirMesaji(e) ?? ceviri.notGonderilemedi,
      );
    } finally {
      if (mounted) setState(() => _gonderiyor = false);
    }
  }

  Future<void> _notTepki(AnlikNot n, {required bool yanlis}) async {
    try {
      final yeni = await widget.sunucu.anlikNotTepki(n.id, yanlis: yanlis);
      if (!mounted) return;
      setState(() {
        _notlar = [
          for (final x in _notlar)
            x.id == n.id
                ? x.tepkiyle(
                    tesekkurEtti: yanlis ? null : yeni,
                    yanlisDedi: yanlis ? yeni : null,
                  )
                : x,
        ];
      });
    } catch (_) {
      _soyle(ceviri.suAnOlmadiBirazSonraDene);
    }
  }

  /// Bütün türleri seçili sıraya göre tek listede dizer. Eşitlikte ve
  /// bilgisi olmayan kartlarda sunucudan gelen sıra korunur.
  List<Widget> _akis() {
    final k = widget.konum;
    double? uzaklik(Iterable<LatLng> noktalar) {
      if (k == null) return null;
      double? enKisa;
      for (final n in noktalar) {
        final d = metreArasi(k, n);
        if (enKisa == null || d < enKisa) enKisa = d;
      }
      return enKisa;
    }

    double? yereUzaklik(String mekanId) => uzaklik([?_yerBul(mekanId)?.konum]);

    final kartlar = <_AkisKarti>[
      for (final n in _notlar)
        (
          kart: _anlikKarti(n),
          zaman: n.zaman,
          uzaklik: uzaklik([n.nokta]),
          fayda: n.tesekkur,
        ),
      for (final r in _rotalar)
        if ([for (final id in r.duraklar) ?_yerBul(id)] case final duraklar
            when duraklar.length >= 2)
          (
            kart: _rotaKarti(r, duraklar),
            zaman: r.zaman,
            uzaklik: uzaklik([for (final m in duraklar) m.konum]),
            fayda: r.oy,
          ),
      for (final f in _fotograflar)
        (
          kart: _fotoKarti(f.$1, f.$2),
          zaman: dosyaZamani(f.$1),
          uzaklik: yereUzaklik(f.$2),
          fayda: 0,
        ),
      // Yürüyüşün "zaman"ı buluşma saatidir; sıralama paylaşıldığı ana bakar.
      // Eski sunucu bu anı vermezse kart tarihi bilinenlerden sonra gelir.
      for (final y in _yuruyusler)
        (
          kart: _yuruyusKarti(y),
          zaman: y.olusturma,
          uzaklik: yereUzaklik(y.mekanId),
          fayda: y.katilimci,
        ),
      for (final y in _yereller)
        (
          kart: _yerelKarti(y),
          zaman: y.olusturma,
          uzaklik: uzaklik([y.konum]),
          fayda: y.dogrulama,
        ),
      for (final s in _yerSesleri)
        if (_yerBul(s.mekanId) case final m?)
          (
            kart: _yerSesiKarti(s, m),
            zaman: s.zaman,
            uzaklik: uzaklik([m.konum]),
            fayda: 0,
          ),
      for (final s in _sarkilar)
        (
          kart: _sesKarti(s),
          zaman: dosyaZamani(s.yol),
          uzaklik: null,
          fayda: s.oy,
        ),
    ];

    int zamanla(_AkisKarti a, _AkisKarti b) => switch ((a.zaman, b.zaman)) {
      (final x?, final y?) => y.compareTo(x),
      (null, null) => 0,
      (null, _) => 1,
      (_, null) => -1,
    };
    int sirala(_AkisKarti a, _AkisKarti b) {
      final fark = switch (_sira) {
        _AkisSirasi.yeni => 0,
        _AkisSirasi.yakin => (a.uzaklik ?? double.infinity).compareTo(
          b.uzaklik ?? double.infinity,
        ),
        _AkisSirasi.faydali => b.fayda.compareTo(a.fayda),
      };
      return fark != 0 ? fark : zamanla(a, b);
    }

    mergeSort(kartlar, compare: sirala);
    return [for (final k in kartlar) k.kart];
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
    return arapcaMi ? '$s س $dk د' : dil('$s sa $dk dk', '$s hr $dk min');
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

  Widget _yazmaKutusu() {
    final yer = _yer;
    final ipuclari = anlikNotIpuclari();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CamKutu(
          key: const ValueKey('tumu-yaz-kutusu'),
          dolgu: const EdgeInsets.fromLTRB(14, 10, 8, 8),
          child: yer == null
              ? Row(
                  children: [
                    Expanded(
                      child: Text(
                        ceviri.notBirakmakIcinBuSehirdeOlman,
                        style: TextStyle(color: MolaRenk.metinIkincil),
                      ),
                    ),
                    IconButton(
                      key: const ValueKey('tumu-yaz-kapat'),
                      tooltip: ceviri.kapat,
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.close, size: 20),
                      onPressed: () => setState(() => _yazAcik = false),
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            ceviri.merhabaGezginBuradaSuAnNe,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        IconButton(
                          key: const ValueKey('tumu-yaz-kapat'),
                          tooltip: ceviri.kapat,
                          visualDensity: VisualDensity.compact,
                          icon: const Icon(Icons.close, size: 20),
                          onPressed: () => setState(() => _yazAcik = false),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 6),
                      child: TextField(
                        key: const ValueKey('anlik-not-metin'),
                        controller: _metin,
                        maxLength: anlikNotSinir,
                        minLines: 1,
                        maxLines: 3,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: InputDecoration(
                          hintText: ceviri.kisaBirNotYazCevredekilerGorsun,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    if (_metin.text.isEmpty) ...[
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (var i = 0; i < ipuclari.length; i++)
                            ActionChip(
                              key: ValueKey('not-ipucu-$i'),
                              visualDensity: VisualDensity.compact,
                              label: Text(
                                ipuclari[i],
                                style: const TextStyle(fontSize: 12),
                              ),
                              onPressed: () => setState(() {
                                final s = ipuclari[i];
                                _metin.value = TextEditingValue(
                                  text: s,
                                  selection: TextSelection.collapsed(
                                    offset: s.length,
                                  ),
                                );
                              }),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                    ],
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 6),
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 18,
                            color: MolaRenk.altin,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              yer.ad,
                              key: const ValueKey('anlik-not-yeri'),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: MolaRenk.metinIkincil,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          FilledButton(
                            key: const ValueKey('anlik-not-paylas'),
                            onPressed: _metin.text.trim().isEmpty || _gonderiyor
                                ? null
                                : _paylas,
                            child: Text(ceviri.paylas),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
        if (yer != null) ...[
          const SizedBox(height: 5),
          Text(
            ceviri.tamKonumunGosterilmezYalnizYerinAdi,
            style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12),
          ),
        ],
      ],
    );
  }

  Widget _anlikKarti(AnlikNot n) {
    final mekan = notMekaniBul(n, widget.mekanlar);
    final yereGit = (widget.yereGit != null && mekan != null)
        ? () => widget.yereGit!(mekan)
        : null;
    // Tehlikeli yere yol çizilmez.
    final rotaCiz =
        (widget.rotaCiz != null && mekan != null && !mekan.tehlikeli)
        ? () => widget.rotaCiz!(mekan)
        : null;
    return Opacity(
      opacity: n.soldu ? 0.55 : 1,
      child: CamKutu(
        key: ValueKey('tumu-anlatim-${n.id}'),
        dolgu: const EdgeInsets.fromLTRB(14, 11, 14, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _turRozeti(
                  Icons.bolt,
                  arapcaMi ? 'لحظي' : dil('Anlık', 'Live'),
                  MolaRenk.altin,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: notYerAdi(
                      Text(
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
                      yereGit,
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
            if (n.soldu)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  ceviri.gezginlerArtikDogruOlmadiginiSoyluyor,
                  style: TextStyle(
                    color: MolaRenk.metinIkincil,
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            const SizedBox(height: 4),
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 4,
                runSpacing: 2,
                children: [
                  if (!n.benim)
                    Wrap(
                      spacing: 2,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        TextButton.icon(
                          key: ValueKey('tumu-tesekkur-${n.id}'),
                          onPressed: () => _notTepki(n, yanlis: false),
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
                        ),
                        TextButton.icon(
                          key: ValueKey('tumu-yanlis-${n.id}'),
                          onPressed: () => _notTepki(n, yanlis: true),
                          style: TextButton.styleFrom(
                            foregroundColor: n.benimYanlis
                                ? MolaRenk.nar
                                : MolaRenk.metinIkincil,
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            visualDensity: VisualDensity.compact,
                          ),
                          icon: const Icon(
                            Icons.do_not_disturb_on_outlined,
                            size: 16,
                          ),
                          label: Text(
                            ceviri.dogruDegil,
                            style: const TextStyle(fontSize: 12.5),
                          ),
                        ),
                      ],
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
                  if (rotaCiz != null)
                    TextButton(
                      key: ValueKey('tumu-yere-git-${n.id}'),
                      onPressed: rotaCiz,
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
                          const Icon(Icons.directions_walk, size: 16),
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
          Text(
            r.ad,
            style: yazi.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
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
                  side: BorderSide(
                    color: MolaRenk.altin.withValues(alpha: 0.7),
                  ),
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
            if (_kasifler[('foto', yol)] case final ad?) ...[
              const SizedBox(height: 6),
              KasifSatiri(ad: ad),
            ],
          ],
        ),
      ),
    );
  }

  Widget _yuruyusKarti(BirlikteYuruyus y) => GestureDetector(
    key: ValueKey('tumu-yuruyus-${y.id}'),
    onTap: () => widget.sekmeAc(2),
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
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.w700),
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
                  style: TextStyle(
                    color: MolaRenk.metinIkincil,
                    fontSize: 12.5,
                  ),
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

  Widget _sesKarti(SehirSarkisi s) => _sesGovdesi(
    anahtar: 'tumu-ses-${s.id}',
    ac: () => widget.sekmeAc(5),
    baslik: s.eserAdi,
    alt: s.gorunenAd,
  );

  /// Yer için kaydedilen ses: dokununca o yerin sayfası açılır, orada
  /// dinlenir.
  Widget _yerSesiKarti(YerSesi s, Mekan m) => _sesGovdesi(
    anahtar: 'tumu-yer-sesi-${s.yol}',
    ac: widget.yereGit == null ? null : () => widget.yereGit!(m),
    baslik: m.ad,
    alt:
        '${switch (_kasifler[('ses', s.yol)]) {
          final ad? => ceviri.kasif0(ad),
          null => ceviri.yerSesiGezginden,
        }} · '
        '${s.sure ~/ 60}:${(s.sure % 60).toString().padLeft(2, '0')}',
  );

  Widget _sesGovdesi({
    required String anahtar,
    required VoidCallback? ac,
    required String baslik,
    required String alt,
  }) => GestureDetector(
    key: ValueKey(anahtar),
    onTap: ac,
    child: CamKutu(
      dolgu: const EdgeInsets.fromLTRB(14, 11, 14, 11),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: MolaRenk.nar.withValues(alpha: 0.2),
              border: Border.all(color: MolaRenk.nar.withValues(alpha: 0.5)),
            ),
            child: Icon(Icons.play_arrow_rounded, color: MolaRenk.nar),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _turRozeti(
                  Icons.mic_none_outlined,
                  arapcaMi ? 'صوت' : dil('Ses', 'Audio'),
                  MolaRenk.nar,
                ),
                const SizedBox(height: 5),
                Text(
                  baslik,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                if (alt.isNotEmpty)
                  Text(
                    alt,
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
    onTap: () => widget.sekmeAc(3),
    child: CamKutu(
      dolgu: const EdgeInsets.fromLTRB(14, 11, 14, 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _turRozeti(
            Icons.record_voice_over_outlined,
            arapcaMi ? 'حكاية' : dil('Anlatım', 'Story'),
            MolaRenk.erguvan,
          ),
          const SizedBox(height: 6),
          Text(
            y.ad,
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 2),
          Text(
            y.anlatim,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 13),
          ),
          if (_kasifler[('yer', '${y.id}')] case final ad?) ...[
            const SizedBox(height: 4),
            KasifSatiri(ad: ad),
          ],
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final toplamTesekkur = _notlar
        .where((n) => n.benim)
        .fold<int>(0, (t, n) => t + n.tesekkur);
    final kartlar = _akis();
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
        if (_yazAcik)
          _yazmaKutusu()
        else
          CamKutu(
            key: const ValueKey('tumu-hizli-paylas'),
            dolgu: const EdgeInsetsDirectional.fromSTEB(12, 4, 4, 4),
            child: Row(
              children: [
                // Simge de yazı gibi not kutusunu açar (Müslüm, 31 Aralık
                // 2026: "tıklıyorum hiç bir şey olmuyor").
                Expanded(
                  child: Semantics(
                    button: true,
                    child: InkWell(
                      key: const ValueKey('tumu-not-ac'),
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => setState(() => _yazAcik = true),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 48),
                        child: Row(
                          children: [
                            Icon(
                              Icons.add_circle_outline,
                              size: 22,
                              color: MolaRenk.altin,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                arapcaMi
                                    ? 'شارك ملاحظة لحظية حول $yakinYer...'
                                    : dil(
                                        '$yakinYer çevresinden anlık bir not paylaş...',
                                        'Share a live note around $yakinYer...',
                                      ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: MolaRenk.metinIkincil,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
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
                    color: MolaRenk.nar,
                  ),
                  onPressed: () => widget.sekmeAc(5),
                ),
              ],
            ),
          ),
        if (kartlar.length >= 3) ...[
          const SizedBox(height: 10),
          Wrap(
            key: const ValueKey('anlik-siralama'),
            spacing: 6,
            runSpacing: 6,
            children: [
              ChoiceChip(
                key: const ValueKey('anlik-sirala-yeni'),
                visualDensity: VisualDensity.compact,
                label: Text(
                  arapcaMi ? 'الأحدث' : dil('En yeni', 'Newest'),
                  style: const TextStyle(fontSize: 12),
                ),
                selected: _sira == _AkisSirasi.yeni,
                onSelected: (_) => setState(() => _sira = _AkisSirasi.yeni),
              ),
              if (widget.konum != null)
                ChoiceChip(
                  key: const ValueKey('anlik-sirala-yakin'),
                  visualDensity: VisualDensity.compact,
                  label: Text(
                    arapcaMi ? 'الأقرب' : dil('Yakınımda', 'Nearby'),
                    style: const TextStyle(fontSize: 12),
                  ),
                  selected: _sira == _AkisSirasi.yakin,
                  onSelected: (_) => setState(() => _sira = _AkisSirasi.yakin),
                ),
              ChoiceChip(
                key: const ValueKey('anlik-sirala-faydali'),
                visualDensity: VisualDensity.compact,
                label: Text(
                  arapcaMi ? 'الأكثر فائدة' : dil('En faydalı', 'Most helpful'),
                  style: const TextStyle(fontSize: 12),
                ),
                selected: _sira == _AkisSirasi.faydali,
                onSelected: (_) => setState(() => _sira = _AkisSirasi.faydali),
              ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        if (_yukleniyor)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator(),
            ),
          )
        else if (kartlar.isEmpty && _hata)
          CamKutu(
            key: const ValueKey('tumu-yuklenemedi'),
            dolgu: const EdgeInsets.all(16),
            child: YuklenemediSatiri(yenidenDene: _yenidenYukle),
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
                  onPressed: () => setState(() => _yazAcik = true),
                  icon: const Icon(Icons.bolt, size: 19),
                  label: Text(
                    arapcaMi
                        ? 'ابدأ بأول ملاحظة'
                        : dil(
                            'İlk anlık notu sen bırak',
                            'Share the first live note',
                          ),
                  ),
                ),
              ],
            ),
          )
        else ...[
          if (_hata)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: YuklenemediSatiri(
                mesaj: ceviri.baziPaylasimlarYuklenemedi,
                yenidenDene: _yenidenYukle,
              ),
            ),
          for (final k in kartlar)
            Padding(padding: const EdgeInsets.only(bottom: 10), child: k),
        ],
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
