package com.meczupsanat.mola

import android.app.ActivityManager
import android.app.ApplicationExitInfo
import android.content.Context
import android.content.Intent
import android.os.Build
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// Dinleme ekran kapalıyken de sürsün diye audio_service'in ortak
// FlutterEngine'ine bağlanan etkinlik (22 Aralık 2026).
class MainActivity : AudioServiceActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "mola/uygulama")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    // Telefonda yüklü bir uygulamayı (ör. KADES) doğrudan açar.
                    // Yüklü değilse false döner; Flutter tarafı mağazayı açar.
                    "ac" -> {
                        val paket = call.argument<String>("paket")
                        val niyet = paket?.let { packageManager.getLaunchIntentForPackage(it) }
                        if (niyet == null) {
                            result.success(false)
                        } else {
                            niyet.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                            startActivity(niyet)
                            result.success(true)
                        }
                    }
                    "sistem" -> result.success("Android ${Build.VERSION.RELEASE}")
                    "kapanislar" -> result.success(
                        try {
                            kapanislar()
                        } catch (_: Exception) {
                            emptyList<Map<String, Any>>()
                        },
                    )
                    else -> result.notImplemented()
                }
            }
    }

    // Uygulamanın önceki beklenmedik kapanışları: çökme, donma, bellek
    // yetmemesi. Yalnız neden, an ve donmada ana iş parçacığının kod adları
    // verilir; başka bilgi alınmaz. Android 11'den eskisinde bu kayıt yok.
    private fun kapanislar(): List<Map<String, Any>> {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) return emptyList()
        val yonetici = getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
        return yonetici.getHistoricalProcessExitReasons(null, 0, 10).mapNotNull { k ->
            val neden = when (k.reason) {
                ApplicationExitInfo.REASON_CRASH -> "cokme-java"
                ApplicationExitInfo.REASON_CRASH_NATIVE -> "cokme-yerel"
                ApplicationExitInfo.REASON_ANR -> "donma"
                // Arkadayken belleğin boşaltılması olağandır, sayılmaz.
                ApplicationExitInfo.REASON_LOW_MEMORY ->
                    if (k.importance <= ActivityManager.RunningAppProcessInfo.IMPORTANCE_FOREGROUND) {
                        "bellek"
                    } else {
                        null
                    }
                else -> null
            } ?: return@mapNotNull null
            mapOf(
                "neden" to neden,
                "zaman" to k.timestamp,
                "yer" to if (k.reason == ApplicationExitInfo.REASON_ANR) anaIsParcacigi(k) else "",
            )
        }
    }

    private fun anaIsParcacigi(k: ApplicationExitInfo): String = try {
        k.traceInputStream?.bufferedReader()?.useLines { satirlar ->
            satirlar.dropWhile { !it.startsWith("\"main\"") }
                .drop(1)
                .takeWhile { it.isNotBlank() }
                .map { it.trim() }
                .filter { it.startsWith("at ") || it.startsWith("native:") }
                .take(10)
                .joinToString("\n")
        } ?: ""
    } catch (_: Exception) {
        ""
    }
}
