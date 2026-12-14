package com.meowarex.rlmobile.karaoke

import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.util.Log
import androidx.core.app.ServiceCompat
import androidx.core.content.ContextCompat

/**
 * Keeps the Manager's main process alive while [KaraokeModelDownloader] fetches a model. Without it the process
 * is cached and frozen as soon as the Manager leaves the screen, and the download stops mid-file while its
 * notification still says "downloading".
 *
 * The service does no work itself: its foreground notification is the download's progress notification (same
 * id), and it stops, leaving the final "ready"/"failed" notification behind, once no download is running.
 */
class KaraokeModelDownloadService : Service() {
    companion object {
        private const val TAG = "KaraokeDownload"
        private val main = Handler(Looper.getMainLooper())

        @Volatile
        private var instance: KaraokeModelDownloadService? = null

        /** Returns false when Android refuses a foreground start (app in background without an exemption). */
        fun start(context: Context): Boolean = try {
            ContextCompat.startForegroundService(context, Intent(context, KaraokeModelDownloadService::class.java))
            true
        } catch (t: Throwable) {
            // ForegroundServiceStartNotAllowedException (API 31+) is an IllegalStateException
            Log.w(TAG, "Download keep-alive not started: ${t.message}")
            false
        }

        /** Called when a download ends: stops the service once none is left. */
        fun jobsChanged() {
            main.post { instance?.stopIfIdle() }
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        // startForeground is mandatory after startForegroundService, even when the download already ended
        val (id, notification) = KaraokeModelDownloader.foregroundNotification(this)
        try {
            ServiceCompat.startForeground(
                this, id, notification,
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC else 0
            )
        } catch (t: Throwable) {
            Log.w(TAG, "startForeground failed: ${t.message}")
            stopSelf()
            return START_NOT_STICKY
        }
        instance = this
        stopIfIdle()
        return START_NOT_STICKY
    }

    private fun stopIfIdle() {
        if (KaraokeModelDownloader.activeDownloads() > 0) return
        // DETACH keeps the last notification on screen; repost the final ones so they lose the foreground flags
        ServiceCompat.stopForeground(this, ServiceCompat.STOP_FOREGROUND_DETACH)
        KaraokeModelDownloader.repostFinalNotifications(this)
        instance = null
        stopSelf()
    }

    // API 35+: the dataSync time budget ran out. The download keeps going only while the process stays alive.
    override fun onTimeout(startId: Int, fgsType: Int) {
        Log.w(TAG, "dataSync foreground time limit reached")
        instance = null
        stopSelf()
    }

    override fun onDestroy() {
        if (instance === this) instance = null
        super.onDestroy()
    }
}
