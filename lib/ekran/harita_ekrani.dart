import 'sehir_ekrani.dart';
import '../model/calisma_saatleri.dart';
import '../servis/saat.dart';
import '../veri/hazir_rotalar.dart';

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../durum/listelerim.dart';
import '../harita/harita_icerigi.dart';
import '../harita/mapbox_zemin.dart';
import '../harita/pin_resmi.dart';
import '../durum/mola_kontrol.dart';
import '../durum/puanlar.dart';
import '../durum/test_notlari.dart';
import '../model/mekan.dart';
import '../model/pilot_bolge.dart';
import '../servis/bildirim.dart';
import '../servis/harita_devri.dart';
import '../servis/harita_kaynagi.dart';
import '../servis/hareket.dart';
import '../servis/alerjen.dart';
import '../servis/hava.dart';
import 'hassasiyetlerim.dart';
import '../servis/karsilama.dart';
import '../servis/konum_kaynagi.dart';
import '../servis/kumeleme.dart';
import '../servis/mesafe.dart';
import '../servis/sesli_tetik.dart';
import '../servis/yol_servisi.dart';
import '../tema.dart';
import '../veri/pilot_bolgeler.dart';
import 'bilesenler.dart';
import 'mekan_paneli.dart';
import 'mola_modu.dart';
import 'puanlarim.dart';
import 'sesli_kapsul.dart';
import '../harita/cevrimdisi_harita.dart';
import '../servis/kesif_izi.dart';
import '../servis/seslendirici.dart';
import '../servis/yol_tarifi.dart';
import 'tanitim.dart';
import 'test_ekranlari.dart';
import '../dil.dart';
import 'panel.dart';

/// Yol tarifinin gideceği yer: bir MOLA yeri ya da aranan bir adres.
class RotaHedefi {
  const RotaHedefi({required this.ad, required this.konum, this.mekanId});

  final String ad;
  final LatLng konum;

  /// Hedef bir MOLA yeriyse onun kimliği.
  final String? mekanId;
}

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
  mola('Mola', MekanTuru.molaNoktasi, 'Breaks');

  const Kategori(this._etiket, this.tur, this._etiketEn);
  final String _etiket;
  final String _etiketEn;
  String get etiket => dil(_etiket, _etiketEn);
  final MekanTuru? tur;
}

/// Türkçe harfleri gözeterek küçük harfe çevirir (İ → i, I → ı).
String aramaBicimi(String s) =>
    s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase().trim();

/// Başka uygulamayla gidilen hedefe bu kadar yaklaşınca haber verilir.
const double varisMesafesi = 200;

/// Bu kadar süre yerinden kalkmayan kullanıcının konumu seyrek okunur.
const Duration tasarrufEsigi = Duration(minutes: 5);

/// Varınca çevrede MOLA yeri aranan ve çitin açıldığı mesafe.
const double varisCevresi = 1000;

