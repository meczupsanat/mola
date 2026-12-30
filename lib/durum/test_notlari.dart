import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../dil.dart';

/// Pilot testinin iki ayağı: kullanıcının geri bildirimleri ve masa kalkış
/// ölçümü. Hepsi yalnız telefonda durur; kullanıcı "Gönder" deyince kendi
/// seçtiği yere metin olarak paylaşılır.
class TestNotlari extends ChangeNotifier {
  TestNotlari({this.depo, DateTime Function()? saat})
    : _saat = saat ?? DateTime.now;

  final TestNotlariDeposu? depo;
  final DateTime Function() _saat;

  /// Yeni bir bildirim yapılınca çağrılır; sunucuya göndermek için.
  void Function(GeriBildirim)? gonderici;

  final List<GeriBildirim> _bildirimler = [];
  final List<OlcumOlayi> _olaylar = [];

  List<GeriBildirim> get bildirimler => List.unmodifiable(_bildirimler);
  List<OlcumOlayi> get olaylar => List.unmodifiable(_olaylar);

  void bildir(
    GeriBildirimTuru tur, {
    String? mekanId,
    String? mekanAdi,
    double? enlem,
    double? boylam,
    String not = '',
    List<Uint8List> fotograflar = const [],
    bool fotoIzni = false,
    String kasifAdi = '',
  }) {
    final b = GeriBildirim(
      tur: tur,
      mekanId: mekanId,
      mekanAdi: mekanAdi,
      enlem: enlem,
      boylam: boylam,
      not: not.trim(),
      zaman: _saat(),
      fotograflar: fotograflar,
      fotoIzni: fotoIzni,
      kasifAdi: kasifAdi,
    );
    _bildirimler.insert(0, b);
    _kaydet();
    gonderici?.call(b);
  }

  void bildirimSil(GeriBildirim b) {
    _bildirimler.remove(b);
    _kaydet();
  }

  void olay(OlayTuru tur, {String? mekanAdi, int? dakika, bool? sayacBitti}) {
    _olaylar.add(
      OlcumOlayi(
        tur: tur,
        mekanAdi: mekanAdi,
        dakika: dakika,
        sayacBitti: sayacBitti,
        zaman: _saat(),
      ),
    );
    _kaydet();
  }

  int sayi(OlayTuru tur) => _olaylar.where((o) => o.tur == tur).length;

  /// Saatlik oturuş haberinden sonra kalkıp yürüyenlerin oranı (0-100).
  int? get kalkisOrani {
    final b = sayi(OlayTuru.oturusHaberi);
    if (b == 0) return null;
    return (sayi(OlayTuru.masadanKalkti) * 100 / b).round().clamp(0, 100);
  }

  /// Gösterilen önerilere gidilme oranı (0-100).
  int? get oneriOrani {
    final g = sayi(OlayTuru.oneriGosterildi);
    if (g == 0) return null;
    return (oneriyeGidilen * 100 / g).round().clamp(0, 100);
  }

  /// Konumla ya da süreyle gidildiği anlaşılan öneriler.
  int get oneriyeGidilen =>
      sayi(OlayTuru.oneriyeGidildi) + sayi(OlayTuru.oneriyeGidildiSureden);

