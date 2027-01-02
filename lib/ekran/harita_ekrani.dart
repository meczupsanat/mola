import 'dart:math' as math;

import 'goster_karti.dart';
import 'sehir_ekrani.dart';
import '../durum/sehrin_nabzi.dart';
import '../model/anlik_not.dart';
import '../model/calisma_saatleri.dart';
import '../servis/kac_dakikam.dart';
import '../servis/saat.dart';
import '../veri/hazir_rotalar.dart';

import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../durum/paylasilan_rota_takibi.dart';
import '../durum/listelerim.dart';
import '../durum/arama_kontrol.dart';
import '../durum/konum_kontrol.dart';
import '../durum/dinlenme.dart';
import '../durum/hareketsizlik_puani.dart';
import '../durum/rota_kontrol.dart';
import '../durum/mola_hissi.dart';
import '../durum/seri.dart';
import '../veri/ozel_gunler.dart';
import '../durum/susma.dart';
import '../durum/rotam_yuruyusu.dart';
import '../harita/gorunen_alan.dart';
import '../harita/harita_icerigi.dart';
import '../harita/kamera_boslugu.dart';
import '../harita/mapbox_zemin.dart';
import '../harita/pin_resmi.dart';
import '../durum/puan_esitleyici.dart';
import '../durum/ziyaret_sayaci.dart';
import '../durum/degerlendirmeler.dart';
import '../servis/gosteriler.dart';
import '../model/ziyaretci_puani.dart';
import '../durum/puanlar.dart';
import '../durum/test_notlari.dart';
import '../model/hizmet.dart';
import '../servis/aydinlatma_verisi.dart';
import '../servis/guvenlik.dart';
import '../harita/gun_isigi.dart';
import '../model/mekan.dart';
import '../model/pilot_bolge.dart';
import '../servis/bildirim.dart';
import '../servis/harita_devri.dart';
import '../servis/harita_kaynagi.dart';
import '../servis/hareket.dart';
import '../servis/hareket_algilayici.dart';
import '../servis/alerjen.dart';
import '../servis/hava.dart';
import 'hassasiyetlerim.dart';
import '../servis/karsilama.dart';
import '../servis/konum_kaynagi.dart';
import '../servis/kumeleme.dart';
import '../servis/pin_fotolari.dart';
import '../servis/ors_yol.dart' show YolZemini;
import '../servis/yokus.dart';
import '../veri/hizmet_noktalari.dart';
import '../veri/sarj_noktalari.dart';
import '../veri/sarj_noktalari_istanbul.dart';
import '../veri/semtler.dart';
import '../veri/yemek_turleri.dart';
import '../servis/hiz_olcer.dart';
import '../servis/foto_servisi.dart';
import '../servis/mesafe.dart';
import '../servis/sesli_tetik.dart';
import '../servis/yol_sade.dart';
import '../servis/yol_secenekleri.dart';
import '../servis/yol_servisi.dart';
import '../durum/gorunum.dart';
import '../tema.dart';
import '../veri/pilot_bolgeler.dart';
import 'alt_bant.dart';
import 'anlik_notlar.dart' show yerNotuMetresi;
import 'anlik_balon.dart';
import 'rotalarim.dart';
import 'sehrin_nabzi_kuresi.dart';
import 'bilesenler.dart';
import 'mekan_paneli.dart';
import 'puanlarim.dart';
import 'sesli_kapsul.dart';
import '../harita/cevrimdisi_harita.dart';
import '../servis/kesif_izi.dart';
import '../servis/seslendirici.dart';
import '../servis/titresim.dart';
import '../servis/suruklen.dart';
import '../servis/yol_tarifi.dart';
import 'hatira_karti.dart';
import 'tanitim.dart';
import 'kuculen_bilgi.dart';
import 'dinlenen_cubugu.dart';
import '../durum/calan_hikaye.dart';
import 'test_ekranlari.dart';
import '../dil.dart';
import '../model/damga.dart';
import '../model/yil_ozeti.dart';
import '../servis/sunucu.dart';
import 'onay_ekrani.dart';
import 'panel.dart';

export '../durum/arama_kontrol.dart' show aramaBicimi;
export '../durum/rota_kontrol.dart' show RotaHedefi;

part 'harita_hava.dart';
part 'harita_listeleri.dart';
part 'harita_panelleri.dart';

part 'harita_kartlari.dart';
part 'harita_seritleri.dart';
part 'harita_cevre.dart';
part 'harita_rota.dart';
part 'rota_paneli.dart';
part 'harita_yolculuk.dart';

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
  tumu('Tümü', null, 'All'),
  miras('Miras', MekanTuru.tarihiAlan, 'Heritage'),
  muze('Müze', MekanTuru.muze, 'Museums'),
  mola('Yeme içme', MekanTuru.molaNoktasi, 'Food and drink'),
  doga('Doğa', MekanTuru.dogaAlani, 'Nature'),
  manzara('Manzara', MekanTuru.seyirNoktasi, 'Views'),
  sanat('Sanat', MekanTuru.sanatSahne, 'Arts'),
  carsi('Çarşı', MekanTuru.carsiPazar, 'Bazaars'),
  zanaat('Zanaat', MekanTuru.zanaatAtolyesi, 'Crafts'),
  ulasim('Ulaşım', null, 'Transport', HizmetTuru.ulasim),
  sarj('Akülü sandalye şarjı', null, 'Wheelchair charging', HizmetTuru.sarj),
  tuvalet('Tuvalet', null, 'Toilets', HizmetTuru.tuvalet);

  const Kategori(this._etiket, this.tur, this._etiketEn, [this.hizmet]);
  final String _etiket;
  final String _etiketEn;
  String get etiket => dil(_etiket, _etiketEn);
  final MekanTuru? tur;

  /// Ulaşım, şarj ya da tuvalet çipi; seçilince yalnız o noktalar görünür.
  final HizmetTuru? hizmet;
}

IconData hizmetIkonu(HizmetTuru t) => switch (t) {
  HizmetTuru.ulasim => Icons.directions_bus_outlined,
  HizmetTuru.sarj => Icons.electric_bolt,
  HizmetTuru.tuvalet => Icons.wc,
};

/// Noktanın kendi simgesi: havalimanında uçak, minibüs durağında minibüs
/// (Müslüm, 31 Aralık 2026: "Havalimanında otobüs ikonu var").
IconData hizmetSimgesi(HizmetNoktasi h) => switch (h.alt) {
  'havalimani' => Icons.flight,
  'minibus' => Icons.airport_shuttle_outlined,
  _ => hizmetIkonu(h.tur),
};

Color hizmetRengi(HizmetTuru t) => switch (t) {
  HizmetTuru.ulasim => MolaRenk.gok,
  HizmetTuru.sarj => MolaRenk.zumrut,
  HizmetTuru.tuvalet => MolaRenk.metinIkincil,
};

/// Başka uygulamayla gidilen hedefe bu kadar yaklaşınca haber verilir.
const double varisMesafesi = 200;

/// Bu kadar süre yerinden kalkmayan kullanıcının konumu seyrek okunur.
const Duration tasarrufEsigi = Duration(minutes: 5);

/// Bu kadar süre kıpırdamayan kullanıcının GPS'i tamamen kapanır; hareket
/// sensörü yürümeyi anlayınca açılır (bekleme modu, 19 Aralık 2026).
const Duration beklemeEsigi = Duration(minutes: 10);

/// Varınca çevrede MOLA yeri aranan ve çitin açıldığı mesafe.
const double varisCevresi = 1000;

/// Bundan hızlı adımlar (araç, konum sıçraması) yürüyüş puanı getirmez;
/// yaklaşık 9 km/sa.
const double yuruyusHizSiniri = 2.5;

/// İki konum arası bundan uzunsa hız ölçülemez sayılır; o parça yürüyüşe
/// eklenmez (uzun bekleyişten sonra araçla gidilen yol yürüyüş sayılmasın).
const double adimAraligiSiniri = 120;

/// Öneri verildikten sonra gezip dönmek için tanınan süre.
const oneriGecerliligi = Duration(hours: 4);

/// Rotam'daki bir durağa bu kadar yaklaşınca durak tamamlanmış sayılır.
const double durakMesafesi = 50;

class HaritaEkrani extends StatefulWidget {
  const HaritaEkrani({
    super.key,
    required this.mekanlar,
    required this.konumKaynagi,
    required this.listelerim,
    this.bolgeler,
    this.bildirimci,
    this.haberGunlugu,
    this.saat,
    this.karoGoster = true,
    this.canli = true,
    this.yolServisi,
    this.yukseklikServisi,
    this.hizmetler = const [
      ...hizmetNoktalari,
      ...sarjNoktalari,
      ...istanbulSarjNoktalari,
    ],
    AydinlatmaVerisi? aydinlatma,
    this.haritaDevri,
    this.puanlar,
    this.esitleyici,
    this.seri,
    this.molaHisleri,
    this.testNotlari,
    this.paylas,
    this.resimPaylas,
    this.tanitimVar = false,
    this.karsilama,
    this.havaServisi,
    this.seslendirici,
    this.kesifIzi,
    this.cevrimdisi,
    this.hareketAlgilayici,
    this.susmaDeposu,
    // ignore: prefer_initializing_formals
  }) : _aydinlatma = aydinlatma;

  /// "1 saat sus" ve "Bugün sus" kaydı; yoksa yalnız bellekte tutulur.
  final SusmaDeposu? susmaDeposu;

  /// Bekleme modunda GPS kapalıyken yürümeyi anlayan sensör; yoksa
  /// bekleme modu kapalıdır ve konum GPS'le seyrek okunmaya devam eder.
  final HareketAlgilayici? hareketAlgilayici;

  /// Şehir haritalarını telefona indirme; boşsa (web) şehir sayfasında
  /// çıkmaz.
  final CevrimdisiHarita? cevrimdisi;

  /// Yol tarifini sesli söyler; boşsa tarif yalnız yazılı olur.
  final Seslendirici? seslendirici;

  /// Yürünen yerlerin kaydı; haritanın sisi bununla açılır. Boşsa bellekte
  /// tutulur.
  final KesifIzi? kesifIzi;

  /// Radar karşılaması ve müdavim hatırlatıcısı; boşsa bellekte tutulur.
  final Karsilama? karsilama;

  /// Hava tahmini; yoksa hava notları ve önerileri kapalı.
  final HavaServisi? havaServisi;

  /// Geri bildirim ve masa kalkış ölçümü; boşsa ekran kendi notlarını tutar.
  final TestNotlari? testNotlari;

  /// Test notlarını göndermek için.
  final Paylasici? paylas;

  /// Hatıra kartının resmini paylaşır; boşsa telefonun paylaş menüsü.
  final ResimPaylasici? resimPaylas;

  /// Menüde "MOLA nedir?" görünsün mü.
  final bool tanitimVar;

  /// Yürüyüş ve keşif puanı; boşsa ekran kendi (kaydedilmeyen) sayacını tutar.
  final Puanlar? puanlar;

  /// Sunucuyla eşitleme; sunucu yoksa null.
  final PuanEsitleyici? esitleyici;

  /// Haftalık seri ve gün sonu özeti; boşsa ekran kendi sayacını tutar.
  final Seri? seri;

  /// "Bu mola nasıl geldi?" cevapları; boşsa ekran kendi (kaydedilmeyen)
  /// listesini tutar.
  final MolaHisleri? molaHisleri;

  /// Araba ve toplu taşıma için yol tarifini telefonun harita uygulamasına
  /// devreder; boşsa bu düğmeler görünmez.
  final HaritaDevri? haritaDevri;

  /// Adres arama ve yol tarifi; boşsa (anahtar yoksa) arama yalnız MOLA
  /// yerlerinde yapılır ve rota düz çizgi olarak çizilir.
  final YolServisi? yolServisi;

  /// Yürüyüş yolunun yokuşunu ölçer; boşsa yokuş gösterilmez.
  /// Sokak aydınlatma ızgaraları; uygulama açılınca yüklenir.
  AydinlatmaVerisi get aydinlatma => _aydinlatma ?? AydinlatmaVerisi.ortak;
  final AydinlatmaVerisi? _aydinlatma;

  /// Ulaşım, şarj ve tuvalet noktaları (OpenStreetMap).
  final List<HizmetNoktasi> hizmetler;

  final YukseklikServisi? yukseklikServisi;

  final List<Mekan> mekanlar;
  final KonumKaynagi konumKaynagi;
  final Listelerim listelerim;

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
  final _kamera3b = MapboxKamera();

  /// Son çizimdeki pin kümeleri; 3B haritada dokunulan pini bulmak için.
  var _sonKumeler = const <Kume<YakinMekan>>[];

  /// Son gruplanan yerler (önem sırasıyla); dokununca ne kadar
  /// yaklaşılacağı bunlarla hesaplanır.
  var _siraliYerler = const <YakinMekan>[];

  /// Grup pinine dokunarak yaklaşılan yerlerin önceki görünümleri; geri tuşu
  /// bunlara döner.
  final _oncekiGorusler = <HaritaGorusu>[];

