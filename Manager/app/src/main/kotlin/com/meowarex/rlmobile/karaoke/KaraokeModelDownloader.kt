package com.meowarex.rlmobile.karaoke

import android.annotation.SuppressLint
import android.app.Application
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.Context
import android.os.Build
import android.util.Log
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import java.io.File
import java.io.RandomAccessFile
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.Executors
import java.util.concurrent.atomic.AtomicInteger

/**
 * Downloads the karaoke model this phone needs and shows it as a progress notification.
 *
 * The format follows the SoC ([KaraokeBackend]): QNN A16W16 for Snapdragon, original FP32 for NNAPI
 * (Exynos / Tensor); unsupported SoCs download nothing. Used by the Manager UI, the local server and the
 * `:karaoke` relay, which starts it on its own when patched TIDAL asks for a model that is missing. A file lock
 * keeps the two processes from fetching the same file at once. In the main process a dataSync foreground
 * service ([KaraokeModelDownloadService]) keeps the download alive off-screen; the `:karaoke` process is kept
 * alive by TIDAL's binding.
 */
object KaraokeModelDownloader {
    private const val TAG = "KaraokeDownload"
    private const val CHANNEL_ID = "karaoke_model_downloads"
    private const val UPDATE_INTERVAL_MS = 500L // Android drops notification updates faster than ~5/s

    private val pool = Executors.newSingleThreadExecutor { r -> Thread(r, "KaraokeModelDownload").apply { isDaemon = true } }
    private val progressByMode = ConcurrentHashMap<String, Float>()
    private val active = AtomicInteger()
    private val finals = ConcurrentHashMap<Int, Notification>()
    @Volatile private var foreground: Pair<Int, Notification>? = null

    fun activeDownloads(): Int = active.get()

    /** The notification the keep-alive service shows: the latest download's progress, or a placeholder. */
    internal fun foregroundNotification(context: Context): Pair<Int, Notification> {
        ensureChannel(context)
        return foreground ?: (4200 to builder(context)
            .setSmallIcon(android.R.drawable.stat_sys_download)
            .setContentTitle("Karaoke model download")
            .build())
    }

    /** After the keep-alive service detaches, show the final states again without the foreground flags. */
    internal fun repostFinalNotifications(context: Context) {
        val nm = NotificationManagerCompat.from(context)
        for ((id, n) in finals) {
            try {
                if (nm.areNotificationsEnabled()) nm.notify(id, n)
            } catch (_: SecurityException) {
            }
        }
        finals.clear()
    }

