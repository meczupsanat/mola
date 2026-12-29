import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

/// Bildirime eklenen fotoğrafın en uzun kenarı ve sığması gereken boyut.
const fotoEnUzunKenar = 1600;
const fotoEnBuyukBayt = 900 * 1024;

/// Fotoğrafı telefonda küçültür ve yeniden JPEG yapar. Yeni dosyaya konum,
/// cihaz ya da çekim bilgisi (EXIF) yazılmaz; yalnız görüntü kalır.
/// Okunamayan dosyada null döner.
Uint8List? fotografHazirla(Uint8List ham) {
  final img.Image? kaynak;
  try {
    kaynak = img.decodeImage(ham);
  } catch (_) {
    return null;
  }
  if (kaynak == null) return null;
  // Telefonun döndürme bilgisi görüntüye işlenir, sonra bilgi atılır.
  var g = img.bakeOrientation(kaynak);
  g.exif = img.ExifData();
  for (final (kenar, kalite) in const [
    (fotoEnUzunKenar, 80),
    (1280, 72),
    (1024, 65),
  ]) {
    if (g.width > kenar || g.height > kenar) {
      // Ortalama alarak küçültülür; en yakın piksel tırtıklı görünürdü.
      g = g.width >= g.height
          ? img.copyResize(
              g,
              width: kenar,
              interpolation: img.Interpolation.average,
            )
          : img.copyResize(
              g,
              height: kenar,
              interpolation: img.Interpolation.average,
            );
      g.exif = img.ExifData();
    }
    final cikti = img.encodeJpg(g, quality: kalite);
    if (cikti.length <= fotoEnBuyukBayt) return cikti;
  }
  return null;
}

/// [fotografHazirla]'yı arayüzü dondurmadan arka planda çalıştırır.
Future<Uint8List?> fotografHazirlaArkada(Uint8List ham) =>
    compute(fotografHazirla, ham);
