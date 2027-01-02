import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:latlong2/latlong.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mb;
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../durum/gorunum.dart';
import '../servis/hiz_olcer.dart';
import '../servis/yol_sade.dart';
import '../tema.dart';
import 'gun_isigi.dart';
import 'harita_gorunumu.dart';
import 'gorunen_alan.dart';
import 'harita_icerigi.dart';
import 'kamera_boslugu.dart';
import 'mola_stili.dart';
import 'pin_resmi.dart';

/// Haritanın 3B Mapbox görünümü: telefonda kullanılır.
///
/// Zemin Mapbox Standard stilidir: binalar 3B, işletme adları gizli, MOLA
/// yerlerinin binaları altın renkte. Pinler, çit ve rota [HaritaIcerigi]
/// tarifinden GeoJSON katmanları olarak çizilir.
class MapboxZemin extends StatefulWidget {
  const MapboxZemin({
    super.key,
    required this.kamera,
    required this.baslangic,
    required this.yakinlik,
    required this.icerik,
    required this.gorunumler,
    required this.pineDokunuldu,
    required this.kameraDegisti,
    this.elleOynatildi,
    this.bosaDokunuldu,
    this.saat = DateTime.now,
    this.gorunum,
    this.logoPayi = 0,
    this.atifSolda = false,
    this.pusulaPayi = 150,
    this.solPay = 0,
  });

  final MapboxKamera kamera;
  final LatLng baslangic;

  /// Uygulamanın (flutter_map ölçeğindeki) yakınlığı.
  final double yakinlik;
  final HaritaIcerigi icerik;

  /// İçerikte geçen pin resimlerinin anahtardan görünüme eşlemesi.
  final Map<String, PinGorunumu> gorunumler;
  final void Function(String id) pineDokunuldu;
  final void Function(LatLng merkez, double yakinlik) kameraDegisti;

  /// Kullanıcı haritayı parmağıyla kaydırdığında ya da yakınlaştırdığında.
  final VoidCallback? elleOynatildi;

  /// Pinlerin dışında bir yere dokunulunca: rotanın öteki yolu seçilir.
  final ValueChanged<LatLng>? bosaDokunuldu;

  /// Işığın seçildiği saat; testlerde sabitlenebilir.
  final DateTime Function() saat;

  /// Görünüm ayarı; verilmezse menüdeki ortak ayar.
  final HaritaGorunumuAyari? gorunum;

  /// Mapbox logosunun ekranın altından uzaklığı (dp). Alt bant görünürken
  /// logo bandın hemen üstünde durur; Mapbox logonun haritada görünmesini
  /// şart koşuyor.
  /// Mapbox'ın (i) düğmesi de aynı yükseklikte, sağ köşede durur. Bu
  /// düğme kaynak bilgisiyle birlikte veri paylaşımını kapatma ayarını da
  /// açtığı için gizlenmez ve kendi düğmemizle değiştirilmez.
  final double logoPayi;

  /// (i) düğmesi sağ köşe yerine logonun yanında dursun: rota ekranında
  /// sağda konum ve ses düğmeleri var.
  final bool atifSolda;

  /// Pusulanın ekranın üstünden uzaklığı; yol tarifinde dönüş şeridinin
  /// altında kalır.
  final double pusulaPayi;

  /// Yatay telefonda soldaki pencerenin genişliği; logo onun sağında durur.
  final double solPay;

  @override
  State<MapboxZemin> createState() => _MapboxZeminState();
}

/// Harita ekranının kamerayı yönettiği nesne; iki harita motoru için de
/// aynı üç iş: taşı, sığdır, ortayı söyle.
class MapboxKamera {
  /// Telefonda "animasyonları kaldır" açıksa kamera kaymadan atlar.
  static bool hareketAzalt = false;

  static mb.MapAnimationOptions _sure(int ms) =>
      mb.MapAnimationOptions(duration: hareketAzalt ? 0 : ms);

  mb.MapboxMap? _harita;
  LatLng? _merkez;
  double? _yakinlik;
  double _yon = 0;
  double _egim = 0;
  double _kayma = 0;

  /// Kameranın şu an gördüğü yer.
  GorunenAlan? alan(Size ekran) {
    final m = _merkez, y = _yakinlik;
    if (m == null || y == null || ekran.isEmpty) return null;
    return GorunenAlan(
      merkez: m,
      yakinlik: y,
      ekran: ekran,
      yon: _yon,
      egim: _egim,
      kayma: _kayma,
    );
  }

  LatLng? get merkez => _merkez;
  double? get yakinlik => _yakinlik;

  /// 3B görünümde eğim; çok uzaktan bakarken düzleşir.
  static double egim(double uygulamaYakinlik) =>
      uygulamaYakinlik >= 15 ? 50 : (uygulamaYakinlik >= 13 ? 30 : 0);

  Future<void> tasi(LatLng nokta, double yakinlik, {int sure = 600}) async {
    final h = _harita;
    if (h == null) return;
    await h.easeTo(
      mb.CameraOptions(
        center: _nokta(nokta),
        zoom: mapboxYakinligi(yakinlik),
        pitch: egim(yakinlik),
        // Rota önizlemesinden kalan boşluk sıfırlanır; harita ortalanır.
        padding: mb.MbxEdgeInsets(top: 0, left: 0, bottom: 0, right: 0),
      ),
      _sure(sure),
    );
  }

