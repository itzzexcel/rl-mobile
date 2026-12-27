package com.meowarex.rlmobile.manager

import android.app.Application
import android.util.Log
import com.meowarex.rlmobile.BuildConfig
import com.meowarex.rlmobile.network.models.RLBuildInfo
import kotlinx.serialization.json.Json
import java.io.File

/**
 * The patches that release builds of this fork carry inside the APK. CI adds them with the fork's own API credentials,
 * see .github/workflows/fork-release.yml. Builds from a PC do not have them and use the released patches instead.
 */
class BundledPatches(
    private val context: Application,
    private val json: Json,
) {
    /** Null in builds without bundled patches. */
    val info: RLBuildInfo? by lazy {
        try {
            if (ZIP_ASSET !in context.assets.list("").orEmpty()) return@lazy null
            context.assets.open(INFO_ASSET).use { json.decodeFromString(RLBuildInfo.serializer(), it.readBytes().decodeToString()) }
        } catch (t: Throwable) {
            Log.e(BuildConfig.TAG, "Failed to read the bundled patches", t)
            null
        }
    }

    /** Replaces [target]. An older file of the same version can hold other credentials. */
    fun copyTo(target: File) {
        target.parentFile?.mkdirs()
        val part = File(target.path + ".part")
        context.assets.open(ZIP_ASSET).use { input -> part.outputStream().use(input::copyTo) }
        target.delete()
        if (!part.renameTo(target)) throw IllegalStateException("Could not write ${target.path}")
    }

    /** A copy in the app's private cache, for reading the patch list. */
    @Synchronized
    fun file(): File = context.cacheDir.resolve(ZIP_ASSET).also { if (!fresh) copyTo(it); fresh = true }

    private var fresh = false

    private companion object {
        const val ZIP_ASSET = "bundled-patches.zip"
        const val INFO_ASSET = "bundled-patches.json"
    }
}
