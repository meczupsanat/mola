import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../durum/listelerim.dart';
import '../durum/mola_kontrol.dart';
import '../durum/puanlar.dart';
import '../durum/test_notlari.dart';
import '../model/mekan.dart';
import '../model/pilot_bolge.dart';
import '../servis/bildirim.dart';
import '../servis/harita_devri.dart';
import '../servis/harita_kaynagi.dart';
import '../servis/hareket.dart';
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
import 'tanitim.dart';
import 'test_ekranlari.dart';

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

/// Başka uygulamayla gidilen hedefe bu kadar yaklaşınca haber verilir.
const double varisMesafesi = 200;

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
  });

  /// Radar karşılaması ve müdavim hatırlatıcısı; boşsa bellekte tutulur.
  final Karsilama? karsilama;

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
  final _tetik = SesliTetik();
  final _arama = TextEditingController();
  StreamSubscription<LatLng>? _akis;
  late final HaberGunlugu _gunluk = widget.haberGunlugu ?? BellekHaberGunlugu();
  bool _onPlanda = true;

  late final Puanlar _puanlar = widget.puanlar ?? Puanlar(saat: widget.saat);
  late final TestNotlari _testNotlari =
      widget.testNotlari ?? TestNotlari(saat: widget.saat);
  final _hareketsizlik = Hareketsizlik();
  final _ugrama = UgramaIzleyici();
  Timer? _dakika;
  LatLng? _sonAdim;
  DateTime? _sonAdimZamani;

  /// Son öneri bildirimindeki yerler; dokununca listesi açılır.
  List<Mekan> _oneriler = const [];

  /// Öneri verilen oturuş: önerilen bir yeri gezip buraya dönünce bonus.
  LatLng? _oneriBaslangici;
  DateTime? _oneriZamani;
  String? _gezilenOneri;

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
  double _yaricap = 50;
  Kategori _kategori = Kategori.tumu;
  RotaHedefi? _rotaHedefi;

  /// Hedefe giden yol; servis yoksa ya da bulunamazsa boş (düz çizgi).
  Yol? _yol;
  UlasimTuru _ulasim = UlasimTuru.yuruyus;
  bool _yolAraniyor = false;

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
    widget.mola.addListener(_molaDegisti);
    _puanlar.addListener(_listelerDegisti);
    _dakika = Timer.periodic(
      const Duration(minutes: 1),
      (_) => _hareketsizlikKontrol(),
    );
    if (widget.karsilama == null) _karsilama.yukle();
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
  void _molaDegisti() {
    final m = widget.mola;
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
        try {
          return _harita.camera.center;
        } catch (_) {
          return _merkez;
        }
      },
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
    for (final m in _ugrama.konum(k, simdi, _istenenler)) {
      _ugrandi(m);
    }
    _oneriDonusu(k, simdi);
    _hareketsizlikKontrol();
    _karsilamaKontrol(k, simdi);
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
      const baslik = 'Radarındaki yerlerin şehrindesin';
      final govde = radarCumlesi(sehir.ad, radardakiler);
      _haberVer(
        anahtar: 'radar-karsilama',
        baslik: baslik,
        govde: govde,
        yuk: radarYuku,
        eylem: 'Göster',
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
        baslik: 'Eski bir dostun yakında',
        govde: mudavimCumlesi(m, metre),
        yuk: m.id,
        eylem: 'Aç',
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
    _puanlar.ugrama(m.ad);
    if (_oneriBaslangici != null && _oneriler.any((o) => o.id == m.id)) {
      _gezilenOneri = m.ad;
      _testNotlari.olay(OlayTuru.oneriyeGidildi, mekanAdi: m.ad);
    }
  }

  /// Önerilen yeri gezip oturduğun yere dönünce bonus puan.
  void _oneriDonusu(LatLng k, DateTime simdi) {
    final bas = _oneriBaslangici;
    final z = _oneriZamani;
    if (bas == null || z == null) return;
    if (simdi.difference(z) > oneriGecerliligi) {
      _oneriBaslangici = null;
      return;
    }
    final gezilen = _gezilenOneri;
    if (gezilen == null || metreArasi(k, bas) > yerindeCemberi) return;
    _oneriBaslangici = null;
    _gezilenOneri = null;
    _puanlar.oneriTamam(gezilen);
    _testNotlari.olay(OlayTuru.oneriTamam, mekanAdi: gezilen);
    if (mounted && _onPlanda) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          key: const ValueKey('oneri-tamam'),
          content: Text(
            'Yürüyüşü tamamladın: ${Puanlar.oneriPuani} puan kazandın.',
          ),
        ),
      );
    }
  }

  /// Uzun süre aynı yerde kalınca bir kez kısa bir yürüyüş önerir.
  void _hareketsizlikKontrol() {
    if (!mounted || _konum == null) return;
    // Bir yere giderken ya da Rotam'dayken zaten yoldasın.
    if (_rotaHedefi != null || _varisBekleyen != null) return;
    final simdi = _simdi();
    if (simdi.hour < 8 || simdi.hour >= 22) return;
    final capa = _hareketsizlik.capa;
    if (capa == null) return;
    final oneriler = hareketOnerileri(
      capa,
      widget.mekanlar,
      ugranan: widget.listelerim.ugrananlar,
      istenmeyen: widget.listelerim.istenmeyenler,
      favori: widget.listelerim.favoriler,
      radar: widget.listelerim.radar,
    );
    final gun = gunAnahtari(simdi);
    // Çevrede yer yoksa yalnız yürüyüş önerisi; o da günde bir kez.
    if (oneriler.isEmpty && _yuruyusOnerisiGunu == gun) return;
    if (!_hareketsizlik.haberZamani(simdi)) return;
    if (oneriler.isEmpty) _yuruyusOnerisiGunu = gun;
    final sure = _hareketsizlik.sure(simdi);
    setState(() => _oneriler = oneriler);
    _oneriBaslangici = oneriler.isEmpty ? null : capa;
    _oneriZamani = simdi;
    _gezilenOneri = null;
    if (oneriler.isNotEmpty) {
      _testNotlari.olay(
        OlayTuru.oneriGosterildi,
        mekanAdi: oneriler.map((m) => m.ad).join(', '),
      );
    }
    final baslik = oneriBasligi(sure);
    final govde = oneriCumlesi(capa, oneriler);
    if (_onPlanda) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          key: const ValueKey('oneri-haberi'),
          duration: const Duration(seconds: 12),
          content: Text('$baslik. $govde'),
          action: oneriler.isEmpty
              ? null
              : SnackBarAction(label: 'Göster', onPressed: _onerileriGoster),
        ),
      );
    } else {
      widget.bildirimci?.oneriGoster(baslik, govde, [
        for (final m in oneriler) oneriSatiri(capa, m),
      ]);
    }
  }

  void _onerileriGoster() {
    final capa = _hareketsizlik.capa ?? _merkez;
    if (_oneriler.isEmpty || capa == null) return;
    _yerListesiGoster(
      kok: 'oneri',
      baslik: 'Kısa bir yürüyüşe ne dersin?',
      alt: 'Birini gezip buraya dönünce ${Puanlar.oneriPuani} puan kazanırsın.',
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
      baslik: 'Radarındaki yerler: ${r.$1.ad}',
      alt: 'Gitmek istediğin yerler bu şehirde.',
      liste: r.$2,
      capa: capa,
    );
  }

  void _yerListesiGoster({
    required String kok,
    required String baslik,
    required String alt,
    required List<Mekan> liste,
    required LatLng capa,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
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
                      _pineDokunuldu(YakinMekan(m, metreArasi(capa, m.konum)));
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
                                  '${yuruyusDakikasi(metreArasi(capa, m.konum))} '
                                  'dk yürüme · ${m.tur.etiket}',
                                  style: const TextStyle(
                                    color: MolaRenk.metinIkincil,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                ZiyaretBilgisi(mekan: m),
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
    );
  }

  void _puanlariGoster() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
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
                ? '${durak.ad}: rotanı tamamladın. Afiyetle, keyifle.'
                : '${durak.ad} tamam. Sıradaki durak: ${sonraki.ad}.',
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
          content: Text('Varmak üzeresin: ${hedef.ad}. ${varisCumlesi(sayi)}'),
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
    final acildi = await devir.ac(hedef.konum, tur);
    if (!acildi && mounted) {
      setState(() => _varisBekleyen = null);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harita uygulaması açılamadı.')),
      );
    }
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

  /// Rotam: durakları sürükleyerek sırala, çıkar, en kısa sıraya diz,
  /// başla.
  void _rotamiGoster() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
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
                      'Rotam',
                      style: Theme.of(ctx).textTheme.titleLarge,
                    ),
                    subtitle: Text(
                      duraklar.isEmpty
                          ? 'Bir yerin kartındaki "Rotama ekle" ile durak ekle.'
                          : '${duraklar.length} durak. Sıralamak için '
                                'basılı tutup sürükle.',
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
                              tooltip: 'Rotadan çıkar',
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
                      label: const Text('En kısa sıraya diz'),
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
                        label: const Text('Rotama başla'),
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
      testNotlari: _testNotlari,
      kesfet: () => _rotayaBasla(
        RotaHedefi(ad: y.mekan.ad, konum: y.mekan.konum, mekanId: y.mekan.id),
      ),
    );
    if (mounted) setState(() => _seciliId = null);
  }

  /// Hedefe yol tarifi ister; gelene kadar düz çizgi görünür.
  Future<void> _rotayaBasla(RotaHedefi hedef, {UlasimTuru? tur}) async {
    final servis = widget.yolServisi;
    final baslangic = _merkez;
    setState(() {
      _rotaHedefi = hedef;
      _secilenAdres = null;
      if (tur != null) _ulasim = tur;
      _yol = null;
      _yolAraniyor = servis != null && baslangic != null;
    });
    if (servis == null || baslangic == null) return;
    final istenen = _ulasim;
    final yol = await servis.yolBul(baslangic, hedef.konum, istenen);
    if (!mounted || _rotaHedefi != hedef || _ulasim != istenen) return;
    setState(() {
      _yol = yol;
      _yolAraniyor = false;
    });
    if (yol != null) {
      _harita.fitCamera(
        CameraFit.coordinates(
          coordinates: yol.noktalar,
          padding: const EdgeInsets.fromLTRB(40, 260, 40, 200),
          maxZoom: 17,
        ),
      );
    }
  }

  void _rotayiKapat() => setState(() {
    _rotaHedefi = null;
    _yol = null;
    _yolAraniyor = false;
    _varisBekleyen = null;
    _rotaYuruyusu = null;
    _durak = 0;
  });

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
    FocusScope.of(context).unfocus();
    setState(() {
      _arama.clear();
      _adresler = const [];
    });
    _harita.move(m.konum, 17);
    setState(() => _yakinlik = 17);
    final metre = _merkez == null ? -1.0 : metreArasi(_merkez!, m.konum);
    await _pineDokunuldu(YakinMekan(m, metre));
  }

  void _adresSec(Adres a) {
    FocusScope.of(context).unfocus();
    setState(() {
      _secilenAdres = a;
      _adresler = const [];
      _arama.clear();
      _rotaHedefi = null;
      _yol = null;
    });
    _harita.move(a.konum, 16);
  }

  @override
  void dispose() {
    _adresZamanlayici?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    widget.listelerim.removeListener(_listelerDegisti);
    widget.mola.removeListener(_listelerDegisti);
    widget.mola.removeListener(_molaDegisti);
    _puanlar.removeListener(_listelerDegisti);
    if (widget.puanlar == null) _puanlar.dispose();
    if (widget.testNotlari == null) _testNotlari.dispose();
    _dakika?.cancel();
    _akis?.cancel();
    _arama.dispose();
    super.dispose();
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
              .where((m) => metreArasi(rotaBaslangici, m.konum) > varisMesafesi)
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
                      // Rotam'ın sonraki durakları soluk kesik çizgiyle.
                      if (kalanDuraklar.length > 1)
                        Polyline(
                          points: [for (final m in kalanDuraklar) m.konum],
                          color: MolaRenk.altin.withValues(alpha: 0.45),
                          strokeWidth: 3,
                          pattern: StrokePattern.dashed(segments: const [6, 8]),
                        ),
                      if (_yol != null)
                        Polyline(
                          points: rotaCizgisi,
                          color: MolaRenk.altin,
                          strokeWidth: 5,
                          borderColor: MolaRenk.zemin,
                          borderStrokeWidth: 2,
                        )
                      else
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
                        child: Semantics(
                          button: true,
                          label: pinEtiketi(
                            k.bas,
                            digerSayisi: k.uyeler.length - 1,
                            ugrandi: widget.listelerim.ugradiMi(k.bas.mekan.id),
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
                          label: 'Bulunduğun yer',
                          child: NabizNokta(canli: widget.canli),
                        ),
                      ),
                    if (_secilenAdres != null)
                      Marker(
                        point: _secilenAdres!.konum,
                        width: 44,
                        height: 44,
                        alignment: Alignment.topCenter,
                        child: const Icon(
                          Icons.place,
                          semanticLabel: 'Aradığın adres',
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
                        child: const Icon(
                          Icons.push_pin,
                          semanticLabel: 'Seçtiğin nokta',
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
                  puan: _puanlar.toplam,
                  puanlarAc: _puanlariGoster,
                  mola: widget.mola,
                  gizliSayisi: widget.listelerim.istenmeyenler.length,
                  molaAc: _molaModunuAc,
                  gizlenenler: _gizlenenleriGoster,
                  menuAc: _menuyuAc,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Flexible(
                      child: _BolgeDugmesi(
                        bolge: _uzaktan ? _bolge : null,
                        elleMi: !_uzaktan && _elleNokta != null,
                        onTap: _bolgeleriGoster,
                      ),
                    ),
                    if (widget.listelerim.rotam.isNotEmpty) ...[
                      const SizedBox(width: 8),
                      _RotamDugmesi(
                        durakSayisi: widget.listelerim.rotam.length,
                        onTap: _rotamiGoster,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                CamKutu(
                  dolgu: const EdgeInsets.symmetric(horizontal: 6),
                  child: TextField(
                    key: const ValueKey('arama'),
                    controller: _arama,
                    onChanged: _aramaDegisti,
                    style: const TextStyle(color: MolaRenk.metin),
                    decoration: InputDecoration(
                      hintText: widget.yolServisi == null
                          ? 'Bir yer ara'
                          : 'Bir yer ya da adres ara',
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
                              onPressed: () {
                                _arama.clear();
                                _aramaDegisti('');
                              },
                            )
                          : null,
                    ),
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
                                      ? 'MOLA yeri'
                                      : 'MOLA yeri · '
                                            '${mesafeYazisi(metreArasi(_merkez!, m.konum))}',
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
            bottom: rota == null && _secilenAdres == null ? 28 : 150,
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
                kusUcusu: metreArasi(rotaBaslangici, rota.konum),
                yol: _yol,
                araniyor: _yolAraniyor,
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
                    : 'Rotam · durak ${_durak + 1}/${_rotaYuruyusu!.length}',
                sonrakiDurak: kalanDuraklar.length > 1 ? _sonrakiDurak : null,
                kapat: _rotayiKapat,
              ),
            )
          else if (_secilenAdres != null)
            Positioned(
              left: 12,
              right: 12,
              bottom: 20,
              child: _AdresKarti(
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
            ),
        ],
      ),
    );
  }
}

class _UstSerit extends StatelessWidget {
  const _UstSerit({
    required this.puan,
    required this.puanlarAc,
    required this.mola,
    required this.gizliSayisi,
    required this.molaAc,
    required this.gizlenenler,
    required this.menuAc,
  });

  final VoidCallback menuAc;

  final int puan;
  final VoidCallback puanlarAc;
  final MolaKontrol mola;
  final int gizliSayisi;
  final VoidCallback molaAc;
  final VoidCallback gizlenenler;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CamKutu(
          dolgu: EdgeInsets.zero,
          child: Tooltip(
            message: 'Menü',
            child: InkWell(
              key: const ValueKey('menu'),
              onTap: menuAc,
              borderRadius: BorderRadius.circular(24),
              child: const Padding(
                padding: EdgeInsets.fromLTRB(14, 6, 8, 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    MolaAmblemi(boyut: 24),
                    SizedBox(width: 2),
                    Icon(
                      Icons.expand_more,
                      size: 18,
                      color: MolaRenk.metinIkincil,
                    ),
                  ],
                ),
              ),
            ),
          ),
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
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: CamKutu(
            dolgu: EdgeInsets.zero,
            child: TextButton.icon(
              key: const ValueKey('puanlarim'),
              onPressed: puanlarAc,
              style: TextButton.styleFrom(
                foregroundColor: MolaRenk.altin,
                padding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              icon: const Icon(Icons.stars_rounded),
              label: Text(
                '$puan',
                semanticsLabel: 'Puanlarım: $puan puan',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontFeatures: [FontFeature.tabularFigures()],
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
  });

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
      bilgi =
          '${mesafeYazisi(y.metre)} · yaklaşık ${y.dakika} dk '
          '${ulasim.kisa}';
    } else if (araniyor) {
      bilgi = 'Yol aranıyor…';
    } else {
      bilgi =
          'Kuş uçuşu ${mesafeYazisi(kusUcusu)} · yaklaşık '
          '${yuruyusDakikasi(kusUcusu)} dk yürüme';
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
              Icon(ulasimIkonu(ulasim), color: MolaRenk.altin, size: 30),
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
                      'Rota: ${hedef.ad}',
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
                tooltip: 'Rotayı kapat',
                icon: const Icon(Icons.close),
                onPressed: kapat,
              ),
            ],
          ),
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
                    selected: ulasim == t,
                    onSelected: (_) => ulasimSec!(t),
                  ),
              ],
            ),
          ],
          if (yolUstu.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              yolUstu.length == 1
                  ? 'Yol üstünde bir MOLA yeri var:'
                  : 'Yol üstünde ${yolUstu.length} MOLA yeri var:',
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
          if (disHaritaya != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Text(
                  'Uzun yol için:',
                  style: TextStyle(color: MolaRenk.metinIkincil),
                ),
                const SizedBox(width: 8),
                for (final t in DisUlasim.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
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
                label: const Text('Bu durağı atla'),
              ),
            ),
          if (varisBekleniyor) ...[
            const SizedBox(height: 6),
            const Text(
              'Varınca MOLA sana haber verecek.',
              key: ValueKey('varis-bekleniyor'),
              style: TextStyle(color: MolaRenk.metinIkincil),
            ),
          ],
        ],
      ),
    );
  }
}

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
                    if (m != null) 'kuş uçuşu ${mesafeYazisi(m)}',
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
            label: const Text('Yol tarifi'),
          ),
          IconButton(
            tooltip: 'Adresi kapat',
            icon: const Icon(Icons.close),
            onPressed: kapat,
          ),
        ],
      ),
    );
  }
}

/// Rotam'da durak varken görünen, dokununca Rotam'ı açan düğme.
class _RotamDugmesi extends StatelessWidget {
  const _RotamDugmesi({required this.durakSayisi, required this.onTap});
  final int durakSayisi;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        key: const ValueKey('rotam'),
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: CamKutu(
          dolgu: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.route, size: 18, color: MolaRenk.altin),
              const SizedBox(width: 6),
              Text(
                'Rotam · $durakSayisi',
                style: const TextStyle(
                  color: MolaRenk.metin,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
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

/// Ekran okuyucunun bir pin için söylediği cümle.
String pinEtiketi(YakinMekan y, {int digerSayisi = 0, bool ugrandi = false}) {
  final m = y.mekan;
  final parca = <String>[m.ad, m.tur.etiket];
  if (y.metre >= 0) parca.add('${mesafeYazisi(y.metre)} uzakta');
  if (m.kapali) parca.add('şu an kapalı');
  if (ugrandi) parca.add('uğradın');
  if (digerSayisi > 0) parca.add('yanında $digerSayisi yer daha');
  return parca.join(', ');
}
