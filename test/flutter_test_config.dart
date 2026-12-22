import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mola/durum/calan_hikaye.dart';

/// Dinlenen hikâye uygulama genelinde tek bir yerde durur; bir testte
/// başlayan dinleme sonraki teste taşınmasın.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  setUp(calanHikaye.durdur);
  tearDown(calanHikaye.durdur);
  await testMain();
}
