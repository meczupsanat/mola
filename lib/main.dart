import 'package:material_ui/material_ui.dart';

import 'durum/listelerim.dart';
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
  });

  final KonumKaynagi konumKaynagi;
  final bool karoGoster;

  @override
  State<MolaUygulamasi> createState() => _MolaUygulamasiState();
}

class _MolaUygulamasiState extends State<MolaUygulamasi> {
  final _listelerim = Listelerim();

  @override
  void dispose() {
    _listelerim.dispose();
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
        karoGoster: widget.karoGoster,
      ),
    );
  }
}
