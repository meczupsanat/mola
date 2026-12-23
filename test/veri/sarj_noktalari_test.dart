import 'package:flutter_test/flutter_test.dart';
import 'package:mola/model/hizmet.dart';
import 'package:mola/veri/sarj_noktalari.dart';
import 'package:mola/veri/sarj_noktalari_istanbul.dart';

void main() {
  test('şarj noktaları kaynaklı, tarifli ve Gaziantep ilinde', () {
    expect(sarjNoktalari, hasLength(6));
    final idler = <String>{};
    for (final s in sarjNoktalari) {
      expect(idler.add(s.id), isTrue, reason: s.id);
      expect(s.tur, HizmetTuru.sarj);
      expect(s.kaynak, isNotNull);
      expect(s.tarif, isNotNull);
      expect(s.not, isNotNull);
      expect(s.konum.latitude, inInclusiveRange(36.9, 37.2));
      expect(s.konum.longitude, inInclusiveRange(36.5, 37.6));
    }
  });

  test('pencerede tarif, not ve kaynak satırı var', () {
    final b = sarjNoktalari.first.bilgiler;
    expect(b.first, 'Yeri: Demokrasi Meydanı');
    expect(b.any((x) => x.startsWith('Konum, tarif edilen yere göre')), isTrue);
    expect(b.last, 'Kaynak: Gaziantep Büyükşehir Belediyesi duyurusu');
  });

  test('İstanbul şarj noktaları kurumlu ve İstanbul ilinde', () {
    expect(istanbulSarjNoktalari.length, greaterThan(40));
    final idler = <String>{for (final s in sarjNoktalari) s.id};
    for (final s in istanbulSarjNoktalari) {
      expect(idler.add(s.id), isTrue, reason: s.id);
      expect(s.kurum, isNotNull);
      expect(s.kaynak, isNull);
      expect(s.konum.latitude, inInclusiveRange(40.8, 41.6), reason: s.id);
      expect(s.konum.longitude, inInclusiveRange(27.95, 29.95), reason: s.id);
      expect(s.bilgiler.any((x) => x.startsWith('Sorumlu kurum: ')), isTrue);
    }
  });
}
