part of 'harita_ekrani.dart';

/// Harita ekranının çevre, nokta seçme, filtre ve teşekkür haberi (harita_ekrani.dart'tan ayrıldı, 29 Aralık
/// 2026).
extension _HaritaCevresi on _HaritaEkraniState {
  void _cevreyeYaklas() {
    final k = _merkez;
    if (k == null) return;
    final z = cevreYakinligi(_yaricap);
    _tasi(k, z);
    _yenile(() => _yakinlik = z);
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
    _yenile(() {
      _elleNokta = null;
      _noktaSeciliyor = false;
    });
    if (_konum == null) {
      _tasi(_bolge.merkez, _bolge.yakinlik);
      _konumSorununuGider();
      return;
    }
    _yenile(() {
      _gozAtilan = null;
      _rota.hedef = null;
      _seciliId = null;
    });
    _cevreyeYaklas();
  }

  void _yaricapSec(double y) {
    _yenile(() => _yaricap = y);
    if (!_uzaktan) _cevreyeYaklas();
  }

  void _noktaSecmeyeBasla() {
    _yenile(() {
      _noktaSeciliyor = true;
      _eksikYerIcin = false;
    });
  }

  /// Haritanın ortasındaki nişangâhın gösterdiği yeri konum sayar; eksik
  /// yer bildiriliyorsa o noktayı bildirime koyar.
  void _noktayiSec() {
    final p = _haritaOrtasi() ?? _bolge.merkez;
    if (_eksikYerIcin) {
      _yenile(() {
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
    _yenile(() {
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
    _yenile(() {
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
            _yenile(() => _kategoriler = yeni);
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
}
