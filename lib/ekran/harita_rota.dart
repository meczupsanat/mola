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
      kesfet: () => _rotayaBasla(
        RotaHedefi(ad: y.mekan.ad, konum: y.mekan.konum, mekanId: y.mekan.id),
      ),
    );
    if (mounted) _yenile(() => _seciliId = null);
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
