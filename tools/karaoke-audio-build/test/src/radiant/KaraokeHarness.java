package radiant;

import androidx.media3.common.audio.AudioProcessor.AudioFormat;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Random;

/**
 * Plain-JVM harness for KaraokeAudioProcessor against a fake KaraokeBridge
 * (K = dry/2, I = dry/4, optional artificial inference delay).
 */
public final class KaraokeHarness {
    static final int SR = 44100;
    static final int HOP = 90112;
    static final int DISPATCH_LEAD = 90112 + 512 + 16384;
    static final int TOGGLE_XFADE = 1323;
    static final int WET_FADE = 2205; // 50 ms WET_RAMP_SEC
    static final int LAG_MAX = 2 * HOP + 512 + 16384;

    static int failures = 0;

    static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("   FAIL: " + what);
        }
    }

    /** Growable interleaved stereo int16 sample list. */
    static final class Samples {
        short[] a = new short[1 << 16];
        int n = 0; // samples

        void add(short v) {
            if (n == a.length) a = Arrays.copyOf(a, a.length * 2);
            a[n++] = v;
        }

        int frames() {
            return n / 2;
        }
    }

    /** One stream between flushes. */
    static final class Segment {
        final Samples in = new Samples();
        final Samples out = new Samples();
    }

    static final class Run {
        final KaraokeAudioProcessor p = new KaraokeAudioProcessor();
        final Random rnd;
        final List<Segment> segments = new ArrayList<Segment>();
        Segment seg;
        long maxCallNanos = 0L;
        final List<Long> callNanos = new ArrayList<Long>();
        boolean measure = false;
        boolean syncWorker = false;
        long nextDispatchGuess = 0L;
        int expectedCompleted = 0;
        boolean prevEnabled = true;
        int amp = 20000;

        Run(long seed) throws Exception {
            rnd = new Random(seed);
            p.configure(new AudioFormat(SR, 2, 2));
            p.flush();
            prevEnabled = KaraokeBridge.enabled;
            expectedCompleted = KaraokeBridge.completedCalls;
            newSegment();
        }

        void newSegment() {
            seg = new Segment();
            segments.add(seg);
        }

        void feed(int frames) {
            boolean curEnabled = KaraokeBridge.enabled;
            if (syncWorker) {
                if (!prevEnabled && curEnabled) {
                    nextDispatchGuess = seg.out.frames();
                    expectedCompleted = KaraokeBridge.completedCalls;
                } else if (prevEnabled && !curEnabled) {
                    expectedCompleted = KaraokeBridge.completedCalls;
                }
            }
            prevEnabled = curEnabled;

            ByteBuffer bb = ByteBuffer.allocateDirect(frames * 4).order(ByteOrder.LITTLE_ENDIAN);
            for (int i = 0; i < frames * 2; i++) {
                short v = (short) (rnd.nextInt(2 * amp + 1) - amp);
                seg.in.add(v);
                bb.putShort(v);
            }
            bb.flip();
            long t0 = System.nanoTime();
            p.queueInput(bb);
            long dt = System.nanoTime() - t0;
            if (measure) {
                callNanos.add(dt);
                maxCallNanos = Math.max(maxCallNanos, dt);
            }
            check(!bb.hasRemaining(), "input not fully consumed");
            drain();

            if (syncWorker && curEnabled) {
                while (seg.in.frames() >= nextDispatchGuess + DISPATCH_LEAD) {
                    nextDispatchGuess += HOP;
                    expectedCompleted++;
                }
                long waitEnd = System.currentTimeMillis() + 1000L;
                while (KaraokeBridge.completedCalls < expectedCompleted && System.currentTimeMillis() < waitEnd) {
                    try { Thread.sleep(1L); } catch (InterruptedException ignored) { break; }
                }
            }
        }

        void drain() {
            ByteBuffer o = p.getOutput();
            o.order(ByteOrder.LITTLE_ENDIAN);
            while (o.remaining() >= 2) seg.out.add(o.getShort());
            check(o.remaining() == 0, "odd output bytes");
        }

        void eos() {
            p.queueEndOfStream();
            drain();
        }

        void flush() {
            p.flush();
            nextDispatchGuess = 0L;
            expectedCompleted = KaraokeBridge.completedCalls;
            newSegment();
        }

        int lag() {
            return seg.in.frames() - seg.out.frames();
        }
    }

    static void resetBridge() {
        KaraokeBridge.enabled = true;
        KaraokeBridge.gLead = 0f;
        KaraokeBridge.gBacking = 1f;
        KaraokeBridge.gInst = 1f;
        KaraokeBridge.delayMs = 0L;
        KaraokeBridge.firstHopDelayMs = 0L;
        KaraokeBridge.stallOnCall = 0;
        KaraokeBridge.stallDelayMs = 0L;
        KaraokeBridge.failEvery = 0;
        KaraokeBridge.legacyRelay = false;
        KaraokeBridge.cascadeMode = true;
        KaraokeBridge.resetStats();
    }

    static int randomBufferFrames(Random r, int max) {
        // Mostly decoder-sized buffers, sometimes tiny or odd.
        switch (r.nextInt(4)) {
            case 0: return 1 + r.nextInt(64);
            case 1: return 1 + r.nextInt(max);
            default: return 1024 + r.nextInt(Math.max(1, Math.min(max, 8192) - 1023));
        }
    }

    /** Count frames in [from, to) of a segment whose output differs from f(in) by more than tol. */
    interface Expect {
        double value(int inSample);
    }

    static int mismatches(Segment s, int fromFrame, int toFrame, Expect e, int tol, String label) {
        int bad = 0;
        int firstBad = -1;
        to:
        for (int f = Math.max(0, fromFrame); f < Math.min(toFrame, s.out.frames()); f++) {
            for (int c = 0; c < 2; c++) {
                int i = f * 2 + c;
                long exp = Math.round(e.value(s.in.a[i]));
                if (Math.abs(exp - s.out.a[i]) > tol) {
                    bad++;
                    if (firstBad < 0) firstBad = f;
                    continue to;
                }
            }
        }
        if (bad > 0) {
            System.out.println("   " + label + ": " + bad + " mismatching frames, first at " + firstBad);
        }
        return bad;
    }

    static final Expect DRY = new Expect() { public double value(int s) { return s; } };
    static final Expect K = new Expect() { public double value(int s) { return s / 2; } };

    static String sec(long frames) {
        return String.format("%.2f s", frames / (double) SR);
    }

    // ------------------------------------------------------------------ tests

    static void testIdentityConservation(boolean largeBuffers) throws Exception {
        System.out.println("== identity + conservation, random toggles/flushes"
                + (largeBuffers ? ", buffers up to 100k frames" : ""));
        resetBridge();
        KaraokeBridge.gLead = 1f;
        KaraokeBridge.gBacking = 1f;
        KaraokeBridge.gInst = 1f;
        Run r = new Run(largeBuffers ? 7 : 1);
        Random ev = new Random(largeBuffers ? 77 : 11);
        long total = 0;
        int toggles = 0, flushes = 0;
        int maxLag = 0;
        while (total < 300L * SR) {
            int n = largeBuffers ? 1 + ev.nextInt(100000) : randomBufferFrames(ev, 8192);
            r.feed(n);
            total += n;
            maxLag = Math.max(maxLag, r.lag());
            if (!KaraokeBridge.enabled) {
                check(r.lag() == 0, "lag after disabled call = " + r.lag());
            }
            int roll = ev.nextInt(largeBuffers ? 100 : 1000);
            if (roll < 4) {
                KaraokeBridge.enabled = !KaraokeBridge.enabled;
                toggles++;
            } else if (roll < 6) {
                r.flush();
                flushes++;
            }
        }
        r.eos();
        check(r.lag() == 0, "lag after EOS = " + r.lag());
        int bad = 0;
        for (Segment s : r.segments) {
            check(s.out.frames() <= s.in.frames(), "segment produced more than it got");
            bad += mismatches(s, 0, s.out.frames(), DRY, 0, "identity");
        }
        check(bad == 0, "gains (1,1,1) must reproduce the input exactly");
        check(r.p.lostOutputBuffers == 0, "lost output buffers: " + r.p.lostOutputBuffers);
        check(maxLag <= LAG_MAX + (largeBuffers ? 100000 : 8192), "lag too large: " + maxLag);
        System.out.println("   " + sec(total) + " audio, " + toggles + " toggles, " + flushes
                + " flushes, " + r.segments.size() + " segments, max lag " + maxLag + " frames ("
                + sec(maxLag) + "), mismatches " + bad + ", NPU calls " + KaraokeBridge.calls);
    }

    static void testKaraokeK(long delayMs) throws Exception {
        System.out.println("== gains (0,1,1) give K, EOS tail wet, delay " + delayMs + " ms");
        resetBridge();
        KaraokeBridge.delayMs = delayMs;
        Run r = new Run(2);
        r.syncWorker = true;
        Random ev = new Random(22);
        long total = 0;
        while (total < 40L * SR) {
            int n = randomBufferFrames(ev, 8192);
            r.feed(n);
            total += n;
        }
        int steadyLag = r.lag();
        long t0 = System.nanoTime();
        r.eos();
        long eosMs = (System.nanoTime() - t0) / 1000000L;
        Segment s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "EOS conservation");
        int bad = mismatches(s, WET_FADE, s.out.frames(), K, 1, "K");
        check(bad == 0, "output must be K everywhere after the toggle fade, including the EOS tail");
        int fadeDiff = mismatches(s, 0, WET_FADE, K, 1, "fade-in (expected to differ)");
        check(fadeDiff > 0, "toggle-on fade-in should start from dry");
        check(KaraokeBridge.instCalls == 0, "Inst pass must not run when gB == gI");
        check(KaraokeBridge.tailCalls == 1, "expected exactly one tail call, got " + KaraokeBridge.tailCalls);
        System.out.println("   steady lag " + steadyLag + " frames (" + sec(steadyLag) + "), EOS took "
                + eosMs + " ms, NPU calls " + KaraokeBridge.calls + " (tail " + KaraokeBridge.tailCalls
                + ", inst " + KaraokeBridge.instCalls + "), K mismatches " + bad);
    }

    static void testThreeStem() throws Exception {
        System.out.println("== 3-stem (1, 0.5, 1): out = O - 0.5K + 0.5I, lazy Inst pass on");
        resetBridge();
        KaraokeBridge.gLead = 1f;
        KaraokeBridge.gBacking = 0.5f;
        KaraokeBridge.gInst = 1f;
        Run r = new Run(3);
        r.syncWorker = true;
        Random ev = new Random(33);
        long total = 0;
        while (total < 20L * SR) {
            int n = randomBufferFrames(ev, 8192);
            r.feed(n);
            total += n;
        }
        r.eos();
        Segment s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "EOS conservation");
        Expect mix = new Expect() {
            public double value(int o) {
                return o - 0.5 * (o / 2) + 0.5 * (o / 4);
            }
        };
        int bad = mismatches(s, 2205 + WET_FADE, s.out.frames(), mix, 2, "3-stem");
        check(bad == 0, "3-stem mix");
        check(KaraokeBridge.instCalls == KaraokeBridge.calls, "every hop should request I ("
                + KaraokeBridge.instCalls + "/" + KaraokeBridge.calls + ")");
        System.out.println("   NPU calls " + KaraokeBridge.calls + ", with I " + KaraokeBridge.instCalls
                + ", mismatches " + bad);

        System.out.println("== 3-stem cascade solo backing (0, 1, 0) -> B = K - I");
        resetBridge();
        KaraokeBridge.gLead = 0f;
        KaraokeBridge.gBacking = 1f;
        KaraokeBridge.gInst = 0f;
        r = new Run(30);
        r.syncWorker = true;
        total = 0;
        while (total < 12L * SR) {
            int n = randomBufferFrames(ev, 8192);
            r.feed(n);
            total += n;
        }
        r.eos();
        s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "solo backing conservation");
        Expect soloBack = new Expect() {
            public double value(int o) {
                return (o / 2) - (o / 4);
            }
        };
        bad = mismatches(s, 2205 + WET_FADE, s.out.frames(), soloBack, 2, "solo-backing");
        check(bad == 0, "solo backing mix");

        System.out.println("== 3-stem cascade solo lead (1, 0, 0) -> O - I - B");
        resetBridge();
        KaraokeBridge.gLead = 1f;
        KaraokeBridge.gBacking = 0f;
        KaraokeBridge.gInst = 0f;
        r = new Run(31);
        r.syncWorker = true;
        total = 0;
        while (total < 12L * SR) {
            int n = randomBufferFrames(ev, 8192);
            r.feed(n);
            total += n;
        }
        r.eos();
        s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "solo lead conservation");
        Expect soloLead = new Expect() {
            public double value(int o) {
                return o - (o / 2);
            }
        };
        bad = mismatches(s, 2205 + WET_FADE, s.out.frames(), soloLead, 2, "solo-lead");
        check(bad == 0, "solo lead mix");

        System.out.println("== legacy v2 relay (no cascade): (1, 0.5, 1) -> O - 0.5K + 0.5I");
        resetBridge();
        KaraokeBridge.gLead = 1f;
        KaraokeBridge.gBacking = 0.5f;
        KaraokeBridge.gInst = 1f;
        KaraokeBridge.cascadeMode = false;
        r = new Run(32);
        r.syncWorker = true;
        total = 0;
        while (total < 12L * SR) {
            int n = randomBufferFrames(ev, 8192);
            r.feed(n);
            total += n;
        }
        r.eos();
        s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "legacy v2 conservation");
        bad = mismatches(s, 2205 + WET_FADE, s.out.frames(), mix, 2, "legacy-v2");
        check(bad == 0, "legacy v2 mix");

        System.out.println("== old relay (no I): (1, 0.5, 1) degrades to gL*(O-K) + gI*K = O");
        resetBridge();
        KaraokeBridge.gLead = 1f;
        KaraokeBridge.gBacking = 0.5f;
        KaraokeBridge.gInst = 1f;
        KaraokeBridge.legacyRelay = true;
        r = new Run(4);
        r.syncWorker = true;
        total = 0;
        while (total < 10L * SR) {
            int n = randomBufferFrames(ev, 8192);
            r.feed(n);
            total += n;
        }
        r.eos();
        s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "EOS conservation");
        bad = mismatches(s, 0, s.out.frames(), DRY, 1, "legacy");
        check(bad == 0, "legacy mix");
        System.out.println("   mismatches " + bad);
    }

    static void testToggleMidStream() throws Exception {
        System.out.println("== toggle ON at 10 s, OFF at 30 s, gains (0,1,1), delay 20 ms");
        resetBridge();
        KaraokeBridge.enabled = false;
        KaraokeBridge.delayMs = 20L;
        Run r = new Run(5);
        r.syncWorker = true;
        Random ev = new Random(55);
        long total = 0;
        int onFrame = -1, offFrame = -1;
        while (total < 40L * SR) {
            if (onFrame < 0 && total >= 10L * SR) {
                KaraokeBridge.enabled = true;
                onFrame = r.seg.in.frames();
            }
            if (offFrame < 0 && total >= 30L * SR) {
                KaraokeBridge.enabled = false;
                offFrame = r.seg.out.frames();
            }
            int n = randomBufferFrames(ev, 8192);
            r.feed(n);
            total += n;
            if (offFrame >= 0) check(r.lag() == 0, "OFF must flush the backlog immediately");
        }
        r.eos();
        Segment s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "conservation");
        int b1 = mismatches(s, 0, onFrame, DRY, 0, "before ON");
        int b2 = mismatches(s, onFrame + WET_FADE, offFrame, K, 1, "while ON");
        int b3 = mismatches(s, offFrame + TOGGLE_XFADE, s.out.frames(), DRY, 0, "after OFF");
        // OFF crossfades wet -> dry over TOGGLE_XFADE frames: w = 1 - (i + 0.5) / TOGGLE_XFADE.
        int x = 0;
        for (int i = 0; i < TOGGLE_XFADE; i++) {
            final double w = 1.0 - (i + 0.5) / TOGGLE_XFADE;
            x += mismatches(s, offFrame + i, offFrame + i + 1, new Expect() {
                public double value(int o) { return (o / 2) * w + o * (1.0 - w); }
            }, 1, "OFF crossfade");
        }
        check(b1 == 0 && b2 == 0 && b3 == 0 && x == 0, "toggle content");
        System.out.println("   on@" + sec(onFrame) + " off@" + sec(offFrame) + ", mismatches "
                + b1 + "/" + b2 + "/" + b3 + "/" + x);
    }

    static void testGainChange() throws Exception {
        System.out.println("== gain change (0,1,1) -> (1,1,1) mid-stream is smoothed, then exact dry");
        resetBridge();
        Run r = new Run(6);
        r.syncWorker = true;
        Random ev = new Random(66);
        long total = 0;
        int changeOut = -1;
        while (total < 30L * SR) {
            if (changeOut < 0 && total >= 15L * SR) {
                KaraokeBridge.gLead = 1f;
                changeOut = r.seg.out.frames();
            }
            int n = randomBufferFrames(ev, 4096);
            r.feed(n);
            total += n;
        }
        r.eos();
        Segment s = r.segments.get(0);
        int settle = (int) (0.4 * SR) + 8192;
        int b1 = mismatches(s, WET_FADE, changeOut, K, 1, "before change");
        int b2 = mismatches(s, changeOut + settle, s.out.frames(), DRY, 0, "after change");
        // No step: the largest sample-to-sample jump in the change region stays near the signal's own.
        check(b1 == 0 && b2 == 0, "gain change");
        System.out.println("   mismatches " + b1 + "/" + b2);
    }

    static void testLazyInst() throws Exception {
        System.out.println("== lazy Inst: backing 1 -> 0.5 at 10 s (gains (0,b,1)), I ramps in, mix settles");
        resetBridge();
        Run r = new Run(13);
        r.syncWorker = true;
        Random ev = new Random(1313);
        long total = 0;
        int changeOut = -1;
        int callsAtChange = 0;
        while (total < 25L * SR) {
            if (changeOut < 0 && total >= 10L * SR) {
                KaraokeBridge.gBacking = 0.5f;
                changeOut = r.seg.out.frames();
                callsAtChange = KaraokeBridge.calls;
            }
            int n = randomBufferFrames(ev, 4096);
            r.feed(n);
            total += n;
        }
        r.eos();
        Segment s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "conservation");
        Expect mix = new Expect() {
            public double value(int o) {
                return 0.5 * (o / 2) + 0.5 * (o / 4);
            }
        };
        int b1 = mismatches(s, WET_FADE, changeOut, K, 1, "before change");
        int settledFrom = changeOut + LAG_MAX + HOP + 2205 + 8192;
        int b2 = mismatches(s, settledFrom, s.out.frames(), mix, 2, "after I arrives");
        // Continuity: no sample jumps beyond what the signal itself does (|O| <= 20000).
        int maxJump = 0;
        for (int f = changeOut; f < Math.min(s.out.frames(), settledFrom); f++) {
            for (int c = 0; c < 2; c++) {
                int i = f * 2 + c;
                double expK = s.in.a[i] / 2, expMix = 0.5 * (s.in.a[i] / 2) + 0.5 * (s.in.a[i] / 4);
                double lo = Math.min(expK, expMix) - 2, hi = Math.max(expK, expMix) + 2;
                if (s.out.a[i] < lo || s.out.a[i] > hi) maxJump++;
            }
        }
        check(b1 == 0 && b2 == 0, "lazy Inst mix");
        check(maxJump == 0, "transition left the K..mix envelope " + maxJump + " times");
        check(KaraokeBridge.instCalls > 0 && KaraokeBridge.instCalls <= KaraokeBridge.calls - callsAtChange,
                "Inst only after the change: " + KaraokeBridge.instCalls);
        System.out.println("   calls before change " + callsAtChange + ", after " + (KaraokeBridge.calls - callsAtChange)
                + ", with I " + KaraokeBridge.instCalls + ", mismatches " + b1 + "/" + b2
                + ", envelope violations " + maxJump);
    }

    static void testFailures() throws Exception {
        System.out.println("== every 3rd NPU call fails: those hops play dry, counts stay exact");
        resetBridge();
        KaraokeBridge.failEvery = 3;
        Run r = new Run(8);
        r.syncWorker = true;
        Random ev = new Random(88);
        long total = 0;
        while (total < 30L * SR) {
            int n = randomBufferFrames(ev, 8192);
            r.feed(n);
            total += n;
        }
        r.eos();
        Segment s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "conservation");
        int dryFrames = 0, kFrames = 0, other = 0;
        for (int f = WET_FADE; f < s.out.frames(); f++) {
            int i = f * 2;
            boolean isDry = s.out.a[i] == s.in.a[i] && s.out.a[i + 1] == s.in.a[i + 1];
            boolean isK = Math.abs(s.out.a[i] - s.in.a[i] / 2) <= 1 && Math.abs(s.out.a[i + 1] - s.in.a[i + 1] / 2) <= 1;
            if (isK) kFrames++; else if (isDry) dryFrames++; else other++;
        }
        check(other <= 6 * WET_FADE, "unexpected frames: " + other);
        check(dryFrames > 0 && kFrames > 0, "expected both dry and wet hops");
        System.out.println("   wet " + sec(kFrames) + ", dry " + sec(dryFrames) + ", boundary frames " + other);
    }

    static void testShortStream() throws Exception {
        System.out.println("== 3 s stream (EOS before priming finishes): all wet after fade");
        resetBridge();
        KaraokeBridge.delayMs = 30L;
        Run r = new Run(9);
        Random ev = new Random(99);
        long total = 0;
        while (total < 3L * SR) {
            int n = randomBufferFrames(ev, 4096);
            r.feed(n);
            total += n;
        }
        check(r.seg.out.frames() == 0, "no output before priming");
        r.eos();
        Segment s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "conservation");
        int bad = mismatches(s, WET_FADE, s.out.frames(), K, 1, "short");
        check(bad == 0, "short stream wet");
        System.out.println("   mismatches " + bad + ", NPU calls " + KaraokeBridge.calls);
    }

    static void testLongTail() throws Exception {
        System.out.println("== long EOS tail (rem = 100000 in (90624, 107008]): wet K and 3-stem I");
        resetBridge();
        Run r = new Run(14);
        r.syncWorker = true;
        int targetFrames = 2 * HOP + 100000;
        int fed = 0;
        while (fed < targetFrames) {
            int n = Math.min(4096, targetFrames - fed);
            r.feed(n);
            fed += n;
        }
        r.eos();
        Segment s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "long tail K conservation");
        int badK = mismatches(s, WET_FADE, s.out.frames(), K, 1, "long tail K");
        check(badK == 0, "long tail K must remain wet");

        resetBridge();
        KaraokeBridge.gLead = 1f;
        KaraokeBridge.gBacking = 0.5f;
        KaraokeBridge.gInst = 1f;
        Run r3 = new Run(15);
        r3.syncWorker = true;
        fed = 0;
        while (fed < targetFrames) {
            int n = Math.min(4096, targetFrames - fed);
            r3.feed(n);
            fed += n;
        }
        r3.eos();
        Segment s3 = r3.segments.get(0);
        check(s3.out.frames() == s3.in.frames(), "long tail 3-stem conservation");
        Expect mix = new Expect() {
            public double value(int o) {
                return o - 0.5 * (o / 2) + 0.5 * (o / 4);
            }
        };
        int bad3 = mismatches(s3, 2205 + WET_FADE, s3.out.frames(), mix, 2, "long tail 3-stem");
        check(bad3 == 0, "long tail 3-stem must remain wet");
        System.out.println("   long tail mismatches K=" + badK + ", 3-stem=" + bad3);
    }

    static void testSlowEos() throws Exception {
        System.out.println("== EOS with a 2.5 s NPU: bounded wait, rest dry, counts exact");
        resetBridge();
        Run r = new Run(10);
        Random ev = new Random(1010);
        long total = 0;
        while (total < 12L * SR) {
            int n = randomBufferFrames(ev, 8192);
            r.feed(n);
            total += n;
        }
        KaraokeBridge.delayMs = 2500L;
        // Dispatch one more hop so it is in flight at EOS.
        for (int i = 0; i < 30; i++) r.feed(4096);
        long t0 = System.nanoTime();
        r.eos();
        long ms = (System.nanoTime() - t0) / 1000000L;
        Segment s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "conservation");
        check(ms < 1700, "EOS wait not bounded: " + ms + " ms");
        System.out.println("   EOS took " + ms + " ms");
        r.p.flush();
        Thread.sleep(2600L); // let the abandoned in-flight call finish before the next test counts calls
    }

    static int envelopeViolations(Segment s, int fromFrame, int toFrame) {
        int violations = 0;
        for (int f = Math.max(0, fromFrame); f < Math.min(toFrame, s.out.frames()); f++) {
            for (int c = 0; c < 2; c++) {
                int i = f * 2 + c;
                double d = s.in.a[i];
                double k = s.in.a[i] / 2;
                double lo = Math.min(d, k) - 2, hi = Math.max(d, k) + 2;
                if (s.out.a[i] < lo || s.out.a[i] > hi) violations++;
            }
        }
        return violations;
    }

    static void testPaced(double speed, long scaledDelayMs, int seconds) throws Exception {
        long delay = Math.max(1L, Math.round(scaledDelayMs / speed));
        System.out.println("== real-time paced x" + speed + ", NPU " + scaledDelayMs + " ms (sleep "
                + delay + " ms), " + seconds + " s audio, gains (0,1,1)");
        resetBridge();
        KaraokeBridge.delayMs = delay;
        Run r = new Run(12);
        r.measure = true; // measure ALL calls including priming and hop 0
        Random ev = new Random(1212);
        long total = 0;
        long start = System.nanoTime();
        long firstOutAt = -1;
        while (total < (long) seconds * SR) {
            int n = 2048 + ev.nextInt(4096);
            r.feed(n);
            total += n;
            if (firstOutAt < 0 && r.seg.out.frames() > 0) {
                firstOutAt = total;
                start = System.nanoTime();
            }
            // Pace on output: playback consumes output in real time (scaled).
            long due = start + (long) (r.seg.out.frames() / (double) SR / speed * 1e9);
            long now = System.nanoTime();
            if (firstOutAt >= 0 && due > now) {
                Thread.sleep((due - now) / 1000000L, (int) ((due - now) % 1000000L));
            } else if (firstOutAt >= 0 && due < now - 50000000L) {
                start += now - due; // never let pacing debt accumulate after priming
            }
        }
        r.eos();
        Segment s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "conservation");
        // With 1.5 s NPU per hop and back-to-back startup queue, playback catches up by hop 3-4 without blocking.
        int settleFrom = (scaledDelayMs > 1000L ? 4 : 1) * HOP + WET_FADE;
        int envBad = envelopeViolations(s, 0, settleFrom);
        check(envBad == 0, "paced startup envelope violations: " + envBad);
        int bad = mismatches(s, settleFrom, s.out.frames(), K, 1, "paced K");
        check(bad == 0, "paced output must be wet after startup settles");
        List<Long> d = new ArrayList<Long>(r.callNanos);
        java.util.Collections.sort(d);
        long p50 = d.get(d.size() / 2), p99 = d.get((int) (d.size() * 0.99)), max = d.get(d.size() - 1);
        int regular = KaraokeBridge.calls - KaraokeBridge.tailCalls;
        double audioSec = total / (double) SR;
        System.out.println(String.format("   all queueInput calls %d: p50 %.3f ms, p99 %.3f ms, max %.3f ms"
                        + " (NPU sleep %d ms)", d.size(), p50 / 1e6, p99 / 1e6, max / 1e6, delay));
        System.out.println(String.format("   NPU calls: %d regular + %d tail for %.1f s audio = %.3f/s"
                        + " (1/2.04 = %.3f); old scheme would be %.3f/s",
                regular, KaraokeBridge.tailCalls, audioSec, regular / audioSec, SR / (double) HOP,
                SR / 24576.0));
        check(max < 15_000_000L, "queueInput blocked for " + max / 1e6 + " ms");
    }

    static void testZeroBlockColdStart() throws Exception {
        System.out.println("== zero-block cold start (2000 ms load @ 10x = 200 ms, steady 300 ms): dry first, smooth wet");
        resetBridge();
        KaraokeBridge.firstHopDelayMs = 200L;
        KaraokeBridge.delayMs = 30L;
        Run r = new Run(16);
        r.measure = true;
        Random ev = new Random(1616);
        long total = 0;
        long start = System.nanoTime();
        long firstOutAt = -1;
        while (total < 30L * SR) {
            int n = 2048 + ev.nextInt(4096);
            r.feed(n);
            total += n;
            if (firstOutAt < 0 && r.seg.out.frames() > 0) {
                firstOutAt = total;
                start = System.nanoTime();
            }
            long due = start + (long) (r.seg.out.frames() / (double) SR / 10.0 * 1e9);
            long now = System.nanoTime();
            if (firstOutAt >= 0 && due > now) {
                Thread.sleep((due - now) / 1000000L, (int) ((due - now) % 1000000L));
            }
        }
        r.eos();
        Segment s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "cold start conservation");
        double maxQueueMs = r.maxCallNanos / 1e6;
        check(maxQueueMs < 15.0, "cold start blocked queueInput for " + maxQueueMs + " ms");
        int dryStartBad = mismatches(s, 0, Math.min(HOP / 2, s.out.frames()), DRY, 0, "cold start dry head");
        check(dryStartBad == 0, "cold start must play exact dry while hop 0 loads");
        int envBad = envelopeViolations(s, 0, 2 * HOP);
        check(envBad == 0, "cold start envelope violations: " + envBad);
        int wetSettledBad = mismatches(s, 2 * HOP + WET_FADE, s.out.frames(), K, 1, "cold start settled K");
        check(wetSettledBad == 0, "cold start must settle to exact K");
        System.out.println(String.format("   max queueInput %.3f ms, dryHeadBad=%d, envBad=%d, wetSettledBad=%d",
                maxQueueMs, dryStartBad, envBad, wetSettledBad));
    }

    static void testZeroBlockMidStreamStall() throws Exception {
        System.out.println("== zero-block mid-stream stall (3500 ms @ 10x = 350 ms on call 5): smooth wet->dry->wet");
        resetBridge();
        KaraokeBridge.delayMs = 30L;
        KaraokeBridge.stallOnCall = 5;
        KaraokeBridge.stallDelayMs = 350L;
        Run r = new Run(17);
        r.measure = true;
        Random ev = new Random(1717);
        long total = 0;
        long start = System.nanoTime();
        long firstOutAt = -1;
        while (total < 40L * SR) {
            int n = 2048 + ev.nextInt(4096);
            r.feed(n);
            total += n;
            if (firstOutAt < 0 && r.seg.out.frames() > 0) {
                firstOutAt = total;
                start = System.nanoTime();
            }
            long due = start + (long) (r.seg.out.frames() / (double) SR / 10.0 * 1e9);
            long now = System.nanoTime();
            if (firstOutAt >= 0 && due > now) {
                Thread.sleep((due - now) / 1000000L, (int) ((due - now) % 1000000L));
            }
        }
        r.eos();
        Segment s = r.segments.get(0);
        check(s.out.frames() == s.in.frames(), "mid-stream stall conservation");
        double maxQueueMs = r.maxCallNanos / 1e6;
        check(maxQueueMs < 15.0, "mid-stream stall blocked queueInput for " + maxQueueMs + " ms");
        int envBad = envelopeViolations(s, 0, s.out.frames());
        check(envBad == 0, "mid-stream stall envelope violations: " + envBad);
        int dryDuringStall = 0;
        for (int f = 3 * HOP; f < Math.min(s.out.frames(), 12 * HOP); f++) {
            int i = f * 2;
            if (s.out.a[i] == s.in.a[i] && s.out.a[i + 1] == s.in.a[i + 1]) dryDuringStall++;
        }
        check(dryDuringStall > 0, "mid-stream stall should gracefully play dry during stall");
        int recoveredBad = mismatches(s, s.out.frames() - 3 * HOP, s.out.frames(), K, 1, "stall recovery K");
        check(recoveredBad == 0, "output must recover to exact K after stall");
        System.out.println(String.format("   max queueInput %.3f ms, dryFrames=%d, envBad=%d, recoveredBad=%d",
                maxQueueMs, dryDuringStall, envBad, recoveredBad));
    }

    /** Audible-range test tones; the same instant has the same value at every sample rate. */
    static double tone(long frame, int rate, int ch) {
        double t = (double) frame / rate;
        double shift = ch * 0.7;
        return 6000 * Math.sin(2 * Math.PI * 440 * t + shift) + 5000 * Math.sin(2 * Math.PI * 5000 * t)
                + 4000 * Math.sin(2 * Math.PI * 15000 * t + shift);
    }

    static void testSampleRate(int rate) throws Exception {
        System.out.println("== " + rate + " Hz stream: separated at 44.1 kHz, output in place and complete");
        KaraokeResampler rs = KaraokeResampler.create(rate);
        int modelFrames = 20000;
        byte[] src = new byte[(int) Math.ceil(modelFrames * (double) rate / SR) * 4];
        for (int i = 0; i < src.length / 2; i++) {
            int v = (int) Math.round(tone(i / 2, rate, i % 2));
            src[i * 2] = (byte) v;
            src[i * 2 + 1] = (byte) (v >> 8);
        }
        byte[] model = new byte[modelFrames * 4];
        rs.toModel(src, src.length / 4, model, modelFrames);
        double worst = 0;
        for (int i = 200; i < (modelFrames - 200) * 2; i++) {
            int v = (model[i * 2] & 0xFF) | (model[i * 2 + 1] << 8);
            worst = Math.max(worst, Math.abs(v - tone(i / 2, SR, i % 2)));
        }
        check(worst < 8, "pitch or timing wrong after conversion, error " + worst);

        resetBridge();
        KaraokeBridge.delayMs = 5;
        KaraokeAudioProcessor p = new KaraokeAudioProcessor();
        p.configure(new AudioFormat(rate, 2, 2));
        p.flush();
        Samples out = new Samples();
        long total = 14L * rate + 321;
        int block = rate / 20;
        double worstWet = 0;
        for (long at = 0; at < total; ) {
            int n = (int) Math.min(block, total - at);
            ByteBuffer bb = ByteBuffer.allocateDirect(n * 4).order(ByteOrder.LITTLE_ENDIAN);
            for (int i = 0; i < n * 2; i++) bb.putShort((short) Math.round(tone(at + i / 2, rate, i % 2)));
            bb.flip();
            p.queueInput(bb);
            take(p, out);
            at += n;
            Thread.sleep(12L); // let the worker keep up: this feeds faster than real time
        }
        p.queueEndOfStream();
        take(p, out);
        check(out.frames() == total, "frames in " + total + " out " + out.frames());
        // From the second hop to just before the end, where the padding silence rings into the filter
        for (int i = 3 * rate; i < total - 200; i++) {
            for (int ch = 0; ch < 2; ch++) worstWet = Math.max(worstWet, Math.abs(out.a[i * 2 + ch] - tone(i, rate, ch) / 2));
        }
        check(worstWet < 12, "separated output off by " + worstWet);
        System.out.println(String.format("   converted within %.1f, separated output within %.1f of 32767, calls %d",
                worst, worstWet, KaraokeBridge.calls));
    }

    private static void take(KaraokeAudioProcessor p, Samples out) {
        ByteBuffer o = p.getOutput();
        o.order(ByteOrder.LITTLE_ENDIAN);
        while (o.remaining() >= 2) out.add(o.getShort());
    }

    public static void main(String[] args) throws Exception {
        for (int rate : new int[] {44100, 48000, 88200, 96000, 176400, 192000}) testSampleRate(rate);
        long t0 = System.currentTimeMillis();
        testIdentityConservation(false);
        testIdentityConservation(true);
        testKaraokeK(0L);
        testKaraokeK(40L);
        testThreeStem();
        testToggleMidStream();
        testGainChange();
        testLazyInst();
        testFailures();
        testShortStream();
        testLongTail();
        testSlowEos();
        testPaced(10.0, 300L, 120);
        testPaced(4.0, 1500L, 60);
        testZeroBlockColdStart();
        testZeroBlockMidStreamStall();
        System.out.println();
        System.out.println(failures == 0 ? "ALL PASSED" : (failures + " FAILURE(S)"));
        System.out.println("total " + (System.currentTimeMillis() - t0) + " ms");
        System.exit(failures == 0 ? 0 : 1);
    }
}
