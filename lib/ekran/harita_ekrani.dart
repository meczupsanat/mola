import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../durum/listelerim.dart';
import '../durum/mola_kontrol.dart';
import '../model/mekan.dart';
import '../model/pilot_bolge.dart';
import '../servis/bildirim.dart';
import '../servis/harita_kaynagi.dart';
import '../servis/konum_kaynagi.dart';
import '../servis/kumeleme.dart';
import '../servis/mesafe.dart';
import '../servis/sesli_tetik.dart';
import '../tema.dart';
import '../veri/pilot_bolgeler.dart';
import 'bilesenler.dart';
import 'mekan_paneli.dart';
import 'mola_modu.dart';
import 'sesli_kapsul.dart';

/// Haritada seçilebilen görünürlük mesafeleri. Boş değer: tümü.
/// Çitin seçilebilen yarıçapları (metre). Çit her zaman kullanıcının
/// bulunduğu yerdedir; önceden çizilmiş bir alan yoktur.
const List<double> yaricapSecenekleri = [50, 100, 500, 1000, 5000];

/// Seçilen yarıçapın tamamı ekrana sığsın diye yakınlaştırma düzeyi.
double cevreYakinligi(double metre) => switch (metre) {
  <= 50 => 17.5,
  <= 100 => 17,
  <= 500 => 15.5,
  <= 1000 => 14.5,
  _ => 12.5,
};

/// Üstteki kategori çipleri. Boş tür: hepsi.
enum Kategori {
  tumu('Tümü', null),
  miras('Miras', MekanTuru.tarihiAlan),
  muze('Müze', MekanTuru.muze),
  mola('Mola', MekanTuru.molaNoktasi);

  const Kategori(this.etiket, this.tur);
  final String etiket;
  final MekanTuru? tur;
}

/// Türkçe harfleri gözeterek küçük harfe çevirir (İ → i, I → ı).
String aramaBicimi(String s) =>
    s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase().trim();

class HaritaEkrani extends StatefulWidget {
  const HaritaEkrani({
    super.key,
    required this.mekanlar,
    required this.konumKaynagi,
    required this.listelerim,
    required this.mola,
    this.bolgeler,
    this.bildirimci,
    this.haberGunlugu,
    this.saat,
    this.karoGoster = true,
    this.canli = true,
  });

  final List<Mekan> mekanlar;
  final KonumKaynagi konumKaynagi;
  final Listelerim listelerim;
  final MolaKontrol mola;

  /// Açık pilot bölgeler; boşsa uygulamanın kendi listesi.
  final List<PilotBolge>? bolgeler;

  /// Uygulama arka plandayken "yanındasın" haberini veren bildirim servisi.
  final Bildirimci? bildirimci;

  /// Aynı yerin haberi günde bir kez verilsin diye; boşsa bellekte tutulur.
  final HaberGunlugu? haberGunlugu;

  /// Şimdiki zaman; testlerde sabitlenir.
  final DateTime Function()? saat;

  /// Testlerde internetten harita karosu indirilmesin diye kapatılır.
  final bool karoGoster;

  /// Sürekli dönen süslemeler (konum nabzı); testlerde kapalı.
  final bool canli;

  @override
  State<HaritaEkrani> createState() => _HaritaEkraniState();
}