    private fun isMainProcess(context: Context): Boolean {
        val name = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            Application.getProcessName()
        } else {
            runCatching { File("/proc/self/cmdline").readText().trimEnd('\u0000') }.getOrNull()
        }
        return name == null || name == context.packageName
    }

    /** Download progress (0..1) of [mode] in this process, or null when not downloading here. */
    fun progress(mode: String): Float? = progressByMode[ModelCatalog.normalizeMode(mode)]

    /**
     * Starts a background download when [mode]'s model is missing. Returns false when nothing was started:
     * already installed, already downloading, or the SoC is unsupported.
     */
    fun ensureInstalledAsync(context: Context, mode: String): Boolean {
        val app = context.applicationContext
        val normalized = ModelCatalog.normalizeMode(mode)
        if (!KaraokeBackend.current(app).isSupported) return false
        if (ModelCatalog.isModelInstalled(app, normalized)) return false
        if (progressByMode.putIfAbsent(normalized, 0f) != null) return false
        pool.execute {
            try {
                downloadWithNotification(app, normalized) {}
            } catch (t: Throwable) {
                Log.w(TAG, "Automatic download failed ($normalized): ${t.message}")
            } finally {
                progressByMode.remove(normalized)
            }
        }
        return true
    }

    /** Blocking download with a progress notification. Throws on failure (after showing it). */
    fun downloadWithNotification(context: Context, mode: String, onProgress: (Float) -> Unit): File {
        val app = context.applicationContext
        val normalized = ModelCatalog.normalizeMode(mode)
        val backend = KaraokeBackend.current(app)
        val name = if (normalized == "instrumental") "Instrumental" else "Karaoke"
        val notifId = if (normalized == "instrumental") 4202 else 4201
        val format = ModelCatalog.modelFormatLabel(app)

        val lockDir = ModelCatalog.getAppModelsDir(app).apply { mkdirs() }
        RandomAccessFile(File(lockDir, ".$normalized.download.lock"), "rw").use { raf ->
            val lock = raf.channel.tryLock()
            if (lock == null) {
                // The other process is already downloading this model: wait for it instead of fetching twice
                raf.channel.lock().release()
                return ModelCatalog.resolveModelFile(app, normalized)
            }
            lock.use {
                ensureChannel(app)
                var lastUpdate = 0L
                val initial = builder(app)
                    .setSmallIcon(android.R.drawable.stat_sys_download)
                    .setContentTitle("Downloading $name AI model")
                    .setContentText("${backend.kind.label} · $format · starting...")
                    .setProgress(100, 0, true)
                    .setOngoing(true)
                    .build()
                finals.remove(notifId)
                notify(app, notifId, initial)
                active.incrementAndGet()
                foreground = notifId to initial
                if (isMainProcess(app)) KaraokeModelDownloadService.start(app)
                try {
                    val file = ModelCatalog.downloadModel(app, normalized, { p ->
                        progressByMode[normalized] = p
                        onProgress(p)
                    }) { read, total ->
                        val now = System.currentTimeMillis()
                        if (now - lastUpdate >= UPDATE_INTERVAL_MS && total > 0) {
                            lastUpdate = now
                            val pct = (read * 100 / total).toInt()
                            notify(app, notifId, builder(app)
                                .setSmallIcon(android.R.drawable.stat_sys_download)
                                .setContentTitle("Downloading $name AI model")
                                .setContentText("${backend.kind.label} · ${mb(read)} of ${mb(total)} MB")
                                .setSubText("$pct%")
                                .setProgress(100, pct, false)
                                .setOngoing(true))
                        }
                    }
                    postFinal(app, notifId, builder(app)
                        .setSmallIcon(android.R.drawable.stat_sys_download_done)
                        .setContentTitle("$name AI model ready")
                        .setContentText("${backend.kind.label} · ${mb(file.length())} MB · karaoke is ready to use")
                        .setAutoCancel(true)
                        .setTimeoutAfter(10_000))
                    return file
                } catch (t: Throwable) {
                    postFinal(app, notifId, builder(app)
                        .setSmallIcon(android.R.drawable.stat_notify_error)
                        .setContentTitle("$name model download failed")
                        .setContentText(t.message ?: "Check your connection and try again in the Manager")
                        .setAutoCancel(true))
                    throw t
                } finally {
                    active.decrementAndGet()
                    KaraokeModelDownloadService.jobsChanged()
                }
            }
        }
    }

    private fun postFinal(context: Context, id: Int, builder: NotificationCompat.Builder) {
        val n = builder.build()
        finals[id] = n
        notify(context, id, n)
    }

    private fun mb(bytes: Long): String = "%.1f".format(bytes / 1048576.0)

    private fun builder(context: Context) = NotificationCompat.Builder(context, CHANNEL_ID)
        .setCategory(NotificationCompat.CATEGORY_PROGRESS)
        .setPriority(NotificationCompat.PRIORITY_LOW)
        .setOnlyAlertOnce(true)
        .setSilent(true)

    private fun ensureChannel(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val nm = context.getSystemService(NotificationManager::class.java) ?: return
        if (nm.getNotificationChannel(CHANNEL_ID) != null) return
        nm.createNotificationChannel(
            NotificationChannel(CHANNEL_ID, "Karaoke model downloads", NotificationManager.IMPORTANCE_LOW).apply {
                description = "Progress of the one-time AI model download for karaoke"
                setShowBadge(false)
            }
        )
    }

    @SuppressLint("MissingPermission") // checked: notifications may be off; the download still runs
    private fun notify(context: Context, id: Int, builder: NotificationCompat.Builder) = notify(context, id, builder.build())

    @SuppressLint("MissingPermission") // checked: notifications may be off; the download still runs
    private fun notify(context: Context, id: Int, notification: Notification) {
        try {
            val nm = NotificationManagerCompat.from(context)
            if (nm.areNotificationsEnabled()) nm.notify(id, notification)
        } catch (t: SecurityException) {
            Log.w(TAG, "Notification blocked: ${t.message}")
        }
    }
}
