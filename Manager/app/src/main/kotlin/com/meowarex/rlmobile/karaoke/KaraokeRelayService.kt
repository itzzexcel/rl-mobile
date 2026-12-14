package com.meowarex.rlmobile.karaoke

import android.app.Service
import android.content.Intent
import android.os.IBinder

/**
 * Bound Binder + SharedMemory relay service for patched TIDAL.
 * Avoids Android 17 loopback socket restrictions (ACCESS_LOCAL_NETWORK) and
 * keeps QNN Hexagon HTP sessions strictly on-demand (unloads immediately on unbind/OFF).
 * The protocol and the separation pipeline live in [KaraokeRelayEngine].
 */
class KaraokeRelayService : Service() {
    private var engine: KaraokeRelayEngine? = null

    private fun engine(): KaraokeRelayEngine =
        engine ?: synchronized(this) { engine ?: KaraokeRelayEngine(applicationContext).also { engine = it } }

    override fun onBind(intent: Intent?): IBinder = engine().binder

    override fun onUnbind(intent: Intent?): Boolean {
        engine?.unloadAll()
        return false
    }

    override fun onDestroy() {
        engine?.close()
        engine = null
        super.onDestroy()
    }
}