class _HaritaEkraniState extends State<HaritaEkrani>
    with WidgetsBindingObserver {
  final _harita = MapController();
  final _karo = HaritaKaynagi.sec();
  final _tetik = SesliTetik();
  final _arama = TextEditingController();
  StreamSubscription<LatLng>? _akis;
  late final HaberGunlugu _gunluk = widget.haberGunlugu ?? BellekHaberGunlugu();
  bool _onPlanda = true;

  LatLng? _konum;
  double _yaricap = 50;
  Kategori _kategori = Kategori.tumu;
  Mekan? _rotaHedefi;
  String? _seciliId;

  /// Kullanıcının uzaktan göz atmak için seçtiği şehir. Boşken çit
  /// kullanıcının bulunduğu yerdedir.
  PilotBolge? _gozAtilan;

  /// Haritanın o anki yakınlığı; pinleri kümelemek için izlenir.
  late double _yakinlik = _bolgeler.first.yakinlik;

  List<PilotBolge> get _bolgeler => widget.bolgeler ?? pilotBolgeler;

  /// Uzaktan göz atılan ya da konum yokken gösterilen şehir.
  PilotBolge get _bolge => _gozAtilan ?? _bolgeler.first;

  /// Konum yoksa ya da kullanıcı bir şehre göz atıyorsa çit yoktur; o
  /// şehrin yerleri görünür.
  bool get _uzaktan => _merkez == null || _gozAtilan != null;

  /// Kullanıcının haritada elle seçtiği nokta; çit oraya kurulur.
  LatLng? _elleNokta;

  /// Kullanıcı haritada bir nokta seçmek üzere mi.
  bool _noktaSeciliyor = false;

  /// Çitin merkezi: elle seçilen nokta, yoksa gerçek konum.
  LatLng? get _merkez => _elleNokta ?? _konum;

  bool get _aramaVar => _arama.text.trim().isNotEmpty;

  /// Çit: kullanıcının çevresindeki seçili yarıçap. Uzaktan bakarken ya da
  /// arama yapılırken uygulanmaz.
  double? get _etkinYaricap => !_uzaktan && !_aramaVar ? _yaricap : null;

  /// "Gitmek istemiyorum" denen yerler hiçbir yerde görünmez.
  List<Mekan> get _istenenler => widget.mekanlar
      .where((m) => !widget.listelerim.istenmiyorMu(m.id))
      .toList();

  List<Mekan> get _suzulenler {
    final aranan = aramaBicimi(_arama.text);
    final tur = _kategori.tur;
    return _istenenler
        .where((m) => !_uzaktan || _aramaVar || _bolge.iceriyorMu(m.konum))
        .where((m) => tur == null || m.tur == tur)
        .where((m) => aranan.isEmpty || aramaBicimi(m.ad).contains(aranan))
        .toList();
  }

  /// Seçili yer ve yüksek puanlı yerler önce gelir; küme başı olurlar.
  List<Kume<YakinMekan>> _kumeler(List<YakinMekan> liste) {
    int agirlik(YakinMekan y) =>
        (y.mekan.id == _seciliId ? 100 : 0) + (y.mekan.puan?.toplam ?? 0);
    final sirali = [...liste]..sort((a, b) => agirlik(b).compareTo(agirlik(a)));
    final kumeler = kumele<YakinMekan>(
      sirali,
      (y) => y.mekan.konum,
      yakinlik: _yakinlik,
    );
    // Önemli olan en üstte çizilsin diye ters sırada döner.
    return kumeler.reversed.toList();
  }

  void _kumeyeDokunuldu(Kume<YakinMekan> k) {
    if (k.tekMi) {
      _pineDokunuldu(k.bas);
      return;
    }
    // Çok yakından bakarken hâlâ birleşik duran yerler (ör. kalenin içindeki
    // müze) yaklaşınca da ayrılmaz; bunlar için seçim listesi açılır.
    if (_yakinlik >= 16.5) {
      _kumeSecimiAc(k);
      return;
    }
    // Kümenin ortasına yaklaş; yerler ayrılana kadar her dokunuşta 2 kat.
    var enlem = 0.0, boylam = 0.0;
    for (final y in k.uyeler) {
      enlem += y.mekan.konum.latitude;
      boylam += y.mekan.konum.longitude;
    }
    final orta = LatLng(enlem / k.uyeler.length, boylam / k.uyeler.length);
    final yeni = (_yakinlik + 2).clamp(0.0, 18.0).toDouble();
    _harita.move(orta, yeni);
    setState(() => _yakinlik = yeni);
  }

  List<YakinMekan> get _gorunenler {
    if (_uzaktan) {
      return _suzulenler.map((m) => YakinMekan(m, -1)).toList();
    }
    return yakindakiler(_merkez!, _suzulenler, yaricapMetre: _etkinYaricap);
  }

  /// Bir noktadan sonra yürünebilecek en yakın nokta, mola bitince önerilir.
  String? _sonrakiOneri(Mekan m) {
    final digerleri = yakindakiler(
      m.konum,
      _istenenler,
    ).where((y) => y.mekan.id != m.id);
    if (digerleri.isEmpty) return null;
    final y = digerleri.first;
    return '${y.mekan.ad}, yaklaşık ${yuruyusDakikasi(y.metre)} dk yürüme';
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.bildirimci?.hazirla(dokunuldu: _bildirimeDokunuldu);
    widget.listelerim.addListener(_listelerDegisti);
    widget.mola.addListener(_listelerDegisti);
    _konumuBaslat();
  }

  void _listelerDegisti() {
    if (!mounted) return;
    final rota = _rotaHedefi;
    setState(() {
      if (rota != null && widget.listelerim.istenmiyorMu(rota.id)) {
        _rotaHedefi = null;
      }
    });
  }

  Future<void> _konumuBaslat() async {
    final ilk = await widget.konumKaynagi.ilkKonum();
    if (!mounted) return;
    if (ilk != null) _konumDegisti(ilk, ilkMi: true);
    _akis = widget.konumKaynagi.akis().listen(_konumDegisti);
  }

  void _konumDegisti(LatLng k, {bool ilkMi = false}) {
    setState(() => _konum = k);
    // İlk konumda harita kullanıcının çevresine açılır; çit oradadır.
    if (ilkMi && _gozAtilan == null) _cevreyeYaklas();
    final girilen = _tetik.guncelle(k, _istenenler);
    if (girilen.isNotEmpty) _yaklasildi(girilen.first);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _onPlanda = state == AppLifecycleState.resumed;
  }

  /// 50 metreye girilince: aynı yer için günde bir kez haber verir.
  /// Uygulama açıksa titreşim ve alt bilgi, kapalıysa telefon bildirimi.
  Future<void> _yaklasildi(Mekan m) async {
    final simdi = (widget.saat ?? DateTime.now)();
    if (!await _gunluk.bugunIlkMi(m.id, simdi)) return;
    if (!mounted) return;
    if (_onPlanda) {
      HapticFeedback.mediumImpact();
      _geldinBildir(m);
    } else {
      await widget.bildirimci?.goster(m);
    }
  }

  void _bildirimeDokunuldu(String mekanId) {
    if (!mounted) return;
    for (final m in widget.mekanlar) {
      if (m.id == mekanId) {
        _dinle(m);
        return;
      }
    }
  }

  void _cevreyeYaklas() {
    final k = _merkez;
    if (k == null) return;
    final z = cevreYakinligi(_yaricap);
    _harita.move(k, z);
    setState(() => _yakinlik = z);
  }

  void _konumumaDon() {
    setState(() {
      _elleNokta = null;
      _noktaSeciliyor = false;
    });
    if (_konum == null) {
      _harita.move(_bolge.merkez, _bolge.yakinlik);
      return;
    }
    setState(() {
      _gozAtilan = null;
      _rotaHedefi = null;
      _seciliId = null;
    });
    _cevreyeYaklas();
  }

  void _yaricapSec(double y) {
    setState(() => _yaricap = y);
    if (!_uzaktan) _cevreyeYaklas();
  }

  void _noktaSecmeyeBasla() {
    setState(() => _noktaSeciliyor = true);
  }

  /// Haritanın ortasındaki nişangâhın gösterdiği yeri konum sayar.
  void _noktayiSec() {
    final p = _harita.camera.center;
    setState(() {
      _elleNokta = p;
      _gozAtilan = null;
      _noktaSeciliyor = false;
      _rotaHedefi = null;
      _seciliId = null;
    });
    _cevreyeYaklas();
  }

  void _bolgeSec(PilotBolge b) {
    setState(() {
      _elleNokta = null;
      _gozAtilan = b;
      _rotaHedefi = null;
      _seciliId = null;
    });
    _harita.move(b.merkez, b.yakinlik);
  }

  void _bolgeleriGoster() {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Uzaktan göz at',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              const Text(
                'MOLA her zaman bulunduğun yerin çevresini gösterir. Başka '
                'bir şehrin yerlerine buradan bakabilirsin.',
                style: TextStyle(color: MolaRenk.metinIkincil),
              ),
              const SizedBox(height: 12),
              ListTile(
                key: const ValueKey('elle-konum'),
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.push_pin, color: MolaRenk.altin),
                title: const Text('Haritada bir nokta seç'),
                subtitle: const Text(
                  'Seçtiğin yer konumun sayılır; çit oraya kurulur.',
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  _noktaSecmeyeBasla();
                },
              ),
              for (final b in _bolgeler)
                ListTile(
                  key: ValueKey('bolge-${b.id}'),
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    _uzaktan && b.id == _bolge.id
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: MolaRenk.altin,
                  ),
                  title: Text(b.ad),
                  subtitle: Text(b.aciklama),
                  onTap: () {
                    Navigator.of(context).pop();
                    _bolgeSec(b);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _geldinBildir(Mekan m) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${m.ad} yanındasın. Hikâyesini dinlemek ister misin?'),
        action: SnackBarAction(label: 'Dinle', onPressed: () => _dinle(m)),
        // Düğmeli bildirimler kendiliğinden kapanmaz; haritayı kapatmasın.
        persist: false,
        duration: const Duration(seconds: 6),
      ),
    );
  }

  void _dinle(Mekan m) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SesliKapsulEkrani(mekan: m, kendiliginBasla: true),
      ),
    );
  }

  void _molaModunuAc() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MolaModuEkrani(mola: widget.mola),
      ),
    );
  }

  void _gizlenenleriGoster() {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => ListenableBuilder(
        listenable: widget.listelerim,
        builder: (ctx, _) {
          final gizli = widget.mekanlar
              .where((m) => widget.listelerim.istenmiyorMu(m.id))
              .toList();
          return ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
            children: [
              ListTile(
                title: Text(
                  'Gitmek istemediklerim',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                subtitle: const Text(
                  'Bu yerler haritada görünmez ve '
                  'yanlarından geçerken ses çalmaz.',
                ),
              ),
              if (gizli.isEmpty)
                const ListTile(title: Text('Haritadan kaldırdığın yer yok.')),
              for (final m in gizli)
                ListTile(
                  leading: Icon(turIkonu(m.tur), color: turRengi(m.tur)),
                  title: Text(m.ad),
                  subtitle: Text(m.tur.etiket),
                  trailing: TextButton(
                    key: ValueKey('geri-getir-${m.id}'),
                    onPressed: () => widget.listelerim.geriGetir(m.id),
                    child: const Text('Geri getir'),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _kumeSecimiAc(Kume<YakinMekan> k) async {
    final secilen = await showModalBottomSheet<YakinMekan>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 6),
              child: Text(
                'Burada ${k.uyeler.length} yer var',
                style: Theme.of(ctx).textTheme.titleMedium,
              ),
            ),
            for (final y in k.uyeler)
              ListTile(
                key: ValueKey('secim-${y.mekan.id}'),
                leading: Icon(
                  turIkonu(y.mekan.tur),
                  color: turRengi(y.mekan.tur),
                ),
                title: Text(y.mekan.ad),
                subtitle: Text(y.mekan.tur.etiket),
                onTap: () => Navigator.pop(ctx, y),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (secilen != null && mounted) await _pineDokunuldu(secilen);
  }

  Future<void> _pineDokunuldu(YakinMekan y) async {
    setState(() => _seciliId = y.mekan.id);
    final metre = _merkez == null ? null : metreArasi(_merkez!, y.mekan.konum);
    await mekanPaneliAc(
      context,
      mekan: y.mekan,
      metre: metre,
      listelerim: widget.listelerim,
      mola: widget.mola,
      sonrakiOneri: _sonrakiOneri(y.mekan),
      kesfet: () => setState(() => _rotaHedefi = y.mekan),
    );
    if (mounted) setState(() => _seciliId = null);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.listelerim.removeListener(_listelerDegisti);
    widget.mola.removeListener(_listelerDegisti);
    _akis?.cancel();
    _arama.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gorunenler = _gorunenler;
    final rota = _rotaHedefi;
    final rotaBaslangici = _merkez ?? _bolge.merkez;
    final bolgeBos =
        _uzaktan && !_istenenler.any((m) => _bolge.iceriyorMu(m.konum));
    final cevreBos = !_uzaktan && !_aramaVar && gorunenler.isEmpty;
    final ust = MediaQuery.paddingOf(context).top;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: FlutterMap(
              mapController: _harita,
              options: MapOptions(
                initialCenter: _bolge.merkez,
                initialZoom: _bolge.yakinlik,
                backgroundColor: MolaRenk.zemin,
                onPositionChanged: (kamera, _) {
                  if ((kamera.zoom - _yakinlik).abs() > 0.25) {
                    setState(() => _yakinlik = kamera.zoom);
                  }
                },
              ),
              children: [
                if (widget.karoGoster)
                  TileLayer(
                    urlTemplate: _karo.adres,
                    subdomains: _karo.altAlanlar,
                    userAgentPackageName: 'com.meczupsanat.mola',
                    retinaMode:
                        !_karo.mapboxMu && RetinaMode.isHighDensity(context),
                    tileBuilder: (context, karo, _) =>
                        ColorFiltered(colorFilter: zumrutFiltresi, child: karo),
                  ),
                if (rota != null)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: [rotaBaslangici, rota.konum],
                        color: MolaRenk.altin,
                        strokeWidth: 4,
                        pattern: StrokePattern.dashed(segments: const [10, 8]),
                      ),
                    ],
                  ),
                if (_merkez != null && _etkinYaricap != null)
                  CircleLayer(
                    circles: [
                      CircleMarker(
                        point: _merkez!,
                        radius: _etkinYaricap!,
                        useRadiusInMeter: true,
                        color: MolaRenk.zumrut.withValues(alpha: 0.08),
                        borderColor: MolaRenk.altin.withValues(alpha: 0.55),
                        borderStrokeWidth: 1.2,
                      ),
                    ],
                  ),
                MarkerLayer(
                  markers: [
                    // Üst üste binecek yerler tek pinde toplanır; pinin
                    // köşesinde kaç yer olduğu yazar, dokununca yaklaşır.
                    for (final k in _kumeler(gorunenler))
                      Marker(
                        point: k.bas.mekan.konum,
                        width: 56,
                        height: 60,
                        alignment: Alignment.topCenter,
                        child: GestureDetector(
                          key: ValueKey('pin-${k.bas.mekan.id}'),
                          onTap: () => _kumeyeDokunuldu(k),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              MolaPini(
                                tur: k.bas.mekan.tur,
                                secili: _seciliId == k.bas.mekan.id,
                                adet: k.uyeler.length,
                              ),
                              // Kümedeki öbür yerler için görünmez işaret;
                              // testler bir yerin hangi kümede olduğunu bulur.
                              for (final u in k.uyeler)
                                if (u.mekan.id != k.bas.mekan.id)
                                  SizedBox.shrink(
                                    key: ValueKey('uye-${u.mekan.id}'),
                                  ),
                            ],
                          ),
                        ),
                      ),
                    if (_konum != null)
                      Marker(
                        point: _konum!,
                        width: 60,
                        height: 60,
                        child: NabizNokta(canli: widget.canli),
                      ),
                    if (_elleNokta != null)
                      Marker(
                        point: _elleNokta!,
                        width: 40,
                        height: 40,
                        alignment: Alignment.topCenter,
                        child: const Icon(
                          Icons.push_pin,
                          key: ValueKey('elle-nokta'),
                          size: 34,
                          color: MolaRenk.bakir,
                        ),
                      ),
                  ],
                ),
                if (widget.karoGoster)
                  SimpleAttributionLayer.singleLink(text: _karo.atif),
              ],
            ),
          ),
          // Kenarları karartan ve alttan ılık bakır ışık veren örtü:
          // harita bir kâğıt gibi ortada parlasın.
          const Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0, 0.15),
                    radius: 1.05,
                    colors: [Color(0x00071A15), Color(0x99071A15)],
                    stops: [0.55, 1],
                  ),
                ),
              ),
            ),
          ),
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 260,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0.6, 1.2),
                    radius: 1.1,
                    colors: [Color(0x33D08A54), Color(0x00D08A54)],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: ust + 300,
            child: const IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xE6071A15), Color(0x00071A15)],
                  ),
                ),
              ),
            ),
          ),
          if (_noktaSeciliyor)
            const Positioned.fill(
              child: IgnorePointer(
                child: Center(
                  child: Icon(
                    Icons.add_circle_outline,
                    key: ValueKey('nisangah'),
                    size: 44,
                    color: MolaRenk.bakir,
                  ),
                ),
              ),
            ),
          // Üst: amblem, arama, kategoriler ve menzil.
          Positioned(
            top: ust + 8,
            left: 12,
            right: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _UstSerit(
                  mola: widget.mola,
                  gizliSayisi: widget.listelerim.istenmeyenler.length,
                  molaAc: _molaModunuAc,
                  gizlenenler: _gizlenenleriGoster,
                ),
                const SizedBox(height: 10),
                _BolgeDugmesi(
                  bolge: _uzaktan ? _bolge : null,
                  elleMi: !_uzaktan && _elleNokta != null,
                  onTap: _bolgeleriGoster,
                ),
                const SizedBox(height: 8),
                CamKutu(
                  dolgu: const EdgeInsets.symmetric(horizontal: 6),
                  child: TextField(
                    key: const ValueKey('arama'),
                    controller: _arama,
                    onChanged: (_) => setState(() {}),
                    style: const TextStyle(color: MolaRenk.metin),
                    decoration: InputDecoration(
                      hintText: 'Bir yer ara',
                      hintStyle: const TextStyle(color: MolaRenk.metinIkincil),
                      border: InputBorder.none,
                      prefixIcon: const Icon(
                        Icons.search,
                        color: MolaRenk.altin,
                      ),
                      suffixIcon: _aramaVar
                          ? IconButton(
                              tooltip: 'Aramayı temizle',
                              icon: const Icon(Icons.close),
                              onPressed: () => setState(() => _arama.clear()),
                            )
                          : null,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _CipSirasi(
                  children: [
                    for (final k in Kategori.values)
                      ChoiceChip(
                        key: ValueKey('kategori-${k.name}'),
                        avatar: k.tur == null
                            ? null
                            : Icon(
                                turIkonu(k.tur!),
                                size: 16,
                                color: turRengi(k.tur!),
                              ),
                        label: Text(k.etiket),
                        selected: _kategori == k,
                        onSelected: (_) => setState(() => _kategori = k),
                      ),
                  ],
                ),
                if (!_uzaktan && !_aramaVar) ...[
                  const SizedBox(height: 6),
                  _CipSirasi(
                    children: [
                      for (final y in yaricapSecenekleri)
                        ChoiceChip(
                          key: ValueKey('yaricap-${y.round()}'),
                          visualDensity: VisualDensity.compact,
                          avatar: y == yaricapSecenekleri.first
                              ? const Icon(
                                  Icons.radar,
                                  size: 16,
                                  color: MolaRenk.altin,
                                )
                              : null,
                          label: Text(mesafeYazisi(y)),
                          selected: _yaricap == y,
                          onSelected: (_) => _yaricapSec(y),
                        ),
                    ],
                  ),
                ],
                if (_noktaSeciliyor)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: CamKutu(
                      key: const ValueKey('nokta-sec-bilgi'),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.touch_app,
                            size: 18,
                            color: MolaRenk.altin,
                          ),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'Haritayı kaydır, nişangâhı istediğin yere '
                              'getir.',
                            ),
                          ),
                          TextButton(
                            onPressed: () =>
                                setState(() => _noktaSeciliyor = false),
                            child: const Text('Vazgeç'),
                          ),
                          FilledButton(
                            key: const ValueKey('noktayi-sec'),
                            onPressed: _noktayiSec,
                            child: const Text('Burayı seç'),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (bolgeBos)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: CamKutu(
                      key: ValueKey('bolge-bos'),
                      child: Row(
                        children: [
                          Icon(
                            Icons.hourglass_empty,
                            size: 18,
                            color: MolaRenk.altin,
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text('Bu bölgenin yerleri hazırlanıyor.'),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (cevreBos)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: CamKutu(
                      key: const ValueKey('cevre-bos'),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.explore_outlined,
                            size: 18,
                            color: MolaRenk.altin,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _yaricap < yaricapSecenekleri.last
                                  ? '${mesafeYazisi(_yaricap)} çevrende '
                                        'şimdilik bir yer yok. Mesafeyi '
                                        'açabilirsin.'
                                  : 'Çevrende şimdilik bir MOLA yeri yok.',
                            ),
                          ),
                          TextButton(
                            onPressed: _bolgeleriGoster,
                            child: const Text('Göz at'),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (_uzaktan)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: CamKutu(
                      key: const ValueKey('bolge-disi-bilgi'),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.info_outline,
                            size: 18,
                            color: MolaRenk.altin,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _konum == null
                                  ? 'Konumun alınamadı; ${_bolge.ad} '
                                        'yerleri gösteriliyor.'
                                  : '${_bolge.ad} yerlerine uzaktan '
                                        'bakıyorsun. Konum düğmesi seni '
                                        'kendi çevrene döndürür.',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Positioned(
            right: 16,
            bottom: rota == null ? 28 : 120,
            child: FloatingActionButton(
              heroTag: 'konumum',
              tooltip: 'Konumuma dön',
              backgroundColor: MolaRenk.yuzey,
              foregroundColor: MolaRenk.zumrut,
              shape: CircleBorder(
                side: BorderSide(color: MolaRenk.altin.withValues(alpha: 0.5)),
              ),
              onPressed: _konumumaDon,
              child: const Icon(Icons.my_location),
            ),
          ),
          if (rota != null)
            Positioned(
              left: 12,
              right: 12,
              bottom: 20,
              child: _RotaKarti(
                hedef: rota,
                metre: metreArasi(rotaBaslangici, rota.konum),
                kapat: () => setState(() => _rotaHedefi = null),
              ),
            ),
        ],
      ),
    );
  }
}

class _UstSerit extends StatelessWidget {
  const _UstSerit({
    required this.mola,
    required this.gizliSayisi,
    required this.molaAc,
    required this.gizlenenler,
  });

  final MolaKontrol mola;
  final int gizliSayisi;
  final VoidCallback molaAc;
  final VoidCallback gizlenenler;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CamKutu(
          dolgu: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: MolaAmblemi(boyut: 24),
        ),
        const Spacer(),
        if (gizliSayisi > 0)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: CamKutu(
              dolgu: EdgeInsets.zero,
              child: IconButton(
                key: const ValueKey('gizlenenler'),
                tooltip: 'Gitmek istemediklerim',
                onPressed: gizlenenler,
                icon: Badge.count(
                  count: gizliSayisi,
                  backgroundColor: MolaRenk.nar,
                  child: const Icon(
                    Icons.visibility_off_outlined,
                    color: MolaRenk.metin,
                  ),
                ),
              ),
            ),
          ),
        CamKutu(
          dolgu: EdgeInsets.zero,
          child: TextButton.icon(
            key: const ValueKey('mola-sayaci'),
            onPressed: molaAc,
            style: TextButton.styleFrom(
              foregroundColor: MolaRenk.bakir,
              padding: const EdgeInsets.symmetric(horizontal: 14),
            ),
            icon: Icon(
              mola.calisiyor
                  ? Icons.hourglass_bottom
                  : Icons.local_cafe_outlined,
            ),
            label: Text(
              'Mola ${mola.kalanYazisi}',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CipSirasi extends StatelessWidget {
  const _CipSirasi({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final c in children)
            Padding(padding: const EdgeInsets.only(right: 6), child: c),
        ],
      ),
    );
  }
}

class _RotaKarti extends StatelessWidget {
  const _RotaKarti({
    required this.hedef,
    required this.metre,
    required this.kapat,
  });
  final Mekan hedef;
  final double metre;
  final VoidCallback kapat;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return CamKutu(
      key: const ValueKey('rota-karti'),
      dolgu: const EdgeInsets.fromLTRB(16, 12, 4, 12),
      child: Row(
        children: [
          const Icon(Icons.directions_walk, color: MolaRenk.altin, size: 30),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Rota: ${hedef.ad}',
                  style: yazi.titleLarge?.copyWith(fontSize: 22),
                ),
                Text(
                  '${mesafeYazisi(metre)} · yaklaşık '
                  '${yuruyusDakikasi(metre)} dk yürüme',
                  style: const TextStyle(color: MolaRenk.metinIkincil),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Rotayı kapat',
            icon: const Icon(Icons.close),
            onPressed: kapat,
          ),
        ],
      ),
    );
  }
}

/// Seçili pilot bölgeyi gösteren ve dokununca bölge listesini açan düğme.
class _BolgeDugmesi extends StatelessWidget {
  const _BolgeDugmesi({
    required this.bolge,
    required this.elleMi,
    required this.onTap,
  });

  /// Çit elle seçilen bir noktada mı.
  final bool elleMi;

  /// Uzaktan bakılan şehir; boşsa çit kullanıcının çevresindedir.
  final PilotBolge? bolge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          key: const ValueKey('bolge-sec'),
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: CamKutu(
            dolgu: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  bolge != null
                      ? Icons.travel_explore
                      : elleMi
                      ? Icons.push_pin
                      : Icons.my_location,
                  size: 18,
                  color: MolaRenk.altin,
                ),
                const SizedBox(width: 6),
                Text(
                  bolge != null
                      ? '${bolge!.ad} · ${bolge!.aciklama}'
                      : elleMi
                      ? 'Seçtiğin nokta'
                      : 'Çevrem',
                  style: const TextStyle(
                    color: MolaRenk.metin,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.expand_more,
                  size: 18,
                  color: MolaRenk.metinIkincil,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
