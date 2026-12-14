package com.meowarex.rlmobile.karaoke

import android.content.Context
import android.util.Log
import ai.onnxruntime.OnnxTensor
import ai.onnxruntime.OrtEnvironment
import ai.onnxruntime.OrtSession
import ai.onnxruntime.providers.NNAPIFlags
import org.json.JSONArray
import org.json.JSONObject
import java.io.Closeable
import java.io.File
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.nio.FloatBuffer
import java.util.EnumSet
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors
import kotlin.math.PI
import kotlin.math.abs
import kotlin.math.cos
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt
import kotlin.math.sin
import kotlin.math.sqrt
import kotlin.random.Random

/**
 * On-device MDX-NET stem separator. The backend follows the SoC (see [KaraokeBackend]): QNN on the Hexagon HTP NPU
 * for Snapdragon, NNAPI for Exynos / Tensor. Shares the exact STFT/iSTFT and zero-per-chunk buffer design of the
 * PC karaoke-engine, including its UVR-style denoise: stem = (f(x) - f(-x)) / 2 cancels the model's hiss floor.
 */
class QnnStemSeparator : Closeable {
    /** Per-channel FFT state: L runs on the caller, R on [rightChannelExecutor], so STFT and iSTFT take half the time. */
    private class ChannelDsp(nFft: Int) {
        val fft = MixedRadixFft(nFft)
        val winFrame = FloatArray(nFft)
        val re = FloatArray(nFft)
        val im = FloatArray(nFft)
        val ifftRe = FloatArray(nFft)
        val ifftIm = FloatArray(nFft)
        val ifftTime = FloatArray(nFft)
    }

    companion object {
        private const val TAG = "KaraokeQNN"
        private const val INV_32768 = 1f / 32768f

        // Denoise batch per backend, from on-device timing (see runSelfTest "denoise" entries).
        // QNN: the A16W16 models have a fixed batch of 1 (SM8735: f(x) + f(-x) as two calls, ~145 ms each).
        private const val QNN_DENOISE_BATCH = 1
        private const val NNAPI_DENOISE_BATCH = 1

        /**
         * The model hiss sits near -70 dBFS: masked under loud music, audible only in quiet passages. Denoise runs
         * on hops whose input is quieter than this, so loud hops keep the single-pass cost.
         */
        private const val QUIET_DENOISE_DBFS = -35.0

        /**
         * HTP power votes (ORT QNN `htp_performance_mode` names). The vote is set per run through the run options
         * `qnn.htp_perf_mode` / `qnn.htp_perf_mode_post_run`, so it can follow the hop budget without a session
         * rebuild. Values measured on SM8735, see [KaraokeRelayEngine].
         */
        const val PERF_LEGACY = "sustained_high_performance" // 557 ms hops (old TIDAL patches): unchanged speed
        const val PERF_RELAXED = "low_power_saver" // 2.04 s hops: lowest vote that keeps K+I+denoise well inside the hop
        const val PERF_THROTTLED = "extreme_power_saver" // thermal status MODERATE or worse
        const val PERF_IDLE = "low_power_saver" // vote left between runs so the HTP clocks drop while waiting
        /** Session-level default, only used by a run without run options. */
        private const val SESSION_PERF_MODE = PERF_LEGACY

        /** Debug override: `echo 2 > files/karaoke_denoise_batch` (1 or 2) to time the other layout. */
        private const val DENOISE_BATCH_OVERRIDE_FILE = "karaoke_denoise_batch"

        internal fun detectHtpArch(socModel: String): String? {
            val s = socModel.trim().uppercase()
            return when {
                s.startsWith("SM8850") || s.startsWith("SM8845") || s.startsWith("QCS8850") -> "81"
                s.startsWith("SM8750") || s.startsWith("QCS8750") -> "79"
                s.startsWith("SM8650") || s.startsWith("SM8635") || s.startsWith("QCS8650") -> "75"
                s.startsWith("SM8550") || s.startsWith("SM8735") || s.startsWith("SM8535") ||
                    s.startsWith("SM7675") || s.startsWith("QCS8550") -> "73"
                s.startsWith("SM8450") || s.startsWith("SM8475") -> "69"
                s.startsWith("SM8350") -> "68"
                else -> null
            }
        }
    }

    private val lock = Any()
    private var env: OrtEnvironment? = null
    private var session: OrtSession? = null
    private var activeSpec: MdxModelSpec? = null

    @Volatile
    var activeProvider: String = "Idle"
        private set

    @Volatile
    var lastLoadError: String? = null
        private set

    @Volatile
    var loadedMode: String = ""
        private set

    /** Whether the last separateWindow call actually ran the denoise pass. */
    @Volatile
    var lastHopDenoised: Boolean = false
        private set

    /** Session batch: 2 runs f(x) and f(-x) in one call for denoise; 1 runs them as two calls. */
    @Volatile
    var loadedBatch: Int = 1
        private set

    @Volatile
    var lastStftMs: Double = 0.0
        private set

    @Volatile
    var lastOrtMs: Double = 0.0
        private set

    @Volatile
    var lastIstftMs: Double = 0.0
        private set

    private var dspL: ChannelDsp? = null
    private var dspR: ChannelDsp? = null
    private var rightChannelExecutor: ExecutorService? = null
    private var window = FloatArray(0)
    private var padL = FloatArray(0)
    private var padR = FloatArray(0)
    private var olaOutL = FloatArray(0)
    private var olaOutR = FloatArray(0)
    private var olaInvNorm = FloatArray(0)

