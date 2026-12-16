import 'package:material_ui/material_ui.dart';

import 'durum/listelerim.dart';
import 'durum/mola_kontrol.dart';
import 'durum/puanlar.dart';
import 'ekran/harita_ekrani.dart';
import 'servis/bildirim.dart';
import 'servis/harita_devri.dart';
import 'servis/konum_kaynagi.dart';
import 'servis/liste_deposu.dart';
import 'servis/yol_servisi.dart';
import 'tema.dart';
import 'veri/pilot_mekanlar.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MolaUygulamasi(
      konumKaynagi: CihazKonumKaynagi(),
      listeDeposu: CihazListeDeposu(),
      bildirimci: CihazBildirimci(),
      haritaDevri: CihazHaritaDevri(),
      haberGunlugu: CihazHaberGunlugu(),
      puanDeposu: CihazPuanDeposu(),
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
    this.haritaDevri,
    this.puanDeposu,
  });

  /// Puanların kaydı; boşsa puanlar yalnız bellekte durur.
  final PuanDeposu? puanDeposu;

  /// Adres arama ve yol tarifi; testlerde sahtesi verilir.
  final YolServisi? yolServisi;

  /// Araba ve toplu taşıma için telefonun harita uygulaması; testlerde boş.
  final HaritaDevri? haritaDevri;

  final KonumKaynagi konumKaynagi;

  /// Kişisel listelerin kaydı; boşsa listeler yalnız bellekte durur.
  final ListeDeposu? listeDeposu;

  /// Arka plan bildirimi ve günde bir kez kuralı; testlerde boş bırakılır.
  final Bildirimci? bildirimci;
  final HaberGunlugu? haberGunlugu;
  final bool karoGoster;

  /// Testte zamanı elle ilerletmek için.
  final DateTime Function()? saat;

  @override
  State<MolaUygulamasi> createState() => _MolaUygulamasiState();
}

class _MolaUygulamasiState extends State<MolaUygulamasi> {
  late final _listelerim = Listelerim(depo: widget.listeDeposu);
  late final _mola = MolaKontrol(saat: widget.saat);
  late final _puanlar = Puanlar(depo: widget.puanDeposu, saat: widget.saat);
  late final _yolServisi = widget.yolServisi ?? MapboxYolServisi.varsa();

  @override
  void initState() {
    super.initState();
    _listelerim.yukle();
    _puanlar.yukle();
  }

  @override
  void dispose() {
    _listelerim.dispose();
    _mola.dispose();
    _puanlar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MOLA',
      debugShowCheckedModeBanner: false,
      theme: molaTemasi(),
      home: HaritaEkrani(
        mekanlar: pilotMekanlar,
        konumKaynagi: widget.konumKaynagi,
        listelerim: _listelerim,
        mola: _mola,
        puanlar: _puanlar,
        bildirimci: widget.bildirimci,
        haberGunlugu: widget.haberGunlugu,
        saat: widget.saat,
        karoGoster: widget.karoGoster,
        canli: widget.karoGoster,
        yolServisi: _yolServisi,
        haritaDevri: widget.haritaDevri,
      ),
    );
  }
}
