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
import '../harita/harita_icerigi.dart';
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
import '../servis/yokus.dart';
import '../veri/hizmet_noktalari.dart';
import '../veri/sarj_noktalari.dart';
import '../veri/sarj_noktalari_istanbul.dart';
import '../veri/semtler.dart';
import '../veri/yemek_turleri.dart';
import '../servis/mesafe.dart';
import '../servis/sesli_tetik.dart';
import '../servis/yol_servisi.dart';
import '../durum/gorunum.dart';
import '../tema.dart';
import '../veri/pilot_bolgeler.dart';
import 'alt_bant.dart';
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

part 'harita_kartlari.dart';
part 'harita_seritleri.dart';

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
  Timer? _yakinlikZamanlayici;

  /// Telefonda harita Mapbox'ın 3B motoruyla çizilir; web ve testler düz
  /// karo haritayı kullanır.
  bool get _ucBoyutlu =>
      widget.karoGoster &&
      _karo.mapboxMu &&
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  /// Kamerayı bir noktaya taşır; hangi harita çiziliyorsa ona.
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
          content: Text(
            dil(
              'Saati bilinmeyen yerler bu filtrede gösterilmiyor.',
              'Places with unknown hours are not shown in this filter.',
            ),
          ),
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
  bool _haritaKayiyor = false;
  Offset? _kaymaBasi;
  Timer? _bantDonusu;

  void _haritaDokunuldu(PointerDownEvent e) {
    _kaymaBasi = e.position;
    _bantDonusu?.cancel();
  }

  void _haritaKaydi(PointerMoveEvent e) {
    final bas = _kaymaBasi;
    if (_haritaKayiyor || bas == null) return;
    if ((e.position - bas).distance < 14) return;
    setState(() => _haritaKayiyor = true);
  }

  void _haritaBirakildi(PointerEvent _) {
    _kaymaBasi = null;
    if (!_haritaKayiyor) return;
    _bantDonusu?.cancel();
    _bantDonusu = Timer(const Duration(milliseconds: 350), () {
      if (mounted) setState(() => _haritaKayiyor = false);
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

  /// Seçili yer ve yüksek puanlı yerler önce gelir; küme başı olurlar.
  List<Kume<YakinMekan>> _kumeler(List<YakinMekan> liste) {
    final l = widget.listelerim;
    int agirlik(YakinMekan y) =>
        (y.mekan.id == _seciliId ? 100 : 0) +
        (l.favorideMi(y.mekan.id) ? 50 : 0) +
        (l.radardaMi(y.mekan.id) ? 40 : 0) +
        _siralamaPuani(y.mekan);
    final sirali = [...liste]..sort((a, b) => agirlik(b).compareTo(agirlik(a)));
    // Uzaktayken ilçe, biraz yaklaşınca mahalle grupları; yakında tek tek.
    final kumeler = semtleKumele<YakinMekan>(
      sirali,
      (y) => y.mekan.konum,
      (y) => yerSemtleri[y.mekan.id],
      yakinlik: _yakinlik,
      // Uzaktayken gruplar büyür: ekranda daha az, daha okunur pin kalır,
      // harita da daha az şey çizer.
      pikselEsigi: kumeEsigi(_yakinlik),
    );
    // Önemli olan en üstte çizilsin diye ters sırada döner.
    return kumeler.reversed.toList();
  }

  /// Pindeki yerin fotoğrafı; henüz yoksa istenir, gelince pin yenilenir.
  ui.Image? _pinFotosu(Mekan m) {
    final f = PinFotolari.ortak.resim(m.id);
    if (f == null) PinFotolari.ortak.iste(m);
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
    _tasi(orta, yeni);
    setState(() => _yakinlik = yeni);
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
    _dakika = Timer.periodic(const Duration(minutes: 1), (_) {
      // Bildirimdeki "sus" düğmesine arka planda basıldıysa okunur.
      unawaited(_susma.yenile());
      _hareketsizlikKontrol();
      _gunSonuKontrol();
      _tasarrufGuncelle();
      _havaKontrol();
      unawaited(puanGidisleriniYenile());
      unawaited(gosteriPrograminiYenile());
    });
    if (widget.karsilama == null) _karsilama.yukle();
    unawaited(_susma.yenile());
    unawaited(
      _kesif.yukle().then((_) {
        if (mounted) setState(() {});
      }),
    );
    _konumuBaslat();
  }

  void _kontrolDegisti() {
    if (mounted) setState(() {});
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
    setState(() {
      if (rota?.mekanId != null &&
          widget.listelerim.istenmiyorMu(rota!.mekanId!)) {
        _rota.hedef = null;
        _rota.yol = null;
      }
    });
  }

  /// Bu telefondaki hesap yönetici mi; menüde yönetici satırlarını açar.
  bool _yonetici = false;

  /// Şehrin nabzı: bulunulan şehrin anlık notları; küre ve balonlar.
  SehrinNabzi? _nabiz;

  /// Yol tarifinde yürürken balon çıkmaz; telefon cepte kalsın.
  bool get _balonGoster => _nabiz != null && _rota.tarif == null;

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
        SnackBar(
          content: Text(
            dil(
              'Şu an olmadı, internetini kontrol edip yeniden dene.',
              'That did not work; check your connection and try again.',
            ),
          ),
        ),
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

  /// Radarındaki yerlerin şehrine gelince ve aylar sonra favori bir yerin
  /// semtine dönünce birer kez haber verir.
  void _karsilamaKontrol(LatLng k, DateTime simdi) {
    if (!mounted) return;
    // Şehre geliş haberi gece ve "Bugün sus" açıkken bekler; sabah ya da
    // susma bitince ilk konumda verilir. Araçla gelmek olağan, engel değil.
    if (geceMi(simdi) || _susma.susuyorMu(simdi)) return;
    final l = widget.listelerim;
    final sehir = bolgeBul(_bolgeler, k);
    final gidecekler = _karsilama.sehreGelis(
      sehir,
      widget.mekanlar,
      radar: l.radar,
      ugranan: l.ugrananlar,
      sevilen: {
        for (final id in l.favoriler)
          if (!l.istenmiyorMu(id)) id,
      },
    );
    final sevilenler = _karsilama.gelistekiSevilenler;
    // Şehre gelince tek bildirim: gidecekler, sevilenler ya da ikisi birden.
    if (sehir != null && (gidecekler.isNotEmpty || sevilenler.isNotEmpty)) {
      _radarKarsilama = (sehir, gidecekler);
      _sevdiklerKarsilama = (sehir, sevilenler);
      final String baslik;
      final String govde;
      final String yuk;
      final VoidCallback ac;
      if (gidecekler.isNotEmpty && sevilenler.isNotEmpty) {
        baslik = dil(
          'Bu şehirde sevdiğin ve gitmek istediğin yerler var',
          'There are places you love and places you want to visit in this city',
        );
        govde = dil(
          'Gitmek istediğin ${gidecekler.length} yer, sevdiğin '
              '${sevilenler.length} yer seni bekliyor.',
          '${sayili(gidecekler.length, 'place')} you want to visit and '
              '${sayili(sevilenler.length, 'place')} you love are waiting for you.',
        );
        yuk = sehirYuku;
        ac = _sehirListesiGoster;
      } else if (gidecekler.isNotEmpty) {
        baslik = dil(
          'Bu şehirde gitmek istediğin yerler var',
          'There are places you want to visit in this city',
        );
        govde = radarCumlesi(sehir.ad, gidecekler);
        yuk = radarYuku;
        ac = _radarListesiGoster;
      } else {
        baslik = dil(
          'Bu şehirde sevdiğin yerler var',
          'There are places you love in this city',
        );
        govde = sevdiklerCumlesi(sevilenler);
        yuk = sevdiklerYuku;
        ac = _sevdiklerListesiGoster;
      }
      _haberVer(
        anahtar: 'radar-karsilama',
        baslik: baslik,
        govde: govde,
        yuk: yuk,
        eylem: dil('Göster', 'Show'),
        ac: ac,
      );
      // Şehre geliş haberi verildiyse aynı anda bir de "eski dost" haberi
      // gelmesin.
      return;
    }
    final favoriler = [
      for (final m in widget.mekanlar)
        if (l.favorideMi(m.id) && !l.istenmiyorMu(m.id)) m,
    ];
    final donulen = _karsilama.mudavim(k, favoriler, simdi);
    if (donulen.isNotEmpty) {
      final m = donulen.first;
      final metre = metreArasi(k, m.konum);
      _haberVer(
        anahtar: 'mudavim-haberi',
        baslik: dil(
          'Yakında eski bir dostun var',
          'An old favourite is nearby',
        ),
        govde: mudavimCumlesi(m, metre),
        yuk: m.id,
        eylem: dil('Aç', 'Open'),
        ac: () => _pineDokunuldu(YakinMekan(m, metre)),
      );
    }
  }

  void _haberVer({
    required String anahtar,
    required String baslik,
    required String govde,
    required String yuk,
    required String eylem,
    required VoidCallback ac,
  }) {
    if (_onPlanda) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          key: ValueKey(anahtar),
          duration: const Duration(seconds: 10),
          content: Text('$baslik. $govde'),
          action: SnackBarAction(label: eylem, onPressed: ac),
        ),
      );
    } else {
      widget.bildirimci?.karsilamaGoster(baslik, govde, yuk);
    }
  }

  /// Yürüme hızındaki adımlar puan getirir; araç ya da konum sıçraması
  /// sayılmaz.
  void _adimSay(LatLng k, DateTime simdi) {
    final onceki = _sonAdim;
    final z = _sonAdimZamani;
    if (onceki != null && z != null) {
      final metre = metreArasi(onceki, k);
      // Yerinde dururken telefonun küçük kaymaları yürüyüş sayılmaz.
      if (metre < 3) return;
      final saniye = simdi.difference(z).inMilliseconds / 1000;
      // Uzun bir aradan sonraki ilk konumla hız ölçülmez: bir saat durup
      // arabayla 500 m giden yürüyüş sayılmasın. Araçtayken hiç sayılmaz.
      if (saniye > 0 &&
          saniye <= adimAraligiSiniri &&
          !_aracta &&
          metre / saniye <= yuruyusHizSiniri) {
        _puanlar.yuruyus(metre);
        _molaPuani.yuruyus(metre);
        _dinlenme.yuruyus(metre, simdi);
      }
    }
    _sonAdim = k;
    _sonAdimZamani = simdi;
  }

  void _ugrandi(Mekan m) {
    if (!widget.listelerim.ugrandi(m.id)) return;
    _puanlar.ugrama(m.ad, mekanId: m.id);
    _damgaSetleriniOdullendir(m);
    if (_molaPuani.suruyor && _oneriler.any((o) => o.id == m.id)) {
      _testNotlari.olay(OlayTuru.oneriyeGidildi, mekanAdi: m.ad);
    }
  }

  /// Bu uğrama bir damga setini tamamladıysa bir kez 200 puan ve haber.
  void _damgaSetleriniOdullendir(Mekan m) {
    PilotBolge? sehir;
    for (final b in _bolgeler) {
      if (b.iceriyorMu(m.konum)) sehir = b;
    }
    if (sehir == null) return;
    final setAnahtari = damgaSetiAnahtari(m);
    if (setAnahtari == null) return;
    final setler = damgaSetleri([
      for (final x in widget.mekanlar)
        if (sehir.iceriyorMu(x.konum)) x,
    ], widget.listelerim.ugrananlar);
    for (final s in setler) {
      if (s.anahtar != setAnahtari || !s.tamam) continue;
      if (_puanlar.damgaSeti('${sehir.id}:${s.anahtar}', s.ad) && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              dil(
                '${sehir.ad} damga defterinde "${s.ad}" seti tamamlandı: '
                    '${Puanlar.damgaSetiPuani} puan.',
                '"${s.ad}" set complete in your ${sehir.ad} stamp book: '
                    '${Puanlar.damgaSetiPuani} points.',
              ),
            ),
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.fromLTRB(
              12,
              0,
              12,
              MediaQuery.accessibleNavigationOf(context) ? 148 : 80,
            ),
          ),
        );
      }
    }
  }

  /// Bir yerden ayrılınca "Bu mola nasıl geldi?" şeridi. Bildirim değildir;
  /// cevap verilmezse kendiliğinden kaybolur.
  void _molaHissiSor(Mekan m) {
    _hisler.soruSoruldu();
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    messenger.showSnackBar(
      SnackBar(
        key: const ValueKey('mola-hissi'),
        duration: const Duration(seconds: 20),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              dil(
                '${m.ad}: bu mola nasıl geldi?',
                '${m.ad}: how was this break?',
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              children: [
                for (final h in MolaHissi.values)
                  TextButton(
                    key: ValueKey('mola-hissi-${h.name}'),
                    onPressed: () {
                      _hisler.ekle(
                        MolaHissiKaydi(zaman: _simdi(), tur: m.tur, his: h),
                      );
                      messenger.hideCurrentSnackBar();
                    },
                    child: Text(h.etiket),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Önerilerden birine "Beni oraya götür" denince keşif puanı için o yer
  /// hedef olur.
  void _oneriRotasiBasladi(RotaHedefi hedef) {
    if (!_molaPuani.suruyor || hedef.mekanId == null) return;
    final m = _oneriler.where((o) => o.id == hedef.mekanId).firstOrNull;
    if (m == null || _molaPuani.hedef?.id == m.id) return;
    _molaPuani.hedefSecildi(m, _simdi());
    _testNotlari.olay(
      OlayTuru.oneriRotasi,
      mekanAdi: m.ad,
      dakika: kalmaDakikasi(m),
    );
  }

  /// Öneri haberinden sonra yürüyüş ve keşif puanlarını verir.
  void _molaPuaniKonum(LatLng k, DateTime simdi) {
    for (final o in _molaPuani.konum(k, simdi)) {
      switch (o.tur) {
        case OdulTuru.yuruyus:
          _puanlar.kalkis(o.puan);
          _testNotlari.olay(OlayTuru.masadanKalkti);
        case OdulTuru.hizliKalkis:
          _puanlar.hizliKalkis(o.puan);
        case OdulTuru.kesif:
          _puanlar.kesif(o.yerAdi ?? '', o.puan, mekanId: o.mekan?.id);
          if (o.mekan case final m?) widget.listelerim.kesfedildi(m.id);
          _testNotlari.olay(OlayTuru.oneriTamam, mekanAdi: o.yerAdi);
      }
      if (mounted && _onPlanda) _oduluGoster(o);
    }
  }

  void _oduluGoster(Odul o) {
    final yazi = switch (o.tur) {
      OdulTuru.yuruyus => dil(
        'Kalkıp yürüdün: ${o.puan} puan kazandın.',
        'You got up and walked: you earned ${o.puan} points.',
      ),
      OdulTuru.hizliKalkis => dil(
        'Hemen kalktığın için ${o.puan} puan daha.',
        '${o.puan} more points for getting up right away.',
      ),
      OdulTuru.kesif => dil(
        '${o.yerAdi} keşfedildi: ${o.puan} puan kazandın.',
        'You explored ${o.yerAdi}: you earned ${o.puan} points.',
      ),
    };
    // Keşiften sonra gezmeyi sürdürmek isteyene sıradaki yer: az önce
    // gezilenden farklı türde, yakındaki, uğranmamış bir yer.
    final gezilen = o.mekan;
    final sonraki = gezilen == null
        ? null
        : siradakiKesif(
            gezilen,
            _istenenler,
            ugranan: widget.listelerim.ugrananlar,
            istenmeyen: widget.listelerim.onerilmeyecekler,
            simdi: _simdi(),
          );
    final sonrakiDk = sonraki == null
        ? 0
        : yuruyusDakikasi(metreArasi(gezilen!.konum, sonraki.konum));
    if (sonraki != null) {
      _testNotlari.olay(OlayTuru.siradakiOnerildi, mekanAdi: sonraki.ad);
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        key: ValueKey('odul-${o.tur.name}'),
        duration: Duration(seconds: sonraki == null ? 4 : 12),
        content: Text(
          sonraki == null
              ? yazi
              : dil(
                  '$yazi Sıradaki: ${sonraki.ad}, $sonrakiDk dk ötede.',
                  '$yazi Next: ${sonraki.ad}, $sonrakiDk min away.',
                ),
        ),
        action: sonraki == null
            ? null
            : SnackBarAction(
                label: dil('Götür', 'Take me'),
                onPressed: () => _rotayaBasla(
                  RotaHedefi(
                    ad: sonraki.ad,
                    konum: sonraki.konum,
                    mekanId: sonraki.id,
                  ),
                ),
              ),
      ),
    );
  }

  /// Hikâye sonuna kadar dinlenince: yerin 100 m yakınındaysa şehir
  /// defterine "yerinde dinlendi" diye yazılır.
  void _hikayeBitti(Mekan m) {
    final k = _konum;
    if (k == null || metreArasi(k, m.konum) > 100) return;
    widget.listelerim.yerindeDinlendi(m.id);
  }

  /// Günü seriye işler; akşam 21.00'de o gün hareket olduysa özet verir.
  void _gunSonuKontrol() {
    if (!mounted) return;
    final simdi = _simdi();
    final gezilen = widget.listelerim.gunIcindeUgranan(simdi);
    final metre = _puanlar.bugunkuMetre;
    _seri.bugun(simdi, metre: metre, gezilen: gezilen);
    if (geceMi(simdi) || _susma.susuyorMu(simdi)) return;
    if (!_seri.ozetBekliyor(simdi)) return;
    final metin = gunSonuOzeti(
      metre: metre,
      gezilen: gezilen,
      puan: _puanlar.bugunkuPuan,
      haftalik: _seri.haftalik(simdi),
      molaCumlesi: gunlukMolaCumlesi(_hisler.bugun(simdi)),
    );
    if (metin == null) return;
    // Gösterilecek özet varsa gün işaretlenir; yoksa akşam yürüyüşü sonrası
    // yine gelebilir.
    if (!_seri.ozetZamani(simdi)) return;
    final baslik = dil('Günün özeti', 'Your day');
    if (_onPlanda) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          key: const ValueKey('gun-sonu-haberi'),
          duration: const Duration(seconds: 10),
          content: Text(metin),
          action: SnackBarAction(
            label: dil('Kartı gör', 'See card'),
            onPressed: _hatiraKartiniAc,
          ),
        ),
      );
    } else {
      widget.bildirimci?.gunSonuGoster(baslik, metin);
    }
  }

  /// Durmadan 3 km ya da 90 dakika yürüyene bir kez oturacak yer önerir.
  void _dinlenmeKontrol(LatLng k, DateTime simdi) {
    if (!mounted) return;
    if (geceMi(simdi) || _susma.susuyorMu(simdi) || _aracta) return;
    if (!_dinlenme.haberZamani(simdi)) return;
    final yerler = dinlenmeYerleri(
      k,
      _istenenler,
      istenmeyen: widget.listelerim.onerilmeyecekler,
      hassasiyet: widget.listelerim.hassasiyetler,
      simdi: simdi,
    );
    setState(() => _dinlenmeYerleri = yerler);
    _dinlenmeCapasi = k;
    final baslik = dinlenmeBasligi(_dinlenme.metre, _dinlenme.gecen(simdi));
    final yesil = yesilEsler(yerler, widget.mekanlar, simdi: simdi);
    final govde = dinlenmeCumlesi(k, yerler, yesil: yesil);
    _testNotlari.olay(
      OlayTuru.dinlenmeOnerildi,
      mekanAdi: yerler.map((m) => m.ad).join(', '),
    );
    if (_onPlanda) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          key: const ValueKey('dinlenme-haberi'),
          duration: const Duration(seconds: 12),
          content: Text('$baslik. $govde'),
          action: yerler.isEmpty
              ? null
              : SnackBarAction(
                  label: dil('Göster', 'Show'),
                  onPressed: _dinlenmeYerleriniGoster,
                ),
        ),
      );
    } else {
      widget.bildirimci?.oneriGoster(baslik, govde, [
        for (final m in yerler)
          oneriSatiri(
            k,
            m,
            hassasiyet: widget.listelerim.hassasiyetler,
            yesil: yesil[m.id],
          ),
      ], yuk: dinlenmeYuku);
    }
  }

  LatLng? _dinlenmeCapasi;

  /// Haritada görünen ulaşım, şarj ve tuvalet noktaları.
  List<HizmetNoktasi> _gorunenHizmetler(List<LatLng> rotaCizgisi) {
    // Uzaktan bakarken çit yok: ölçü bakılan şehrin ortası, kişinin kendi
    // konumu değil (Müslüm: uzaktan bakınca şarj noktaları hiç çıkmıyordu).
    final merkez = _uzaktan ? _bolge.merkez : (_merkez ?? _bolge.merkez);
    final liste = gorunenHizmetler(
      widget.hizmetler,
      merkez: merkez,
      // Çit 50 metre olsa da en yakın tuvalet ya da durak bulunabilsin.
      // Şarj noktaları seyrek: şarj seçilince ya da uzaktan bakarken
      // şehrin hepsi görünür.
      yaricapMetre: _uzaktan || _seciliHizmetler.contains(HizmetTuru.sarj)
          ? 60000
          : math.max(_etkinYaricap ?? 5000, 2000),
      yakinlik: _yakinlik,
      secili: _seciliHizmetler,
      rota: _rota.hedef == null ? const [] : rotaCizgisi,
      metre: metreArasi,
    );
    return seyrekHizmetler(liste, yakinlik: _yakinlik);
  }

  void _hizmeteDokunuldu(HizmetNoktasi h) {
    final k = _konum ?? _merkez;
    molaPaneliAc<void>(
      context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            key: ValueKey('hizmet-paneli-${h.id}'),
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(hizmetIkonu(h.tur), color: hizmetRengi(h.tur)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      h.turYazisi,
                      style: TextStyle(color: hizmetRengi(h.tur)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(h.gorunenAd, style: Theme.of(ctx).textTheme.titleLarge),
              if (k != null)
                Text(
                  mesafeYazisi(metreArasi(k, h.konum)),
                  style: TextStyle(color: MolaRenk.metinIkincil),
                ),
              const SizedBox(height: 10),
              for (final b in h.bilgiler)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(b),
                ),
              Text(
                h.kaynak ??
                    dil(
                      'Kaynak: OpenStreetMap katkıcıları',
                      'Source: OpenStreetMap contributors',
                    ),
                style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12),
              ),
              const SizedBox(height: 14),
              FilledButton(
                key: const ValueKey('hizmet-git'),
                onPressed: () {
                  Navigator.of(ctx).pop();
                  _rotayaBasla(RotaHedefi(ad: h.gorunenAd, konum: h.konum));
                },
                child: Text(dil('Beni oraya götür', 'Take me there')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Akşam ve gece yürüyüş rotasının aydınlatma özeti.
  String? _aydinlatmaYazisi(List<LatLng> yol) {
    if (_rota.yol == null || _rota.ulasim != UlasimTuru.yuruyus) return null;
    final k = yol.first;
    final isik = gunIsigi(uygulamaSaati(), k.latitude, k.longitude);
    if (isik != GunIsigi.aksam && isik != GunIsigi.gece) return null;
    return aydinlatmaOlc(yol, widget.aydinlatma.izgaralar)?.yazi;
  }

  void _rotamiGonder(RotaHedefi rota) {
    final saniye =
        _rota.yol?.saniye ??
        yuruyusDakikasi(metreArasi(_merkez ?? rota.konum, rota.konum)) * 60;
    final metin = rotaMesaji(
      hedefAd: rota.ad,
      hedef: rota.konum,
      konum: _konum,
      varis: uygulamaSaati().add(Duration(seconds: saniye.round())),
    );
    unawaited((widget.paylas ?? cihazdaPaylas)(metin));
  }

  /// Ekran okuyucu açıkken haritadaki pinlere dokunulamaz; aynı yerler
  /// uzaklığa göre sıralı bir liste olarak da açılır.
  void _yakindakileriListele() {
    final capa = _konum ?? _merkez ?? _bolge.merkez;
    final liste = [for (final y in _gorunenler) y.mekan]
      ..sort(
        (a, b) =>
            metreArasi(capa, a.konum).compareTo(metreArasi(capa, b.konum)),
      );
    _yerListesiGoster(
      kok: 'yakindaki',
      baslik: dil('Yakındaki yerler', 'Places nearby'),
      alt: liste.isEmpty
          ? dil(
              'Şu an çevrende gösterilecek bir yer yok.',
              'There are no places to show around you right now.',
            )
          : dil(
              'Haritadaki ${liste.length} yer, en yakından uzağa.',
              '${liste.length} places on the map, nearest first.',
            ),
      liste: liste.take(40).toList(),
      capa: capa,
    );
  }

  void _dinlenmeYerleriniGoster() {
    final capa = _dinlenmeCapasi ?? _merkez;
    if (_dinlenmeYerleri.isEmpty || capa == null) return;
    _yerListesiGoster(
      kok: 'dinlenme',
      baslik: dil('Biraz dinlenmeye ne dersin?', 'How about a rest?'),
      alt: dil(
        'Yakındaki açık lokanta, kafe ve parklar.',
        'Open restaurants, cafés and parks nearby.',
      ),
      liste: _dinlenmeYerleri,
      capa: capa,
    );
  }

  void _hareketsizlikKontrol() {
    if (!mounted || _konum == null) return;
    // Bir yere giderken ya da Rotam'dayken zaten yoldasın.
    if (_rota.hedef != null || _rota.varisBekleyen != null) return;
    final simdi = _simdi();
    if (geceMi(simdi)) return;
    // Kullanıcı susturduysa ya da araçtaysa haber gitmez.
    if (_susma.susuyorMu(simdi) || _aracta) return;
    // Hava çok sıcak ya da soğukken yürüyüş önerilmez; hava önerisi
    // içeride dinlenilecek yerleri gösterir.
    final hava = _hava == null ? null : simdikiHava(_hava!, simdi);
    if (hava != null && havaZorlugu(hava) != HavaZorlugu.yok) return;
    final capa = _hareketsizlik.capa;
    if (capa == null) return;
    final oneriler = hareketOnerileri(
      capa,
      widget.mekanlar,
      ugranan: widget.listelerim.ugrananlar,
      istenmeyen: widget.listelerim.onerilmeyecekler,
      favori: widget.listelerim.favoriler,
      radar: widget.listelerim.radar,
      hassasiyet: widget.listelerim.hassasiyetler,
      simdi: _simdi(),
      kesfedilen: widget.listelerim.kesfedilenler,
      oneCikan: {for (final g in bugunkuOzelGunler(simdi)) ...g.mekanlar},
      iyiGelen: _hisler.iyiGelenTurler(),
      yorgun: _hisler.yorgunMu(simdi),
      hava: hava == null
          ? OneriHavasi.bilinmiyor
          : oneriHavasi(
              yagisOlasiligi: hava.yagisOlasiligi,
              ruzgar: hava.ruzgar,
            ),
    );
    // 1., 2. ve 3. saatte birer haber; sonra bu oturuşta susulur. Çevrede
    // yer yoksa yalnız yürüyüş önerilir.
    final sira = _hareketsizlik.haberSirasi(simdi);
    if (sira == null) return;
    // Sürüklen: oturuşun ikinci haberi bir yer yerine bir yön önerir.
    final yon = sira == 2
        ? yonOnerisi(
            capa,
            widget.mekanlar,
            ugranan: widget.listelerim.ugrananlar,
            istenmeyen: widget.listelerim.onerilmeyecekler,
            simdi: simdi,
          )
        : null;
    _oneriSun(
      capa: capa,
      oneriler: yon?.yerler.take(enFazlaOneri).toList() ?? oneriler,
      baslik: oneriBasligi(_hareketsizlik.sure(simdi)),
      haber: const ValueKey('oneri-haberi'),
      sira: sira,
      govdeYerine: yon == null ? null : yonCumlesi(yon),
    );
  }

  void _oneriSun({
    required LatLng capa,
    required List<Mekan> oneriler,
    required String baslik,
    required Key haber,
    int? sira,
    String? govdeYerine,
  }) {
    final simdi = _simdi();
    setState(() => _oneriler = oneriler);
    _molaPuani.haberVerildi(capa, simdi, sira: sira);
    _sonOneriOturustan = sira != null;
    if (sira != null) _testNotlari.olay(OlayTuru.oturusHaberi);
    if (oneriler.isNotEmpty) {
      _testNotlari.olay(
        OlayTuru.oneriGosterildi,
        mekanAdi: oneriler.map((m) => m.ad).join(', '),
      );
    }
    final yesil = yesilEsler(oneriler, widget.mekanlar, simdi: simdi);
    final govde =
        govdeYerine ??
        oneriCumlesi(
          capa,
          oneriler,
          sira: sira ?? 1,
          simdi: simdi,
          yesil: yesil,
        );
    if (_onPlanda) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          key: haber,
          duration: const Duration(seconds: 12),
          content: Text('$baslik. $govde'),
          action: oneriler.isEmpty
              ? null
              : SnackBarAction(
                  label: dil('Göster', 'Show'),
                  onPressed: _onerileriGoster,
                ),
        ),
      );
    } else {
      widget.bildirimci?.oneriGoster(baslik, govde, [
        for (final m in oneriler)
          oneriSatiri(
            capa,
            m,
            hassasiyet: widget.listelerim.hassasiyetler,
            yesil: yesil[m.id],
          ),
      ], susDugmeleri: sira != null);
    }
  }

  /// Tahmini saatte bir yeniler; sabah ilk açılışta hazırlık notunu,
  /// gezerken hava zorlaşınca yakındaki serin ya da sıcak yerleri gösterir.
  Future<void> _havaKontrol() async {
    final servis = widget.havaServisi;
    // Elle seçilen nokta ya da uzaktan bakılan şehir varsa oranın havası
    // gösterilir; konum yokken de şehrin havası gelir.
    final yer = _uzaktan ? _bolge.merkez : _merkez;
    if (servis == null || yer == null || !mounted) return;
    final simdi = _simdi();
    final eski =
        _havaZamani == null ||
        simdi.difference(_havaZamani!) > const Duration(hours: 1) ||
        _havaYeri == null ||
        metreArasi(_havaYeri!, yer) > 5000;
    if (eski && !_havaAraniyor) {
      _havaAraniyor = true;
      final t = await servis.tahmin(yer);
      _havaAraniyor = false;
      if (!mounted) return;
      if (t != null && t.isNotEmpty) {
        setState(() {
          _hava = t;
          _havaZamani = simdi;
          _havaYeri = yer;
        });
      }
    }
    final saatler = _hava;
    final k = _konum;
    // Hazırlık notu ve gezerken öneri yalnız kullanıcının kendi yerinin
    // havasıyla verilir; başka şehre bakarken susar.
    if (saatler == null || k == null || _elleNokta != null) return;
    if (metreArasi(_havaYeri!, k) > 5000) return;
    _hazirlikKontrol(saatler, simdi);
    _gezerkenHava(saatler, k, simdi);
  }

  void _hazirlikKontrol(List<HavaSaati> saatler, DateTime simdi) {
    // Günde bir kez, sabah 7'den sonra ilk fırsatta.
    if (simdi.hour < 7) return;
    final gun = gunAnahtari(simdi);
    if (_hazirlikGunu == gun) return;
    final not = hazirlikNotu(saatler, simdi);
    if (not == null) return;
    _hazirlikGunu = gun;
    if (_onPlanda) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          key: const ValueKey('hava-hazirlik'),
          duration: const Duration(seconds: 12),
          persist: false,
          content: Text('${not.baslik}: ${not.satirlar.first}'),
          action: SnackBarAction(
            label: dil('Ayrıntılar', 'Details'),
            onPressed: _havaNotunuGoster,
          ),
        ),
      );
    } else {
      widget.bildirimci?.havaGoster(
        not.baslik,
        not.satirlar.join(' '),
        havaNotuYuku,
      );
    }
  }

  void _gezerkenHava(List<HavaSaati> saatler, LatLng k, DateTime simdi) {
    if (simdi.hour < 8 || simdi.hour >= 22) return;
    final son = _sonHavaOnerisi;
    if (son != null && simdi.difference(son) < const Duration(hours: 2)) {
      return;
    }
    final h = simdikiHava(saatler, simdi);
    if (h == null || havaZorlugu(h) == HavaZorlugu.yok) return;
    // Zaten bir müzede ya da mola noktasındaysa öneriye gerek yok.
    final icerde = widget.mekanlar.any(
      (m) => m.tur.icMekanMi && metreArasi(k, m.konum) <= ugramaMesafesi,
    );
    if (icerde) return;
    _sonHavaOnerisi = simdi;
    final siginaklar = havaSiginaklari(
      k,
      widget.mekanlar,
      istenmeyen: widget.listelerim.onerilmeyecekler,
      hassasiyet: widget.listelerim.hassasiyetler,
      simdi: _simdi(),
    );
    _siginaklar = siginaklar;
    final o = havaOnerisi(h, k, siginaklar);
    if (_onPlanda) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          key: const ValueKey('hava-onerisi'),
          duration: const Duration(seconds: 12),
          persist: false,
          content: Text('${o.baslik}. ${o.govde}'),
          action: siginaklar.isEmpty
              ? null
              : SnackBarAction(
                  label: dil('Göster', 'Show'),
                  onPressed: _siginaklariGoster,
                ),
        ),
      );
    } else {
      widget.bildirimci?.havaGoster(o.baslik, o.govde, havaOnerisiYuku);
    }
  }

  void _siginaklariGoster() {
    final k = _konum ?? _merkez;
    if (_siginaklar.isEmpty || k == null) return;
    _yerListesiGoster(
      kok: 'hava',
      baslik: dil('Biraz dinlen', 'Take a short rest'),
      alt: dil(
        'Yürüme mesafesinde içeride dinlenebileceğin yerler',
        'Places within walking distance where you can rest indoors',
      ),
      liste: _siginaklar,
      capa: k,
    );
  }

  HavaSaati? _simdikiHava() {
    final s = _hava;
    return s == null ? null : simdikiHava(s, _simdi());
  }

  Future<void> _havaNotunuGoster() async {
    await _havaKontrol();
    if (!mounted) return;
    final saatler = _hava;
    final not = saatler == null ? null : hazirlikNotu(saatler, _simdi());
    final anlik = saatler == null ? null : simdikiHava(saatler, _simdi());
    molaPaneliAc<void>(
      context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: SingleChildScrollView(
            child: Column(
              key: const ValueKey('hava-notu'),
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  not?.baslik ?? dil('Hava', 'Weather'),
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                if (anlik != null) ...[
                  Text(
                    dil('Şu an', 'Right now'),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  HavaSeridi(hava: anlik),
                  const SizedBox(height: 6),
                  Text(anlikOzet(anlikDurum(anlik))),
                  const SizedBox(height: 14),
                ],
                if (not == null)
                  Text(
                    dil(
                      'Hava tahminine şu an ulaşılamıyor. İnternet gelince '
                          'bu sayfayı yeniden açtığında güncellenir.',
                      'The weather forecast cannot be reached right now. '
                          'Open this page again once you are online.',
                    ),
                  )
                else
                  for (final s in not.satirlar)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text(s),
                    ),
                const SizedBox(height: 4),
                Text(
                  dil('Kaynak: Open-Meteo', 'Source: Open-Meteo'),
                  style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onerileriGoster() {
    final capa = _hareketsizlik.capa ?? _merkez;
    if (_oneriler.isEmpty || capa == null) return;
    _yerListesiGoster(
      kok: 'oneri',
      baslik: dil('Kısa bir yürüyüşe ne dersin?', 'How about a short walk?'),
      alt: dil(
        'Birini seçip orada biraz gezersen '
            '${HareketsizlikPuani.kesifPuani} puan kazanırsın.',
        'Pick one and spend a little time there to earn '
            '${HareketsizlikPuani.kesifPuani} points.',
      ),
      liste: _oneriler,
      capa: capa,
      alttakiler: [
        if (_sonOneriOturustan)
          Builder(
            builder: (ctx) => Wrap(
              spacing: 8,
              children: [
                for (final (yuk, yazi) in [
                  (susBirSaatYuku, dil('1 saat sus', 'Quiet for 1 hour')),
                  (susBugunYuku, dil('Bugün sus', 'Quiet for today')),
                ])
                  TextButton.icon(
                    key: ValueKey(yuk),
                    icon: const Icon(Icons.notifications_paused_outlined),
                    label: Text(yazi),
                    onPressed: () {
                      Navigator.pop(ctx);
                      _sus(yuk);
                    },
                  ),
              ],
            ),
          ),
      ],
    );
  }

  /// Hareketsizlik haberlerini bir süre susturur.
  void _sus(String yuk) {
    if (!_susma.uygula(yuk, _simdi()) || !mounted || !_onPlanda) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        key: const ValueKey('susma-haberi'),
        content: Text(
          yuk == susBirSaatYuku
              ? dil(
                  'Tamam, 1 saat yürüyüş önerisi göndermeyeceğim.',
                  'OK, no walk suggestions for an hour.',
                )
              : dil(
                  'Tamam, bugün yürüyüş önerisi göndermeyeceğim.',
                  'OK, no walk suggestions for the rest of today.',
                ),
        ),
      ),
    );
  }

  /// Radarındaki yerlerin şehrine gelince: o şehirdeki radar yerleri.
  void _radarListesiGoster() {
    final r = _radarKarsilama;
    final capa = _konum ?? _merkez;
    if (r == null || capa == null) return;
    _yerListesiGoster(
      kok: 'radar',
      // Türkçe ek şehir adına bağlı olduğu için Arapçası ayrı yazılır.
      baslik: dilAyari.value == Dil.ar
          ? 'ما يجذبك إلى ${r.$1.ad}'
          : dil(
              'Seni ${yonelmeEki(r.$1.ad)} çeken yerler',
              'What draws you to ${r.$1.ad}',
            ),
      alt: dil(
        'Gideceklerin listesindeki yerler bu şehirde.',
        'Places from your to-go list are in this city.',
      ),
      liste: r.$2,
      capa: capa,
    );
  }

  /// Aylar sonra yakınına dönülen sevilen yerlerin listesi.
  void _sevdiklerListesiGoster() {
    final r = _sevdiklerKarsilama;
    final capa = _konum ?? _merkez;
    if (r == null || capa == null) return;
    _yerListesiGoster(
      kok: 'sevdikler',
      baslik: dil(
        'Bu şehri sana sevdiren yerler',
        'The places that make you love this city',
      ),
      alt: dil(
        'Sevdiklerin listesindeki yerler bu şehirde.',
        'Places from your loved list are in this city.',
      ),
      liste: r.$2,
      capa: capa,
    );
  }

  /// Şehirde hem gidecekler hem sevilenler varsa ikisi bir listede.
  void _sehirListesiGoster() {
    final g = _radarKarsilama;
    final s = _sevdiklerKarsilama;
    final capa = _konum ?? _merkez;
    if (g == null || s == null || capa == null) return;
    _yerListesiGoster(
      kok: 'sehir-karsilama',
      baslik: dilAyari.value == Dil.ar
          ? 'ما يجذبك إلى ${g.$1.ad}'
          : dil(
              'Seni ${yonelmeEki(g.$1.ad)} çeken yerler',
              'What draws you to ${g.$1.ad}',
            ),
      alt: dil(
        'Önce gideceklerin, sonra sevdiklerin.',
        'First the places you want to visit, then the places you love.',
      ),
      liste: [...g.$2, ...s.$2],
      capa: capa,
    );
  }

  /// Favorilerim ve Radarım: kaydedilen yerler, yakından uzağa.
  void _listelerimiGoster() {
    molaPaneliAc<void>(
      context,
      builder: (ctx) => ListenableBuilder(
        listenable: widget.listelerim,
        builder: (ctx, _) {
          final capa = _merkez;
          List<Mekan> sirala(Set<String> idler) {
            final l = [for (final id in idler) ?_mekanBul(id)];
            if (capa == null) {
              l.sort((a, b) => a.ad.compareTo(b.ad));
            } else {
              l.sort(
                (a, b) => metreArasi(
                  capa,
                  a.konum,
                ).compareTo(metreArasi(capa, b.konum)),
              );
            }
            return l;
          }

          Widget bolum({
            required String kok,
            required String baslik,
            required IconData ikon,
            required Color renk,
            required String bos,
            required List<Mekan> liste,
            required void Function(String id) cikar,
          }) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 14, 12, 4),
                child: Row(
                  children: [
                    Icon(ikon, color: renk, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '$baslik (${liste.length})',
                        style: Theme.of(ctx).textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
              ),
              if (liste.isEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                  child: Text(
                    bos,
                    style: TextStyle(color: MolaRenk.metinIkincil),
                  ),
                ),
              for (final m in liste)
                ListTile(
                  key: ValueKey('$kok-satir-${m.id}'),
                  leading: Icon(turIkonu(m.tur), color: turRengi(m.tur)),
                  title: Text(m.ad),
                  subtitle: Text(
                    capa == null
                        ? turYazisi(m)
                        : '${mesafeYazisi(metreArasi(capa, m.konum))} · '
                              '${turYazisi(m)}',
                  ),
                  trailing: IconButton(
                    key: ValueKey('$kok-cikar-${m.id}'),
                    tooltip: dil('Listeden çıkar', 'Remove from list'),
                    icon: const Icon(Icons.close),
                    onPressed: () => cikar(m.id),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    _pineDokunuldu(
                      YakinMekan(
                        m,
                        capa == null ? -1 : metreArasi(capa, m.konum),
                      ),
                    );
                  },
                ),
            ],
          );

          return SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(ctx).height * 0.85,
              ),
              child: SingleChildScrollView(
                key: const ValueKey('listelerim'),
                padding: const EdgeInsets.fromLTRB(8, 4, 8, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    bolum(
                      kok: 'favori',
                      baslik: dil('Sevdiklerim', 'My favourites'),
                      ikon: Icons.favorite,
                      renk: MolaRenk.mercan,
                      bos: dil(
                        'Henüz sevdiğin bir yer yok. Bir yerin sayfasında '
                            '"Sevdiklerime ekle"ye dokunabilirsin.',
                        'No favourites yet. Tap "Add to favourites" on a place\'s page.',
                      ),
                      liste: sirala(widget.listelerim.favoriler),
                      cikar: widget.listelerim.favoriDegistir,
                    ),
                    bolum(
                      kok: 'radar',
                      baslik: dil('Gideceklerim', 'Places to go'),
                      ikon: Icons.radar,
                      renk: MolaRenk.zumrut,
                      bos: dil(
                        'Henüz yer yok. Bir yerin sayfasında "Gitmek istiyorum"a '
                            'dokunursan o şehre gelince MOLA haber verir.',
                        'No places yet. Tap "I want to go" on a place and MOLA will let you know when you reach that city.',
                      ),
                      liste: sirala(widget.listelerim.radar),
                      cikar: widget.listelerim.radarDegistir,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _yerListesiGoster({
    required String kok,
    required String baslik,
    required String alt,
    required List<Mekan> liste,
    required LatLng capa,
    List<Widget> alttakiler = const [],
  }) {
    molaPaneliAc<void>(
      context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: SingleChildScrollView(
            child: Column(
              key: ValueKey('$kok-listesi'),
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(baslik, style: Theme.of(ctx).textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(alt, style: TextStyle(color: MolaRenk.metinIkincil)),
                const SizedBox(height: 12),
                for (final m in liste)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      key: ValueKey('$kok-${m.id}'),
                      borderRadius: BorderRadius.circular(14),
                      onTap: () {
                        Navigator.pop(ctx);
                        _pineDokunuldu(
                          YakinMekan(m, metreArasi(capa, m.konum)),
                        );
                      },
                      child: CamKutu(
                        dolgu: const EdgeInsets.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(turIkonu(m.tur), color: turRengi(m.tur)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    m.ad,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    dil(
                                      '${yuruyusDakikasi(metreArasi(capa, m.konum))} '
                                          'dk yürüme · ${turYazisi(m)}',
                                      '${yuruyusDakikasi(metreArasi(capa, m.konum))} min walk · ${turYazisi(m)}',
                                    ),
                                    style: TextStyle(
                                      color: MolaRenk.metinIkincil,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  ZiyaretBilgisi(mekan: m),
                                  if (alerjenIpucu(
                                        m.id,
                                        widget.listelerim.hassasiyetler,
                                      )
                                      case final ipucu?)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Text(
                                        ipucu,
                                        style: TextStyle(
                                          color: MolaRenk.zumrut,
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
                  ),
                ...alttakiler,
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Günün hatıra kartı: bugün uğranan yerlerin mühürleri, yol ve puan.
  void _hatiraKartiniAc() {
    final simdi = _simdi();
    final bul = {for (final m in widget.mekanlar) m.id: m};
    final yerler = <(Mekan, DateTime?)>[
      for (final id in widget.listelerim.gunluk)
        if (widget.listelerim.ugramaZamani(id) case final z?
            when z.year == simdi.year &&
                z.month == simdi.month &&
                z.day == simdi.day)
          if (bul[id] case final m?) (m, z),
    ];
    molaSayfasiAc(
      context,
      MaterialPageRoute<void>(
        builder: (_) => HatiraKartiSayfasi(
          gun: simdi,
          yerler: yerler,
          dinlendi: widget.listelerim.yerindeDinlendiMi,
          metre: _puanlar.bugunkuMetre,
          puan: _puanlar.bugunkuPuan,
          paylas: widget.resimPaylas ?? cihazdaResimPaylas,
        ),
      ),
    );
  }

  void _puanlariGoster() {
    molaPaneliAc<void>(
      context,
      builder: (ctx) => PuanlarimSayfasi(
        puanlar: _puanlar,
        esitleyici: widget.esitleyici,
        seri: _seri,
        molaHisleri: _hisler,
        saat: _simdi,
        yilOzeti: yilOzeti(
          yil: _simdi().year,
          metre: _puanlar.yilinMetresi(_simdi().year),
          ugrananlar: widget.listelerim.ugrananlar,
          ugramaZamani: widget.listelerim.ugramaZamani,
          mekanBul: _mekanBul,
          semt: (id) => yerSemtleri[id],
        ),
      ),
    );
  }

  /// Rotam'a başla: duraklar sırayla; ilk durağa yol tarifi açılır.
  void _rotamaBasla() {
    final duraklar = [
      for (final id in widget.listelerim.rotam)
        if (_mekanBul(id) case final m?)
          if (!widget.listelerim.istenmiyorMu(m.id)) m,
    ];
    if (duraklar.isEmpty) return;
    _rotam.basla([for (final m in duraklar) m.id]);
    setState(() => _gozAtilan = null);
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
                ? dil(
                    '${durak.ad}: rotanı tamamladın. Afiyetle, keyifle.',
                    '${durak.ad}: you finished your route. Enjoy.',
                  )
                : dil(
                    '${durak.ad} tamam. Sıradaki durak: ${sonraki.ad}.',
                    '${durak.ad} done. Next stop: ${sonraki.ad}.',
                  ),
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
          content: Text(
            dil(
              'Varmak üzeresin: ${hedef.ad}. ${varisCumlesi(sayi)}',
              'Almost there: ${hedef.ad}. ${varisCumlesi(sayi)}',
            ),
          ),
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
    setState(() {
      _rota.hedef = null;
      _rota.yol = null;
      _yaricap = varisCevresi;
    });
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            dil(
              'Harita uygulaması açılamadı.',
              'The maps app could not be opened.',
            ),
          ),
        ),
      );
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _onPlanda = state == AppLifecycleState.resumed;
    if (!_onPlanda) unawaited(_kesif.kaydet());
    if (_onPlanda) unawaited(_susma.yenile());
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
    final cumle = m.bakmaCumlesi;
    if (cumle == null || _susma.susuyorMu(simdi) || _aracta) return;
    if (!await _gunluk.bugunIlkMi('$bakmaYukOneki${m.id}', simdi)) return;
    if (!mounted) return;
    if (_onPlanda) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(bakmaGovdesi(cumle)),
          action: SnackBarAction(
            label: dil('Yere bak', 'Open'),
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

  void _cevreyeYaklas() {
    final k = _merkez;
    if (k == null) return;
    final z = cevreYakinligi(_yaricap);
    _tasi(k, z);
    setState(() => _yakinlik = z);
  }

  String _konumYoksaMetin() {
    final yer = _bolge.ad;
    if (_konumKontrol.araniyor) {
      return dil(
        'Konumun aranıyor; şimdilik $yer yerleri gösteriliyor.',
        'Finding your location; showing $yer places for now.',
      );
    }
    return switch (_konumKontrol.sorun) {
      KonumSorunu.kapali => dil(
        'Telefonunun konumu kapalı; $yer yerleri gösteriliyor.',
        "Your phone's location is off; showing $yer places.",
      ),
      KonumSorunu.izinYok || KonumSorunu.kaliciIzinYok => dil(
        "MOLA'nın konum izni yok; $yer yerleri gösteriliyor.",
        'MOLA has no location permission; showing $yer places.',
      ),
      null => dil(
        'Konumun alınamadı; $yer yerleri gösteriliyor.',
        'Your location could not be found; showing $yer places.',
      ),
    };
  }

  void _konumumaDon() {
    if (_rota.tarif != null) {
      _tarifeOrtala();
      return;
    }
    setState(() {
      _elleNokta = null;
      _noktaSeciliyor = false;
    });
    if (_konum == null) {
      _tasi(_bolge.merkez, _bolge.yakinlik);
      _konumSorununuGider();
      return;
    }
    setState(() {
      _gozAtilan = null;
      _rota.hedef = null;
      _seciliId = null;
    });
    _cevreyeYaklas();
  }

  void _yaricapSec(double y) {
    setState(() => _yaricap = y);
    if (!_uzaktan) _cevreyeYaklas();
  }

  void _noktaSecmeyeBasla() {
    setState(() {
      _noktaSeciliyor = true;
      _eksikYerIcin = false;
    });
  }

  /// Haritanın ortasındaki nişangâhın gösterdiği yeri konum sayar; eksik
  /// yer bildiriliyorsa o noktayı bildirime koyar.
  void _noktayiSec() {
    final p = _haritaOrtasi() ?? _bolge.merkez;
    if (_eksikYerIcin) {
      setState(() {
        _noktaSeciliyor = false;
        _eksikYerIcin = false;
      });
      geriBildirimAc(
        context,
        testNotlari: _testNotlari,
        tur: GeriBildirimTuru.eksikYer,
        konum: p,
      );
      return;
    }
    setState(() {
      _elleNokta = p;
      _gozAtilan = null;
      _noktaSeciliyor = false;
      _rota.hedef = null;
      _seciliId = null;
    });
    _havaKontrol();
    _cevreyeYaklas();
  }

  void _bolgeSec(PilotBolge b) {
    setState(() {
      _elleNokta = null;
      _gozAtilan = b;
      _rota.hedef = null;
      _seciliId = null;
    });
    _tasi(b.merkez, b.yakinlik);
    unawaited(_havaKontrol());
  }

  /// Kategori seçimi: dokununca seçilir ve sayfa kapanır.
  void _filtreyiGoster() {
    molaPaneliAc<void>(
      context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, yenile) {
          void degistir(Set<Kategori> yeni) {
            setState(() => _kategoriler = yeni);
            yenile(() {});
          }

          Widget? avatar(Kategori k) => k.hizmet != null
              ? Icon(
                  hizmetIkonu(k.hizmet!),
                  size: 16,
                  color: hizmetRengi(k.hizmet!),
                )
              : k.tur == null
              ? null
              : Icon(turIkonu(k.tur!), size: 16, color: turRengi(k.tur!));

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: Column(
                key: const ValueKey('filtre-sayfasi'),
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    dil('Ne görmek istersin?', 'What would you like to see?'),
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dil(
                      'Birden fazla seçebilirsin.',
                      'You can pick more than one.',
                    ),
                    style: TextStyle(color: MolaRenk.metinIkincil),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final k in Kategori.values)
                        // Verisi olmayan hizmet çipi gösterilmez (ör. şarj).
                        if (k.hizmet == null ||
                            widget.hizmetler.any((h) => h.tur == k.hizmet))
                          FilterChip(
                            key: ValueKey('kategori-${k.name}'),
                            avatar: avatar(k),
                            showCheckmark: false,
                            label: Text(k.etiket),
                            selected: k == Kategori.tumu
                                ? _kategoriler.isEmpty
                                : _kategoriler.contains(k),
                            onSelected: (_) {
                              if (k == Kategori.tumu) {
                                degistir({});
                              } else if (_kategoriler.contains(k)) {
                                degistir({..._kategoriler}..remove(k));
                              } else {
                                degistir({..._kategoriler, k});
                              }
                            },
                          ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    key: const ValueKey('filtre-tamam'),
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: Text(dil('Göster', 'Show')),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Çit: mesafe seçimi, haritada nokta seçme ve uzaktan göz atma.
  void _cevreyiGoster() {
    molaPaneliAc<void>(
      context,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: SingleChildScrollView(
            child: Column(
              key: const ValueKey('cevre-sayfasi'),
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (!_uzaktan) ...[
                  Text(
                    dil('Ne kadar uzağa bakayım?', 'How far should I look?'),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dil(
                      'Bu mesafedeki yerler haritada görünür.',
                      'Places within this distance show on the map.',
                    ),
                    style: TextStyle(color: MolaRenk.metinIkincil),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final y in yaricapSecenekleri)
                        ChoiceChip(
                          key: ValueKey('yaricap-${y.round()}'),
                          label: Text(mesafeYazisi(y)),
                          selected: _yaricap == y,
                          onSelected: (_) {
                            Navigator.of(context).pop();
                            _yaricapSec(y);
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
                if (_uzaktan && _konum != null)
                  ListTile(
                    key: const ValueKey('cevreme-don'),
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.my_location, color: MolaRenk.altin),
                    title: Text(dil('Çevreme dön', 'Back to around me')),
                    onTap: () {
                      Navigator.of(context).pop();
                      _konumumaDon();
                    },
                  ),
                Text(
                  dil('Uzaktan göz at', 'Look around from afar'),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  dil(
                    'MOLA her zaman bulunduğun yerin çevresini gösterir. Başka '
                        'bir şehrin yerlerine buradan bakabilirsin.',
                    'MOLA always shows the area around where you are. You can look at the places of another city from here.',
                  ),
                  style: TextStyle(color: MolaRenk.metinIkincil),
                ),
                const SizedBox(height: 12),
                ListTile(
                  key: const ValueKey('elle-konum'),
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.push_pin, color: MolaRenk.altin),
                  title: Text(
                    dil('Haritada bir nokta seç', 'Pick a point on the map'),
                  ),
                  subtitle: Text(
                    dil(
                      'Seçtiğin yer konumun sayılır; çit oraya kurulur.',
                      'The place you pick counts as your location; the fence is set there.',
                    ),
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
                    subtitle: Text(b.aciklamaYazisi),
                    trailing: IconButton(
                      key: ValueKey('sehir-${b.id}'),
                      tooltip: dil('Şehir sayfası', 'City page'),
                      icon: const Icon(Icons.info_outline),
                      onPressed: () {
                        Navigator.of(context).pop();
                        _sehriGoster(b);
                      },
                    ),
                    onTap: () {
                      Navigator.of(context).pop();
                      _bolgeSec(b);
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Paylaşımlarına yeni teşekkür geldiyse tek, kısa bir haber.
  Future<void> _tesekkurHaberi() async {
    final sunucu = uygulamaSunucusu;
    if (sunucu == null) return;
    const anahtar = 'tesekkur_son';
    final p = await SharedPreferences.getInstance();
    final simdi = DateTime.now();
    final son = DateTime.tryParse(p.getString(anahtar) ?? '');
    if (son == null) {
      await p.setString(anahtar, simdi.toUtc().toIso8601String());
      return;
    }
    try {
      final n = await sunucu.yeniTesekkurler(son);
      await p.setString(anahtar, simdi.toUtc().toIso8601String());
      if (n <= 0 || !mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            dil(
              'Paylaşımların için $n gezgin teşekkür etti.',
              n == 1
                  ? 'A traveller thanked you for your shares.'
                  : '$n travellers thanked you for your shares.',
            ),
          ),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.fromLTRB(
            12,
            0,
            12,
            MediaQuery.accessibleNavigationOf(context) ? 148 : 80,
          ),
        ),
      );
    } catch (_) {}
  }

  void _geldinBildir(Mekan m) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          dil(
            '${m.ad} yanındasın. Hikâyesini dinlemek ister misin?',
            'You are next to ${m.ad}. Would you like to hear its story?',
          ),
        ),
        action: SnackBarAction(
          label: dil('Dinle', 'Listen'),
          onPressed: () => _dinle(m),
        ),
        // Düğmeli bildirimler kendiliğinden kapanmaz; haritayı kapatmasın.
        persist: false,
        duration: const Duration(seconds: 6),
        // Sağ alttaki düğmelerin (Konumuma dön, ekran okuyucuda Yakındaki
        // yerler) üstünde dursun, onları örtmesin.
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.fromLTRB(
          12,
          0,
          12,
          MediaQuery.accessibleNavigationOf(context) ? 148 : 80,
        ),
      ),
    );
  }

  void _dinleneniAc() {
    final m = calanHikaye.mekan;
    if (m == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => SesliKapsulEkrani(mekan: m)),
    );
  }

  void _dinle(Mekan m) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SesliKapsulEkrani(
          mekan: m,
          kendiliginBasla: true,
          bitince: () => _hikayeBitti(m),
        ),
      ),
    );
  }

  /// Rotam: durakları sürükleyerek sırala, çıkar, en kısa sıraya diz,
  /// başla.
  /// Şu an bakılan yerin şehri; şehir dışındaysa son seçilen şehir.
  PilotBolge get _gecerliSehir =>
      _gozAtilan ?? bolgeBul(_bolgeler, _merkez) ?? _bolge;

  void _sehriGoster(PilotBolge sehir, {bool yalnizPaylasimlar = false}) {
    // Şehrin nabzı, yer penceresi gibi alttan açılır ve aşağı yukarı kayar.
    if (yalnizPaylasimlar && widget.esitleyici?.sunucu != null) {
      molaPaneliAc<bool>(
        context,
        builder: (_) => DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          minChildSize: 0.25,
          maxChildSize: 1,
          builder: (ctx, kaydirma) => SehirEkrani(
            sehir: sehir,
            mekanlar: [
              for (final m in widget.mekanlar)
                if (sehir.iceriyorMu(m.konum)) m,
            ],
            rotalar: [
              for (final r in hazirRotalar)
                if (r.sehirId == sehir.id) r,
            ],
            listelerim: widget.listelerim,
            cevrimdisi: widget.cevrimdisi,
            sunucu: widget.esitleyici?.sunucu,
            konum: _konum,
            yalnizPaylasimlar: true,
            kaydirma: kaydirma,
            rotayiAl: () {
              if (mounted) _rotamiGoster();
            },
          ),
        ),
      );
      return;
    }
    molaSayfasiAc(
      context,
      MaterialPageRoute<bool>(
        builder: (_) => SehirEkrani(
          sehir: sehir,
          mekanlar: [
            for (final m in widget.mekanlar)
              if (sehir.iceriyorMu(m.konum)) m,
          ],
          rotalar: [
            for (final r in hazirRotalar)
              if (r.sehirId == sehir.id) r,
          ],
          listelerim: widget.listelerim,
          cevrimdisi: widget.cevrimdisi,
          sunucu: widget.esitleyici?.sunucu,
          konum: _konum,
          yalnizPaylasimlar: yalnizPaylasimlar,
          rotayiAl: () {
            if (mounted) _rotamiGoster();
          },
        ),
      ),
    );
  }

  void _defteriGoster() {
    molaSayfasiAc(
      context,
      MaterialPageRoute<void>(
        builder: (_) => SehirDefteriEkrani(
          sehirler: _bolgeler,
          ilkSehir: _gecerliSehir,
          yerler: (sehir) => [
            for (final m in widget.mekanlar)
              if (sehir.iceriyorMu(m.konum)) m,
          ],
          listelerim: widget.listelerim,
        ),
      ),
    );
  }

  void _rotalarimiGoster() {
    molaSayfasiAc(
      context,
      MaterialPageRoute<void>(
        builder: (_) => RotalarimEkrani(
          listelerim: widget.listelerim,
          yerBul: _mekanBul,
          rotamiAc: _rotamiGoster,
          basla: _rotamaBasla,
          sunucu: widget.esitleyici?.sunucu,
          sehirBul: (m) {
            final b = bolgeBul(_bolgeler, m.konum);
            return b == null ? null : (b.id, b.ad);
          },
        ),
      ),
    );
  }

  /// "Kaç dakikam var?": süre seçilir, sığan yerler sırayla Rotam olur.
  Future<void> _kacDakikam() async {
    final baslangic = _merkez;
    if (baslangic == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            dil(
              'Konumun bilinmiyor; konum gelince süreye göre yer seçebilirim.',
              'Your location is unknown; I can pick places once it comes.',
            ),
          ),
        ),
      );
      return;
    }
    final dakika = await molaPaneliAc<int>(
      context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dil('Kaç dakikam var?', 'How much time do I have?'),
                style: Theme.of(ctx).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                dil(
                  'Yürüme, gezme ve buraya dönüş bu süreye sığar.',
                  'Walking, visiting and coming back here fit in this time.',
                ),
                style: Theme.of(ctx).textTheme.bodySmall
                    ?.copyWith(color: MolaRenk.metinIkincil),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final d in kacDakikaSecenekleri)
                    ActionChip(
                      key: ValueKey('kac-dakika-$d'),
                      label: Text(
                        d < 60
                            ? dil('$d dk', '$d min')
                            : d % 60 == 0
                            ? dil('${d ~/ 60} sa', '${d ~/ 60} h')
                            : dil(
                                '${d ~/ 60} sa ${d % 60} dk',
                                '${d ~/ 60} h ${d % 60} min',
                              ),
                      ),
                      onPressed: () => Navigator.of(ctx).pop(d),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (dakika == null || !mounted) return;
    final duraklar = dakikaRotasi(
      baslangic,
      widget.mekanlar,
      dakika,
      simdi: uygulamaSaati(),
      ugranan: widget.listelerim.ugrananlar,
      istenmeyen: widget.listelerim.istenmeyenler,
      hassasiyet: widget.listelerim.hassasiyetler,
    );
    if (duraklar.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            key: const ValueKey('kac-dakika-bos'),
            content: Text(
              dil(
                'Bu süreye sığan yakın bir yer bulamadım; kısa bir yürüyüş de iyi gelir.',
                'I found no nearby place that fits this time; a short walk is good too.',
              ),
            ),
          ),
        );
      return;
    }
    widget.listelerim.rotayiAl(
      dil('$dakika dakikalık tur', '$dakika-minute walk'),
      [for (final m in duraklar) m.id],
    );
    final sure = dakikaRotasiSuresi(baslangic, duraklar);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          key: const ValueKey('kac-dakika-hazir'),
          content: Text(
            dil(
              '${duraklar.length} yer Rotam\'da; dönüş dahil yaklaşık $sure dk.',
              '${duraklar.length} places in My route; about $sure min with the way back.',
            ),
          ),
        ),
      );
    _rotamiGoster();
  }

  void _rotamiGoster() {
    molaPaneliAc<void>(
      context,
      builder: (ctx) => ListenableBuilder(
        listenable: widget.listelerim,
        builder: (ctx, _) {
          final duraklar = [
            for (final id in widget.listelerim.rotam) ?_mekanBul(id),
          ];
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ListTile(
                    title: Text(
                      dil('Rotam', 'My route'),
                      style: Theme.of(ctx).textTheme.titleLarge,
                    ),
                    subtitle: Text(
                      duraklar.isEmpty
                          ? dil(
                              'Bir yerin kartındaki "Rotama ekle" ile durak ekle.',
                              'Add stops with "Add to my route" on a place card.',
                            )
                          : dil(
                              '${duraklar.length} durak. Sıralamak için '
                                  'basılı tutup sürükle.',
                              '${duraklar.length} stops. Press and hold to drag and reorder.',
                            ),
                    ),
                  ),
                  Flexible(
                    child: ReorderableListView(
                      shrinkWrap: true,
                      buildDefaultDragHandles: true,
                      onReorderItem: (eski, yeni) {
                        final sira = [for (final m in duraklar) m.id];
                        sira.insert(yeni, sira.removeAt(eski));
                        widget.listelerim.rotaSirasi(sira);
                      },
                      children: [
                        for (var i = 0; i < duraklar.length; i++)
                          ListTile(
                            key: ValueKey('rotam-${duraklar[i].id}'),
                            leading: CircleAvatar(
                              radius: 14,
                              backgroundColor: MolaRenk.altin,
                              child: Text(
                                '${i + 1}',
                                style: TextStyle(
                                  color: MolaRenk.altinUstu,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            title: Text(duraklar[i].ad),
                            subtitle: Text(turYazisi(duraklar[i])),
                            trailing: IconButton(
                              key: ValueKey('rotadan-cikar-${duraklar[i].id}'),
                              tooltip: dil(
                                'Rotadan çıkar',
                                'Remove from route',
                              ),
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () => widget.listelerim.rotaDegistir(
                                duraklar[i].id,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (duraklar.length > 1)
                    TextButton.icon(
                      key: const ValueKey('rota-sirala'),
                      onPressed: () => widget.listelerim.rotaSirasi([
                        for (final m in enKisaSira(_merkez, duraklar)) m.id,
                      ]),
                      icon: const Icon(Icons.route),
                      label: Text(
                        dil('En kısa sıraya diz', 'Sort by shortest path'),
                      ),
                    ),
                  if (duraklar.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 0, 8, 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              key: const ValueKey('rotam-kaydet'),
                              onPressed:
                                  widget.listelerim.kayitliMi(
                                    widget.listelerim.rotam,
                                  )
                                  ? null
                                  : () async {
                                      final ad = await rotaAdiSor(ctx);
                                      if (ad == null) return;
                                      widget.listelerim.rotaKaydet(
                                        ad,
                                        widget.listelerim.rotam,
                                      );
                                    },
                              icon: const Icon(Icons.bookmark_add_outlined),
                              label: Text(
                                widget.listelerim.kayitliMi(
                                      widget.listelerim.rotam,
                                    )
                                    ? dil('Kayıtlı', 'Saved')
                                    : dil('Kaydet', 'Save'),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              key: const ValueKey('rotam-paylas'),
                              onPressed: () {
                                final sehir = bolgeBul(
                                  _bolgeler,
                                  duraklar.first.konum,
                                );
                                String ad = dil('Rotam', 'My route');
                                for (final k
                                    in widget.listelerim.kayitliRotalar) {
                                  if (k.duraklar.join() ==
                                      widget.listelerim.rotam.join()) {
                                    ad = k.ad;
                                  }
                                }
                                rotaPaylasmaPaneli(
                                  ctx,
                                  ad: ad,
                                  duraklar: duraklar,
                                  sunucu: widget.esitleyici?.sunucu,
                                  sehirId: sehir?.id,
                                  sehirAdi: sehir?.ad,
                                );
                              },
                              icon: const Icon(Icons.ios_share),
                              label: Text(dil('Paylaş', 'Share')),
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (duraklar.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: FilledButton.icon(
                        key: const ValueKey('rotama-basla'),
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          _rotamaBasla();
                        },
                        icon: const Icon(Icons.flag),
                        label: Text(dil('Rotama başla', 'Start my route')),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _gizlenenleriGoster() {
    molaPaneliAc<void>(
      context,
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
                  dil('Gitmek istemediklerim', 'Places I don\'t want to go'),
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                subtitle: Text(
                  dil(
                    'Bu yerler haritada görünmez ve '
                        'yanlarından geçerken ses çalmaz.',
                    'These places are hidden on the map and no sound plays when you pass by.',
                  ),
                ),
              ),
              if (gizli.isEmpty)
                ListTile(
                  title: Text(
                    dil(
                      'Haritadan kaldırdığın yer yok.',
                      'You haven\'t removed any places from the map.',
                    ),
                  ),
                ),
              for (final m in gizli)
                ListTile(
                  leading: Icon(turIkonu(m.tur), color: turRengi(m.tur)),
                  title: Text(m.ad),
                  subtitle: Text(turYazisi(m)),
                  trailing: TextButton(
                    key: ValueKey('geri-getir-${m.id}'),
                    onPressed: () => widget.listelerim.geriGetir(m.id),
                    child: Text(dil('Geri getir', 'Bring back')),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _kumeSecimiAc(Kume<YakinMekan> k) async {
    final secilen = await molaPaneliAc<YakinMekan>(
      context,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 6),
                child: Text(
                  dil(
                    'Burada ${k.uyeler.length} yer var',
                    '${sayili(k.uyeler.length, 'place')} here',
                  ),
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
                  subtitle: Text(turYazisi(y.mekan)),
                  trailing: y.mekan.kapali ? const KapaliEtiketi() : null,
                  onTap: () => Navigator.pop(ctx, y),
                ),
              const SizedBox(height: 8),
            ],
          ),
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
      testNotlari: _testNotlari,
      hikayeBitti: _hikayeBitti,
      kesfet: () => _rotayaBasla(
        RotaHedefi(ad: y.mekan.ad, konum: y.mekan.konum, mekanId: y.mekan.id),
      ),
    );
    if (mounted) setState(() => _seciliId = null);
  }

  /// Hedefe yol tarifi ister. Yol aranırken çizgi çizilmez; yol
  /// bulunamazsa kuş uçuşu kesik çizgi görünür.
  Future<void> _rotayaBasla(RotaHedefi hedef, {UlasimTuru? tur}) async {
    _uyan();
    _oneriRotasiBasladi(hedef);
    final baslangic = _merkez;
    final uzun =
        tur == null &&
        widget.haritaDevri != null &&
        baslangic != null &&
        metreArasi(baslangic, hedef.konum) > uzunYolMetresi;
    _aramaKontrol.secimiBirak();
    final yol = await _rota.basla(
      hedef,
      baslangic: baslangic,
      tur: tur,
      uzun: uzun,
    );
    if (!mounted || yol == null || _rota.tarif != null) return;
    const bosluk = EdgeInsets.fromLTRB(40, 260, 40, 200);
    if (_ucBoyutlu) {
      unawaited(_kamera3b.sigdir(yol.noktalar, bosluk));
    } else {
      _harita.fitCamera(
        CameraFit.coordinates(
          coordinates: yol.noktalar,
          padding: bosluk,
          maxZoom: 17,
        ),
      );
    }
  }

  void _rotayiKapat() {
    _tarifiBitir();
    _rota.kapat();
    _rotam.bitir();
  }

  /// Yaklaşınca parlayan MOLA yerlerinin uzaklığı.
  static const tarifParlamaMetresi = 150.0;

  /// Tarifte harita elle kaydırıldı: kamera kullanıcıyı izlemeyi bırakır.
  void _tarifteKaydirildi() => _rota.kaydirildi();

  /// Nişangâh: tarifte kamerayı yeniden kullanıcının arkasına alır.
  void _tarifeOrtala() {
    _rota.ortala();
    final k = _konum ?? _rota.tarifSonKonum;
    if (k != null) _tarifKamerasi(k);
  }

  void _tarifKamerasi(LatLng k) {
    if (_ucBoyutlu) {
      unawaited(_kamera3b.takipEt(k, _rota.tarifYonu));
    } else {
      try {
        _harita.moveAndRotate(k, 17.5, -_rota.tarifYonu);
      } catch (_) {}
    }
  }

  void _tarifeBasla() {
    if (!_rota.tarifeBasla()) return;
    final k = _konum ?? _rota.yol!.noktalar.first;
    _tarifKonumu(k);
  }

  void _tarifiBitir({String? sonSoz}) {
    if (!_rota.tarifiBitir()) return;
    final ses = widget.seslendirici;
    if (sonSoz != null) {
      unawaited(ses?.soyle(sonSoz));
      unawaited(titresim(uzun: true));
    } else {
      unawaited(ses?.sus());
    }
    if (_ucBoyutlu) {
      unawaited(_kamera3b.duzlestir());
    } else {
      try {
        _harita.rotate(0);
      } catch (_) {}
    }
  }

  /// Tarif açıkken her konumda: sıradaki dönüşü ilerletir, söylenecek
  /// cümleyi söyler ve kamerayı kullanıcının arkasına alır.
  void _tarifKonumu(LatLng k) {
    final adim = _rota.konum(k);
    if (adim == null) return;
    if (adim.varildi) {
      _tarifiBitir(sonSoz: adim.varisSozu);
      return;
    }
    if (adim.soz != null) {
      unawaited(widget.seslendirici?.soyle(adim.soz!));
      // Ses kapalıyken ya da duyulmadığında da dönüş anlaşılsın: iki kısa
      // titreşim.
      unawaited(titresim(ikiKez: true));
    }
    if (!_rota.tarifSerbest) _tarifKamerasi(k);
  }

  void _aramaDegisti(String yazi) =>
      _aramaKontrol.yaziDegisti(yazi, yakin: _merkez ?? _bolge.merkez);

  /// Aramaya uyan MOLA yerleri, yakından uzağa; en çok üç tane.
  List<Mekan> get _molaEslesen =>
      AramaKontrol.molaEslesen(_arama.text, _istenenler, merkez: _merkez);

  Future<void> _molaSonucunaGit(Mekan m) async {
    _aramaOdak.unfocus();
    FocusScope.of(context).unfocus();
    _arama.clear();
    _aramaKontrol.sonuclariKapat();
    _tasi(m.konum, 17);
    setState(() => _yakinlik = 17);
    final metre = _merkez == null ? -1.0 : metreArasi(_merkez!, m.konum);
    await _pineDokunuldu(YakinMekan(m, metre));
  }

  void _adresSec(Adres a) {
    _aramaOdak.unfocus();
    FocusScope.of(context).unfocus();
    _arama.clear();
    _aramaKontrol.sec(a);
    _rota.hedefiBirak();
    _tasi(a.konum, 16);
  }

  @override
  void dispose() {
    _bantDonusu?.cancel();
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
    _dakika?.cancel();
    _nabiz?.dispose();
    unawaited(_sensorAkis?.cancel());
    _yakinlikZamanlayici?.cancel();
    _konumKontrol
      ..removeListener(_kontrolDegisti)
      ..dispose();
    _arama.dispose();
    _aramaOdak.dispose();
    super.dispose();
  }

  /// Telefondaki 3B harita: aynı pinler, çit ve rota Mapbox katmanlarında.
  Widget _ucBoyutluHarita(
    List<YakinMekan> gorunenler,
    RotaHedefi? rota,
    List<LatLng> rotaCizgisi,
    List<Mekan> kalanDuraklar,
  ) {
    final kumeler = _kumeler(gorunenler);
    _sonKumeler = kumeler;
    final gorunumler = <String, PinGorunumu>{};
    String kaydet(PinGorunumu g) {
      gorunumler[g.anahtar] = g;
      return g.anahtar;
    }

    final olcek = grupOlcegi(_yakinlik);
    final pinler = [
      for (final k in kumeler)
        HaritaPini(
          id: k.bas.mekan.id,
          konum: k.bas.mekan.konum,
          etiket: grupEtiketi(
            olcek,
            yerSemtleri[k.bas.mekan.id],
            k.uyeler.length,
          ),
          secili: _seciliId == k.bas.mekan.id,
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
              secili: _seciliId == k.bas.mekan.id,
              adet: k.uyeler.length,
              foto: _pinFotosu(k.bas.mekan),
              fotoId: k.bas.mekan.id,
            ),
          ),
        ),
      for (final h in _gorunenHizmetler(rotaCizgisi))
        HaritaPini(
          id: 'hizmet:${h.id}',
          konum: h.konum,
          gorsel: kaydet(
            PinGorunumu.hizmet(
              simge: hizmetIkonu(h.tur),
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
      if (rota != null && _rota.yol != null)
        HaritaCizgisi(
          noktalar: rotaCizgisi,
          desen: _rota.ulasim == UlasimTuru.yuruyus
              ? CizgiDeseni.noktali
              : CizgiDeseni.duz,
        )
      else if (rota != null && !_rota.araniyor && rotaCizgisi.length > 1)
        HaritaCizgisi(noktalar: rotaCizgisi, desen: CizgiDeseni.kesik),
    ];
    return Semantics(
      label: dil(
        'Harita. Yerleri liste olarak dinlemek için '
            'Yakındaki yerler düğmesini kullan.',
        'Map. Use the Places nearby button to hear the places as a list.',
      ),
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
          sis: _kesif.sisGeoJson(),
        ),
        gorunumler: gorunumler,
        logoPayi: _bantGorunur
            // Bandın köşelerinin hemen üstü (Müslüm: "Mapbox yazısı ve İ
            // sembolünü bizim banner a yakın konumlandır").
            ? MediaQuery.viewPaddingOf(context).bottom +
                  AltBant.kucukYukseklik -
                  2
            : MediaQuery.viewPaddingOf(context).bottom + 6,
        altinBinalar: [
          for (final y in gorunenler)
            AltinBina(y.mekan.konum, genis: buyukYapiMi(y.mekan.ad)),
        ],
        pineDokunuldu: (id) {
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
        kameraDegisti: (_, yakinlik) {
          // Parmakla yakınlaşıp uzaklaşırken ekran her adımda yeniden
          // kurulursa harita kasıyordu (22 Aralık). Pinler ve gruplar
          // kamera kısa bir süre durunca yenilenir.
          if ((yakinlik - _yakinlik).abs() <= 0.25) return;
          _yakinlikZamanlayici?.cancel();
          _yakinlikZamanlayici = Timer(const Duration(milliseconds: 220), () {
            if (mounted) setState(() => _yakinlik = yakinlik);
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
    // Rota varken yol üstündeki MOLA yerleri çitin dışında olsa da görünür.
    final yolUstu = rota == null
        ? const <Mekan>[]
        : yolUstundekiler(
                rotaCizgisi,
                _istenenler,
                esikMetre: _yaricap,
                haric: rota.mekanId,
              )
              // Başlangıçta zaten yanında olduğun yerler "yol üstü" sayılmaz.
              // (Yürüdükçe yaklaşılan yer listeden düşmesin diye yolun
              // kendi başlangıcına bakılır.)
              .where(
                (m) => metreArasi(rotaCizgisi.first, m.konum) > varisMesafesi,
              )
              // Hedefin dibindeki yerler varınca zaten görünür.
              .where((m) => metreArasi(rota.konum, m.konum) > varisMesafesi)
              // Rotam'ın kendi durakları da yol üstü listesine girmez.
              .where((m) => !_rotam.iceriyorMu(m.id))
              .toList();
    final kalanDuraklar = _kalanDuraklar;
    final gorunenler = [
      ...cevredekiler,
      // Bir yer hem durak hem yol üstü olabilir; bir kez eklenir.
      for (final m in {
        for (final m in [...kalanDuraklar, ...yolUstu]) m.id: m,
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
      data: !_bantGorunur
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
      child: Scaffold(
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
                          onPositionChanged: (kamera, elle) {
                            if (elle) _tarifteKaydirildi();
                            if ((kamera.zoom - _yakinlik).abs() > 0.25) {
                              setState(() => _yakinlik = kamera.zoom);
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
                                if (_rota.yol != null &&
                                    _rota.ulasim == UlasimTuru.yuruyus)
                                  Polyline(
                                    points: rotaCizgisi,
                                    color: MolaRenk.altin,
                                    strokeWidth: 6,
                                    pattern: const StrokePattern.dotted(
                                      spacingFactor: 1.6,
                                    ),
                                  )
                                else if (_rota.yol != null)
                                  Polyline(
                                    points: rotaCizgisi,
                                    color: MolaRenk.altin,
                                    strokeWidth: 5,
                                    borderColor: MolaRenk.zemin,
                                    borderStrokeWidth: 2,
                                  )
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
                            markers: [
                              // Üst üste binecek yerler tek pinde toplanır; pinin
                              // köşesinde kaç yer olduğu yazar, dokununca yaklaşır.
                              for (final k in _kumeler(gorunenler))
                                Marker(
                                  point: k.bas.mekan.konum,
                                  width: 56,
                                  height: 60,
                                  alignment: Alignment.topCenter,
                                  child: Semantics(
                                    button: true,
                                    label: pinEtiketi(
                                      k.bas,
                                      digerSayisi: k.uyeler.length - 1,
                                      ugrandi: widget.listelerim.ugradiMi(
                                        k.bas.mekan.id,
                                      ),
                                    ),
                                    onTap: () => _kumeyeDokunuldu(k),
                                    excludeSemantics: true,
                                    child: GestureDetector(
                                      key: ValueKey('pin-${k.bas.mekan.id}'),
                                      onTap: () => _kumeyeDokunuldu(k),
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          // Uğranan yerler soluk durur.
                                          Opacity(
                                            opacity:
                                                k.uyeler.every(
                                                  (u) => widget.listelerim
                                                      .ugradiMi(u.mekan.id),
                                                )
                                                ? 0.5
                                                : 1,
                                            child: MolaPini(
                                              tur: k.bas.mekan.tur,
                                              secili:
                                                  _seciliId == k.bas.mekan.id,
                                              adet: k.uyeler.length,
                                              simge: mekanSimgesi(k.bas.mekan),
                                              foto: _pinFotosu(k.bas.mekan),
                                            ),
                                          ),
                                          // Kümedeki öbür yerler için görünmez işaret;
                                          // testler bir yerin hangi kümede olduğunu bulur.
                                          for (final u in k.uyeler)
                                            if (u.mekan.id != k.bas.mekan.id)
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
                              if (_balonGoster)
                                for (final n in _nabiz!.balonlar)
                                  Marker(
                                    point: n.nokta,
                                    width: 240,
                                    height: _nabiz!.acikNot == n.id ? 200 : 110,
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
                                  width: 40,
                                  height: 40,
                                  child: Semantics(
                                    button: true,
                                    label: '${h.turYazisi}: ${h.gorunenAd}',
                                    onTap: () => _hizmeteDokunuldu(h),
                                    excludeSemantics: true,
                                    child: GestureDetector(
                                      key: ValueKey('hizmet-${h.id}'),
                                      onTap: () => _hizmeteDokunuldu(h),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: MolaRenk.zemin,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          border: Border.all(
                                            color: hizmetRengi(h.tur),
                                            width: 2,
                                          ),
                                        ),
                                        child: Icon(
                                          hizmetIkonu(h.tur),
                                          size: 20,
                                          color: hizmetRengi(h.tur),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              if (_konum != null)
                                Marker(
                                  point: _konum!,
                                  width: 60,
                                  height: 60,
                                  child: Semantics(
                                    label: dil(
                                      'Bulunduğun yer',
                                      'Your location',
                                    ),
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
                                    semanticLabel: dil(
                                      'Aradığın adres',
                                      'The address you searched',
                                    ),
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
                                    semanticLabel: dil(
                                      'Seçtiğin nokta',
                                      'The point you picked',
                                    ),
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
            ),
            // Kenarları karartan ve alttan ılık bakır ışık veren örtü:
            // harita bir kâğıt gibi ortada parlasın.
            // Gündüz görünümünde örtü parşömen rengindedir.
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
              height: ust + 300,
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
              right: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _UstSerit(
                    genis: _aramaGenis,
                    arama: Row(
                      children: [
                        Expanded(
                          child: CamKutu(
                            bulanik: false,
                            dolgu: const EdgeInsets.symmetric(horizontal: 6),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    key: const ValueKey('arama'),
                                    controller: _arama,
                                    focusNode: _aramaOdak,
                                    textInputAction: TextInputAction.search,
                                    onChanged: _aramaDegisti,
                                    style: TextStyle(color: MolaRenk.metin),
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
                                          ? dil(
                                              'Bir yer ara',
                                              'Search for a place',
                                            )
                                          : dil(
                                              'Bir yer ya da adres ara',
                                              'Search for a place or address',
                                            ),
                                      hintStyle: TextStyle(
                                        color: MolaRenk.metinIkincil,
                                      ),
                                      border: InputBorder.none,
                                      prefixIcon: _aramaGenis
                                          ? IconButton(
                                              key: const ValueKey(
                                                'arama-kapat',
                                              ),
                                              tooltip: dil(
                                                'Aramayı kapat',
                                                'Close search',
                                              ),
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
                                              tooltip: dil(
                                                'Aramayı temizle',
                                                'Clear search',
                                              ),
                                              icon: const Icon(Icons.close),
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
                  if (_aramaVar &&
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
                                            ? dil('MOLA yeri', 'MOLA place')
                                            : dil(
                                                'MOLA yeri · '
                                                    '${mesafeYazisi(metreArasi(_merkez!, m.konum))}',
                                                'MOLA place · ${mesafeYazisi(metreArasi(_merkez!, m.konum))}',
                                              ),
                                      ),
                                      trailing: m.kapali
                                          ? const KapaliEtiketi()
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
                                      title: Text(_aramaKontrol.adresler[i].ad),
                                      subtitle:
                                          _aramaKontrol
                                              .adresler[i]
                                              .ayrinti
                                              .isEmpty
                                          ? null
                                          : Text(
                                              _aramaKontrol.adresler[i].ayrinti,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                      onTap: () =>
                                          _adresSec(_aramaKontrol.adresler[i]),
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
                            yazi: dil(
                              'Takip durdu · Sürdür',
                              'Paused · Resume',
                            ),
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
                              : '${_elleNokta != null ? dil('Seçtiğin nokta', 'Picked point') : dil('Çevrem', 'Around me')}'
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
                            0 => dil('Kategori', 'Category'),
                            1 => _kategoriler.first.etiket,
                            final n => dil('$n filtre', '$n filters'),
                          },
                          secili: _kategoriler.isNotEmpty,
                          acilir: true,
                          onTap: _filtreyiGoster,
                        ),
                        _Hap(
                          anahtar: const ValueKey('acik-hapi'),
                          ikon: Icons.schedule,
                          ikonRengi: _sadeceAcik ? MolaRenk.zumrut : null,
                          yazi: dil('Açık', 'Open'),
                          secili: _sadeceAcik,
                          onTap: _acikDegistir,
                        ),
                        if (_simdikiHava() case final h?)
                          _HavaHapi(hava: h, onTap: _havaNotunuGoster),
                        // Alt bant görünürken Rotam orada durur.
                        if (widget.listelerim.rotam.isNotEmpty && !_bantGorunur)
                          _Hap(
                            anahtar: const ValueKey('rotam'),
                            ikon: Icons.route,
                            yazi: dil(
                              'Rotam · ${widget.listelerim.rotam.length}',
                              'My route · ${widget.listelerim.rotam.length}',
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
                                    ? dil(
                                        'Eksik yeri nişangâhın altına getir.',
                                        'Bring the missing place under the crosshair.',
                                      )
                                    : dil(
                                        'Haritayı kaydır, nişangâhı istediğin '
                                            'yere getir.',
                                        'Move the map to bring the crosshair where you want.',
                                      ),
                              ),
                            ),
                            TextButton(
                              onPressed: () => setState(() {
                                _noktaSeciliyor = false;
                                _eksikYerIcin = false;
                              }),
                              child: Text(dil('Vazgeç', 'Cancel')),
                            ),
                            FilledButton(
                              key: const ValueKey('noktayi-sec'),
                              onPressed: _noktayiSec,
                              child: Text(
                                _eksikYerIcin
                                    ? dil('Burası', 'Here')
                                    : dil('Burayı seç', 'Pick this spot'),
                              ),
                            ),
                          ],
                        ),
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
                                dil(
                                  'Bu bölgenin yerleri hazırlanıyor.',
                                  'The places in this area are being prepared.',
                                ),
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
                                    ? dil(
                                        '${mesafeYazisi(_yaricap)} çevrende '
                                            'şimdilik bir yer yok. Mesafeyi '
                                            'açabilirsin.',
                                        'No places within ${mesafeYazisi(_yaricap)} for now. You can widen the distance.',
                                      )
                                    : dil(
                                        'Çevrende şimdilik bir MOLA yeri yok.',
                                        'No MOLA places around you for now.',
                                      ),
                              ),
                            ),
                            TextButton(
                              onPressed: _cevreyiGoster,
                              child: Text(dil('Göz at', 'Look around')),
                            ),
                          ],
                        ),
                      ),
                    )
                  else if (_uzaktan)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: KuculenBilgi(
                        key: const ValueKey('bolge-disi-bilgi'),
                        metin: _konum == null
                            ? _konumYoksaMetin()
                            : dil(
                                '${_bolge.ad} yerlerine uzaktan '
                                    'bakıyorsun. Konum düğmesi seni '
                                    'kendi çevrene döndürür.',
                                'You are looking at ${_bolge.ad} from afar. The location button brings you back to your own area.',
                              ),
                        kisa: _konum != null
                            ? dil('Uzaktan bakıyorsun', 'Looking from afar')
                            : _konumKontrol.araniyor
                            ? dil('Konum aranıyor', 'Finding location')
                            : dil('Konum yok', 'No location'),
                        eylem: _konum == null && !_konumKontrol.araniyor
                            ? TextButton(
                                key: const ValueKey('konum-coz'),
                                onPressed: _konumSorununuGider,
                                child: Text(switch (_konumKontrol.sorun) {
                                  KonumSorunu.kapali => dil('Aç', 'Turn on'),
                                  KonumSorunu.izinYok ||
                                  KonumSorunu.kaliciIzinYok => dil(
                                    'İzin ver',
                                    'Allow',
                                  ),
                                  null => dil('Tekrar dene', 'Try again'),
                                }),
                              )
                            : null,
                      ),
                    ),
                ],
              ),
            ),
            if (_bantGorunur)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: AnimatedSlide(
                  offset: _haritaKayiyor ? const Offset(0, 1.3) : Offset.zero,
                  duration: MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero
                      : const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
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
                        ? dil('Beni izle', 'Follow me')
                        : dil('Konumuma dön', 'Back to my location'),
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
            Positioned(
              left: 12,
              right: 12,
              bottom: _bantGorunur ? alt + kureAyari.cap + 10 : 20 + alt,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Sayfadan çıkınca da süren hikâye: duraklat, durdur.
                  SizedBox(
                    width: double.infinity,
                    child: DinlenenCubugu(ac: _dinleneniAc),
                  ),
                  if (MediaQuery.accessibleNavigationOf(context))
                    Padding(
                      padding: const EdgeInsets.only(right: 4, bottom: 8),
                      child: FloatingActionButton.extended(
                        key: const ValueKey('yakindaki-yerler'),
                        heroTag: 'yakindaki',
                        backgroundColor: MolaRenk.yuzey,
                        foregroundColor: MolaRenk.altin,
                        onPressed: _yakindakileriListele,
                        icon: const Icon(Icons.list),
                        label: Text(dil('Yakındaki yerler', 'Places nearby')),
                      ),
                    ),
                  if (_balonGoster && _nabiz!.acik != null)
                    AcikNotKarti(
                      not: _nabiz!.acik!,
                      tesekkur: () =>
                          unawaited(_notaTepki(_nabiz!.acik!, yanlis: false)),
                      yanlis: () =>
                          unawaited(_notaTepki(_nabiz!.acik!, yanlis: true)),
                      nabzaGit: () =>
                          _sehriGoster(_gecerliSehir, yalnizPaylasimlar: true),
                      kapat: () => _nabiz!.kapat(),
                    ),
                  if (!_bantGorunur)
                    Padding(
                      padding: EdgeInsets.only(
                        right: 4,
                        bottom: rota == null && _aramaKontrol.secilen == null
                            ? 8
                            : 12,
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
                            child: FloatingActionButton(
                              heroTag: 'konumum',
                              tooltip: _rota.tarif != null
                                  ? dil('Beni izle', 'Follow me')
                                  : dil('Konumuma dön', 'Back to my location'),
                              backgroundColor: _rota.tarifSerbest
                                  ? MolaRenk.zumrut
                                  : MolaRenk.yuzey,
                              foregroundColor: _rota.tarifSerbest
                                  ? MolaRenk.yuzey
                                  : MolaRenk.zumrut,
                              shape: CircleBorder(
                                side: BorderSide(
                                  color: MolaRenk.altin.withValues(alpha: 0.5),
                                ),
                              ),
                              onPressed: _konumumaDon,
                              child: Icon(
                                _rota.tarif != null
                                    ? Icons.gps_fixed
                                    : Icons.my_location,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (rota != null && _rota.tarif != null)
                    _TarifKarti(
                      hedef: rota,
                      tarif: _rota.tarif!,
                      kalanMetre: _konum == null
                          ? null
                          : metreArasi(_konum!, rota.konum),
                      yakindakiler: [
                        if (_konum != null)
                          for (final m in _istenenler)
                            if (m.id != rota.mekanId &&
                                metreArasi(_konum!, m.konum) <=
                                    tarifParlamaMetresi)
                              m,
                      ].take(4).toList(),
                      yakindakiSec: (m) => _pineDokunuldu(
                        YakinMekan(m, metreArasi(_konum ?? m.konum, m.konum)),
                      ),
                      bitir: _tarifiBitir,
                    )
                  else if (rota != null)
                    _RotaKarti(
                      hedef: rota,
                      kusUcusu: rotaBaslangici == null
                          ? null
                          : metreArasi(rotaBaslangici, rota.konum),
                      yol: _rota.yol,
                      araniyor: _rota.araniyor,
                      uzunOneri: _rota.uzunOneri,
                      ulasim: _rota.ulasim,
                      ulasimSec: widget.yolServisi == null
                          ? null
                          : (t) => _rotayaBasla(rota, tur: t),
                      yolUstu: yolUstu,
                      yolUstuSec: (m) => _pineDokunuldu(
                        YakinMekan(
                          m,
                          _merkez == null ? -1 : metreArasi(_merkez!, m.konum),
                        ),
                      ),
                      disHaritaya: widget.haritaDevri == null
                          ? null
                          : (t) => _disHaritayaGec(rota, t),
                      varisBekleniyor: _rota.varisBekleyen == rota,
                      durakBilgisi: !_rotam.suruyor
                          ? null
                          : dil(
                              'Rotam · durak ${_rotam.sira + 1}/${_rotam.duraklar.length}',
                              'My route · stop ${_rotam.sira + 1}/${_rotam.duraklar.length}',
                            ),
                      sonrakiDurak: kalanDuraklar.length > 1
                          ? _sonrakiDurak
                          : null,
                      aydinlatma: _aydinlatmaYazisi(rotaCizgisi),
                      rotamiGonder: () => _rotamiGonder(rota),
                      yolNotu:
                          _rota.yol != null &&
                              _rota.ulasim == UlasimTuru.yuruyus
                          ? yolNotu(
                              _rota.yol!.noktalar,
                              oturmaYerleri: oturmaYerleri,
                              hizmetler: widget.hizmetler,
                              metre: metreArasi,
                            )
                          : null,
                      kapat: _rotayiKapat,
                      yolaCik: _rota.yol == null ? null : _tarifeBasla,
                    )
                  else if (_aramaKontrol.secilen != null)
                    _AdresKarti(
                      adres: _aramaKontrol.secilen!,
                      metre: _merkez == null
                          ? null
                          : metreArasi(_merkez!, _aramaKontrol.secilen!.konum),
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
    );
  }
}

/// Listelerde kalıcı kapalı yerin yanına konan küçük "Kapalı" etiketi.
class KapaliEtiketi extends StatelessWidget {
  const KapaliEtiketi({super.key});

  @override
  Widget build(BuildContext context) => Text(
    dil('Kapalı', 'Closed'),
    style: TextStyle(
      color: MolaRenk.uyari,
      fontSize: 12,
      fontWeight: FontWeight.w600,
    ),
  );
}
