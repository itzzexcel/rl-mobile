package com.meowarex.rlmobile.ui.widgets.updater

import android.app.Application
import android.content.Intent
import android.util.Log
import androidx.compose.runtime.*
import androidx.core.net.toUri
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.meowarex.rlmobile.BuildConfig
import com.meowarex.rlmobile.R
import com.meowarex.rlmobile.installers.InstallerResult
import com.meowarex.rlmobile.manager.InstallerManager
import com.meowarex.rlmobile.manager.download.IDownloadManager
import com.meowarex.rlmobile.manager.download.KtorDownloadManager
import com.meowarex.rlmobile.network.services.ForkReleasesService
import com.meowarex.rlmobile.util.*
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlin.system.exitProcess

class UpdaterViewModel(
    private val forkReleases: ForkReleasesService,
    private val downloader: KtorDownloadManager,
    private val installers: InstallerManager,
    private val application: Application,
) : ViewModel() {
    var showDialog by mutableStateOf(false)
        private set
    var targetReleaseUrl by mutableStateOf<String?>(null)
        private set
    var targetVersion by mutableStateOf<String?>(null)
        private set
    val progress: StateFlow<Float?>
        field = MutableStateFlow(null)
    val isWorking: StateFlow<Boolean>
        field = MutableStateFlow(false)
    val isChecking: StateFlow<Boolean>
        field = MutableStateFlow(false)

    private var targetApkUrl: String? = null

    init {
        checkForUpdates()
    }

    /**
     * Re-runs the update check
     */
    fun checkForUpdates(force: Boolean = false) = viewModelScope.launchIO {
        if (!isChecking.compareAndSet(expect = false, update = true))
            return@launchIO

        try {
            fetchInfo()
        } catch (t: Throwable) {
            Log.e(BuildConfig.TAG, "Failed to check for updates!", t)
            mainThread { application.showToast(R.string.updater_check_fail) }
        } finally {
            isChecking.value = false
        }
    }

    fun dismissDialog() {
        showDialog = false
    }

    fun reopenDialog() {
        if (targetVersion != null) showDialog = true
    }

    fun triggerUpdate() = viewModelScope.launchIO {
        if (!isWorking.compareAndSet(expect = false, update = true))
            return@launchIO

        progress.value = null

        val url = targetApkUrl ?: return@launchIO
        val apkFile = application.cacheDir.resolve("manager.apk")

        try {
            apkFile.apply {
                parentFile!!.mkdirs()
                exists() && delete()
            }

            val downloadResult = downloader.download(
                url = url,
                out = apkFile,
                onProgressUpdate = { progress.value = it },
            )

            when (downloadResult) {
                is IDownloadManager.Result.Success ->
                    Log.d(BuildConfig.TAG, "Downloaded update")

                is IDownloadManager.Result.Cancelled -> {
                    Log.i(BuildConfig.TAG, "Update cancelled")
                    return@launchIO
                }

                is IDownloadManager.Result.Error ->
                    throw IllegalStateException("Failed to download update: ${downloadResult.getDebugReason()}", downloadResult.getError())
            }

            progress.value = null

            val installer = installers.getActiveInstaller()
            val installResult = installer.waitInstall(
                apks = listOf(apkFile),
                silent = true,
                onProgressUpdate = { progress.value = it },
            )

            progress.value = null

            when (installResult) {
                InstallerResult.Success -> {
                    Log.w(BuildConfig.TAG, "Update completed without restarting app!")
                    exitProcess(1)
                }

                is InstallerResult.Cancelled ->
                    Log.i(BuildConfig.TAG, "Update cancelled")

                is InstallerResult.Error ->
                    throw Exception("Failed to install update: ${installResult.getDebugReason()}")
            }
        } catch (t: Throwable) {
            Log.e(BuildConfig.TAG, "Failed to perform update!")
            t.printStackTrace()

            mainThread {
                application.showToast(R.string.updater_update_fail)
                launchReleasesPage()
            }
        } finally {
            isWorking.value = false

            try {
                apkFile.apply { exists() && delete() }
            } catch (t: Throwable) {
                Log.w(BuildConfig.TAG, "Failed to clean up installed update!", t)
            }
        }
    }

    // Newest Manager in this fork's releases
    private suspend fun fetchInfo() {
        Log.d(BuildConfig.TAG, "Checking for updates...")

        val update = forkReleases.findUpdate()
        if (update == null) {
            Log.d(BuildConfig.TAG, "Already updated to latest version!")
            return
        }

        val newVersion = update.version
        val apkUrl = update.apkUrl
        Log.d(BuildConfig.TAG, "Found an update! $newVersion $apkUrl")
        mainThread {
            val alreadyKnown = targetVersion == newVersion
            targetReleaseUrl = ForkReleasesService.SITE_URL
            targetVersion = newVersion
            targetApkUrl = apkUrl
            // Only pops up by itself on release builds
            if (!alreadyKnown && BuildConfig.RELEASE) showDialog = true
        }
    }

    private fun launchReleasesPage() {
        try {
            Intent(Intent.ACTION_VIEW, targetReleaseUrl!!.toUri())
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                .also(application::startActivity)
        } catch (t: Throwable) {
            Log.w(BuildConfig.TAG, "Failed to open the releases site in browser!", t)
        }
    }
}
