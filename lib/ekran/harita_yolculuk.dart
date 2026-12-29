part of 'harita_ekrani.dart';

/// Harita ekranının karşılama, uğrama, ödül, dinlenme, hizmet ve öneri (harita_ekrani.dart'tan ayrıldı, 29 Aralık
/// 2026).
extension _HaritaYolculugu on _HaritaEkraniState {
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
    _yenile(() => _dinlenmeYerleri = yerler);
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
    _yenile(() => _oneriler = oneriler);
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
}
