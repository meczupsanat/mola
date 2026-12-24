import 'package:material_ui/material_ui.dart';

import 'dart:async';
import 'dart:math' as math;

import '../dil.dart';
import '../durum/listelerim.dart';
import '../durum/semt_sayfalari.dart';
import '../harita/cevrimdisi_harita.dart';
import '../model/hazir_rota.dart';
import '../model/mekan.dart';
import '../model/pilot_bolge.dart';
import '../model/rahatlik.dart';
import '../veri/rahatlik.dart';
import '../veri/semtler.dart';
import '../veri/su_bilgisi.dart';

import 'package:latlong2/latlong.dart';

import '../servis/mesafe.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'muhur.dart';

/// Bir hazır rotanın yürüme mesafesi (duraklar arası düz çizgi toplamı).
double rotaMetresi(List<Mekan> duraklar) {
  var t = 0.0;
  for (var i = 1; i < duraklar.length; i++) {
    t += metreArasi(duraklar[i - 1].konum, duraklar[i].konum);
  }
  return t;
}

/// Yürüyüş ve gezme süresi birlikte, dakika.
int rotaDakikasi(List<Mekan> duraklar) =>
    yuruyusDakikasi(rotaMetresi(duraklar)) +
    duraklar.fold(0, (t, m) => t + m.gezmeSuresi);

/// "yaklaşık 2 sa 10 dk" biçimi.
String yaklasikSure(int dakika) {
  final s = dakika ~/ 60;
  final dk = (dakika % 60 / 5).round() * 5;
  if (s == 0) return dil('yaklaşık $dk dk', 'about $dk min');
  if (dk == 0) return dil('yaklaşık $s sa', 'about $s h');
  return dil('yaklaşık $s sa $dk dk', 'about $s h $dk min');
}

/// Şehir sayfası: kısa tanıtım, kullanıcının keşif ilerlemesi ve MOLA'nın
/// hazır rotaları. Topluluk bilgileri (puan, yorum, herkese açık rotalar)
/// sunucu geldiğinde bu sayfaya eklenecek.
class SehirEkrani extends StatelessWidget {
  const SehirEkrani({
    super.key,
    required this.sehir,
    required this.mekanlar,
    required this.rotalar,
    required this.listelerim,
    required this.rotayiAl,
    this.cevrimdisi,
  });

  final PilotBolge sehir;

  /// Haritayı telefona indirmek için; boşsa (web) bu bölüm görünmez.
  final CevrimdisiHarita? cevrimdisi;

  /// Bu şehirdeki MOLA yerleri.
  final List<Mekan> mekanlar;
  final List<HazirRota> rotalar;
  final Listelerim listelerim;

  /// Hazır rotanın durakları Rotam'a alındıktan sonra çağrılır.
  final VoidCallback rotayiAl;

  Mekan? _bul(String id) {
    for (final m in mekanlar) {
      if (m.id == id) return m;
    }
    return null;
  }

