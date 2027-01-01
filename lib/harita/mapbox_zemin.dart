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
import 'bina_hafizasi.dart';
import 'gun_isigi.dart';
import 'harita_gorunumu.dart';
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
    this.altinBinalar = const [],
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

  /// Binası altın renkte vurgulanacak MOLA yerleri.
  final List<AltinBina> altinBinalar;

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

/// Adından büyük bir yapı olduğu anlaşılan yer: kale, sur, hisar, saray,
/// külliye, bedesten, çarşı, han. Bunların binası birkaç parçadan oluşur.
/// Kelime sınırı Türkçe harflerle (Dart'ta \b "ı"yı harf saymaz): "Surları"
/// yakalanır, "Hanım" ya da "Kalealtı" yakalanmaz (Gemini raporu).
bool buyukYapiMi(String ad) => _buyukYapi.hasMatch(ad.toLowerCase());

const _harf = 'a-zçğıöşüâîû';
final _buyukYapi = RegExp(
  '(?<![$_harf])(kale(si)?|sur(lar[ıi]|u)?|hisar[ıi]?|saray[ıi]?|'
  'külliye(si)?|bedesten[ıi]?|kervansaray[ıi]?|han[ıi]?|kastel[ıi]?|'
  'kışla(sı)?)(?![$_harf])|çarşı',
);

/// Binası altına boyanacak yer. [genis] kale, sur, saray gibi büyük
/// yapılardır; bunlarda çevredeki birkaç bina parçası birlikte boyanır.
class AltinBina {
  const AltinBina(this.konum, {this.genis = false});
  final LatLng konum;
  final bool genis;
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

  LatLng? get merkez => _merkez;
  double? get yakinlik => _yakinlik;

  /// 3B görünümde eğim; çok uzaktan bakarken düzleşir.
  static double egim(double uygulamaYakinlik) =>
      uygulamaYakinlik >= 15 ? 50 : (uygulamaYakinlik >= 13 ? 30 : 0);