  String disaAktar() {
    final s = StringBuffer()
      ..writeln('MOLA test notları')
      ..writeln('Hazırlandı: ${_tarih(_saat())}')
      ..writeln()
      ..writeln('Masa kalkış ölçümü')
      ..writeln('- Saatlik oturuş haberi: ${sayi(OlayTuru.oturusHaberi)}')
      ..writeln(
        '- Haberden sonra kalkıp yürüyen: ${sayi(OlayTuru.masadanKalkti)}'
        '${kalkisOrani == null ? '' : ' (%$kalkisOrani)'}',
      )
      ..writeln('- Gösterilen öneri: ${sayi(OlayTuru.oneriGosterildi)}')
      ..writeln('- Öneriye rota başlatılan: ${sayi(OlayTuru.oneriRotasi)}')
      ..writeln(
        '- Öneriye gidilen: $oneriyeGidilen'
        '${oneriOrani == null ? '' : ' (%$oneriOrani)'}'
        ' · konumdan ${sayi(OlayTuru.oneriyeGidildi)},'
        ' süreden ${sayi(OlayTuru.oneriyeGidildiSureden)}',
      )
      ..writeln('- Öneride keşif puanı alınan: ${sayi(OlayTuru.oneriTamam)}');
    s
      ..writeln()
      ..writeln('Geri bildirimler (${_bildirimler.length})');
    if (_bildirimler.isEmpty) s.writeln('- Henüz yok.');
    for (final b in _bildirimler.reversed) {
      final yer =
          b.mekanAdi ??
          (b.enlem == null
              ? 'konum yok'
              : '${b.enlem!.toStringAsFixed(5)}, '
                    '${b.boylam!.toStringAsFixed(5)}');
      s.writeln(
        '- ${_tarih(b.zaman)} · ${b.tur.turkce} · $yer'
        '${b.not.isNotEmpty ? ' · "${b.not}"' : ''}',
      );
    }
    s
      ..writeln()
      ..writeln('Olay günlüğü');
    if (_olaylar.isEmpty) s.writeln('- Henüz yok.');
    for (final o in _olaylar) {
      s.writeln(
        '- ${_tarih(o.zaman)} · ${o.tur.etiket}'
        '${o.mekanAdi == null ? '' : ' · ${o.mekanAdi}'}'
        '${o.dakika == null ? '' : ' · ${o.dakika} dk'}'
        '${o.sayacBitti == true ? ' · sayaç bitmişti' : ''}',
      );
    }
    return s.toString();
  }

  void sifirla() {
    _bildirimler.clear();
    _olaylar.clear();
    _kaydet();
  }

  Future<void> _kaydet() async {
    notifyListeners();
    await depo?.yaz(
      jsonEncode({
        'bildirimler': [for (final b in _bildirimler) b.json],
        'olaylar': [for (final o in _olaylar) o.json],
      }),
    );
  }

  Future<void> yukle() async {
    final ham = await depo?.oku();
    if (ham == null) return;
    try {
      final j = jsonDecode(ham) as Map<String, dynamic>;
      for (final b in (j['bildirimler'] as List?) ?? const []) {
        final x = GeriBildirim.jsondan(b as Map<String, dynamic>);
        if (x != null) _bildirimler.add(x);
      }
      for (final o in (j['olaylar'] as List?) ?? const []) {
        final x = OlcumOlayi.jsondan(o as Map<String, dynamic>);
        if (x != null) _olaylar.add(x);
      }
      _bildirimler.sort((a, b) => b.zaman.compareTo(a.zaman));
      _olaylar.sort((a, b) => a.zaman.compareTo(b.zaman));
      notifyListeners();
    } catch (_) {
      // Bozuk kayıt testi durdurmaz.
    }
  }
}

String _iki(int n) => n.toString().padLeft(2, '0');
String _tarih(DateTime t) =>
    '${_iki(t.day)}.${_iki(t.month)}.${t.year} ${_iki(t.hour)}:${_iki(t.minute)}';

enum GeriBildirimTuru {
  kulturelDegil('Bu yer kültürel değil', 'Not a cultural place'),
  bilgiYanlis('Bilgi yanlış', 'Information is wrong'),
  eksikYer('Eksik yer', 'Missing place'),
  fotograf('Fotoğraf paylaş', 'Share a photo');

  const GeriBildirimTuru(this.turkce, this.ingilizce);

  /// Dışa aktarılan test raporunda hep Türkçe ad kullanılır.
  final String turkce;
  final String ingilizce;
  String get etiket => dil(turkce, ingilizce);
}

class GeriBildirim {
  const GeriBildirim({
    required this.tur,
    required this.not,
    required this.zaman,
    this.mekanId,
    this.mekanAdi,
    this.enlem,
    this.boylam,
    this.fotograflar = const [],
    this.fotoIzni = false,
    this.kasifAdi = '',
  });

  final GeriBildirimTuru tur;

  /// Küçültülmüş, bilgisi silinmiş fotoğraflar (en çok 3). Yalnız sunucuya
  /// giden sırada tutulur; telefondaki not listesine yazılmaz.
  final List<Uint8List> fotograflar;

