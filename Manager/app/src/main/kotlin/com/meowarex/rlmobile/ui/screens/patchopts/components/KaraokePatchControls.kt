package com.meowarex.rlmobile.ui.screens.patchopts.components

import android.util.Log
import android.widget.Toast
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.compose.LocalLifecycleOwner
import androidx.lifecycle.repeatOnLifecycle
import com.meowarex.rlmobile.BuildConfig
import com.meowarex.rlmobile.R
import com.meowarex.rlmobile.karaoke.KaraokeBackend
import com.meowarex.rlmobile.karaoke.KaraokeBackendKind
import com.meowarex.rlmobile.karaoke.KaraokeLocalServer
import com.meowarex.rlmobile.karaoke.KaraokeModelDownloader
import com.meowarex.rlmobile.karaoke.KaraokeSettings
import com.meowarex.rlmobile.karaoke.ModelCatalog
import com.meowarex.rlmobile.ui.components.radiant.RadiantButton
import com.meowarex.rlmobile.ui.components.radiant.RadiantButtonSize
import com.meowarex.rlmobile.ui.components.radiant.RadiantButtonStyle
import com.meowarex.rlmobile.util.showToast
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import org.json.JSONObject
import kotlin.math.roundToInt

/**
 * Self-contained Karaoke NPU model & benchmark controls rendered inside the
 * Karaoke (Hexagon NPU) card in the Patches accordion, keeping Settings clean.
 */
