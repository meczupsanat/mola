import 'durum/yer_duzeltmeleri.dart';
import 'durum/sevenler.dart';
import 'durum/okuma_hizi.dart';

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart'
    show MapboxMapsOptions, MapboxOptions;
import 'package:material_ui/material_ui.dart';

import 'durum/listelerim.dart';
import 'durum/puan_esitleyici.dart';
import 'durum/puanlar.dart';
import 'durum/mola_hissi.dart';
import 'durum/seri.dart';
import 'durum/susma.dart';
import 'durum/test_notlari.dart';
import 'ekran/harita_ekrani.dart';
import 'ekran/sehrin_nabzi_kuresi.dart';
import 'ekran/tanitim.dart';
import 'ekran/test_ekranlari.dart';
import 'ekran/kasif_adi.dart';
import 'servis/bildirim.dart';
import 'servis/harita_devri.dart';
import 'servis/harita_kaynagi.dart';
import 'harita/cevrimdisi_harita.dart';
import 'servis/kesif_izi.dart';
import 'servis/seslendirici.dart';
import 'servis/hava.dart';
import 'servis/karsilama.dart';
import 'servis/konum_kaynagi.dart';
import 'servis/liste_deposu.dart';
import 'servis/arka_muzik.dart';
import 'servis/ors_yol.dart';
import 'servis/hata_kaydi.dart';
import 'servis/sunucu.dart';
import 'servis/yuruyus_hatirlatici.dart';
import 'durum/degerlendirmeler.dart';
import 'durum/ziyaret_sayaci.dart';
import 'durum/geri_bildirim_gonderici.dart';
import 'servis/yol_servisi.dart';
import 'tema.dart';
import 'model/mekan.dart';
import 'veri/uzak_guncellemeler.dart';
import 'veri/pilot_mekanlar.dart';
import 'dil.dart';
import 'veri/muzekart.dart';
import 'harita/harita_gorunumu.dart';
import 'durum/gorunum.dart';
import 'servis/saat.dart';
import 'servis/hareket_algilayici.dart';
import 'servis/arka_plan_ses.dart';
import 'servis/yokus.dart';

/// Haritadaki yerler: APK'daki liste ve depodaki düzeltmeler.
List<Mekan> uygulamaMekanlari = pilotMekanlar;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dilAyari.yukle();
  await muzekartAyari.yukle();
  await haritaGorunumuAyari.yukle();
  await kureAyari.yukle();
  await gorunumAyari.yukle();
  paletiGuncelle(DateTime.now());
  await muzikAyari.yukle();
  await okumaHiziAyari.yukle();
  // Depodaki yer düzeltmeleri (bir önceki açılışta indirilen); yenisi arka
  // planda iner, bir sonraki açılışta uygulanır.
  uygulamaMekanlari = await yerGuncellemeleriniUygula(
    await kayitliNoktalariUygula(pilotMekanlar),
  );
  // Katılınan yürüyüşlerden 1 saat önce hatırlatma.
  if (!kIsWeb) uygulamaHatirlaticisi = YuruyusHatirlatici();
  // Hikâye ekran kapalıyken de dinlensin: bildirim ve kilit ekranı.
  unawaited(arkaPlanSesiKur());
  // Telefondaki 3B harita anahtarı buradan alır.
  if (!kIsWeb && HaritaKaynagi.anahtar.isNotEmpty) {
    MapboxOptions.setAccessToken(HaritaKaynagi.anahtar);
    // Şehir ve ülke adları uygulamanın dilinde yazılsın ("Kıbrıs").
    void haritaDili() => MapboxMapsOptions.setLanguage(dilAyari.value.name);
    haritaDili();
    dilAyari.addListener(haritaDili);
  }
  final sunucu = SunucuAyari.derleme.acik
      ? Sunucu(ayar: SunucuAyari.derleme, depo: CihazOturumDeposu())
      : null;
  // Hata olursa ekip haber alsın; kişisel bilgi gitmez (servis/hata_kaydi).
  if (!kIsWeb && kReleaseMode && sunucu != null) {
    final h = uygulamaHataKaydi = HataKaydi(gonder: sunucu.hataYaz)
      ..kancalariTak();
    unawaited(h.baslat());
  }
  runApp(
    MolaUygulamasi(
      konumKaynagi: CihazKonumKaynagi(),
      listeDeposu: CihazListeDeposu(),
      bildirimci: CihazBildirimci(),
      haritaDevri: CihazHaritaDevri(),
      seslendirici: CihazSeslendirici(),
      kesifIzi: KesifIzi(depo: CihazKesifDeposu()),
      cevrimdisi: !kIsWeb && HaritaKaynagi.anahtar.isNotEmpty
          ? MapboxCevrimdisiHarita()
          : null,
      haberGunlugu: CihazHaberGunlugu(),
      puanDeposu: CihazPuanDeposu(),
      sunucu: sunucu,
      esitlemeDeposu: CihazEsitlemeDeposu(),
      seriDeposu: CihazSeriDeposu(),
      molaHissiDeposu: CihazMolaHissiDeposu(),
      testDeposu: CihazTestNotlariDeposu(),
      tanitimDeposu: CihazTanitimDeposu(),
      paylas: cihazdaPaylas,
      karsilamaDeposu: CihazKarsilamaDeposu(),
      hareketAlgilayici: CihazHareketAlgilayici(),
      susmaDeposu: CihazSusmaDeposu(),
    ),
  );
}