    private var inputFloatBuffer: FloatBuffer? = null
    private var outputFloatBuffer: FloatBuffer? = null

    // I/O tensors are created once per session over the direct buffers above and reused for every run; the output
    // is pinned so ORT writes into [outputFloatBuffer] instead of returning a fresh 8-12 MB copy per call
    private var inputTensor: OnnxTensor? = null
    private var outputTensor: OnnxTensor? = null
    private var inputMap: Map<String, OnnxTensor> = emptyMap()
    private var pinnedOutputs: Map<String, OnnxTensor> = emptyMap()
    private var pinOutputs = true

    private var isQnnSession = false
    private var runOptions: OrtSession.RunOptions? = null
    private var runOptionsKey: String? = null

    /** HTP vote while this separator runs (`qnn.htp_perf_mode`); null leaves the session default. QNN only. */
    @Volatile
    var runPerfMode: String? = PERF_LEGACY

    /** HTP vote left after each run (`qnn.htp_perf_mode_post_run`); null keeps the run vote. QNN only. */
    @Volatile
    var postRunPerfMode: String? = PERF_IDLE

    /** Model calls in the last separateWindow (0 for a silent hop, 2 when denoised). */
    @Volatile
    var lastRunCount: Int = 0
        private set
    private var inputScratch = FloatArray(0)
    private var outputScratch = FloatArray(0)
    private var denoiseFxScratch = FloatArray(0) // f(x) while a batch-1 session runs f(-x)
    private var zeroBiasScratch = FloatArray(0)
    private var inputName = "input"
    private var outputName = "output"

    val isLoaded: Boolean
        get() = synchronized(lock) { session != null }

    fun getExactChunkFrames(): Int = synchronized(lock) {
        val spec = activeSpec ?: ModelCatalog.KARAOKE_SPEC
        (spec.dimT - 1) * spec.hopLength
    }

    fun ensureLoaded(context: Context, mode: String, denoise: Boolean = false): Boolean {
        val normalized = ModelCatalog.normalizeMode(mode)
        val backend = KaraokeBackend.current(context)
        // Batch is fixed per backend (not per call) so switching denoise on/off, or the real-time guard turning it
        // off, never forces a session rebuild mid-playback
        val batch = batchForDenoise(context, backend.kind)
        synchronized(lock) {
            if (session != null && loadedMode == normalized && loadedBatch == batch) {
                lastLoadError = null
                return true
            }
            lastLoadError = null
            if (!backend.isSupported) {
                lastLoadError = backend.reason ?: "Unsupported SoC"
                Log.w(TAG, "${lastLoadError} (${backend.vendor} ${backend.socModel})")
                return false
            }
            val modelFile = ModelCatalog.resolveModelFile(context, normalized)
            if (!modelFile.exists() || modelFile.length() <= 1_000_000L) {
                val msg = if (ModelCatalog.hasLegacyFp32Model(context, normalized)) {
                    "Outdated FP32 model — re-download QNN A16W16 in Manager"
                } else {
                    "Model not installed ($normalized)"
                }
                lastLoadError = msg
                Log.w(TAG, "$msg: ${modelFile.absolutePath}")
                return false
            }
            if (!ModelCatalog.isUsableModelFile(context, modelFile)) {
                val msg = "Unquantized FP32 model (${modelFile.length() / (1024 * 1024)} MB) is unsupported on-device — re-download QNN A16W16 in Manager"
                lastLoadError = msg
                Log.w(TAG, "$msg: ${modelFile.absolutePath}")
                return false
            }

            val spec = ModelCatalog.getSpec(normalized)
            val ortEnv = env ?: OrtEnvironment.getEnvironment("KaraokeQNN").also { env = it }
            // Old session goes first: two MDX sessions at once ran SM8650 out of memory
            closeSessionLocked()
            activeSpec = null
            loadedMode = ""
            activeProvider = "Idle"
            val created = (if (backend.kind == KaraokeBackendKind.NNAPI) {
                createNnapiSession(ortEnv, modelFile, batch)
            } else {
                createSessionWithProviderFallback(context, ortEnv, modelFile, spec, batch)
            }) ?: return false

            session = created.first
            activeProvider = created.second
            activeSpec = spec
            loadedMode = normalized
            loadedBatch = batch

            inputName = session!!.inputNames.firstOrNull() ?: "input"
            outputName = session!!.outputNames.firstOrNull() ?: "output"

            isQnnSession = backend.kind == KaraokeBackendKind.QNN_HTP
            allocateWorkspaceLocked(spec)
            if (!createIoTensorsLocked(ortEnv, spec)) {
                closeSessionLocked()
                activeProvider = "Idle"
                activeSpec = null
                loadedMode = ""
                lastLoadError = "Failed allocating tensors for '${spec.mode}'"
                return false
            }
            calibrateZeroBiasLocked(
                created.first, spec,
                isLegacyA16W8 = backend.kind == KaraokeBackendKind.QNN_HTP && modelFile.length() < 20_000_000L
            )
            Log.i(TAG, "Loaded MDX-NET '${spec.mode}' (${modelFile.length() / (1024 * 1024)} MB) on $activeProvider (${backend.vendor} ${backend.socModel}, shape=[$batch,4,${spec.dimF},${spec.dimT}], n_fft=${spec.nFft})")
            return true
        }
    }