  /// Grup pinine dokununca harita buraya giderken doğrudur: yoldaki
  /// ölçekler için pinler boşuna yeniden hazırlanmaz.
  bool _yaklasiyor = false;
  Timer? _olcekZamanlayici;
  Timer? _yakinlikZamanlayici;

  /// 3B haritada pinlerin en son seçildiği görünen alan ve her kenara
  /// eklenen pay: kaydırınca kenardaki pinler görünmeden hazır olur.
  GorunenAlan? _pinAlani;
  double? _pinAlaniOlcegi;
  static const _pinPayi = 0.35;

  /// Ekran bu paya varınca yeni pinler seçilir.
  static const _tazelemePayi = 0.2;

  /// Telefonda harita Mapbox'ın 3B motoruyla çizilir; web ve testler düz
  /// karo haritayı kullanır.
  bool get _ucBoyutlu =>
      widget.karoGoster &&
      _karo.mapboxMu &&
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  /// Kamerayı bir noktaya taşır; hangi harita çiziliyorsa ona.
  /// Yaklaşınca parlayan MOLA yerlerinin uzaklığı.
  static const tarifParlamaMetresi = 150.0;

  LatLng? _dinlenmeCapasi;

  /// Ayrı dosyalardaki uzantılar ekranı bununla yeniler.
  void _yenile(VoidCallback f) => setState(f);

  void _tasi(LatLng nokta, double yakinlik) {
    if (_ucBoyutlu) {
      unawaited(_kamera3b.tasi(nokta, yakinlik));
    } else {
      _harita.move(nokta, yakinlik);
    }
  }

  /// Haritanın ortasındaki nokta.
  LatLng? _haritaOrtasi() {
    if (_ucBoyutlu) return _kamera3b.merkez ?? _merkez ?? _bolge.merkez;
    try {
      return _harita.camera.center;
    } catch (_) {
      return _merkez;
    }
  }

  final _tetik = SesliTetik();
  final _arama = TextEditingController();
  final _aramaOdak = FocusNode();

  /// Konum ve konum akışı.
  late final KonumKontrol _konumKontrol = KonumKontrol(
    kaynak: widget.konumKaynagi,
    konumGeldi: _konumDegisti,
  );
  late final HaberGunlugu _gunluk = widget.haberGunlugu ?? BellekHaberGunlugu();
  bool _onPlanda = true;

  late final Puanlar _puanlar = widget.puanlar ?? Puanlar(saat: widget.saat);
  late final Seri _seri = widget.seri ?? Seri();
  late final MolaHisleri _hisler = widget.molaHisleri ?? MolaHisleri();
  late final TestNotlari _testNotlari =
      widget.testNotlari ?? TestNotlari(saat: widget.saat);
  final _hareketsizlik = Hareketsizlik();
  final _ugrama = UgramaIzleyici();
  final _bakma = YavasBakmaIzleyici();
  Timer? _dakika;
  // Hava: son tahmin, alındığı an, hazırlık notunun ve son önerinin günü.
  List<HavaSaati>? _hava;
  DateTime? _havaZamani;

  /// Tahminin alındığı yer; 5 km'den fazla uzaklaşınca yenilenir.
  LatLng? _havaYeri;
  bool _havaAraniyor = false;
  String? _hazirlikGunu;
  DateTime? _sonHavaOnerisi;
  List<Mekan> _siginaklar = const [];
  LatLng? _sonAdim;
  DateTime? _sonAdimZamani;

  /// Son öneri bildirimindeki yerler; dokununca listesi açılır.
  List<Mekan> _oneriler = const [];

  /// Öneri haberinden sonraki yürüyüş ve keşif puanları.
  final _molaPuani = HareketsizlikPuani();

  /// "1 saat sus" ve "Bugün sus".
  late final _susma = Susma(depo: widget.susmaDeposu);

  /// Son öneri uzun oturuştan mı geldi; sus düğmeleri yalnız onda
  /// gösterilir.
  bool _sonOneriOturustan = false;

  /// Hareket sensörü son olarak araçta olunduğunu söyledi mi.
  bool _aracta = false;

  /// Uzun yürüyüşte dinlenme önerisi ve son önerilen oturacak yerler.
  final _dinlenme = DinlenmeIzleyici();
  List<Mekan> _dinlenmeYerleri = const [];

  late final Karsilama _karsilama = widget.karsilama ?? Karsilama();
  (PilotBolge, List<Mekan>)? _radarKarsilama;

  /// Şehre gelince o şehirdeki sevilen yerler.
  (PilotBolge, List<Mekan>)? _sevdiklerKarsilama;

  DateTime _simdi() => (widget.saat ?? DateTime.now)();

  LatLng? get _konum => _konumKontrol.konum;
  double _yaricap = 500;

  /// Seçili filtreler; boşsa Tümü. Birden fazla seçilebilir (Müslüm,
  /// 27 Aralık 2026: "Müze + yeme içme").
  Set<Kategori> _kategoriler = {};

  /// "Açık" hapı: yalnız saati bilinen ve şu an açık yerler. Saati
  /// bilinmeyen yer tahminle gösterilmez (Müslüm: "olmayana saat bilgisi
  /// verme").
  bool _sadeceAcik = false;

  bool _simdiAcik(Mekan m) {
    if (m.kapali) return false;
    final d = m.saatler?.durum(uygulamaSaati())?.acik;
    return d == Acik.acik || d == Acik.kapanmakUzere;
  }