class MolaUygulamasi extends StatefulWidget {
  const MolaUygulamasi({
    super.key,
    required this.konumKaynagi,
    this.listeDeposu,
    this.bildirimci,
    this.haberGunlugu,
    this.karoGoster = true,
    this.saat,
    this.yolServisi,
    this.havaServisi,
    this.haritaDevri,
    this.seslendirici,
    this.kesifIzi,
    this.cevrimdisi,
    this.puanDeposu,
    this.sunucu,
    this.esitlemeDeposu,
    this.seriDeposu,
    this.molaHissiDeposu,
    this.testDeposu,
    this.tanitimDeposu,
    this.paylas,
    this.karsilamaDeposu,
    this.hareketAlgilayici,
    this.susmaDeposu,
  });

  /// Radar karşılaması ve müdavim hatırlatıcısının kaydı.
  final KarsilamaDeposu? karsilamaDeposu;

  /// Geri bildirim ve masa kalkış ölçümünün kaydı.
  final TestNotlariDeposu? testDeposu;

  /// İlk açılış tanıtımı; boşsa (testlerde) tanıtım gösterilmez.
  final TanitimDeposu? tanitimDeposu;

  /// Test notlarını göndermek için; boşsa Gönder bir şey yapmaz.
  final Paylasici? paylas;

  /// Puanların kaydı; boşsa puanlar yalnız bellekte durur.
  final PuanDeposu? puanDeposu;

  /// MOLA sunucusu; derlemede adresi verilmediyse null ve puanlar yalnız
  /// telefonda kalır.
  final Sunucu? sunucu;
  final EsitlemeDeposu? esitlemeDeposu;

  /// Haftalık seri ve gün sonu özeti kaydı; boşsa yalnız bellekte durur.
  final SeriDeposu? seriDeposu;

  /// "Bu mola nasıl geldi?" cevaplarının kaydı; yalnız telefonda durur.
  final MolaHissiDeposu? molaHissiDeposu;

  /// Adres arama ve yol tarifi; testlerde sahtesi verilir.
  final YolServisi? yolServisi;
  final HavaServisi? havaServisi;

  /// Araba ve toplu taşıma için telefonun harita uygulaması; testlerde boş.
  final HaritaDevri? haritaDevri;

  /// Yol tarifini sesli söyler; testlerde boştur.
  final Seslendirici? seslendirici;
  final KesifIzi? kesifIzi;
  final CevrimdisiHarita? cevrimdisi;

