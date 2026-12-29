part of 'harita_ekrani.dart';

/// Harita ekranının hava notu, gezerken hava ve sığınaklar (harita_ekrani.dart'tan ayrıldı, 29 Aralık
/// 2026).
extension _HaritaHavasi on _HaritaEkraniState {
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
        _yenile(() {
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
}