  Future<void> _al(BuildContext context, List<Mekan> duraklar) async {
    final ids = [for (final m in duraklar) m.id];
    final eski = listelerim.rotam;
    if (eski.isNotEmpty && !_ayniMi(eski, ids)) {
      final tamam = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(dil('Rotam değişsin mi?', 'Replace my route?')),
          content: Text(
            dil(
              'Rotam\'daki ${eski.length} durak bu rotanın duraklarıyla '
                  'değişecek.',
              'The ${sayili(eski.length, 'stop')} in My route will be replaced by this route\'s stops.',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(dil('Vazgeç', 'Cancel')),
            ),
            FilledButton(
              key: const ValueKey('rotam-degissin'),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(dil('Değiştir', 'Replace')),
            ),
          ],
        ),
      );
      if (tamam != true) return;
    }
    listelerim.rotaSirasi(ids);
    if (!context.mounted) return;
    Navigator.of(context).pop(true);
    rotayiAl();
  }

  static bool _ayniMi(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return DesenliSayfa(
      appBar: AppBar(backgroundColor: MolaRenk.zemin, title: Text(sehir.ad)),
      body: ListenableBuilder(
        listenable: listelerim,
        builder: (context, _) {
          final ugranan = {
            for (final m in mekanlar)
              if (listelerim.ugradiMi(m.id)) m.id,
          };
          return ListView(
            key: const ValueKey('sehir-sayfasi'),
            padding: EdgeInsets.fromLTRB(
              20,
              4,
              20,
              32 + MediaQuery.viewPaddingOf(context).bottom,
            ),
            children: [
              Text(
                buyukHarf(sehir.aciklamaYazisi),
                style: const TextStyle(
                  color: MolaRenk.altin,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.4,
                  fontSize: 12,
                ),
              ),
              if (sehir.tanitimYazisi case final t?) ...[
                const SizedBox(height: 8),
                Text(t, style: yazi.bodyLarge),
              ],
              const SizedBox(height: 20),
              _KesifKarti(mekanlar: mekanlar, ugranan: ugranan),
              if (cevrimdisi case final c?) ...[
                const SizedBox(height: 12),
                _CevrimdisiKarti(
                  sehir: sehir,
                  yerler: [for (final m in mekanlar) m.konum],
                  cevrimdisi: c,
                ),
              ],
              const SizedBox(height: 24),
              if (rotalar.isNotEmpty) ...[
                Text(
                  dil('MOLA\'nın rotaları', 'MOLA routes'),
                  style: yazi.titleLarge,
                ),
                const SizedBox(height: 10),
                for (final r in rotalar)
                  if ([for (final id in r.duraklar) ?_bul(id)]
                      case final duraklar when duraklar.length >= 2)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _RotaKutusu(
                        rota: r,
                        duraklar: duraklar,
                        ugranan: ugranan,
                        al: () => _al(context, duraklar),
                      ),
                    ),
                const SizedBox(height: 12),
              ],
              if ([for (final id in listelerim.gunluk) ?_bul(id)]
                  case final gunluk) ...[
                Text(
                  dil('Şehir defterim', 'My city notebook'),
                  style: yazi.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  defterOzeti(
                    toplam: mekanlar.length,
                    gezilen: gunluk.length,
                    dinlenen: [
                      for (final m in gunluk)
                        if (listelerim.yerindeDinlendiMi(m.id)) m,
                    ].length,
                  ),
                  key: const ValueKey('defter-ozeti'),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  dil(
                    'Yalnız bu telefonda tutulur.',
                    'Kept only on this phone.',
                  ),
                  style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
                ),
                const SizedBox(height: 8),
                if (gunluk.isNotEmpty)
                  for (final sayfa in semtSayfalari(
                    yerler: mekanlar,
                    ugrama: listelerim.ugramaZamani,
                    ugrandiMi: listelerim.ugradiMi,
                  ))
                    _SemtSayfasiKutusu(
                      sayfa: sayfa,
                      zaman: listelerim.ugramaZamani,
                      dinlendi: listelerim.yerindeDinlendiMi,
                    ),
                const SizedBox(height: 24),
              ],
              _RahatlikKarti(sehir: sehir, mekanlar: mekanlar),
              const SizedBox(height: 12),
              CamKutu(
                key: const ValueKey('sehir-yakinda'),
                child: Row(
                  children: [
                    const Icon(
                      Icons.groups_outlined,
                      color: MolaRenk.metinIkincil,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        dil(
                          'Yakında: diğer gezginlerin paylaştığı rotalar, '
                              'yerlerin puanları ve yorumları.',
                          'Coming soon: routes shared by other travellers, '
                              'and ratings and reviews of places.',
                        ),
                        style: const TextStyle(color: MolaRenk.metinIkincil),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _KesifKarti extends StatelessWidget {
  const _KesifKarti({required this.mekanlar, required this.ugranan});

  final List<Mekan> mekanlar;
  final Set<String> ugranan;

  @override
  Widget build(BuildContext context) {
    final toplam = mekanlar.length;
    final oran = toplam == 0 ? 0.0 : ugranan.length / toplam;
    return CamKutu(
      key: const ValueKey('kesif-karti'),
      dolgu: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            dil('Keşfin', 'Your exploring'),
            style: const TextStyle(color: MolaRenk.metinIkincil, fontSize: 13),
          ),
          const SizedBox(height: 4),
          Text(
            dil(
              '$toplam yerden ${ugranan.length} tanesine uğradın',
              'You visited ${ugranan.length} of ${sayili(toplam, 'place')}',
            ),
            key: const ValueKey('kesif-yazisi'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: oran,
              minHeight: 6,
              color: MolaRenk.altin,
              backgroundColor: MolaRenk.yuzeyAcik,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 6,
            children: [
              for (final t in MekanTuru.values)
                if (mekanlar.where((m) => m.tur == t).length case final n
                    when n > 0)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(turIkonu(t), size: 16, color: turRengi(t)),
                      const SizedBox(width: 4),
                      Text(
                        '${t.etiket} '
                        '${mekanlar.where((m) => m.tur == t && ugranan.contains(m.id)).length}/$n',
                        style: const TextStyle(
                          fontSize: 13,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RotaKutusu extends StatelessWidget {
  const _RotaKutusu({
    required this.rota,
    required this.duraklar,
    required this.ugranan,
    required this.al,
  });

  final HazirRota rota;
  final List<Mekan> duraklar;
  final Set<String> ugranan;
  final VoidCallback al;

  @override
  Widget build(BuildContext context) {
    final metre = rotaMetresi(duraklar);
    final gidilen = duraklar.where((m) => ugranan.contains(m.id)).length;
    return CamKutu(
      key: ValueKey('hazir-rota-${rota.id}'),
      dolgu: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.route, color: MolaRenk.altin, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  rota.adYazisi,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            dil(
              '${duraklar.length} durak · ${mesafeYazisi(metre)} yürüyüş · '
                  '${yaklasikSure(rotaDakikasi(duraklar))}',
              '${sayili(duraklar.length, 'stop')} · ${mesafeYazisi(metre)} walk · '
                  '${yaklasikSure(rotaDakikasi(duraklar))}',
            ),
            style: const TextStyle(color: MolaRenk.altinSoluk, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Text(rota.ozetYazisi),
          const SizedBox(height: 10),
          for (final (i, m) in duraklar.indexed)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                children: [
                  SizedBox(
                    width: 22,
                    child: ugranan.contains(m.id)
                        ? const Icon(
                            Icons.check_circle,
                            size: 16,
                            color: MolaRenk.zumrut,
                          )
                        : Text(
                            '${i + 1}',
                            style: const TextStyle(
                              color: MolaRenk.altin,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                  Expanded(
                    child: Text(
                      m.ad,
                      style: const TextStyle(
                        color: MolaRenk.metinIkincil,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (gidilen > 0) ...[
            const SizedBox(height: 6),
            Text(
              dil(
                '${duraklar.length} duraktan $gidilen tanesine uğradın.',
                'You visited $gidilen of ${sayili(duraklar.length, 'stop')}.',
              ),
              style: const TextStyle(color: MolaRenk.zumrut, fontSize: 13),
            ),
          ],
          const SizedBox(height: 12),
          FilledButton.icon(
            key: ValueKey('hazir-rota-al-${rota.id}'),
            onPressed: al,
            icon: const Icon(Icons.add_road),
            label: Text(dil('Rotama al', 'Use as my route')),
          ),
        ],
      ),
    );
  }
}

/// Şehir defterinde bir semtin sayfası: başlık, kaç yerin gezildiği ve
/// mühürler. Gezilen yerler renkli mühürle, gezilmeyenler boş halkayla
/// görünür; kalabalık semtte boş halkaların bir kısmı sayıyla özetlenir.
class _SemtSayfasiKutusu extends StatelessWidget {
  const _SemtSayfasiKutusu({
    required this.sayfa,
    required this.zaman,
    required this.dinlendi,
  });

  final SemtSayfasi sayfa;
  final DateTime? Function(String id) zaman;
  final bool Function(String id) dinlendi;

  /// Bir sayfada gösterilen en çok mühür sayısı.
  static const enFazla = 12;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final bos = [
      ...sayfa.gezilmeyen.take(math.max(0, enFazla - sayfa.gezilen.length)),
    ];
    final kalan = sayfa.gezilmeyen.length - bos.length;
    return Padding(
      key: ValueKey('semt-${sayfa.baslik}'),
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  sayfa.baslik,
                  style: yazi.titleMedium?.copyWith(
                    color: sayfa.tamam ? MolaRenk.altin : null,
                  ),
                ),
              ),
              if (sayfa.ilce case final ilce? when ilce != sayfa.ad) ...[
                const SizedBox(width: 6),
                Text(
                  ilce,
                  style: const TextStyle(
                    color: MolaRenk.metinIkincil,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 2),
          Text(
            sayfa.sayi,
            style: const TextStyle(color: MolaRenk.metinIkincil, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final m in sayfa.gezilen)
                MolaMuhru(
                  key: ValueKey('muhur-${m.id}'),
                  mekan: m,
                  tarih: zaman(m.id),
                  dinlendi: dinlendi(m.id),
                  cap: 84,
                ),
              for (final m in bos)
                MolaMuhru(
                  key: ValueKey('muhur-bos-${m.id}'),
                  mekan: m,
                  ugrandi: false,
                  cap: 84,
                ),
            ],
          ),
          if (kalan > 0) ...[
            const SizedBox(height: 6),
            Text(
              dil(
                '+$kalan yer daha seni bekliyor',
                '+$kalan more places to find',
              ),
              style: const TextStyle(
                color: MolaRenk.metinIkincil,
                fontSize: 13,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Şehrin haritasını internetsiz kullanmak için telefona indirme.
class _CevrimdisiKarti extends StatefulWidget {
  const _CevrimdisiKarti({
    required this.sehir,
    required this.yerler,
    required this.cevrimdisi,
  });

  final PilotBolge sehir;
  final List<LatLng> yerler;
  final CevrimdisiHarita cevrimdisi;

  @override
  State<_CevrimdisiKarti> createState() => _CevrimdisiKartiState();
}

class _CevrimdisiKartiState extends State<_CevrimdisiKarti> {
  CevrimdisiDurum? _durum;
  double? _ilerleme;
  bool _hata = false;
  StreamSubscription<double>? _abone;

  @override
  void initState() {
    super.initState();
    unawaited(_oku());
  }

  @override
  void dispose() {
    // İndirme sayfa kapansa da arka planda sürer; yalnız dinleme biter.
    unawaited(_abone?.cancel());
    super.dispose();
  }

  Future<void> _oku() async {
    final d = await widget.cevrimdisi.durum(widget.sehir.id);
    if (mounted) setState(() => _durum = d);
  }

  void _indir() {
    setState(() {
      _ilerleme = 0;
      _hata = false;
    });
    _abone = widget.cevrimdisi
        .indir(widget.sehir.id, widget.yerler)
        .listen(
          (o) {
            if (mounted) setState(() => _ilerleme = o);
          },
          onError: (Object _) {
            if (mounted) {
              setState(() {
                _ilerleme = null;
                _hata = true;
              });
            }
          },
          onDone: () async {
            await _oku();
            if (mounted) setState(() => _ilerleme = null);
          },
        );
  }

  Future<void> _sil() async {
    await widget.cevrimdisi.sil(widget.sehir.id);
    await _oku();
  }

  static String _boyut(int bayt) {
    final mb = bayt / (1024 * 1024);
    return mb >= 10 ? '${mb.round()} MB' : '${mb.toStringAsFixed(1)} MB';
  }

  @override
  Widget build(BuildContext context) {
    final d = _durum;
    final o = _ilerleme;
    final String yazi;
    if (o != null) {
      yazi = dil(
        'İndiriliyor… %${(o * 100).round()}',
        'Downloading… ${(o * 100).round()}%',
      );
    } else if (_hata) {
      yazi = dil(
        'İndirme yarım kaldı. İnternet bağlantını kontrol edip yeniden dene.',
        'The download stopped. Check your connection and try again.',
      );
    } else if (d?.indirildi ?? false) {
      yazi = dil(
        'Harita telefonda (${_boyut(d!.bayt)}). İnternet olmadan da açılır.',
        'The map is on this phone (${_boyut(d.bayt)}). It opens without '
            'internet.',
      );
    } else {
      yazi = dil(
        'İnternetin zayıf olduğu yerler için haritayı telefona indir. '
            'Wi-Fi\'deyken indirmen iyi olur.',
        'Download the map for places with weak signal. Wi-Fi is best.',
      );
    }
    return CamKutu(
      key: const ValueKey('cevrimdisi-karti'),
      dolgu: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.download_for_offline_outlined,
                color: MolaRenk.altin,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  dil('Çevrimdışı harita', 'Offline map'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            yazi,
            key: const ValueKey('cevrimdisi-yazisi'),
            style: const TextStyle(color: MolaRenk.metinIkincil),
          ),
          if (o != null) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: o,
                minHeight: 6,
                color: MolaRenk.altin,
                backgroundColor: MolaRenk.yuzeyAcik,
              ),
            ),
          ] else if (d != null) ...[
            const SizedBox(height: 10),
            if (d.indirildi)
              Text(
                dil(
                  'Yol tarifi ve adres arama yine internet ister; yola '
                      'çıkmadan açtığın rota internetsiz de sürer.',
                  'Directions and address search still need internet; a '
                      'route opened before you set off keeps working.',
                ),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            Align(
              alignment: Alignment.centerRight,
              child: d.indirildi
                  ? TextButton(
                      key: const ValueKey('cevrimdisi-sil'),
                      onPressed: _sil,
                      child: Text(dil('Telefondan sil', 'Remove')),
                    )
                  : FilledButton.icon(
                      key: const ValueKey('cevrimdisi-indir'),
                      onPressed: _indir,
                      icon: const Icon(Icons.download),
                      label: Text(dil('İndir', 'Download')),
                    ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Şehir defterinin özet satırı.
String defterOzeti({
  required int toplam,
  required int gezilen,
  required int dinlenen,
}) {
  if (gezilen == 0) {
    return dil(
      'Bu şehirde henüz bir yer gezmedin; gezdiğin yerler burada birikir.',
      'You haven\'t visited a place in this city yet; the places you visit '
          'will gather here.',
    );
  }
  final dinleme = dinlenen == 0
      ? ''
      : dil(
          ' · $dinlenen hikâyeyi yerinde dinledin',
          ' · you heard ${sayili(dinlenen, 'story', 'stories')} on the spot',
        );
  return dil(
    '$toplam yerin $gezilen tanesini gezdin$dinleme',
    'You visited $gezilen of $toplam places$dinleme',
  );
}

/// Şehir adına göre il adı (OpenStreetMap'teki yazılışıyla).
const _ilAdi = {
  'gaziantep': 'Gaziantep',
  'istanbul': 'İstanbul',
  'mersin': 'Mersin',
};

/// Bu şehrin rahatlık bilgisi: şebeke suyu ve MOLA yerlerinin bulunduğu
/// ilçelerin OpenStreetMap'e göre rahatlık puanı.
List<IlceRahatligi> sehrinIlceleri(PilotBolge sehir, List<Mekan> mekanlar) {
  final il = _ilAdi[sehir.id];
  final hepsi = [
    for (final r in ilceRahatliklari)
      if (r.il == il) r,
  ];
  final molaIlceleri = {for (final m in mekanlar) ?yerSemtleri[m.id]?.$2};
  final secili = [
    for (final r in hepsi)
      if (molaIlceleri.contains(r.ilce)) r,
  ];
  return secili.isEmpty ? hepsi : secili;
}

class _RahatlikKarti extends StatelessWidget {
  const _RahatlikKarti({required this.sehir, required this.mekanlar});

  final PilotBolge sehir;
  final List<Mekan> mekanlar;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final puanlar = rahatlikPuanlari(ilceRahatliklari);
    final ilceler = sehrinIlceleri(sehir, mekanlar)
      ..sort(
        (a, b) => (ilcePuani(puanlar, b) ?? -1).compareTo(
          ilcePuani(puanlar, a) ?? -1,
        ),
      );
    final su = suBilgileri[sehir.id];
    return CamKutu(
      key: const ValueKey('sehir-rahatlik'),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(dil('Rahatlık', 'Comfort'), style: yazi.titleMedium),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.water_drop_outlined, color: MolaRenk.altin),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    su?.yazi ??
                        dil(
                          'Şebeke suyu için resmî bir açıklama bulamadık.',
                          'We found no official statement on tap water.',
                        ),
                    key: const ValueKey('sehir-su'),
                  ),
                ),
              ],
            ),
            if (su != null)
              Padding(
                padding: const EdgeInsets.only(left: 32, top: 2),
                child: Text(
                  dil('Kaynak: ${su.kaynak}', 'Source: ${su.kaynak}'),
                  style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
                ),
              ),
            if (ilceler.isNotEmpty) ...[
              const SizedBox(height: 12),
              for (final i in ilceler)
                Theme(
                  data: Theme.of(context)
                      .copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    key: ValueKey('rahatlik-${i.ilce}'),
                    tilePadding: EdgeInsets.zero,
                    title: Text(i.ilce),
                    trailing: Text(
                      switch (ilcePuani(puanlar, i)) {
                        final p? => '$p/100',
                        null => dil('puan yok', 'no score'),
                      },
                      style: const TextStyle(
                        color: MolaRenk.altin,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    children: [
                      for (final o in RahatlikOlcutu.values)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            children: [
                              Expanded(child: Text(o.ad)),
                              Text('${i.sayim[o] ?? 0}'),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              const SizedBox(height: 6),
              Text(
                dil(
                  'Puan, nüfusa göre bank, tuvalet, içme suyu, çeşme, park ve '
                      'engelli otoparkı sayısından çıkar. Sayılar '
                      'OpenStreetMap\'te kayıtlı olanlardır ($rahatlikTarihi); '
                      'kaydı eksik ilçe olduğundan düşük görünebilir. Suç '
                      'verisi kullanılmaz.',
                  'The score comes from the number of benches, toilets, drinking '
                      'water points, fountains, parks and accessible parking '
                      'per head of population. Counts are what is recorded in '
                      'OpenStreetMap ($rahatlikTarihi); a district with missing '
                      'records may look worse than it is. No crime data is used.',
                ),
                style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
