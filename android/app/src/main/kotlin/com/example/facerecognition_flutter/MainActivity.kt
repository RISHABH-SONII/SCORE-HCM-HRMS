package com.scorehcm.sharp

import io.flutter.embedding.android.FlutterActivity
import android.os.Bundle
import android.provider.Settings
import android.util.Log
import androidx.annotation.NonNull
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.scorehcm.sharp/device_id"
    private val TAG = "DEVICE_ID"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "getAndroidId" -> {
                    try {
                        val androidId = getAndroidDeviceId()
                        Log.d(TAG, "Android ID: $androidId")
                        result.success(androidId)
                    } catch (e: Exception) {
                        Log.e(TAG, "Error getting Android ID", e)
                        result.error("UNAVAILABLE", "Android ID not available", null)
                    }
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    private fun getAndroidDeviceId(): String {
        return Settings.Secure.getString(contentResolver, Settings.Secure.ANDROID_ID) ?: "unknown_android_id"
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val androidId = getAndroidDeviceId()
        Log.d(TAG, "Android ID: $androidId")
    }
}