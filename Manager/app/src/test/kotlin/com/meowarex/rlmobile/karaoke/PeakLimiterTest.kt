package com.meowarex.rlmobile.karaoke

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import kotlin.math.abs
import kotlin.math.sin

class PeakLimiterTest {
    private fun tone(frames: Int, amp: (Int) -> Float) = FloatArray(frames) { amp(it) * sin(it * 0.06f) }

    @Test
    fun quietAudioIsUntouched() {
        val x = tone(10_000) { 0.9f }
        assertNull(PeakLimiter.gains(x, x, x.size))
    }

    @Test
    fun peaksStayInRangeAndTheRestIsUnchanged() {
        // Peaks in the middle and at both edges
        val x = tone(20_000) { if (it < 300 || it in 9_000..9_500 || it > 19_800) 1.41f else 0.5f }
        val quiet = FloatArray(x.size)
        val g = PeakLimiter.gains(x, quiet, x.size)!!
        for (i in x.indices) assertTrue("frame $i", abs(x[i] * g[i]) <= 0.99f)
        assertEquals(1f, g[5_000], 1e-4f)
        assertEquals(1f, g[15_000], 1e-4f)
        for (i in 1 until g.size) assertTrue("step at $i", abs(g[i] - g[i - 1]) < 0.002f)
    }
}
