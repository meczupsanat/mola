import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/harita/pin_resmi.dart';
import 'package:mola/servis/pin_fotolari.dart';

void main() {
  test('Commons küçük resmi pin için 250 piksele iner', () {
    expect(
      kucukAdres(
        'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ab/Ayasofya.jpg/900px-Ayasofya.jpg',
      ),
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ab/Ayasofya.jpg/250px-Ayasofya.jpg',
    );
    // Zaten küçükse ya da biçim farklıysa adres değişmez.
    const kucuk = 'https://upload.wikimedia.org/x/120px-A.jpg';
    expect(kucukAdres(kucuk), kucuk);
    const duz = 'https://upload.wikimedia.org/wikipedia/commons/a/ab/A.jpg';
    expect(kucukAdres(duz), duz);
  });

  test('fotoğraflı pin ayrı çizilir ve daha büyüktür', () async {
    final kayit = ui.PictureRecorder();
    Canvas(kayit).drawColor(const Color(0xFF884422), BlendMode.src);
    final resim = await kayit.endRecording().toImage(40, 30);
    const simgeli = PinGorunumu.mekan(renk: Color(0xFFD4AF37), simge: null);
    final fotolu = PinGorunumu.mekan(
      renk: const Color(0xFFD4AF37),
      simge: null,
      foto: resim,
      fotoId: 'ayasofya',
    );
    expect(fotolu.anahtar, isNot(simgeli.anahtar));
    expect(fotolu.anahtar, contains('ayasofya'));
    expect(fotolu.boyut.width, greaterThan(simgeli.boyut.width));
    final r = await fotolu.pikseller(2);
    expect(r.veri.length, r.en * r.boy * 4);
  });

  test('PinFotolari yenilemeden okur ve temiz kapanır', () {
    final p = PinFotolari();
    expect(p.resim('yok', yenile: false), isNull);
    p.dispose();
  });
}
