package com.meowarex.rlmobile.network.services

import com.meowarex.rlmobile.BuildConfig
import com.meowarex.rlmobile.network.utils.getOrThrow
import io.ktor.client.request.url
import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable

/**
 * Manager updates for this fork, from its own GitHub releases. Patches come inside the Manager, see BundledPatches.
 *
 * A release counts when its tag ends in `-karaoke.<build>` (for example `v2.4.0-karaoke.6`) and it has a
 * [MANAGER_APK] file. Only the build number decides what is newer.
 */
class ForkReleasesService(
    private val http: HttpService,
) {
    /** The newest release above the installed build, or null when up to date. */
    suspend fun findUpdate(): ForkUpdate? =
        http.request<List<GitHubRelease>> { url("https://api.github.com/repos/${BuildConfig.FORK_REPO}/releases?per_page=30") }
            .getOrThrow()
            .filter { !it.draft && !it.prerelease }
            .mapNotNull { release ->
                val build = TAG.find(release.tag)?.groupValues?.get(1)?.toIntOrNull() ?: return@mapNotNull null
                val apk = release.assets.firstOrNull { it.name == MANAGER_APK } ?: return@mapNotNull null
                ForkUpdate(build, release.tag.removePrefix("v"), apk.url)
            }
            .maxByOrNull { it.build }
            ?.takeIf { it.build > BuildConfig.FORK_BUILD }

    data class ForkUpdate(val build: Int, val version: String, val apkUrl: String)

    @Serializable
    private data class GitHubRelease(
        @SerialName("tag_name") val tag: String,
        val draft: Boolean = false,
        val prerelease: Boolean = false,
        val assets: List<GitHubAsset> = emptyList(),
    )

    @Serializable
    private data class GitHubAsset(
        val name: String,
        @SerialName("browser_download_url") val url: String,
    )

    companion object {
        const val SITE_URL = "https://github.com/${BuildConfig.FORK_REPO}/releases"
        private const val MANAGER_APK = "rl-karaoke-manager.apk"
        private val TAG = Regex("""-karaoke\.(\d+)$""")
    }
}
