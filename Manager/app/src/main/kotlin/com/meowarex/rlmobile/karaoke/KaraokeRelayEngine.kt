package com.meowarex.rlmobile.karaoke

import android.app.ActivityManager
import android.content.Context
import android.os.Binder
import android.os.Build
import android.os.Parcel
import android.os.PowerManager
import android.os.SharedMemory
import android.os.SystemClock
import android.system.OsConstants
import android.util.Log
import java.io.Closeable
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.util.concurrent.Callable
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors
import java.util.concurrent.ScheduledExecutorService
import java.util.concurrent.ScheduledFuture
import java.util.concurrent.TimeUnit

/**
 * Binder relay core for patched TIDAL: parses the IRelay transactions, runs MDX-Net separation and writes stems
 * back into the caller's SharedMemory. [KaraokeRelayService] (process `:karaoke`) serves [binder]; the debug
 * receiver drives the same [binder] in-process to simulate the client end to end.
 *
 * Two separators stay loaded so neither reloads per hop: KARA_2 ("K" = instrumental + backing vocals) and
 * Inst_HQ_3 ("I" = instrumental only, loaded lazily on the first request that needs it, unloaded after
 * [INST_IDLE_UNLOAD_MS] without one). All model runs happen on one thread ("KaraokeNpu"): ORT's QNN EP keeps
 * one HTP power vote per thread and session, so a single thread keeps the votes few and under our control.
 *
 * Heat: the HTP vote follows the hop budget. 2.04 s hops (TX_SEPARATE_STEMS) run at [QnnStemSeparator.PERF_RELAXED],
 * 557 ms hops (old patches) keep [QnnStemSeparator.PERF_LEGACY]; between runs the vote drops to
 * [QnnStemSeparator.PERF_IDLE]. A thermal guard (PowerManager status + headroom) lowers the vote and drops
 * denoise at MODERATE, and also skips the Inst pass at SEVERE.
 */
class KaraokeRelayEngine(context: Context) : Closeable {
    companion object {
        private const val TAG = "KaraokeRelay"
        const val DESCRIPTOR = "radiant.karaoke.IRelay"
        const val TX_GET_STATUS = Binder.FIRST_CALL_TRANSACTION + 0 // 1
        const val TX_SEPARATE_PCM = Binder.FIRST_CALL_TRANSACTION + 1 // 2
        const val TX_UNLOAD = Binder.FIRST_CALL_TRANSACTION + 2 // 3
        const val TX_SEPARATE_HOP = Binder.FIRST_CALL_TRANSACTION + 3 // 4
        const val TX_SEPARATE_STEMS = Binder.FIRST_CALL_TRANSACTION + 4 // 5

        /** Trailing int of the TX_GET_STATUS reply: 2 = TX_SEPARATE_STEMS is available. */
        const val API_VERSION = 2
        const val FLAG_NEED_INST = 1
        const val FLAG_CASCADE_B = 2
        const val MASK_K = 1
        const val MASK_I = 2
        const val MASK_B = 4

        private const val SAMPLE_RATE = 44100.0

        // Real-time guard: if denoised hops keep taking more than 90% of the hop (from the request's outFrames),
        // denoise is switched off until the sessions are unloaded so playback never starves
        private const val BUDGET_FRACTION = 0.9
        private const val SLOW_HOPS_BEFORE_FALLBACK = 3

        /** Hops at least this long run at PERF_RELAXED (burst race-to-idle -> PERF_IDLE); shorter ones keep PERF_LEGACY. */
        private const val RELAXED_MIN_HOP_MS = 1500.0

        private const val INST_IDLE_UNLOAD_MS = 60_000L
        private const val INST_RETRY_AFTER_FAIL_MS = 30_000L
        private const val INST_MIN_AVAIL_MEM_BYTES = 600L * 1024 * 1024
        private const val HEADROOM_POLL_MS = 10_000L

        private fun statusName(s: Int): String = when (s) {
            0 -> "NONE"; 1 -> "LIGHT"; 2 -> "MODERATE"; 3 -> "SEVERE"; 4 -> "CRITICAL"; 5 -> "EMERGENCY"; 6 -> "SHUTDOWN"
            else -> "UNKNOWN($s)"
        }
    }

    private val app = context.applicationContext
    private val kara = QnnStemSeparator()
    private val inst = QnnStemSeparator()

