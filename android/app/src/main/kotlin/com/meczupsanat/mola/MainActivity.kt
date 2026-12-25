package com.meczupsanat.mola

import android.content.Intent
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// Dinleme ekran kapalıyken de sürsün diye audio_service'in ortak
// FlutterEngine'ine bağlanan etkinlik (22 Aralık 2026).
class MainActivity : AudioServiceActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Telefonda yüklü bir uygulamayı (ör. KADES) doğrudan açar.
        // Yüklü değilse false döner; Flutter tarafı mağaza sayfasını açar.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "mola/uygulama")
            .setMethodCallHandler { call, result ->
                if (call.method == "ac") {
                    val paket = call.argument<String>("paket")
                    val niyet = paket?.let { packageManager.getLaunchIntentForPackage(it) }
                    if (niyet == null) {
                        result.success(false)
                    } else {
                        niyet.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                        startActivity(niyet)
                        result.success(true)
                    }
                } else {
                    result.notImplemented()
                }
            }
    }
}