  /// Yol tarifinde kamera kullanıcının arkasından, yürüdüğü yöne bakar;
  /// konum noktası ekranın alt kısmında kalır ki önü görünsün.
  ///
  /// [ust] ve [alt] ekrandaki dönüş ve süre şeritlerinin kapladığı yer:
  /// işaret onların arasında kalan haritada durur ([takipBoslugu]).
  Future<void> takipEt(
    LatLng nokta,
    double yon, {
    required double ust,
    required double alt,
    double sol = 0,
  }) async {
    final h = _harita;
    if (h == null) return;
    final gorunum = WidgetsBinding.instance.platformDispatcher.views.first;
    final bosluk = takipBoslugu(
      gorunum.physicalSize.height / gorunum.devicePixelRatio,
      ust: ust,
      alt: alt,
    );
    await h.easeTo(
      mb.CameraOptions(
        center: _nokta(nokta),
        zoom: mapboxYakinligi(18),
        pitch: 60,
        bearing: yon,
        padding: mb.MbxEdgeInsets(
          top: bosluk.ust,
          left: sol,
          bottom: bosluk.alt,
          right: 0,
        ),
      ),
      _sure(900),
    );
  }

  /// Tarif bitince kamera kuzeye döner ve boşluk kalkar.
  Future<void> duzlestir() async {
    final h = _harita;
    if (h == null) return;
    await h.easeTo(
      mb.CameraOptions(
        bearing: 0,
        pitch: egim(_yakinlik ?? 16),
        padding: mb.MbxEdgeInsets(top: 0, left: 0, bottom: 0, right: 0),
      ),
      _sure(700),
    );
  }

  /// Noktaları [ekran]ın [bosluk] dışında kalan parçasına sığdırır; yeni
  /// yakınlığı döner.
  Future<double?> sigdir(
    List<LatLng> noktalar,
    Size ekran,
    EdgeInsets bosluk, {
    double enFazla = 17,
  }) async {
    final h = _harita;
    final k = sigdirmaKamerasi(noktalar, ekran, bosluk, enFazla: enFazla);
    if (h == null || k == null) return null;
    await h.easeTo(
      mb.CameraOptions(
        center: _nokta(k.merkez),
        zoom: mapboxYakinligi(k.yakinlik),
        bearing: 0,
        pitch: 0,
        // Yol tarifinden kalmış kamera boşluğu hesaba karışmasın.
        padding: mb.MbxEdgeInsets(top: 0, left: 0, bottom: 0, right: 0),
      ),
      _sure(700),
    );
    return k.yakinlik;
  }
}

mb.Point _nokta(LatLng p) =>
    mb.Point(coordinates: mb.Position(p.longitude, p.latitude));

const _pinKaynagi = 'mola-pin';
const _isaretKaynagi = 'mola-isaret';
const _cizgiKaynagi = 'mola-cizgi';
const _citKaynagi = 'mola-cit';
const _citDisiKaynagi = 'mola-cit-disi';
const _pinKatmani = 'mola-pinler';
const _sokakKaynagi = 'mola-sokak';
const _sisKaynagi = 'mola-sis';

/// En yavaş üç katmanı ve telefona yükleme süresini hız ölçere yazar.
class _AgirKatmanlar implements mb.PerformanceStatisticsListener {
  @override
  void onPerformanceStatisticsCollected(mb.PerformanceStatistics s) {
    final k = s.perFrameStatistics;
    if (k == null) return;
    String ms(double d) => d.toStringAsFixed(1);
    hizOlcer.agir = [
      for (final g in k.topRenderLayers.take(3))
        '${g.name} ${ms(g.durationMillis)}',
      'yükleme ${ms(k.uploadDurationStatistics.maxMillis)}',
    ].join(' · ');
  }
}

class _MapboxZeminState extends State<MapboxZemin> {
  mb.MapboxMap? _harita;
  bool _stilHazir = false;
  final _eklenenResimler = <String>{};
  Timer? _isikZamanlayici;
  GunIsigi? _isik;
  final _hareketler = <StreamSubscription<Object?>>[];

  HaritaGorunumuAyari get _gorunum => widget.gorunum ?? haritaGorunumuAyari;

  /// Yüklü stil MOLA'nın kendi görünümü mü.
  bool _molaStili = false;

  @override
  void initState() {
    super.initState();
    unawaited(_baglamayiSec());
    hizOlcer.addListener(_olcumDegisti);
    _gorunum.addListener(_gorunumDegisti);
    gorunumAyari.addListener(_isigiGuncelleIstegi);
    dilAyari.addListener(_dilDegisti);
  }

  /// MOLA haritasında yer adları seçilen dilde yazılır; dil değişince
  /// stil yeniden kurulur.
  void _dilDegisti() {
    final h = _harita;
    if (h == null || !_molaStili) return;
    _stilHazir = false;
    unawaited(_stiliDegistir(h));
  }

  void _isigiGuncelleIstegi() => unawaited(_isigiGuncelle());