    private fun batchForDenoise(context: Context, kind: KaraokeBackendKind): Int {
        val override = try {
            File(context.filesDir, DENOISE_BATCH_OVERRIDE_FILE).takeIf { it.exists() }?.readText()?.trim()?.toIntOrNull()
        } catch (_: Throwable) {
            null
        }
        // The QNN A16W16 QDQ models are exported with batch fixed at 1, so only NNAPI (FP32, dynamic batch) can use 2
        if ((override == 1 || override == 2) && kind == KaraokeBackendKind.NNAPI) return override
        return when (kind) {
            KaraokeBackendKind.QNN_HTP -> QNN_DENOISE_BATCH
            KaraokeBackendKind.NNAPI -> NNAPI_DENOISE_BATCH
            KaraokeBackendKind.UNSUPPORTED -> 1
        }
    }

    /**
     * NNAPI (Samsung Exynos NPU, Google Tensor TPU): FP32 model, FP16 compute inside the driver. CPU_DISABLED keeps
     * NNAPI's slow reference CPU device out; ops the NPU driver rejects run on ORT's own CPU EP.
     */
    private fun createNnapiSession(ortEnv: OrtEnvironment, modelFile: File, batch: Int): Pair<OrtSession, String>? {
        return try {
            OrtSession.SessionOptions().use { opts ->
                opts.setOptimizationLevel(OrtSession.SessionOptions.OptLevel.ALL_OPT)
                // NNAPI needs fully static shapes
                opts.setSymbolicDimensionValue("batch_size", batch.toLong())
                opts.addNnapi(EnumSet.of(NNAPIFlags.USE_FP16, NNAPIFlags.CPU_DISABLED))
                ortEnv.createSession(modelFile.absolutePath, opts) to "NNAPI-FP16"
            }
        } catch (t: Throwable) {
            lastLoadError = "NNAPI init failed on ${KaraokeBackend.socModel()}: ${t.message ?: t.javaClass.simpleName}"
            Log.e(TAG, lastLoadError!!, t)
            null
        }
    }

    private fun createSessionWithProviderFallback(
        context: Context,
        ortEnv: OrtEnvironment,
        modelFile: File,
        spec: MdxModelSpec,
        batch: Int
    ): Pair<OrtSession, String>? {
        val nativeDir = context.applicationInfo.nativeLibraryDir
        val dspLibPath = "$nativeDir;/vendor/dsp/cdsp;/vendor/lib/rfsa/adsp;/vendor/lib64/rfsa/adsp;/system/vendor/lib/rfsa/adsp;/system/lib/rfsa/adsp;/dsp"
        for (envVar in listOf("ADSP_LIBRARY_PATH", "CDSP_LIBRARY_PATH")) {
            try {
                android.system.Os.setenv(envVar, dspLibPath, true)
            } catch (t: Throwable) {
                Log.w(TAG, "Failed setting $envVar: ${t.message}")
            }
        }

        var lastErr: String? = null

        fun tryCreateQnnSession(
            label: String,
            path: String,
            qnnOpts: Map<String, String>,
            strict: Boolean,
            ctxOutFile: File? = null
        ): Pair<OrtSession, String>? {
            return try {
                OrtSession.SessionOptions().use { opts ->
                    opts.setOptimizationLevel(OrtSession.SessionOptions.OptLevel.ALL_OPT)
                    opts.setSymbolicDimensionValue("batch_size", batch.toLong())
                    if (strict) {
                        opts.addConfigEntry("session.disable_cpu_ep_fallback", "1")
                    }
                    if (ctxOutFile != null) {
                        if (ctxOutFile.exists()) ctxOutFile.delete()
                        opts.addConfigEntry("ep.context_enable", "1")
                        opts.addConfigEntry("ep.context_embed_mode", "1")
                        opts.addConfigEntry("ep.context_file_path", ctxOutFile.absolutePath)
                    }
                    opts.addQnn(qnnOpts)
                    val s = ortEnv.createSession(path, opts)
                    s to label
                }
            } catch (t: Throwable) {
                lastErr = t.message ?: t.javaClass.simpleName
                Log.w(TAG, "$label init failed ($qnnOpts): $lastErr")
                if (ctxOutFile != null && ctxOutFile.exists() && ctxOutFile.length() < 100_000L) {
                    ctxOutFile.delete()
                }
                null
            }
        }

        val qdqHtpAutoOpts = mapOf(
            "backend_type" to "htp",
            "htp_performance_mode" to SESSION_PERF_MODE,
            "htp_graph_finalization_optimization_mode" to "1",
            "vtcm_mb" to "8"
        )
        val detectedArch = detectHtpArch(KaraokeBackend.socModel())
        val qdqHtpExplicitOpts = buildMap {
            put("backend_path", File(nativeDir, "libQnnHtp.so").absolutePath)
            if (detectedArch != null) {
                put("htp_arch", detectedArch)
            }
            put("htp_performance_mode", SESSION_PERF_MODE)
            put("htp_graph_finalization_optimization_mode", "1")
            put("vtcm_mb", "8")
        }

        val ctxDir = File(context.cacheDir, "qnn_ctx").apply { mkdirs() }
        val socSafe = KaraokeBackend.socModel().uppercase().replace(Regex("[^A-Z0-9_-]"), "").ifBlank { "SOC" }
        // Batch-1 keeps the original name so existing context binaries stay valid
        val batchTag = if (batch == 1) "o1" else "o1_b$batch"
        val ctxOnnx = File(ctxDir, "${spec.mode}_qdq_${socSafe}_${batchTag}_${modelFile.length()}_${spec.hash8}.onnx")
        if (ctxOnnx.exists() && ctxOnnx.length() > 100_000L) {
            tryCreateQnnSession("QNN-HTP", ctxOnnx.absolutePath, qdqHtpAutoOpts, strict = true)?.let {
                Log.i(TAG, "Loaded QNN-HTP cached context binary: ${ctxOnnx.name}")
                return it
            }
            ctxOnnx.delete()
        }

        tryCreateQnnSession("QNN-HTP", modelFile.absolutePath, qdqHtpAutoOpts, strict = true, ctxOutFile = ctxOnnx)?.let {
            return it
        }
        tryCreateQnnSession("QNN-HTP", modelFile.absolutePath, qdqHtpExplicitOpts, strict = true, ctxOutFile = ctxOnnx)?.let {
            return it
        }

        lastLoadError = "QNN-HTP init failed on ${KaraokeBackend.socModel()}: ${lastErr ?: "unknown"}"
        Log.e(TAG, lastLoadError!!)
        return null
    }

