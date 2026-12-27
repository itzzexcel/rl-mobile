package com.meowarex.rlmobile.karaoke

import kotlin.math.abs
import kotlin.math.max
import kotlin.math.min

/**
 * Keeps separated stems inside 16-bit range. On loud masters a stem can peak well above the mix it came from
 * (1.4x full scale measured), and cutting those peaks off is heard as crackle. This lowers the level for a few
 * milliseconds around each peak instead. Quieter audio passes through unchanged.
 */
internal object PeakLimiter {
    private const val CEILING = 0.985f

    /** Frames on each side of a peak over which the gain moves (about 5 ms). */
    private const val REACH = 220

    /** Gain per frame for [frames] stereo frames, or null when nothing exceeds the ceiling. */
    fun gains(left: FloatArray, right: FloatArray, frames: Int): FloatArray? {
        var peak = 0f
        for (i in 0 until frames) peak = max(peak, max(abs(left[i]), abs(right[i])))
        if (peak <= CEILING) return null

        // Lowest gain needed within REACH frames of each frame
        val held = FloatArray(frames) { 1f }
        for (i in 0 until frames) {
            val p = max(abs(left[i]), abs(right[i]))
            if (p <= CEILING) continue
            val g = CEILING / p
            for (j in max(0, i - REACH)..min(frames - 1, i + REACH)) if (g < held[j]) held[j] = g
        }

        // A moving average as wide as the hold never rises above the gain a peak needs
        val out = FloatArray(frames)
        var sum = 0.0
        for (j in -REACH..REACH) sum += held[j.coerceIn(0, frames - 1)]
        for (i in 0 until frames) {
            out[i] = (sum / (2 * REACH + 1)).toFloat()
            sum += held[(i + REACH + 1).coerceIn(0, frames - 1)] - held[(i - REACH).coerceIn(0, frames - 1)]
        }
        return out
    }
}