  /// Menüden görünüm değişince stil yeniden yüklenir; katmanlar ve
  /// resimler stil yüklenince yeniden kurulur.
  void _gorunumDegisti() {
    final h = _harita;
    if (h == null || _gorunum.molaMi == _molaStili) return;
    _stilHazir = false;
    unawaited(_stiliDegistir(h));
  }

  /// Yeni stil yüklenemezse eski stil yerinde kalır; içerik ona çizilmeye
  /// devam eder.
  Future<void> _stiliDegistir(mb.MapboxMap h) async {
    if (!await _stiliYukle(h) && mounted) {
      _stilHazir = true;
      await _icerigiGuncelle();
    }
  }

  Future<bool> _stiliYukle(mb.MapboxMap h) async {
    try {
      if (_gorunum.molaMi) {
        final yer = widget.kamera.merkez ?? widget.baslangic;
        final isik = gorunumAyari.haritaIsigi(widget.saat(), yer);
        await h.setStyleJSON(
          molaStiliJson(_molaIsigi(isik), dilKodu: dilAyari.value.name),
        );
      } else {
        await h.setStyleURI(mb.MapboxStyles.STANDARD);
      }
      return true;
    } catch (_) {
      // Stil yüklenemezse eski görünüm kalır.
      return false;
    }
  }

  static MolaIsik _molaIsigi(GunIsigi i) => MolaIsik.values[i.index];

  @override
  void dispose() {
    hizOlcer.removeListener(_olcumDegisti);
    _gorunum.removeListener(_gorunumDegisti);
    gorunumAyari.removeListener(_isigiGuncelleIstegi);
    dilAyari.removeListener(_dilDegisti);
    _isikZamanlayici?.cancel();
    for (final a in _hareketler) {
      unawaited(a.cancel());
    }
    widget.kamera._harita = null;
    super.dispose();
  }