    private fun allocateWorkspaceLocked(spec: MdxModelSpec) {
        val nSamples = (spec.dimT - 1) * spec.hopLength
        val paddedLen = nSamples + spec.nFft
        val tensorLen = 4 * spec.dimF * spec.dimT

        dspL = ChannelDsp(spec.nFft)
        dspR = ChannelDsp(spec.nFft)
        if (rightChannelExecutor == null) {
            rightChannelExecutor = Executors.newSingleThreadExecutor { r ->
                Thread(r, "KaraokeDspR").apply { isDaemon = true; priority = Thread.MAX_PRIORITY }
            }
        }
        window = MixedRadixFft.createPeriodicHannWindow(spec.nFft)
        padL = FloatArray(paddedLen)
        padR = FloatArray(paddedLen)
        olaOutL = FloatArray(paddedLen)
        olaOutR = FloatArray(paddedLen)
        olaInvNorm = FloatArray(paddedLen)

        val normAccum = FloatArray(paddedLen)
        for (t in 0 until spec.dimT) {
            val off = t * spec.hopLength
            for (n in 0 until spec.nFft) {
                val w = window[n]
                normAccum[off + n] += w * w
            }
        }
        for (i in 0 until paddedLen) {
            olaInvNorm[i] = 1f / max(1e-7f, normAccum[i])
        }

        inputScratch = FloatArray(loadedBatch * tensorLen)
        outputScratch = FloatArray(loadedBatch * tensorLen)
        // Batch-1 denoise keeps f(x) here while f(-x) runs; allocated up front, not on the first quiet hop
        denoiseFxScratch = if (loadedBatch == 1) FloatArray(tensorLen) else FloatArray(0)
        inputFloatBuffer = ByteBuffer.allocateDirect(loadedBatch * tensorLen * 4)
            .order(ByteOrder.nativeOrder())
            .asFloatBuffer()
        outputFloatBuffer = ByteBuffer.allocateDirect(loadedBatch * tensorLen * 4)
            .order(ByteOrder.nativeOrder())
            .asFloatBuffer()
    }

    /**
     * Wraps the direct buffers in tensors once. ORT keeps a direct native-order buffer as the tensor's memory; if it
     * ever copies instead, the tensor's own buffer (bufferRef) becomes the one written and read.
     */
    private fun createIoTensorsLocked(ortEnv: OrtEnvironment, spec: MdxModelSpec): Boolean {
        val inBuf = inputFloatBuffer ?: return false
        val outBuf = outputFloatBuffer ?: return false
        val shape = longArrayOf(loadedBatch.toLong(), 4L, spec.dimF.toLong(), spec.dimT.toLong())
        return try {
            inBuf.clear()
            outBuf.clear()
            val inT = OnnxTensor.createTensor(ortEnv, inBuf, shape)
            val outT = OnnxTensor.createTensor(ortEnv, outBuf, shape)
            (inT.bufferRef.orElse(null) as? FloatBuffer)?.let { inputFloatBuffer = it }
            (outT.bufferRef.orElse(null) as? FloatBuffer)?.let { outputFloatBuffer = it }
            inputTensor = inT
            outputTensor = outT
            inputMap = mapOf(inputName to inT)
            pinnedOutputs = mapOf(outputName to outT)
            pinOutputs = true
            true
        } catch (t: Throwable) {
            Log.e(TAG, "Tensor allocation failed for '${spec.mode}': ${t.message}", t)
            false
        }
    }

    private fun runOptionsLocked(): OrtSession.RunOptions {
        val run = if (isQnnSession) runPerfMode else null
        val post = if (isQnnSession) postRunPerfMode else null
        val key = "$run|$post"
        runOptions?.let { if (key == runOptionsKey) return it }
        try { runOptions?.close() } catch (_: Throwable) {}
        val ro = OrtSession.RunOptions()
        if (run != null) ro.addRunConfigEntry("qnn.htp_perf_mode", run)
        if (post != null) ro.addRunConfigEntry("qnn.htp_perf_mode_post_run", post)
        runOptions = ro
        runOptionsKey = key
        return ro
    }

    private fun calibrateZeroBiasLocked(
        sess: OrtSession,
        spec: MdxModelSpec,
        isLegacyA16W8: Boolean
    ) {
        val tensorLen = 4 * spec.dimF * spec.dimT
        try {
            inputScratch.fill(0f)
            runModelLocked(sess, loadedBatch * tensorLen)
            var maxBias = 0f
            for (i in 0 until tensorLen) {
                val av = abs(outputScratch[i])
                if (av > maxBias) maxBias = av
            }
            zeroBiasScratch = if (isLegacyA16W8 && maxBias > 0.25f) outputScratch.copyOf(tensorLen) else FloatArray(0)
            Log.i(TAG, "Calibrated QNN-HTP zero-bias for '${spec.mode}' (max=${"%.4f".format(maxBias)}, subtract=${zeroBiasScratch.isNotEmpty()})")
        } catch (t: Throwable) {
            zeroBiasScratch = FloatArray(0)
            Log.w(TAG, "Zero-bias calibration failed for '${spec.mode}': ${t.message}")
        }
    }

