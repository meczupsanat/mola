import 'dart:async';

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../durum/listelerim.dart';
import '../durum/mola_kontrol.dart';
import '../model/mekan.dart';
import '../servis/harita_kaynagi.dart';
import '../servis/konum_kaynagi.dart';
import '../servis/mesafe.dart';
import '../servis/sesli_tetik.dart';
import '../tema.dart';
import '../veri/ornek_mekanlar.dart';
import 'mekan_paneli.dart';
import 'mola_modu.dart';
import 'sesli_kapsul.dart';

/// Haritada seçilebilen görünürlük mesafeleri. Boş değer: tümü.
const List<double?> yaricapSecenekleri = [50, 100, 500, 1000, null];

/// Konum şehir merkezine bundan uzaksa kullanıcı "şehir dışında" sayılır
/// ve tüm noktalar gösterilir (ör. evden deneme).
const double sehirYaricapiMetre = 30000;

class HaritaEkrani extends StatefulWidget {
  const HaritaEkrani({
    super.key,
    required this.mekanlar,
    required this.konumKaynagi,
    required this.listelerim,
    required this.mola,
    this.karoGoster = true,
  });

  final List<Mekan> mekanlar;
  final KonumKaynagi konumKaynagi;
  final Listelerim listelerim;
  final MolaKontrol mola;

  /// Testlerde internetten harita karosu indirilmesin diye kapatılır.
  final bool karoGoster;

  @override
  State<HaritaEkrani> createState() => _HaritaEkraniState();
}

class _HaritaEkraniState extends State<HaritaEkrani> {
  final _harita = MapController();
  final _karo = HaritaKaynagi.sec();
  final _tetik = SesliTetik();
  StreamSubscription<LatLng>? _akis;

  LatLng? _konum;
  double? _yaricap = 50;
  Mekan? _rotaHedefi;

  bool get _sehirde =>
      _konum != null &&
      metreArasi(_konum!, gaziantepMerkez) <= sehirYaricapiMetre;

  /// Şehir dışındayken mesafe filtresi uygulanmaz.
  double? get _etkinYaricap => _sehirde ? _yaricap : null;

  /// "Gitmek istemiyorum" denen yerler hiçbir yerde görünmez.
  List<Mekan> get _istenenler => widget.mekanlar
      .where((m) => !widget.listelerim.istenmiyorMu(m.id))
      .toList();

  List<YakinMekan> get _gorunenler {
    if (_konum == null) {
      return _istenenler.map((m) => YakinMekan(m, -1)).toList();
    }
    return yakindakiler(_konum!, _istenenler, yaricapMetre: _etkinYaricap);
  }

  /// Bir noktadan sonra yürünebilecek en yakın nokta, mola bitince önerilir.
  String? _sonrakiOneri(Mekan m) {
    final digerleri =
        yakindakiler(m.konum, _istenenler).where((y) => y.mekan.id != m.id);
    if (digerleri.isEmpty) return null;
    final y = digerleri.first;
    return '${y.mekan.ad}, yaklaşık ${yuruyusDakikasi(y.metre)} dk yürüme';
  }

  @override
  void initState() {
    super.initState();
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
    if (ilkMi && _sehirde) _harita.move(k, 17);
    final girilen = _tetik.guncelle(k, _istenenler);
    if (girilen.isNotEmpty && mounted) _geldinBildir(girilen.first);
  }