  void _acikDegistir() {
    setState(() => _sadeceAcik = !_sadeceAcik);
    if (!_sadeceAcik) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(ceviri.saatiBilinmeyenYerlerBuFiltredeGosterilmiyor),
          duration: const Duration(seconds: 4),
        ),
      );
  }

  Set<MekanTuru> get _seciliTurler => {for (final k in _kategoriler) ?k.tur};

  void _kureDegisti() {
    if (mounted) setState(() {});
  }

  /// Alt bant yalnız altta kart (rota, yol tarifi, arama sonucu) yokken
  /// görünür; kart açıkken düğmeler eskisi gibi kartın üstünde durur.
  bool get _bantGorunur => _rota.hedef == null && _aramaKontrol.secilen == null;

  /// Harita parmakla kaydırılırken alt bant saklanır, bırakınca döner
  /// (Müslüm, 28 Aralık 2026: "Bandı saklama fikri güzel evet onu yapalım").
  /// Yalnız bant yeniden çizilir: önceden kaydırmaya her başlayışta ve
  /// bırakışta bütün ekran, bütün pinlerle baştan kuruluyordu; harita en çok
  /// kaydırırken kasıyordu (Müslüm, 1 Ocak 2027).
  final _haritaKayiyor = ValueNotifier(false);
  Offset? _kaymaBasi;
  Timer? _bantDonusu;

  void _haritaDokunuldu(PointerDownEvent e) {
    _kaymaBasi = e.position;
    _bantDonusu?.cancel();
  }

  void _haritaKaydi(PointerMoveEvent e) {
    final bas = _kaymaBasi;
    if (_haritaKayiyor.value || bas == null) return;
    if ((e.position - bas).distance < 14) return;
    _haritaKayiyor.value = true;
  }

  void _haritaBirakildi(PointerEvent _) {
    _kaymaBasi = null;
    if (!_haritaKayiyor.value) return;
    _bantDonusu?.cancel();
    _bantDonusu = Timer(const Duration(milliseconds: 350), () {
      if (mounted) _haritaKayiyor.value = false;
    });
  }

  Kategori? get _tekKategori =>
      _kategoriler.length == 1 ? _kategoriler.first : null;

  Set<HizmetTuru> get _seciliHizmetler => {
    for (final k in _kategoriler) ?k.hizmet,
  };

  /// Hedefe giden yol; servis yoksa ya da bulunamazsa boş (düz çizgi).

  /// "Yola çık" denince açılan dönüş dönüş yol tarifi.
  late final KesifIzi _kesif = widget.kesifIzi ?? KesifIzi();

  /// Rota ve sesli tarifin durumu.
  late final RotaKontrol _rota = RotaKontrol(
    servis: widget.yolServisi,
    yukseklik: widget.yukseklikServisi,
    yokussuzMu: () => widget.listelerim.yokussuz,
    aydinlikOrani: (y) {
      final k = y.noktalar.first;
      final isik = gunIsigi(uygulamaSaati(), k.latitude, k.longitude);
      if (isik != GunIsigi.aksam && isik != GunIsigi.gece) return null;
      return aydinlatmaOlc(y.noktalar, widget.aydinlatma.izgaralar)?.aydinlik;
    },
  );

  /// Adres arama ve seçilen adres.
  late final AramaKontrol _aramaKontrol = AramaKontrol(
    servis: widget.yolServisi,
  );

  /// Yol tarifinde kullanıcı haritayı eliyle kaydırdıysa kamera onu
  /// izlemeyi bırakır; nişangâh düğmesi takibi geri açar.

  /// Hedef uzaksa ilk önce toplu taşıma önerilir; yürüme yolu kullanıcı
  /// bir ulaşım seçince aranır.

  /// Başka bir harita uygulamasıyla gidilen hedef; yaklaşınca bir kez haber
  /// verilir, sonra boşalır.

  /// Rotam'daki yerlerin sırayla gezilmesi.
  final _rotam = RotamYuruyusu();

  Mekan? _mekanBul(String id) {
    for (final m in widget.mekanlar) {
      if (m.id == id) return m;
    }
    return null;
  }

  /// Rotada henüz gidilmemiş duraklar (şu anki dahil).
  List<Mekan> get _kalanDuraklar {
    return [for (final id in _rotam.kalanlar) ?_mekanBul(id)];
  }

  RotaHedefi _hedefi(Mekan m) =>
      RotaHedefi(ad: m.ad, konum: m.konum, mekanId: m.id);

  /// Aramaya yazılana uyan adresler.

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

  /// Nişangâh eksik yer bildirmek için açıldı; seçilen nokta konum olmaz.
  bool _eksikYerIcin = false;

  /// Çitin merkezi: elle seçilen nokta, yoksa gerçek konum.
  LatLng? get _merkez => _elleNokta ?? _konum;

  bool get _aramaVar => _arama.text.trim().isNotEmpty;

  /// Arama kutusuna dokununca ya da içinde yazı varken kutu bütün satırı
  /// kaplar; menü düğmesi o sırada çekilir.
  bool get _aramaGenis => _aramaOdak.hasFocus || _aramaVar;

  void _aramayiKapat() {
    _arama.clear();
    _aramaDegisti('');
    _aramaOdak.unfocus();
  }

  /// Çit: kullanıcının çevresindeki seçili yarıçap. Uzaktan bakarken ya da
  /// arama yapılırken uygulanmaz.
  double? get _etkinYaricap => !_uzaktan && !_aramaVar ? _yaricap : null;

  /// "Gitmek istemiyorum" denen yerler hiçbir yerde görünmez.
  /// Ziyaretçi puanı uzun süre eşiğin altında kalan işletmeler de
  /// haritadan çıkar (Müslüm, 19 Aralık: önce askıya alınır, düzelmezse
  /// haritanın dışında bırakılır).
  List<Mekan> get _istenenler => widget.mekanlar
      .where((m) => !widget.listelerim.istenmiyorMu(m.id))
      .where(
        (m) =>
            !m.tur.isletmeMi ||
            isletmeDurumu(
                  baslangic: m.puan?.toplam,
                  gidis: puanGidisleri.value[m.id],
                ) !=
                IsletmeDurumu.cikarildi,
      )
      .toList();

  List<Mekan> get _suzulenler {
    final aranan = aramaBicimi(_arama.text);
    final turler = _seciliTurler;
    // Yalnız ulaşım, şarj ya da tuvalet seçiliyse kültür yerleri gizlenir.
    if (_kategoriler.isNotEmpty && turler.isEmpty) return const [];
    return _istenenler
        .where((m) => !_uzaktan || _aramaVar || _bolge.iceriyorMu(m.konum))
        .where((m) => turler.isEmpty || turler.contains(m.tur))
        .where((m) => !_sadeceAcik || _simdiAcik(m))
        .where((m) => aranan.isEmpty || aramaBicimi(m.ad).contains(aranan))
        .toList();
  }

  /// Haritadaki sıralamada MOLA puanı: ziyaretçi değerlendirmesi varsa
  /// birleşik puan, yoksa başlangıç puanı. Askıdaki işletme geri düşer.
  int _siralamaPuani(Mekan m) {
    final g = puanGidisleri.value[m.id];
    final p = siralamaPuani(baslangic: m.puan?.toplam, gidis: g).round();
    if (m.tur.isletmeMi &&
        isletmeDurumu(baslangic: m.puan?.toplam, gidis: g) ==
            IsletmeDurumu.askida) {
      return p - 5;
    }
    return p;
  }

  /// Penceresi açık olan yer ve yolun durakları büyük pinle görünür.
  bool _oneCikanMi(String id) => id == _seciliId || _rota.duraktaMi(id);

  /// Kameranın sığdırırken bıraktığı pay: üstte arama çubuğu ve haplar,
  /// altta bant.
  EdgeInsets _kumeBoslugu() {
    final pay = MediaQuery.viewPaddingOf(context);
    return EdgeInsets.fromLTRB(56, pay.top + 130, 56, pay.bottom + 110);
  }

  /// Sevilen, fotoğraflı ve yüksek puanlı yerler grubunun başında durur.
  List<Kume<YakinMekan>> _kumeler(List<YakinMekan> liste) {
    final l = widget.listelerim;
    int agirlik(YakinMekan y) =>
        (l.favorideMi(y.mekan.id) ? 2000 : 0) +
        (l.radardaMi(y.mekan.id) ? 1000 : 0) +
        // Fotoğraflı yerler her zaman öndedir; aralarında MOLA puanı, puan
        // eşitse tarihî yer öne geçer (Müslüm, 2 Ocak 2027: "her zaman göz
        // önünde fotoğraflı pinler olsun").
        (FotoServisi.ortak.varMi(y.mekan) ? 300 : 0) +
        _siralamaPuani(y.mekan) * 10 +
        (y.mekan.tur.tarihiMi ? 1 : 0);
    // Gidilen yer, duraklar ve penceresi açık yer hiçbir grubun içinde
    // kaybolmaz: yolun ucu pinsiz kalıyordu.
    final hedef = _rota.hedef?.mekanId;
    bool yoldaMi(YakinMekan y) =>
        y.mekan.id == hedef || _oneCikanMi(y.mekan.id);
    final agirliklar = {
      for (final y in liste)
        if (!yoldaMi(y)) y: agirlik(y),
    };
    // Uzaktayken ilçeler, yaklaşınca semtler, sonra sokaktaki yerler. Yerler
    // ve ölçek aynı kaldıkça gruplar yeniden hesaplanmaz.
    final kumeler = _kumeBellegi.al(
      [
        _yakinlik,
        for (final e in agirliklar.entries) ...[
          e.key.mekan,
          e.key.metre,
          e.value,
        ],
      ],
      () {
        final sira = {for (final (i, y) in agirliklar.keys.indexed) y: i};
        _siraliYerler = agirliklar.keys.toList()
          ..sort((a, b) {
            final f = agirliklar[b]!.compareTo(agirliklar[a]!);
            return f != 0 ? f : sira[a]!.compareTo(sira[b]!);
          });
        return _grupla(_siraliYerler, _yakinlik);
      },
    );
    // Önemli olan en üstte çizilsin diye ters sırada döner.
    return [
      ...kumeler.reversed,
      for (final y in liste)
        if (yoldaMi(y)) Kume(y, [y]),
    ];
  }

  static List<Kume<YakinMekan>> _grupla(
    List<YakinMekan> sirali,
    double yakinlik,
  ) => semtleKumele<YakinMekan>(
    sirali,
    (y) => y.mekan.konum,
    _semti,
    yakinlik: yakinlik,
    pikselEsigi: kumeEsigi(yakinlik),
  );

  static (String?, String?)? _semti(YakinMekan y) => yerSemtleri[y.mekan.id];

  /// Grup pinlerinin altında yazan ilçe ve semt adları.
  Map<Kume<YakinMekan>, String> _grupAdlari(List<Kume<YakinMekan>> kumeler) =>
      // Önemli grup listenin sonundadır; ad önce onun olur.
      grupAdlari([...kumeler.reversed], grupOlcegi(_yakinlik), _semti);

  /// Düz haritada (web) boş yere sığan grup adları; 3B haritada bunu Mapbox
  /// yapar.
  Map<Kume<YakinMekan>, ({String ad, Offset yer})> _okunanAdlar(
    List<Kume<YakinMekan>> kumeler,
  ) => bosaSiganAdlar(
    kumeler,
    _grupAdlari(kumeler),
    (y) => y.mekan.konum,
    _yakinlik,
  );

  /// Ekranda görünen (ya da merkeze en yakın) en çok 130 küme başının
  /// fotoğrafı istenir; bellek sınırı (150) aşılıp döngüye girilmez. 3B
  /// haritada her fotoğraflı pin ayrı bir resim olarak hazırlanır: orada
  /// ekranın ortasına en yakın 60 yer yeter.
  Set<String> _fotoIstenecekler(List<Kume<YakinMekan>> kumeler) {
    final enCok = _ucBoyutlu ? 60 : PinFotolari.enFazlaResim - 20;
    var adaylar = kumeler;
    if (!_ucBoyutlu) {
      try {
        final sinir = _harita.camera.visibleBounds;
        const pay = 0.01;
        adaylar = [
          for (final k in kumeler)
            if (k.bas.mekan.konum.latitude >= sinir.south - pay &&
                k.bas.mekan.konum.latitude <= sinir.north + pay &&
                k.bas.mekan.konum.longitude >= sinir.west - pay &&
                k.bas.mekan.konum.longitude <= sinir.east + pay)
              k,
        ];
      } catch (_) {}
    }
    if (adaylar.length <= enCok) {
      return {for (final k in adaylar) k.bas.mekan.id};
    }
    final merkez = _haritaOrtasi() ?? _merkez ?? _bolge.merkez;
    final sirali = [...adaylar]
      ..sort(
        (a, b) => metreArasi(
          merkez,
          a.bas.mekan.konum,
        ).compareTo(metreArasi(merkez, b.bas.mekan.konum)),
      );
    return {for (final k in sirali.take(enCok)) k.bas.mekan.id};
  }

  /// Pindeki yerin fotoğrafı; henüz yoksa [iste] doğruysa istenir, gelince pin yenilenir.
  ui.Image? _pinFotosu(Mekan m, {bool iste = true}) {
    final f = PinFotolari.ortak.resim(m.id, yenile: iste);
    if (f == null && iste) PinFotolari.ortak.iste(m);
    return f;
  }

  Timer? _fotoZamanlayici;

  /// Fotoğraflar birer birer gelir; ekran her biri için ayrı ayrı değil,
  /// kısa bir aralıkla toplu yenilenir.
  void _fotoGeldi() {
    _fotoZamanlayici ??= Timer(const Duration(milliseconds: 400), () {
      _fotoZamanlayici = null;
      if (mounted) setState(() {});
    });
  }

  void _kumeyeDokunuldu(Kume<YakinMekan> k) {
    if (k.tekMi) {
      _pineDokunuldu(k.bas);
      return;
    }
    if (_yaklasiyor) return;
    final g = kumeyeYaklas<YakinMekan>(
      k,
      (y) => y.mekan.konum,
      _yakinlik,
      MediaQuery.sizeOf(context),
      _kumeBoslugu(),
      kumelet: (z) => _grupla(_siraliYerler, z),
      egim: _ucBoyutlu ? MapboxKamera.egim : (_) => 0,
    );
    // Yaklaşınca da ayrılmayan yerler (ör. kalenin içindeki müze) için
    // seçim listesi hemen açılır.
    if (g == null) {
      _kumeSecimiAc(k);
      return;
    }
    final simdi = _haritaOrtasi();
    if (simdi != null) {
      _oncekiGorusler.add((merkez: simdi, yakinlik: _yakinlik));
    }
    unawaited(_goruseGit(g));
  }

  /// Parmakla zaten uzaklaşılan görüşler geri tuşunda yeniden sayılmaz.
  void _gecilenGorusleriUnut() =>
      _oncekiGorusler.removeWhere((u) => _yakinlik <= u.yakinlik + 0.3);

  /// Geri tuşu: dokunarak yaklaşılan yerden bir öncekine çıkar.
  void _oncekiGoruseDon() {
    if (_oncekiGorusler.isEmpty) return;
    unawaited(_goruseGit(_oncekiGorusler.removeLast()));
  }

  Future<void> _goruseGit(HaritaGorusu g) async {
    if (!_ucBoyutlu) {
      _harita.move(g.merkez, g.yakinlik);
      setState(() => _yakinlik = g.yakinlik);
      return;
    }
    final fark = (g.yakinlik - _yakinlik).abs();
    final sure = (600 + 200 * fark).clamp(700, 1300).round();
    _yaklasiyor = true;
    _olcekZamanlayici?.cancel();
    // Çok yaklaşan hareket daha uzun sürer; göz nereye inildiğini izler.
    unawaited(_kamera3b.tasi(g.merkez, g.yakinlik, sure: sure));
    // Mapbox hareketin bittiğini haber vermez, başladığı anda döner.
    _olcekZamanlayici = Timer(
      Duration(milliseconds: MapboxKamera.hareketAzalt ? 60 : sure + 60),
      () {
        _yaklasiyor = false;
        _olcegiAl(g.yakinlik);
      },
    );
  }

  /// Kamera durunca pinler haritanın gerçek ölçeğine göre yeniden gruplanır.
  void _olcegiAl(double yedek) {
    if (!mounted) return;
    setState(() => _yakinlik = _kamera3b.yakinlik ?? yedek);
    _gecilenGorusleriUnut();
  }

  List<YakinMekan> get _gorunenler {
    if (_uzaktan) {
      return _suzulenler.map((m) => YakinMekan(m, -1)).toList();
    }
    return yakindakiler(_merkez!, _suzulenler, yaricapMetre: _etkinYaricap);
  }

  @override
  void initState() {
    super.initState();
    PinFotolari.ortak.addListener(_fotoGeldi);
    kureAyari.addListener(_kureDegisti);
    unawaited(widget.aydinlatma.yukle());
    uygulamaSaati = widget.saat ?? DateTime.now;
    WidgetsBinding.instance.addObserver(this);
    _yoneticiyiYenile();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => unawaited(_tesekkurHaberi()),
    );
    _aramaOdak.addListener(() {
      if (mounted) setState(() {});
    });
    widget.bildirimci?.hazirla(dokunuldu: _bildirimeDokunuldu);
    widget.listelerim.addListener(_listelerDegisti);
    _rota.addListener(_kontrolDegisti);
    _konumKontrol.addListener(_kontrolDegisti);
    _aramaKontrol.addListener(_kontrolDegisti);
    _rotam.addListener(_kontrolDegisti);
    _puanlar.addListener(_listelerDegisti);
    puanGidisleri.addListener(_listelerDegisti);
    unawaited(puanGidisleriniYenile());
    gosteriProgrami.addListener(_listelerDegisti);
    unawaited(gosteriPrograminiYenile());
    _susma.dinle();
    _dakika = Timer.periodic(const Duration(minutes: 1), (_) {
      _hareketsizlikKontrol();
      _gunSonuKontrol();
      _tasarrufGuncelle();
      _havaKontrol();
      unawaited(puanGidisleriniYenile());
      unawaited(gosteriPrograminiYenile());
    });
    if (widget.karsilama == null) _karsilama.yukle();
    unawaited(_susma.yenile());
    unawaited(_sensoruHazirsaBaslat());
    unawaited(
      _kesif.yukle().then((_) {
        if (mounted) setState(() {});
      }),
    );
    _konumuBaslat();
  }

  /// İzin daha önce verildiyse 10 dk beklemeden hareket sensörünü açar;
  /// böylece araca binince keşif sisi hemen kapanır.
  Future<void> _sensoruHazirsaBaslat() async {
    final algilayici = widget.hareketAlgilayici;
    if (algilayici == null || _sensorAkis != null) return;
    if (!await algilayici.izinVarMi() || !mounted) return;
    _sensorIzni = true;
    _sensorAkis ??= algilayici.akis().listen(_sensorDurumu);
  }

  void _kontrolDegisti() {
    if (!mounted) return;
    setState(() {});
    // Yeni bir yol geldi: pencere yerleşince rota görünen haritaya sığar.
    if (_rota.yol != null && _rota.yolNesli != _sigdirilanNesil) {
      _sigdirilanNesil = _rota.yolNesli;
      _onizlemeElle = false;
      _rotayiSigdirSonra();
    } else if (_rota.yol == null &&
        !_rota.araniyor &&
        _merkez != null &&
        !identical(_rota.hedef, _sigdirilanHedef)) {
      // Yol aranmadı ya da bulunamadı: kuş uçuşu çizgi ekrana sığar.
      _sigdirilanHedef = _rota.hedef;
      if (_rota.hedef != null) {
        _onizlemeElle = false;
        _rotayiSigdirSonra();
      }
    }
  }

  void _listelerDegisti() {
    if (!mounted) return;
    if (widget.esitleyici?.sunucu case final sunucu?) {
      unawaited(
        paylasilanRotaTakibi.kontrolEt(
          widget.listelerim.ugradiMi,
          sunucu.rotaYurudum,
        ),
      );
    }
    final rota = _rota.hedef;
    if (rota?.mekanId != null &&
        widget.listelerim.istenmiyorMu(rota!.mekanId!)) {
      _tarifiBitir();
      _rota.hedefiBirak();
      return;
    }
    setState(() {});
  }

  /// Bu telefondaki hesap yönetici mi; menüde yönetici satırlarını açar.
  bool _yonetici = false;

  /// Şehrin nabzı: bulunulan şehrin anlık notları; küre ve balonlar.
  SehrinNabzi? _nabiz;

  /// Yol tarifinde yürürken balon çıkmaz; telefon cepte kalsın.
  bool get _balonGoster => _nabiz != null && _rota.tarif == null;

  /// Rota ekranında üstteki kutunun alt kenarı ve alttaki pencerenin boyu;
  /// ekranda ölçülür. Rota ve konum işareti ikisinin arasına yerleşir.
  double _ustKenar = 0;
  double _altBoy = 0;

  /// Rota seçerken harita elle oynatıldı: kendiliğinden yeniden sığdırılmaz.
  bool _onizlemeElle = false;
  int _sigdirilanNesil = 0;

  /// Yolu olmadan ekrana sığdırılan son hedef.
  RotaHedefi? _sigdirilanHedef;
  bool _sigdirBekliyor = false;

  /// Tarifin sesi kapatıldı; dönüşlerde yalnız titreşim olur.
  bool _tarifSessiz = false;

  void _notaDokunuldu(int id) {
    final nabiz = _nabiz;
    if (nabiz == null) return;
    nabiz.ac(id);
    final n = nabiz.acik;
    if (n != null) _tasi(n.nokta, _yakinlik < 16 ? 16 : _yakinlik);
  }

  Future<void> _notaTepki(AnlikNot n, {required bool yanlis}) async {
    final sunucu = widget.esitleyici?.sunucu;
    if (sunucu == null) return;
    try {
      final yeni = await sunucu.anlikNotTepki(n.id, yanlis: yanlis);
      _nabiz?.guncelle(
        n.tepkiyle(
          tesekkurEtti: yanlis ? null : yeni,
          yanlisDedi: yanlis ? yeni : null,
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(ceviri.suAnOlmadiInternetiniKontrolEdip)),
      );
    }
  }

  void _yoneticiyiYenile() {
    final sunucu = uygulamaSunucusu;
    if (sunucu == null) return;
    unawaited(
      sunucu
          .yoneticiMi()
          .then((v) {
            if (mounted) _yonetici = v;
          })
          .catchError((Object _) {}),
    );
  }

  void _menuyuAc() {
    _yoneticiyiYenile();
    final sunucu = uygulamaSunucusu;
    menuAc(
      context,
      yonetici: _yonetici,
      onayAc: sunucu == null
          ? null
          : () => molaSayfasiAc(
              context,
              MaterialPageRoute<void>(
                builder: (_) => OnayEkrani(sunucu: sunucu),
              ),
            ),
      testNotlari: _testNotlari,
      paylas: widget.paylas ?? (_) async {},
      bakilanNokta: () {
        return _haritaOrtasi();
      },
      havaAc: widget.havaServisi == null ? null : _havaNotunuGoster,
      kacDakikamAc: _kacDakikam,
      hassasiyetAc: () => hassasiyetleriAc(context, widget.listelerim),
      gosterKartiAc: () => gosterKartlariniAc(context, widget.listelerim),
      // Alt bantta duranlar menüde tekrarlanmaz (28 Aralık 2026).
      listelerimAc: _bantGorunur ? null : _listelerimiGoster,
      defterAc: _bantGorunur ? null : _defteriGoster,
      hatiraAc: _hatiraKartiniAc,
      rotalarimAc: _rotalarimiGoster,
      puan: _puanlar.toplam,
      puanlarAc: _puanlariGoster,
      gizliSayisi: widget.listelerim.istenmeyenler.length,
      gizlenenlerAc: _gizlenenleriGoster,
      sehirAdi: _gecerliSehir.ad,
      sehirAc: () => _sehriGoster(_gecerliSehir),
      paylasimlarAc: widget.esitleyici?.sunucu == null
          ? null
          : () => _sehriGoster(_gecerliSehir, yalnizPaylasimlar: true),
      takipDuraklatildi: _konumKontrol.duraklatildi,
      takipDegistir: _takibiDegistir,
      geriDon: _menuyuAc,
      eksikYerSec: () => setState(() {
        _noktaSeciliyor = true;
        _eksikYerIcin = true;
      }),
      tanitimiAc: widget.tanitimVar
          ? () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (ctx) =>
                    TanitimEkrani(bitti: () => Navigator.of(ctx).pop()),
              ),
            )
          : null,
    );
  }

  Future<void> _konumuBaslat() => _konumKontrol.baslat();

  /// Konum kapalıysa ayarını açar, izin yoksa yeniden ister; sonra yeniden
  /// arar. Ayarlardan dönünce de ([didChangeAppLifecycleState]) aranır.
  Future<void> _konumSorununuGider() => _konumKontrol.sorunuGider();

  /// Kullanıcı bir süredir yerinden kalkmadıysa konum seyrek okunur;
  /// kalkınca hemen sıklaşır.
  void _tasarrufGuncelle() {
    final sure = _hareketsizlik.sure(_simdi());
    _konumKontrol.tasarrufIste(sure >= tasarrufEsigi);
    if (sure >= beklemeEsigi) unawaited(_beklemeyeGec());
  }

  // Bekleme modu: hareket sensörünün izni ve akışı.
  bool? _sensorIzni;
  bool _sensorIzniSoruluyor = false;
  StreamSubscription<HareketDurumu>? _sensorAkis;
  DateTime? _uyanmaZamani;

  bool get _beklenebilir {
    final k = _konumKontrol;
    if (k.bekliyor || k.duraklatildi || k.konum == null) return false;
    // Tarifte ya da başka uygulamayla gidilirken konum kapanmaz.
    if (_rota.tarif != null || _rota.varisBekleyen != null) return false;
    // Uyandıktan sonra yeniden uyumak için yine 10 dakika beklenir.
    final u = _uyanmaZamani;
    return u == null || _simdi().difference(u) >= beklemeEsigi;
  }

  Future<void> _beklemeyeGec() async {
    final algilayici = widget.hareketAlgilayici;
    if (algilayici == null || !_beklenebilir || _sensorIzniSoruluyor) return;
    if (_sensorIzni == null) {
      _sensorIzniSoruluyor = true;
      _sensorIzni = await algilayici.izinAl();
      _sensorIzniSoruluyor = false;
    }
    if (_sensorIzni != true || !mounted || !_beklenebilir) return;
    // İzin bir kez alındıktan sonra sensör açık kalır: GPS'i uyandırır ve
    // araçta olunduğunu söyler. Çok az pil harcar.
    _sensorAkis ??= algilayici.akis().listen(_sensorDurumu);
    // Android, arka plandaki uygulamanın konum hizmetini yeniden açmasına
    // izin vermez; GPS yalnız uygulama öndeyken bekletilir. Arka planda
    // konum seyrek okunur (tasarruf), sensör yine aracı ve yürümeyi bildirir.
    if (!_onPlanda) return;
    _konumKontrol.bekle();
  }

  void _sensorDurumu(HareketDurumu d) {
    final aractaydi = _aracta;
    if (d != HareketDurumu.bilinmiyor) _aracta = d == HareketDurumu.aracta;
    // Araca binince oturuş biter; inince baştan sayılır.
    if (_aracta != aractaydi) _hareketsizlik.sifirla();
    if (_aracta) _dinlenme.sifirla();
    if (d == HareketDurumu.yuruyor || d == HareketDurumu.aracta) _uyan();
  }

  /// Bekleme modundan çıkar: GPS yeniden ve sık okunur.
  void _uyan() {
    if (!_konumKontrol.bekliyor) return;
    _uyanmaZamani = _simdi();
    _konumKontrol.uyan();
  }

  void _takibiDegistir() => _konumKontrol.takibiDegistir();

  void _konumDegisti(LatLng k, {bool ilkMi = false}) {
    gorunumAyari.yer = k;
    // İlk konum geç de gelse (ör. kapalı alanda uydu bulunamadıysa ya da
    // izin sonradan verildiyse) harita kullanıcının çevresine açılır.
    final ilkGelis = _konum == null;
    // Araçla geçilen yol keşfedilmiş sayılmaz; sis yalnız yürürken açılır.
    if (!_aracta) _kesif.konum(k);
    _konumKontrol.guncelle(k);
    if ((ilkMi || ilkGelis) && _gozAtilan == null && _elleNokta == null) {
      _cevreyeYaklas();
    }
    _tarifKonumu(k);
    final girilen = _tetik.guncelle(k, _istenenler);
    if (girilen.isNotEmpty) {
      // Aynı anda birden çok yere girilirse en yakından başlayıp bugün
      // henüz haber verilmemiş ilk yer duyurulur; diğerleri yutulmaz.
      girilen.sort(
        (a, b) => metreArasi(k, a.konum).compareTo(metreArasi(k, b.konum)),
      );
      _yaklasildi(girilen);
    }
    final hedef = _rota.varisBekleyen;
    if (hedef != null && metreArasi(k, hedef.konum) <= varisMesafesi) {
      _varildi(hedef);
    }
    final durak = _kalanDuraklar.firstOrNull;
    if (durak != null &&
        _rota.varisBekleyen == null &&
        metreArasi(k, durak.konum) <= durakMesafesi) {
      _durakTamam(durak);
    }
    final simdi = _simdi();
    _adimSay(k, simdi);
    // Oturuş süresi, kalkınca sıfırlanmadan önce okunur: 20 dakika oturup
    // yürümeye başlayan dinlenmiş sayılsın (Gemini raporu).
    final oturulan = _hareketsizlik.sure(simdi);
    _hareketsizlik.konum(k, simdi);
    _havaKontrol();
    for (final m in _ugrama.konum(k, simdi, _istenenler)) {
      ziyaretSayaci?.ugradi(m.id, simdi);
      _ugrandi(m);
      _hisler.izleyici.ugradi(m, simdi);
    }
    // Uygulama öndeyken uğranan yerden ayrılınca bir kez sorulur; arkadayken
    // izlenen yer bekler, uygulama açılınca sorulur.
    if (_onPlanda) {
      if (_hisler.izleyici.konum(k, simdi) case final ayrilan?) {
        _molaHissiSor(ayrilan);
      }
    }
    for (final m in _bakma.konum(k, simdi, _istenenler)) {
      unawaited(_yavasBak(m, simdi));
    }
    _molaPuaniKonum(k, simdi);
    _hareketsizlikKontrol();
    _dinlenme.oturus(
      oturulan > _hareketsizlik.sure(simdi)
          ? oturulan
          : _hareketsizlik.sure(simdi),
    );
    _dinlenmeKontrol(k, simdi);
    _karsilamaKontrol(k, simdi);
    _tasarrufGuncelle();
  }

  /// Rotam'a başla: duraklar sırayla; ilk durağa yol tarifi açılır.
  /// Rota bir MOLA yerine gidiyorsa ve yer şu an kapalıysa uyarı satırı.
  String? _kapaliUyarisi(RotaHedefi r) {
    final m = r.mekanId == null ? null : _mekanBul(r.mekanId!);
    if (m == null || !m.kapali) return null;
    final neden = m.kapaliNedeniYazisi;
    if (m.tehlikeli) return '${ceviri.girmeHayatiTehlikeVar}. $neden';
    return neden == null
        ? ceviri.suAnZiyareteKapali
        : '${ceviri.suAnZiyareteKapali}: $neden';
  }

  void _rotamaBasla() {
    final duraklar = [
      for (final id in widget.listelerim.rotam)
        if (_mekanBul(id) case final m?)
          if (!widget.listelerim.istenmiyorMu(m.id)) m,
    ];
    if (duraklar.isEmpty) return;
    _rotam.basla([for (final m in duraklar) m.id]);
    // Rota başka şehirdeyse ve kişi orada değilse o şehre bakılır; kişi
    // rotanın şehrindeyse kendi çevresine döner.
    final sehir = bolgeBul(_bolgeler, duraklar.first.konum);
    final burada = bolgeBul(_bolgeler, _konum);
    setState(
      () => _gozAtilan = sehir != null && sehir.id != burada?.id ? sehir : null,
    );
    _rotayaBasla(_hedefi(duraklar.first));
  }

  /// Duraga gelindi: sıradakine geçilir, son duraksa rota biter.
  void _durakTamam(Mekan durak) {
    final kalan = _kalanDuraklar;
    final sonraki = kalan.length > 1 ? kalan[1] : null;
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          key: const ValueKey('durak-tamam'),
          content: Text(
            sonraki == null
                ? ceviri.m0RotaniTamamladinAfiyetleKeyifle(durak.ad)
                : ceviri.m0TamamSiradakiDurak1(durak.ad, sonraki.ad),
          ),
          duration: const Duration(seconds: 5),
        ),
      );
    }
    _sonrakiDurak();
  }

  void _sonrakiDurak() {
    if (!_rotam.suruyor) return;
    final kalan = _kalanDuraklar;
    if (kalan.length <= 1) {
      _rotayiKapat();
      return;
    }
    _rotam.duragaGec(kalan[1].id);
    _rotayaBasla(_hedefi(kalan[1]));
  }

  /// Başka bir harita uygulamasıyla gidilen hedefe yaklaşınca bir kez:
  /// çevrede MOLA yeri varsa haber verilir, yoksa sessiz kalınır.
  Future<void> _varildi(RotaHedefi hedef) async {
    _rota.varisBekleyen = null;
    final sayi = yakindakiler(
      hedef.konum,
      _istenenler,
      yaricapMetre: varisCevresi,
    ).length;
    if (sayi == 0 || !mounted) return;
    if (_onPlanda) {
      _varisGorunumu();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(ceviri.varmakUzeresin01(hedef.ad, varisCumlesi(sayi))),
          duration: const Duration(seconds: 5),
        ),
      );
    } else {
      await widget.bildirimci?.varisGoster(hedef.ad, sayi);
    }
  }

  /// Varınca: rota kapanır, çit kullanıcının çevresine 1 km açılır.
  /// Rotam yürünüyorsa rota kapanmaz; o durağa yürüyüş tarifi açılır.
  void _varisGorunumu() {
    final durak = _kalanDuraklar.firstOrNull;
    if (durak != null) {
      setState(() {
        _yaricap = varisCevresi;
        _elleNokta = null;
        _gozAtilan = null;
      });
      _rotayaBasla(_hedefi(durak), tur: UlasimTuru.yuruyus);
      return;
    }
    _rota.hedefiBirak();
    setState(() => _yaricap = varisCevresi);
    _konumumaDon();
  }

  /// Araba ya da toplu taşıma: aynı hedef telefonun harita uygulamasında
  /// açılır; MOLA arka planda varışı bekler.
  Future<void> _disHaritayaGec(RotaHedefi hedef, DisUlasim tur) async {
    final devir = widget.haritaDevri;
    if (devir == null) return;
    setState(() => _rota.varisBekleyen = hedef);
    final acildi = await devir.ac(hedef.konum, tur, ad: hedef.ad);
    if (!acildi && mounted) {
      setState(() => _rota.varisBekleyen = null);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(ceviri.haritaUygulamasiAcilamadi)));
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Arka plana geçmeden, uygulama hâlâ görünürken GPS bekletmeden
    // çıkarılır; sonra Android onu yeniden açtırmaz.
    if (state == AppLifecycleState.inactive && _konumKontrol.bekliyor) {
      _uyan();
    }
    _onPlanda = state == AppLifecycleState.resumed;
    if (!_onPlanda) unawaited(_kesif.kaydet());
    if (_onPlanda) unawaited(_tesekkurHaberi());
    // Telefonun ayarlarında konum açılıp dönülmüşse yeniden aranır.
    if (_onPlanda && _konum == null && !_konumKontrol.duraklatildi) {
      _konumuBaslat();
    }
  }

  /// 50 metreye girilince: aynı yer için günde bir kez haber verir.
  /// Uygulama açıksa titreşim ve alt bilgi, kapalıysa telefon bildirimi.
  Future<void> _yaklasildi(List<Mekan> adaylar) async {
    final simdi = (widget.saat ?? DateTime.now)();
    // Gece, "Bugün sus" açıkken ve araçtayken yaklaşma haberi verilmez.
    if (geceMi(simdi) || _susma.susuyorMu(simdi) || _aracta) return;
    Mekan? m;
    for (final a in adaylar) {
      if (await _gunluk.bugunIlkMi(a.id, simdi)) {
        m = a;
        break;
      }
    }
    if (m == null || !mounted) return;
    if (_onPlanda) {
      HapticFeedback.mediumImpact();
      _geldinBildir(m);
    } else {
      await widget.bildirimci?.goster(m);
    }
  }

  /// Bir yerde iki dakika kalınca hikâyesinden gözle görülen bir ayrıntıyı
  /// gösterir: aynı yer için günde bir kez, susulduysa ya da araçtayken hiç.
  Future<void> _yavasBak(Mekan m, DateTime simdi) async {
    final cumle = m.tehlikeli ? null : m.bakmaCumlesi;
    if (cumle == null || _susma.susuyorMu(simdi) || _aracta) return;
    if (!await _gunluk.bugunIlkMi('$bakmaYukOneki${m.id}', simdi)) return;
    if (!mounted) return;
    if (_onPlanda) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(bakmaGovdesi(cumle)),
          action: SnackBarAction(
            label: ceviri.yereBak,
            onPressed: () => _bakmaSayfasiniAc(m),
          ),
          persist: false,
          duration: const Duration(seconds: 12),
        ),
      );
    } else {
      await widget.bildirimci?.bakmaGoster(m, cumle);
    }
  }

  /// Yavaş bakma bildiriminden gelince yerin sayfası açılır; dinleme
  /// kendiliğinden başlamaz.
  void _bakmaSayfasiniAc(Mekan m) {
    final metre = _merkez == null ? 0.0 : metreArasi(_merkez!, m.konum);
    unawaited(_pineDokunuldu(YakinMekan(m, metre)));
  }

  void _bildirimeDokunuldu(String mekanId) {
    if (!mounted) return;
    if (mekanId.startsWith(bakmaYukOneki)) {
      final id = mekanId.substring(bakmaYukOneki.length);
      for (final m in widget.mekanlar) {
        if (m.id == id) {
          _bakmaSayfasiniAc(m);
          return;
        }
      }
      return;
    }
    if (mekanId == susBirSaatYuku || mekanId == susBugunYuku) {
      _sus(mekanId);
      return;
    }
    if (mekanId == dinlenmeYuku) {
      _dinlenmeYerleriniGoster();
      return;
    }
    if (mekanId == gunSonuYuku) {
      _hatiraKartiniAc();
      return;
    }
    if (mekanId == varisYuku) {
      _varisGorunumu();
      return;
    }
    if (mekanId == oneriYuku) {
      _onerileriGoster();
      return;
    }
    if (mekanId == radarYuku) {
      _radarListesiGoster();
      return;
    }
    if (mekanId == sevdiklerYuku) {
      _sevdiklerListesiGoster();
      return;
    }
    if (mekanId == sehirYuku) {
      _sehirListesiGoster();
      return;
    }
    if (mekanId == havaNotuYuku) {
      _havaNotunuGoster();
      return;
    }
    if (mekanId == havaOnerisiYuku) {
      _siginaklariGoster();
      return;
    }
    for (final m in widget.mekanlar) {
      if (m.id == mekanId) {
        _dinle(m);
        return;
      }
    }
  }

  void _geldinBildir(Mekan m) {
    // Yoldayken aynı yer süre şeridindeki "Hemen yanında" satırında, "Dinle"
    // düğmesiyle durur; bildirim konum işaretini örtmesin. Tehlike uyarısı
    // yine çıkar.
    if (_rota.tarif != null && !m.tehlikeli) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        // Tehlikeli yerin yanında davet değil uyarı çıkar.
        content: Text(
          m.tehlikeli
              ? '${ceviri.m0Yanindasin(m.ad)}. ${yakinlikGovdesi(m)}'
              : ceviri.m0YanindasinHikayesiniDinlemekIsterMisin(m.ad),
        ),
        action: m.tehlikeli
            ? SnackBarAction(
                label: ceviri.yereBak,
                onPressed: () => _bakmaSayfasiniAc(m),
              )
            : SnackBarAction(label: ceviri.dinle, onPressed: () => _dinle(m)),
        // Düğmeli bildirimler kendiliğinden kapanmaz; haritayı kapatmasın.
        persist: false,
        duration: const Duration(seconds: 6),
        // Sağ alttaki düğmelerin (Konumuma dön, ekran okuyucuda Yakındaki
        // yerler) üstünde dursun, onları örtmesin. Rota açıkken yerini
        // süre şeridi belirler (_rotaBildirimYeri).
        behavior: SnackBarBehavior.floating,
        margin: _rota.hedef != null
            ? null
            : EdgeInsets.fromLTRB(
                12,
                0,
                12,
                MediaQuery.accessibleNavigationOf(context) ? 148 : 80,
              ),
      ),
    );
  }

  @override
  void dispose() {
    _susma.birak();
    _bantDonusu?.cancel();
    _haritaKayiyor.dispose();
    PinFotolari.ortak.removeListener(_fotoGeldi);
    kureAyari.removeListener(_kureDegisti);
    _fotoZamanlayici?.cancel();
    unawaited(_kesif.kaydet());
    _aramaKontrol
      ..removeListener(_kontrolDegisti)
      ..dispose();
    _rotam
      ..removeListener(_kontrolDegisti)
      ..dispose();
    WidgetsBinding.instance.removeObserver(this);
    widget.listelerim.removeListener(_listelerDegisti);
    _rota
      ..removeListener(_kontrolDegisti)
      ..dispose();
    _puanlar.removeListener(_listelerDegisti);
    puanGidisleri.removeListener(_listelerDegisti);
    gosteriProgrami.removeListener(_listelerDegisti);
    if (widget.puanlar == null) _puanlar.dispose();
    if (widget.testNotlari == null) _testNotlari.dispose();
    // Dışarıdan verilmeyen, bu ekranın kurduğu durumlar da bırakılır.
    if (widget.seri == null) _seri.dispose();
    if (widget.molaHisleri == null) _hisler.dispose();
    _harita.dispose();
    _dakika?.cancel();
    _nabiz?.dispose();
    unawaited(_sensorAkis?.cancel());
    _yakinlikZamanlayici?.cancel();
    _olcekZamanlayici?.cancel();
    _konumKontrol
      ..removeListener(_kontrolDegisti)
      ..dispose();
    _arama.dispose();
    _aramaOdak.dispose();
    super.dispose();
  }

  /// Yolun çizgileri: yürüyüş noktalı, bisiklet ve scooter düz; vapurla
  /// geçilen yer kesik çizgidir ki denizin üstünde yürünüyor sanılmasın.
  List<HaritaCizgisi> _yolCizgileri(Yol y, {bool soluk = false}) => [
    for (final p in y.parcalar)
      HaritaCizgisi(
        // Seçilmeyen yolun her kıvrımı gerekmez.
        noktalar: soluk ? sadeCizgi(p.noktalar) : p.noktalar,
        desen: p.vapur
            ? CizgiDeseni.kesik
            : _rota.ulasim == UlasimTuru.yuruyus
            ? CizgiDeseni.noktali
            : CizgiDeseni.duz,
        soluk: soluk,
      ),
  ];

  // Yol değişmedikçe yeniden yapılmayan hesaplar. Ekran her konumda ve her
  // harita hareketinde yenilenir; şehirler arası yolda bunların her
  // seferinde baştan yapılması telefonu donduruyordu (Müslüm, 1 Ocak 2027).
  final _yoldaBellegi = Bellek<List<YoldakiYer>>();
  final _cevreBellegi = Bellek<List<YoldakiYer>>();
  final _kumeBellegi = Bellek<List<Kume<YakinMekan>>>();
  final _balonYerleri = Bellek<List<LatLng>>();
  final _sayiBellegi = Bellek<YolSayilari>();
  final _aydinlatmaBellegi = Expando<Bellek<AydinlatmaOzeti?>>();

  /// Aynı çizgi düz haritada (web ve testler).
  Polyline _duzHaritaCizgisi(HaritaCizgisi c) {
    final duz = c.desen == CizgiDeseni.duz && !c.soluk;
    return Polyline(
      points: c.noktalar,
      color: c.soluk ? const Color(0xFF8E97B8) : MolaRenk.altin,
      strokeWidth: c.soluk
          ? 4.5
          : switch (c.desen) {
              CizgiDeseni.noktali => 6,
              CizgiDeseni.duz => 5,
              CizgiDeseni.kesik => 4,
            },
      borderColor: duz ? MolaRenk.zemin : const Color(0x00000000),
      borderStrokeWidth: duz ? 2 : 0,
      pattern: switch (c.desen) {
        CizgiDeseni.noktali => const StrokePattern.dotted(spacingFactor: 1.6),
        CizgiDeseni.duz => const StrokePattern.solid(),
        CizgiDeseni.kesik => StrokePattern.dashed(segments: const [10, 8]),
      },
    );
  }

  /// Telefondaki 3B harita: aynı pinler, çit ve rota Mapbox katmanlarında.
  Widget _ucBoyutluHarita(
    List<YakinMekan> gorunenler,
    RotaHedefi? rota,
    List<LatLng> rotaCizgisi,
    List<Mekan> kalanDuraklar,
  ) {
    // Önce bütün yerler gruplanır, sonra ekranda ve hemen yakınında olanlar
    // haritaya verilir: kaydırırken grupların sayısı ve yeri değişmez.
    // Ekran başka bir nedenle yenilenince (konum, gelen fotoğraf) seçili alan
    // yerinde kalır; harita aynı pinleri boşuna yeniden hazırlamaz.
    final simdiki = _kamera3b.alan(MediaQuery.sizeOf(context));
    if (simdiki == null ||
        _pinAlani == null ||
        _pinAlaniOlcegi != _yakinlik ||
        _pinAlani!.tasiyorMu(simdiki, pay: _tazelemePayi)) {
      _pinAlani = simdiki;
      _pinAlaniOlcegi = _yakinlik;
    }
    final alan = _pinAlani;
    final hepsi = _kumeler(gorunenler);
    final adlar = _grupAdlari(hepsi);
    final kumeler = [
      for (final k in hepsi)
        if (alan == null ||
            _oneCikanMi(k.bas.mekan.id) ||
            k.bas.mekan.id == rota?.mekanId ||
            alan.iceriyorMu(k.bas.mekan.konum, pay: _pinPayi))
          k,
    ];
    _sonKumeler = kumeler;
    final fotoIstenecek = _fotoIstenecekler(kumeler);
    final gorunumler = <String, PinGorunumu>{};
    String kaydet(PinGorunumu g) {
      gorunumler[g.anahtar] = g;
      return g.anahtar;
    }

    final pinler = [
      for (final k in kumeler)
        HaritaPini(
          id: k.bas.mekan.id,
          konum: k.bas.mekan.konum,
          etiket: adlar[k],
          secili: _oneCikanMi(k.bas.mekan.id),
          tarihi: k.bas.mekan.tur.tarihiMi,
          yakin:
              _rota.tarif != null &&
              _konum != null &&
              metreArasi(_konum!, k.bas.mekan.konum) <= tarifParlamaMetresi,
          opaklik: k.uyeler.every((u) => widget.listelerim.ugradiMi(u.mekan.id))
              ? 0.5
              : 1,
          gorsel: kaydet(
            PinGorunumu.mekan(
              renk: turRengi(k.bas.mekan.tur),
              simge: mekanSimgesi(k.bas.mekan),
              secili: _oneCikanMi(k.bas.mekan.id),
              adet: k.uyeler.length,
              tamSayi: grupOlcegi(_yakinlik) == GrupOlcegi.ilce,
              foto: _pinFotosu(
                k.bas.mekan,
                iste: fotoIstenecek.contains(k.bas.mekan.id),
              ),
              fotoId: k.bas.mekan.id,
            ),
          ),
        ),
      for (final (i, b) in _sureBalonlari().indexed)
        HaritaPini(
          id: 'yol:$i',
          konum: b.$1,
          secili: true,
          gorsel: kaydet(b.$2),
        ),
      for (final h in _gorunenHizmetler(rotaCizgisi))
        HaritaPini(
          id: 'hizmet:${h.id}',
          konum: h.konum,
          gorsel: kaydet(
            PinGorunumu.hizmet(
              simge: hizmetSimgesi(h),
              renk: hizmetRengi(h.tur),
            ),
          ),
        ),
      if (_balonGoster)
        for (final n in _nabiz!.balonlar)
          HaritaPini(
            id: 'not:${n.id}',
            konum: n.nokta,
            secili: true,
            gorsel: kaydet(
              PinGorunumu.balon(
                balonBaslik: n.yerAdi,
                balonMetin: n.metin,
                acik: _nabiz!.acikNot == n.id,
              ),
            ),
          ),
    ];
    final isaretler = [
      if (_konum != null)
        HaritaIsareti(
          id: 'konum',
          konum: _konum!,
          gorsel: kaydet(
            PinGorunumu.konum(
              simge: rota != null && !_rota.uzunOneri
                  ? ulasimIkonu(_rota.ulasim)
                  : null,
            ),
          ),
        ),
      if (_aramaKontrol.secilen != null)
        HaritaIsareti(
          id: 'adres',
          konum: _aramaKontrol.secilen!.konum,
          gorsel: kaydet(const PinGorunumu.igne(simge: Icons.place)),
        ),
      if (rota != null && rota.mekanId == null)
        HaritaIsareti(
          id: 'hedef',
          konum: rota.konum,
          gorsel: kaydet(const PinGorunumu.igne(simge: Icons.place)),
        ),
      if (_elleNokta != null)
        HaritaIsareti(
          id: 'elle',
          konum: _elleNokta!,
          gorsel: kaydet(const PinGorunumu.igne(simge: Icons.push_pin)),
        ),
    ];
    final cizgiler = [
      if (rota != null && kalanDuraklar.length > 1)
        HaritaCizgisi(
          noktalar: [for (final m in kalanDuraklar) m.konum],
          desen: CizgiDeseni.kesik,
          soluk: true,
        ),
      // Seçilmeyen yollar önce çizilir; seçili yol üstte kalır.
      if (_rota.tarif == null)
        for (final y in _rota.secenekler)
          if (!identical(y, _rota.yol)) ..._yolCizgileri(y, soluk: true),
      if (rota != null && _rota.yol != null)
        ..._yolCizgileri(_rota.yol!)
      else if (rota != null && !_rota.araniyor && rotaCizgisi.length > 1)
        HaritaCizgisi(noktalar: rotaCizgisi, desen: CizgiDeseni.kesik),
    ];
    return Semantics(
      label: ceviri.haritaYerleriListeOlarakDinlemekIcin,
      child: MapboxZemin(
        kamera: _kamera3b,
        baslangic: _bolge.merkez,
        yakinlik: _bolge.yakinlik,
        icerik: HaritaIcerigi(
          pinler: pinler,
          isaretler: isaretler,
          cizgiler: cizgiler,
          cit: _merkez != null && _etkinYaricap != null
              ? HaritaCiti(merkez: _merkez!, yaricap: _etkinYaricap!)
              : null,
          // Uzaktan sis görünmez; son gönderilen kalır.
          sis: _kesif.sisGeoJson(
            merkez: _yakinlik < 14.5 ? null : _haritaOrtasi(),
          ),
        ),
        gorunumler: gorunumler,
        logoPayi: _bantGorunur
            // Bandın köşelerinin hemen üstü (Müslüm: "Mapbox yazısı ve İ
            // sembolünü bizim banner a yakın konumlandır").
            ? MediaQuery.viewPaddingOf(context).bottom +
                  AltBant.kucukYukseklik -
                  2
            : rota != null
            ? _rotaAlani.alt + 6
            : MediaQuery.viewPaddingOf(context).bottom + 6,
        atifSolda: rota != null,
        pusulaPayi: rota != null ? _rotaAlani.ust + 10 : 150,
        solPay: rota != null ? _rotaAlani.sol : 0,
        pineDokunuldu: (id) {
          if (id.startsWith('yol:')) {
            _rota.yolSec(int.tryParse(id.substring(4)) ?? -1);
            return;
          }
          if (id.startsWith('not:')) {
            final nid = int.tryParse(id.substring(4));
            if (nid != null) _notaDokunuldu(nid);
            return;
          }
          if (id.startsWith('hizmet:')) {
            final hid = id.substring(7);
            for (final h in widget.hizmetler) {
              if (h.id == hid) return _hizmeteDokunuldu(h);
            }
            return;
          }
          for (final k in _sonKumeler) {
            if (k.bas.mekan.id == id) {
              _kumeyeDokunuldu(k);
              return;
            }
          }
        },
        elleOynatildi: _tarifteKaydirildi,
        bosaDokunuldu: _yolaDokunuldu,
        kameraDegisti: (merkez, yakinlik) {
          // Parmakla yakınlaşıp uzaklaşırken ekran her adımda yeniden
          // kurulursa harita kasıyordu (22 Aralık). Pinler ve gruplar
          // kamera kısa bir süre durunca yenilenir.
          if (_yaklasiyor) return;
          if ((yakinlik - _yakinlik).abs() > 0.02) {
            _olcekZamanlayici?.cancel();
            _olcekZamanlayici = Timer(
              const Duration(milliseconds: 120),
              () => _olcegiAl(yakinlik),
            );
            return;
          }
          // Yana kaydırırken gruplar aynı kalır; yalnız yeni görünecek
          // pinler, kaydırma sürerken de gelir.
          if (_yakinlikZamanlayici?.isActive ?? false) return;
          final yeni = _kamera3b.alan(MediaQuery.sizeOf(context));
          final eski = _pinAlani;
          if (yeni == null ||
              (eski != null && !eski.tasiyorMu(yeni, pay: _tazelemePayi))) {
            return;
          }
          _yakinlikZamanlayici = Timer(const Duration(milliseconds: 150), () {
            if (mounted) setState(() {});
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    MapboxKamera.hareketAzalt = MediaQuery.disableAnimationsOf(context);
    // Şehrin nabzı bakılan şehrin notlarını okur; sunucu girişten sonra
    // hazır olabilir.
    if (_nabiz == null && widget.esitleyici?.sunucu != null) {
      _nabiz = SehrinNabzi(
        sunucu: widget.esitleyici!.sunucu,
        saat: () => uygulamaSaati(),
      )..addListener(_kontrolDegisti);
    }
    _nabiz?.sehriSec(_gecerliSehir.id);
    final cevredekiler = _gorunenler;
    final rota = _rota.hedef;
    // Konum yokken başlangıç bilinmez: başka bir şehirden çizgi çekilmez.
    final rotaBaslangici = _merkez;
    final rotaCizgisi = rota == null
        ? const <LatLng>[]
        : _rota.yol?.noktalar ?? [?rotaBaslangici, rota.konum];
    // "Yolda" sırası: seçili yolun 200 metre yakınındakiler. Yol henüz
    // bulunmadıysa çizgi kuş uçuşudur; ona bakıp "yolda" denmez.
    final yol = _rota.yol;
    final istenen = rota == null ? const <Mekan>{} : _istenenler.toSet();
    final yolUstu = rota == null || yol == null
        ? const <YoldakiYer>[]
        // Vapurla geçilen yerin kıyısı "yolda" sayılmaz.
        : _yoldaBellegi
              .al(
                [yol.noktalar, widget.mekanlar, rota.mekanId],
                () => parcalarUstundekiler(
                  [
                    for (final p in yol.parcalar)
                      if (!p.vapur) p.noktalar,
                  ],
                  widget.mekanlar,
                  haric: rota.mekanId,
                ),
              )
              .where((y) => istenen.contains(y.mekan))
              // Rotam'ın kendi durakları da yol üstü listesine girmez.
              .where((y) => !_rotam.iceriyorMu(y.mekan.id))
              .toList();
    // Haritadaki pinler eksilmez (Müslüm: "Haritadan eksiltme ama"): rotanın
    // çit mesafesi kadar çevresindeki yerler çitin dışında olsa da görünür.
    final rotaCevresi = rota == null
        ? const <Mekan>[]
        : [
            for (final y in _cevreBellegi.al(
              [
                if (yol == null) ...rotaCizgisi else yol.noktalar,
                widget.mekanlar,
                _yaricap,
                rota.mekanId,
              ],
              () => yolUstundekiler(
                rotaCizgisi,
                widget.mekanlar,
                esikMetre: _yaricap,
                haric: rota.mekanId,
              ),
            ))
              if (istenen.contains(y.mekan)) y.mekan,
          ];
    final kalanDuraklar = _kalanDuraklar;
    final gorunenler = [
      ...cevredekiler,
      // Bir yer hem durak hem yol üstü olabilir; bir kez eklenir.
      for (final m in {
        // Hedefin kendisi de: çitin dışındaysa rota pinsiz bir boşlukta
        // bitiyordu.
        for (final m in [
          if (rota != null) ?_hedefYeri(rota),
          for (final d in _rota.araDuraklar) ?_hedefYeri(d),
          ...kalanDuraklar,
          ...rotaCevresi,
          for (final y in yolUstu) y.mekan,
        ])
          m.id: m,
      }.values)
        if (!cevredekiler.any((y) => y.mekan.id == m.id))
          YakinMekan(m, _merkez == null ? -1 : metreArasi(_merkez!, m.konum)),
    ];
    final bolgeBos =
        _uzaktan && !_istenenler.any((m) => _bolge.iceriyorMu(m.konum));
    final cevreBos =
        !_uzaktan && !_aramaVar && rota == null && cevredekiler.isEmpty;
    final ust = MediaQuery.paddingOf(context).top;
    final alt = MediaQuery.viewPaddingOf(context).bottom;
    // Alt bant görünürken bildirimler bandın ve kürenin üstünde açılır;
    // yürüyüş özeti bandı örtüyordu (Müslüm'ün ekran görüntüsü, 27 Aralık).
    final tema = Theme.of(context);
    return Theme(
      data: rota != null
          ? tema.copyWith(
              snackBarTheme: tema.snackBarTheme.copyWith(
                insetPadding: _rotaBildirimYeri(context),
              ),
            )
          : !_bantGorunur
          ? tema
          : tema.copyWith(
              snackBarTheme: tema.snackBarTheme.copyWith(
                insetPadding: EdgeInsets.fromLTRB(
                  15,
                  5,
                  15,
                  10 + kureAyari.cap + 12,
                ),
              ),
            ),
      child: PopScope(
        canPop: _oncekiGorusler.isEmpty || rota != null,
        onPopInvokedWithResult: (cikti, _) {
          if (!cikti) _oncekiGoruseDon();
        },
        child: Scaffold(
          // Arama yazarken açılan klavye alttaki çubukları yukarı itip arama
          // sonuçlarının üstüne bindirmesin; sonuçlar ekranın üstünde durur.
          resizeToAvoidBottomInset: false,
          body: Stack(
            children: [
              Positioned.fill(
                child: Listener(
                  onPointerDown: _haritaDokunuldu,
                  onPointerMove: _haritaKaydi,
                  onPointerUp: _haritaBirakildi,
                  onPointerCancel: _haritaBirakildi,
                  child: _ucBoyutlu
                      ? _ucBoyutluHarita(
                          gorunenler,
                          rota,
                          rotaCizgisi,
                          kalanDuraklar,
                        )
                      : FlutterMap(
                          mapController: _harita,
                          options: MapOptions(
                            initialCenter: _bolge.merkez,
                            initialZoom: _bolge.yakinlik,
                            backgroundColor: MolaRenk.zemin,
                            onTap: (_, k) => _yolaDokunuldu(k),
                            onPositionChanged: (kamera, elle) {
                              if (elle) _tarifteKaydirildi();
                              if ((kamera.zoom - _yakinlik).abs() > 0.25) {
                                setState(() => _yakinlik = kamera.zoom);
                                _gecilenGorusleriUnut();
                              }
                            },
                          ),
                          children: [
                            if (widget.karoGoster && _karo.varMi)
                              TileLayer(
                                urlTemplate: _karo.adres,
                                subdomains: _karo.altAlanlar,
                                userAgentPackageName: 'com.meczupsanat.mola',
                              ),
                            if (rota != null)
                              PolylineLayer(
                                polylines: [
                                  // Rotam'ın sonraki durakları soluk kesik çizgiyle.
                                  if (kalanDuraklar.length > 1)
                                    Polyline(
                                      points: [
                                        for (final m in kalanDuraklar) m.konum,
                                      ],
                                      color: MolaRenk.altin.withValues(
                                        alpha: 0.45,
                                      ),
                                      strokeWidth: 3,
                                      pattern: StrokePattern.dashed(
                                        segments: const [6, 8],
                                      ),
                                    ),
                                  // Yürüyüş yolu noktalı, bisiklet ve scooter düz
                                  // çizgiyle; yol aranırken çizgi çizilmez.
                                  if (_rota.tarif == null)
                                    for (final y in _rota.secenekler)
                                      if (!identical(y, _rota.yol))
                                        for (final c in _yolCizgileri(
                                          y,
                                          soluk: true,
                                        ))
                                          _duzHaritaCizgisi(c),
                                  if (_rota.yol != null)
                                    for (final c in _yolCizgileri(_rota.yol!))
                                      _duzHaritaCizgisi(c)
                                  else if (!_rota.araniyor &&
                                      rotaCizgisi.length > 1)
                                    Polyline(
                                      points: rotaCizgisi,
                                      color: MolaRenk.altin,
                                      strokeWidth: 4,
                                      pattern: StrokePattern.dashed(
                                        segments: const [10, 8],
                                      ),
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
                                    color: MolaRenk.zumrut.withValues(
                                      alpha: 0.08,
                                    ),
                                    borderColor: MolaRenk.altin.withValues(
                                      alpha: 0.55,
                                    ),
                                    borderStrokeWidth: 1.2,
                                  ),
                                ],
                              ),
                            MarkerLayer(
                              // Yoldayken harita döner; pinler dik kalır.
                              rotate: true,
                              markers: [
                                // Üst üste binecek yerler tek pinde toplanır; pinin
                                // köşesinde kaç yer olduğu yazar, dokununca yaklaşır.
                                for (final k in () {
                                  final kumeler = _kumeler(gorunenler);
                                  final fotoIstenecek = _fotoIstenecekler(
                                    kumeler,
                                  );
                                  final adlar = _grupAdlari(kumeler);
                                  return [
                                    for (final k in kumeler)
                                      (
                                        k,
                                        fotoIstenecek.contains(k.bas.mekan.id),
                                        adlar[k],
                                      ),
                                  ];
                                }())
                                  Marker(
                                    point: k.$1.bas.mekan.konum,
                                    width: 56,
                                    height: 60,
                                    alignment: Alignment.topCenter,
                                    child: Semantics(
                                      button: true,
                                      label: pinEtiketi(
                                        k.$1.bas,
                                        grup: switch (k.$3) {
                                          final ad? =>
                                            ceviri
                                                .m01Yer(ad, k.$1.uyeler.length)
                                                .replaceFirst(' · ', ', '),
                                          _ => null,
                                        },
                                        digerSayisi: k.$1.uyeler.length - 1,
                                        ugrandi: widget.listelerim.ugradiMi(
                                          k.$1.bas.mekan.id,
                                        ),
                                      ),
                                      onTap: () => _kumeyeDokunuldu(k.$1),
                                      excludeSemantics: true,
                                      child: GestureDetector(
                                        key: ValueKey(
                                          'pin-${k.$1.bas.mekan.id}',
                                        ),
                                        onTap: () => _kumeyeDokunuldu(k.$1),
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            // Uğranan yerler soluk durur.
                                            Opacity(
                                              opacity:
                                                  k.$1.uyeler.every(
                                                    (u) => widget.listelerim
                                                        .ugradiMi(u.mekan.id),
                                                  )
                                                  ? 0.5
                                                  : 1,
                                              child: MolaPini(
                                                tur: k.$1.bas.mekan.tur,
                                                secili: _oneCikanMi(
                                                  k.$1.bas.mekan.id,
                                                ),
                                                adet: k.$1.uyeler.length,
                                                simge: mekanSimgesi(
                                                  k.$1.bas.mekan,
                                                ),
                                                foto: _pinFotosu(
                                                  k.$1.bas.mekan,
                                                  iste: k.$2,
                                                ),
                                              ),
                                            ),
                                            // Kümedeki öbür yerler için görünmez işaret;
                                            // testler bir yerin hangi kümede olduğunu bulur.
                                            for (final u in k.$1.uyeler)
                                              if (u.mekan.id !=
                                                  k.$1.bas.mekan.id)
                                                SizedBox.shrink(
                                                  key: ValueKey(
                                                    'uye-${u.mekan.id}',
                                                  ),
                                                ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                // Adlar pinlerin üstünde: yanındaki pin adı örtmez.
                                for (final MapEntry(key: k, value: ad)
                                    in _okunanAdlar(_kumeler(gorunenler))
                                        .entries)
                                  Marker(
                                    point: k.bas.mekan.konum,
                                    width: 200,
                                    height: 20,
                                    child: Transform.translate(
                                      offset: ad.yer,
                                      child: IgnorePointer(
                                        child: ExcludeSemantics(
                                          child: GrupAdi(ad.ad),
                                        ),
                                      ),
                                    ),
                                  ),
                                if (_balonGoster)
                                  for (final n in _nabiz!.balonlar)
                                    Marker(
                                      point: n.nokta,
                                      width: 240,
                                      height: _nabiz!.acikNot == n.id
                                          ? 200
                                          : 110,
                                      alignment: Alignment.topCenter,
                                      child: Align(
                                        alignment: Alignment.bottomCenter,
                                        child: AnlikBalon(
                                          not: n,
                                          acik: _nabiz!.acikNot == n.id,
                                          onTap: () => _notaDokunuldu(n.id),
                                        ),
                                      ),
                                    ),
                                for (final h in _gorunenHizmetler(rotaCizgisi))
                                  Marker(
                                    point: h.konum,
                                    width: 48,
                                    height: 48,
                                    child: Semantics(
                                      button: true,
                                      label: '${h.turYazisi}: ${h.gorunenAd}',
                                      onTap: () => _hizmeteDokunuldu(h),
                                      excludeSemantics: true,
                                      child: GestureDetector(
                                        key: ValueKey('hizmet-${h.id}'),
                                        behavior: HitTestBehavior.opaque,
                                        onTap: () => _hizmeteDokunuldu(h),
                                        child: Center(
                                          child: Container(
                                            width: 28,
                                            height: 28,
                                            decoration: BoxDecoration(
                                              color: MolaRenk.zemin,
                                              borderRadius:
                                                  BorderRadius.circular(8.5),
                                              border: Border.all(
                                                color: hizmetRengi(h.tur),
                                                width: 1.8,
                                              ),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: Color(0x4D000000),
                                                  blurRadius: 4,
                                                  offset: Offset(0, 1),
                                                ),
                                              ],
                                            ),
                                            child: Icon(
                                              hizmetSimgesi(h),
                                              size: h.tur == HizmetTuru.sarj
                                                  ? 17
                                                  : 16,
                                              color: hizmetRengi(h.tur),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                for (final (i, b) in _sureBalonlari().indexed)
                                  Marker(
                                    point: b.$1,
                                    width: b.$2.boyut.width,
                                    height: b.$2.boyut.height,
                                    alignment: Alignment.topCenter,
                                    child: Semantics(
                                      button: true,
                                      selected: b.$2.secili,
                                      label: b.$3,
                                      child: GestureDetector(
                                        key: ValueKey('yol-balonu-$i'),
                                        onTap: () => _rota.yolSec(i),
                                        child: _SureBalonu(gorunum: b.$2),
                                      ),
                                    ),
                                  ),
                                if (_konum != null)
                                  Marker(
                                    point: _konum!,
                                    width: 60,
                                    height: 60,
                                    child: Semantics(
                                      label: ceviri.bulundugunYer,
                                      child: NabizNokta(
                                        canli: widget.canli,
                                        simge: rota != null && !_rota.uzunOneri
                                            ? ulasimIkonu(_rota.ulasim)
                                            : null,
                                      ),
                                    ),
                                  ),
                                if (_aramaKontrol.secilen != null)
                                  Marker(
                                    point: _aramaKontrol.secilen!.konum,
                                    width: 44,
                                    height: 44,
                                    alignment: Alignment.topCenter,
                                    child: Icon(
                                      Icons.place,
                                      semanticLabel: ceviri.aradiginAdres,
                                      key: ValueKey('adres-pin'),
                                      size: 40,
                                      color: MolaRenk.bakir,
                                    ),
                                  ),
                                if (rota != null && rota.mekanId == null)
                                  Marker(
                                    point: rota.konum,
                                    width: 44,
                                    height: 44,
                                    alignment: Alignment.topCenter,
                                    child: Icon(
                                      Icons.place,
                                      size: 40,
                                      color: MolaRenk.bakir,
                                    ),
                                  ),
                                if (_elleNokta != null)
                                  Marker(
                                    point: _elleNokta!,
                                    width: 40,
                                    height: 40,
                                    alignment: Alignment.topCenter,
                                    child: Icon(
                                      Icons.push_pin,
                                      semanticLabel: ceviri.sectiginNokta,
                                      key: ValueKey('elle-nokta'),
                                      size: 34,
                                      color: MolaRenk.bakir,
                                    ),
                                  ),
                              ],
                            ),
                            if (widget.karoGoster)
                              SimpleAttributionLayer.singleLink(
                                text: _karo.atif,
                              ),
                          ],
                        ),
                ),
              ),
              // Kenarları karartan ve alttan ılık bakır ışık veren örtü:
              // harita bir kâğıt gibi ortada parlasın.
              // Gündüz görünümünde örtü parşömen rengindedir.
              // Rota ekranında örtü yok: yolun her yeri aynı açıklıkta görünsün.
              if (rota == null)
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: const Alignment(0, 0.15),
                          radius: 1.05,
                          colors: etkinPalet.gunduz
                              ? const [Color(0x00E9DEC8), Color(0x88E9DEC8)]
                              : const [Color(0x0003192A), Color(0x9903192A)],
                          stops: const [0.55, 1],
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
                        colors: [Color(0x33E08A4F), Color(0x00E08A4F)],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                // Rota ekranında yalnız durum çubuğunun arkası kararır.
                height: rota == null ? ust + 300 : ust + 60,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: etkinPalet.gunduz
                            ? const [Color(0xE6F5EFE2), Color(0x00F5EFE2)]
                            : const [Color(0xE603192A), Color(0x0003192A)],
                      ),
                    ),
                  ),
                ),
              ),
              const PositionedDirectional(
                start: 8,
                top: 0,
                bottom: 0,
                child: IgnorePointer(child: Center(child: _HizYazisi())),
              ),
              if (_noktaSeciliyor)
                Positioned.fill(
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
                // Yatay telefonda rota kutuları solda, harita sağda durur.
                right: rota != null && _yandaMi
                    ? MediaQuery.sizeOf(context).width / 2 + 12
                    : 12,
                child: _BoyutBildiren(
                  degisti: (b) => _boyDegisti(ustKenar: ust + 8 + b.height),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (rota != null && _rota.tarif != null)
                        _DonusSeridi(hedef: rota, tarif: _rota.tarif!)
                      else if (rota != null)
                        _RotaBasligi(
                          hedef: rota,
                          nereden: _elleNokta != null
                              ? ceviri.sectiginNokta2
                              : ceviri.konumundan,
                          ikon: _hedefYeri(rota) == null
                              ? Icons.place
                              : mekanSimgesi(_hedefYeri(rota)!),
                          renk: _hedefYeri(rota) == null
                              ? MolaRenk.bakir
                              : turRengi(_hedefYeri(rota)!.tur),
                          kapat: _rotayiKapat,
                          durakBilgisi: !_rotam.suruyor
                              ? _araDurakYazisi()
                              : ceviri.rotamDurak01(
                                  _rotam.sira + 1,
                                  _rotam.duraklar.length,
                                ),
                        )
                      else
                        _UstSerit(
                          genis: _aramaGenis,
                          arama: Row(
                            children: [
                              Expanded(
                                child: CamKutu(
                                  bulanik: false,
                                  dolgu: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: TextField(
                                          key: const ValueKey('arama'),
                                          controller: _arama,
                                          focusNode: _aramaOdak,
                                          textInputAction:
                                              TextInputAction.search,
                                          onChanged: _aramaDegisti,
                                          style: TextStyle(
                                            color: MolaRenk.metin,
                                          ),
                                          decoration: InputDecoration(
                                            // İnce arama çubuğu (Müslüm, 25 Aralık);
                                            // dokunma alanı en az 48 piksel.
                                            isDense: true,
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                  vertical: 12,
                                                ),
                                            prefixIconConstraints:
                                                const BoxConstraints(
                                                  minWidth: 38,
                                                  minHeight: 36,
                                                ),
                                            suffixIconConstraints:
                                                const BoxConstraints(
                                                  minWidth: 38,
                                                  minHeight: 36,
                                                ),
                                            hintText: widget.yolServisi == null
                                                ? ceviri.birYerAra
                                                : ceviri.birYerYaDaAdresAra,
                                            hintStyle: TextStyle(
                                              color: MolaRenk.metinIkincil,
                                            ),
                                            border: InputBorder.none,
                                            prefixIcon: _aramaGenis
                                                ? IconButton(
                                                    key: const ValueKey(
                                                      'arama-kapat',
                                                    ),
                                                    tooltip:
                                                        ceviri.aramayiKapat,
                                                    icon: Icon(
                                                      Icons.arrow_back,
                                                      color: MolaRenk.altin,
                                                    ),
                                                    onPressed: _aramayiKapat,
                                                  )
                                                : Icon(
                                                    Icons.search,
                                                    color: MolaRenk.altin,
                                                  ),
                                            suffixIcon: _aramaVar
                                                ? IconButton(
                                                    tooltip:
                                                        ceviri.aramayiTemizle,
                                                    icon: const Icon(
                                                      Icons.close,
                                                    ),
                                                    onPressed: () {
                                                      _arama.clear();
                                                      _aramaDegisti('');
                                                    },
                                                  )
                                                : null,
                                          ),
                                        ),
                                      ),
                                      if (!_aramaGenis)
                                        _MenuDugmesi(menuAc: _menuyuAc),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (rota == null &&
                          _aramaVar &&
                          (_aramaKontrol.adresler.isNotEmpty ||
                              _molaEslesen.isNotEmpty))
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: CamKutu(
                            key: const ValueKey('adres-sonuclari'),
                            dolgu: const EdgeInsets.symmetric(vertical: 4),
                            child: Material(
                              type: MaterialType.transparency,
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxHeight:
                                      MediaQuery.sizeOf(context).height * 0.4,
                                ),
                                child: SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      for (final m in _molaEslesen)
                                        ListTile(
                                          key: ValueKey('mola-sonuc-${m.id}'),
                                          dense: true,
                                          leading: Icon(
                                            turIkonu(m.tur),
                                            color: turRengi(m.tur),
                                          ),
                                          title: Text(m.ad),
                                          subtitle: Text(
                                            _merkez == null
                                                ? ceviri.molaYeri
                                                : ceviri.molaYeri0(
                                                    mesafeYazisi(
                                                      metreArasi(
                                                        _merkez!,
                                                        m.konum,
                                                      ),
                                                    ),
                                                  ),
                                          ),
                                          trailing: m.kapali
                                              ? KapaliEtiketi(
                                                  tehlikeli: m.tehlikeli,
                                                )
                                              : null,
                                          onTap: () => _molaSonucunaGit(m),
                                        ),
                                      for (
                                        var i = 0;
                                        i < _aramaKontrol.adresler.length;
                                        i++
                                      )
                                        ListTile(
                                          key: ValueKey('adres-$i'),
                                          dense: true,
                                          leading: Icon(
                                            Icons.place_outlined,
                                            color: MolaRenk.bakir,
                                          ),
                                          title: Text(
                                            _aramaKontrol.adresler[i].ad,
                                          ),
                                          subtitle:
                                              _aramaKontrol
                                                  .adresler[i]
                                                  .ayrinti
                                                  .isEmpty
                                              ? null
                                              : Text(
                                                  _aramaKontrol
                                                      .adresler[i]
                                                      .ayrinti,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                          onTap: () => _adresSec(
                                            _aramaKontrol.adresler[i],
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (rota == null && !_aramaVar) ...[
                        const SizedBox(height: 8),
                        _CipSirasi(
                          children: [
                            if (_konumKontrol.duraklatildi)
                              _Hap(
                                anahtar: const ValueKey('takip-duraklatildi'),
                                ikon: Icons.location_disabled,
                                ikonRengi: MolaRenk.uyari,
                                yazi: ceviri.takipDurduSurdur,
                                onTap: _takibiDegistir,
                              ),
                            _Hap(
                              anahtar: const ValueKey('bolge-sec'),
                              ikon: _uzaktan
                                  ? Icons.travel_explore
                                  : _elleNokta != null
                                  ? Icons.push_pin
                                  : Icons.my_location,
                              yazi: _uzaktan
                                  ? _bolge.ad
                                  : '${_elleNokta != null ? ceviri.sectiginNokta2 : ceviri.cevrem}'
                                        ' · ${mesafeYazisi(_yaricap)}',
                              acilir: true,
                              onTap: _cevreyiGoster,
                            ),
                            _Hap(
                              anahtar: const ValueKey('filtre'),
                              ikon: _tekKategori?.hizmet != null
                                  ? hizmetIkonu(_tekKategori!.hizmet!)
                                  : _tekKategori?.tur != null
                                  ? turIkonu(_tekKategori!.tur!)
                                  : Icons.tune,
                              ikonRengi: _tekKategori?.hizmet != null
                                  ? hizmetRengi(_tekKategori!.hizmet!)
                                  : _tekKategori?.tur != null
                                  ? turRengi(_tekKategori!.tur!)
                                  : MolaRenk.altin,
                              yazi: switch (_kategoriler.length) {
                                0 => ceviri.kategori,
                                1 => _kategoriler.first.etiket,
                                final n => ceviri.m0Filtre(n),
                              },
                              secili: _kategoriler.isNotEmpty,
                              acilir: true,
                              onTap: _filtreyiGoster,
                            ),
                            _Hap(
                              anahtar: const ValueKey('acik-hapi'),
                              ikon: Icons.schedule,
                              ikonRengi: _sadeceAcik ? MolaRenk.zumrut : null,
                              yazi: ceviri.acik,
                              secili: _sadeceAcik,
                              onTap: _acikDegistir,
                            ),
                            if (_simdikiHava() case final h?)
                              _HavaHapi(hava: h, onTap: _havaNotunuGoster),
                            _Hap(
                              anahtar: const ValueKey('kac-dakikam-hapi'),
                              ikon: Icons.timer_outlined,
                              ikonRengi: MolaRenk.zumrut,
                              yazi: ceviri.kacDakikamVar,
                              onTap: _kacDakikam,
                            ),
                            // Alt bant görünürken Rotam orada durur.
                            if (widget.listelerim.rotam.isNotEmpty &&
                                !_bantGorunur)
                              _Hap(
                                anahtar: const ValueKey('rotam'),
                                ikon: Icons.route,
                                yazi: ceviri.rotam0(
                                  widget.listelerim.rotam.length,
                                ),
                                onTap: _rotamiGoster,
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
                                Icon(
                                  Icons.touch_app,
                                  size: 18,
                                  color: MolaRenk.altin,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _eksikYerIcin
                                        ? ceviri.eksikYeriNisangahinAltinaGetir
                                        : ceviri
                                              .haritayiKaydirNisangahiIstediginYereGetir,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () => setState(() {
                                    _noktaSeciliyor = false;
                                    _eksikYerIcin = false;
                                  }),
                                  child: Text(ceviri.vazgec),
                                ),
                                FilledButton(
                                  key: const ValueKey('noktayi-sec'),
                                  onPressed: _noktayiSec,
                                  child: Text(
                                    _eksikYerIcin
                                        ? ceviri.burasi
                                        : ceviri.burayiSec,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else if (_uzaktan && _konum == null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: KuculenBilgi(
                            key: const ValueKey('bolge-disi-bilgi'),
                            metin: _konumYoksaMetin(),
                            kisa: _konumKontrol.araniyor
                                ? ceviri.konumAraniyor
                                : ceviri.konumYok,
                            eylem: !_konumKontrol.araniyor
                                ? TextButton(
                                    key: const ValueKey('konum-coz'),
                                    onPressed: _konumSorununuGider,
                                    child: Text(switch (_konumKontrol.sorun) {
                                      KonumSorunu.kapali => ceviri.ac2,
                                      KonumSorunu.izinYok ||
                                      KonumSorunu.kaliciIzinYok =>
                                        ceviri.izinVer,
                                      null => ceviri.tekrarDene,
                                    }),
                                  )
                                : null,
                          ),
                        )
                      else if (bolgeBos)
                        Padding(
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
                                  child: Text(
                                    ceviri.buBolgeninYerleriHazirlaniyor,
                                  ),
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
                                Icon(
                                  Icons.explore_outlined,
                                  size: 18,
                                  color: MolaRenk.altin,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _yaricap < yaricapSecenekleri.last
                                        ? ceviri.m0CevrendeSimdilikBirYerYok(
                                            mesafeYazisi(_yaricap),
                                          )
                                        : ceviri.cevrendeSimdilikBirMolaYeriYok,
                                  ),
                                ),
                                TextButton(
                                  onPressed: _cevreyiGoster,
                                  child: Text(ceviri.gozAt),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              if (_bantGorunur)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: ValueListenableBuilder(
                    valueListenable: _haritaKayiyor,
                    builder: (context, kayiyor, bant) => AnimatedSlide(
                      offset: kayiyor ? const Offset(0, 1.3) : Offset.zero,
                      duration: MediaQuery.disableAnimationsOf(context)
                          ? Duration.zero
                          : const Duration(milliseconds: 200),
                      curve: Curves.easeOut,
                      child: bant,
                    ),
                    child: AltBant(
                      altDolgu: alt,
                      listelerAc: _listelerimiGoster,
                      defterAc: _defteriGoster,
                      // Yarı saydam, küçük düzen (Müslüm: "Transparan daha iyi.
                      // Desenlideki düzeni ona uygulayalım").
                      kucuk: true,
                      rotamAc: _rotamiGoster,
                      rotamSayisi: widget.listelerim.rotam.length,
                      konumAc: _konumumaDon,
                      konumIpucu: _rota.tarif != null
                          ? ceviri.beniIzle
                          : ceviri.konumumaDon,
                      konumIkonu: _rota.tarif != null
                          ? Icons.gps_fixed
                          : Icons.my_location,
                      konumVurgulu: _rota.tarifSerbest,
                      kureCapi: kureAyari.cap,
                      kure: _nabiz == null
                          ? null
                          : SehrinNabziKuresi(
                              canli: _nabiz!.canli,
                              onTap: () => _sehriGoster(
                                _gecerliSehir,
                                yalnizPaylasimlar: true,
                              ),
                            ),
                    ),
                  ),
                ),
              if (rota != null)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: _rotaAlti(rota, rotaBaslangici, yolUstu, alt),
                )
              else
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: _bantGorunur ? alt + kureAyari.cap + 10 : 20 + alt,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      ..._altBildirimler(),
                      if (!_bantGorunur)
                        Padding(
                          padding: EdgeInsetsDirectional.only(
                            end: 4,
                            bottom: _aramaKontrol.secilen == null ? 8 : 12,
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Şehrin nabzı: altta ortada; yakında yeni not varsa atar.
                              if (_nabiz != null)
                                SehrinNabziKuresi(
                                  canli: _nabiz!.canli,
                                  onTap: () => _sehriGoster(
                                    _gecerliSehir,
                                    yalnizPaylasimlar: true,
                                  ),
                                ),
                              Align(
                                alignment: AlignmentDirectional.centerEnd,
                                child: _konumDugmesi(),
                              ),
                            ],
                          ),
                        ),
                      if (_aramaKontrol.secilen != null)
                        _AdresKarti(
                          adres: _aramaKontrol.secilen!,
                          metre: _merkez == null
                              ? null
                              : metreArasi(
                                  _merkez!,
                                  _aramaKontrol.secilen!.konum,
                                ),
                          yolTarifi: () => _rotayaBasla(
                            RotaHedefi(
                              ad: _aramaKontrol.secilen!.ad,
                              konum: _aramaKontrol.secilen!.konum,
                            ),
                          ),
                          kapat: () => _aramaKontrol.secimiBirak(),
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
}

/// Listelerde kalıcı kapalı yerin yanına konan küçük "Kapalı" etiketi.
class KapaliEtiketi extends StatelessWidget {
  const KapaliEtiketi({super.key, this.tehlikeli = false});

  /// Tehlikeli yerde "Kapalı" yerine "Tehlikeli" yazar.
  final bool tehlikeli;

  @override
  Widget build(BuildContext context) => Text(
    tehlikeli ? ceviri.tehlikeli : ceviri.kapali,
    style: TextStyle(
      color: MolaRenk.uyari,
      fontSize: 12,
      fontWeight: FontWeight.w600,
    ),
  );
}
