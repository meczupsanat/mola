part of 'harita_ekrani.dart';

/// Harita ekranının pine dokunma, rota, tarif ve arama (harita_ekrani.dart'tan ayrıldı, 29 Aralık
/// 2026).
extension _HaritaRotasi on _HaritaEkraniState {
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
                  trailing: y.mekan.kapali
                      ? KapaliEtiketi(tehlikeli: y.mekan.tehlikeli)
                      : null,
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
    // Menüden kalmış bir dönüş işareti yer penceresine geçmesin: haritadan
    // açılan pencere geri tuşuyla menüyü açmaz.
    MenuDonusu.al();
    _yenile(() => _seciliId = y.mekan.id);
    final metre = _merkez == null ? null : metreArasi(_merkez!, y.mekan.konum);
    await mekanPaneliAc(
      context,
      mekan: y.mekan,
      metre: metre,
      // Elle seçilen nokta değil, gerçek konum.
      orada:
          _konum != null &&
          metreArasi(_konum!, y.mekan.konum) <= yerNotuMetresi,
      listelerim: widget.listelerim,
      testNotlari: _testNotlari,
      hikayeBitti: _hikayeBitti,
      durak: _durakSecenegi(y.mekan),
      kesfet: () => _rotayaBasla(
        RotaHedefi(ad: y.mekan.ad, konum: y.mekan.konum, mekanId: y.mekan.id),
      ),
    );
    if (mounted) _yenile(() => _seciliId = null);
  }

  /// Rota açıkken yer penceresindeki "Rotaya ekle"; hedefin kendisinde ve
  /// yol başka uygulamada açılacak kadar uzunken yok.
  ({bool ekli, VoidCallback degistir})? _durakSecenegi(Mekan m) {
    final h = _rota.hedef;
    if (h == null ||
        h.mekanId == m.id ||
        _rota.uzunOneri ||
        widget.yolServisi == null ||
        _merkez == null ||
        m.tehlikeli) {
      return null;
    }
    return (
      ekli: _rota.duraktaMi(m.id),
      degistir: () => unawaited(_durakDegistir(m)),
    );
  }

  Future<void> _durakDegistir(Mekan m) async {
    _uyan();
    _onizlemeElle = false;
    final oldu = await _rota.durakDegistir(_hedefi(m), baslangic: _merkez);
    if (oldu || !mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(ceviri.duragaUgrayanYolYok)));
  }

  /// Üstteki kutuda "Durak: Haramidere Köprüsü"; durak yoksa boş.
  String? _araDurakYazisi() => switch (_rota.araDuraklar) {
    [] => null,
    [final d] => ceviri.durak0(d.ad),
    final l => ceviri.m0DuragaUgrayarak(l.length),
  };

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
        metreArasi(baslangic, hedef.konum) > enUzakRotaMetresi;
    _aramaKontrol.secimiBirak();
    // Rota haritaya yol gelir gelmez sığdırılır ([_kontrolDegisti]); yokuş
    // ölçümü beklenmez.
    await _rota.basla(hedef, baslangic: baslangic, tur: tur, uzun: uzun);
  }

  /// Üstteki kutu ya da alttaki pencere yerleşti: harita onların arasında
  /// kalan alana göre yeniden ayarlanır.
  void _boyDegisti({double? ustKenar, double? altBoy}) {
    if (!mounted) return;
    final ayni =
        (ustKenar == null || ustKenar == _ustKenar) &&
        (altBoy == null || altBoy == _altBoy);
    _ustKenar = ustKenar ?? _ustKenar;
    _altBoy = altBoy ?? _altBoy;
    if (ayni || _rota.hedef == null) return;
    // Mapbox logosu ve pusula da yeni yerine geçer.
    _yenile(() {});
    if (_rota.tarif == null) {
      _rotayiSigdirSonra();
    } else if (!_rota.tarifSerbest) {
      final k = _rota.tarifSonKonum ?? _konum;
      if (k != null) _tarifKamerasi(k);
    }
  }

  /// Ekran alçak ve geniş mi (yatay telefon): pencere altta haritaya yer
  /// bırakmaz, sola alınır.
  bool get _yandaMi {
    final b = MediaQuery.sizeOf(context);
    return b.width > b.height && b.height < 500;
  }

  /// Rota ekranında kutuların haritadan kapladığı yer.
  ({double ust, double alt, double sol}) get _rotaAlani {
    if (!_yandaMi) return (ust: _ustKenar, alt: _altBoy, sol: 0);
    final pay = MediaQuery.viewPaddingOf(context);
    return (
      ust: pay.top,
      alt: pay.bottom,
      sol: MediaQuery.sizeOf(context).width / 2,
    );
  }

  /// Rota açıkken bildirimler (ör. "Hikâyesini dinlemek ister misin?")
  /// pencerenin ve süre şeridinin üstünde açılır; sağdaki düğmeleri örtmez.
  EdgeInsets _rotaBildirimYeri(BuildContext context) {
    final ekran = MediaQuery.sizeOf(context);
    final cihaz = MediaQuery.viewPaddingOf(context).bottom;
    // Büyük yazıda bildirim uzar: dar kalmasın ve ekrandan taşmasın.
    final genis = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final bas = _yandaMi ? ekran.width / 2 + 12 : 12.0;
    final son = genis || _yandaMi ? 12.0 : 84.0;
    final sagdanMi = Directionality.of(context) == TextDirection.rtl;
    return EdgeInsets.fromLTRB(
      sagdanMi && !_yandaMi ? son : bas,
      0,
      sagdanMi && !_yandaMi ? bas : son,
      math.max(8, math.min(_rotaAlani.alt, ekran.height - 280) - cihaz + 8),
    );
  }

  /// Aynı karede gelen istekler birleşir; kutular ölçüldükten sonra bir kez
  /// sığdırılır.
  void _rotayiSigdirSonra() {
    if (_sigdirBekliyor) return;
    _sigdirBekliyor = true;
    WidgetsBinding.instance
      ..addPostFrameCallback((_) {
        scheduleMicrotask(() {
          _sigdirBekliyor = false;
          _rotayiSigdir();
        });
      })
      ..ensureVisualUpdate();
  }

  /// Haritadaki bütün yolları, iki kutunun arasında görünen alana sığdırır.
  void _rotayiSigdir() {
    if (!mounted || _onizlemeElle) return;
    final hedef = _rota.hedef, merkez = _merkez;
    if (hedef == null || _rota.tarif != null) return;
    // Yol yoksa kuş uçuşu çizginin iki ucu görünür.
    if (_rota.yol == null && (_rota.araniyor || merkez == null)) return;
    final noktalar = _rota.yol == null
        ? [merkez!, hedef.konum]
        : kutuKoseleri([for (final y in _rota.secenekler) ...y.noktalar]);
    final alan = _rotaAlani;
    final ekran = MediaQuery.sizeOf(context);
    final bosluk = rotaBoslugu(
      ekran,
      ust: alan.ust,
      alt: alan.alt,
      sol: alan.sol,
    );
    if (_ucBoyutlu) {
      unawaited(_kamera3b.sigdir(noktalar, ekran, bosluk));
      return;
    }
    try {
      _harita
        ..rotate(0)
        ..fitCamera(
          CameraFit.coordinates(
            coordinates: noktalar,
            padding: bosluk,
            maxZoom: 17,
          ),
        );
    } catch (_) {
      // Harita henüz çizilmediyse kutular ölçülünce yeniden denenir.
    }
  }

  /// Haritada çizgiye dokunulunca o yol seçilir; süre balonu gibi (Müslüm,
  /// 1 Ocak 2027: "Alternatif yola tıklıyorum ama hiç bir şey olmuyor").
  void _yolaDokunuldu(LatLng k) {
    final yol = _rota.yol;
    if (yol == null || _rota.tarif != null) return;
    final yakinlik = _ucBoyutlu
        ? (_kamera3b.yakinlik ?? _yakinlik)
        : _harita.camera.zoom;
    final i = dokunulanYol(
      _rota.secenekler,
      k,
      secili: _rota.secenekler.indexWhere((y) => identical(y, yol)),
      // Parmağın 24 piksel yakını.
      esik: 24 * metrePiksel(k.latitude, yakinlik),
    );
    if (i != null) _rota.yolSec(i);
  }

  /// Hedef bir MOLA yeriyse o yer.
  Mekan? _hedefYeri(RotaHedefi h) {
    if (h.mekanId == null) return null;
    for (final m in widget.mekanlar) {
      if (m.id == h.mekanId) return m;
    }
    return null;
  }

  /// Akşam ve gece yolun aydınlatma özeti; gündüz ya da bilinmiyorsa boş.
  AydinlatmaOzeti? _aydinlatma(Yol y) {
    final k = y.noktalar.first;
    final isik = gunIsigi(uygulamaSaati(), k.latitude, k.longitude);
    if (isik != GunIsigi.aksam && isik != GunIsigi.gece) return null;
    final izgaralar = widget.aydinlatma.izgaralar;
    return (_aydinlatmaBellegi[y.noktalar] ??= Bellek()).al([
      izgaralar,
      izgaralar.length,
    ], () => aydinlatmaOlc(y.noktalar, izgaralar));
  }

  /// Yolların süre balonları; tek yol varken ve yoldayken çıkmaz.
  /// Son alan ekran okuyucunun söylediği: süre, mesafe ve yolun özelliği.
  List<(LatLng, PinGorunumu, String)> _sureBalonlari() {
    final yollar = _rota.secenekler;
    if (_rota.tarif != null || yollar.length < 2) return const [];
    final yerler = _balonYerleri.al([
      for (final y in yollar) y.noktalar,
    ], () => balonYerleri(yollar));
    final ozellikler = _yolOzellikleri(yollar);
    return [
      for (final (i, y) in yollar.indexed)
        (
          yerler[i],
          PinGorunumu.sure(
            balonBaslik: dakikaYazisi(y.dakika),
            balonMetin: identical(y, _rota.yol) ? mesafeYazisi(y.metre) : null,
            secili: identical(y, _rota.yol),
          ),
          '${dakikaYazisi(y.dakika)}, ${yolOzelligiYazisi(ozellikler[i], y)}',
        ),
    ];
  }

  List<YolOzelligi> _yolOzellikleri(List<Yol> yollar) => yolOzellikleri(
    yollar,
    [for (final y in yollar) _aydinlatma(y)?.aydinlik],
  );

  /// Seçili yolun ayırt edici yanı ("En kısa"); süre yazısının yanında
  /// pencerede durur. Tek yol varsa ya da özelliği yoksa boş.
  String? _seciliOzellik() {
    final yollar = _rota.secenekler;
    final i = yollar.indexWhere((y) => identical(y, _rota.yol));
    if (i < 0 || yollar.length < 2) return null;
    final o = _yolOzellikleri(yollar)[i];
    return o == YolOzelligi.yok ? null : yolOzelligiYazisi(o, yollar[i]);
  }

  /// Haritanın altında çıkan bildirimler: dinlenen hikâye, ekran okuyucu
  /// düğmesi ve açık not.
  List<Widget> _altBildirimler() => [
    // Sayfadan çıkınca da süren hikâye: duraklat, durdur.
    SizedBox(
      width: double.infinity,
      child: DinlenenCubugu(ac: _dinleneniAc),
    ),
    if (MediaQuery.accessibleNavigationOf(context))
      Padding(
        padding: const EdgeInsetsDirectional.only(end: 4, bottom: 8),
        child: FloatingActionButton.extended(
          key: const ValueKey('yakindaki-yerler'),
          heroTag: 'yakindaki',
          backgroundColor: MolaRenk.yuzey,
          foregroundColor: MolaRenk.altin,
          onPressed: _yakindakileriListele,
          icon: const Icon(Icons.list),
          label: Text(ceviri.yakindakiYerler),
        ),
      ),
    if (_balonGoster && _nabiz!.acik != null)
      AcikNotKarti(
        not: _nabiz!.acik!,
        tesekkur: () => unawaited(_notaTepki(_nabiz!.acik!, yanlis: false)),
        yanlis: () => unawaited(_notaTepki(_nabiz!.acik!, yanlis: true)),
        nabzaGit: () => _sehriGoster(_gecerliSehir, yalnizPaylasimlar: true),
        kapat: () => _nabiz!.kapat(),
      ),
  ];

  /// Nişangâh. Yoldayken kamerayı yeniden kullanıcının arkasına alır; rota
  /// seçerken rotanın tamamını gösterir.
  Widget _konumDugmesi() {
    final yolda = _rota.tarif != null;
    final secerken = !yolda && _rota.yol != null;
    return FloatingActionButton(
      heroTag: 'konumum',
      tooltip: yolda
          ? ceviri.beniIzle
          : secerken
          ? ceviri.rotaninTamaminiGoster
          : ceviri.konumumaDon,
      backgroundColor: _rota.tarifSerbest ? MolaRenk.zumrut : MolaRenk.yuzey,
      foregroundColor: _rota.tarifSerbest ? MolaRenk.yuzey : MolaRenk.zumrut,
      shape: CircleBorder(
        side: BorderSide(color: MolaRenk.altin.withValues(alpha: 0.5)),
      ),
      onPressed: _konumumaDon,
      child: Icon(yolda ? Icons.gps_fixed : Icons.my_location),
    );
  }

  void _tarifSesiniDegistir() {
    _yenile(() => _tarifSessiz = !_tarifSessiz);
    if (_tarifSessiz) unawaited(widget.seslendirici?.sus());
  }

  /// Rota ekranının altı: yüzen düğmeler ve onların altında pencere.
  Widget _rotaAlti(
    RotaHedefi rota,
    LatLng? baslangic,
    List<YoldakiYer> yolUstu,
    double altPay,
  ) {
    final tarif = _rota.tarif;
    final yol = _rota.yol;
    final konum = _konum;
    // Yürürken yanından geçilen en yakın yer ("Hemen yanında" satırı).
    final yaninda = tarif == null || konum == null
        ? null
        : yakindakiler(konum, [
            for (final m in _istenenler)
              if (m.id != rota.mekanId) m,
          ], yaricapMetre: yanindaMetresi).firstOrNull;
    // Pencere haritaya hep yer bırakır: büyük yazıda ve küçük ekranda üst
    // kısmı kendi içinde kayar.
    final ekran = MediaQuery.sizeOf(context).height;
    final enCok = math.max(
      _yandaMi ? 60.0 : 130.0,
      math.min(
        ekran * 0.45,
        ekran - _ustKenar - altPay - 96 - (_yandaMi ? 0 : 175),
      ),
    );
    // Yoldayken üç düğme iki şeridin arasına sığmıyorsa (küçük telefon,
    // büyük yazı) menü gizlenir; tarif bitince geri gelir.
    final menuSigar =
        _yandaMi || tarif == null || ekran - _ustKenar - _altBoy >= 220;
    final yuzenler = Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          ..._altBildirimler(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 10,
                children: [
                  // Rota açıkken arama çubuğu yok; menü buradan açılır.
                  if (menuSigar)
                    FloatingActionButton(
                      key: const ValueKey('menu'),
                      heroTag: 'rota-menu',
                      tooltip: ceviri.menu,
                      backgroundColor: MolaRenk.yuzey,
                      foregroundColor: MolaRenk.metin,
                      shape: CircleBorder(
                        side: BorderSide(
                          color: MolaRenk.altin.withValues(alpha: 0.5),
                        ),
                      ),
                      onPressed: _menuyuAc,
                      child: const Icon(Icons.menu),
                    ),
                  if (tarif != null && widget.seslendirici != null)
                    FloatingActionButton(
                      key: const ValueKey('tarif-ses'),
                      heroTag: 'tarif-ses',
                      tooltip: _tarifSessiz
                          ? ceviri.tarifSesiniAc
                          : ceviri.tarifSesiniKapat,
                      backgroundColor: MolaRenk.yuzey,
                      foregroundColor: _tarifSessiz
                          ? MolaRenk.metinIkincil
                          : MolaRenk.zumrut,
                      shape: CircleBorder(
                        side: BorderSide(
                          color: MolaRenk.altin.withValues(alpha: 0.5),
                        ),
                      ),
                      onPressed: _tarifSesiniDegistir,
                      child: Icon(
                        _tarifSessiz
                            ? Icons.volume_off_outlined
                            : Icons.volume_up_outlined,
                      ),
                    ),
                  _konumDugmesi(),
                ],
              ),
            ],
          ),
        ],
      ),
    );
    final pencere = _BoyutBildiren(
      degisti: (b) => _boyDegisti(altBoy: b.height),
      child: tarif != null
          ? _SureSeridi(
              altPay: altPay,
              ulasim: _rota.ulasim,
              kalan: _rota.kalan,
              hedef: rota.ad,
              yaninda: yaninda,
              yanindakiniAc: _pineDokunuldu,
              dinle: _dinle,
              simdi: uygulamaSaati(),
              bitir: _tarifiBitir,
            )
          : _RotaKarti(
              altPay: altPay,
              enCok: enCok,
              kusUcusu: baslangic == null
                  ? null
                  : metreArasi(baslangic, rota.konum),
              yol: yol,
              ozellik: _seciliOzellik(),
              araniyor: _rota.araniyor,
              uzunOneri: _rota.uzunOneri,
              ulasim: _rota.ulasim,
              ulasimSec: widget.yolServisi == null
                  ? null
                  : (t) => _rotayaBasla(rota, tur: t),
              dakika: _rota.dakika,
              simdi: uygulamaSaati(),
              yolUstu: yolUstu,
              durakMi: _rota.duraktaMi,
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
              sonrakiDurak: _kalanDuraklar.length > 1 ? _sonrakiDurak : null,
              aydinlatma: yol == null ? null : _aydinlatma(yol),
              rotamiGonder: () => _rotamiGonder(rota),
              kapaliUyari: _kapaliUyarisi(rota),
              sayilar: yol == null
                  ? (oturma: 0, tuvalet: 0)
                  : _sayiBellegi.al(
                      [yol.noktalar, widget.hizmetler],
                      () => yolSayilari(
                        yol.noktalar,
                        oturmaYerleri: oturmaYerleri,
                        hizmetler: widget.hizmetler,
                      ),
                    ),
              yolaCik: yol == null ? null : _tarifeBasla,
            ),
    );
    if (_yandaMi) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(child: pencere),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: altPay),
              child: yuzenler,
            ),
          ),
        ],
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [yuzenler, pencere],
    );
  }

  void _rotayiKapat() {
    _tarifiBitir();
    _rota.kapat();
    _rotam.bitir();
  }

  /// Tarifte harita elle kaydırıldı: kamera kullanıcıyı izlemeyi bırakır.
  void _tarifteKaydirildi() {
    if (_rota.tarif == null) {
      _onizlemeElle = _rota.hedef != null;
    } else {
      _rota.kaydirildi();
    }
  }

  /// Nişangâh: tarifte kamerayı yeniden kullanıcının arkasına alır.
  void _tarifeOrtala() {
    _rota.ortala();
    final k = _konum ?? _rota.tarifSonKonum;
    if (k != null) _tarifKamerasi(k);
  }

  void _tarifKamerasi(LatLng k) {
    final alan = _rotaAlani;
    if (_ucBoyutlu) {
      unawaited(
        _kamera3b.takipEt(
          k,
          _rota.tarifYonu,
          ust: alan.ust,
          alt: alan.alt,
          sol: alan.sol,
        ),
      );
    } else {
      try {
        final boy = MediaQuery.sizeOf(context).height;
        final y = takipNoktasi(boy, ust: alan.ust, alt: alan.alt);
        _harita
          ..rotate(-_rota.tarifYonu)
          ..move(k, 17.5, offset: Offset(alan.sol / 2, y - boy / 2));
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
    _onizlemeElle = false;
    _rotayiSigdirSonra();
    final ses = widget.seslendirici;
    if (sonSoz != null) {
      if (!_tarifSessiz) unawaited(ses?.soyle(sonSoz));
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
      if (!_tarifSessiz) {
        unawaited(widget.seslendirici?.soyle(adim.soz!));
      }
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
    // Başka şehirdeki bir yer seçildiyse o şehre geçilir; pinler ve şehir
    // hapı onu gösterir, panel kapanınca boş harita kalmaz.
    final sehir = bolgeBul(_bolgeler, m.konum);
    _tasi(m.konum, 17);
    _yenile(() {
      _yakinlik = 17;
      if (sehir != null && sehir.id != _gecerliSehir.id) {
        _gozAtilan = sehir;
        _elleNokta = null;
      }
    });
    final metre = _merkez == null ? -1.0 : metreArasi(_merkez!, m.konum);
    await _pineDokunuldu(YakinMekan(m, metre));
  }

  void _adresSec(Adres a) {
    _aramaOdak.unfocus();
    FocusScope.of(context).unfocus();
    _arama.clear();
    _aramaKontrol.sec(a);
    _tarifiBitir();
    _rota.hedefiBirak();
    _tasi(a.konum, 16);
  }
}