/// Bundan hızlı adımlar (araç, konum sıçraması) yürüyüş puanı getirmez;
/// yaklaşık 9 km/sa.
const double yuruyusHizSiniri = 2.5;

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
    required this.mola,
    this.bolgeler,
    this.bildirimci,
    this.haberGunlugu,
    this.saat,
    this.karoGoster = true,
    this.canli = true,
    this.yolServisi,
    this.haritaDevri,
    this.puanlar,
    this.testNotlari,
    this.paylas,
    this.tanitimVar = false,
    this.karsilama,
    this.havaServisi,
    this.seslendirici,
    this.kesifIzi,
    this.cevrimdisi,
  });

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

  /// Menüde "MOLA nedir?" görünsün mü.
  final bool tanitimVar;

  /// Yürüyüş ve keşif puanı; boşsa ekran kendi (kaydedilmeyen) sayacını tutar.
  final Puanlar? puanlar;

  /// Araba ve toplu taşıma için yol tarifini telefonun harita uygulamasına
  /// devreder; boşsa bu düğmeler görünmez.
  final HaritaDevri? haritaDevri;

  /// Adres arama ve yol tarifi; boşsa (anahtar yoksa) arama yalnız MOLA
  /// yerlerinde yapılır ve rota düz çizgi olarak çizilir.
  final YolServisi? yolServisi;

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
  final _kamera3b = MapboxKamera();

  /// Son çizimdeki pin kümeleri; 3B haritada dokunulan pini bulmak için.
  var _sonKumeler = const <Kume<YakinMekan>>[];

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
  StreamSubscription<LatLng>? _akis;

  /// Oturulurken ya da molada konum seyrek okunur.
  bool _tasarruf = false;

  /// Kullanıcı konum takibini menüden durdurduysa.
  bool _takipDuraklatildi = false;
  late final HaberGunlugu _gunluk = widget.haberGunlugu ?? BellekHaberGunlugu();
  bool _onPlanda = true;

  late final Puanlar _puanlar = widget.puanlar ?? Puanlar(saat: widget.saat);
  late final TestNotlari _testNotlari =
      widget.testNotlari ?? TestNotlari(saat: widget.saat);
  final _hareketsizlik = Hareketsizlik();
  final _ugrama = UgramaIzleyici();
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

  /// Öneri verilen oturuş: önerilen bir yeri gezip buraya dönünce bonus.
  LatLng? _oneriBaslangici;
  DateTime? _oneriZamani;
  String? _gezilenOneri;
  // Öneriden Keşfet'le rota başlatılınca: hedef, başlangıç ve tahmini süre.
  Mekan? _oneriRotasi;
  DateTime? _oneriRotaZamani;
  int _oneriBeklenenDk = 0;
  bool _oneridenAyrildi = false;

  late final Karsilama _karsilama = widget.karsilama ?? Karsilama();
  (PilotBolge, List<Mekan>)? _radarKarsilama;

  // Masa kalkış ölçümü: mola başlayınca oturulan yer ve zaman.
  bool _molaOlcumu = false;
  LatLng? _molaCapasi;
  DateTime? _molaBaslangici;
  String? _molaYeri;

  /// Yalnız yürüyüş önerisi (çevrede yer yokken) günde bir kez verilir.
  String? _yuruyusOnerisiGunu;

  DateTime _simdi() => (widget.saat ?? DateTime.now)();

  LatLng? _konum;

  /// İlk konum şu an aranıyor mu.
  bool _konumAraniyor = false;

  /// Konum gelmiyorsa bilinen nedeni (kapalı, izin yok).
  KonumSorunu? _konumSorunu;
  double _yaricap = 50;
  Kategori _kategori = Kategori.tumu;
  RotaHedefi? _rotaHedefi;

  /// Hedefe giden yol; servis yoksa ya da bulunamazsa boş (düz çizgi).
  Yol? _yol;

  /// "Yola çık" denince açılan dönüş dönüş yol tarifi.
  YolTarifi? _tarif;
  late final KesifIzi _kesif = widget.kesifIzi ?? KesifIzi();
  LatLng? _tarifSonKonum;
  double _tarifYonu = 0;

  /// Yol tarifinde kullanıcı haritayı eliyle kaydırdıysa kamera onu
  /// izlemeyi bırakır; nişangâh düğmesi takibi geri açar.
  bool _tarifSerbest = false;
  UlasimTuru _ulasim = UlasimTuru.yuruyus;
  bool _yolAraniyor = false;

  /// Hedef uzaksa ilk önce toplu taşıma önerilir; yürüme yolu kullanıcı
  /// bir ulaşım seçince aranır.
  bool _uzunOneri = false;

  /// Başka bir harita uygulamasıyla gidilen hedef; yaklaşınca bir kez haber
  /// verilir, sonra boşalır.
  RotaHedefi? _varisBekleyen;

  /// Rotam'a başlanınca durakların kimlikleri ve şu anki durak.
  List<String>? _rotaYuruyusu;
  int _durak = 0;

  Mekan? _mekanBul(String id) {
    for (final m in widget.mekanlar) {
      if (m.id == id) return m;
    }
    return null;
  }

  /// Rotada henüz gidilmemiş duraklar (şu anki dahil).
  List<Mekan> get _kalanDuraklar {
    final y = _rotaYuruyusu;
    if (y == null) return const [];
    return [for (final id in y.skip(_durak)) ?_mekanBul(id)];
  }

  RotaHedefi _hedefi(Mekan m) =>
      RotaHedefi(ad: m.ad, konum: m.konum, mekanId: m.id);

  /// Aramaya yazılana uyan adresler.
  List<Adres> _adresler = const [];
  Timer? _adresZamanlayici;

  /// Arama sonuçlarından seçilen adres; haritada işaretlenir.
  Adres? _secilenAdres;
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
  /// kaplar; menü ve mola düğmeleri o sırada çekilir.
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
    _tasi(orta, yeni);
    setState(() => _yakinlik = yeni);
  }

  List<YakinMekan> get _gorunenler {
    if (_uzaktan) {
      return _suzulenler.map((m) => YakinMekan(m, -1)).toList();
    }
    return yakindakiler(_merkez!, _suzulenler, yaricapMetre: _etkinYaricap);
  }

  /// Bir noktadan sonra yürünebilecek en yakın nokta, mola bitince önerilir.
  /// Mola bitince önerilecek en yakın yer: önce henüz uğranmamış olanlar.
  YakinMekan? _sonrakiYer(LatLng nokta, {String? haricId}) {
    final digerleri = yakindakiler(
      nokta,
      _istenenler,
    ).where((y) => y.mekan.id != haricId).toList();
    if (digerleri.isEmpty) return null;
    final ugranan = widget.listelerim.ugrananlar;
    return digerleri.where((y) => !ugranan.contains(y.mekan.id)).firstOrNull ??
        digerleri.first;
  }

  String? _sonrakiOneri(YakinMekan? y) => y == null
      ? null
      : dil(
          '${y.mekan.ad}, yaklaşık ${yuruyusDakikasi(y.metre)} dk yürüme',
          '${y.mekan.ad}, about ${yuruyusDakikasi(y.metre)} min walk',
        );

  VoidCallback? _sonrakiyeGit(YakinMekan? y) => y == null
      ? null
      : () => _rotayaBasla(
          RotaHedefi(ad: y.mekan.ad, konum: y.mekan.konum, mekanId: y.mekan.id),
        );

  @override
  void initState() {
    super.initState();
    uygulamaSaati = widget.saat ?? DateTime.now;
    WidgetsBinding.instance.addObserver(this);
    _aramaOdak.addListener(() {
      if (mounted) setState(() {});
    });
    widget.bildirimci?.hazirla(dokunuldu: _bildirimeDokunuldu);
    widget.listelerim.addListener(_listelerDegisti);
    widget.mola.addListener(_molaDegisti);
    _puanlar.addListener(_listelerDegisti);
    _dakika = Timer.periodic(const Duration(minutes: 1), (_) {
      _hareketsizlikKontrol();
      _tasarrufGuncelle();
      _havaKontrol();
    });
    if (widget.karsilama == null) _karsilama.yukle();
    unawaited(
      _kesif.yukle().then((_) {
        if (mounted) setState(() {});
      }),
    );
    _konumuBaslat();
  }

  void _listelerDegisti() {
    if (!mounted) return;
    final rota = _rotaHedefi;
    setState(() {
      if (rota?.mekanId != null &&
          widget.listelerim.istenmiyorMu(rota!.mekanId!)) {
        _rotaHedefi = null;
        _yol = null;
      }
    });
  }

  /// Mola başlatılınca ölçüm açılır; sayaç sıfırlanırsa kalkış sayılmadan
  /// kapanır.
  /// Sayaç her saniye değişir; harita yalnız mola açılıp kapanınca yenilenir.
  bool _molaAcikti = false;

  /// Telefona kurulan mola bitişi bildiriminin saati.
  DateTime? _kurulanBitis;

  void _molaDegisti() {
    final m = widget.mola;
    if (m.calisiyor != _molaAcikti) {
      _molaAcikti = m.calisiyor;
      if (mounted) setState(() {});
    }
    if (m.bitisiAl()) _molaBitti();
    _molaBitisiniKur();
    _tasarrufGuncelle();
    if (m.calisiyor && !_molaOlcumu) {
      _molaOlcumu = true;
      _molaCapasi = _konum;
      _molaBaslangici = _simdi();
      _molaYeri = m.mekanAdi;
      _testNotlari.olay(OlayTuru.molaBasladi, mekanAdi: m.mekanAdi);
    } else if (_molaOlcumu && !m.calisiyor && m.sayac.gecen == Duration.zero) {
      _molaOlcumu = false;
    }
  }

  /// Mola açıkken oturulan yerden 100 m uzaklaşmak masadan kalkmak sayılır.
  void _molaKalkisi(LatLng k, DateTime simdi) {
    if (!_molaOlcumu) return;
    final capa = _molaCapasi;
    if (capa == null) {
      _molaCapasi = k;
      return;
    }
    if (metreArasi(k, capa) <= yerindeCemberi) return;
    _molaOlcumu = false;
    _molaCapasi = null;
    final bas = _molaBaslangici ?? simdi;
    _testNotlari.olay(
      OlayTuru.masadanKalkti,
      mekanAdi: _molaYeri,
      dakika: simdi.difference(bas).inMinutes,
      sayacBitti: widget.mola.bitti,
    );
  }

  void _menuyuAc() {
    menuAc(
      context,
      testNotlari: _testNotlari,
      paylas: widget.paylas ?? (_) async {},
      bakilanNokta: () {
        return _haritaOrtasi();
      },
      havaAc: widget.havaServisi == null ? null : _havaNotunuGoster,
      hassasiyetAc: () => hassasiyetleriAc(context, widget.listelerim),
      listelerimAc: _listelerimiGoster,
      puan: _puanlar.toplam,
      puanlarAc: _puanlariGoster,
      gizliSayisi: widget.listelerim.istenmeyenler.length,
      gizlenenlerAc: _gizlenenleriGoster,
      sehirAdi: _gecerliSehir.ad,
      sehirAc: () => _sehriGoster(_gecerliSehir),
      takipDuraklatildi: _takipDuraklatildi,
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

  Future<void> _konumuBaslat() async {
    if (_konumAraniyor) return;
    setState(() {
      _konumAraniyor = true;
      _konumSorunu = null;
    });
    final ilk = await widget.konumKaynagi.ilkKonum();
    if (!mounted) return;
    final sorun = ilk == null && _konum == null
        ? await widget.konumKaynagi.sorun()
        : null;
    if (!mounted) return;
    setState(() {
      _konumAraniyor = false;
      _konumSorunu = sorun;
    });
    if (ilk != null) _konumDegisti(ilk, ilkMi: true);
    _akisiKur();
  }

  /// Konum kapalıysa ayarını açar, izin yoksa yeniden ister; sonra yeniden
  /// arar. Ayarlardan dönünce de ([didChangeAppLifecycleState]) aranır.
  Future<void> _konumSorununuGider() async {
    final sorun = _konumSorunu;
    if (sorun != null) await widget.konumKaynagi.gider(sorun);
    if (!mounted) return;
    await _konumuBaslat();
  }

  void _akisiKur() {
    _akis?.cancel();
    _akis = null;
    if (_takipDuraklatildi) return;
    _akis = widget.konumKaynagi.akis(tasarruf: _tasarruf).listen(_konumDegisti);
  }

  /// Kullanıcı bir süredir yerinden kalkmadıysa ya da mola sayacı
  /// çalışıyorsa konum seyrek okunur; kalkınca hemen sıklaşır.
  void _tasarrufGuncelle() {
    final iste =
        widget.mola.calisiyor || _hareketsizlik.sure(_simdi()) >= tasarrufEsigi;
    if (iste == _tasarruf) return;
    _tasarruf = iste;
    if (_akis != null) _akisiKur();
  }

  void _takibiDegistir() {
    setState(() => _takipDuraklatildi = !_takipDuraklatildi);
    _akisiKur();
  }

  void _konumDegisti(LatLng k, {bool ilkMi = false}) {
    // İlk konum geç de gelse (ör. kapalı alanda uydu bulunamadıysa ya da
    // izin sonradan verildiyse) harita kullanıcının çevresine açılır.
    final ilkGelis = _konum == null;
    _kesif.konum(k);
    setState(() {
      _konum = k;
      _konumSorunu = null;
    });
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
    final hedef = _varisBekleyen;
    if (hedef != null && metreArasi(k, hedef.konum) <= varisMesafesi) {
      _varildi(hedef);
    }
    final durak = _kalanDuraklar.firstOrNull;
    if (durak != null &&
        _varisBekleyen == null &&
        metreArasi(k, durak.konum) <= durakMesafesi) {
      _durakTamam(durak);
    }
    final simdi = _simdi();
    _adimSay(k, simdi);
    _molaKalkisi(k, simdi);
    _hareketsizlik.konum(k, simdi);
    _havaKontrol();
    for (final m in _ugrama.konum(k, simdi, _istenenler)) {
      _ugrandi(m);
    }
    _oneriDonusu(k, simdi);
    _hareketsizlikKontrol();
    _karsilamaKontrol(k, simdi);
    _tasarrufGuncelle();
  }

  /// Radarındaki yerlerin şehrine gelince ve aylar sonra favori bir yerin
  /// semtine dönünce birer kez haber verir.
  void _karsilamaKontrol(LatLng k, DateTime simdi) {
    if (!mounted) return;
    final l = widget.listelerim;
    final sehir = bolgeBul(_bolgeler, k);
    final radardakiler = _karsilama.sehreGelis(
      sehir,
      widget.mekanlar,
      radar: l.radar,
      ugranan: l.ugrananlar,
    );
    if (sehir != null && radardakiler.isNotEmpty) {
      _radarKarsilama = (sehir, radardakiler);
      final baslik = dil(
        'Radarındaki yerlerin şehrindesin',
        'You are in the city of places on your radar',
      );
      final govde = radarCumlesi(sehir.ad, radardakiler);
      _haberVer(
        anahtar: 'radar-karsilama',
        baslik: baslik,
        govde: govde,
        yuk: radarYuku,
        eylem: dil('Göster', 'Show'),
        ac: _radarListesiGoster,
      );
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
        baslik: dil('Eski bir dostun yakında', 'An old favourite is nearby'),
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
      if (saniye > 0 && metre / saniye <= yuruyusHizSiniri) {
        _puanlar.yuruyus(metre);
      }
    }
    _sonAdim = k;
    _sonAdimZamani = simdi;
  }

  void _ugrandi(Mekan m) {
    if (!widget.listelerim.ugrandi(m.id)) return;
    _puanlar.ugrama(m.ad, mekanId: m.id);
    if (_oneriBaslangici != null && _oneriler.any((o) => o.id == m.id)) {
      _gezilenOneri = m.ad;
      _testNotlari.olay(OlayTuru.oneriyeGidildi, mekanAdi: m.ad);
    }
  }

  /// Önerilen bir yere Keşfet'le rota başlatılınca tahmini gidiş, gezme ve
  /// dönüş süresi tutulur. Konum kaybolsa da (müze içi, kapanan uygulama)
  /// bu süre dolunca gidilmiş sayılabilir.
  void _oneriRotasiBasladi(RotaHedefi hedef) {
    final bas = _oneriBaslangici;
    if (bas == null || hedef.mekanId == null || _oneriRotasi != null) return;
    final m = _oneriler.where((o) => o.id == hedef.mekanId).firstOrNull;
    if (m == null) return;
    _oneriRotasi = m;
    _oneriRotaZamani = _simdi();
    _oneridenAyrildi = false;
    _oneriBeklenenDk = oneriBeklenenDakika(bas, m);
    _testNotlari.olay(
      OlayTuru.oneriRotasi,
      mekanAdi: m.ad,
      dakika: _oneriBeklenenDk,
    );
  }

  /// Önerilen yeri gezip oturduğun yere dönünce bonus puan.
  void _oneriDonusu(LatLng k, DateTime simdi) {
    final bas = _oneriBaslangici;
    final z = _oneriZamani;
    if (bas == null || z == null) return;
    if (simdi.difference(z) > oneriGecerliligi) {
      _oneriBitti();
      return;
    }
    final uzakta = metreArasi(k, bas) > yerindeCemberi;
    if (uzakta) {
      _oneridenAyrildi = true;
      return;
    }
    var gezilen = _gezilenOneri;
    // Konum yere vardığını gösteremediyse süreye bakılır: tahmini sürenin
    // en az yarısı kadar uzakta kaldıysa gidilmiş sayılır.
    final rota = _oneriRotasi;
    final rz = _oneriRotaZamani;
    if (gezilen == null && rota != null && rz != null && _oneridenAyrildi) {
      final dk = simdi.difference(rz).inMinutes;
      if (dk * 2 >= _oneriBeklenenDk) {
        gezilen = rota.ad;
        _testNotlari.olay(
          OlayTuru.oneriyeGidildiSureden,
          mekanAdi: rota.ad,
          dakika: dk,
        );
      }
    }
    if (gezilen == null) return;
    _oneriBitti();
    _puanlar.oneriTamam(gezilen);
    _testNotlari.olay(OlayTuru.oneriTamam, mekanAdi: gezilen);
    if (mounted && _onPlanda) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          key: const ValueKey('oneri-tamam'),
          content: Text(
            dil(
              'Yürüyüşü tamamladın: ${Puanlar.oneriPuani} puan kazandın.',
              'Walk complete: you earned ${Puanlar.oneriPuani} points.',
            ),
          ),
        ),
      );
    }
  }

  /// Uzun süre aynı yerde kalınca bir kez kısa bir yürüyüş önerir.
  void _oneriBitti() {
    _oneriBaslangici = null;
    _gezilenOneri = null;
    _oneriRotasi = null;
    _oneriRotaZamani = null;
    _oneridenAyrildi = false;
  }

  void _hareketsizlikKontrol() {
    if (!mounted || _konum == null) return;
    // Bir yere giderken ya da Rotam'dayken zaten yoldasın.
    if (_rotaHedefi != null || _varisBekleyen != null) return;
    final simdi = _simdi();
    if (simdi.hour < 8 || simdi.hour >= 22) return;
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
      istenmeyen: widget.listelerim.istenmeyenler,
      favori: widget.listelerim.favoriler,
      radar: widget.listelerim.radar,
      hassasiyet: widget.listelerim.hassasiyetler,
      simdi: _simdi(),
    );
    final gun = gunAnahtari(simdi);
    // Çevrede yer yoksa yalnız yürüyüş önerisi; o da günde bir kez.
    if (oneriler.isEmpty && _yuruyusOnerisiGunu == gun) return;
    if (!_hareketsizlik.haberZamani(simdi)) return;
    if (oneriler.isEmpty) _yuruyusOnerisiGunu = gun;
    _oneriSun(
      capa: capa,
      oneriler: oneriler,
      baslik: oneriBasligi(_hareketsizlik.sure(simdi)),
      haber: const ValueKey('oneri-haberi'),
    );
  }

  /// Mola sayacı dolunca: titreşim, öneri listesi ve uygulama kapalıysa
  /// telefon bildirimi. Mola ekranı açıksa kendi kartını gösterir.
  /// Mola çalışırken bitiş saatine telefon bildirimi kurulu tutulur; süre
  /// uzayınca yeniden kurulur, durdurulunca kaldırılır. Süre dolunca
  /// uygulama açıksa kaldırılır (ekrandaki haber yeter), arka plandaysa
  /// öneri bildirimi aynı numarayla onun yerine geçer.
  void _molaBitisiniKur() {
    final b = widget.bildirimci;
    if (b == null) return;
    final m = widget.mola;
    if (m.calisiyor) {
      final hedef = _simdi().add(m.sayac.kalan);
      final eski = _kurulanBitis;
      if (eski == null ||
          hedef.difference(eski).abs() > const Duration(seconds: 5)) {
        _kurulanBitis = hedef;
        b.molaBitisiKur(hedef);
      }
    } else if (_kurulanBitis != null) {
      _kurulanBitis = null;
      if (!m.bitti || _onPlanda) b.molaBitisiIptal();
    }
  }

  void _molaBitti() {
    if (!mounted) return;
    HapticFeedback.vibrate();
    final capa = _molaCapasi ?? _konum ?? _merkez;
    if (capa == null) return;
    final oneriler = hareketOnerileri(
      capa,
      widget.mekanlar,
      ugranan: widget.listelerim.ugrananlar,
      istenmeyen: widget.listelerim.istenmeyenler,
      favori: widget.listelerim.favoriler,
      radar: widget.listelerim.radar,
      hassasiyet: widget.listelerim.hassasiyetler,
      simdi: _simdi(),
    );
    _oneriSun(
      capa: capa,
      oneriler: oneriler,
      baslik: dil('Mola süren doldu', 'Your break time is up'),
      haber: const ValueKey('mola-bitti-haberi'),
      haritaGorunmuyorsaSus: true,
    );
  }

  void _oneriSun({
    required LatLng capa,
    required List<Mekan> oneriler,
    required String baslik,
    required Key haber,
    bool haritaGorunmuyorsaSus = false,
  }) {
    final simdi = _simdi();
    setState(() => _oneriler = oneriler);
    _oneriBaslangici = oneriler.isEmpty ? null : capa;
    _oneriZamani = simdi;
    _gezilenOneri = null;
    _oneriRotasi = null;
    _oneriRotaZamani = null;
    _oneridenAyrildi = false;
    if (oneriler.isNotEmpty) {
      _testNotlari.olay(
        OlayTuru.oneriGosterildi,
        mekanAdi: oneriler.map((m) => m.ad).join(', '),
      );
    }
    final govde = oneriCumlesi(capa, oneriler);
    if (_onPlanda) {
      // Mola ekranı gibi başka bir sayfa açıksa o sayfa kendi kartını
      // gösterir; alttaki haritada haber çıkmaz.
      if (haritaGorunmuyorsaSus &&
          !(ModalRoute.of(context)?.isCurrent ?? true)) {
        return;
      }
      // Mola bitişi öncelikli: ekrandaki başka haberin arkasında beklemez.
      if (haritaGorunmuyorsaSus) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
      }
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
          oneriSatiri(capa, m, hassasiyet: widget.listelerim.hassasiyetler),
      ]);
    }
  }

  /// Tahmini saatte bir yeniler; sabah ilk açılışta hazırlık notunu,
  /// gezerken hava zorlaşınca yakındaki serin ya da sıcak yerleri gösterir.
  Future<void> _havaKontrol() async {
    final servis = widget.havaServisi;
    // Elle seçilen nokta ya da şehir varsa oranın havası gösterilir.
    final yer = _merkez;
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
      (m) =>
          m.tur != MekanTuru.tarihiAlan &&
          metreArasi(k, m.konum) <= ugramaMesafesi,
    );
    if (icerde) return;
    _sonHavaOnerisi = simdi;
    final siginaklar = havaSiginaklari(
      k,
      widget.mekanlar,
      istenmeyen: widget.listelerim.istenmeyenler,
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
                      'Hava tahminine şu an ulaşılamıyor.',
                      'The weather forecast cannot be reached right now.',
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
                  dil(
                    'Tahmin: Open-Meteo. Eşikler: $havaKaynaklari',
                    'Forecast: Open-Meteo. Thresholds: NWS heat index, ECCC wind chill, EPA UV index, Beaufort wind scale for cycling.',
                  ),
                  style: const TextStyle(
                    color: MolaRenk.metinIkincil,
                    fontSize: 12,
                  ),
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
        'Birini gezip buraya dönünce ${Puanlar.oneriPuani} puan kazanırsın.',
        'Visit one and come back here to earn ${Puanlar.oneriPuani} points.',
      ),
      liste: _oneriler,
      capa: capa,
    );
  }

  /// Radarındaki yerlerin şehrine gelince: o şehirdeki radar yerleri.
  void _radarListesiGoster() {
    final r = _radarKarsilama;
    final capa = _konum ?? _merkez;
    if (r == null || capa == null) return;
    _yerListesiGoster(
      kok: 'radar',
      baslik: dil(
        'Radarındaki yerler: ${r.$1.ad}',
        'Places on your radar: ${r.$1.ad}',
      ),
      alt: dil(
        'Gitmek istediğin yerler bu şehirde.',
        'Places you want to visit are in this city.',
      ),
      liste: r.$2,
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
                    Text(
                      '$baslik (${liste.length})',
                      style: Theme.of(ctx).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              if (liste.isEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                  child: Text(
                    bos,
                    style: const TextStyle(color: MolaRenk.metinIkincil),
                  ),
                ),
              for (final m in liste)
                ListTile(
                  key: ValueKey('$kok-satir-${m.id}'),
                  leading: Icon(turIkonu(m.tur), color: turRengi(m.tur)),
                  title: Text(m.ad),
                  subtitle: Text(
                    capa == null
                        ? m.tur.etiket
                        : '${mesafeYazisi(metreArasi(capa, m.konum))} · '
                              '${m.tur.etiket}',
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
                      baslik: dil('Favorilerim', 'My favourites'),
                      ikon: Icons.favorite,
                      renk: MolaRenk.mercan,
                      bos: dil(
                        'Henüz favorin yok. Bir yerin sayfasında '
                            '"Favorime ekle"ye dokunabilirsin.',
                        'No favourites yet. Tap "Add to favourites" on a place\'s page.',
                      ),
                      liste: sirala(widget.listelerim.favoriler),
                      cikar: widget.listelerim.favoriDegistir,
                    ),
                    bolum(
                      kok: 'radar',
                      baslik: dil('Radarım', 'My radar'),
                      ikon: Icons.radar,
                      renk: MolaRenk.zumrut,
                      bos: dil(
                        'Radarında yer yok. Gitmek istediğin yerleri '
                            'eklersen o şehre gelince MOLA haber verir.',
                        'Nothing on your radar. Add places you want to visit and MOLA will let you know when you reach that city.',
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
                Text(alt, style: const TextStyle(color: MolaRenk.metinIkincil)),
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
                                          'dk yürüme · ${m.tur.etiket}',
                                      '${yuruyusDakikasi(metreArasi(capa, m.konum))} min walk · ${m.tur.etiket}',
                                    ),
                                    style: const TextStyle(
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
                                        style: const TextStyle(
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _puanlariGoster() {
    molaPaneliAc<void>(
      context,
      builder: (ctx) => PuanlarimSayfasi(puanlar: _puanlar),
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
    setState(() {
      _rotaYuruyusu = [for (final m in duraklar) m.id];
      _durak = 0;
      _gozAtilan = null;
    });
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
    final y = _rotaYuruyusu;
    if (y == null) return;
    final kalan = _kalanDuraklar;
    if (kalan.length <= 1) {
      _rotayiKapat();
      return;
    }
    setState(() => _durak = y.indexOf(kalan[1].id));
    _rotayaBasla(_hedefi(kalan[1]));
  }

  /// Başka bir harita uygulamasıyla gidilen hedefe yaklaşınca bir kez:
  /// çevrede MOLA yeri varsa haber verilir, yoksa sessiz kalınır.
  Future<void> _varildi(RotaHedefi hedef) async {
    _varisBekleyen = null;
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
      _rotaHedefi = null;
      _yol = null;
      _yaricap = varisCevresi;
    });
    _konumumaDon();
  }

  /// Araba ya da toplu taşıma: aynı hedef telefonun harita uygulamasında
  /// açılır; MOLA arka planda varışı bekler.
  Future<void> _disHaritayaGec(RotaHedefi hedef, DisUlasim tur) async {
    final devir = widget.haritaDevri;
    if (devir == null) return;
    setState(() => _varisBekleyen = hedef);
    final acildi = await devir.ac(hedef.konum, tur, ad: hedef.ad);
    if (!acildi && mounted) {
      setState(() => _varisBekleyen = null);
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
    // Telefonun ayarlarında konum açılıp dönülmüşse yeniden aranır.
    if (_onPlanda && _konum == null && !_takipDuraklatildi) _konumuBaslat();
  }

  /// 50 metreye girilince: aynı yer için günde bir kez haber verir.
  /// Uygulama açıksa titreşim ve alt bilgi, kapalıysa telefon bildirimi.
  Future<void> _yaklasildi(List<Mekan> adaylar) async {
    final simdi = (widget.saat ?? DateTime.now)();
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

  void _bildirimeDokunuldu(String mekanId) {
    if (!mounted) return;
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
    if (_konumAraniyor) {
      return dil(
        'Konumun aranıyor; şimdilik $yer yerleri gösteriliyor.',
        'Finding your location; showing $yer places for now.',
      );
    }
    return switch (_konumSorunu) {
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
    if (_tarif != null) {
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
      _rotaHedefi = null;
      _seciliId = null;
    });
    _havaKontrol();
    _cevreyeYaklas();
  }

  void _bolgeSec(PilotBolge b) {
    setState(() {
      _elleNokta = null;
      _gozAtilan = b;
      _rotaHedefi = null;
      _seciliId = null;
    });
    _tasi(b.merkez, b.yakinlik);
  }

  /// Kategori seçimi: dokununca seçilir ve sayfa kapanır.
  void _filtreyiGoster() {
    molaPaneliAc<void>(
      context,
      builder: (ctx) => SafeArea(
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
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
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
                      onSelected: (_) {
                        setState(() => _kategori = k);
                        Navigator.of(ctx).pop();
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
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
                    dil('Çitin genişliği', 'Fence size'),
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
                    leading: const Icon(
                      Icons.my_location,
                      color: MolaRenk.altin,
                    ),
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
                  leading: const Icon(Icons.push_pin, color: MolaRenk.altin),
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
    final nokta = _merkez;
    final sonraki = nokta == null ? null : _sonrakiYer(nokta);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MolaModuEkrani(
          mola: widget.mola,
          sonrakiOneri: _sonrakiOneri(sonraki),
          sonrakiyeGit: _sonrakiyeGit(sonraki),
        ),
      ),
    );
  }

  /// Rotam: durakları sürükleyerek sırala, çıkar, en kısa sıraya diz,
  /// başla.
  /// Şu an bakılan yerin şehri; şehir dışındaysa son seçilen şehir.
  PilotBolge get _gecerliSehir =>
      _gozAtilan ?? bolgeBul(_bolgeler, _merkez) ?? _bolge;

  void _sehriGoster(PilotBolge sehir) {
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
          rotayiAl: () {
            if (mounted) _rotamiGoster();
          },
        ),
      ),
    );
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
                                style: const TextStyle(
                                  color: MolaRenk.zemin,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            title: Text(duraklar[i].ad),
                            subtitle: Text(duraklar[i].tur.etiket),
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
                  subtitle: Text(m.tur.etiket),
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
                  subtitle: Text(y.mekan.tur.etiket),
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
    final sonraki = _sonrakiYer(y.mekan.konum, haricId: y.mekan.id);
    await mekanPaneliAc(
      context,
      mekan: y.mekan,
      metre: metre,
      listelerim: widget.listelerim,
      mola: widget.mola,
      sonrakiOneri: _sonrakiOneri(sonraki),
      sonrakiyeGit: _sonrakiyeGit(sonraki),
      testNotlari: _testNotlari,
      kesfet: () => _rotayaBasla(
        RotaHedefi(ad: y.mekan.ad, konum: y.mekan.konum, mekanId: y.mekan.id),
      ),
    );
    if (mounted) setState(() => _seciliId = null);
  }

  /// Hedefe yol tarifi ister. Yol aranırken çizgi çizilmez; yol
  /// bulunamazsa kuş uçuşu kesik çizgi görünür.
  Future<void> _rotayaBasla(RotaHedefi hedef, {UlasimTuru? tur}) async {
    _oneriRotasiBasladi(hedef);
    final servis = widget.yolServisi;
    final baslangic = _merkez;
    final uzun =
        tur == null &&
        widget.haritaDevri != null &&
        baslangic != null &&
        metreArasi(baslangic, hedef.konum) > uzunYolMetresi;
    setState(() {
      _rotaHedefi = hedef;
      _secilenAdres = null;
      if (tur != null) _ulasim = tur;
      _yol = null;
      _uzunOneri = uzun;
      _yolAraniyor = !uzun && servis != null && baslangic != null;
    });
    if (uzun || servis == null || baslangic == null) return;
    final istenen = _ulasim;
    final yol = await servis.yolBul(baslangic, hedef.konum, istenen);
    if (!mounted || _rotaHedefi != hedef || _ulasim != istenen) return;
    setState(() {
      _yol = yol;
      _yolAraniyor = false;
      if (_tarif != null && yol != null) _tarif = YolTarifi(yol.adimlar);
    });
    if (yol != null && _tarif == null) {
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
  }

  void _rotayiKapat() {
    _tarifiBitir();
    setState(() {
      _rotaHedefi = null;
      _yol = null;
      _yolAraniyor = false;
      _uzunOneri = false;
      _varisBekleyen = null;
      _rotaYuruyusu = null;
      _durak = 0;
    });
  }

  /// Yaklaşınca parlayan MOLA yerlerinin uzaklığı.
  static const tarifParlamaMetresi = 150.0;

  /// Hedefe bu kadar yaklaşınca tarif biter.
  static const tarifVarisMetresi = 25.0;

  /// Tarifte harita elle kaydırıldı: kamera kullanıcıyı izlemeyi bırakır.
  void _tarifteKaydirildi() {
    if (_tarif == null || _tarifSerbest) return;
    setState(() => _tarifSerbest = true);
  }

  /// Nişangâh: tarifte kamerayı yeniden kullanıcının arkasına alır.
  void _tarifeOrtala() {
    setState(() => _tarifSerbest = false);
    final k = _konum ?? _tarifSonKonum;
    if (k != null) _tarifKamerasi(k);
  }

  void _tarifKamerasi(LatLng k) {
    if (_ucBoyutlu) {
      unawaited(_kamera3b.takipEt(k, _tarifYonu));
    } else {
      try {
        _harita.moveAndRotate(k, 17.5, -_tarifYonu);
      } catch (_) {}
    }
  }

  void _tarifeBasla() {
    final yol = _yol;
    if (yol == null || _rotaHedefi == null) return;
    setState(() {
      _tarif = YolTarifi(yol.adimlar);
      _tarifSerbest = false;
      _tarifSonKonum = null;
      _tarifYonu = yol.noktalar.length > 1
          ? yonAcisi(yol.noktalar.first, yol.noktalar[1])
          : 0;
    });
    final k = _konum ?? yol.noktalar.first;
    _tarifKonumu(k);
  }

  void _tarifiBitir({String? sonSoz}) {
    if (_tarif == null) return;
    setState(() {
      _tarif = null;
      _tarifSerbest = false;
    });
    final ses = widget.seslendirici;
    if (sonSoz != null) {
      unawaited(ses?.soyle(sonSoz));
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
    final tarif = _tarif;
    final hedef = _rotaHedefi;
    if (tarif == null || hedef == null) return;
    if (metreArasi(k, hedef.konum) <= tarifVarisMetresi) {
      _tarifiBitir(
        sonSoz: dil(
          '${hedef.ad} burada. Gerçek dünyaya dön ve keşfetmeye başla.',
          'You have arrived at ${hedef.ad}. Look up and start exploring.',
        ),
      );
      return;
    }
    final once = _tarifSonKonum;
    if (once == null || metreArasi(once, k) >= 4) {
      if (once != null) _tarifYonu = yonAcisi(once, k);
      _tarifSonKonum = k;
    }
    final soz = tarif.konum(k);
    if (soz != null) unawaited(widget.seslendirici?.soyle(soz));
    if (!_tarifSerbest) _tarifKamerasi(k);
    if (mounted) setState(() {});
  }

  void _aramaDegisti(String yazi) {
    setState(() => _secilenAdres = null);
    _adresZamanlayici?.cancel();
    final servis = widget.yolServisi;
    if (servis == null || yazi.trim().length < 3) {
      if (_adresler.isNotEmpty) setState(() => _adresler = const []);
      return;
    }
    _adresZamanlayici = Timer(const Duration(milliseconds: 400), () async {
      final sonuc = await servis.adresAra(
        yazi,
        yakin: _merkez ?? _bolge.merkez,
      );
      if (!mounted || _arama.text != yazi) return;
      setState(() => _adresler = sonuc);
    });
  }

  /// Aramaya uyan MOLA yerleri, yakından uzağa; en çok üç tane.
  List<Mekan> get _molaEslesen {
    final aranan = aramaBicimi(_arama.text);
    if (aranan.length < 2) return const [];
    final uyan = _istenenler
        .where((m) => aramaBicimi(m.ad).contains(aranan))
        .toList();
    final merkez = _merkez;
    if (merkez != null) {
      uyan.sort(
        (a, b) =>
            metreArasi(merkez, a.konum).compareTo(metreArasi(merkez, b.konum)),
      );
    }
    return uyan.take(3).toList();
  }

  Future<void> _molaSonucunaGit(Mekan m) async {
    _aramaOdak.unfocus();
    FocusScope.of(context).unfocus();
    setState(() {
      _arama.clear();
      _adresler = const [];
    });
    _tasi(m.konum, 17);
    setState(() => _yakinlik = 17);
    final metre = _merkez == null ? -1.0 : metreArasi(_merkez!, m.konum);
    await _pineDokunuldu(YakinMekan(m, metre));
  }

  void _adresSec(Adres a) {
    _aramaOdak.unfocus();
    FocusScope.of(context).unfocus();
    setState(() {
      _secilenAdres = a;
      _adresler = const [];
      _arama.clear();
      _rotaHedefi = null;
      _yol = null;
    });
    _tasi(a.konum, 16);
  }

  @override
  void dispose() {
    unawaited(_kesif.kaydet());
    _adresZamanlayici?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    widget.listelerim.removeListener(_listelerDegisti);
    widget.mola.removeListener(_molaDegisti);
    _puanlar.removeListener(_listelerDegisti);
    if (widget.puanlar == null) _puanlar.dispose();
    if (widget.testNotlari == null) _testNotlari.dispose();
    _dakika?.cancel();
    _akis?.cancel();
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

    final pinler = [
      for (final k in kumeler)
        HaritaPini(
          id: k.bas.mekan.id,
          konum: k.bas.mekan.konum,
          secili: _seciliId == k.bas.mekan.id,
          tarihi: k.bas.mekan.tur != MekanTuru.molaNoktasi,
          yakin:
              _tarif != null &&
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
              simge: rota != null && !_uzunOneri ? ulasimIkonu(_ulasim) : null,
            ),
          ),
        ),
      if (_secilenAdres != null)
        HaritaIsareti(
          id: 'adres',
          konum: _secilenAdres!.konum,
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
      if (rota != null && _yol != null)
        HaritaCizgisi(
          noktalar: rotaCizgisi,
          desen: _ulasim == UlasimTuru.yuruyus
              ? CizgiDeseni.noktali
              : CizgiDeseni.duz,
        )
      else if (rota != null && !_yolAraniyor)
        HaritaCizgisi(noktalar: rotaCizgisi, desen: CizgiDeseni.kesik),
    ];
    return MapboxZemin(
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
      altinBinalar: [for (final y in gorunenler) y.mekan.konum],
      pineDokunuldu: (id) {
        for (final k in _sonKumeler) {
          if (k.bas.mekan.id == id) {
            _kumeyeDokunuldu(k);
            return;
          }
        }
      },
      elleOynatildi: _tarifteKaydirildi,
      kameraDegisti: (_, yakinlik) {
        if ((yakinlik - _yakinlik).abs() > 0.25) {
          setState(() => _yakinlik = yakinlik);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cevredekiler = _gorunenler;
    final rota = _rotaHedefi;
    final rotaBaslangici = _merkez ?? _bolge.merkez;
    final rotaCizgisi = rota == null
        ? const <LatLng>[]
        : _yol?.noktalar ?? [rotaBaslangici, rota.konum];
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
              .where((m) => !(_rotaYuruyusu?.contains(m.id) ?? false))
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
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: _ucBoyutlu
                ? _ucBoyutluHarita(gorunenler, rota, rotaCizgisi, kalanDuraklar)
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
                      if (widget.karoGoster)
                        TileLayer(
                          urlTemplate: _karo.adres,
                          subdomains: _karo.altAlanlar,
                          userAgentPackageName: 'com.meczupsanat.mola',
                          // Yedek harita açık renklidir: önce koyulaştırılır.
                          // Mapbox'ın koyu zemini olduğu gibi kalır; açık renkli
                          // yedek harita koyulaştırılır.
                          tileBuilder: (context, karo, resim) => _karo.mapboxMu
                              ? karo
                              : ColorFiltered(
                                  colorFilter: zumrutFiltresi,
                                  child: darkModeTileBuilder(
                                    context,
                                    karo,
                                    resim,
                                  ),
                                ),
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
                                color: MolaRenk.altin.withValues(alpha: 0.45),
                                strokeWidth: 3,
                                pattern: StrokePattern.dashed(
                                  segments: const [6, 8],
                                ),
                              ),
                            // Yürüyüş yolu noktalı, bisiklet ve scooter düz
                            // çizgiyle; yol aranırken çizgi çizilmez.
                            if (_yol != null && _ulasim == UlasimTuru.yuruyus)
                              Polyline(
                                points: rotaCizgisi,
                                color: MolaRenk.altin,
                                strokeWidth: 6,
                                pattern: const StrokePattern.dotted(
                                  spacingFactor: 1.6,
                                ),
                              )
                            else if (_yol != null)
                              Polyline(
                                points: rotaCizgisi,
                                color: MolaRenk.altin,
                                strokeWidth: 5,
                                borderColor: MolaRenk.zemin,
                                borderStrokeWidth: 2,
                              )
                            else if (!_yolAraniyor)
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
                              color: MolaRenk.zumrut.withValues(alpha: 0.08),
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
                                              (u) => widget.listelerim.ugradiMi(
                                                u.mekan.id,
                                              ),
                                            )
                                            ? 0.5
                                            : 1,
                                        child: MolaPini(
                                          tur: k.bas.mekan.tur,
                                          secili: _seciliId == k.bas.mekan.id,
                                          adet: k.uyeler.length,
                                          simge: mekanSimgesi(k.bas.mekan),
                                        ),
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
                            ),
                          if (_konum != null)
                            Marker(
                              point: _konum!,
                              width: 60,
                              height: 60,
                              child: Semantics(
                                label: dil('Bulunduğun yer', 'Your location'),
                                child: NabizNokta(
                                  canli: widget.canli,
                                  simge: rota != null && !_uzunOneri
                                      ? ulasimIkonu(_ulasim)
                                      : null,
                                ),
                              ),
                            ),
                          if (_secilenAdres != null)
                            Marker(
                              point: _secilenAdres!.konum,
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
                              child: const Icon(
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
                  molaAc: _molaModunuAc,
                  menuAc: _menuyuAc,
                  genis: _aramaGenis,
                  arama: Row(
                    children: [
                      Expanded(
                        child: CamKutu(
                          bulanik: false,
                          dolgu: const EdgeInsets.symmetric(horizontal: 6),
                          child: TextField(
                            key: const ValueKey('arama'),
                            controller: _arama,
                            focusNode: _aramaOdak,
                            textInputAction: TextInputAction.search,
                            onChanged: _aramaDegisti,
                            style: const TextStyle(color: MolaRenk.metin),
                            decoration: InputDecoration(
                              hintText: widget.yolServisi == null
                                  ? dil('Bir yer ara', 'Search for a place')
                                  : dil(
                                      'Bir yer ya da adres ara',
                                      'Search for a place or address',
                                    ),
                              hintStyle: const TextStyle(
                                color: MolaRenk.metinIkincil,
                              ),
                              border: InputBorder.none,
                              prefixIcon: _aramaGenis
                                  ? IconButton(
                                      key: const ValueKey('arama-kapat'),
                                      tooltip: dil(
                                        'Aramayı kapat',
                                        'Close search',
                                      ),
                                      icon: const Icon(
                                        Icons.arrow_back,
                                        color: MolaRenk.altin,
                                      ),
                                      onPressed: _aramayiKapat,
                                    )
                                  : const Icon(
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
                      ),
                    ],
                  ),
                ),
                if (_aramaVar &&
                    (_adresler.isNotEmpty || _molaEslesen.isNotEmpty))
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: CamKutu(
                      key: const ValueKey('adres-sonuclari'),
                      dolgu: const EdgeInsets.symmetric(vertical: 4),
                      child: Material(
                        type: MaterialType.transparency,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight: MediaQuery.sizeOf(context).height * 0.4,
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
                                    onTap: () => _molaSonucunaGit(m),
                                  ),
                                for (var i = 0; i < _adresler.length; i++)
                                  ListTile(
                                    key: ValueKey('adres-$i'),
                                    dense: true,
                                    leading: const Icon(
                                      Icons.place_outlined,
                                      color: MolaRenk.bakir,
                                    ),
                                    title: Text(_adresler[i].ad),
                                    subtitle: _adresler[i].ayrinti.isEmpty
                                        ? null
                                        : Text(
                                            _adresler[i].ayrinti,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                    onTap: () => _adresSec(_adresler[i]),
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
                      if (_takipDuraklatildi)
                        _Hap(
                          anahtar: const ValueKey('takip-duraklatildi'),
                          ikon: Icons.location_disabled,
                          ikonRengi: MolaRenk.uyari,
                          yazi: dil('Takip durdu · Sürdür', 'Paused · Resume'),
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
                        ikon: _kategori.tur == null
                            ? Icons.tune
                            : turIkonu(_kategori.tur!),
                        ikonRengi: _kategori.tur == null
                            ? MolaRenk.altin
                            : turRengi(_kategori.tur!),
                        yazi: _kategori == Kategori.tumu
                            ? dil('Filtre', 'Filter')
                            : _kategori.etiket,
                        secili: _kategori != Kategori.tumu,
                        acilir: true,
                        onTap: _filtreyiGoster,
                      ),
                      if (_simdikiHava() case final h?)
                        _HavaHapi(hava: h, onTap: _havaNotunuGoster),
                      if (widget.listelerim.rotam.isNotEmpty)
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
                          const Icon(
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
                          const Icon(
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
                                  ? _konumYoksaMetin()
                                  : dil(
                                      '${_bolge.ad} yerlerine uzaktan '
                                          'bakıyorsun. Konum düğmesi seni '
                                          'kendi çevrene döndürür.',
                                      'You are looking at ${_bolge.ad} from afar. The location button brings you back to your own area.',
                                    ),
                            ),
                          ),
                          if (_konum == null && !_konumAraniyor)
                            TextButton(
                              key: const ValueKey('konum-coz'),
                              onPressed: _konumSorununuGider,
                              child: Text(switch (_konumSorunu) {
                                KonumSorunu.kapali => dil('Aç', 'Turn on'),
                                KonumSorunu.izinYok ||
                                KonumSorunu.kaliciIzinYok => dil(
                                  'İzin ver',
                                  'Allow',
                                ),
                                null => dil('Tekrar dene', 'Try again'),
                              }),
                            ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 20 + alt,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    right: 4,
                    bottom: rota == null && _secilenAdres == null ? 8 : 12,
                  ),
                  child: FloatingActionButton(
                    heroTag: 'konumum',
                    tooltip: _tarif != null
                        ? dil('Beni izle', 'Follow me')
                        : dil('Konumuma dön', 'Back to my location'),
                    backgroundColor: _tarifSerbest
                        ? MolaRenk.zumrut
                        : MolaRenk.yuzey,
                    foregroundColor: _tarifSerbest
                        ? MolaRenk.zemin
                        : MolaRenk.zumrut,
                    shape: CircleBorder(
                      side: BorderSide(
                        color: MolaRenk.altin.withValues(alpha: 0.5),
                      ),
                    ),
                    onPressed: _konumumaDon,
                    child: Icon(
                      _tarif != null ? Icons.gps_fixed : Icons.my_location,
                    ),
                  ),
                ),
                if (rota != null && _tarif != null)
                  _TarifKarti(
                    hedef: rota,
                    tarif: _tarif!,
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
                    kusUcusu: metreArasi(rotaBaslangici, rota.konum),
                    yol: _yol,
                    araniyor: _yolAraniyor,
                    uzunOneri: _uzunOneri,
                    ulasim: _ulasim,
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
                    varisBekleniyor: _varisBekleyen == rota,
                    durakBilgisi: _rotaYuruyusu == null
                        ? null
                        : dil(
                            'Rotam · durak ${_durak + 1}/${_rotaYuruyusu!.length}',
                            'My route · stop ${_durak + 1}/${_rotaYuruyusu!.length}',
                          ),
                    sonrakiDurak: kalanDuraklar.length > 1
                        ? _sonrakiDurak
                        : null,
                    kapat: _rotayiKapat,
                    yolaCik: _yol == null ? null : _tarifeBasla,
                  )
                else if (_secilenAdres != null)
                  _AdresKarti(
                    adres: _secilenAdres!,
                    metre: _merkez == null
                        ? null
                        : metreArasi(_merkez!, _secilenAdres!.konum),
                    yolTarifi: () => _rotayaBasla(
                      RotaHedefi(
                        ad: _secilenAdres!.ad,
                        konum: _secilenAdres!.konum,
                      ),
                    ),
                    kapat: () => setState(() => _secilenAdres = null),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Üst satır: menü (amblem), arama ve mola düğmesi.
class _UstSerit extends StatelessWidget {
  const _UstSerit({
    required this.mola,
    required this.molaAc,
    required this.menuAc,
    required this.arama,
    this.genis = false,
  });

  final MolaKontrol mola;
  final VoidCallback molaAc;
  final VoidCallback menuAc;
  final Widget arama;

  /// Arama açıkken kutu bütün satırı kaplar.
  final bool genis;

  @override
  Widget build(BuildContext context) {
    // Arama kutusu iki durumda da aynı anahtarla aynı satırda kalır;
    // böylece genişlerken klavye kapanmaz ve yazılan silinmez.
    final kutu = Expanded(key: const ValueKey('arama-yeri'), child: arama);
    if (genis) return Row(children: [kutu]);
    return Row(
      children: [
        CamKutu(
          bulanik: false,
          dolgu: EdgeInsets.zero,
          child: Tooltip(
            message: dil('Menü', 'Menu'),
            child: InkWell(
              key: const ValueKey('menu'),
              onTap: menuAc,
              borderRadius: BorderRadius.circular(24),
              child: const Padding(
                padding: EdgeInsets.fromLTRB(12, 12, 6, 12),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    MolaAmblemi(boyut: 22),
                    Icon(
                      Icons.expand_more,
                      size: 16,
                      color: MolaRenk.metinIkincil,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        kutu,
        const SizedBox(width: 8),
        ListenableBuilder(
          listenable: mola,
          builder: (context, _) => CamKutu(
            bulanik: false,
            dolgu: EdgeInsets.zero,
            child: mola.calisiyor
                ? TextButton.icon(
                    key: const ValueKey('mola-sayaci'),
                    onPressed: molaAc,
                    style: TextButton.styleFrom(
                      foregroundColor: MolaRenk.bakir,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      minimumSize: const Size(0, 48),
                    ),
                    icon: const Icon(Icons.hourglass_bottom, size: 18),
                    label: Text(
                      mola.kalanYazisi,
                      semanticsLabel: dil(
                        'Mola: ${mola.kalanYazisi} kaldı',
                        'Break: ${mola.kalanYazisi} left',
                      ),
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontFeatures: [FontFeature.tabularFigures()],
                      ),
                    ),
                  )
                : IconButton(
                    key: const ValueKey('mola-sayaci'),
                    tooltip: dil('Mola ver', 'Take a break'),
                    onPressed: molaAc,
                    color: MolaRenk.bakir,
                    icon: const Icon(Icons.local_cafe_outlined),
                  ),
          ),
        ),
      ],
    );
  }
}

/// İkinci satırdaki küçük düğme.
class _Hap extends StatelessWidget {
  const _Hap({
    required this.anahtar,
    required this.ikon,
    required this.yazi,
    required this.onTap,
    this.ikonRengi = MolaRenk.altin,
    this.yaziRengi = MolaRenk.metin,
    this.secili = false,
    this.acilir = false,
  });

  final Key anahtar;
  final IconData ikon;
  final Color ikonRengi;
  final Color yaziRengi;
  final String yazi;
  final bool secili;
  final bool acilir;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final kutu = CamKutu(
      bulanik: false,
      dolgu: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 16, color: ikonRengi),
          const SizedBox(width: 6),
          Text(
            yazi,
            style: TextStyle(
              color: yaziRengi,
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          if (acilir) ...[
            const SizedBox(width: 2),
            const Icon(
              Icons.expand_more,
              size: 16,
              color: MolaRenk.metinIkincil,
            ),
          ],
        ],
      ),
    );
    return Material(
      color: Colors.transparent,
      child: InkWell(
        key: anahtar,
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: secili
            ? DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: MolaRenk.altin, width: 1.2),
                ),
                child: kutu,
              )
            : kutu,
      ),
    );
  }
}

/// Hava hapı: hissedilen sıcaklık ve en zayıf durumun rengi. Hava kötüyse
/// uyarı ikonu çıkar; ayrıntı dokununca açılır.
class _HavaHapi extends StatelessWidget {
  const _HavaHapi({required this.hava, required this.onTap});

  final HavaSaati hava;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final d = anlikDurum(hava);
    final enKotu = [
      d.yuruyus,
      d.bisiklet,
      d.kesif,
    ].reduce((a, b) => a.index >= b.index ? a : b);
    final renk = HavaSeridi.renk(enKotu);
    return Semantics(
      label: dil(
        'Hava ${hava.hissedilen.round()} derece hissediliyor. '
            'Yürüyüş ${d.yuruyus.etiket}, bisiklet ${d.bisiklet.etiket}, '
            'keşif ${d.kesif.etiket}.',
        'Feels like ${hava.hissedilen.round()} degrees. '
            'Walking ${d.yuruyus.etiket}, cycling ${d.bisiklet.etiket}, '
            'exploring ${d.kesif.etiket}.',
      ),
      button: true,
      excludeSemantics: true,
      child: _Hap(
        anahtar: const ValueKey('hava-seridi'),
        ikon: enKotu == Uygunluk.kotu
            ? Icons.warning_amber_rounded
            : enKotu == Uygunluk.sinirli
            ? Icons.info_outline
            : Icons.wb_sunny_outlined,
        ikonRengi: renk,
        yaziRengi: enKotu == Uygunluk.iyi ? MolaRenk.metin : renk,
        yazi: '${hava.hissedilen.round()}° · ${enKotu.etiket}',
        onTap: onTap,
      ),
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

/// Dönüş için simge.
IconData donusIkonu(YolAdimi? a) {
  if (a == null || a.varisMi) return Icons.flag;
  return switch (a.yon) {
    'left' => Icons.turn_left,
    'right' => Icons.turn_right,
    'slight left' => Icons.turn_slight_left,
    'slight right' => Icons.turn_slight_right,
    'sharp left' => Icons.turn_sharp_left,
    'sharp right' => Icons.turn_sharp_right,
    'uturn' => Icons.u_turn_left,
    _ => Icons.straight,
  };
}

/// Yol tarifi açıkken alttaki kart: sıradaki dönüş, kalan yol ve
/// yaklaşılan MOLA yerleri.
class _TarifKarti extends StatelessWidget {
  const _TarifKarti({
    required this.hedef,
    required this.tarif,
    required this.kalanMetre,
    required this.yakindakiler,
    required this.yakindakiSec,
    required this.bitir,
  });

  final RotaHedefi hedef;
  final YolTarifi tarif;
  final double? kalanMetre;
  final List<Mekan> yakindakiler;
  final ValueChanged<Mekan> yakindakiSec;
  final VoidCallback bitir;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final a = tarif.siradaki;
    final donuseKalan = tarif.kalanMetre;
    final komut = a == null || a.komut.isEmpty
        ? dil('${hedef.ad} yönünde ilerle', 'Head towards ${hedef.ad}')
        : a.komut;
    return CamKutu(
      key: const ValueKey('tarif-karti'),
      dolgu: const EdgeInsets.fromLTRB(16, 12, 8, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(donusIkonu(a), color: MolaRenk.altin, size: 44),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (donuseKalan != null)
                      Text(
                        mesafeYazisi(donuseKalan),
                        key: const ValueKey('tarif-donuse-kalan'),
                        style: yazi.titleLarge?.copyWith(
                          color: MolaRenk.altin,
                          fontSize: 24,
                        ),
                      ),
                    Text(
                      komut,
                      key: const ValueKey('tarif-komut'),
                      style: yazi.titleMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            kalanMetre == null
                ? hedef.ad
                : dil(
                    '${hedef.ad} · ${mesafeYazisi(kalanMetre!)} kaldı',
                    '${hedef.ad} · ${mesafeYazisi(kalanMetre!)} to go',
                  ),
            key: const ValueKey('tarif-kalan'),
            style: const TextStyle(color: MolaRenk.metinIkincil),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (yakindakiler.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              dil('Hemen yanında:', 'Right next to you:'),
              style: const TextStyle(color: MolaRenk.altin),
            ),
            const SizedBox(height: 4),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final m in yakindakiler)
                  ActionChip(
                    key: ValueKey('tarif-yakin-${m.id}'),
                    visualDensity: VisualDensity.compact,
                    side: const BorderSide(color: MolaRenk.altin),
                    avatar: Icon(
                      turIkonu(m.tur),
                      size: 16,
                      color: turRengi(m.tur),
                    ),
                    label: Text(m.ad),
                    onPressed: () => yakindakiSec(m),
                  ),
              ],
            ),
          ],
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              key: const ValueKey('tarifi-bitir'),
              onPressed: bitir,
              icon: const Icon(Icons.close, size: 18),
              label: Text(dil('Tarifi bitir', 'End directions')),
            ),
          ),
        ],
      ),
    );
  }
}

class _RotaKarti extends StatelessWidget {
  const _RotaKarti({
    required this.hedef,
    required this.kusUcusu,
    required this.yol,
    required this.araniyor,
    required this.ulasim,
    required this.ulasimSec,
    required this.yolUstu,
    required this.yolUstuSec,
    required this.disHaritaya,
    required this.varisBekleniyor,
    required this.kapat,
    this.durakBilgisi,
    this.sonrakiDurak,
    this.uzunOneri = false,
    this.yolaCik,
  });

  /// Dönüş dönüş yol tarifini başlatır; yol bulunmadıysa boştur.
  final VoidCallback? yolaCik;

  /// Hedef uzak: önce toplu taşıma önerilir, yürüme yolu aranmadı.
  final bool uzunOneri;

  /// Rotam yürünüyorsa "Rotam · durak 2/5".
  final String? durakBilgisi;

  /// Şu anki durağı atlayıp sıradakine geçer; son duraksa boş.
  final VoidCallback? sonrakiDurak;
  final RotaHedefi hedef;

  /// Rotanın yakınından geçtiği MOLA yerleri, yoldaki sırasıyla.
  final List<Mekan> yolUstu;
  final ValueChanged<Mekan> yolUstuSec;

  /// Araba ve toplu taşıma; boşsa düğmeler görünmez.
  final ValueChanged<DisUlasim>? disHaritaya;

  /// Kullanıcı başka uygulamayla gidiyor; varınca MOLA haber verecek.
  final bool varisBekleniyor;
  final double kusUcusu;
  final Yol? yol;
  final bool araniyor;
  final UlasimTuru ulasim;

  /// Boşsa yol servisi yoktur; yalnız kuş uçuşu yürüyüş gösterilir.
  final ValueChanged<UlasimTuru>? ulasimSec;
  final VoidCallback kapat;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final y = yol;
    final String bilgi;
    if (y != null) {
      bilgi = dil(
        '${mesafeYazisi(y.metre)} · yaklaşık ${y.dakika} dk '
            '${ulasim.kisa}',
        '${mesafeYazisi(y.metre)} · about ${y.dakika} min ${ulasim.kisa}',
      );
    } else if (araniyor) {
      bilgi = dil('Yol aranıyor…', 'Finding a route…');
    } else if (uzunOneri) {
      bilgi = dil(
        'Kuş uçuşu ${mesafeYazisi(kusUcusu)} · yürümek için uzun bir yol',
        '${mesafeYazisi(kusUcusu)} as the crow flies · a long way to walk',
      );
    } else {
      bilgi = dil(
        'Kuş uçuşu ${mesafeYazisi(kusUcusu)} · yaklaşık '
            '${yuruyusDakikasi(kusUcusu)} dk yürüme',
        '${mesafeYazisi(kusUcusu)} as the crow flies · about ${yuruyusDakikasi(kusUcusu)} min walk',
      );
    }
    return CamKutu(
      key: const ValueKey('rota-karti'),
      dolgu: const EdgeInsets.fromLTRB(16, 12, 4, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                uzunOneri ? Icons.directions_bus : ulasimIkonu(ulasim),
                color: MolaRenk.altin,
                size: 30,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (durakBilgisi != null)
                      Text(
                        durakBilgisi!,
                        key: const ValueKey('durak-bilgisi'),
                        style: const TextStyle(color: MolaRenk.altin),
                      ),
                    Text(
                      dil('Rota: ${hedef.ad}', 'Route: ${hedef.ad}'),
                      style: yazi.titleLarge?.copyWith(fontSize: 22),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      bilgi,
                      key: const ValueKey('rota-bilgi'),
                      style: const TextStyle(color: MolaRenk.metinIkincil),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: dil('Rotayı kapat', 'Close route'),
                icon: const Icon(Icons.close),
                onPressed: kapat,
              ),
            ],
          ),
          if (yolaCik != null && !uzunOneri) ...[
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: FilledButton.icon(
                key: const ValueKey('yola-cik'),
                onPressed: yolaCik,
                icon: const Icon(Icons.navigation),
                label: Text(dil('Yola çık', 'Start')),
              ),
            ),
          ],
          if (ulasimSec != null) ...[
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: [
                for (final t in UlasimTuru.values)
                  ChoiceChip(
                    key: ValueKey('ulasim-${t.name}'),
                    visualDensity: VisualDensity.compact,
                    avatar: Icon(ulasimIkonu(t), size: 16),
                    label: Text(t.etiket),
                    selected: !uzunOneri && ulasim == t,
                    onSelected: (_) => ulasimSec!(t),
                  ),
              ],
            ),
          ],
          if (yolUstu.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              yolUstu.length == 1
                  ? dil(
                      'Yol üstünde bir MOLA yeri var:',
                      'There is a MOLA place on the way:',
                    )
                  : dil(
                      'Yol üstünde ${yolUstu.length} MOLA yeri var:',
                      'There are ${yolUstu.length} MOLA places on the way:',
                    ),
              key: const ValueKey('yol-ustu'),
              style: const TextStyle(color: MolaRenk.altin),
            ),
            const SizedBox(height: 4),
            SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (final m in yolUstu)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ActionChip(
                        key: ValueKey('yol-ustu-${m.id}'),
                        visualDensity: VisualDensity.compact,
                        avatar: Icon(
                          turIkonu(m.tur),
                          size: 16,
                          color: turRengi(m.tur),
                        ),
                        label: Text(m.ad),
                        onPressed: () => yolUstuSec(m),
                      ),
                    ),
                ],
              ),
            ),
          ],
          if (disHaritaya != null && uzunOneri) ...[
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: FilledButton.icon(
                key: const ValueKey('uzun-toplu'),
                onPressed: () => disHaritaya!(DisUlasim.toplu),
                icon: const Icon(Icons.directions_bus),
                label: Text(
                  dil('Toplu taşımayla git', 'Go by public transport'),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                key: const ValueKey('uzun-araba'),
                onPressed: () => disHaritaya!(DisUlasim.araba),
                icon: const Icon(Icons.directions_car, size: 18),
                label: Text(dil('Arabayla git', 'Go by car')),
              ),
            ),
          ] else if (disHaritaya != null) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  (y?.metre ?? kusUcusu) > uzunYolMetresi
                      ? dil(
                          'Bu yol ${ulasim.kisa} için uzun. Daha hızlı:',
                          'This is a long way. Faster:',
                        )
                      : dil('Uzun yol için:', 'For longer trips:'),
                  key: const ValueKey('uzun-yol'),
                  style: TextStyle(
                    color: (y?.metre ?? kusUcusu) > uzunYolMetresi
                        ? MolaRenk.altin
                        : MolaRenk.metinIkincil,
                  ),
                ),
                for (final t in DisUlasim.values)
                  Padding(
                    padding: EdgeInsets.zero,
                    child: OutlinedButton.icon(
                      key: ValueKey('dis-${t.name}'),
                      onPressed: () => disHaritaya!(t),
                      icon: Icon(
                        t == DisUlasim.toplu
                            ? Icons.directions_bus
                            : Icons.directions_car,
                        size: 18,
                      ),
                      label: Text(t.etiket),
                    ),
                  ),
              ],
            ),
          ],
          if (sonrakiDurak != null)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                key: const ValueKey('sonraki-durak'),
                onPressed: sonrakiDurak,
                icon: const Icon(Icons.skip_next),
                label: Text(dil('Bu durağı atla', 'Skip this stop')),
              ),
            ),
          if (varisBekleniyor) ...[
            const SizedBox(height: 6),
            Text(
              dil(
                'Varınca MOLA sana haber verecek.',
                'MOLA will let you know when you arrive.',
              ),
              key: ValueKey('varis-bekleniyor'),
              style: TextStyle(color: MolaRenk.metinIkincil),
            ),
          ],
        ],
      ),
    );
  }
}