  final KonumKaynagi konumKaynagi;

  /// Kişisel listelerin kaydı; boşsa listeler yalnız bellekte durur.
  final ListeDeposu? listeDeposu;

  /// Arka plan bildirimi ve günde bir kez kuralı; testlerde boş bırakılır.
  final Bildirimci? bildirimci;

  /// Bekleme modunda yürümeyi anlayan hareket sensörü.
  final HareketAlgilayici? hareketAlgilayici;
  final SusmaDeposu? susmaDeposu;
  final HaberGunlugu? haberGunlugu;
  final bool karoGoster;

  /// Testte zamanı elle ilerletmek için.
  final DateTime Function()? saat;

  @override
  State<MolaUygulamasi> createState() => _MolaUygulamasiState();
}

class _MolaUygulamasiState extends State<MolaUygulamasi> {
  late final _listelerim = Listelerim(depo: widget.listeDeposu);
  late final _puanlar = Puanlar(depo: widget.puanDeposu, saat: widget.saat);
  PuanEsitleyici? _esitleyici;
  late final _seri = Seri(depo: widget.seriDeposu);
  late final _hisler = MolaHisleri(depo: widget.molaHissiDeposu);
  late final _testNotlari = TestNotlari(
    depo: widget.testDeposu,
    saat: widget.saat,
  );
  bool? _tanitimGoruldu;
  late final _karsilama = Karsilama(depo: widget.karsilamaDeposu);
  late final YolServisi? _yolServisi = () {
    if (widget.yolServisi != null) return widget.yolServisi;
    final mapbox = MapboxYolServisi.varsa();
    // Sunucu varsa yürüyüş yolları OpenRouteService'ten, sunucunun
    // geçidinden gelir: basamak ve zemin bilgisi, basamaksız yol seçeneği.
    final s = widget.sunucu;
    if (mapbox == null || s == null) return mapbox;
    return OrsYolServisi(
      YolGecidi(adres: s.yolGecidi, basliklar: s.gecitBasliklari),
      ic: mapbox,
      basamaksiz: () => _listelerim.basamaksiz,
    );
  }();
  late final _yukseklik = OpenMeteoYukseklik();
  GeriBildirimGonderici? _gonderici;
  late final HavaServisi _havaServisi =
      widget.havaServisi ?? OpenMeteoHavaServisi();

  Timer? _gorunumZamanlayici;

  void _gorunumDegisti() => paletiGuncelle(uygulamaSaati());

  /// Gündüz ve gece arasında geçilince bütün ekran yeni renklerle çizilir.
  void _paletDegisti() {
    if (!mounted) return;
    setState(() {});
    hepsiniYenidenCiz(context);
  }

  @override
  void initState() {
    super.initState();
    gorunumAyari.addListener(_gorunumDegisti);
    ekranGunduz.addListener(_paletDegisti);
    // "Güneşe göre" seçiliyken güneşin doğuşu ve batışı dakikasında yakalanır.
    _gorunumZamanlayici = Timer.periodic(
      const Duration(minutes: 1),
      (_) => paletiGuncelle(uygulamaSaati()),
    );
    _listelerim.yukle();
    basamaksizVar = _yolServisi is OrsYolServisi;
    if (widget.sunucu case final s?) {
      uygulamaSunucusu = s;
      ziyaretSayaci = ZiyaretSayaci(s)..yukle();
      degerlendirmeDeposu = DegerlendirmeDeposu(s);
      sevgiDeposu = SevgiDeposu(s)..yukle();
      unawaited(onayliNoktalariIndir(s));
    }
    _puanlar.yukle().then((_) {
      final s = widget.sunucu;
      if (!mounted || s == null) return;
      setState(() {
        _esitleyici = PuanEsitleyici(
          sunucu: s,
          puanlar: _puanlar,
          depo: widget.esitlemeDeposu,
        )..baslat();
      });
    });
    _seri.yukle();
    _hisler.yukle();
    _testNotlari.yukle().then((_) {
      if (widget.sunucu case final s?) {
        _gonderici = GeriBildirimGonderici(sunucu: s, notlar: _testNotlari)
          ..baslat();
      }
    });
    telefondakiKaydiSifirla = () async {
      _puanlar.sifirla();
      _hisler.sifirla();
      ziyaretSayaci?.temizle();
      degerlendirmeDeposu?.temizle();
      await sevgiDeposu?.temizle();
      await kasifAdiSakla('');
      await _esitleyici?.sifirla();
      await _gonderici?.temizle();
      await uygulamaHataKaydi?.temizle();
    };
    _karsilama.yukle();
    final t = widget.tanitimDeposu;
    if (t == null) {
      _tanitimGoruldu = true;
    } else {
      // Okunamazsa tanıtım gösterilir; boş ekranda kalınmaz.
      t.goruldu().catchError((Object _) => false).then((g) {
        if (mounted) setState(() => _tanitimGoruldu = g);
      });
    }
  }

