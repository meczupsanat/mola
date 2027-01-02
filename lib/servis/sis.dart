import 'dart:typed_data';

/// Kareler halinde tutulan keşiften yuvarlak ve yumuşak kenarlı sis.
///
/// Sis eskiden karelerin sınırından kesiliyordu; yürünen yol haritada
/// satranç tahtası gibi aydınlanıyordu (Müslüm, 2 Ocak 2027: "yürüdükçe
/// etrafımı kare şekilde aydınlatıyor"). Şimdi kareler önce bulanıklaştırılır,
/// sonra aynı yükseklikteki noktalardan geçen eğriler çizilir: eğriler hem
/// yuvarlaktır hem birbirini hiç kesmez.

/// Bir eğrinin noktaları, kare biriminde (enlem, boylam); ilk ve son nokta
/// aynıdır.
typedef Egri = List<(double, double)>;

/// Açık bölgenin sınırı bu parlaklıklardan geçer; üç sis tabakası üst üste
/// binince kenar yumuşak görünür. Değerler bulanık karelerin alabileceği
/// değerlere denk gelmez.
const sisEsikleri = [0.151, 0.351, 0.601];

/// [kareler]den [esik] parlaklığındaki eğriler. Açık yer hep solda kalır:
/// açık bölgenin dışı saat yönünün tersine, içindeki sisli ada saat yönünde
/// döner.
List<Egri> sisEgrileri(Iterable<(int, int)> kareler, double esik) {
  final a = _Alan(kareler);
  return a.bos ? const [] : [for (final e in a.egriler(esik)) _yuvarla(e)];
}

/// Aynı kareler için bütün tabakaların eğrileri; bulanıklaştırma bir kez
/// yapılır.
List<List<Egri>> sisTabakalari(Iterable<(int, int)> kareler) {
  final a = _Alan(kareler);
  return [
    for (final e in sisEsikleri)
      a.bos ? const [] : [for (final x in a.egriler(e)) _yuvarla(x)],
  ];
}

class _Alan {
  _Alan(Iterable<(int, int)> kareler) {
    if (kareler.isEmpty) return;
    var a1 = kareler.first.$1, b1 = kareler.first.$2;
    a0 = a1;
    b0 = b1;
    for (final (a, b) in kareler) {
      if (a < a0) a0 = a;
      if (a > a1) a1 = a;
      if (b < b0) b0 = b;
      if (b > b1) b1 = b;
    }
    // Bulanıklık iki kare taşar; en dışta hep sis kalsın ki eğri kapansın.
    a0 -= 3;
    b0 -= 3;
    boy = a1 - a0 + 4;
    en = b1 - b0 + 4;
    d = Float32List(boy * en);
    for (final (a, b) in kareler) {
      d[(a - a0) * en + b - b0] = 1;
    }
    for (var i = 0; i < 2; i++) {
      d = _bulanik(d);
    }
  }

  int a0 = 0, b0 = 0, boy = 0, en = 0;
  Float32List d = Float32List(0);

  bool get bos => d.isEmpty;

  Float32List _bulanik(Float32List k) {
    final ara = Float32List(k.length), son = Float32List(k.length);
    for (var i = 0; i < k.length; i++) {
      final s = i % en;
      ara[i] =
          (2 * k[i] + (s > 0 ? k[i - 1] : 0) + (s < en - 1 ? k[i + 1] : 0)) / 4;
    }
    for (var i = 0; i < k.length; i++) {
      son[i] =
          (2 * ara[i] +
              (i >= en ? ara[i - en] : 0) +
              (i + en < k.length ? ara[i + en] : 0)) /
          4;
    }
    return son;
  }

  /// Dört komşu karenin arasından eğrinin nereden geçtiği bulunur, parçalar
  /// uç uca eklenir.
  List<Egri> egriler(double esik) {
    // Kenar numarası: yatay 2i, dikey 2i+1; i kenarın güneybatı karesi.
    final sonraki = <int, int>{};
    for (var s = 0; s + 1 < boy; s++) {
      for (var t = 0; t + 1 < en; t++) {
        final i = s * en + t;
        final gb = d[i] > esik, gd = d[i + 1] > esik;
        final kd = d[i + en + 1] > esik, kb = d[i + en] > esik;
        if (gb == gd && gd == kd && kd == kb) continue;
        // Güney, doğu, kuzey, batı kenarları ve aralarındaki köşeler.
        final kose = [gb, gd, kd, kb];
        final kenar = [2 * i, 2 * (i + 1) + 1, 2 * (i + en), 2 * i + 1];
        for (var k = 0; k < 4; k++) {
          // Açık köşeden kapalıya geçen kenar: eğri bu köşenin çevresinden
          // dolanıp ondan önceki kapalı-açık kenara gider.
          if (!kose[k] || kose[(k + 1) % 4]) continue;
          var g = k;
          while (kose[(g + 3) % 4]) {
            g = (g + 3) % 4;
          }
          sonraki[kenar[k]] = kenar[(g + 3) % 4];
        }
      }
    }
    final sonuc = <Egri>[];
    while (sonraki.isNotEmpty) {
      final bas = sonraki.keys.first;
      final e = <(double, double)>[];
      var k = bas;
      do {
        e.add(_nokta(k, esik));
        k = sonraki.remove(k)!;
      } while (k != bas);
      e.add(e.first);
      if (e.length > 3) sonuc.add(e);
    }
    return sonuc;
  }

  /// Kenarın [esik] parlaklığındaki noktası.
  (double, double) _nokta(int kenar, double esik) {
    final i = kenar >> 1;
    final dikey = kenar.isOdd;
    final v0 = d[i], v1 = d[i + (dikey ? en : 1)];
    final t = (esik - v0) / (v1 - v0);
    final a = a0 + i ~/ en + 0.5, b = b0 + i % en + 0.5;
    return dikey ? (a + t, b) : (a, b + t);
  }
}

/// Köşeleri keser: her kenarın dörtte biri ve dörtte üçü kalır.
Egri _yuvarla(Egri e) {
  final s = <(double, double)>[];
  for (var i = 0; i + 1 < e.length; i++) {
    final (a, b) = e[i];
    final (c, d) = e[i + 1];
    s
      ..add((a * 0.75 + c * 0.25, b * 0.75 + d * 0.25))
      ..add((a * 0.25 + c * 0.75, b * 0.25 + d * 0.75));
  }
  return s..add(s.first);
}

/// Halkanın işaretli alanı (boylam x, enlem y): artı ise saat yönünün tersi.
double egriAlani(Egri h) {
  var t = 0.0;
  for (var i = 0; i < h.length - 1; i++) {
    t += h[i].$2 * h[i + 1].$1 - h[i + 1].$2 * h[i].$1;
  }
  return t / 2;
}

/// Işın yöntemi: [n] noktası eğrinin içinde mi?
bool egriIcindeMi((double, double) n, Egri h) {
  final (y, x) = n;
  var ic = false;
  for (var i = 0, j = h.length - 1; i < h.length; j = i++) {
    final (yi, xi) = h[i];
    final (yj, xj) = h[j];
    if ((yi > y) != (yj > y) && x < (xj - xi) * (y - yi) / (yj - yi) + xi) {
      ic = !ic;
    }
  }
  return ic;
}