    private val npu: ExecutorService = Executors.newSingleThreadExecutor { r ->
        Thread(r, "KaraokeNpu").apply { isDaemon = true; priority = Thread.MAX_PRIORITY }
    }
    private val loader: ScheduledExecutorService = Executors.newSingleThreadScheduledExecutor { r ->
        Thread(r, "KaraokeLoader").apply { isDaemon = true }
    }

    /** Held for every session creation: two sessions are never created at once (SM8650 ran out of memory). */
    private val createLock = Any()

    @Volatile private var generation = 0
    @Volatile private var instReady = false
    @Volatile private var instLoading = false
    @Volatile private var instFailedAtMs = 0L
    @Volatile private var lastInstUseMs = 0L
    private var idleTask: ScheduledFuture<*>? = null

    // NPU-thread state, reused across hops
    private var inShorts = ShortArray(0)
    private var kOut = ShortArray(0)
    private var iOut = ShortArray(0)
    private var fullInstOut = ShortArray(0)
    private var vShorts = ShortArray(0)
    private var denoiseAutoOff = false
    private var slowDenoiseHops = 0

    @Volatile var lastChunkMs = 0.0
        private set
    @Volatile var lastKMs = 0.0
        private set
    @Volatile var lastIMs = 0.0
        private set
    @Volatile var lastMask = 0
        private set
    @Volatile var lastDenoised = false
        private set
    @Volatile var lastPerfMode: String? = null
        private set
    /** Model calls (HTP inferences) in the last hop, for NPU duty estimates. */
    @Volatile var lastRunCount = 0
        private set
    /** Summed ORT time of the last hop's model calls. */
    @Volatile var lastOrtMs = 0.0
        private set

    // Debug simulation hooks (KaraokeDebugReceiver); never set by the service
    @Volatile var debugPerfMode: String? = null
    @Volatile var debugPostRunMode: String? = null
    /** Denoise every hop, not only quiet ones (worst-case timing). */
    @Volatile var debugForceDenoise = false