@Composable
fun KaraokePatchControls(modifier: Modifier = Modifier) {
    val context = LocalContext.current
    val appContext = context.applicationContext
    val lifecycleOwner = LocalLifecycleOwner.current
    val scope = rememberCoroutineScope()

    var karaInstalled by remember { mutableStateOf(false) }
    var karaLegacyFp32 by remember { mutableStateOf(false) }
    var karaSizeMb by remember { mutableStateOf(0.0) }
    var karaDownloading by remember { mutableStateOf(false) }
    var karaProgress by remember { mutableFloatStateOf(0f) }

    var instInstalled by remember { mutableStateOf(false) }
    var instLegacyFp32 by remember { mutableStateOf(false) }
    var instSizeMb by remember { mutableStateOf(0.0) }
    var instDownloading by remember { mutableStateOf(false) }
    var instProgress by remember { mutableFloatStateOf(0f) }

    var cacheEntries by remember { mutableIntStateOf(0) }
    var cacheMb by remember { mutableStateOf(0.0) }

    // Detection loads the ORT native library: done on IO in reloadState, never during composition
    var backend by remember {
        mutableStateOf(KaraokeBackend(KaraokeBackendKind.UNSUPPORTED, "", "", "Detecting NPU..."))
    }
    var backendKnown by remember { mutableStateOf(false) }
    val formatLabel = if (backend.kind == KaraokeBackendKind.NNAPI) "FP32 (NNAPI FP16 compute)" else "QNN A16W16"
    var denoiseOn by remember { mutableStateOf(true) }

    var npuRunning by remember { mutableStateOf(false) }
    var npuSummary by remember { mutableStateOf("Detecting NPU...") }

    suspend fun reloadState() {
        if (!backendKnown) {
            val detected = withContext(Dispatchers.IO) { KaraokeBackend.current(appContext) }
            backend = detected
            backendKnown = true
            npuSummary = if (detected.isSupported) {
                "Ready · ${detected.vendor} ${detected.socModel} · ${detected.kind.label}"
            } else {
                "${detected.reason} · ${detected.vendor} ${detected.socModel}"
            }
        }
        denoiseOn = withContext(Dispatchers.IO) { KaraokeSettings.isDenoiseEnabled(appContext) }
        // On an unsupported device a model file still on disk counts as installed, so it can be deleted
        fun presentOnDisk(mode: String) = !backend.isSupported && ModelCatalog.resolveModelFile(appContext, mode).length() > 1_000_000L
        val kInst = withContext(Dispatchers.IO) { ModelCatalog.isModelInstalled(appContext, "karaoke") || presentOnDisk("karaoke") }
        val kLegacy = withContext(Dispatchers.IO) { ModelCatalog.hasLegacyFp32Model(appContext, "karaoke") }
        val kSize = withContext(Dispatchers.IO) { ModelCatalog.getModelSizeMb(appContext, "karaoke") }
        val iInst = withContext(Dispatchers.IO) { ModelCatalog.isModelInstalled(appContext, "instrumental") || presentOnDisk("instrumental") }
        val iLegacy = withContext(Dispatchers.IO) { ModelCatalog.hasLegacyFp32Model(appContext, "instrumental") }
        val iSize = withContext(Dispatchers.IO) { ModelCatalog.getModelSizeMb(appContext, "instrumental") }
        val (entries, mb) = withContext(Dispatchers.IO) { KaraokeLocalServer.getCacheStats(appContext) }
        karaInstalled = kInst
        karaLegacyFp32 = kLegacy
        karaSizeMb = kSize
        instInstalled = iInst
        instLegacyFp32 = iLegacy
        instSizeMb = iSize
        cacheEntries = entries
        cacheMb = mb
    }

    LaunchedEffect(lifecycleOwner) {
        lifecycleOwner.repeatOnLifecycle(Lifecycle.State.RESUMED) {
            reloadState()
        }
    }

    fun toggleModelDownload(mode: String, installed: Boolean) {
        val isInst = ModelCatalog.normalizeMode(mode) == "instrumental"
        if (installed) {
            scope.launch {
                withContext(Dispatchers.IO) {
                    KaraokeLocalServer.unloadModelIfLoaded(mode)
                    ModelCatalog.deleteModel(appContext, mode)
                }
                reloadState()
                Toast.makeText(appContext, "Removed $mode model", Toast.LENGTH_SHORT).show()
            }
            return
        }
        if (if (isInst) instDownloading else karaDownloading) return
        if (isInst) {
            instDownloading = true
            instProgress = 0f
        } else {
            karaDownloading = true
            karaProgress = 0f
        }
        scope.launch {
            try {
                withContext(Dispatchers.IO) {
                    KaraokeModelDownloader.downloadWithNotification(appContext, mode) { p ->
                        scope.launch { if (isInst) instProgress = p else karaProgress = p }
                    }
                }
                Toast.makeText(appContext, "Model ready ($mode)", Toast.LENGTH_SHORT).show()
            } catch (t: Throwable) {
                Log.w(BuildConfig.TAG, "Failed downloading $mode model", t)
                Toast.makeText(appContext, "Download failed: ${t.message}", Toast.LENGTH_SHORT).show()
            } finally {
                if (isInst) {
                    instDownloading = false
                    instProgress = 0f
                } else {
                    karaDownloading = false
                    karaProgress = 0f
                }
                reloadState()
            }
        }
    }

    Column(
        verticalArrangement = Arrangement.spacedBy(8.dp),
        modifier = modifier
            .fillMaxWidth()
            .padding(top = 4.dp),
    ) {
        KaraokeControlRow(
            title = "Karaoke Model (KARA_2)",
            subtitle = when {
                karaDownloading -> "Downloading ${(karaProgress * 100).toInt()}%..."
                !backend.isSupported && !karaInstalled -> backend.reason ?: "Unsupported SoC"
                karaInstalled -> "Installed · $karaSizeMb MB · $formatLabel"
                karaLegacyFp32 -> "Outdated FP32 model · Tap Download for QNN A16W16"
                else -> "Not installed · $formatLabel"
            },
            buttonText = when {
                karaDownloading -> "${(karaProgress * 100).toInt()}%"
                karaInstalled -> "Delete"
                else -> "Download"
            },
            danger = karaInstalled,
            enabled = !karaDownloading && (backend.isSupported || karaInstalled),
            onClick = { toggleModelDownload("karaoke", karaInstalled) },
        )

        KaraokeControlRow(
            title = "Instrumental Model (Inst_HQ_3)",
            subtitle = when {
                instDownloading -> "Downloading ${(instProgress * 100).toInt()}%..."
                !backend.isSupported && !instInstalled -> backend.reason ?: "Unsupported SoC"
                instInstalled -> "Installed · $instSizeMb MB · $formatLabel"
                instLegacyFp32 -> "Outdated FP32 model · Tap Download for QNN A16W16"
                else -> "Not installed · $formatLabel"
            },
            buttonText = when {
                instDownloading -> "${(instProgress * 100).toInt()}%"
                instInstalled -> "Delete"
                else -> "Download"
            },
            danger = instInstalled,
            enabled = !instDownloading && (backend.isSupported || instInstalled),
            onClick = { toggleModelDownload("instrumental", instInstalled) },
        )

        KaraokeControlRow(
            title = "Stem Denoise",
            subtitle = if (denoiseOn) {
                "On · removes the model's hiss in quiet passages (2x NPU work, turns itself off if hops run late)"
            } else {
                "Off · faint static may be audible in quiet passages"
            },
            buttonText = if (denoiseOn) "On" else "Off",
            danger = false,
            enabled = backend.isSupported,
            onClick = {
                val next = !denoiseOn
                KaraokeSettings.setDenoiseEnabled(appContext, next)
                denoiseOn = next
            },
        )

        KaraokeControlRow(
            title = if (backend.kind == KaraokeBackendKind.NNAPI) "NNAPI NPU Benchmark" else "Hexagon NPU Benchmark",
            subtitle = npuSummary,
            buttonText = if (npuRunning) "..." else "Test NPU",
            danger = false,
            enabled = !npuRunning && backend.isSupported,
            onClick = {
                if (npuRunning) return@KaraokeControlRow
                npuRunning = true
                npuSummary = "Running ${backend.kind.label} benchmark..."
                scope.launch {
                    try {
                        val reportStr = withContext(Dispatchers.IO) {
                            KaraokeLocalServer.runLocalSelfTest(appContext)
                        }
                        val onnxArr = JSONObject(reportStr).optJSONArray("onnx")
                        val parts = ArrayList<String>()
                        if (onnxArr != null) {
                            for (i in 0 until onnxArr.length()) {
                                val o = onnxArr.getJSONObject(i)
                                val m = if (o.optString("mode") == "instrumental") "Inst" else "Kara"
                                if (o.optBoolean("installed", false)) {
                                    if (o.optBoolean("loaded", false)) {
                                        val prov = o.optString("provider", "?")
                                        val ms = ((o.optDouble("chunkMs", 0.0) * 10.0).roundToInt() / 10.0)
                                        val dn = o.optJSONObject("denoise")
                                        val dnText = if (dn != null && dn.has("hopMs")) {
                                            val hop = (dn.optDouble("hopMs") * 10.0).roundToInt() / 10.0
                                            " · denoised hop ${hop}ms" + if (dn.optBoolean("realtime")) "" else " (too slow)"
                                        } else ""
                                        parts.add("$m: $prov ${ms}ms$dnText")
                                    } else {
                                        val err = o.optString("error", "init failed")
                                        parts.add("$m: $err")
                                    }
                                }
                            }
                        }
                        npuSummary = if (parts.isEmpty()) {
                            "FFT OK (install a model to test the NPU)"
                        } else {
                            parts.joinToString(" · ")
                        }
                    } catch (t: Throwable) {
                        npuSummary = "Test failed: ${t.message}"
                    } finally {
                        npuRunning = false
                        reloadState()
                    }
                }
            },
        )

        KaraokeControlRow(
            title = "Stem Cache (KRK1)",
            subtitle = "$cacheEntries stems · $cacheMb MB",
            buttonText = "Clear",
            danger = true,
            enabled = cacheEntries > 0,
            onClick = {
                scope.launch {
                    withContext(Dispatchers.IO) { KaraokeLocalServer.clearStemCache(appContext) }
                    reloadState()
                    appContext.showToast(R.string.action_cleared_cache)
                }
            },
        )
    }
}

@Composable
private fun KaraokeControlRow(
    title: String,
    subtitle: String,
    buttonText: String,
    danger: Boolean,
    enabled: Boolean,
    onClick: () -> Unit,
) {
    Row(
        verticalAlignment = Alignment.CenterVertically,
        horizontalArrangement = Arrangement.spacedBy(12.dp),
        modifier = Modifier
            .fillMaxWidth()
            .padding(vertical = 2.dp),
    ) {
        Column(
            verticalArrangement = Arrangement.spacedBy(2.dp),
            modifier = Modifier.weight(1f),
        ) {
            Text(
                text = title,
                style = MaterialTheme.typography.titleSmall,
            )
            Text(
                text = subtitle,
                style = MaterialTheme.typography.bodySmall,
                modifier = Modifier.alpha(.7f),
            )
        }
        RadiantButton(
            text = buttonText,
            style = if (danger) RadiantButtonStyle.Danger else RadiantButtonStyle.Glass,
            size = RadiantButtonSize.Small,
            enabled = enabled,
            onClick = onClick,
        )
    }
}
