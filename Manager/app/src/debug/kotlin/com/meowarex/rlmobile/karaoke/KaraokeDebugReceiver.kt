package com.meowarex.rlmobile.karaoke

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.util.Log

/**
 * Debug builds only. Runs the karaoke self-test without the UI and logs the JSON report under tag KaraokeDebug:
 *   adb shell am broadcast -n com.meowarex.rlmobile.qnn/com.meowarex.rlmobile.karaoke.KaraokeDebugReceiver
 * --es download karaoke|instrumental starts the automatic model download instead.
 * Optional extras: --es backend qnn|nnapi|auto, --es denoiseBatch 1|2|auto (written to the override files,
 * applied in a fresh process: the receiver kills its process after reporting).
 */
class KaraokeDebugReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val pending = goAsync()
        val app = context.applicationContext
        // --es download karaoke|instrumental: start the automatic model download (progress notification) and return
        intent.getStringExtra("download")?.let { mode ->
            val started = KaraokeModelDownloader.ensureInstalledAsync(app, mode)
            Log.i(TAG, "Automatic download '$mode' started=$started")
            pending.finish()
            return
        }
        Thread {
            try {
                intent.getStringExtra("backend")?.let { v ->
                    val f = java.io.File(app.filesDir, "karaoke_backend_override")
                    if (v == "auto") f.delete() else f.writeText(v)
                }
                intent.getStringExtra("denoiseBatch")?.let { v ->
                    val f = java.io.File(app.filesDir, "karaoke_denoise_batch")
                    if (v == "auto") f.delete() else f.writeText(v)
                }
                val backend = KaraokeBackend.current(app)
                Log.i(TAG, "Self-test start: ${backend.vendor} ${backend.socModel} -> ${backend.kind}")
                val report = KaraokeLocalServer.runLocalSelfTest(app)
                Log.i(TAG, "REPORT $report")
            } catch (t: Throwable) {
                Log.e(TAG, "Self-test crashed", t)
            } finally {
                pending.finish()
                // Fresh process next time so backend / batch overrides and cached detection reset
                android.os.Process.killProcess(android.os.Process.myPid())
            }
        }.start()
    }

    private companion object {
        const val TAG = "KaraokeDebug"
    }
}
