import 'package:flutter_test/flutter_test.dart';
import 'package:mola/model/ziyaretci_puani.dart';

void main() {
  test('az değerlendirmeyle işletme askıya alınmaz', () {
    const g = PuanGidisi(kisi: 6, puan: 1);
    expect(isletmeDurumu(baslangic: 8, gidis: g), IsletmeDurumu.normal);
  });

  test('puan düşünce önce askıya alınır', () {
    const g = PuanGidisi(kisi: 40, puan: 2, son30: 2, son30Kisi: 10);
    expect(isletmeDurumu(baslangic: 8, gidis: g), IsletmeDurumu.askida);
  });

  test('iki dönem üst üste düşükse haritadan çıkar', () {
    const g = PuanGidisi(
      kisi: 40,
      puan: 2,
      son30: 2,
      son30Kisi: 10,
      onceki: 3,
      oncekiKisi: 12,
    );
    expect(isletmeDurumu(baslangic: 8, gidis: g), IsletmeDurumu.cikarildi);
  });

  test('son dönemde düzelen yer çıkmaz, askıda kalır', () {
    const g = PuanGidisi(
      kisi: 40,
      puan: 4,
      son30: 7,
      son30Kisi: 10,
      onceki: 2,
      oncekiKisi: 12,
    );
    expect(isletmeDurumu(baslangic: 8, gidis: g), IsletmeDurumu.askida);
  });

  test('yeni hesapların değerlendirmesi askıya aldırmaz', () {
    const g = PuanGidisi(
      kisi: 40,
      puan: 2,
      son30Kisi: 0,
      askiKisi: 4,
      askiPuan: 2,
    );
    expect(isletmeDurumu(baslangic: 8, gidis: g), IsletmeDurumu.normal);
  });

  test('sıralama puanı gidiş yoksa başlangıç puanıdır', () {
    expect(siralamaPuani(baslangic: 7), 7);
    const g = PuanGidisi(kisi: 20, puan: 10);
    expect(siralamaPuani(baslangic: 6, gidis: g), greaterThan(9));
  });

  test('sunucu özetinden gidiş okunur', () {
    final g = PuanGidisi.jsondan({
      'kisi': 12,
      'puan': 7.4,
      'son30': 6.1,
      'son30_kisi': 4,
      'onceki': null,
      'onceki_kisi': 2,
    });
    expect(g!.puan, 7.4);
    expect(g.son30Kisi, 4);
    expect(g.onceki, isNull);
    expect(PuanGidisi.jsondan({'kisi': 2, 'puan': 5}), isNull);
    // Askı alanları gelmezse yer askıya alınmaz.
    expect(g.askiKisi, 0);
    final eski = PuanGidisi.jsondan({'kisi': 40, 'puan': 2});
    expect(isletmeDurumu(baslangic: 8, gidis: eski), IsletmeDurumu.normal);
    final yeni = PuanGidisi.jsondan({
      'kisi': 40,
      'puan': 2,
      'aski_kisi': 30,
      'aski_puan': 2,
    });
    expect(isletmeDurumu(baslangic: 8, gidis: yeni), IsletmeDurumu.askida);
  });
}
