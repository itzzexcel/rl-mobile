package com.meowarex.rlmobile.karaoke

import android.content.Context
import android.util.Log
import com.meowarex.rlmobile.BuildConfig
import java.io.File

/**
 * Chooses which of the two bundled ONNX Runtime builds this process uses.
 *
 * The QNN build is the default one (`libonnxruntime.so`). The NNAPI build ships beside it as
 * `libkaraoke_ort_nnapi.so`, extracted from the stock onnxruntime-android AAR by the `extractNnapiRuntime`
 * Gradle task. Both must be the same ONNX Runtime version: they share one set of Java classes.
 *
 * Loading the NNAPI build first is enough to replace the default one:
 *  - its SONAME is still `libonnxruntime.so`, so everything loaded later links against it;
 *  - ONNX Runtime then loads the default JNI library as well, but ART looks native methods up in path order,
 *    and `libkaraoke_...` sorts before `libonnxruntime4j_jni.so`. Keep that order when renaming.
 */
internal object OrtRuntime {
    private var prepared = false

    /** Must run before any `ai.onnxruntime` class is used. The choice is final for the life of the process. */
    @Synchronized
    fun prepare(context: Context, kind: KaraokeBackendKind) {
        if (prepared || kind == KaraokeBackendKind.UNSUPPORTED) return
        prepared = true
        if (kind != KaraokeBackendKind.NNAPI) return
        try {
            val dir = context.applicationInfo.nativeLibraryDir
            System.load(File(dir, "libkaraoke_ort_nnapi.so").absolutePath)
            System.load(File(dir, "libkaraoke_ort4j_nnapi.so").absolutePath)
        } catch (t: Throwable) {
            // Not an arm64 phone: the default runtime loads and reports that it has no NNAPI
            Log.e(BuildConfig.TAG, "Failed to load the NNAPI build of ONNX Runtime", t)
        }
    }
}