    // Thermal guard
    private val powerManager = app.getSystemService(PowerManager::class.java)
    @Volatile private var thermalStatus = 0
    @Volatile private var headroomHot = false
    private var lastHeadroomPollMs = 0L
    private var lastGuardLevel = 0
    private val thermalListener: Any? = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
        PowerManager.OnThermalStatusChangedListener { s ->
            val old = thermalStatus
            thermalStatus = s
            if (s != old) Log.i(TAG, "Thermal status ${statusName(old)} -> ${statusName(s)}")
        }
    } else null

    init {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q && powerManager != null) {
            try {
                thermalStatus = powerManager.currentThermalStatus
                powerManager.addThermalStatusListener(thermalListener as PowerManager.OnThermalStatusChangedListener)
            } catch (t: Throwable) {
                Log.w(TAG, "Thermal listener unavailable: ${t.message}")
            }
        }
    }

    val binder: Binder = object : Binder() {
        override fun onTransact(code: Int, data: Parcel, reply: Parcel?, flags: Int): Boolean {
            when (code) {
                INTERFACE_TRANSACTION -> {
                    reply?.writeString(DESCRIPTOR)
                    return true
                }

                TX_GET_STATUS -> {
                    data.enforceInterface(DESCRIPTOR)
                    val requestedMode = ModelCatalog.normalizeMode(data.readString())
                    val chunkFrames = ModelCatalog.getSpec(requestedMode).let { (it.dimT - 1) * it.hopLength }
                    reply?.apply {
                        writeNoException()
                        writeInt(if (ModelCatalog.isModelInstalled(app, "karaoke")) 1 else 0)
                        writeInt(if (ModelCatalog.isModelInstalled(app, "instrumental")) 1 else 0)
                        writeString(activeProvider())
                        writeDouble(lastChunkMs)
                        writeInt(chunkFrames)
                        writeInt(API_VERSION)
                    }
                    return true
                }

                TX_SEPARATE_PCM -> {
                    data.enforceInterface(DESCRIPTOR)
                    val mode = ModelCatalog.normalizeMode(data.readString())
                    val byteCount = data.readInt()
                    val shm = SharedMemory.CREATOR.createFromParcel(data)
                    handleLegacy(mode, byteCount, 0, -1, shm, reply)
                    return true
                }

                TX_SEPARATE_HOP -> {
                    data.enforceInterface(DESCRIPTOR)
                    val mode = ModelCatalog.normalizeMode(data.readString())
                    val windowBytes = data.readInt()
                    val outStartFrame = data.readInt()
                    val outFrames = data.readInt()
                    val shm = SharedMemory.CREATOR.createFromParcel(data)
                    handleLegacy(mode, windowBytes, outStartFrame, outFrames, shm, reply)
                    return true
                }

                TX_SEPARATE_STEMS -> {
                    data.enforceInterface(DESCRIPTOR)
                    val windowBytes = data.readInt()
                    val outStartFrame = data.readInt()
                    val outFrames = data.readInt()
                    val reqFlags = data.readInt()
                    val shm = SharedMemory.CREATOR.createFromParcel(data)
                    handleStems(windowBytes, outStartFrame, outFrames, reqFlags, shm, reply)
                    return true
                }

                TX_UNLOAD -> {
                    data.enforceInterface(DESCRIPTOR)
                    unloadAll()
                    reply?.writeNoException()
                    return true
                }
            }
            return super.onTransact(code, data, reply, flags)
        }
    }

    fun activeProvider(): String = kara.activeProvider.takeIf { it != "Idle" } ?: inst.activeProvider

    private fun replyError(reply: Parcel?, msg: String) {
        reply?.apply {
            writeNoException()
            writeInt(0)
            writeString(msg)
        }
    }

    /** Missing-model reply, unchanged from older builds: TIDAL's circuit breaker keys on these messages. */
    private fun missingModelMessage(mode: String): String {
        KaraokeModelDownloader.ensureInstalledAsync(app, mode)
        val backend = KaraokeBackend.current(app)
        val pct = KaraokeModelDownloader.progress(mode)
        return when {
            !backend.isSupported -> backend.reason ?: "Unsupported SoC"
            pct != null -> "Downloading $mode model (${(pct * 100).toInt()}%)"
            else -> "Downloading $mode model..."
        }
    }

    /** Runs [block] on the NPU thread and waits for it. */
    private fun <T> onNpu(block: () -> T): T {
        if (Thread.currentThread().name == "KaraokeNpu") return block()
        return npu.submit(Callable { block() }).get()
    }

    private fun ensureSeparatorLoaded(sep: QnnStemSeparator, mode: String, denoise: Boolean): Boolean {
        if (sep.isLoaded && sep.loadedMode == mode) return true
        synchronized(createLock) {
            return sep.ensureLoaded(app, mode, denoise)
        }
    }

    // ---------------------------------------------------------------- thermal

    /** 0 = normal, 1 = MODERATE (low vote, no denoise), 2 = SEVERE (also no Inst pass). */
    private fun thermalGuardLevel(): Int {
        val now = SystemClock.elapsedRealtime()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R && powerManager != null && now - lastHeadroomPollMs >= HEADROOM_POLL_MS) {
            lastHeadroomPollMs = now
            val h = try { powerManager.getThermalHeadroom(10) } catch (_: Throwable) { Float.NaN }
            // Headroom 1.0 = the device forecasts throttling (SEVERE) within 10 s: act as MODERATE before it does
            if (!h.isNaN()) headroomHot = h >= 1.0f
        }
        val s = thermalStatus
        val level = when {
            s >= PowerManager.THERMAL_STATUS_SEVERE -> 2
            s >= PowerManager.THERMAL_STATUS_MODERATE || headroomHot -> 1
            else -> 0
        }
        if (level != lastGuardLevel) {
            val what = when (level) {
                2 -> "SEVERE: ${QnnStemSeparator.PERF_THROTTLED} vote, no denoise, no Inst pass"
                1 -> "MODERATE: ${QnnStemSeparator.PERF_THROTTLED} vote, no denoise"
                else -> "normal"
            }
            Log.w(TAG, "Thermal guard ${lastGuardLevel} -> $level ($what; status=${statusName(s)} headroomHot=$headroomHot)")
            lastGuardLevel = level
        }
        return level
    }

    /** HTP vote for a hop of [budgetMs] at thermal guard [guard]. */
    private fun perfModeFor(budgetMs: Double, guard: Int): String {
        debugPerfMode?.let { return it }
        if (budgetMs < RELAXED_MIN_HOP_MS) return QnnStemSeparator.PERF_LEGACY
        if (guard >= 1) return QnnStemSeparator.PERF_THROTTLED
        return QnnStemSeparator.PERF_RELAXED
    }

    private fun applyPerf(sep: QnnStemSeparator, mode: String) {
        sep.runPerfMode = mode
        sep.postRunPerfMode = debugPostRunMode ?: QnnStemSeparator.PERF_IDLE
    }

    // ---------------------------------------------------------------- Inst lifecycle

    private fun requestInstLoad() {
        if (instReady || instLoading) return
        if (SystemClock.elapsedRealtime() - instFailedAtMs < INST_RETRY_AFTER_FAIL_MS && instFailedAtMs != 0L) return
        instLoading = true
        val gen = generation
        loader.execute {
            try {
                val am = app.getSystemService(ActivityManager::class.java)
                val mi = ActivityManager.MemoryInfo().also { am?.getMemoryInfo(it) }
                if (am != null && (mi.lowMemory || mi.availMem < INST_MIN_AVAIL_MEM_BYTES)) {
                    instFailedAtMs = SystemClock.elapsedRealtime()
                    Log.w(TAG, "Inst session skipped: low memory (avail ${mi.availMem / 1048576} MB, low=${mi.lowMemory}); K only")
                    return@execute
                }
                val t0 = SystemClock.elapsedRealtime()
                var loadedNow = false
                synchronized(createLock) {
                    if (gen != generation) return@execute
                    val ok = inst.ensureLoaded(app, "instrumental", denoise = true)
                    if (ok && gen == generation) {
                        instReady = true
                        lastInstUseMs = SystemClock.elapsedRealtime()
                        loadedNow = true
                    } else if (ok) {
                        inst.close()
                    } else {
                        instFailedAtMs = SystemClock.elapsedRealtime()
                        Log.w(TAG, "Inst session failed: ${inst.lastLoadError}; K only")
                    }
                }
                if (loadedNow) {
                    scheduleInstIdleCheck()
                    Log.i(TAG, "Inst session ready in ${SystemClock.elapsedRealtime() - t0} ms on ${inst.activeProvider} (avail ${mi.availMem / 1048576} MB before load)")
                }
            } catch (t: Throwable) {
                instFailedAtMs = SystemClock.elapsedRealtime()
                Log.e(TAG, "Inst session load crashed: ${t.message}", t)
            } finally {
                instLoading = false
            }
        }
    }

    @Synchronized
    private fun scheduleInstIdleCheck() {
        if (idleTask != null) return
        idleTask = loader.scheduleWithFixedDelay({
            if (instReady && SystemClock.elapsedRealtime() - lastInstUseMs > INST_IDLE_UNLOAD_MS) {
                instReady = false
                npu.execute {
                    synchronized(createLock) {
                        if (!instReady) {
                            inst.close()
                            Log.i(TAG, "Inst session unloaded after ${INST_IDLE_UNLOAD_MS / 1000} s without an Inst request")
                        }
                    }
                }
            }
        }, 10, 10, TimeUnit.SECONDS)
    }

    // ---------------------------------------------------------------- TX_SEPARATE_STEMS

    private fun handleStems(windowBytes: Int, outStartFrame: Int, outFrames: Int, reqFlags: Int, shm: SharedMemory, reply: Parcel?) {
        var mapped: ByteBuffer? = null
        try {
            val chunkFrames = (ModelCatalog.KARAOKE_SPEC.dimT - 1) * ModelCatalog.KARAOKE_SPEC.hopLength
            val frames = windowBytes / 4
            val outBytes = outFrames.toLong() * 4L
            val needBytes = maxOf(windowBytes.toLong(), 2L * outBytes)
            when {
                windowBytes < 4 || (windowBytes and 3) != 0 -> return replyError(reply, "Invalid PCM byteCount=$windowBytes")
                frames > chunkFrames -> return replyError(reply, "Chunk exceeds max frames ($frames)")
                outFrames <= 0 || outStartFrame < 0 || outStartFrame.toLong() + outFrames > frames ->
                    return replyError(reply, "Invalid hop outStart=$outStartFrame outFrames=$outFrames frames=$frames")
                needBytes > shm.size -> return replyError(reply, "SharedMemory too small (${shm.size} < $needBytes)")
            }
            if (!ModelCatalog.isModelInstalled(app, "karaoke")) return replyError(reply, missingModelMessage("karaoke"))

            val buf: ByteBuffer = shm.map(OsConstants.PROT_READ or OsConstants.PROT_WRITE, 0, needBytes.toInt())
            mapped = buf
            val needInst = (reqFlags and FLAG_NEED_INST) != 0
            val cascadeB = (reqFlags and FLAG_CASCADE_B) != 0
            // Inst model missing: start its download and answer with K only
            val instInstalled = needInst && ModelCatalog.isModelInstalled(app, "instrumental")
            if (needInst && !instInstalled) KaraokeModelDownloader.ensureInstalledAsync(app, "instrumental")

            val err: String? = onNpu { runStemsOnNpu(buf, frames, outStartFrame, outFrames, needInst && instInstalled, cascadeB) }
            if (err != null) return replyError(reply, err)
            reply?.apply {
                writeNoException()
                writeInt(1)
                writeString(activeProvider())
                writeDouble(lastChunkMs)
                writeInt(lastMask)
            }
        } catch (t: Throwable) {
            Log.e(TAG, "TX_SEPARATE_STEMS error: ${t.message}", t)
            replyError(reply, t.message ?: "Binder separation error")
        } finally {
            if (mapped != null) try { SharedMemory.unmap(mapped) } catch (_: Throwable) {}
            try { shm.close() } catch (_: Throwable) {}
        }
    }

    /** NPU thread. Returns an error message, or null with the stems written to [buf]. */
    private fun runStemsOnNpu(buf: ByteBuffer, frames: Int, outStart: Int, outFrames: Int, wantInst: Boolean, cascadeB: Boolean): String? {
        val budgetMs = outFrames * 1000.0 / SAMPLE_RATE * BUDGET_FRACTION
        val guard = thermalGuardLevel()
        val denoise = (debugForceDenoise || (guard == 0 && !denoiseAutoOff && KaraokeSettings.isDenoiseEnabled(app)))
        if (!ensureSeparatorLoaded(kara, "karaoke", denoise)) {
            return kara.lastLoadError ?: "Failed loading QNN-HTP session (karaoke)"
        }

        val sampleCount = frames * 2
        val outSamples = outFrames * 2
        if (inShorts.size < sampleCount) inShorts = ShortArray(sampleCount)
        if (kOut.size < outSamples) kOut = ShortArray(outSamples)
        buf.order(ByteOrder.LITTLE_ENDIAN)
        buf.position(0)
        buf.asShortBuffer().get(inShorts, 0, sampleCount)

        val perf = perfModeFor(budgetMs / BUDGET_FRACTION, guard)
        lastPerfMode = perf
        val quietOnly = !debugForceDenoise
        val t0 = System.nanoTime()

        var mask = 0
        var runs = 0
        var ortMs = 0.0
        var denoised = false
        lastKMs = 0.0
        lastIMs = 0.0

        if (wantInst) {
            lastInstUseMs = SystemClock.elapsedRealtime()
            if (guard < 2 && instReady && inst.isLoaded) {
                if (fullInstOut.size < sampleCount) fullInstOut = ShortArray(sampleCount)
                if (vShorts.size < sampleCount) vShorts = ShortArray(sampleCount)
                if (iOut.size < outSamples) iOut = ShortArray(outSamples)

                applyPerf(inst, perf)
                val okI = inst.separateWindow(inShorts, frames, 0, frames, fullInstOut, denoise, quietOnly)
                val tI = System.nanoTime()
                lastIMs = (tI - t0) / 1_000_000.0
                if (okI) {
                    System.arraycopy(fullInstOut, outStart * 2, iOut, 0, outSamples)
                    for (j in 0 until sampleCount) {
                        vShorts[j] = (inShorts[j].toInt() - fullInstOut[j].toInt()).coerceIn(-32768, 32767).toShort()
                    }
                    applyPerf(kara, perf)
                    val okB = kara.separateWindow(vShorts, frames, outStart, outFrames, kOut, denoise, quietOnly)
                    lastKMs = (System.nanoTime() - tI) / 1_000_000.0
                    if (!okB) return "QNN separation failed"
                    runs = inst.lastRunCount + kara.lastRunCount
                    ortMs = (if (inst.lastRunCount > 0) inst.lastOrtMs else 0.0) +
                        (if (kara.lastRunCount > 0) kara.lastOrtMs else 0.0)
                    denoised = denoise && (inst.lastHopDenoised || kara.lastHopDenoised)
                    if (cascadeB) {
                        mask = MASK_I or MASK_B
                    } else {
                        for (j in 0 until outSamples) {
                            kOut[j] = (kOut[j].toInt() + iOut[j].toInt()).coerceIn(-32768, 32767).toShort()
                        }
                        mask = MASK_K or MASK_I
                    }
                } else {
                    Log.w(TAG, "Inst pass failed; unloading Inst session, K only")
                    instReady = false
                    instFailedAtMs = SystemClock.elapsedRealtime()
                    inst.close()
                }
            } else if (guard < 2) {
                requestInstLoad()
            }
        }

        if (mask == 0) {
            val tK0 = System.nanoTime()
            applyPerf(kara, perf)
            val okK = kara.separateWindow(inShorts, frames, outStart, outFrames, kOut, denoise, quietOnly)
            lastKMs = (System.nanoTime() - tK0) / 1_000_000.0
            if (!okK) return "QNN separation failed"
            runs = kara.lastRunCount
            ortMs = if (kara.lastRunCount > 0) kara.lastOrtMs else 0.0
            denoised = denoise && kara.lastHopDenoised
            mask = MASK_K
        }

        val elapsedMs = (System.nanoTime() - t0) / 1_000_000.0
        lastChunkMs = elapsedMs
        lastMask = mask
        lastDenoised = denoised
        lastRunCount = runs
        lastOrtMs = ortMs

        // Stems go out after the window was read: K (or B when MASK_B) at 0, I right after it
        buf.position(0)
        buf.asShortBuffer().put(kOut, 0, outSamples)
        if ((mask and MASK_I) != 0) {
            buf.position(outFrames * 4)
            buf.asShortBuffer().put(iOut, 0, outSamples)
        }

        updateBudgetGuard(elapsedMs, budgetMs, denoised)
        Log.i(TAG, "TX_SEPARATE_STEMS win=$frames hop=$outFrames mask=$mask ms=${"%.1f".format(elapsedMs)} " +
            "k=${"%.1f".format(lastKMs)} (${stageMs(kara)}) i=${"%.1f".format(lastIMs)}${if ((mask and MASK_I) != 0) " (${stageMs(inst)})" else ""} " +
            "perf=$perf denoise=$denoised thermal=$guard prov=${activeProvider()}")
        return null
    }

    private fun stageMs(sep: QnnStemSeparator): String =
        "stft ${"%.0f".format(sep.lastStftMs)} ort ${"%.0f".format(sep.lastOrtMs)} istft ${"%.0f".format(sep.lastIstftMs)}"

    private fun updateBudgetGuard(elapsedMs: Double, budgetMs: Double, denoised: Boolean) {
        if (debugPerfMode != null) return
        if (denoised) {
            slowDenoiseHops = if (elapsedMs > budgetMs) slowDenoiseHops + 1 else 0
            if (slowDenoiseHops >= SLOW_HOPS_BEFORE_FALLBACK && !denoiseAutoOff) {
                denoiseAutoOff = true
                Log.w(TAG, "Denoise off for this session: hops take ${"%.0f".format(elapsedMs)} ms (budget ${"%.0f".format(budgetMs)} ms) on ${activeProvider()}")
            }
        }
    }

    // ---------------------------------------------------------------- TX 2 / 4 (old TIDAL patches)

    private fun handleLegacy(mode: String, byteCount: Int, outStartFrame: Int, requestedOutFrames: Int, shm: SharedMemory, reply: Parcel?) {
        var mapped: ByteBuffer? = null
        try {
            if (byteCount < 4 || (byteCount and 3) != 0 || byteCount > shm.size) {
                return replyError(reply, "Invalid PCM byteCount=$byteCount")
            }
            if (!ModelCatalog.isModelInstalled(app, mode)) return replyError(reply, missingModelMessage(mode))
            val buf: ByteBuffer = shm.map(OsConstants.PROT_READ or OsConstants.PROT_WRITE, 0, byteCount)
            mapped = buf
            val err: String? = onNpu { runLegacyOnNpu(mode, buf, byteCount, outStartFrame, requestedOutFrames) }
            if (err != null) return replyError(reply, err)
            reply?.apply {
                writeNoException()
                writeInt(1)
                writeString(activeProvider())
                writeDouble(lastChunkMs)
            }
        } catch (t: Throwable) {
            Log.e(TAG, "TX_SEPARATE_PCM error: ${t.message}", t)
            replyError(reply, t.message ?: "Binder separation error")
        } finally {
            if (mapped != null) try { SharedMemory.unmap(mapped) } catch (_: Throwable) {}
            try { shm.close() } catch (_: Throwable) {}
        }
    }

    private fun runLegacyOnNpu(mode: String, buf: ByteBuffer, byteCount: Int, outStartFrame: Int, requestedOutFrames: Int): String? {
        val sep = if (mode == "instrumental") inst else kara
        val guard = thermalGuardLevel()
        val denoise = guard == 0 && !denoiseAutoOff && KaraokeSettings.isDenoiseEnabled(app)
        if (!ensureSeparatorLoaded(sep, mode, denoise)) {
            return sep.lastLoadError ?: "Failed loading QNN-HTP session ($mode)"
        }
        if (sep === inst) {
            instReady = true
            lastInstUseMs = SystemClock.elapsedRealtime()
            scheduleInstIdleCheck()
        }
        val sampleCount = byteCount / 2
        val frames = sampleCount / 2
        if (frames > sep.getExactChunkFrames()) return "Chunk exceeds max frames ($frames)"
        val outFrames = if (requestedOutFrames > 0) requestedOutFrames.coerceAtMost(frames) else frames
        val safeOutStart = outStartFrame.coerceIn(0, (frames - outFrames).coerceAtLeast(0))
        val outSamples = outFrames * 2
        if (inShorts.size < sampleCount) inShorts = ShortArray(sampleCount)
        if (kOut.size < outSamples) kOut = ShortArray(outSamples)
        buf.order(ByteOrder.LITTLE_ENDIAN)
        buf.position(0)
        buf.asShortBuffer().get(inShorts, 0, sampleCount)

        val budgetMs = outFrames * 1000.0 / SAMPLE_RATE * BUDGET_FRACTION
        val perf = perfModeFor(budgetMs / BUDGET_FRACTION, guard)
        lastPerfMode = perf
        applyPerf(sep, perf)
        val t0 = System.nanoTime()
        val ok = sep.separateWindow(inShorts, frames, safeOutStart, outFrames, kOut, denoise)
        val elapsedMs = (System.nanoTime() - t0) / 1_000_000.0
        lastChunkMs = elapsedMs
        lastKMs = elapsedMs
        lastIMs = 0.0
        lastRunCount = sep.lastRunCount
        lastOrtMs = if (sep.lastRunCount > 0) sep.lastOrtMs else 0.0
        val denoised = denoise && sep.lastHopDenoised
        lastDenoised = denoised
        if (requestedOutFrames > 0) updateBudgetGuard(elapsedMs, budgetMs, denoised)
        if (!ok) return "QNN separation failed"

        val tagOp = if (requestedOutFrames > 0) "TX_SEPARATE_HOP" else "TX_SEPARATE_PCM"
        Log.i(TAG, "$tagOp mode=$mode win=$frames hop=$outFrames ms=${"%.1f".format(elapsedMs)} perf=$perf prov=${sep.activeProvider} denoise=$denoised")
        buf.position(0)
        buf.asShortBuffer().put(kOut, 0, outSamples)
        return null
    }

    // ---------------------------------------------------------------- lifecycle

    /** Frees both sessions and the hop buffers (TIDAL unbound or karaoke switched off). */
    fun unloadAll() {
        generation++
        instReady = false
        try {
            onNpu {
                synchronized(createLock) {
                    kara.close()
                    inst.close()
                }
                inShorts = ShortArray(0)
                kOut = ShortArray(0)
                iOut = ShortArray(0)
                fullInstOut = ShortArray(0)
                vShorts = ShortArray(0)
                denoiseAutoOff = false
                slowDenoiseHops = 0
            }
        } catch (t: Throwable) {
            Log.w(TAG, "Unload failed: ${t.message}")
        }
        synchronized(this) {
            idleTask?.cancel(false)
            idleTask = null
        }
        System.gc()
        Log.i(TAG, "Unloaded Karaoke HTP NPU sessions and freed buffers")
    }

    override fun close() {
        unloadAll()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q && powerManager != null && thermalListener != null) {
            try {
                powerManager.removeThermalStatusListener(thermalListener as PowerManager.OnThermalStatusChangedListener)
            } catch (_: Throwable) {}
        }
        npu.shutdown()
        loader.shutdownNow()
    }
}
