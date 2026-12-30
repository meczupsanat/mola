import 'package:flutter/rendering.dart';

// Kullanıcı yolculuğu testlerinin ortak parçaları: uygulamanın tamamı
// (MolaUygulamasi) açılır, konum adım adım yürütülür, saat ilerler.
import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/ekran/tanitim.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/konum_kaynagi.dart';

import '../yardimci/ust_arayuz.dart' show bolumleriAc;

/// Elle yürütülen konum: [git] her çağrıldığında yeni konum gelir.
class YuruyenKonum implements KonumKaynagi {
  YuruyenKonum(this.baslangic);
  LatLng? baslangic;
  final _akis = StreamController<LatLng>.broadcast();
  LatLng? son;

  void git(LatLng k) {
    son = k;
    _akis.add(k);
  }

  @override
  Future<LatLng?> ilkKonum() async => baslangic;

  @override
  Stream<LatLng> akis({bool tasarruf = false}) => _akis.stream;

  @override
  Future<KonumSorunu?> sorun() async => null;

  @override
  Future<void> gider(KonumSorunu s) async {}
}

/// Yolculuğun saati; testler ilerletir.
class Saat {
  Saat(this.simdi);
  DateTime simdi;
  DateTime call() => simdi;
  void ilerle(Duration d) => simdi = simdi.add(d);
}

/// Telefon boyutunda (1080 x 2340, 3x) uygulamayı açar.
Future<void> uygulamayiAc(
  WidgetTester tester, {
  required YuruyenKonum konum,
  required Saat saat,
  TanitimDeposu? tanitim,
}) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MolaUygulamasi(
      konumKaynagi: konum,
      karoGoster: false,
      saat: saat.call,
      tanitimDeposu: tanitim,
    ),
  );
  await tester.pump();
  await tester.pump();
}

/// [a]'dan [b]'ye yaya hızında (saniyede 1,3 m) [adim] metrelik adımlarla
/// yürür; her adımda saat ilerler ve ekran yenilenir.
Future<void> yuru(
  WidgetTester tester,
  YuruyenKonum konum,
  Saat saat,
  LatLng a,
  LatLng b, {
  double adim = 25,
}) async {
  const d = Distance();
  final toplam = d.as(LengthUnit.Meter, a, b);
  final n = (toplam / adim).ceil().clamp(1, 1000);
  for (var i = 1; i <= n; i++) {
    final t = i / n;
    final k = LatLng(
      a.latitude + (b.latitude - a.latitude) * t,
      a.longitude + (b.longitude - a.longitude) * t,
    );
    final sure = Duration(milliseconds: (adim / 1.3 * 1000).round());
    saat.ilerle(sure);
    konum.git(k);
    await tester.pump();
    // Ekrandaki zamanlayıcılar da gerçek yürüyüşteki kadar ilerler.
    await tester.pump(sure);
  }
}

/// Bir yerde [sure] boyunca küçük adımlarla bekler (telefon hafif oynar).
Future<void> bekle(
  WidgetTester tester,
  YuruyenKonum konum,
  Saat saat,
  LatLng yer,
  Duration sure,
) async {
  final adim = const Duration(seconds: 30);
  var gecen = Duration.zero;
  var i = 0;
  while (gecen < sure) {
    saat.ilerle(adim);
    gecen += adim;
    i++;
    konum.git(
      LatLng(yer.latitude + (i.isEven ? 0.00002 : -0.00002), yer.longitude),
    );
    await tester.pump();
    await tester.pump(adim);
  }
}

/// Ekrandaki geçici haberlerin (SnackBar, şerit) kapanmasını bekler.
Future<void> haberlerKapansin(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 1));
  await tester.pump(const Duration(seconds: 9));
  await tester.pumpAndSettle();
}

/// Bulunursa dokunur ve yerleşmesini bekler.
Future<void> dokun(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f);
  await tester.pumpAndSettle();
  await tester.tap(f);
  await tester.pumpAndSettle();
}