    fun separateChunk(
        stereoPcm16In: ShortArray,
        validFrames: Int,
        instPcm16Out: ShortArray,
        denoise: Boolean = false,
        quietOnly: Boolean = true
    ): Boolean = separateWindow(stereoPcm16In, validFrames, 0, validFrames, instPcm16Out, denoise, quietOnly)

    /** Runs the model on the first [count] floats of [inputScratch] into [outputScratch]. */
    private fun runModelLocked(sess: OrtSession, count: Int) {
        val inBuf = inputFloatBuffer ?: throw IllegalStateException("No input buffer")
        val outBuf = outputFloatBuffer ?: throw IllegalStateException("No output buffer")
        inBuf.clear()
        inBuf.put(inputScratch, 0, count)
        inBuf.rewind()
        val ro = runOptionsLocked()
        if (pinOutputs) {
            try {
                sess.run(inputMap, emptySet(), pinnedOutputs, ro).close()
                outBuf.rewind()
                outBuf.get(outputScratch, 0, count)
                return
            } catch (t: Throwable) {
                pinOutputs = false
                Log.w(TAG, "Pinned output run failed, using ORT-allocated outputs: ${t.message}")
            }
        }
        sess.run(inputMap, ro).use { result ->
            val outFb = (result.iterator().next().value as OnnxTensor).floatBuffer
            outFb.rewind()
            outFb.get(outputScratch, 0, count)
        }
    }

    /** Forward STFT of one channel into the (re, im) planes of [inputScratch]. */
    private fun stftChannel(d: ChannelDsp, pad: FloatArray, reBase: Int, imBase: Int, spec: MdxModelSpec) {
        val dimF = spec.dimF
        val dimT = spec.dimT
        for (t in 0 until dimT) {
            val off = t * spec.hopLength
            for (n in 0 until spec.nFft) d.winFrame[n] = pad[off + n] * window[n]
            d.fft.forward(d.winFrame, d.re, d.im)
            for (f in 0 until dimF) {
                val cell = f * dimT + t
                inputScratch[reBase + cell] = d.re[f]
                inputScratch[imBase + cell] = d.im[f]
            }
        }
    }

    /** Inverse STFT + overlap-add of one channel from [outputScratch], frames [tStart]..[tEnd] only. */
    private fun istftChannel(d: ChannelDsp, reBase: Int, imBase: Int, ola: FloatArray, tStart: Int, tEnd: Int, spec: MdxModelSpec) {
        val dimF = spec.dimF
        val dimT = spec.dimT
        val halfFft = spec.nFft / 2
        for (t in tStart..tEnd) {
            val off = t * spec.hopLength
            d.ifftRe.fill(0f)
            d.ifftIm.fill(0f)
            for (f in 0 until dimF) {
                val cell = f * dimT + t
                val re = outputScratch[reBase + cell]
                val im = outputScratch[imBase + cell]
                d.ifftRe[f] = re
                d.ifftIm[f] = im
                if (f in 1 until halfFft) {
                    val mir = spec.nFft - f
                    d.ifftRe[mir] = re
                    d.ifftIm[mir] = -im
                }
            }
            d.fft.inverse(d.ifftRe, d.ifftIm, d.ifftTime)
            for (n in 0 until spec.nFft) {
                ola[off + n] += d.ifftTime[n] * window[n]
            }
        }
    }

