package com.meowarex.rlmobile.karaoke

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager
import android.os.Build
import android.os.Parcel
import android.os.PowerManager
import android.os.SharedMemory
import android.os.SystemClock
import android.system.OsConstants
import android.util.Log
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.nio.ByteOrder
import kotlin.math.PI
import kotlin.math.abs
import kotlin.math.roundToInt
import kotlin.math.sin

/**
 * Debug builds only. Runs the karaoke self-test without the UI and logs the JSON report under tag KaraokeDebug:
 *   adb shell am broadcast -n com.itzzexcel.rlmobile.debug/com.meowarex.rlmobile.karaoke.KaraokeDebugReceiver
 * --es download karaoke|instrumental starts the automatic model download instead.
 * Optional extras: --es backend qnn|nnapi|auto, --es denoiseBatch 1|2|auto (written to the override files,
 * applied in a fresh process: the receiver kills its process after reporting).
 *
 * --es stems <phase> simulates patched TIDAL end to end through [KaraokeRelayEngine.binder] (same parcels and
 * SharedMemory as the real client) at the real cadence, sampling battery current / voltage / temperature and the
 * thermal status. Phases:
 *   old      TX_SEPARATE_HOP, mode karaoke, 24576-frame hop every 557 ms (old TIDAL patch)
 *   new      TX_SEPARATE_STEMS, 90112-frame hop every 2.04 s, K only
 *   newinst  same with flag bit0 (K + Inst)
 *   idle     no inference, sampling only (baseline)
 *   file     separates in.pcm (s16le stereo 44.1 kHz) from the external files dir, hop by hop like patched TIDAL,
 *            into out_i.pcm (Inst) and out_k.pcm (backing vocals; K with --ez inst false). Nothing is played.
 *   modes    per HTP vote: ms per K, per I, per K+I+denoise (worst case), one hop per second
 * Extras: --ei seconds 30, --es perf <vote> (pin the HTP vote), --es post <vote> (post-run vote),
 * --ez worst true (quiet input: every hop denoised), --es modes burst,balanced,... --ei iters 3.
 * Keep one phase under ~50 s: the broadcast stays open while it runs. Stops early at thermal status MODERATE.
 */
class KaraokeDebugReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val pending = goAsync()
        val app = context.applicationContext
        // --es download karaoke|instrumental: start the automatic model download (progress notification) and return
        intent.getStringExtra("download")?.let { mode ->
            val started = KaraokeModelDownloader.ensureInstalledAsync(app, mode)
            Log.i(TAG, "Automatic download '$mode' started=$started")
            pending.finish()
            return
        }
        Thread {
            try {
                intent.getStringExtra("backend")?.let { v ->
                    val f = File(app.filesDir, "karaoke_backend_override")
                    if (v == "auto") f.delete() else f.writeText(v)
                }
                intent.getStringExtra("denoiseBatch")?.let { v ->
                    val f = File(app.filesDir, "karaoke_denoise_batch")
                    if (v == "auto") f.delete() else f.writeText(v)
                }
                val backend = KaraokeBackend.current(app)
                val stems = intent.getStringExtra("stems")
                if (stems != null) {
                    Log.i(TAG, "Stems simulation '$stems' start: ${backend.vendor} ${backend.socModel} -> ${backend.kind}")
                    val report = StemsSimulation(app, intent).run(stems)
                    Log.i(TAG, "STEMS $report")
                } else {
                    Log.i(TAG, "Self-test start: ${backend.vendor} ${backend.socModel} -> ${backend.kind}")
                    val report = KaraokeLocalServer.runLocalSelfTest(app)
                    Log.i(TAG, "REPORT $report")
                }
            } catch (t: Throwable) {
                Log.e(TAG, "Self-test crashed", t)
            } finally {
                pending.finish()
                // Fresh process next time so backend / batch overrides and cached detection reset
                android.os.Process.killProcess(android.os.Process.myPid())
            }
        }.start()
    }

    /** Client simulation: one [KaraokeRelayEngine] driven through its Binder in-process. */
    private class StemsSimulation(private val app: Context, private val intent: Intent) {
        private val engine = KaraokeRelayEngine(app)
        private val pm = app.getSystemService(PowerManager::class.java)
        private val bm = app.getSystemService(BatteryManager::class.java)
        private val windowFrames = (ModelCatalog.KARAOKE_SPEC.dimT - 1) * ModelCatalog.KARAOKE_SPEC.hopLength
        private val seconds = intent.getIntExtra("seconds", 30)
        private val worst = intent.getBooleanExtra("worst", false)

        // 12 s of synthetic music; windows slide through it like playback does
        private val songFrames = 44100 * 12
        private val song: ShortArray by lazy { makeSong(if (worst) 0.004 else 0.2) }

        fun run(phase: String): String {
            val out = JSONObject().put("phase", phase).put("soc", KaraokeBackend.socModel())
            intent.getStringExtra("perf")?.let { engine.debugPerfMode = it; out.put("perf", it) }
            intent.getStringExtra("post")?.let { engine.debugPostRunMode = it; out.put("post", it) }
            engine.debugForceDenoise = worst
            out.put("worst", worst)
            val shm = SharedMemory.create("karaoke-sim", windowFrames * 4)
            try {
                when (phase) {
                    "old" -> cadence(out, shm, legacy = true, needInst = false, outFrames = 24576)
                    "new" -> cadence(out, shm, legacy = false, needInst = false, outFrames = 90112)
                    "newinst" -> cadence(out, shm, legacy = false, needInst = true, outFrames = 90112)
                    "idle" -> idle(out)
                    "modes" -> modes(out, shm)
                    "file" -> file(out, shm)
                    else -> out.put("error", "unknown phase")
                }
            } finally {
                shm.close()
                engine.close()
            }
            return out.toString()
        }

        private fun makeSong(level: Double): ShortArray {
            val pcm = ShortArray(songFrames * 2)
            val notes = doubleArrayOf(110.0, 164.8, 220.0, 277.2, 329.6, 440.0, 659.3, 880.0)
            var seed = 12345
            for (i in 0 until songFrames) {
                val t = i / 44100.0
                var v = 0.0
                for ((k, f) in notes.withIndex()) v += sin(2 * PI * f * t * (1 + 0.003 * sin(2 * PI * 5.0 * t + k))) / (k + 1)
                seed = seed * 1103515245 + 12345
                val noise = ((seed ushr 8) and 0xffff) / 32768.0 - 1.0
                val beat = if ((i % 22050) < 2000) 1.0 else 0.25
                val s = level * (0.5 * v + 0.3 * noise * beat)
                pcm[i * 2] = (s * 32767).roundToInt().coerceIn(-32768, 32767).toShort()
                pcm[i * 2 + 1] = (s * 0.8 * 32767).roundToInt().coerceIn(-32768, 32767).toShort()
            }
            return pcm
        }

        /** Copies the window ending [hopIndex] hops into the song into the client's SharedMemory. */
        private fun fillWindow(shm: SharedMemory, startFrame: Int) {
            val buf = shm.map(OsConstants.PROT_READ or OsConstants.PROT_WRITE, 0, windowFrames * 4)
            try {
                val sb = buf.order(ByteOrder.LITTLE_ENDIAN).asShortBuffer()
                var pos = 0
                var src = startFrame % songFrames
                while (pos < windowFrames) {
                    val n = minOf(windowFrames - pos, songFrames - src)
                    sb.put(song, src * 2, n * 2)
                    pos += n
                    src = 0
                }
            } finally {
                SharedMemory.unmap(buf)
            }
        }

        private class Hop(val ok: Boolean, val error: String?, val totalMs: Double, val wallMs: Double, val mask: Int)

        /** Same windows as KaraokeAudioProcessor: each hop has 16384 frames of lookahead and silence before the start. */
        private fun file(out: JSONObject, shm: SharedMemory) {
            val dir = app.getExternalFilesDir(null)
            val pcm = File(dir, "in.pcm").readBytes()
            val hop = 90112
            val lookahead = 16384
            val needInst = intent.getBooleanExtra("inst", true)
            if (!prewarm(out, shm, legacy = false, needInst = needInst, outFrames = hop)) return
            var hops = 0
            File(dir, "out_k.pcm").outputStream().use { outK ->
                File(dir, "out_i.pcm").outputStream().use { outI ->
                    val slice = ByteArray(hop * 4)
                    var start = 0
                    while ((start + hop + lookahead) * 4 <= pcm.size) {
                        val from = start + hop + lookahead - windowFrames
                        val buf = shm.map(OsConstants.PROT_READ or OsConstants.PROT_WRITE, 0, windowFrames * 4)
                        try {
                            for (i in 0 until maxOf(0, -from) * 4) buf.put(i, 0)
                            buf.position(maxOf(0, -from) * 4)
                            buf.put(pcm, maxOf(0, from) * 4, (windowFrames - maxOf(0, -from)) * 4)
                            val h = transact(shm, false, needInst, hop, windowFrames - lookahead - hop)
                            if (!h.ok || (needInst && (h.mask and KaraokeRelayEngine.MASK_I) == 0)) {
                                out.put("error", h.error ?: "no Inst stem")
                                return
                            }
                            buf.position(0)
                            buf.get(slice)
                            outK.write(slice)
                            buf.get(slice)
                            outI.write(slice)
                        } finally {
                            SharedMemory.unmap(buf)
                        }
                        start += hop
                        hops++
                    }
                }
            }
            out.put("hops", hops)
        }

        private fun transact(
            shm: SharedMemory,
            legacy: Boolean,
            needInst: Boolean,
            outFrames: Int,
            outStart: Int = windowFrames - 2048 - outFrames,
        ): Hop {
            val data = Parcel.obtain()
            val reply = Parcel.obtain()
            try {
                data.writeInterfaceToken(KaraokeRelayEngine.DESCRIPTOR)
                val code = if (legacy) {
                    data.writeString("karaoke")
                    data.writeInt(windowFrames * 4)
                    data.writeInt(outStart)
                    data.writeInt(outFrames)
                    KaraokeRelayEngine.TX_SEPARATE_HOP
                } else {
                    data.writeInt(windowFrames * 4)
                    data.writeInt(outStart)
                    data.writeInt(outFrames)
                    data.writeInt(if (needInst) (KaraokeRelayEngine.FLAG_NEED_INST or KaraokeRelayEngine.FLAG_CASCADE_B) else 0)
                    KaraokeRelayEngine.TX_SEPARATE_STEMS
                }
                shm.writeToParcel(data, 0)
                val t0 = SystemClock.elapsedRealtimeNanos()
                engine.binder.transact(code, data, reply, 0)
                val wall = (SystemClock.elapsedRealtimeNanos() - t0) / 1e6
                reply.readException()
                return if (reply.readInt() == 1) {
                    reply.readString()
                    val ms = reply.readDouble()
                    val mask = if (legacy) 1 else reply.readInt()
                    Hop(true, null, ms, wall, mask)
                } else {
                    Hop(false, reply.readString(), 0.0, wall, 0)
                }
            } finally {
                data.recycle()
                reply.recycle()
            }
        }

        /** Battery / thermal sampler (250 ms) for the length of a phase. */
        private inner class Sampler : Thread("KaraokeSimSampler") {
            @Volatile var running = true
            var n = 0
            var sumUa = 0.0
            var sumAbsMw = 0.0
            var maxStatus = 0
            private val voltFile = File("/sys/class/power_supply/battery/voltage_now")
            var voltSource = "intent"

            fun voltageUv(): Double {
                try {
                    val v = voltFile.readText().trim().toDouble()
                    voltSource = "sysfs"
                    return v
                } catch (_: Throwable) {}
                val i = app.registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
                return (i?.getIntExtra(BatteryManager.EXTRA_VOLTAGE, 0) ?: 0) * 1000.0
            }

            override fun run() {
                while (running) {
                    val ua = bm?.getIntProperty(BatteryManager.BATTERY_PROPERTY_CURRENT_NOW)?.toDouble() ?: 0.0
                    val uv = voltageUv()
                    sumUa += ua
                    sumAbsMw += abs(ua) * uv / 1e9
                    n++
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q && pm != null) {
                        maxStatus = maxOf(maxStatus, pm.currentThermalStatus)
                    }
                    try { sleep(250) } catch (_: InterruptedException) { break }
                }
            }
        }

        private fun batteryTempC(): Double {
            val i = app.registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
            return (i?.getIntExtra(BatteryManager.EXTRA_TEMPERATURE, 0) ?: 0) / 10.0
        }

        private fun plugged(): Int {
            val i = app.registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
            return i?.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0) ?: 0
        }

        private fun thermalStatus(): Int =
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q && pm != null) pm.currentThermalStatus else -1

        private fun headroom(): Float =
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R && pm != null) pm.getThermalHeadroom(0) else Float.NaN

        private fun putEnergy(out: JSONObject, s: Sampler, t0C: Double, wallMs: Double, h0: Float) {
            out.put("plugged", plugged())
            out.put("samples", s.n)
            out.put("avgCurrentMa", s.sumUa / s.n.coerceAtLeast(1) / 1000.0)
            out.put("avgPowerMw", s.sumAbsMw / s.n.coerceAtLeast(1))
            out.put("voltSource", s.voltSource)
            out.put("battTempStartC", t0C)
            out.put("battTempEndC", batteryTempC())
            out.put("maxThermalStatus", s.maxStatus)
            out.put("headroomStart", h0.toDouble())
            out.put("headroomEnd", headroom().toDouble())
            out.put("wallMs", wallMs)
        }

        private fun idle(out: JSONObject) {
            val s = Sampler()
            val t0C = batteryTempC()
            val h0 = headroom()
            val t0 = SystemClock.elapsedRealtime()
            s.start()
            while (SystemClock.elapsedRealtime() - t0 < seconds * 1000L && thermalStatus() < 2) Thread.sleep(200)
            s.running = false
            s.join()
            putEnergy(out, s, t0C, (SystemClock.elapsedRealtime() - t0).toDouble(), h0)
        }

        /** Sends hops until the Inst session is ready (mask bit1), so the timed run never waits for a load. */
        private fun prewarm(out: JSONObject, shm: SharedMemory, legacy: Boolean, needInst: Boolean, outFrames: Int): Boolean {
            val t0 = SystemClock.elapsedRealtime()
            fillWindow(shm, 0)
            while (SystemClock.elapsedRealtime() - t0 < 20_000) {
                val h = transact(shm, legacy, needInst, outFrames)
                if (!h.ok) {
                    out.put("error", h.error)
                    return false
                }
                if (!needInst || (h.mask and KaraokeRelayEngine.MASK_I) != 0) {
                    out.put("prewarmMs", SystemClock.elapsedRealtime() - t0)
                    return true
                }
                Thread.sleep(500)
            }
            out.put("error", "Inst never became ready")
            return false
        }

        private fun cadence(out: JSONObject, shm: SharedMemory, legacy: Boolean, needInst: Boolean, outFrames: Int) {
            if (!prewarm(out, shm, legacy, needInst, outFrames)) return
            Thread.sleep(1500) // let the post-prewarm vote settle before sampling
            val hopNs = (outFrames * 1e9 / 44100.0).toLong()
            val hops = JSONArray()
            val s = Sampler()
            val t0C = batteryTempC()
            val h0 = headroom()
            var sumMs = 0.0
            var maxMs = 0.0
            var sumOrt = 0.0
            var runs = 0
            var masks = 0
            var late = 0
            var count = 0
            var frame = 0
            var abortedThermal = false
            val start = SystemClock.elapsedRealtimeNanos()
            s.start()
            while (SystemClock.elapsedRealtimeNanos() - start < seconds * 1_000_000_000L) {
                if (thermalStatus() >= 2) { abortedThermal = true; break }
                frame += outFrames
                fillWindow(shm, frame)
                val h = transact(shm, legacy, needInst, outFrames)
                if (!h.ok) { out.put("error", h.error); break }
                count++
                sumMs += h.totalMs
                maxMs = maxOf(maxMs, h.totalMs)
                sumOrt += engine.lastOrtMs
                runs += engine.lastRunCount
                masks = masks or h.mask
                if (h.wallMs > outFrames * 1000.0 / 44100.0) late++
                if (hops.length() < 40) hops.put(JSONObject().put("ms", "%.1f".format(h.totalMs)).put("k", "%.1f".format(engine.lastKMs))
                    .put("i", "%.1f".format(engine.lastIMs)).put("mask", h.mask).put("dn", engine.lastDenoised).put("perf", engine.lastPerfMode))
                // Real cadence: the next window is due one hop after the previous one was due
                val due = start + count * hopNs
                val sleepMs = (due - SystemClock.elapsedRealtimeNanos()) / 1_000_000L
                if (sleepMs > 0) Thread.sleep(sleepMs)
            }
            val wallMs = (SystemClock.elapsedRealtimeNanos() - start) / 1e6
            s.running = false
            s.join()
            out.put("hopsSent", count)
            out.put("avgMs", sumMs / count.coerceAtLeast(1))
            out.put("maxMs", maxMs)
            out.put("late", late)
            out.put("maskOr", masks)
            out.put("modelCalls", runs)
            out.put("npuDutyPct", 100.0 * sumOrt / wallMs)
            out.put("relayDutyPct", 100.0 * sumMs / wallMs)
            out.put("abortedThermal", abortedThermal)
            putEnergy(out, s, t0C, wallMs, h0)
            out.put("hops", hops)
        }

        private fun modes(out: JSONObject, shm: SharedMemory) {
            val list = (intent.getStringExtra("modes") ?: "burst,sustained_high_performance,high_performance,balanced,power_saver,low_power_saver")
                .split(',').map { it.trim() }.filter { it.isNotEmpty() }
            val iters = intent.getIntExtra("iters", 3)
            val quiet = makeSong(0.004)
            val loud = song
            engine.debugForceDenoise = false
            if (!prewarm(out, shm, legacy = false, needInst = true, outFrames = 90112)) return
            val res = JSONArray()
            for (m in list) {
                if (thermalStatus() >= 2) { out.put("abortedThermal", true); break }
                engine.debugPerfMode = m
                var k = 0.0; var i = 0.0; var kiDn = 0.0; var kiDnMax = 0.0; var n = 0
                // One warm-up hop per vote, then timed loud (single pass) and quiet (denoised) hops
                for (it in 0..iters) {
                    copySong(shm, loud)
                    engine.debugForceDenoise = false
                    val a = transact(shm, false, true, 90112)
                    val ka = engine.lastKMs
                    val ia = engine.lastIMs
                    Thread.sleep(1000)
                    copySong(shm, quiet)
                    engine.debugForceDenoise = true
                    val b = transact(shm, false, true, 90112)
                    Thread.sleep(1000)
                    if (it == 0) continue
                    if (!a.ok || !b.ok || (a.mask and 2) == 0 || (b.mask and 2) == 0) {
                        out.put("error_$m", a.error ?: b.error ?: "mask ${a.mask}/${b.mask}")
                        continue
                    }
                    k += ka; i += ia; kiDn += b.totalMs; kiDnMax = maxOf(kiDnMax, b.totalMs); n++
                }
                val e = JSONObject().put("mode", m).put("n", n)
                if (n > 0) {
                    e.put("kMs", k / n).put("iMs", i / n).put("kiDenoiseMs", kiDn / n).put("kiDenoiseMaxMs", kiDnMax)
                }
                Log.i(TAG, "MODE $e")
                res.put(e)
            }
            out.put("modes", res)
        }

        private fun copySong(shm: SharedMemory, pcm: ShortArray) {
            val buf = shm.map(OsConstants.PROT_READ or OsConstants.PROT_WRITE, 0, windowFrames * 4)
            try {
                buf.order(ByteOrder.LITTLE_ENDIAN).asShortBuffer().put(pcm, 0, windowFrames * 2)
            } finally {
                SharedMemory.unmap(buf)
            }
        }
    }

    private companion object {
        const val TAG = "KaraokeDebug"
    }
}