  void _geldinBildir(Mekan m) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${m.ad} yanındasın. Hikâyesini dinlemek ister misin?'),
        action: SnackBarAction(label: 'Dinle', onPressed: () => _dinle(m)),
      ),
    );
  }

  void _dinle(Mekan m) {
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => SesliKapsulEkrani(mekan: m, kendiliginBasla: true),
    ));
  }

  void _molaModunuAc() {
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => MolaModuEkrani(mola: widget.mola),
    ));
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
            padding: const EdgeInsets.symmetric(vertical: 12),
            children: [
              const ListTile(title: Text('Gitmek istemediklerim')),
              if (gizli.isEmpty)
                const ListTile(title: Text('Haritadan kaldırdığın yer yok.')),
              for (final m in gizli)
                ListTile(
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

  void _pineDokunuldu(YakinMekan y) {
    mekanPaneliAc(
      context,
      mekan: y.mekan,
      metre: y.metre < 0 ? null : y.metre,
      listelerim: widget.listelerim,
      mola: widget.mola,
      sonrakiOneri: _sonrakiOneri(y.mekan),
      kesfet: () => setState(() => _rotaHedefi = y.mekan),
    );
  }

  @override
  void dispose() {
    widget.listelerim.removeListener(_listelerDegisti);
    widget.mola.removeListener(_listelerDegisti);
    _akis?.cancel();
    super.dispose();
  }

  Color _pinRengi(MekanTuru t) => switch (t) {
        MekanTuru.tarihiAlan => MolaRenk.zumrut,
        MekanTuru.muze => MolaRenk.altin,
        MekanTuru.molaNoktasi => const Color(0xFFE07A5F),
      };

  @override
  Widget build(BuildContext context) {
    final gorunenler = _gorunenler;
    final rota = _rotaHedefi;
    final rotaBaslangici = _konum ?? gaziantepMerkez;
    return Scaffold(
      appBar: AppBar(
        title: const Text('MOLA'),
        actions: [
          if (widget.listelerim.istenmeyenler.isNotEmpty)
            IconButton(
              key: const ValueKey('gizlenenler'),
              tooltip: 'Gitmek istemediklerim',
              onPressed: _gizlenenleriGoster,
              icon: Badge.count(
                count: widget.listelerim.istenmeyenler.length,
                child: const Icon(Icons.visibility_off_outlined),
              ),
            ),
          TextButton.icon(
            key: const ValueKey('mola-sayaci'),
            onPressed: _molaModunuAc,
            icon: Icon(widget.mola.calisiyor
                ? Icons.hourglass_bottom
                : Icons.timer_outlined),
            label: Text('Mola ${widget.mola.kalanYazisi}'),
          ),
        ],
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _harita,
            options: const MapOptions(
              initialCenter: gaziantepMerkez,
              initialZoom: 15,
              backgroundColor: MolaRenk.zemin,
            ),
            children: [
              if (widget.karoGoster)
                TileLayer(
                  urlTemplate: _karo.adres,
                  subdomains: _karo.altAlanlar,
                  userAgentPackageName: 'com.meczupsanat.mola',
                  retinaMode: !_karo.mapboxMu &&
                      RetinaMode.isHighDensity(context),
                ),
              if (rota != null)
                PolylineLayer(polylines: [
                  Polyline(
                    points: [rotaBaslangici, rota.konum],
                    color: MolaRenk.altin,
                    strokeWidth: 4,
                    pattern: StrokePattern.dashed(segments: const [10, 8]),
                  ),
                ]),
              if (_konum != null && _sehirde && _etkinYaricap != null)
                CircleLayer(circles: [
                  CircleMarker(
                    point: _konum!,
                    radius: _etkinYaricap!,
                    useRadiusInMeter: true,
                    color: MolaRenk.zumrut.withValues(alpha: 0.10),
                    borderColor: MolaRenk.zumrut.withValues(alpha: 0.6),
                    borderStrokeWidth: 1.5,
                  ),
                ]),
              MarkerLayer(markers: [
                for (final y in gorunenler)
                  Marker(
                    point: y.mekan.konum,
                    width: 44,
                    height: 44,
                    alignment: Alignment.topCenter,
                    child: GestureDetector(
                      key: ValueKey('pin-${y.mekan.id}'),
                      onTap: () => _pineDokunuldu(y),
                      child: Icon(Icons.location_on,
                          size: 44, color: _pinRengi(y.mekan.tur)),
                    ),
                  ),
                if (_konum != null)
                  Marker(
                    point: _konum!,
                    width: 18,
                    height: 18,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.lightBlueAccent,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ]),
              if (widget.karoGoster)
                SimpleAttributionLayer.singleLink(text: _karo.atif),
            ],
          ),
          Positioned(
            top: 8,
            left: 8,
            right: 8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _YaricapSecici(
                  secili: _yaricap,
                  degisti: (y) => setState(() => _yaricap = y),
                ),
                if (!_sehirde)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: _Bilgi(
                      key: const ValueKey('sehir-disi-bilgi'),
                      metin: _konum == null
                          ? 'Konumun alınamadı; Gaziantep\'teki tüm noktalar '
                              'gösteriliyor.'
                          : 'Gaziantep dışındasın; tüm noktalar gösteriliyor.',
                    ),
                  ),
              ],
            ),
          ),
          if (rota != null)
            Positioned(
              left: 8,
              right: 8,
              bottom: 16,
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

class _YaricapSecici extends StatelessWidget {
  const _YaricapSecici({required this.secili, required this.degisti});
  final double? secili;
  final ValueChanged<double?> degisti;

  String _etiket(double? y) =>
      y == null ? 'Tümü' : mesafeYazisi(y);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final y in yaricapSecenekleri)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: ChoiceChip(
                key: ValueKey('yaricap-${y?.round() ?? 'tumu'}'),
                label: Text(_etiket(y)),
                selected: secili == y,
                onSelected: (_) => degisti(y),
              ),
            ),
        ],
      ),
    );
  }
}

class _Bilgi extends StatelessWidget {
  const _Bilgi({super.key, required this.metin});
  final String metin;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: MolaRenk.yuzey.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(metin),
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
    return Card(
      key: const ValueKey('rota-karti'),
      color: MolaRenk.yuzeyAcik,
      child: ListTile(
        leading: const Icon(Icons.directions_walk, color: MolaRenk.altin),
        title: Text('Rota: ${hedef.ad}'),
        subtitle: Text(
            '${mesafeYazisi(metre)} · yaklaşık ${yuruyusDakikasi(metre)} dk yürüme'),
        trailing: IconButton(
          tooltip: 'Rotayı kapat',
          icon: const Icon(Icons.close),
          onPressed: kapat,
        ),
      ),
    );
  }
}