/// Bundan uzun yolda araba ve toplu taşıma öne çıkarılır.
const uzunYolMetresi = 8000.0;

IconData ulasimIkonu(UlasimTuru t) => switch (t) {
  UlasimTuru.yuruyus => Icons.directions_walk,
  UlasimTuru.bisiklet => Icons.directions_bike,
  UlasimTuru.scooter => Icons.electric_scooter,
};

/// Arama sonuçlarından seçilen adresin kartı.
class _AdresKarti extends StatelessWidget {
  const _AdresKarti({
    required this.adres,
    required this.metre,
    required this.yolTarifi,
    required this.kapat,
  });
  final Adres adres;
  final double? metre;
  final VoidCallback yolTarifi;
  final VoidCallback kapat;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final m = metre;
    return CamKutu(
      key: const ValueKey('adres-karti'),
      dolgu: const EdgeInsets.fromLTRB(16, 12, 4, 12),
      child: Row(
        children: [
          const Icon(Icons.place, color: MolaRenk.bakir, size: 30),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  adres.ad,
                  style: yazi.titleLarge?.copyWith(fontSize: 22),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  [
                    if (adres.ayrinti.isNotEmpty) adres.ayrinti,
                    if (m != null)
                      dil(
                        'kuş uçuşu ${mesafeYazisi(m)}',
                        '${mesafeYazisi(m)} as the crow flies',
                      ),
                  ].join(' · '),
                  style: const TextStyle(color: MolaRenk.metinIkincil),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          TextButton.icon(
            key: const ValueKey('yol-tarifi'),
            onPressed: yolTarifi,
            icon: const Icon(Icons.directions),
            label: Text(dil('Yol tarifi', 'Directions')),
          ),
          IconButton(
            tooltip: dil('Adresi kapat', 'Close address'),
            icon: const Icon(Icons.close),
            onPressed: kapat,
          ),
        ],
      ),
    );
  }
}

