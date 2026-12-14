package com.meowarex.rlmobile.karaoke

import android.content.Context
import ai.onnxruntime.OrtEnvironment
import ai.onnxruntime.OrtProvider
import android.os.Build
import java.io.File

/**
 * Picks the on-device accelerator for MDX-NET separation from the phone's SoC.
 *
 *  - Qualcomm Snapdragon: QNN on the Hexagon HTP NPU with the A16W16 QDQ models (unchanged path).
 *  - Samsung Exynos, Google Tensor: NNAPI (Samsung/Google NPU drivers) with the original FP32 models
 *    and relaxed FP16 compute. ORT's NNAPI EP only takes FP32 or 8-bit tensors, so FP16 runs inside the
 *    driver (NNAPI_FLAG_USE_FP16) rather than from an FP16 file. NNAPI is deprecated since Android 15
 *    but still ships with working vendor drivers.
 *  - MediaTek: not supported yet.
 *  - Anything else: unsupported. CPU fallback is never used: a full chunk per 0.56 s hop is far beyond CPU speed.
 */
enum class KaraokeBackendKind(val label: String) {
    QNN_HTP("Hexagon NPU"),
    NNAPI("NNAPI NPU"),
    UNSUPPORTED("Unsupported"),
}

data class KaraokeBackend(
    val kind: KaraokeBackendKind,
    val vendor: String,
    val socModel: String,
    /** Why the SoC is unsupported, shown in the Manager UI. */
    val reason: String? = null,
) {
    val isSupported: Boolean get() = kind != KaraokeBackendKind.UNSUPPORTED

    companion object {
        /** Debug override: `adb shell run-as <pkg> sh -c 'echo nnapi > files/karaoke_backend_override'` (qnn | nnapi). */
        private const val OVERRIDE_FILE = "karaoke_backend_override"

        @Volatile
        private var cached: KaraokeBackend? = null

        fun current(context: Context): KaraokeBackend {
            cached?.let { return it }
            val detected = detect(context)
            // Debug overrides are re-read on every call so the separate :karaoke process follows them too
            if (!File(context.filesDir, OVERRIDE_FILE).exists()) cached = detected
            return detected
        }

        private fun socManufacturer(): String =
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) Build.SOC_MANUFACTURER.orEmpty() else ""

        fun socModel(): String =
            (if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) Build.SOC_MODEL.orEmpty() else "")
                .ifBlank { Build.BOARD.orEmpty() }

        internal fun classify(manufacturer: String, socModel: String, hardware: String, board: String): KaraokeBackend {
            val m = manufacturer.trim().lowercase()
            val s = socModel.trim().uppercase()
            val hw = "${hardware.trim()} ${board.trim()}".lowercase()

            val isQualcomm = m == "qti" || m.contains("qualcomm") ||
                s.startsWith("SM") || s.startsWith("QCS") || s.startsWith("SDM") ||
                hw.contains("qcom") || hw.contains("kona") || hw.contains("lahaina") ||
                hw.contains("taro") || hw.contains("kalama") || hw.contains("pineapple")
            val isMediaTek = m.contains("mediatek") || s.startsWith("MT") || hw.contains("mt6") || hw.contains("mt8")
            val isExynos = m.contains("samsung") || s.startsWith("S5E") || s.startsWith("EXYNOS") ||
                hw.contains("exynos") || hw.contains("s5e") || hw.contains("universal")
            val isTensor = m.contains("google") || s.startsWith("TENSOR") || s.startsWith("GS") ||
                hw.contains("gs101") || hw.contains("gs201") || hw.contains("zuma") ||
                hw.contains("zumapro") || hw.contains("laguna")

            return when {
                isMediaTek -> KaraokeBackend(KaraokeBackendKind.UNSUPPORTED, "MediaTek", socModel, "MediaTek is not supported yet")
                isQualcomm -> KaraokeBackend(KaraokeBackendKind.QNN_HTP, "Qualcomm", socModel)
                isExynos -> KaraokeBackend(KaraokeBackendKind.NNAPI, "Samsung Exynos", socModel)
                isTensor -> KaraokeBackend(KaraokeBackendKind.NNAPI, "Google Tensor", socModel)
                else -> KaraokeBackend(
                    KaraokeBackendKind.UNSUPPORTED,
                    manufacturer.ifBlank { hardware.ifBlank { "Unknown" } },
                    socModel,
                    "No supported NPU (needs Snapdragon, Exynos or Tensor)"
                )
            }
        }

        private fun detect(context: Context): KaraokeBackend {
            val base = classify(socManufacturer(), socModel(), Build.HARDWARE.orEmpty(), Build.BOARD.orEmpty())
            val override = try {
                File(context.filesDir, OVERRIDE_FILE).takeIf { it.exists() }?.readText()?.trim()?.lowercase()
            } catch (_: Throwable) {
                null
            }
            val chosen = when (override) {
                "nnapi" -> base.copy(kind = KaraokeBackendKind.NNAPI, reason = null)
                "qnn" -> base.copy(kind = KaraokeBackendKind.QNN_HTP, reason = null)
                else -> base
            }
            // The bundled ORT decides what can run: onnxruntime-android-qnn has QNN but no NNAPI, and the stock
            // onnxruntime-android has NNAPI but no QNN. Both cannot ship in one APK (same native library).
            val required = when (chosen.kind) {
                KaraokeBackendKind.QNN_HTP -> OrtProvider.QNN
                KaraokeBackendKind.NNAPI -> OrtProvider.NNAPI
                KaraokeBackendKind.UNSUPPORTED -> null
            }
            if (required != null && !hasProvider(required)) {
                val reason = if (chosen.kind == KaraokeBackendKind.NNAPI) {
                    "${chosen.vendor} needs the NNAPI build of the Manager (this build is Snapdragon/QNN-only)"
                } else {
                    "This Manager build has no QNN runtime (Snapdragon needs the QNN build)"
                }
                return chosen.copy(kind = KaraokeBackendKind.UNSUPPORTED, reason = reason)
            }
            return chosen
        }

        private fun hasProvider(provider: OrtProvider): Boolean = try {
            OrtEnvironment.getAvailableProviders().contains(provider)
        } catch (_: Throwable) {
            false
        }
    }
}

/**
 * Karaoke settings shared by the Manager UI and the `:karaoke` relay process. A marker file is used instead of
 * SharedPreferences because the relay runs in its own process and must see changes without a restart.
 */
object KaraokeSettings {
    private const val DENOISE_OFF_FILE = "karaoke_denoise_off"

    /** UVR-style stem denoise, (f(x) - f(-x)) / 2. On by default; the relay turns it off on its own if hops run late. */
    fun isDenoiseEnabled(context: Context): Boolean = !File(context.filesDir, DENOISE_OFF_FILE).exists()

    fun setDenoiseEnabled(context: Context, enabled: Boolean) {
        val f = File(context.filesDir, DENOISE_OFF_FILE)
        if (enabled) f.delete() else f.writeText("1")
    }
}
