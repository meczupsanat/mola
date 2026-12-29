import 'package:material_ui/material_ui.dart';

import 'dart:async';
import 'dart:math' as math;

import '../dil.dart';
import '../durum/listelerim.dart';
import '../durum/semt_sayfalari.dart';
import '../harita/cevrimdisi_harita.dart';
import '../model/hazir_rota.dart';
import '../model/damga.dart';
import '../model/mekan.dart';
import '../durum/paylasilan_rota_takibi.dart';
import '../model/paylasilan_rota.dart';
import '../model/pilot_bolge.dart';
import '../servis/sunucu.dart';

import 'package:share_plus/share_plus.dart';

import '../model/rahatlik.dart';
import '../veri/rahatlik.dart';
import '../veri/semtler.dart';
import '../veri/su_bilgisi.dart';

import 'package:latlong2/latlong.dart';

import '../servis/mesafe.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'anlik_notlar.dart';
import 'birlikte_yuruyus.dart';
import 'oneri_kutusu.dart';
import 'panel.dart';
import 'sehir_fotograflari.dart';
import 'muhur.dart';
import 'yerel_anlatimlar.dart';
import 'sehir_sarkisi.dart';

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
  // Önce bütün süre 5 dakikaya yuvarlanır: 118 dk "2 sa" olur, "1 sa 60 dk" değil.
  final yuvarlak = (dakika / 5).round() * 5;
  final s = yuvarlak ~/ 60;
  final dk = yuvarlak % 60;
  if (s == 0) return dil('yaklaşık $dk dk', 'about $dk min');
  if (dk == 0) return dil('yaklaşık $s sa', 'about $s h');
  return dil('yaklaşık $s sa $dk dk', 'about $s h $dk min');
}

/// Damga setinin simgesi.
IconData damgaSetiIkonu(String anahtar) => switch (anahtar) {
  'hanlar' => Icons.holiday_village_outlined,
  'hamamlar' => Icons.hot_tub_outlined,
  'kiliseler' => Icons.church_outlined,
  'sinagoglar' => Icons.synagogue_outlined,
  'camiler' => Icons.mosque_outlined,
  'kaleler' => Icons.fort_outlined,
  'cesmeler' => Icons.water_drop_outlined,
  'turbeler' => Icons.local_florist_outlined,
  'konaklar' => Icons.villa_outlined,
  'muzeler' => Icons.museum_outlined,
  'carsilar' => Icons.storefront_outlined,
  'seyir' => Icons.landscape_outlined,
  'doga' => Icons.park_outlined,
  'sahneler' => Icons.theater_comedy_outlined,
  'zanaat' => Icons.handyman_outlined,
  'lezzet' => Icons.local_cafe_outlined,
  _ => Icons.verified_outlined,
};