/// Haritada bir yerin pinine dokunur; pin bir kümeyse yaklaşır ya da seçim
/// listesinden seçer. Yer penceresi açılınca döner.
Future<void> yereDokun(WidgetTester tester, String id) async {
  for (var i = 0; i < 5; i++) {
    final dogrudan = find.byKey(ValueKey('pin-$id'));
    final uye = find.byKey(ValueKey('uye-$id'));
    final hedef = dogrudan.evaluate().isNotEmpty ? dogrudan : uye;
    if (hedef.evaluate().isEmpty) fail('$id haritada yok');
    await pineYerAc(tester, hedef);
    if (hedef.evaluate().isEmpty) continue;
    await tester.tap(hedef.first, warnIfMissed: false);
    await tester.pumpAndSettle();
    final secim = find.byKey(ValueKey('secim-$id'));
    if (secim.evaluate().isNotEmpty) {
      await tester.tap(secim);
      await tester.pumpAndSettle();
    }
    if (find.byKey(const ValueKey('panel-gotur')).evaluate().isNotEmpty) {
      return;
    }
  }
  fail('$id için yer penceresi açılmadı');
}

/// Yer penceresini tam ekrana çeker; ayrıntılar aynı pencerede görünür.
Future<void> panelBuyut(WidgetTester tester) async {
  // Fotoğraf listenin başındadır; düğmelere dokunurken kaymış olabilir.
  final liste = find
      .ancestor(
        of: find.byKey(const ValueKey('panel-favori')),
        matching: find.byType(ListView),
      )
      .first;
  await tester.drag(liste, const Offset(0, -1600));
  await tester.pumpAndSettle();
}

/// Açık pencereyi ya da sayfayı geri tuşuyla kapatır.
Future<void> geri(WidgetTester tester) async {
  final NavigatorState n = tester.state(find.byType(Navigator).last);
  n.pop();
  await tester.pumpAndSettle();
}

/// Uzun sayfada öğe görünene kadar kaydırır (liste tembel kuruluyorsa da).
Future<void> kaydir(WidgetTester tester, Finder f) async {
  if (f.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      f,
      300,
      scrollable: find
          .byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          )
          .last,
      maxScrolls: 80,
    );
  }
  await tester.ensureVisible(f);
  await tester.pumpAndSettle();
}

/// Menüyü açar, bölümleri açar ve satıra dokunur.
Future<void> menudenSec(WidgetTester tester, String anahtar) async {
  // Menüden açılan sayfa kapanınca menü kendiliğinden yeniden açılır.
  if (find.byKey(const ValueKey('menu-bolum-kesif')).evaluate().isEmpty) {
    await dokun(tester, find.byKey(const ValueKey('menu')));
  }
  await bolumleriAc(tester);
  await kaydir(tester, find.byKey(ValueKey(anahtar)));
  await dokun(tester, find.byKey(ValueKey(anahtar)));
}

/// Pin başka bir şeyin (alt bant, bildirim şeridi) altında kaldıysa önce
/// bildirimlerin kapanmasını bekler, sonra haritayı kaydırıp pini ortaya alır.
Future<void> pineYerAc(WidgetTester tester, Finder hedef) async {
  bool acik() {
    final r = tester.getRect(hedef.first);
    final sonuc = HitTestResult();
    tester.binding.hitTestInView(sonuc, r.center, tester.view.viewId);
    final kutu = tester.renderObject(hedef.first);
    return sonuc.path.any((e) => e.target == kutu) ||
        sonuc.path.every((e) => e.target is! RenderBox) ||
        _icinde(sonuc, kutu);
  }

  if (acik()) return;
  await tester.pump(const Duration(seconds: 10));
  await tester.pumpAndSettle();
  if (acik()) return;
  final boy = tester.view.physicalSize / tester.view.devicePixelRatio;
  final r = tester.getRect(hedef.first);
  final hedefY = boy.height * 0.42;
  await tester.dragFrom(
    Offset(boy.width / 2, boy.height * 0.38),
    Offset(boy.width / 2 - r.center.dx, hedefY - r.center.dy),
  );
  await tester.pumpAndSettle();
}

bool _icinde(HitTestResult sonuc, RenderObject kutu) {
  for (final e in sonuc.path) {
    final t = e.target;
    if (t is RenderObject) {
      RenderObject? p = t;
      while (p != null) {
        if (identical(p, kutu)) return true;
        p = p.parent;
      }
    }
  }
  return false;
}
