import 'package:material_ui/material_ui.dart';

import 'durum/listelerim.dart';
import 'durum/mola_kontrol.dart';
import 'ekran/harita_ekrani.dart';
import 'servis/konum_kaynagi.dart';
import 'tema.dart';
import 'veri/ornek_mekanlar.dart';

void main() {
  runApp(MolaUygulamasi(konumKaynagi: CihazKonumKaynagi()));
}

class MolaUygulamasi extends StatefulWidget {
  const MolaUygulamasi({
    super.key,
    required this.konumKaynagi,
    this.karoGoster = true,
    this.saat,
  });

  final KonumKaynagi konumKaynagi;
  final bool karoGoster;

  /// Testte zamanı elle ilerletmek için.
  final DateTime Function()? saat;

  @override
  State<MolaUygulamasi> createState() => _MolaUygulamasiState();
}

class _MolaUygulamasiState extends State<MolaUygulamasi> {
  final _listelerim = Listelerim();
  late final _mola = MolaKontrol(saat: widget.saat);

  @override
  void dispose() {
    _listelerim.dispose();
    _mola.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MOLA',
      debugShowCheckedModeBanner: false,
      theme: molaTemasi(),
      home: HaritaEkrani(
        mekanlar: ornekMekanlar,
        konumKaynagi: widget.konumKaynagi,
        listelerim: _listelerim,
        mola: _mola,
        karoGoster: widget.karoGoster,
        canli: widget.karoGoster,
      ),
    );
  }
}