  /// Logo solda, (i) sağda; ikisi de alt bandın hemen üstünde. Rota
  /// ekranında sağda düğmeler durduğu için (i) logonun yanına geçer.
  void _susleriYerlestir(mb.MapboxMap h) {
    unawaited(
      h.compass.updateSettings(
        mb.CompassSettings(marginTop: widget.pusulaPayi),
      ),
    );
    unawaited(
      h.logo.updateSettings(
        mb.LogoSettings(
          position: mb.OrnamentPosition.BOTTOM_LEFT,
          marginLeft: 14 + widget.solPay,
          marginBottom: widget.logoPayi,
        ),
      ),
    );
    unawaited(
      h.attribution.updateSettings(
        mb.AttributionSettings(
          // Göze batmasın diye soluk; Mapbox boyutunu değiştirmeye izin
          // vermiyor, yalnız rengi ve yeri ayarlanabiliyor.
          iconColor: etkinPalet.gunduz ? 0xB3092030 : 0x99FFFFFF,
          position: widget.atifSolda
              ? mb.OrnamentPosition.BOTTOM_LEFT
              : mb.OrnamentPosition.BOTTOM_RIGHT,
          marginLeft: widget.atifSolda ? 106 + widget.solPay : null,
          marginRight: 14,
          marginBottom: widget.logoPayi,
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(MapboxZemin eski) {
    super.didUpdateWidget(eski);
    final h = _harita;
    if (h != null &&
        (eski.logoPayi != widget.logoPayi ||
            eski.atifSolda != widget.atifSolda ||
            eski.solPay != widget.solPay ||
            eski.pusulaPayi != widget.pusulaPayi)) {
      _susleriYerlestir(h);
    }
    if (eski.gorunum != widget.gorunum) {
      (eski.gorunum ?? haritaGorunumuAyari).removeListener(_gorunumDegisti);
      _gorunum.addListener(_gorunumDegisti);
      _gorunumDegisti();
    }
    if (_stilHazir) unawaited(_icerigiGuncelle());
  }

  void _haritaKuruldu(mb.MapboxMap h) {
    _harita = h;
    widget.kamera._harita = h;
    // Parmakla kaydırma, yakınlaştırma, döndürme ve eğme: yol tarifinde
    // kamera kullanıcıyı izlemeyi bırakır.
    try {
      final g = h.gestures;
      for (final s in [
        g.pan.gestureEvents,
        g.zoom.gestureEvents,
        g.rotate.gestureEvents,
        g.pitch.gestureEvents,
      ]) {
        _hareketler.add(s.listen((_) => widget.elleOynatildi?.call()));
      }
    } catch (_) {
      // Hareket olayları yoksa takip yalnız nişangâhla değişmez; sorun değil.
    }
    unawaited(
      h.setCamera(
        mb.CameraOptions(
          center: _nokta(widget.baslangic),
          zoom: mapboxYakinligi(widget.yakinlik),
          pitch: MapboxKamera.egim(widget.yakinlik),
        ),
      ),
    );
    if (_olcum) _agirlariOlc();
    if (_gorunum.molaMi) unawaited(_stiliYukle(h));
    // Ölçek çubuğu ve pusula sade dursun; logo ve atıf Mapbox'ın şartı.
    unawaited(h.scaleBar.updateSettings(mb.ScaleBarSettings(enabled: false)));
    _susleriYerlestir(h);
    h.addInteraction(
      mb.TapInteraction(mb.FeaturesetDescriptor(layerId: _pinKatmani), (
        ozellik,
        _,
      ) {
        final id = ozellik.properties['id'];
        if (id is String) widget.pineDokunuldu(id);
      }),
      interactionID: 'mola-pin-dokunma',
    );
    // Pine dokunulduysa bu çağrılmaz. Çizgi ince olduğu için parmağın
    // yakınındaki yola burada değil ekranda bakılır.
    h.addInteraction(
      mb.TapInteraction.onMap((yer) {
        final k = yer.point.coordinates;
        widget.bosaDokunuldu?.call(LatLng(k.lat.toDouble(), k.lng.toDouble()));
      }),
      interactionID: 'mola-bos-dokunma',
    );
  }

  Future<void> _stilYuklendi(mb.StyleLoadedEventData _) async {
    final h = _harita;
    if (h == null) return;
    // Yeni stil eski resimleri, kaynakları ve seçili binaları taşımaz.
    _eklenenResimler.clear();
    _pinResimleri = {};
    _sonVeri.clear();
    _isik = null;
    _molaStili = false;
    try {
      _molaStili = (await h.getStyleJSON()).contains('mola:isik');
    } catch (_) {}
    if (_gorunum.molaMi != _molaStili) {
      // Seçilen görünüm henüz yüklenmedi (ör. Standard önce açıldı).
      // Yüklenemezse eldeki stil kurulur.
      if (await _stiliYukle(h)) return;
      _molaStili = !_gorunum.molaMi;
    }
    // Ekran kapandıysa zamanlayıcı ve katman kurulmaz.
    if (!mounted) return;
    if (_molaStili) {
      await _isigiGuncelle();
      if (!mounted) return;
      _isikZamanlayiciKur();
      await _katmanlariKur(h);
      _stilHazir = true;
      await _icerigiGuncelle();
      return;
    }
    // Sade harita: işletme adları gizli; sokak, semt, park, su ve
    // metro/tramvay durakları kalır. Işık günün saatine göre ayrıca kurulur.
    const ayarlar = <String, Object>{
      'showPointOfInterestLabels': false,
      'showTransitLabels': true,
      'showPlaceLabels': true,
      'showRoadLabels': true,
      'show3dObjects': true,
      // 3B ağaçlar haritayı yorar, yer bulmaya yaramaz; binalar ve Ayasofya
      // gibi simge yapılar kalır.
      'show3dTrees': false,
    };
    for (final a in ayarlar.entries) {
      try {
        await h.setStyleImportConfigProperty('basemap', a.key, a.value);
      } catch (_) {
        // Stilin bu ayarı yoksa harita yine çalışır.
      }
    }
    await _isigiGuncelle();
    _isikZamanlayiciKur();
    await _katmanlariKur(h);
    _stilHazir = true;
    await _icerigiGuncelle();
  }

  void _isikZamanlayiciKur() {
    _isikZamanlayici?.cancel();
    _isikZamanlayici = Timer.periodic(
      const Duration(minutes: 5),
      (_) => unawaited(_isigiGuncelle()),
    );
  }

  /// MOLA görünümünde ışık değişince stil yeniden yüklenmez; katmanların
  /// renkleri yeni ışığın paletine çekilir.
  Future<void> _molaIsiginiUygula(mb.MapboxMap h, GunIsigi isik) async {
    final stil = molaStili(_molaIsigi(isik), dilKodu: dilAyari.value.name);
    final katmanlar = [
      ...(stil['layers']! as List).cast<Map<String, Object>>(),
    ];
    for (final k in katmanlar) {
      final boya = k['paint'] as Map<String, Object>?;
      if (boya == null) continue;
      for (final b in boya.entries) {
        try {
          await h.setStyleLayerProperty(k['id']! as String, b.key, b.value);
        } catch (_) {}
      }
    }
  }

  /// Haritanın ışığını o anki saate ve yere göre ayarlar: şafak, gündüz,
  /// akşam ya da gece. Araç yollarının rengi de ışığa uyar.
  Future<void> _isigiGuncelle() async {
    final h = _harita;
    if (h == null) return;
    final yer = widget.kamera.merkez ?? widget.baslangic;
    final isik = gorunumAyari.haritaIsigi(widget.saat(), yer);
    if (isik == _isik) return;
    final ilk = _isik == null;
    _isik = isik;
    if (!ilk) _susleriYerlestir(h);
    if (_molaStili) {
      // İlk yüklemede stil zaten o ışıkla yazıldı.
      if (!ilk) await _molaIsiginiUygula(h, isik);
      return;
    }
    final ayarlar = <String, Object>{
      'lightPreset': isik.mapboxAdi,
      ...yolRenkleri(isik),
    };
    for (final a in ayarlar.entries) {
      try {
        await h.setStyleImportConfigProperty('basemap', a.key, a.value);
      } catch (_) {}
    }
  }

  Future<void> _katmanlariKur(mb.MapboxMap h) async {
    const bos = '{"type":"FeatureCollection","features":[]}';
    for (final k in [
      _sisKaynagi,
      _citDisiKaynagi,
      _citKaynagi,
      _cizgiKaynagi,
      _pinKaynagi,
      _isaretKaynagi,
    ]) {
      await h.addStyleSource(
        k,
        jsonEncode({
          'type': 'geojson',
          'data': jsonDecode(bos),
          // Pinler 7 km'lik büyük karolarda durur: harita kaydırılınca yeni
          // karo ve ona ait pin resimleri hazırlanmaz (1 Ocak 2027, kaydırınca
          // kasma). Mapbox da nokta kaynakları için 12 öneriyor; yer hatası
          // yarım metredir.
          if (k == _pinKaynagi) 'maxzoom': 12,
        }),
      );
    }
    // MOLA görünümünde "slot" yok: katmanlar yazıların altına, pinler en
    // üste eklenir.
    Future<void> katman(Map<String, Object> tarif) {
      if (!_molaStili) {
        // Standart görünümde "top" yuvası semt ve şehir adlarının altında
        // kalıyor; adlar pin fotoğraflarının üstünden geçiyordu (Müslüm'ün
        // ekran görüntüsü, 27 Aralık). Pinler yuvasız eklenir: her şeyin
        // üstünde durur, altında kalan adlar gizlenir.
        if (tarif['slot'] != 'top') {
          return h.addStyleLayer(jsonEncode(tarif), null);
        }
        final t = Map<String, Object>.of(tarif)..remove('slot');
        return h.addStyleLayer(jsonEncode(t), null);
      }
      final t = Map<String, Object>.of(tarif);
      final slot = t.remove('slot');
      return h.addStyleLayer(
        jsonEncode(t),
        slot == 'top' ? null : mb.LayerPosition(below: molaIlkYaziKatmani),
      );
    }

    // Yürüyen öncelikli yollar: yaya yolları ve patikalar açık altınla
    // çizilir, araç yollarının önüne geçer. MOLA görünümünde bu zaten
    // stilin içinde.
    if (!_molaStili) {
      try {
        await h.addStyleSource(
          _sokakKaynagi,
          jsonEncode({
            'type': 'vector',
            'url': 'mapbox://mapbox.mapbox-streets-v8',
          }),
        );
        await katman({
          'id': 'mola-yaya-yollari',
          'type': 'line',
          'source': _sokakKaynagi,
          'source-layer': 'road',
          'slot': 'middle',
          'minzoom': 13,
          'filter': [
            'match',
            ['get', 'class'],
            ['pedestrian', 'path'],
            true,
            false,
          ],
          'layout': {'line-cap': 'round', 'line-join': 'round'},
          'paint': {
            'line-color': '#E6C77A',
            'line-opacity': 0.5,
            'line-width': [
              'interpolate',
              ['exponential', 1.5],
              ['zoom'],
              13,
              0.8,
              18,
              4,
            ],
            'line-emissive-strength': 1,
          },
        });
      } catch (_) {
        // Sokak verisi gelmezse harita onsuz çalışır.
      }
    }
    // Keşfedilmemiş yerler hafif bir gölgenin altında; yürüdükçe açılır.
    // Açık renkli sis uzaktan haritayı puslu gösteriyordu (22 Aralık):
    // gölge artık koyu ve ince, şehir ölçeğinde hiç yok; yalnız sokak
    // ölçeğinde fark edilir. Sis üst üste üç tabakadır (bkz. sis.dart);
    // tabakaların koyuluğu toplanır.
    await katman({
      'id': 'mola-sis',
      'type': 'fill',
      'source': _sisKaynagi,
      'slot': 'middle',
      'paint': {
        'fill-color': '#03192A',
        'fill-opacity': [
          'interpolate',
          ['linear'],
          ['zoom'],
          14,
          0,
          15.5,
          0.035,
          17,
          0.05,
        ],
      },
    });
    // Çitin dışı yakında hafifçe kararır, içi aydınlık kalır. Uzaklaşınca
    // karartma kalkar; bütün şehir bir örtünün altında görünmesin.
    await katman({
      'id': 'mola-cit-disi',
      'type': 'fill',
      'source': _citDisiKaynagi,
      'slot': 'middle',
      'paint': {
        'fill-color': '#03192A',
        'fill-opacity': [
          'interpolate',
          ['linear'],
          ['zoom'],
          12.5,
          0,
          14,
          0.16,
          15.5,
          0.3,
        ],
      },
    });
    await katman({
      'id': 'mola-cit-ici',
      'type': 'fill',
      'source': _citKaynagi,
      'slot': 'middle',
      'paint': {
        'fill-color': '#3FC7A0',
        'fill-opacity': 0.06,
        'fill-emissive-strength': 1,
      },
    });
    await katman({
      'id': 'mola-cit-kenar',
      'type': 'line',
      'source': _citKaynagi,
      'slot': 'middle',
      'paint': {
        'line-color': '#F0B055',
        'line-opacity': 0.6,
        'line-width': 1.4,
        'line-emissive-strength': 1,
      },
    });
    const altin = '#F0B055';
    // Seçilmeyen yollar gri: gözün ilk gördüğü çizgi seçili yol olsun.
    const cizgiRengi = [
      'case',
      ['get', 'soluk'],
      '#8E97B8',
      altin,
    ];
    await katman({
      'id': 'mola-rota-duz',
      'type': 'line',
      'source': _cizgiKaynagi,
      'slot': 'middle',
      'filter': [
        '==',
        ['get', 'desen'],
        'duz',
      ],
      'layout': {'line-cap': 'round', 'line-join': 'round'},
      'paint': {
        'line-color': cizgiRengi,
        'line-width': [
          'case',
          ['get', 'soluk'],
          4,
          5,
        ],
        'line-emissive-strength': 1,
      },
    });
    await katman({
      'id': 'mola-rota-noktali',
      'type': 'line',
      'source': _cizgiKaynagi,
      'slot': 'middle',
      'filter': [
        '==',
        ['get', 'desen'],
        'noktali',
      ],
      'layout': {'line-cap': 'round', 'line-join': 'round'},
      'paint': {
        'line-color': cizgiRengi,
        'line-width': [
          'case',
          ['get', 'soluk'],
          4.5,
          6,
        ],
        'line-dasharray': [0, 1.8],
        'line-emissive-strength': 1,
      },
    });
    await katman({
      'id': 'mola-rota-kesik',
      'type': 'line',
      'source': _cizgiKaynagi,
      'slot': 'middle',
      'filter': [
        '==',
        ['get', 'desen'],
        'kesik',
      ],
      'paint': {
        'line-color': altin,
        'line-width': 4,
        'line-opacity': [
          'case',
          ['get', 'soluk'],
          0.45,
          1,
        ],
        'line-dasharray': [2.5, 2],
        'line-emissive-strength': 1,
      },
    });
    Map<String, Object> simgeler(String id, String kaynak) => {
      'id': id,
      'type': 'symbol',
      'source': kaynak,
      'slot': 'top',
      'layout': {
        'icon-image': ['get', 'gorsel'],
        // Yer pinleri alt uçlarıyla yere basar; tuvalet, şarj ve ulaşım
        // simgeleri ise noktanın tam üstüne ortalanır.
        'icon-anchor': [
          'case',
          [
            '==',
            [
              'slice',
              ['get', 'id'],
              0,
              7,
            ],
            'hizmet:',
          ],
          'center',
          'bottom',
        ],
        'icon-allow-overlap': true,
        // Pinler her zaman görünür; haritanın kendi yazılarından yalnız
        // pinin altında kalanlar gizlenir, gerisi kalır.
        'icon-ignore-placement': false,
        'symbol-sort-key': ['get', 'sira'],
        'symbol-z-order': 'source',
      },
      'paint': {'icon-emissive-strength': 1},
    };
    // Yol tarifinde yaklaşılan MOLA yeri parlar.
    await katman({
      'id': 'mola-yaklasma',
      'type': 'circle',
      'source': _pinKaynagi,
      'slot': 'middle',
      'filter': [
        '==',
        ['get', 'yakin'],
        true,
      ],
      'paint': {
        'circle-color': '#F2D27A',
        'circle-opacity': 0.45,
        'circle-blur': 0.9,
        'circle-pitch-alignment': 'map',
        'circle-radius': [
          'interpolate',
          ['exponential', 2],
          ['zoom'],
          14,
          20,
          18,
          110,
        ],
        'circle-stroke-color': '#F0B055',
        'circle-stroke-width': 2,
        'circle-stroke-opacity': 0.7,
        'circle-emissive-strength': 1,
      },
    });
    // Tarihî doku: tarihî yerlerin çevresine yumuşak altın bir ışık.
    await katman({
      'id': 'mola-tarihi-doku',
      'type': 'circle',
      'source': _pinKaynagi,
      'slot': 'middle',
      'filter': [
        '==',
        ['get', 'tarihi'],
        true,
      ],
      'paint': {
        'circle-color': '#F0B055',
        'circle-opacity': 0.2,
        'circle-blur': 1,
        'circle-pitch-alignment': 'map',
        'circle-radius': [
          'interpolate',
          ['exponential', 2],
          ['zoom'],
          12,
          8,
          18,
          160,
        ],
        'circle-emissive-strength': 1,
      },
    });
    // İlçe ve semt adları pinlerin altındaki ayrı katmandadır. Mapbox
    // yerleştirmeye en üst katmandan başlar: önce bütün pinler durur, sonra
    // adlardan yalnız boş yere sığanlar yazılır. Harita döndürülse de ad ne
    // başka bir ada ne bir pine biner (Müslüm, 2 Ocak 2027: "ortalık kaos").
    await katman({
      'id': 'mola-grup-adlari',
      'type': 'symbol',
      'source': _pinKaynagi,
      'slot': 'top',
      'filter': ['has', 'etiket'],
      'layout': {
        // Önemli grubun adı önce yer bulur.
        'symbol-sort-key': ['get', 'adSirasi'],
        'text-field': ['get', 'etiket'],
        // Önce pinin tam altı; yanı doluysa ad sağa ya da sola kayar.
        'text-variable-anchor': ['top', 'top-left', 'top-right'],
        'text-offset': [0, 0.35],
        'text-justify': 'auto',
        'text-size': 12,
        'text-max-width': 13,
        'text-font': _molaStili
            ? ['Noto Sans Regular']
            : ['DIN Pro Medium', 'Arial Unicode MS Regular'],
        'text-allow-overlap': false,
      },
      'paint': {
        'text-color': '#F3F5FA',
        'text-halo-color': '#03192A',
        'text-halo-width': 1.6,
        'text-emissive-strength': 1,
      },
    });
    final pinler = simgeler(_pinKatmani, _pinKaynagi);
    await katman({
      ...pinler,
      'paint': {
        ...(pinler['paint']! as Map<String, Object>),
        'icon-opacity': ['get', 'opaklik'],
      },
    });
    final isaret = simgeler('mola-isaretler', _isaretKaynagi);
    await katman({
      ...isaret,
      'layout': {
        ...(isaret['layout']! as Map<String, Object>),
        'icon-anchor': 'center',
      },
    });
  }

  /// Eksik resimlerden en çok [_resimTakimi] tanesini ekler; daha eksik
  /// varsa doğru döner.
  Future<bool> _resimleriEkle(mb.MapboxMap h, Set<String> onceler) async {
    final olcek = MediaQuery.devicePixelRatioOf(context);
    final eksik = [
      for (final g in widget.gorunumler.values)
        if (!_eklenenResimler.contains(g.anahtar)) g,
    ];
    // Konum işareti gibi tek işaretler önce gelir.
    final sirali = [
      for (final g in eksik)
        if (onceler.contains(g.anahtar)) g,
      for (final g in eksik)
        if (!onceler.contains(g.anahtar)) g,
    ];
    await Future.wait([
      for (final g in sirali.take(_resimTakimi))
        () async {
          // PNG'ye çevirip telefonda yeniden açmak haritayı bekletiyordu;
          // resim olduğu gibi verilir.
          final r = await g.pikseller(olcek);
          // Eklenemezse bir sonraki çizimde yeniden denenir.
          await h.addImage(
            g.anahtar,
            olcek,
            mb.StyleImage.rgba(width: r.en, height: r.boy, pixels: r.veri),
          );
          _eklenenResimler.add(g.anahtar);
        }(),
    ]);
    return sirali.length > _resimTakimi;
  }

  static const _resimTakimi = 24;

  /// Haritada tutulan en çok pin resmi. Resimler hiç silinmiyordu: şehirde
  /// gezdikçe bin resim birikip telefonun belleğini dolduruyordu (1 Ocak
  /// 2027 ölçümü).
  static const _enFazlaResim = 220;

  /// Haritada artık kullanılmayan en eski resimleri bırakır.
  Future<void> _eskiResimleriBirak(mb.MapboxMap h) async {
    final kullanilan = {
      ...widget.gorunumler.keys,
      ..._pinResimleri.values,
      for (final m in widget.icerik.isaretler) m.gorsel,
    };
    // Kullanılanlar sıranın sonuna geçer; baştakiler en uzun süredir
    // görülmeyenlerdir.
    final hazir = kullanilan.where(_eklenenResimler.contains).toList();
    _eklenenResimler
      ..removeAll(hazir)
      ..addAll(hazir);
    final fazla = _eklenenResimler.length - _enFazlaResim;
    if (fazla <= 0) return;
    for (final ad
        in _eklenenResimler
            .where((a) => !kullanilan.contains(a))
            .take(fazla)
            .toList()) {
      _eklenenResimler.remove(ad);
      await h.removeStyleImage(ad);
    }
  }

  /// Çizgilerin yazılmış hâli; uzun yol her yenilemede baştan yazılmaz.
  final _cizgiVerisi = Bellek<String>();

  /// Her pinin haritada en son görünen resmi.
  var _pinResimleri = <String, String>{};

  /// Kaynaklara en son gönderilen veri. Ekran her yenilendiğinde aynı
  /// veriyi yeniden göndermek haritayı yoruyordu (22 Aralık, kasma);
  /// yalnız değişen kaynak gönderilir.
  final _sonVeri = <String, String>{};
  bool _guncelleniyor = false;
  bool _yineGuncelle = false;

  Future<void> _gonder(mb.MapboxMap h, String kaynak, String veri) async {
    if (_sonVeri[kaynak] == veri) return;
    await h.setStyleSourceProperty(kaynak, 'data', veri);
    _sonVeri[kaynak] = veri;
  }

  Future<void> _icerigiGuncelle() async {
    final h = _harita;
    if (h == null || !mounted) return;
    // Bir güncelleme sürerken yenisi gelirse araya girmez; biten
    // güncellemeden sonra en son içerikle bir kez daha çalışır.
    if (_guncelleniyor) {
      _yineGuncelle = true;
      return;
    }
    _guncelleniyor = true;
    try {
      do {
        _yineGuncelle = false;
        final i = widget.icerik;
        // Çizgi resim beklemez; pinler takım takım, hazır oldukça gelir.
        await _gonder(
          h,
          _cizgiKaynagi,
          _cizgiVerisi.al([
            for (final c in i.cizgiler) ...[c.noktalar, c.desen, c.soluk],
          ], i.cizgilerGeoJson),
        );
        var eksikVar = true;
        while (eksikVar && mounted) {
          eksikVar = await _resimleriEkle(h, {
            for (final m in i.isaretler) m.gorsel,
          });
          final pinler = i.hazirPinler(
            _eklenenResimler.contains,
            _pinResimleri,
          );
          await _gonder(h, _isaretKaynagi, i.isaretlerGeoJson());
          await _gonder(h, _pinKaynagi, i.pinlerGeoJson(pinler));
          _pinResimleri = {for (final p in pinler) p.id: p.gorsel};
          hizOlcer.pin = pinler.length;
          // Ekran bu arada değiştiyse eski içeriğin kalanı çizilmez.
          if (_yineGuncelle) break;
        }
        await _gonder(h, _citKaynagi, i.citGeoJson());
        await _gonder(h, _sisKaynagi, i.sisGeoJson());
        await _gonder(h, _citDisiKaynagi, i.citDisiGeoJson());
        if (!_yineGuncelle) await _eskiResimleriBirak(h);
      } while (_yineGuncelle && mounted);
    } catch (_) {
      // Stil yeniden yüklenirken gelen güncelleme atlanır; sonraki çizim
      // tamamlar.
      _sonVeri.clear();
    } finally {
      _guncelleniyor = false;
    }
  }

  bool _olcum = hizOlcer.acik;

  void _olcumDegisti() {
    if (_olcum == hizOlcer.acik) return;
    setState(() => _olcum = hizOlcer.acik);
    _agirlariOlc();
  }

  /// Hız ölçer açıkken Mapbox saniyede bir en yavaş katmanları söyler;
  /// kasmanın nedeni tahminle değil adıyla bulunur.
  void _agirlariOlc() {
    final h = _harita;
    if (h == null) return;
    try {
      if (!_olcum) {
        // ignore: experimental_member_use
        h.stopPerformanceStatisticsCollection();
        return;
      }
      // ignore: experimental_member_use
      h.startPerformanceStatisticsCollection(
        mb.PerformanceStatisticsOptions(
          samplerOptions: [mb.PerformanceSamplerOptions.PER_FRAME],
          samplingDurationMillis: 1000,
        ),
        _AgirKatmanlar(),
      );
    } catch (_) {
      // Ölçüm yoksa yalnız kare sayısı yazar.
    }
  }

  /// Telefon haritayı Android'in kendi katmanlarıyla birleştirebiliyor mu
  /// (Android 14 ve üstü, Vulkan)? Yanıt gelene kadar boş.
  bool? _hafifKatman = defaultTargetPlatform == TargetPlatform.android
      ? null
      : true;

  /// Haritanın ekrana nasıl bağlanacağını seçer.
  ///
  /// Mapbox'ın varsayılanı (HC) Flutter'ın çizim işini Android'in ana
  /// iş parçacığına taşır: harita açıkken bütün uygulama ağırlaşır, sakin
  /// yerde de kasar (Müslüm, 1 Ocak 2027). Android 14 ve üstünde
  /// AndroidManifest'teki EnableHcpp bunu çözer; daha eski telefonda harita
  /// doku olarak çizilir (TLHC). İkisinde de iş parçacıkları ayrı kalır.
  Future<void> _baglamayiSec() async {
    if (_hafifKatman != null) return;
    var destekli = false;
    try {
      destekli = await HybridAndroidViewController.checkIfSupported();
    } catch (_) {
      // Sorulamadıysa doku yolu her telefonda çalışır.
    }
    hizOlcer.baglama = destekli ? 1 : 2;
    if (mounted) setState(() => _hafifKatman = destekli);
  }

  @override
  Widget build(BuildContext context) {
    final hafif = _hafifKatman;
    if (hafif == null) return ColoredBox(color: MolaRenk.zemin);
    return mb.MapWidget(
      key: const ValueKey('mapbox-harita'),
      androidHostingMode: hafif
          // ignore: experimental_member_use
          ? mb.AndroidPlatformViewHostingMode.HC
          // ignore: experimental_member_use
          : mb.AndroidPlatformViewHostingMode.TLHC_HC,
      textureView: hafif ? null : true,
      styleUri: mb.MapboxStyles.STANDARD,
      onMapCreated: _haritaKuruldu,
      onStyleLoadedListener: _stilYuklendi,
      onCameraChangeListener: (olay) {
        final c = olay.cameraState.center.coordinates;
        final merkez = LatLng(c.lat.toDouble(), c.lng.toDouble());
        final yakinlik = uygulamaYakinligi(olay.cameraState.zoom);
        final b = olay.cameraState.padding;
        widget.kamera
          .._merkez = merkez
          .._yakinlik = yakinlik
          .._yon = olay.cameraState.bearing
          .._egim = olay.cameraState.pitch
          .._kayma = (b.top - b.bottom) / 2;
        widget.kameraDegisti(merkez, yakinlik);
      },
      // Ölçer kapalıyken Mapbox her kare için haber göndermez.
      onRenderFrameFinishedListener: !_olcum
          ? null
          : (k) => hizOlcer.kareBitti(
              k.timeInterval.begin.microsecondsSinceEpoch,
              k.timeInterval.end.microsecondsSinceEpoch,
            ),
    );
  }
}