/// Damga setinin rengi: yer türünün rengi.
Color damgaSetiRengi(String anahtar) => switch (anahtar) {
  'muzeler' => turRengi(MekanTuru.muze),
  'carsilar' => turRengi(MekanTuru.carsiPazar),
  'seyir' => turRengi(MekanTuru.seyirNoktasi),
  'doga' => turRengi(MekanTuru.dogaAlani),
  'sahneler' => turRengi(MekanTuru.sanatSahne),
  'zanaat' => turRengi(MekanTuru.zanaatAtolyesi),
  'lezzet' => turRengi(MekanTuru.molaNoktasi),
  _ => turRengi(MekanTuru.tarihiAlan),
};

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
    this.sunucu,
    this.konum,
    this.yalnizPaylasimlar = false,
    this.kaydirma,
  });

  final PilotBolge sehir;

  /// Şehrin nabzı alttan açılan panelde açılınca panelin kaydırıcısı;
  /// başlık bununla sürüklenir, panel aşağı yukarı kayar.
  final ScrollController? kaydirma;

  /// Menüdeki "Gezginlerin paylaşımları" satırından açılınca yalnız
  /// gezgin rotaları, yerel anlatımlar ve şehrin şarkısı görünür.
  final bool yalnizPaylasimlar;

  /// Kullanıcının şu anki konumu; yerel anlatım yeri yalnız yerindeyken
  /// anlatılabilir.
  final LatLng? konum;

  /// Gezgin rotaları için; boşsa (sunucu yoksa) "yakında" notu görünür.
  final Sunucu? sunucu;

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

  /// Hazır ya da paylaşılan rotayı alır: Rotalarım'a eklenir ve Rotam olur.
  /// Önceki Rotam silinmez, Rotalarım'da "Önceki rotam" olarak kalır.
  void _al(BuildContext context, String ad, List<Mekan> duraklar) {
    listelerim.rotayiAl(ad, [for (final m in duraklar) m.id]);
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(
        content: Text(
          dil(
            '"$ad" Rotalarım\'a eklendi ve Rotam oldu.',
            '"$ad" is added to My routes and is now My route.',
          ),
        ),
      ),
    );
    Navigator.of(context).pop(true);
    rotayiAl();
  }

  /// Paylaşılan rota kartındaki "Birlikte yürü" düğmesi, yürüyüş bölümünün
  /// açma panelini bununla açar.
  static final Expando<YuruyusAcici> _acicilar = Expando();
  YuruyusAcici get _acici => _acicilar[this] ??= YuruyusAcici();

  Widget _sekme(BuildContext context, Widget icerik) => ListView(
    padding: EdgeInsets.fromLTRB(
      16,
      12,
      16,
      32 + MediaQuery.viewPaddingOf(context).bottom,
    ),
    children: [icerik],
  );

  /// Nabzın çerçevesi: panelde açıldıysa sürüklenebilir başlık;
  /// değilse sayfa.
  Widget _nabizCercevesi(
    BuildContext context, {
    required Widget baslik,
    required PreferredSizeWidget sekmeler,
    required Widget govde,
  }) {
    final k = kaydirma;
    if (k == null) {
      return DesenliSayfa(
        appBar: AppBar(
          backgroundColor: MolaRenk.zemin,
          title: baslik,
          bottom: sekmeler,
        ),
        body: govde,
      );
    }
    return Material(
      key: const ValueKey('nabiz-paneli'),
      color: Colors.transparent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Başlık panelin kaydırıcısına bağlı: sürükleyince panel kayar.
          SingleChildScrollView(
            controller: k,
            physics: const ClampingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Tutamaç panelin kendisinde (altın çizgi); burada ikinci
                // bir çizgi yok (Müslüm: "2 tane çizgi var").
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 8, 0),
                  child: Row(
                    children: [
                      Expanded(
                        // Tek satır: büyük yazıda başlık sekmeleri itmesin.
                        child: DefaultTextStyle.merge(
                          style: Theme.of(context).textTheme.titleLarge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          child: baslik,
                        ),
                      ),
                      IconButton(
                        key: const ValueKey('nabiz-kapat'),
                        tooltip: dil('Kapat', 'Close'),
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                    ],
                  ),
                ),
                sekmeler,
              ],
            ),
          ),
          Expanded(child: govde),
        ],
      ),
    );
  }

  /// Nabız sekmesi: kendi renginde kabarık düğme, altında adı.
  Widget _nabizSekmesi(Key k, IconData ikon, Color renk, String yazi) => Tab(
    key: k,
    height: 66,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        KabarikIkon(ikon: ikon, renk: renk, boyut: 32),
        const SizedBox(height: 4),
        // Yedi sekme tek satırda; çok büyük yazıda sekme yüksekliğine
        // sığsın diye büyüme 1,3 katta durur.
        Builder(
          builder: (c) => Text(
            yazi,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.fade,
            textScaler: MediaQuery.textScalerOf(c).clamp(maxScaleFactor: 1.3),
          ),
        ),
      ],
    ),
  );

  /// Şehrin nabzı: gezginlerin şehirdeki her şeyi sekmelerde.
  Widget _nabiz(BuildContext context, Sunucu sv) {
    return DefaultTabController(
      length: 7,
      child: Builder(
        builder: (tctx) => _nabizCercevesi(
          context,
          baslik: Text(
            dil('Şehrin nabzı · ${sehir.ad}', 'City pulse · ${sehir.ad}'),
          ),
          // Yedi sekme kaydırmadan tek bakışta görünür (Müslüm).
          sekmeler: TabBar(
            key: const ValueKey('nabiz-sekmeleri'),
            isScrollable: false,
            labelPadding: EdgeInsets.zero,
            labelStyle: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: const TextStyle(fontSize: 11),
            labelColor: MolaRenk.altin,
            indicatorColor: MolaRenk.altin,
            unselectedLabelColor: MolaRenk.metinIkincil,
            // İkonlar renkli, her biri kendi renginde ve kabarık düğme
            // üstünde (Müslüm: "ikonlar renkli ve buton şeklinde").
            tabs: [
              _nabizSekmesi(
                const ValueKey('nabiz-simdi'),
                Icons.bolt,
                MolaRenk.altinParlak,
                dil('Şimdi', 'Now'),
              ),
              _nabizSekmesi(
                const ValueKey('nabiz-rotalar'),
                Icons.route,
                MolaRenk.altin,
                dil('Rota', 'Routes'),
              ),
              _nabizSekmesi(
                const ValueKey('nabiz-yuruyusler'),
                Icons.groups_outlined,
                MolaRenk.zumrut,
                dil('Yürüyüş', 'Walks'),
              ),
              _nabizSekmesi(
                const ValueKey('nabiz-anlatimlar'),
                Icons.record_voice_over_outlined,
                MolaRenk.erguvan,
                dil('Anlatım', 'Stories'),
              ),
              _nabizSekmesi(
                const ValueKey('nabiz-fotograflar'),
                Icons.photo_library_outlined,
                MolaRenk.gok,
                dil('Fotoğraf', 'Photos'),
              ),
              _nabizSekmesi(
                const ValueKey('nabiz-sarki'),
                Icons.music_note_outlined,
                MolaRenk.nar,
                dil('Şarkı', 'Song'),
              ),
              _nabizSekmesi(
                const ValueKey('nabiz-oneri'),
                Icons.lightbulb_outline,
                MolaRenk.altinIsik,
                dil('Öneri', 'Ideas'),
              ),
            ],
          ),
          govde: TabBarView(
            children: [
              _sekme(
                context,
                AnlikNotlar(
                  sehir: sehir,
                  sunucu: sv,
                  mekanlar: mekanlar,
                  konum: konum,
                ),
              ),
              _sekme(
                context,
                _GezginRotalari(
                  sehir: sehir,
                  sunucu: sv,
                  listelerim: listelerim,
                  yerBul: _bul,
                  al: (rota, duraklar) {
                    paylasilanRotaTakibi.al(rota);
                    _al(context, rota.ad, duraklar);
                  },
                  birlikteYuru: (rota, duraklar) async {
                    // Yürüyüş açma paneli Yürüyüşler sekmesinde; sekme
                    // kurulunca açılır.
                    DefaultTabController.of(tctx).animateTo(2);
                    for (var i = 0; i < 60 && !_acici.hazir; i++) {
                      await WidgetsBinding.instance.endOfFrame;
                    }
                    await _acici.ac(
                      mekan: duraklar.firstWhere(
                        (m) => !m.kapali,
                        orElse: () => duraklar.first,
                      ),
                      rota: rota.id,
                      rotaAdi: rota.ad,
                    );
                  },
                ),
              ),
              _sekme(
                context,
                BirlikteYuruyusler(
                  sehir: sehir,
                  sunucu: sv,
                  mekanlar: mekanlar,
                  acici: _acici,
                ),
              ),
              _sekme(
                context,
                YerelAnlatimlar(sehir: sehir, sunucu: sv, konum: konum),
              ),
              _sekme(
                context,
                SehirFotograflari(
                  sunucu: sv,
                  mekanlar: mekanlar,
                  listelerim: listelerim,
                  konum: konum,
                ),
              ),
              _sekme(context, SehirSarkisiBolumu(sehir: sehir, sunucu: sv)),
              _sekme(
                context,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      dil(
                        'MOLA için aklına gelen bir fikri öner; diğer '
                            'gezginler oylasın.',
                        'Suggest an idea for MOLA and let other travellers '
                            'vote on it.',
                      ),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      key: const ValueKey('paylasim-oneri-kutusu'),
                      onPressed: () => oneriKutusuAc(context, sv),
                      icon: const Icon(Icons.lightbulb_outline),
                      label: Text(
                        dil(
                          'Öneri kutusu: MOLA için öner, oyla',
                          'Suggestion box: suggest and vote',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    if (yalnizPaylasimlar) {
      if (sunucu case final sv?) return _nabiz(context, sv);
    }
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
              ...[
                Text(
                  buyukHarf(sehir.aciklamaYazisi),
                  style: TextStyle(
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
                const SizedBox(height: 14),
                // Sıcak bir karşılama: ilk gelişte ve dönüşte ayrı cümle.
                Text(
                  ugranan.isEmpty
                      ? dil(
                          'Hoş geldin. Bu şehirde seni ${mekanlar.length} yer bekliyor.',
                          'Welcome. ${mekanlar.length} places are waiting for you in this city.',
                        )
                      : dil(
                          'Tekrar hoş geldin. Bu şehirde ${ugranan.length} yere uğradın.',
                          'Welcome back. You have visited ${ugranan.length} places in this city.',
                        ),
                  key: const ValueKey('sehir-karsilama'),
                  style: yazi.bodyMedium?.copyWith(
                    color: MolaRenk.altinIsik,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 14),
                _KesifKarti(mekanlar: mekanlar, ugranan: ugranan),
                const SizedBox(height: 10),
                DamgaDefteri(
                  sehirAdi: sehir.ad,
                  setler: damgaSetleri(mekanlar, ugranan),
                ),
                if ([
                      for (final r in rotalar)
                        if ([for (final id in r.duraklar) ?_bul(id)]
                            case final duraklar when duraklar.length >= 2)
                          _RotaKutusu(
                            rota: r,
                            duraklar: duraklar,
                            ugranan: ugranan,
                            al: () => _al(context, r.ad, duraklar),
                          ),
                    ]
                    case final kartlar when kartlar.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          dil('MOLA\'nın rotaları', 'MOLA routes'),
                          style: yazi.titleLarge,
                        ),
                      ),
                      if (kartlar.length > 1)
                        Text(
                          dil('kaydır →', 'swipe →'),
                          style: TextStyle(
                            color: MolaRenk.metinIkincil,
                            fontSize: 13,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _HazirRotalar(kartlar: kartlar),
                ],
                const SizedBox(height: 12),
                _RahatlikSatiri(sehir: sehir, mekanlar: mekanlar),
                const SizedBox(height: 18),
              ],
              if (cevrimdisi case final c?) ...[
                const SizedBox(height: 18),
                _CevrimdisiKarti(
                  sehir: sehir,
                  yerler: [for (final m in mekanlar) m.konum],
                  cevrimdisi: c,
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// Şehir damga defteri: konulara göre setler, uğranan yerler damga.
class DamgaDefteri extends StatefulWidget {
  const DamgaDefteri({super.key, required this.sehirAdi, required this.setler});

  final String sehirAdi;
  final List<DamgaSeti> setler;

  @override
  State<DamgaDefteri> createState() => _DamgaDefteriState();
}

class _DamgaDefteriState extends State<DamgaDefteri> {
  String? _secili;

  Future<void> _paylas() async {
    final satirlar = [
      for (final s in widget.setler)
        if (s.damgalar.isNotEmpty)
          '${s.ad}: ${s.damgalar.length}/${s.hedef}${s.tamam ? ' ✓' : ''}',
    ];
    final metin = dil(
      '${widget.sehirAdi} damga defterim (MOLA)\n${satirlar.join('\n')}',
      'My ${widget.sehirAdi} stamp book (MOLA)\n${satirlar.join('\n')}',
    );
    await SharePlus.instance.share(ShareParams(text: metin, subject: 'MOLA'));
  }

  @override
  Widget build(BuildContext context) {
    final setler = widget.setler;
    if (setler.isEmpty) return const SizedBox.shrink();
    final tamam = setler.where((s) => s.tamam).length;
    final damgaVar = setler.any((s) => s.damgalar.isNotEmpty);
    DamgaSeti? secili;
    for (final s in setler) {
      if (s.anahtar == _secili) secili = s;
    }
    return CamKutu(
      key: const ValueKey('damga-defteri'),
      dolgu: const EdgeInsets.fromLTRB(14, 8, 6, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  dil('Damga defterin', 'Your stamp book'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Text(
                dil(
                  '$tamam / ${setler.length} set',
                  '$tamam / ${setler.length} sets',
                ),
                style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 13),
              ),
              if (damgaVar)
                IconButton(
                  key: const ValueKey('damga-paylas'),
                  tooltip: dil('Paylaş', 'Share'),
                  onPressed: _paylas,
                  icon: const Icon(Icons.share_outlined, size: 20),
                )
              else
                const SizedBox(width: 8),
            ],
          ),
          const SizedBox(height: 4),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(right: 8),
            child: Row(
              children: [
                for (final s in setler)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: _DamgaHalkasi(
                      set: s,
                      secili: s.anahtar == _secili,
                      onTap: () => setState(
                        () => _secili = _secili == s.anahtar ? null : s.anahtar,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            alignment: Alignment.topCenter,
            child: secili == null
                ? Padding(
                    padding: const EdgeInsets.only(top: 8, right: 8),
                    child: Text(
                      tamam > 0
                          ? dil(
                              'Bir simgeye dokun, set açılsın. Uğradığın her yer bir damga.',
                              'Tap an icon to open its set. Every place you visit is a stamp.',
                            )
                          : dil(
                              'Bir simgeye dokun, set açılsın. Tamamladığın her set 200 puan.',
                              'Tap an icon to open its set. Each set you finish is 200 points.',
                            ),
                      style: TextStyle(
                        color: MolaRenk.metinIkincil,
                        fontSize: 13,
                      ),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.only(top: 6, right: 8),
                    child: _DamgaSatiri(set: secili),
                  ),
          ),
        ],
      ),
    );
  }
}

/// Damga setinin simgesi: kendi renginde kabarık düğme, etrafında
/// dolan halka. Tamamlanan set altın zeminli.
class _DamgaHalkasi extends StatelessWidget {
  const _DamgaHalkasi({
    required this.set,
    required this.secili,
    required this.onTap,
  });

  final DamgaSeti set;
  final bool secili;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final n = set.damgalar.length;
    final renk = damgaSetiRengi(set.anahtar);
    return Semantics(
      button: true,
      selected: secili,
      label: dil(
        '${set.ad}: ${set.hedef} damgadan $n',
        '${set.ad}: $n of ${set.hedef} stamps',
      ),
      excludeSemantics: true,
      child: InkResponse(
        key: ValueKey('damga-${set.anahtar}'),
        onTap: onTap,
        radius: 30,
        child: SizedBox(
          width: 52,
          height: 52,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 52,
                height: 52,
                child: CircularProgressIndicator(
                  value: set.hedef == 0 ? 0 : n / set.hedef,
                  strokeWidth: 3,
                  color: set.tamam ? MolaRenk.altinParlak : MolaRenk.altin,
                  backgroundColor: MolaRenk.yuzeyAcik,
                ),
              ),
              KabarikIkon(
                ikon: damgaSetiIkonu(set.anahtar),
                renk: renk,
                boyut: 40,
                yuvarlak: true,
                altin: set.tamam,
                secili: secili,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DamgaSatiri extends StatelessWidget {
  const _DamgaSatiri({required this.set});

  final DamgaSeti set;

  @override
  Widget build(BuildContext context) {
    final n = set.damgalar.length;
    return Semantics(
      label: dil(
        '${set.ad}: ${set.hedef} damgadan $n',
        '${set.ad}: $n of ${set.hedef} stamps',
      ),
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(set.ad)),
                Text(
                  set.tamam ? dil('Tamamlandı', 'Complete') : '$n/${set.hedef}',
                  style: TextStyle(
                    color: set.tamam ? MolaRenk.altin : MolaRenk.metinIkincil,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (var i = 0; i < set.hedef; i++)
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i < n
                          ? MolaRenk.altin.withValues(alpha: 0.2)
                          : null,
                      border: Border.all(
                        color: i < n ? MolaRenk.altin : MolaRenk.yuzeyAcik,
                        width: 1.5,
                      ),
                    ),
                    child: i < n
                        ? Icon(Icons.check, size: 14, color: MolaRenk.altin)
                        : null,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _KesifKarti extends StatelessWidget {
  const _KesifKarti({required this.mekanlar, required this.ugranan});

  final List<Mekan> mekanlar;
  final Set<String> ugranan;

  static String _kisa(MekanTuru t) => switch (t) {
    MekanTuru.tarihiAlan => dil('tarihî', 'historic'),
    MekanTuru.muze => dil('müze', 'museum'),
    MekanTuru.molaNoktasi => dil('lezzet', 'food'),
    MekanTuru.dogaAlani => dil('doğa', 'nature'),
    MekanTuru.seyirNoktasi => dil('seyir', 'views'),
    MekanTuru.sanatSahne => dil('sahne', 'stage'),
    MekanTuru.carsiPazar => dil('çarşı', 'bazaar'),
    MekanTuru.zanaatAtolyesi => dil('zanaat', 'craft'),
  };

  @override
  Widget build(BuildContext context) {
    final toplam = mekanlar.length;
    final oran = toplam == 0 ? 0.0 : ugranan.length / toplam;
    // En kalabalık dört tür, şehirde kaçına uğrandığıyla.
    final turler = [
      for (final t in MekanTuru.values)
        (t, mekanlar.where((m) => m.tur == t).length),
    ]..removeWhere((e) => e.$2 == 0);
    turler.sort((a, b) => b.$2.compareTo(a.$2));
    return CamKutu(
      key: const ValueKey('kesif-karti'),
      dolgu: const EdgeInsets.fromLTRB(12, 12, 12, 10),
      child: Column(
        children: [
          Semantics(
            label: dil(
              'Keşfin: $toplam yerden ${ugranan.length} tanesine uğradın',
              'Your exploring: you visited ${ugranan.length} of ${sayili(toplam, 'place')}',
            ),
            excludeSemantics: true,
            child: Row(
              children: [
                Expanded(
                  child: _KesifSayisi(
                    ikon: Icons.explore_outlined,
                    renk: MolaRenk.gok,
                    sayi: '${ugranan.length}/$toplam',
                    ad: dil('yer', 'places'),
                    anahtar: const ValueKey('kesif-yazisi'),
                  ),
                ),
                for (final (t, n) in turler.take(4))
                  Expanded(
                    child: _KesifSayisi(
                      ikon: turIkonu(t),
                      renk: turRengi(t),
                      sayi:
                          '${mekanlar.where((m) => m.tur == t && ugranan.contains(m.id)).length}',
                      ad: _kisa(t),
                      ipucu: '${t.etiket}: $n',
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: oran,
              minHeight: 4,
              color: MolaRenk.altin,
              backgroundColor: MolaRenk.yuzeyAcik,
            ),
          ),
        ],
      ),
    );
  }
}

class _KesifSayisi extends StatelessWidget {
  const _KesifSayisi({
    required this.ikon,
    required this.renk,
    required this.sayi,
    required this.ad,
    this.anahtar,
    this.ipucu,
  });

  final IconData ikon;
  final Color renk;
  final String sayi;
  final String ad;
  final Key? anahtar;
  final String? ipucu;

  @override
  Widget build(BuildContext context) {
    final icerik = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        KabarikIkon(ikon: ikon, renk: renk, boyut: 32),
        const SizedBox(height: 4),
        Text(
          sayi,
          key: anahtar,
          maxLines: 1,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        Text(
          ad,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 11.5),
        ),
      ],
    );
    return ipucu == null ? icerik : Tooltip(message: ipucu!, child: icerik);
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
      dolgu: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              KabarikIkon(ikon: Icons.route, renk: MolaRenk.altin, boyut: 30),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  rota.adYazisi,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            // Yürüyüş mesafesi ve gezmelerle birlikte toplam süre ayrı yazılır;
            // yoksa "802 m yürüyüş · 4 sa" uzun bir yürüyüş gibi okunuyor.
            dil(
              '${duraklar.length} durak · ${mesafeYazisi(metre)} yürüyüş, '
                  'gezmelerle birlikte ${yaklasikSure(rotaDakikasi(duraklar))}',
              '${sayili(duraklar.length, 'stop')} · ${mesafeYazisi(metre)} walk, '
                  '${yaklasikSure(rotaDakikasi(duraklar))} with visits',
            ),
            style: TextStyle(color: MolaRenk.altinSoluk, fontSize: 13),
          ),
          const SizedBox(height: 6),
          Text(
            rota.ozetYazisi,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13.5),
          ),
          const SizedBox(height: 6),
          Text(
            [
              for (final m in duraklar)
                '${ugranan.contains(m.id) ? '✓ ' : ''}${m.ad}',
            ].join(' · '),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12.5),
          ),
          if ([
                for (final m in duraklar)
                  if (m.kapali) m.ad,
              ]
              case final kapalilar when kapalilar.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              key: ValueKey('hazir-rota-kapali-${rota.id}'),
              dil(
                'Şu an kapalı durak: ${kapalilar.join(', ')}',
                'Closed for now: ${kapalilar.join(', ')}',
              ),
              style: TextStyle(color: MolaRenk.uyari, fontSize: 13),
            ),
          ],
          if (gidilen > 0) ...[
            const SizedBox(height: 4),
            Text(
              dil(
                '${duraklar.length} duraktan $gidilen tanesine uğradın.',
                'You visited $gidilen of ${sayili(duraklar.length, 'stop')}.',
              ),
              style: TextStyle(color: MolaRenk.zumrut, fontSize: 13),
            ),
          ],
          const SizedBox(height: 10),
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

/// MOLA'nın rotaları: sağa sola kayan kartlar; bir sonraki kartın kenarı
/// görünür kalır, böylece kaydırılabildiği anlaşılır.
class _HazirRotalar extends StatelessWidget {
  const _HazirRotalar({required this.kartlar});

  final List<Widget> kartlar;

  @override
  Widget build(BuildContext context) {
    final genislik = MediaQuery.sizeOf(context).width;
    final kart = (genislik * 0.78).clamp(240.0, 380.0);
    return SingleChildScrollView(
      key: const ValueKey('hazir-rotalar'),
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final k in kartlar)
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: SizedBox(width: kart, child: k),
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
                  style: TextStyle(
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
            style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 13),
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
              style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 13),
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

  Future<void> _vazgec() async {
    await widget.cevrimdisi.iptal(widget.sehir.id);
    if (mounted) setState(() => _ilerleme = null);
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
        'İndirme yarım kaldı; bağlantını kontrol edip yeniden dene.',
        'The download stopped; check your connection and try again.',
      );
    } else if (d?.indirildi ?? false) {
      yazi = dil(
        'Çevrimdışı harita telefonda · ${_boyut(d!.bayt)}',
        'Offline map on this phone · ${_boyut(d.bayt)}',
      );
    } else {
      yazi = dil(
        'Çevrimdışı harita: internetsiz yerler için telefona indir',
        'Offline map: download it for places without signal',
      );
    }
    return Container(
      key: const ValueKey('cevrimdisi-karti'),
      padding: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: MolaRenk.yuzeyAcik)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              KabarikIkon(
                ikon: Icons.download_for_offline_outlined,
                renk: MolaRenk.gok,
                boyut: 28,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  yazi,
                  key: const ValueKey('cevrimdisi-yazisi'),
                  style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 13),
                ),
              ),
              if (o != null)
                TextButton(
                  key: const ValueKey('cevrimdisi-iptal'),
                  onPressed: _vazgec,
                  child: Text(dil('Vazgeç', 'Cancel')),
                )
              else if (d != null)
                d.indirildi
                    ? TextButton(
                        key: const ValueKey('cevrimdisi-sil'),
                        onPressed: _sil,
                        child: Text(dil('Sil', 'Remove')),
                      )
                    : TextButton.icon(
                        key: const ValueKey('cevrimdisi-indir'),
                        onPressed: _indir,
                        icon: const Icon(Icons.download, size: 18),
                        label: Text(dil('İndir', 'Download')),
                      ),
            ],
          ),
          if (o != null) ...[
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: o,
                minHeight: 4,
                color: MolaRenk.altin,
                backgroundColor: MolaRenk.yuzeyAcik,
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

/// Şehrin rahatlık puanı: ilçe puanlarının ortalaması, tek satır;
/// dokununca ayrıntılar açılır.
class _RahatlikSatiri extends StatelessWidget {
  const _RahatlikSatiri({required this.sehir, required this.mekanlar});

  final PilotBolge sehir;
  final List<Mekan> mekanlar;

  @override
  Widget build(BuildContext context) {
    final puanlar = rahatlikPuanlari(ilceRahatliklari);
    final degerler = [
      for (final i in sehrinIlceleri(sehir, mekanlar)) ?ilcePuani(puanlar, i),
    ];
    final ort = degerler.isEmpty
        ? null
        : (degerler.reduce((a, b) => a + b) / degerler.length).round();
    return CamKutu(
      dolgu: EdgeInsets.zero,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          key: const ValueKey('sehir-rahatlik-satiri'),
          borderRadius: BorderRadius.circular(18),
          onTap: () => molaPaneliAc<void>(
            context,
            builder: (_) => SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: _RahatlikKarti(sehir: sehir, mekanlar: mekanlar),
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                KabarikIkon(
                  ikon: Icons.spa_outlined,
                  renk: turRengi(MekanTuru.dogaAlani),
                  boyut: 30,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    dil('Rahatlık', 'Comfort'),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Text(
                  ort == null ? dil('puan yok', 'no score') : '$ort/100',
                  style: TextStyle(
                    color: MolaRenk.altin,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Icon(Icons.chevron_right, color: MolaRenk.metinIkincil),
              ],
            ),
          ),
        ),
      ),
    );
  }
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
                Icon(Icons.water_drop_outlined, color: MolaRenk.altin),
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
                      style: TextStyle(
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
                  'Puan, TÜİK nüfusuna göre bank, tuvalet, içme suyu, çeşme, park ve '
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

/// Gezginlerin paylaştığı rotalar: oy, rotayı al, bağlantı, şikâyet; en
/// üstte "Rotamı paylaş".
class _GezginRotalari extends StatefulWidget {
  const _GezginRotalari({
    required this.sehir,
    required this.sunucu,
    required this.listelerim,
    required this.yerBul,
    required this.al,
    this.birlikteYuru,
  });

  final PilotBolge sehir;
  final Sunucu sunucu;
  final Listelerim listelerim;
  final Mekan? Function(String id) yerBul;
  final void Function(PaylasilanRota rota, List<Mekan> duraklar) al;
  final void Function(PaylasilanRota rota, List<Mekan> duraklar)? birlikteYuru;

  @override
  State<_GezginRotalari> createState() => _GezginRotalariState();
}

class _GezginRotalariState extends State<_GezginRotalari> {
  List<PaylasilanRota>? _rotalar;
  bool _hata = false;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  Future<void> _yukle() async {
    try {
      final l = await widget.sunucu.sehirRotalari(widget.sehir.id);
      if (mounted) {
        setState(() {
          _rotalar = l;
          _hata = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _hata = true);
    }
  }

  void _soyle(String metin) {
    ScaffoldMessenger.maybeOf(context)
        ?.showSnackBar(SnackBar(content: Text(metin)));
  }

  Future<void> _paylas() async {
    final duraklar = [
      for (final id in widget.listelerim.rotam) ?widget.yerBul(id),
    ];
    if (duraklar.length < 2) {
      _soyle(
        dil(
          'Paylaşmak için Rotam\'a bu şehirden en az iki yer ekle.',
          'Add at least two places in this city to My route to share it.',
        ),
      );
      return;
    }
    final ad = await showDialog<String>(
      context: context,
      builder: (ctx) {
        final c = TextEditingController();
        return AlertDialog(
          title: Text(dil('Rotana bir ad ver', 'Name your route')),
          content: TextField(
            key: const ValueKey('rota-adi'),
            controller: c,
            maxLength: 60,
            autofocus: true,
            decoration: InputDecoration(
              hintText: dil('Örnek: Hanlar arası', 'e.g. Between the inns'),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(dil('Vazgeç', 'Cancel')),
            ),
            FilledButton(
              key: const ValueKey('rota-paylas-gonder'),
              onPressed: () => Navigator.of(ctx).pop(c.text.trim()),
              child: Text(dil('Paylaş', 'Share')),
            ),
          ],
        );
      },
    );
    if (ad == null || ad.length < 3) return;
    try {
      await widget.sunucu.rotaPaylas(
        widget.sehir.id,
        ad,
        [for (final m in duraklar) m.id],
        [for (final m in duraklar) m.ad],
      );
      _soyle(
        dil(
          'Rotan paylaşıldı. Başkası yürüdükçe puan kazanacaksın.',
          'Your route is shared. You earn points as others walk it.',
        ),
      );
      await _yukle();
    } catch (e) {
      _soyle(
        e is SunucuHatasi && e.mesaj.contains('uygunsuz')
            ? dil(
                'Rota adında uygunsuz bir söz var.',
                'The route name has an inappropriate word.',
              )
            : dil('Rota paylaşılamadı.', 'The route could not be shared.'),
      );
    }
  }

  Future<void> _oyla(PaylasilanRota r) async {
    if (r.benim) return;
    setState(() {
      _rotalar = [
        for (final x in _rotalar ?? const <PaylasilanRota>[])
          x.id == r.id ? x.oyuDegistir() : x,
      ];
    });
    try {
      await widget.sunucu.rotaOyla(r.id, !r.oyum);
    } catch (_) {
      await _yukle();
    }
  }

  Future<void> _baglanti(PaylasilanRota r, List<Mekan> duraklar) async {
    final metin = dil(
      'MOLA rotası: ${r.ad} (${widget.sehir.ad})\n'
          '${[for (final m in duraklar) m.ad].join(' → ')}\n'
          '${rotaBaglantisi(r.id)}',
      'MOLA route: ${r.ad} (${widget.sehir.ad})\n'
          '${[for (final m in duraklar) m.ad].join(' → ')}\n'
          '${rotaBaglantisi(r.id)}',
    );
    await SharePlus.instance.share(ShareParams(text: metin, subject: 'MOLA'));
  }

  Future<void> _sikayet(PaylasilanRota r) async {
    try {
      await widget.sunucu.rotaSikayet(r.id);
      _soyle(
        dil(
          'Teşekkürler, MOLA ekibi bakacak.',
          'Thanks, the MOLA team will take a look.',
        ),
      );
    } catch (_) {
      _soyle(dil('Şikâyet gönderilemedi.', 'Could not send the report.'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final rotalar = _rotalar;
    return Column(
      key: const ValueKey('gezgin-rotalari'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                dil('Gezginlerin rotaları', 'Travellers\' routes'),
                style: yazi.titleLarge,
              ),
            ),
            TextButton.icon(
              key: const ValueKey('rotami-paylas'),
              onPressed: _paylas,
              icon: const Icon(Icons.ios_share),
              label: Text(dil('Rotamı paylaş', 'Share my route')),
            ),
          ],
        ),
        Text(
          dil(
            'En çok oy alan rotalar öne çıkar. Rotanı başkası yürüdükçe '
                'sen puan kazanırsın.',
            'The most voted routes rise to the top. You earn points as '
                'others walk your route.',
          ),
          style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
        ),
        const SizedBox(height: 10),
        if (_hata)
          Text(
            dil(
              'Rotalara şu an ulaşılamıyor.',
              'Routes cannot be reached right now.',
            ),
          )
        else if (rotalar == null)
          const Center(child: CircularProgressIndicator())
        else if (rotalar.isEmpty)
          Text(
            dil(
              'Bu şehirde henüz paylaşılan rota yok. İlk sen paylaş.',
              'No shared routes in this city yet. Be the first.',
            ),
          )
        else
          for (final r in rotalar)
            if ([for (final id in r.duraklar) ?widget.yerBul(id)]
                case final duraklar when duraklar.length >= 2)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: CamKutu(
                  key: ValueKey('gezgin-rota-${r.id}'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.ad, style: yazi.titleMedium),
                      const SizedBox(height: 2),
                      Text(
                        dil(
                          '${duraklar.length} durak · '
                              '${yaklasikSure(rotaDakikasi(duraklar))} · '
                              '${r.yuruyen} kişi yürüdü',
                          '${duraklar.length} stops · '
                              '${yaklasikSure(rotaDakikasi(duraklar))} · '
                              'walked by ${r.yuruyen}',
                        ),
                        style: TextStyle(color: MolaRenk.metinIkincil),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        [for (final m in duraklar) m.ad].join(' → '),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          FilledButton(
                            key: ValueKey('gezgin-rota-al-${r.id}'),
                            onPressed: () => widget.al(r, duraklar),
                            child: Text(dil('Rotayı al', 'Take route')),
                          ),
                          if (widget.birlikteYuru case final yuru?)
                            OutlinedButton.icon(
                              key: ValueKey('gezgin-rota-yuru-${r.id}'),
                              onPressed: () => yuru(r, duraklar),
                              icon: const Icon(Icons.groups_outlined),
                              label: Text(
                                dil('Birlikte yürü', 'Walk together'),
                              ),
                            ),
                          Tooltip(
                            message: dil('Teşekkür et', 'Say thanks'),
                            child: OutlinedButton.icon(
                              key: ValueKey('gezgin-rota-oy-${r.id}'),
                              onPressed: r.benim ? null : () => _oyla(r),
                              icon: Icon(
                                r.oyum
                                    ? Icons.volunteer_activism
                                    : Icons.volunteer_activism_outlined,
                              ),
                              label: Text(
                                r.oy > 0
                                    ? dil(
                                        'Teşekkürler · ${r.oy}',
                                        'Thanks · ${r.oy}',
                                      )
                                    : dil('Teşekkürler', 'Thanks'),
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: dil('Paylaş', 'Share'),
                            onPressed: () => _baglanti(r, duraklar),
                            icon: const Icon(Icons.share_outlined),
                          ),
                          if (!r.benim)
                            IconButton(
                              tooltip: dil('Şikâyet et', 'Report'),
                              onPressed: () => _sikayet(r),
                              icon: const Icon(Icons.flag_outlined),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
      ],
    );
  }
}

/// Şehir defterim: kişisel; bulunduğun şehir önce açılır, üstten başka
/// şehre geçilir. Yalnız bu telefonda tutulur.
class SehirDefteriEkrani extends StatefulWidget {
  const SehirDefteriEkrani({
    super.key,
    required this.sehirler,
    required this.ilkSehir,
    required this.yerler,
    required this.listelerim,
  });

  final List<PilotBolge> sehirler;
  final PilotBolge ilkSehir;

  /// Bir şehrin MOLA yerleri.
  final List<Mekan> Function(PilotBolge sehir) yerler;
  final Listelerim listelerim;

  @override
  State<SehirDefteriEkrani> createState() => _SehirDefteriEkraniState();
}

class _SehirDefteriEkraniState extends State<SehirDefteriEkrani> {
  late PilotBolge _sehir = widget.ilkSehir;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final l = widget.listelerim;
    return DesenliSayfa(
      appBar: AppBar(
        backgroundColor: MolaRenk.zemin,
        title: Text(dil('Şehir defterim', 'My city notebook')),
      ),
      body: ListenableBuilder(
        listenable: l,
        builder: (context, _) {
          final mekanlar = widget.yerler(_sehir);
          final ids = {for (final m in mekanlar) m.id};
          final gunluk = [
            for (final id in l.gunluk)
              if (ids.contains(id)) id,
          ];
          return ListView(
            key: const ValueKey('sehir-defteri'),
            padding: EdgeInsets.fromLTRB(
              20,
              4,
              20,
              32 + MediaQuery.viewPaddingOf(context).bottom,
            ),
            children: [
              if (widget.sehirler.length > 1)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final s in widget.sehirler)
                      ChoiceChip(
                        key: ValueKey('defter-sehir-${s.id}'),
                        label: Text(s.ad),
                        selected: s.id == _sehir.id,
                        onSelected: (_) => setState(() => _sehir = s),
                      ),
                  ],
                ),
              const SizedBox(height: 14),
              Text(
                defterOzeti(
                  toplam: mekanlar.length,
                  gezilen: gunluk.length,
                  dinlenen: [
                    for (final id in gunluk)
                      if (l.yerindeDinlendiMi(id)) id,
                  ].length,
                ),
                key: const ValueKey('defter-ozeti'),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 2),
              Text(
                dil('Yalnız bu telefonda tutulur.', 'Kept only on this phone.'),
                style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
              ),
              const SizedBox(height: 12),
              if (gunluk.isNotEmpty)
                for (final sayfa in semtSayfalari(
                  yerler: mekanlar,
                  ugrama: l.ugramaZamani,
                  ugrandiMi: l.ugradiMi,
                ))
                  _SemtSayfasiKutusu(
                    sayfa: sayfa,
                    zaman: l.ugramaZamani,
                    dinlendi: l.yerindeDinlendiMi,
                  ),
            ],
          );
        },
      ),
    );
  }
}
