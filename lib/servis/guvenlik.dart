import 'package:latlong2/latlong.dart';

import '../dil.dart';

String _iki(int n) => n.toString().padLeft(2, '0');

String _harita(LatLng p) {
  final la = p.latitude.toStringAsFixed(5);
  final lo = p.longitude.toStringAsFixed(5);
  return 'https://www.openstreetmap.org/?mlat=$la&mlon=$lo#map=17/$la/$lo';
}

/// "Rotamı gönder" mesajı: nereye gidildiği, tahmini varış saati ve iki
/// harita bağlantısı. Kullanıcı telefonun paylaşım ekranında kime
/// göndereceğini kendisi seçer; konum sürekli paylaşılmaz.
String rotaMesaji({
  required String hedefAd,
  required LatLng hedef,
  LatLng? konum,
  required DateTime varis,
}) {
  final saat = '${_iki(varis.hour)}:${_iki(varis.minute)}';
  return [
    dil(
      'MOLA ile $hedefAd yerine gidiyorum. Tahmini varışım $saat.',
      'I am heading to $hedefAd with MOLA. I expect to arrive at $saat.',
    ),
    if (konum != null)
      dil(
        'Şu an buradayım: ${_harita(konum)}',
        'I am here now: ${_harita(konum)}',
      ),
    dil(
      'Gideceğim yer: ${_harita(hedef)}',
      'Where I am going: ${_harita(hedef)}',
    ),
  ].join('\n');
}

/// Yol boyunca aydınlatma: OpenStreetMap'te aydınlatıldığı kayıtlı, kayıtlı
/// olarak aydınlatmasız ve kaydı olmayan kısımların oranı.
class AydinlatmaOzeti {
  const AydinlatmaOzeti({
    required this.aydinlik,
    required this.aydinlatmasiz,
    required this.bilinmeyen,
  });

  final double aydinlik;
  final double aydinlatmasiz;
  final double bilinmeyen;

  bool get cogunluklaAydinlik => aydinlik >= 0.7;

  /// Karta yazılacak cümle. "Karanlık" denmez; kaydı olmayan kısım
  /// "bilinmiyor" olarak yazılır.
  String get yazi {
    final yuzde = (aydinlik * 100).round();
    if (cogunluklaAydinlik) {
      return dil(
        'Yolun çoğu aydınlatılmış sokaklardan geçiyor (%$yuzde)',
        'Most of the way is on lit streets ($yuzde%)',
      );
    }
    if (aydinlatmasiz >= 0.2) {
      final y = (aydinlatmasiz * 100).round();
      return dil(
        'Yolun %$y kadarı aydınlatmasız olarak kayıtlı',
        'About $y% of the way is recorded as unlit',
      );
    }
    return dil(
      'Yolun bir kısmında aydınlatma bilinmiyor; aydınlık kısım %$yuzde',
      'Lighting is unknown on part of the way; $yuzde% is lit',
    );
  }
}

/// Bir bölgenin aydınlatma ızgarası (~55 m'lik hücreler).
class AydinlatmaIzgarasi {
  AydinlatmaIzgarasi({
    required this.guney,
    required this.bati,
    required this.dla,
    required this.dlo,
    required this.kolon,
    required this.satir,
    required this.acik,
    required this.kapali,
  });

  factory AydinlatmaIzgarasi.json(Map<String, dynamic> j) {
    Set<int> coz(List l) {
      // Fark kodlu: her sayı bir öncekinden ne kadar büyük olduğunu verir.
      var t = 0;
      return {for (final d in l) t += (d as num).toInt()};
    }

    return AydinlatmaIzgarasi(
      guney: (j['g'] as num).toDouble(),
      bati: (j['b'] as num).toDouble(),
      dla: (j['dla'] as num).toDouble(),
      dlo: (j['dlo'] as num).toDouble(),
      kolon: (j['kolon'] as num).toInt(),
      satir: (j['satir'] as num).toInt(),
      acik: coz(j['acik'] as List),
      kapali: coz(j['kapali'] as List),
    );
  }

  final double guney;
  final double bati;
  final double dla;
  final double dlo;
  final int kolon;
  final int satir;
  final Set<int> acik;
  final Set<int> kapali;

  bool iceriyor(LatLng p) {
    final s = ((p.latitude - guney) / dla).floor();
    final k = ((p.longitude - bati) / dlo).floor();
    return s >= 0 && k >= 0 && k < kolon && s < satir;
  }

  /// true: aydınlık, false: aydınlatmasız, null: kayıt yok.
  bool? durum(LatLng p) {
    final s = ((p.latitude - guney) / dla).floor();
    final k = ((p.longitude - bati) / dlo).floor();
    if (s < 0 || k < 0 || k >= kolon || s >= satir) return null;
    // Önce noktanın kendi hücresi: karanlık ara sokak, yanındaki aydınlık
    // cadde yüzünden aydınlık sayılmasın.
    final orta = s * kolon + k;
    if (acik.contains(orta)) return true;
    if (kapali.contains(orta)) return false;
    // Yol çizgisi sokağın tam ortasından geçmeyebilir: kaydı olmayan hücrede
    // komşu hücrelere bakılır. Kenar hücrede komşu bir alt satırın başına
    // kaymaz.
    var bulundu = false;
    for (var ds = -1; ds <= 1; ds++) {
      for (var dk = -1; dk <= 1; dk++) {
        final ss = s + ds, kk = k + dk;
        if (ss < 0 || ss >= satir || kk < 0 || kk >= kolon) continue;
        final h = ss * kolon + kk;
        if (acik.contains(h)) return true;
        if (kapali.contains(h)) bulundu = true;
      }
    }
    return bulundu ? false : null;
  }
}

/// Yolu ~25 m'de bir örnekleyip aydınlatmayı ölçer; ızgara yoksa ya da yol
/// ızgaranın dışındaysa boş döner.
AydinlatmaOzeti? aydinlatmaOlc(
  List<LatLng> yol,
  List<AydinlatmaIzgarasi> izgaralar,
) {
  if (yol.length < 2 || izgaralar.isEmpty) return null;
  final izgara = izgaralar.where((i) => i.iceriyor(yol.first)).firstOrNull;
  if (izgara == null) return null;
  const d = Distance();
  var a = 0, k = 0, b = 0;
  for (var i = 0; i + 1 < yol.length; i++) {
    final uz = d(yol[i], yol[i + 1]);
    final adim = (uz / 25).ceil().clamp(1, 400);
    for (var j = 0; j < adim; j++) {
      final t = j / adim;
      final p = LatLng(
        yol[i].latitude + (yol[i + 1].latitude - yol[i].latitude) * t,
        yol[i].longitude + (yol[i + 1].longitude - yol[i].longitude) * t,
      );
      switch (izgara.durum(p)) {
        case true:
          a++;
        case false:
          k++;
        case null:
          b++;
      }
    }
  }
  final top = a + k + b;
  // Yolun çoğunun kaydı yoksa bir şey söylenmez; tahmin yürütülmez.
  if (top == 0 || b / top > 0.7) return null;
  return AydinlatmaOzeti(
    aydinlik: a / top,
    aydinlatmasiz: k / top,
    bilinmeyen: b / top,
  );
}
