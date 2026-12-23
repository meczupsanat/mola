import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:mola/servis/fotograf_hazirla.dart';

void main() {
  test('fotoğraf küçülür ve konum bilgisi silinir', () {
    final kaynak = img.Image(width: 3000, height: 2000);
    img.fill(kaynak, color: img.ColorRgb8(120, 80, 40));
    kaynak.exif.gpsIfd['GPSLatitude'] = img.IfdValueRational(37, 1);
    kaynak.exif.imageIfd['Make'] = img.IfdValueAscii('Telefon');
    final ham = Uint8List.fromList(img.encodeJpg(kaynak));
    expect(img.decodeJpgExif(ham)?.gpsIfd.isEmpty, isFalse);

    final hazir = fotografHazirla(ham)!;
    final g = img.decodeJpg(hazir)!;
    expect(g.width, fotoEnUzunKenar);
    expect(g.height, lessThan(fotoEnUzunKenar));
    expect(hazir.length, lessThanOrEqualTo(fotoEnBuyukBayt));
    final exif = img.decodeJpgExif(hazir);
    expect(
      exif == null || (exif.gpsIfd.isEmpty && exif.imageIfd.isEmpty),
      isTrue,
    );
  });

  test('okunamayan dosyada null döner', () {
    expect(fotografHazirla(Uint8List.fromList([1, 2, 3])), isNull);
  });
}
