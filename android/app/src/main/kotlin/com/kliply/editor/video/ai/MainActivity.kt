package com.kliply.editor.video.ai

import android.app.ActivityManager
import android.content.Context
import android.os.Environment
import android.os.StatFs
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import kotlin.math.ceil

class MainActivity : FlutterActivity() {
    companion object {
        private const val DEVICE_SPECS_CHANNEL =
            "com.kliply.editor.video.ai/device_specs"
        private const val BYTES_PER_GB = 1024.0 * 1024.0 * 1024.0
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            DEVICE_SPECS_CHANNEL
        ).setMethodCallHandler { call, result ->
            if (call.method == "getRamAndRom") {
                try {
                    val activityManager =
                        getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
                    val memoryInfo = ActivityManager.MemoryInfo()
                    activityManager.getMemoryInfo(memoryInfo)
                    val ramGb = ceil(memoryInfo.totalMem / BYTES_PER_GB).toInt()

                    val statFs = StatFs(Environment.getDataDirectory().path)
                    val romGb = ceil(statFs.totalBytes / BYTES_PER_GB).toInt()

                    result.success(
                        mapOf(
                            "ram" to ramGb.toString(),
                            "rom" to romGb.toString()
                        )
                    )
                } catch (e: Exception) {
                    result.error("DEVICE_SPECS_ERROR", e.message, null)
                }
            } else {
                result.notImplemented()
            }
        }
    }
}
