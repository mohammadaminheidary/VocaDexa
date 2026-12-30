package com.vocadexa.vocadexa

import android.Manifest
import android.app.Activity
import android.app.ActivityManager
import android.content.Context
import android.content.pm.PackageManager
import android.media.AudioFormat
import android.media.AudioRecord
import android.media.MediaRecorder
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.atomic.AtomicBoolean

internal class SpeechCaptureChannel(
    private val activity: Activity,
    messenger: BinaryMessenger,
) : EventChannel.StreamHandler {
    private val methods = MethodChannel(messenger, "vocadexa/speech_capture")
    private val events = EventChannel(messenger, "vocadexa/speech_frames")
    private val main = Handler(Looper.getMainLooper())
    private var permissionResult: MethodChannel.Result? = null
    private var capture: Capture? = null

    init {
        events.setStreamHandler(this)
        methods.setMethodCallHandler { call, result ->
            when (call.method) {
                "permission" -> requestPermission(result)
                "stop" -> {
                    val active = capture
                    if (active == null) {
                        result.success(null)
                    } else {
                        active.stopResults.add(result)
                        active.stop()
                    }
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun hasPermission() =
        activity.checkSelfPermission(Manifest.permission.RECORD_AUDIO) == PackageManager.PERMISSION_GRANTED

    private fun isLowMemory(): Boolean {
        val memory = ActivityManager.MemoryInfo()
        (activity.getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager).getMemoryInfo(memory)
        return memory.lowMemory
    }

    private fun requestPermission(result: MethodChannel.Result) {
        when {
            isLowMemory() -> result.error("insufficient_resources", null, null)
            hasPermission() -> result.success(null)
            permissionResult != null -> result.error("unavailable", null, null)
            else -> {
                permissionResult = result
                activity.requestPermissions(arrayOf(Manifest.permission.RECORD_AUDIO), permissionRequest)
            }
        }
    }

    fun onPermissionResult(requestCode: Int, grantResults: IntArray) {
        if (requestCode != permissionRequest) return
        val result = permissionResult ?: return
        permissionResult = null
        if (grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED) {
            result.success(null)
        } else {
            result.error("permission_denied", null, null)
        }
    }

    override fun onListen(arguments: Any?, sink: EventChannel.EventSink) {
        if (!hasPermission()) {
            sink.error("permission_denied", null, null)
            sink.endOfStream()
            return
        }
        if (capture != null) {
            sink.error("unavailable", null, null)
            sink.endOfStream()
            return
        }
        if (isLowMemory()) {
            sink.error("insufficient_resources", null, null)
            sink.endOfStream()
            return
        }
        Capture(sink).also { active ->
            capture = active
            Thread({ read(active) }, "VocaDexaMicrophone").start()
        }
    }

    override fun onCancel(arguments: Any?) {
        capture?.stop()
    }

    fun interrupt() {
        capture?.let {
            it.interrupted = true
            it.stop()
        }
    }

    fun dispose() {
        interrupt()
        permissionResult?.error("interrupted", null, null)
        permissionResult = null
        events.setStreamHandler(null)
        methods.setMethodCallHandler(null)
    }

    private fun read(active: Capture) {
        var recorder: AudioRecord? = null
        var error: String? = null
        try {
            val minimum = AudioRecord.getMinBufferSize(
                sampleRate, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT,
            )
            if (minimum <= 0) {
                error = "unavailable"
                return
            }
            val input = AudioRecord(
                MediaRecorder.AudioSource.VOICE_RECOGNITION,
                sampleRate, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT,
                maxOf(minimum, frameBytes * 2),
            )
            recorder = input
            if (input.state != AudioRecord.STATE_INITIALIZED) {
                error = "unavailable"
                return
            }
            if (!active.running.get()) return
            input.startRecording()
            if (input.recordingState != AudioRecord.RECORDSTATE_RECORDING) {
                error = "unavailable"
                return
            }
            val frame = ByteArray(frameBytes)
            while (active.running.get()) {
                val count = input.read(frame, 0, frame.size, AudioRecord.READ_BLOCKING)
                if (count <= 0) {
                    if (active.running.get()) error = "interrupted"
                    break
                }
                if (!active.running.get()) break
                val bytes = frame.copyOf(count)
                main.post { if (capture === active) active.sink.success(bytes) }
            }
        } catch (_: SecurityException) {
            error = "permission_denied"
        } catch (_: IllegalStateException) {
            error = "unavailable"
        } catch (_: IllegalArgumentException) {
            error = "unavailable"
        } finally {
            recorder?.let { input ->
                try {
                    if (input.recordingState == AudioRecord.RECORDSTATE_RECORDING) input.stop()
                } catch (_: IllegalStateException) {
                    if (active.running.get()) error = "interrupted"
                } finally {
                    input.release()
                }
            }
            main.post {
                capture = null
                val failure = if (active.interrupted) "interrupted" else error
                if (failure != null) active.sink.error(failure, null, null)
                active.sink.endOfStream()
                active.stopResults.forEach { it.success(null) }
            }
        }
    }

    private class Capture(val sink: EventChannel.EventSink) {
        val running = AtomicBoolean(true)
        val stopResults = mutableListOf<MethodChannel.Result>()
        var interrupted = false

        fun stop() {
            running.set(false)
        }
    }

    private companion object {
        const val sampleRate = 16000
        const val frameBytes = 3200
        const val permissionRequest = 4201
    }
}