    fun separateWindow(
        stereoPcm16In: ShortArray,
        validFrames: Int,
        outStartFrame: Int,
        outFrames: Int,
        instPcm16Out: ShortArray,
        denoise: Boolean = false,
        /** Denoise only quiet hops (see QUIET_DENOISE_DBFS); the self-test passes false to time the worst case. */
        quietOnly: Boolean = true
    ): Boolean = synchronized(lock) {
        val sess = session ?: return@synchronized false
        val spec = activeSpec ?: return@synchronized false
        lastRunCount = 0
        val left = dspL ?: return@synchronized false
        val right = dspR ?: return@synchronized false
        val exec = rightChannelExecutor ?: return@synchronized false

        val nSamples = (spec.dimT - 1) * spec.hopLength
        val halfFft = spec.nFft / 2
        val paddedLen = nSamples + spec.nFft
        val framesToCopy = min(validFrames, min(nSamples, stereoPcm16In.size / 2))
        if (framesToCopy <= 0) return@synchronized false

        val safeOutStart = outStartFrame.coerceIn(0, framesToCopy - 1)
        val safeOutFrames = min(outFrames, framesToCopy - safeOutStart)
        if (safeOutFrames <= 0 || instPcm16Out.size < safeOutFrames * 2) return@synchronized false

        var peakAbs = 0
        val sampleCount = framesToCopy * 2
        for (i in 0 until sampleCount) {
            val a = abs(stereoPcm16In[i].toInt())
            if (a > peakAbs) peakAbs = a
        }
        if (peakAbs <= 8) {
            instPcm16Out.fill(0, 0, safeOutFrames * 2)
            lastHopDenoised = false
            return@synchronized true
        }

        var useDenoise = denoise
        if (denoise && quietOnly) {
            var sumSq = 0.0
            val from = safeOutStart * 2
            val to = (safeOutStart + safeOutFrames) * 2
            for (i in from until to) {
                val v = stereoPcm16In[i] * INV_32768
                sumSq += v * v
            }
            val rmsDb = 10.0 * kotlin.math.log10(sumSq / (to - from).coerceAtLeast(1) + 1e-20)
            useDenoise = rmsDb < QUIET_DENOISE_DBFS
        }
        lastHopDenoised = useDenoise

        padL.fill(0f, 0, paddedLen)
        padR.fill(0f, 0, paddedLen)
        for (i in 0 until framesToCopy) {
            padL[halfFft + i] = stereoPcm16In[i * 2] * INV_32768
            padR[halfFft + i] = stereoPcm16In[i * 2 + 1] * INV_32768
        }

        // Reflect padding matching C# / UVR STFT
        if (framesToCopy > 1) {
            for (i in 0 until halfFft) {
                val mirrorL = min(framesToCopy - 1, halfFft - i)
                padL[i] = padL[halfFft + mirrorL]
                padR[i] = padR[halfFft + mirrorL]

                val tailIdx = halfFft + nSamples + i
                val mirrorR = max(0, nSamples - 2 - i)
                padL[tailIdx] = padL[halfFft + mirrorR]
                padR[tailIdx] = padR[halfFft + mirrorR]
            }
        }

        val dimF = spec.dimF
        val dimT = spec.dimT
        val ftStride = dimF * dimT
        val ch0 = 0
        val ch1 = ftStride
        val ch2 = 2 * ftStride
        val ch3 = 3 * ftStride

        val tStft0 = System.nanoTime()
        val rightStft = exec.submit { stftChannel(right, padR, ch2, ch3, spec) }
        stftChannel(left, padL, ch0, ch1, spec)
        rightStft.get()

        val tOrt0 = System.nanoTime()
        lastStftMs = (tOrt0 - tStft0) / 1_000_000.0

        // UVR-style denoise: stem = (f(x) - f(-x)) / 2. The model's input-independent hiss floor (and any f(0)
        // bias) cancels; the stem is kept. The STFT is linear, so -x is the negated input tensor.
        val len = 4 * ftStride
        val batch = loadedBatch
        if (batch == 2) {
            // Slot 1 holds -x (or zeros without denoise): one call computes f(x) and f(-x)
            if (useDenoise) for (i in 0 until len) inputScratch[len + i] = -inputScratch[i]
            else inputScratch.fill(0f, len, 2 * len)
            runModelLocked(sess, 2 * len)
            lastRunCount = 1
            if (useDenoise) for (i in 0 until len) outputScratch[i] = 0.5f * (outputScratch[i] - outputScratch[len + i])
        } else if (useDenoise) {
            // Batch-1 session: f(-x) as a second call, staged in the upper half of the scratch arrays
            runModelLocked(sess, len)
            if (denoiseFxScratch.size < len) denoiseFxScratch = FloatArray(len)
            val fx = denoiseFxScratch
            System.arraycopy(outputScratch, 0, fx, 0, len)
            for (i in 0 until len) inputScratch[i] = -inputScratch[i]
            runModelLocked(sess, len)
            lastRunCount = 2
            for (i in 0 until len) outputScratch[i] = 0.5f * (fx[i] - outputScratch[i])
        } else {
            runModelLocked(sess, len)
            lastRunCount = 1
            if (zeroBiasScratch.size == len) {
                for (i in 0 until len) {
                    outputScratch[i] -= zeroBiasScratch[i]
                }
            }
        }

        val tIstft0 = System.nanoTime()
        lastOrtMs = (tIstft0 - tOrt0) / 1_000_000.0

        val pStart = halfFft + safeOutStart
        val pEnd = pStart + safeOutFrames
        var tStart = max(0, (pStart - spec.nFft) / spec.hopLength)
        while (tStart < dimT && tStart * spec.hopLength + spec.nFft <= pStart) {
            tStart++
        }
        val tEnd = min(dimT - 1, (pEnd - 1) / spec.hopLength)

        olaOutL.fill(0f, 0, paddedLen)
        olaOutR.fill(0f, 0, paddedLen)
        val rightIstft = exec.submit { istftChannel(right, ch2, ch3, olaOutR, tStart, tEnd, spec) }
        istftChannel(left, ch0, ch1, olaOutL, tStart, tEnd, spec)
        rightIstft.get()
        lastIstftMs = (System.nanoTime() - tIstft0) / 1_000_000.0

        val comp = spec.compensate
        val primaryIsVocals = spec.primaryStem.equals("Vocals", ignoreCase = true)
        for (i in 0 until safeOutFrames) {
            val inIdx = safeOutStart + i
            val pIdx = halfFft + inIdx
            val scale = olaInvNorm[pIdx] * comp
            val stemL = olaOutL[pIdx] * scale
            val stemR = olaOutR[pIdx] * scale

            val outL = if (primaryIsVocals) (stereoPcm16In[inIdx * 2] * INV_32768 - stemL) else stemL
            val outR = if (primaryIsVocals) (stereoPcm16In[inIdx * 2 + 1] * INV_32768 - stemR) else stemR

            instPcm16Out[i * 2] = (outL * 32767f).roundToInt().coerceIn(-32768, 32767).toShort()
            instPcm16Out[i * 2 + 1] = (outR * 32767f).roundToInt().coerceIn(-32768, 32767).toShort()
        }

        return@synchronized true
    }

