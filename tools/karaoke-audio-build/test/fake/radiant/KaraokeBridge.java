package radiant;

/**
 * Test double for radiant.KaraokeBridge with the static API KaraokeAudioProcessor uses.
 * "Separation" is exact and position-checkable: K = window/2, I = window/4 (per sample, truncated).
 */
public final class KaraokeBridge {
    public static final int STEMS_K = 1;
    public static final int STEMS_I = 2;
    public static final int STEMS_B = 4;
    public static final int STEM_LEAD = 0;
    public static final int STEM_BACKING = 1;
    public static final int STEM_INST = 2;

    public static volatile boolean enabled = true;
    public static volatile float gLead = 0f, gBacking = 1f, gInst = 1f;
    public static volatile long delayMs = 0L;
    public static volatile long firstHopDelayMs = 0L;
    public static volatile int stallOnCall = 0;
    public static volatile long stallDelayMs = 0L;
    /** Every n-th call fails (returns 0) when > 0. */
    public static volatile int failEvery = 0;
    /** Relay without the Inst model (old Manager): never returns I. */
    public static volatile boolean legacyRelay = false;
    /** Cascade mode (true = returns STEMS_B | STEMS_I with B = K - I; false = legacy STEMS_K | STEMS_I). */
    public static volatile boolean cascadeMode = true;

    public static volatile int calls = 0;
    public static volatile int completedCalls = 0;
    public static volatile int instCalls = 0;
    public static volatile int tailCalls = 0;
    public static volatile long busyNanos = 0L;

    private KaraokeBridge() {}

    public static void resetStats() {
        calls = 0;
        completedCalls = 0;
        instCalls = 0;
        tailCalls = 0;
        busyNanos = 0L;
    }

    public static boolean isEnabled() {
        return enabled;
    }

    public static float getEffectiveGain(int stem) {
        switch (stem) {
            case STEM_LEAD: return gLead;
            case STEM_BACKING: return gBacking;
            case STEM_INST: return gInst;
            default: return 0f;
        }
    }

    public static boolean needsInstPass() {
        return Math.abs(gBacking - gInst) > 0.01f;
    }

    public static int separateStems(byte[] window, int windowBytes, int outStartFrame, int outFrames,
                                    boolean needInst, byte[] kOut, byte[] iOut) {
        long t0 = System.nanoTime();
        int n = ++calls;
        if (outFrames != 90112 + 512) {
            tailCalls++;
        }
        long d = delayMs;
        if (n == 1 && firstHopDelayMs > 0) {
            d = firstHopDelayMs;
        }
        if (stallOnCall > 0 && n == stallOnCall && stallDelayMs > 0) {
            d = stallDelayMs;
        }
        if (d > 0) {
            try {
                Thread.sleep(d);
            } catch (InterruptedException ignored) {
            }
        }
        if (windowBytes != 261120 * 4 || outStartFrame < 0 || (outStartFrame + outFrames) * 4 > windowBytes) {
            completedCalls++;
            throw new IllegalStateException("bad request start=" + outStartFrame + " frames=" + outFrames);
        }
        if (failEvery > 0 && n % failEvery == 0) {
            busyNanos += System.nanoTime() - t0;
            completedCalls++;
            return 0;
        }
        if (kOut == null || kOut.length < outFrames * 4) {
            busyNanos += System.nanoTime() - t0;
            return 0;
        }
        boolean doI = needInst && !legacyRelay && iOut != null && iOut.length >= outFrames * 4;
        boolean doB = doI && cascadeMode;
        if (doI) instCalls++;
        for (int i = 0; i < outFrames * 2; i++) {
            int off = (outStartFrame * 4) + i * 2;
            int s = (window[off] & 0xFF) | (window[off + 1] << 8);
            int k = s / 2;
            int iv = s / 4;
            int slot0 = doB ? (k - iv) : k;
            kOut[i * 2] = (byte) slot0;
            kOut[i * 2 + 1] = (byte) (slot0 >> 8);
            if (doI) {
                iOut[i * 2] = (byte) iv;
                iOut[i * 2 + 1] = (byte) (iv >> 8);
            }
        }
        busyNanos += System.nanoTime() - t0;
        completedCalls++;
        return (doB ? STEMS_B : STEMS_K) | (doI ? STEMS_I : 0);
    }
}