  Future<void> tasi(LatLng nokta, double yakinlik) async {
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
      _sure(600),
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

  /// Noktaları [bosluk] dışında kalan haritaya sığdırır; yeni yakınlığı
  /// döner. [egik] ise harita yaklaşınca alışılan 3B eğimini alır.
  Future<double?> sigdir(
    List<LatLng> noktalar,
    EdgeInsets bosluk, {
    double enFazla = 17,
    bool egik = false,
  }) async {
    final h = _harita;
    if (h == null || noktalar.isEmpty) return null;
    var kamera = await h.cameraForCoordinatesPadding(
      [for (final p in noktalar) _nokta(p)],
      // Yol tarifinden kalmış kamera boşluğu hesaba karışmasın.
      mb.CameraOptions(
        pitch: 0,
        bearing: 0,
        padding: mb.MbxEdgeInsets(top: 0, left: 0, bottom: 0, right: 0),
      ),
      mb.MbxEdgeInsets(
        top: bosluk.top,
        left: bosluk.left,
        bottom: bosluk.bottom,
        right: bosluk.right,
      ),
      mapboxYakinligi(enFazla),
      null,
    );
    final z = kamera.zoom == null ? null : uygulamaYakinligi(kamera.zoom!);
    if (egik && z != null) {
      kamera = mb.CameraOptions(
        center: kamera.center,
        zoom: kamera.zoom,
        padding: kamera.padding,
        bearing: 0,
        pitch: egim(z),
      );
    }
    await h.easeTo(kamera, _sure(700));
    return z;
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
const _altinBinaKaynagi = 'mola-altin-bina';

class _MapboxZeminState extends State<MapboxZemin> {
  mb.MapboxMap? _harita;
  bool _stilHazir = false;
  final _eklenenResimler = <String>{};
  Timer? _binaZamanlayici;
  Timer? _isikZamanlayici;
  GunIsigi? _isik;
  final _hareketler = <StreamSubscription<Object?>>[];
  final _altinBinalar = BinaHafizasi<mb.FeaturesetFeature>(
    (b) => '${b.id?.id}',
  );
  int _binaTuru = 0;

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
    _binaZamanlayici?.cancel();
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
  }

  Future<void> _stilYuklendi(mb.StyleLoadedEventData _) async {
    final h = _harita;
    if (h == null) return;
    // Yeni stil eski resimleri, kaynakları ve seçili binaları taşımaz.
    _eklenenResimler.clear();
    _pinResimleri = {};
    _sonVeri.clear();
    _altinBinalar.temizle();
    _binaTuru++; // Süren boyama turu eski stilin binalarını taşır.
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
      _binalariVurgula();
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
      'colorBuildingSelect': '#F0B055',
      'colorBuildingHighlight': '#F0B055',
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
    _binalariVurgula();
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
      altinBinaKatmani(_molaIsigi(isik), _altinBinaKaynagi),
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
        jsonEncode({'type': 'geojson', 'data': jsonDecode(bos)}),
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

    if (_molaStili) {
      await h.addStyleSource(
        _altinBinaKaynagi,
        jsonEncode({'type': 'geojson', 'data': jsonDecode(bos)}),
      );
      await katman(
        altinBinaKatmani(_molaIsigi(_isik ?? GunIsigi.gece), _altinBinaKaynagi),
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
    // ölçeğinde fark edilir.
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
          0.1,
          17,
          0.14,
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
        // pinin ya da grup adının altında kalanlar gizlenir, gerisi kalır.
        'icon-ignore-placement': false,
        'text-field': [
          'coalesce',
          ['get', 'etiket'],
          '',
        ],
        'text-anchor': 'top',
        'text-offset': [0, 0.35],
        'text-size': 12,
        'text-font': _molaStili
            ? ['Noto Sans Regular']
            : ['DIN Pro Medium', 'Arial Unicode MS Regular'],
        'text-optional': true,
        'text-allow-overlap': false,
        'symbol-sort-key': ['get', 'sira'],
        'symbol-z-order': 'source',
      },
      'paint': {
        'icon-emissive-strength': 1,
        'text-color': '#F3F5FA',
        'text-halo-color': '#03192A',
        'text-halo-width': 1.6,
        'text-emissive-strength': 1,
      },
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
    final pinler = simgeler(_pinKatmani, _pinKaynagi);
    await katman({
      ...pinler,
      // Grup adının açık rengi ve koyu halesi de korunur; yalnız opaklık
      // eklenir (önceden bütün boya değişip yazı siyah kalıyordu).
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
          final png = await g.png(olcek);
          // Eklenemezse bir sonraki çizimde yeniden denenir.
          await h.addImage(g.anahtar, olcek, mb.StyleImage.bytes(png));
          _eklenenResimler.add(g.anahtar);
        }(),
    ]);
    return sirali.length > _resimTakimi;
  }

  static const _resimTakimi = 12;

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
          // Ekran bu arada değiştiyse eski içeriğin kalanı çizilmez.
          if (_yineGuncelle) break;
        }
        await _gonder(h, _citKaynagi, i.citGeoJson());
        await _gonder(h, _sisKaynagi, i.sisGeoJson());
        await _gonder(h, _citDisiKaynagi, i.citDisiGeoJson());
      } while (_yineGuncelle && mounted);
    } catch (_) {
      // Stil yeniden yüklenirken gelen güncelleme atlanır; sonraki çizim
      // tamamlar.
      _sonVeri.clear();
    } finally {
      _guncelleniyor = false;
    }
  }

  bool _boyaniyor = false;
  bool _yineBoya = false;

  /// Görünen MOLA yerlerinin binalarını altın renge boyar; harita durunca
  /// çalışır. Boyamanın kendisi de haritayı yeniden çizdirip "durdu" haberi
  /// doğurur: süren turun üstüne yenisi başlamaz, tur bitince eksik kalan
  /// var mı diye bir kez daha bakılır.
  void _binalariVurgula() {
    _binaZamanlayici?.cancel();
    _binaZamanlayici = Timer(const Duration(milliseconds: 400), () async {
      if (_boyaniyor) {
        _yineBoya = true;
        return;
      }
      _boyaniyor = true;
      try {
        await _binalariBoya(_binaTuru);
      } finally {
        _boyaniyor = false;
        if (_yineBoya && mounted) {
          _yineBoya = false;
          _binalariVurgula();
        }
      }
    });
  }

  Future<void> _binalariBoya(int tur) async {
    final h = _harita;
    if (h == null || !_stilHazir || !mounted) return;
    if (_molaStili) return _molaBinalariniBoya(h, tur);
    try {
      // Binalar uzaktan zaten seçilmiyor; şehir ölçeğinde sorgu yapılmaz.
      final kamera = await h.getCameraState();
      if (kamera.zoom < 14.5) return;
      for (final b in _altinBinalar.yalnizBunlarKalsin({
        for (final y in widget.altinBinalar) y.konum,
      })) {
        await _boyayiSil(h, b);
      }
      // Yalnız binası henüz bilinmeyen yerler sorulur; hepsi biliniyorsa
      // haritaya hiç dokunulmaz.
      final sorulacak = [
        for (final y in widget.altinBinalar)
          if (_altinBinalar.sorulsunMu(y.konum, kamera.zoom)) y,
      ];
      if (sorulacak.isEmpty) return;
      final binalar = mb.StandardBuildings();
      // Ekranın ortasına yakın yerler önce boyanır; çok yer görünürken
      // sınır yüzünden kenardakiler kalır, ortadakiler değil.
      final boyut = await h.getSize();
      final adaylar = await _ekrandakiBinalar(h, kamera, boyut, sorulacak);
      for (final (yer, p, _) in adaylar.take(40)) {
        // Harita yeniden kıpırdadıysa bu tur bırakılır; durunca kaldığı
        // yerden sürer. Eski sorgular kaydırmayı yavaşlatmasın.
        if (tur != _binaTuru || !mounted) return;
        final bulunan = await _binaBul(h, binalar, p, genis: yer.genis);
        // Harita sorgu sırasında kaydıysa nokta başka binaya denk gelmiş
        // olabilir; sonuç saklanmaz.
        if (tur != _binaTuru || !mounted) return;
        final (:boya, :sil) = _altinBinalar.kaydet(
          yer.konum,
          kamera.zoom,
          bulunan,
        );
        for (final b in sil) {
          await _boyayiSil(h, b);
        }
        for (final b in boya) {
          await h.setFeatureStateForFeaturesetFeature(
            b,
            mb.StandardBuildingsState(select: true),
          );
        }
      }
    } catch (_) {
      // Bina vurgusu süs; olmazsa harita yine çalışır.
    }
  }

  Future<void> _boyayiSil(mb.MapboxMap h, mb.FeaturesetFeature b) =>
      h.removeFeatureStateForFeaturesetFeature(feature: b, stateKey: 'select');

  /// Ekranda görünen altın bina adayları, ekranın ortasına yakın olan önce.
  /// Kameranın çevresindeki yerler tek bir istekle ekran konumuna çevrilir;
  /// her yer için ayrı istek kaydırmayı yavaşlatıyordu (Gemini raporu).
  Future<List<(AltinBina, mb.ScreenCoordinate, double)>> _ekrandakiBinalar(
    mb.MapboxMap h,
    mb.CameraState kamera,
    mb.Size boyut,
    List<AltinBina> yerler,
  ) async {
    final merkez = LatLng(
      kamera.center.coordinates.lat.toDouble(),
      kamera.center.coordinates.lng.toDouble(),
    );
    // 14,5 yakınlıkta ekran birkaç kilometreyi geçmez.
    const mesafe = Distance();
    final yakinlar = [
      for (final y in yerler)
        if (mesafe(merkez, y.konum) < 4000) y,
    ];
    if (yakinlar.isEmpty) return const [];
    final noktalar = await h.pixelsForCoordinates([
      for (final y in yakinlar) _nokta(y.konum),
    ]);
    final orta = (boyut.width / 2, boyut.height / 2);
    final adaylar = <(AltinBina, mb.ScreenCoordinate, double)>[];
    for (var i = 0; i < yakinlar.length && i < noktalar.length; i++) {
      final p = noktalar[i];
      if (p.x < 0 || p.y < 0 || p.x > boyut.width || p.y > boyut.height) {
        continue;
      }
      final dx = p.x - orta.$1, dy = p.y - orta.$2;
      adaylar.add((yakinlar[i], p, dx * dx + dy * dy));
    }
    adaylar.sort((a, b) => a.$3.compareTo(b.$3));
    return adaylar;
  }

  /// MOLA görünümünde altın binalar: yerin altındaki 3B binaların şekli
  /// haritadan sorgulanır ve ayrı bir katmanda altın renkte çizilir.
  /// Hiçbir harita motoruna özgü "seçili bina" özelliği gerekmez.
  Future<void> _molaBinalariniBoya(mb.MapboxMap h, int tur) async {
    try {
      final kamera = await h.getCameraState();
      final ozellikler = <Map<String, Object?>>[];
      if (kamera.zoom >= 14.5) {
        final boyut = await h.getSize();
        final adaylar = await _ekrandakiBinalar(
          h,
          kamera,
          boyut,
          widget.altinBinalar,
        );
        final secenek = mb.RenderedQueryOptions(layerIds: [molaBinaKatmani]);
        final tutulan = <String>{};
        for (final (yer, p, _) in adaylar.take(40)) {
          if (tur != _binaTuru || !mounted) return;
          for (final yaricap
              in yer.genis ? const [28.0, 56.0] : const [6.0, 18.0]) {
            final bulunan = await h.queryRenderedFeatures(
              mb.RenderedQueryGeometry.fromScreenBox(
                mb.ScreenBox(
                  min: mb.ScreenCoordinate(x: p.x - yaricap, y: p.y - yaricap),
                  max: mb.ScreenCoordinate(x: p.x + yaricap, y: p.y + yaricap),
                ),
              ),
              secenek,
            );
            final yeni = [
              for (final b in bulunan)
                if (b != null) b.queriedFeature.feature,
            ];
            if (yeni.isEmpty) continue;
            for (final o in yeni.take(yer.genis ? 6 : 1)) {
              final anahtar = jsonEncode(o['geometry']);
              if (!tutulan.add(anahtar)) continue;
              ozellikler.add({
                'type': 'Feature',
                'geometry': o['geometry'],
                'properties': o['properties'] ?? const {},
              });
            }
            break;
          }
        }
      }
      if (tur != _binaTuru || !mounted) return;
      await _gonder(
        h,
        _altinBinaKaynagi,
        jsonEncode({'type': 'FeatureCollection', 'features': ozellikler}),
      );
    } catch (_) {
      // Bina vurgusu süs; olmazsa harita yine çalışır.
    }
  }

  /// Pinin altındaki binayı bulur. Pin binanın avlusuna, sur içine ya da
  /// kaldırıma düştüyse çevresine bakılır: önce dar, sonra biraz daha geniş
  /// bir kutu. Kale, sur, saray gibi büyük yapılarda birkaç parça birden
  /// boyanır, çünkü tek bir parça yapıyı göstermez.
  Future<List<mb.FeaturesetFeature>> _binaBul(
    mb.MapboxMap h,
    mb.FeaturesetDescriptor binalar,
    mb.ScreenCoordinate p, {
    required bool genis,
  }) async {
    final nokta = await h.queryRenderedFeaturesForFeatureset(
      featureset: binalar,
      geometry: mb.RenderedQueryGeometry.fromScreenCoordinate(p),
    );
    if (nokta.isNotEmpty && !genis) return nokta.take(1).toList();
    for (final yaricap in genis ? const [28.0, 56.0] : const [16.0, 32.0]) {
      final kutu = await h.queryRenderedFeaturesForFeatureset(
        featureset: binalar,
        geometry: mb.RenderedQueryGeometry.fromScreenBox(
          mb.ScreenBox(
            min: mb.ScreenCoordinate(x: p.x - yaricap, y: p.y - yaricap),
            max: mb.ScreenCoordinate(x: p.x + yaricap, y: p.y + yaricap),
          ),
        ),
      );
      if (kutu.isNotEmpty) {
        return [...nokta, ...kutu].take(genis ? 6 : 1).toList();
      }
    }
    return nokta.take(1).toList();
  }

  bool _olcum = hizOlcer.acik;

  void _olcumDegisti() {
    if (_olcum != hizOlcer.acik) setState(() => _olcum = hizOlcer.acik);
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
        widget.kamera._merkez = merkez;
        widget.kamera._yakinlik = yakinlik;
        widget.kameraDegisti(merkez, yakinlik);
        // Kamera kıpırdayınca süren altın boyama turu bırakılır.
        _binaTuru++;
      },
      onMapIdleListener: (_) => _binalariVurgula(),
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