    fun runSelfTest(context: Context): String {
        val report = JSONObject()
        val fftResults = JSONArray()
        var allPassed = true

        val rng = Random(42)
        for (n in intArrayOf(2048, 5120, 6144, 7680)) {
            val testFft = MixedRadixFft(n)
            val x = FloatArray(n) { (rng.nextFloat() * 2f - 1f) }
            val re = FloatArray(n)
            val im = FloatArray(n)
            val recon = FloatArray(n)
            testFft.forward(x, re, im)
            testFft.inverse(re, im, recon)
            var maxErr = 0f
            for (i in 0 until n) maxErr = max(maxErr, abs(x[i] - recon[i]))
            if (maxErr > 1e-4f) allPassed = false
            fftResults.put(JSONObject().apply {
                put("n", n)
                put("maxErr", maxErr.toDouble())
                put("ok", maxErr <= 1e-4f)
            })
        }
        report.put("fft", fftResults)

        val onnxResults = JSONArray()
        try {
            for (mode in arrayOf("karaoke", "instrumental")) {
                val entry = JSONObject().put("mode", mode)
                if (!ModelCatalog.isModelInstalled(context, mode)) {
                    entry.put("installed", false)
                    onnxResults.put(entry)
                    continue
                }
                val loaded = ensureLoaded(context, mode)
                entry.put("installed", true)
                entry.put("loaded", loaded)
                entry.put("provider", activeProvider)
                if (loaded) {
                    val frames = getExactChunkFrames()
                    val zeroIn = ShortArray(frames * 2)
                    val zeroOut = ShortArray(frames * 2)
                    separateChunk(zeroIn, frames, zeroOut)
                    var zeroPeak = 0
                    for (s in zeroOut) {
                        val a = abs(s.toInt())
                        if (a > zeroPeak) zeroPeak = a
                    }

                    // Pure 2043-cycle (439.923Hz) stereo asymmetric tone: orthogonal to 1024-sample folding over 200 hops
                    val foldHops = 200
                    val foldPeriod = 1024
                    val freqHz = 2043.0 * 44100.0 / (foldHops * foldPeriod)
                    val pcmIn = ShortArray(frames * 2)
                    for (i in 0 until frames) {
                        val v = sin(2.0 * PI * freqHz * i / 44100.0)
                        pcmIn[i * 2] = (v * 9830.0).roundToInt().coerceIn(-32768, 32767).toShort()
                        pcmIn[i * 2 + 1] = (v * 3276.0).roundToInt().coerceIn(-32768, 32767).toShort()
                    }
                    val pcmOut = ShortArray(frames * 2)
                    // Warmup + timed full-chunk run + timed 24576-frame hop slice
                    separateChunk(pcmIn, frames, pcmOut)
                    val t0 = System.nanoTime()
                    val ok = separateChunk(pcmIn, frames, pcmOut)
                    val ms = (System.nanoTime() - t0) / 1_000_000.0

                    val hopOut = ShortArray(24576 * 2)
                    val th0 = System.nanoTime()
                    separateWindow(pcmIn, frames, frames - 2048 - 24576, 24576, hopOut)
                    val hopMs = (System.nanoTime() - th0) / 1_000_000.0

                    var sumSq = 0.0
                    for (s in pcmOut) {
                        val f = s * INV_32768
                        sumSq += f * f
                    }
                    val rms = sqrt(sumSq / pcmOut.size.coerceAtLeast(1))

                    val folded = DoubleArray(foldPeriod)
                    val foldStart = 10240
                    for (h in 0 until foldHops) {
                        val base = foldStart + h * foldPeriod
                        for (n in 0 until foldPeriod) {
                            folded[n] += pcmOut[(base + n) * 2].toDouble()
                        }
                    }
                    var foldMean = 0.0
                    for (n in 0 until foldPeriod) {
                        folded[n] /= foldHops
                        foldMean += folded[n]
                    }
                    foldMean /= foldPeriod
                    var buzzHarmMaxPcm = 0.0
                    for (k in 1..8) {
                        var re = 0.0
                        var im = 0.0
                        val w = 2.0 * PI * k / foldPeriod
                        for (n in 0 until foldPeriod) {
                            val v = folded[n] - foldMean
                            re += v * cos(w * n)
                            im -= v * sin(w * n)
                        }
                        val amp = sqrt(re * re + im * im) / (foldPeriod / 2.0)
                        if (amp > buzzHarmMaxPcm) buzzHarmMaxPcm = amp
                    }

                    Log.i(TAG, "SelfTest '$mode': prov=$activeProvider fullMs=${"%.1f".format(ms)} hopMs=${"%.1f".format(hopMs)} stft=${"%.1f".format(lastStftMs)} ort=${"%.1f".format(lastOrtMs)} istft=${"%.1f".format(lastIstftMs)} zeroPeak=$zeroPeak buzz43Hz=${"%.2f".format(buzzHarmMaxPcm)} PCM")
                    entry.put("chunkMs", ms)
                    entry.put("hopMs", hopMs)
                    entry.put("stftMs", lastStftMs)
                    entry.put("ortMs", lastOrtMs)
                    entry.put("istftMs", lastIstftMs)
                    entry.put("rms", rms)
                    entry.put("zeroPeak", zeroPeak)
                    entry.put("buzzFoldedPeakPcm", buzzHarmMaxPcm)
                    entry.put("ok", ok && rms > 1e-5 && zeroPeak == 0 && buzzHarmMaxPcm < 5.0)
                    if (!ok || rms <= 1e-5 || zeroPeak != 0 || buzzHarmMaxPcm >= 5.0) allPassed = false

                    // Denoise: hiss floor (8-14 kHz) on a quiet 440 Hz tone, raw vs (f(x) - f(-x)) / 2, plus hop timing
                    val quietIn = ShortArray(frames * 2)
                    for (i in 0 until frames) {
                        val v = (sin(2.0 * PI * 440.0 * i / 44100.0) * 40.0).roundToInt().toShort() // about -58 dBFS
                        quietIn[i * 2] = v
                        quietIn[i * 2 + 1] = v
                    }
                    val quietOut = ShortArray(frames * 2)
                    separateChunk(quietIn, frames, quietOut, denoise = false)
                    val rawHissDb = bandEnergyDb(quietOut, frames, 8000.0, 14000.0)
                    val dnLoaded = ensureLoaded(context, mode, denoise = true)
                    if (dnLoaded) {
                        separateChunk(quietIn, frames, quietOut, denoise = true, quietOnly = false)
                        val dnHissDb = bandEnergyDb(quietOut, frames, 8000.0, 14000.0)
                        separateWindow(pcmIn, frames, frames - 2048 - 24576, 24576, hopOut, denoise = true, quietOnly = false) // warm-up
                        val td0 = System.nanoTime()
                        separateWindow(pcmIn, frames, frames - 2048 - 24576, 24576, hopOut, denoise = true, quietOnly = false)
                        val dnHopMs = (System.nanoTime() - td0) / 1_000_000.0
                        val budgetMs = 24576 * 1000.0 / 44100.0
                        Log.i(TAG, "SelfTest '$mode' denoise: batch=$loadedBatch hopMs=${"%.1f".format(dnHopMs)} (budget ${"%.0f".format(budgetMs)}) ort=${"%.1f".format(lastOrtMs)} hiss raw=${"%.1f".format(rawHissDb)} dB denoised=${"%.1f".format(dnHissDb)} dB")
                        entry.put("denoise", JSONObject().apply {
                            put("batch", loadedBatch)
                            put("hopMs", dnHopMs)
                            put("ortMs", lastOrtMs)
                            put("realtime", dnHopMs < budgetMs * 0.9)
                            put("hissRawDb", rawHissDb)
                            put("hissDenoisedDb", dnHissDb)
                        })
                    } else {
                        entry.put("denoise", JSONObject().put("error", lastLoadError ?: "denoise session failed"))
                    }
                } else {
                    entry.put("error", lastLoadError ?: "QNN-HTP init failed")
                    allPassed = false
                }
                onnxResults.put(entry)
            }
        } finally {
            // Release ~1.2GB QNN-GPU/ORT session & float buffers right after benchmark unless live mode is ON
            if (!KaraokeLocalServer.karaokeEnabled) {
                close()
                System.gc()
            }
        }
        report.put("onnx", onnxResults)
        report.put("passed", allPassed)
        report.put("socModel", KaraokeBackend.socModel())
        return report.toString()
    }

