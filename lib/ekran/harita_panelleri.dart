part of 'harita_ekrani.dart';

/// Harita ekranının dinleme, şehir, defter, Rotam ve gizlenenler (harita_ekrani.dart'tan ayrıldı, 29 Aralık
/// 2026).
extension _HaritaPanelleri on _HaritaEkraniState {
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
}