/// Rotam'da durak varken görünen, dokununca Rotam'ı açan düğme.
/// Ekran okuyucunun bir pin için söylediği cümle.
String pinEtiketi(YakinMekan y, {int digerSayisi = 0, bool ugrandi = false}) {
  final m = y.mekan;
  final parca = <String>[m.ad, m.tur.etiket];
  if (y.metre >= 0) {
    parca.add(
      dil('${mesafeYazisi(y.metre)} uzakta', '${mesafeYazisi(y.metre)} away'),
    );
  }
  if (m.kapali || m.saatler?.durum(uygulamaSaati())?.acik == Acik.kapali) {
    parca.add(dil('şu an kapalı', 'closed right now'));
  }
  if (ugrandi) parca.add(dil('uğradın', 'visited'));
  if (digerSayisi > 0) {
    parca.add(
      dil(
        'yanında $digerSayisi yer daha',
        '${sayili(digerSayisi, 'more place')} next to it',
      ),
    );
  }
  return parca.join(', ');
}

/// Anlık hava şeridi: sıcaklık ve yürüyüş, bisiklet, keşif için durum.
class HavaSeridi extends StatelessWidget {
  const HavaSeridi({super.key, required this.hava});

  final HavaSaati hava;

  static Color renk(Uygunluk u) => switch (u) {
    Uygunluk.iyi => MolaRenk.zumrut,
    Uygunluk.sinirli => MolaRenk.altin,
    Uygunluk.kotu => MolaRenk.uyari,
  };

