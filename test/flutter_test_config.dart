import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mola/durum/calan_hikaye.dart';
import 'package:mola/ekran/sehrin_nabzi_kuresi.dart';

/// Dinlenen hikâye uygulama genelinde tek bir yerde durur; bir testte
/// başlayan dinleme sonraki teste taşınmasın.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  // Küre testte yalnız canlıyken döner (ekran yerleşsin).
  SehrinNabziKuresi.sessizDonus = false;
  setUp(calanHikaye.durdur);
  tearDown(calanHikaye.durdur);
  await testMain();
}
