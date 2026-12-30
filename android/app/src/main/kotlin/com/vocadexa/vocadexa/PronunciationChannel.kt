package com.vocadexa.vocadexa

import android.app.Activity
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.util.Locale
import java.util.UUID

internal class PronunciationChannel(
    private val activity: Activity,
    messenger: BinaryMessenger,
) {
    private val channel = MethodChannel(messenger, "vocadexa/pronunciation")
    private var engine: TextToSpeech? = null
    private var initialization: MethodChannel.Result? = null
    private var ready = false
    private var pending: Pair<String, MethodChannel.Result>? = null

    init {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "prepare" -> prepare(result)
                "speak" -> speak(call.arguments as? String, result)
                "stop" -> {
                    stop()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun prepare(result: MethodChannel.Result) {
        if (ready) {
            result.success(null)
            return
        }
        if (initialization != null) {
            result.error("busy", null, null)
            return
        }
        initialization = result
        engine = TextToSpeech(activity.applicationContext) { status ->
            activity.window.decorView.post { finishPreparation(status) }
        }
    }

    private fun finishPreparation(status: Int) {
        val result = initialization ?: return
        initialization = null
        val tts = engine
        val voice = if (status == TextToSpeech.SUCCESS) {
            tts?.voices?.firstOrNull {
                it.locale == Locale.US && !it.isNetworkConnectionRequired &&
                    "notInstalled" !in it.features.orEmpty()
            }
        } else {
            null
        }
        if (tts == null || voice == null || tts.setVoice(voice) != TextToSpeech.SUCCESS) {
            tts?.shutdown()
            engine = null
            result.error("voice_unavailable", null, null)
            return
        }

        tts.setOnUtteranceProgressListener(object : UtteranceProgressListener() {
            override fun onStart(id: String) = Unit
            override fun onDone(id: String) = finish(id, false)
            @Suppress("DEPRECATION")
            override fun onError(id: String) = finish(id, true)
            override fun onStop(id: String, interrupted: Boolean) = finish(id, true)
        })
        ready = true
        result.success(null)
    }

    private fun speak(text: String?, result: MethodChannel.Result) {
        val tts = engine
        if (!ready || tts == null || pending != null || text.isNullOrBlank() ||
            text.length > TextToSpeech.getMaxSpeechInputLength()) {
            result.error("playback_failed", null, null)
            return
        }
        val id = UUID.randomUUID().toString()
        pending = id to result
        if (tts.speak(text, TextToSpeech.QUEUE_FLUSH, null, id) != TextToSpeech.SUCCESS) {
            finish(id, true)
        }
    }

    private fun finish(id: String, failed: Boolean) {
        activity.runOnUiThread {
            val (activeId, result) = pending ?: return@runOnUiThread
            if (id != activeId) return@runOnUiThread
            pending = null
            if (failed) result.error("playback_failed", null, null) else result.success(null)
        }
    }

    private fun stop() {
        val result = pending?.second
        pending = null
        engine?.stop()
        result?.success(null)
    }

    fun dispose() {
        stop()
        initialization?.error("voice_unavailable", null, null)
        initialization = null
        channel.setMethodCallHandler(null)
        engine?.shutdown()
        engine = null
        ready = false
    }
}