    /** Energy (dB, arbitrary reference) of channel 0 between [loHz] and [hiHz], averaged over 2048-point frames. */
    private fun bandEnergyDb(pcm: ShortArray, frames: Int, loHz: Double, hiHz: Double): Double {
        val n = 2048
        val f = MixedRadixFft(n)
        val win = MixedRadixFft.createPeriodicHannWindow(n)
        val x = FloatArray(n)
        val re = FloatArray(n)
        val im = FloatArray(n)
        val lo = (loHz * n / 44100.0).toInt()
        val hi = (hiHz * n / 44100.0).toInt()
        var acc = 0.0
        var count = 0
        var start = 8192
        while (start + n <= frames - 8192) {
            for (i in 0 until n) x[i] = pcm[(start + i) * 2] * INV_32768 * win[i]
            f.forward(x, re, im)
            for (k in lo until hi) acc += (re[k] * re[k] + im[k] * im[k]).toDouble()
            count++
            start += n
        }
        return 10.0 * kotlin.math.log10(acc / count.coerceAtLeast(1) + 1e-20)
    }

    private fun closeSessionLocked() {
        try { inputTensor?.close() } catch (_: Throwable) {}
        try { outputTensor?.close() } catch (_: Throwable) {}
        try { runOptions?.close() } catch (_: Throwable) {}
        inputTensor = null
        outputTensor = null
        inputMap = emptyMap()
        pinnedOutputs = emptyMap()
        runOptions = null
        runOptionsKey = null
        try { session?.close() } catch (_: Throwable) {}
        session = null
        dspL = null
        dspR = null
        window = FloatArray(0)
        padL = FloatArray(0)
        padR = FloatArray(0)
        olaOutL = FloatArray(0)
        olaOutR = FloatArray(0)
        olaInvNorm = FloatArray(0)
        inputScratch = FloatArray(0)
        outputScratch = FloatArray(0)
        denoiseFxScratch = FloatArray(0)
        zeroBiasScratch = FloatArray(0)
        inputFloatBuffer = null
        outputFloatBuffer = null
        loadedBatch = 1
    }

    fun unloadIfMode(mode: String) {
        val normalized = ModelCatalog.normalizeMode(mode)
        synchronized(lock) {
            if (loadedMode == normalized && session != null) {
                closeSessionLocked()
                activeSpec = null
                loadedMode = ""
                activeProvider = "Idle"
                Log.i(TAG, "Unloaded QNN session for deleted mode '$normalized'.")
            }
        }
    }

    override fun close() {
        synchronized(lock) {
            closeSessionLocked()
            try { env?.close() } catch (_: Throwable) {}
            env = null
            rightChannelExecutor?.shutdown()
            rightChannelExecutor = null
            activeSpec = null
            loadedMode = ""
            activeProvider = "Idle"
        }
    }
}