  void _tanitimBitti() {
    widget.tanitimDeposu?.isaretle();
    setState(() => _tanitimGoruldu = true);
  }

  @override
  void dispose() {
    gorunumAyari.removeListener(_gorunumDegisti);
    ekranGunduz.removeListener(_paletDegisti);
    _gorunumZamanlayici?.cancel();
    _listelerim.dispose();
    _esitleyici?.dispose();
    _puanlar.dispose();
    _seri.dispose();
    _hisler.dispose();
    _testNotlari.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Dil değişince bütün ekranlar yeni dille yeniden çizilir.
    return ValueListenableBuilder<Dil>(
      valueListenable: dilAyari,
      builder: (context, _, _) => _uygulama(),
    );
  }

  Widget _uygulama() {
    return MaterialApp(
      title: 'MOLA',
      debugShowCheckedModeBanner: false,
      theme: molaTemasi(),
      themeAnimationDuration: Duration.zero,
      // Flutter'ın kendi yazıları (geri, kopyala, takvim, sürgü) da
      // seçilen dilde; Arapçada ekran sağdan sola akar.
      locale: Locale(dilAyari.value.name),
      supportedLocales: const [Locale('tr'), Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      // Arapçada ekran sağdan sola akar.
      builder: (context, child) => Directionality(
        textDirection: arapcaMi ? TextDirection.rtl : TextDirection.ltr,
        child: child ?? const SizedBox.shrink(),
      ),
      // Tanıtım, haritanın konum ve bildirim izni istemesinden önce gelir.
      home: switch (_tanitimGoruldu) {
        null => const Scaffold(),
        false => TanitimEkrani(bitti: _tanitimBitti),
        true => HaritaEkrani(
          mekanlar: uygulamaMekanlari,
          konumKaynagi: widget.konumKaynagi,
          listelerim: _listelerim,
          puanlar: _puanlar,
          esitleyici: _esitleyici,
          seri: _seri,
          molaHisleri: _hisler,
          bildirimci: widget.bildirimci,
          haberGunlugu: widget.haberGunlugu,
          saat: widget.saat,
          karoGoster: widget.karoGoster,
          canli: widget.karoGoster,
          yolServisi: _yolServisi,
          yukseklikServisi: widget.karoGoster ? _yukseklik : null,
          havaServisi: _havaServisi,
          haritaDevri: widget.haritaDevri,
          seslendirici: widget.seslendirici,
          kesifIzi: widget.kesifIzi,
          cevrimdisi: widget.cevrimdisi,
          testNotlari: _testNotlari,
          karsilama: _karsilama,
          paylas: widget.paylas,
          tanitimVar: widget.tanitimDeposu != null,
          hareketAlgilayici: widget.hareketAlgilayici,
          susmaDeposu: widget.susmaDeposu,
        ),
      },
    );
  }
}