  @override
  Widget build(BuildContext context) {
    final d = anlikDurum(hava);
    Widget parca(IconData ikon, Uygunluk u, String ad) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(ikon, size: 16, color: renk(u)),
        const SizedBox(width: 2),
        Text(
          u.etiket,
          key: ValueKey('hava-$ad-${u.name}'),
          style: TextStyle(color: renk(u), fontSize: 12.5),
        ),
      ],
    );
    return Semantics(
      label: dil(
        'Hava ${hava.hissedilen.round()} derece hissediliyor. '
            'Yürüyüş ${d.yuruyus.etiket}, bisiklet ${d.bisiklet.etiket}, '
            'keşif ${d.kesif.etiket}.',
        'Feels like ${hava.hissedilen.round()} degrees. '
            'Walking ${d.yuruyus.etiket}, cycling ${d.bisiklet.etiket}, '
            'exploring ${d.kesif.etiket}.',
      ),
      excludeSemantics: true,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${hava.hissedilen.round()}°',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(width: 8),
            parca(Icons.directions_walk, d.yuruyus, 'yuruyus'),
            const SizedBox(width: 8),
            parca(Icons.directions_bike, d.bisiklet, 'bisiklet'),
            const SizedBox(width: 8),
            parca(Icons.explore_outlined, d.kesif, 'kesif'),
          ],
        ),
      ),
    );
  }
}
