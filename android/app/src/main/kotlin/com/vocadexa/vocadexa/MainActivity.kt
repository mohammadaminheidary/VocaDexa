package com.vocadexa.vocadexa

import android.content.pm.ApplicationInfo
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    private var pronunciation: PronunciationChannel? = null
    private var speechCapture: SpeechCaptureChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        pronunciation = PronunciationChannel(this, flutterEngine.dartExecutor.binaryMessenger)
        if (applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE != 0) {
            speechCapture = SpeechCaptureChannel(this, flutterEngine.dartExecutor.binaryMessenger)
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        speechCapture?.onPermissionResult(requestCode, grantResults)
    }

    override fun onStop() {
        speechCapture?.interrupt()
        super.onStop()
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        speechCapture?.dispose()
        speechCapture = null
        pronunciation?.dispose()
        pronunciation = null
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