  /// Gönderen fotoğrafların kendisine ait olduğunu ve MOLA'nın onları yerin
  /// sayfasında kullanabileceğini onayladı.
  final bool fotoIzni;

  /// Fotoğrafın altında görünecek ad; boşsa adsız yayınlanır. Yalnız sunucuya
  /// giden sırada tutulur.
  final String kasifAdi;
  final String? mekanId;
  final String? mekanAdi;
  final double? enlem;
  final double? boylam;
  final String not;
  final DateTime zaman;

  Map<String, Object?> get json => {
    'tur': tur.name,
    'mekanId': mekanId,
    'mekanAdi': mekanAdi,
    'enlem': enlem,
    'boylam': boylam,
    'not': not,
    'zaman': zaman.toIso8601String(),
  };

  static GeriBildirim? jsondan(Map<String, dynamic> j) {
    final tur = GeriBildirimTuru.values
        .where((t) => t.name == j['tur'])
        .firstOrNull;
    final zaman = DateTime.tryParse('${j['zaman']}');
    if (tur == null || zaman == null) return null;
    return GeriBildirim(
      tur: tur,
      mekanId: j['mekanId'] as String?,
      mekanAdi: j['mekanAdi'] as String?,
      enlem: (j['enlem'] as num?)?.toDouble(),
      boylam: (j['boylam'] as num?)?.toDouble(),
      not: '${j['not'] ?? ''}',
      zaman: zaman,
    );
  }
}

/// [molaBasladi] kaldırılan mola sayacının eski kayıtları okunabilsin diye
/// durur; artık yazılmaz.
enum OlayTuru {
  molaBasladi('Mola başladı'),
  oturusHaberi('Saatlik oturuş haberi'),
  masadanKalkti('Haberden sonra kalkıp yürüdü'),
  oneriGosterildi('Öneri gösterildi'),
  oneriRotasi('Öneriye rota başlatıldı'),
  oneriyeGidildi('Öneriye gidildi'),
  oneriyeGidildiSureden('Öneriye gidildi (süreden)'),
  oneriTamam('Öneride keşif tamamlandı'),
  siradakiOnerildi('Keşiften sonra sıradaki yer önerildi'),
  dinlenmeOnerildi('Uzun yürüyüşte dinlenme önerildi');

  const OlayTuru(this.etiket);
  final String etiket;
}

class OlcumOlayi {
  const OlcumOlayi({
    required this.tur,
    required this.zaman,
    this.mekanAdi,
    this.dakika,
    this.sayacBitti,
  });

  final OlayTuru tur;
  final String? mekanAdi;
  final int? dakika;
  final bool? sayacBitti;
  final DateTime zaman;

  Map<String, Object?> get json => {
    'tur': tur.name,
    'mekanAdi': mekanAdi,
    'dakika': dakika,
    'sayacBitti': sayacBitti,
    'zaman': zaman.toIso8601String(),
  };

  static OlcumOlayi? jsondan(Map<String, dynamic> j) {
    final tur = OlayTuru.values.where((t) => t.name == j['tur']).firstOrNull;
    final zaman = DateTime.tryParse('${j['zaman']}');
    if (tur == null || zaman == null) return null;
    return OlcumOlayi(
      tur: tur,
      mekanAdi: j['mekanAdi'] as String?,
      dakika: (j['dakika'] as num?)?.toInt(),
      sayacBitti: j['sayacBitti'] as bool?,
      zaman: zaman,
    );
  }
}

abstract class TestNotlariDeposu {
  Future<String?> oku();
  Future<void> yaz(String veri);
}

class CihazTestNotlariDeposu implements TestNotlariDeposu {
  static const _anahtar = 'mola.test';

  @override
  Future<String?> oku() async =>
      (await SharedPreferences.getInstance()).getString(_anahtar);

  @override
  Future<void> yaz(String veri) async =>
      (await SharedPreferences.getInstance()).setString(_anahtar, veri);
}

class BellekTestNotlariDeposu implements TestNotlariDeposu {
  String? veri;

  @override
  Future<String?> oku() async => veri;

  @override
  Future<void> yaz(String v) async => veri = v;
}
