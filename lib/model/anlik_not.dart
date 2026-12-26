import 'package:latlong2/latlong.dart';

/// Şehrin nabzında bir anlık not. Konum, notun bağlandığı yerin noktasıdır;
/// yazanın tam konumu değildir.
class AnlikNot {
  const AnlikNot({
    required this.id,
    required this.yerAdi,
    required this.nokta,
    required this.metin,
    required this.zaman,
    this.tesekkur = 0,
    this.yanlis = 0,
    this.benimTesekkur = false,
    this.benimYanlis = false,
    this.benim = false,
  });

  final int id;
  final String yerAdi;
  final LatLng nokta;
  final String metin;
  final DateTime zaman;
  final int tesekkur;
  final int yanlis;
  final bool benimTesekkur;
  final bool benimYanlis;
  final bool benim;

  /// Üç gezgin "Doğru değil" dediyse not solar.
  bool get soldu => yanlis >= anlikNotSolmaSayisi;

  factory AnlikNot.jsondan(Map<String, dynamic> j) => AnlikNot(
    id: (j['id'] as num).toInt(),
    yerAdi: j['yer_adi'] as String,
    nokta: LatLng(
      (j['enlem'] as num).toDouble(),
      (j['boylam'] as num).toDouble(),
    ),
    metin: j['metin'] as String,
    zaman: DateTime.parse(j['olusturma'] as String).toLocal(),
    tesekkur: (j['tesekkur'] as num?)?.toInt() ?? 0,
    yanlis: (j['yanlis'] as num?)?.toInt() ?? 0,
    benimTesekkur: j['benim_tesekkur'] == true,
    benimYanlis: j['benim_yanlis'] == true,
    benim: j['benim'] == true,
  );

  AnlikNot tepkiyle({bool? tesekkurEtti, bool? yanlisDedi}) => AnlikNot(
    id: id,
    yerAdi: yerAdi,
    nokta: nokta,
    metin: metin,
    zaman: zaman,
    tesekkur: tesekkurEtti == null
        ? tesekkur
        : tesekkur + (tesekkurEtti ? 1 : -1),
    yanlis: yanlisDedi == null ? yanlis : yanlis + (yanlisDedi ? 1 : -1),
    benimTesekkur: tesekkurEtti ?? benimTesekkur,
    benimYanlis: yanlisDedi ?? benimYanlis,
    benim: benim,
  );
}

const anlikNotSinir = 140;
const anlikNotSolmaSayisi = 3;
