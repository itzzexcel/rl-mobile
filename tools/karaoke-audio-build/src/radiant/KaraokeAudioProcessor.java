package radiant;

import android.util.Log;

import androidx.media3.common.audio.AudioProcessor;
import androidx.media3.common.audio.BaseAudioProcessor;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayDeque;
import java.util.Iterator;
import java.util.LinkedList;

/**
 * Unobfuscated Media3 BaseAudioProcessor hook for TIDAL ExoPlayer.
 *
 * Keeps a dry PCM history ring and, every 2.04 s hop, sends a 5.92 s STFT context window over
 * Android Binder + SharedMemory to the Hexagon HTP NPU. The relay returns K (instrumental +
 * backing vocals) and, only while the backing and instrumental gains differ, I (instrumental).
 * Output is the 3-stem mix gL*(O-K) + gB*(K-I) + gI*I with exact 1:1 input-to-output frame
 * conservation across ON/OFF toggles, flushes and end of stream.
 *
 * Scheduling: output lags input by about two hops plus the lookahead, so hop k+1 is separated
 * while hop k plays and the playback thread does not wait for the NPU in steady state.
 */
public final class KaraokeAudioProcessor extends BaseAudioProcessor {
    private static final String TAG = "RLKaraokeAudio";

    private static final int ENCODING_PCM_16BIT = 2;
    private static final int ENCODING_PCM_FLOAT = 4;
    private static final int ENCODING_PCM_24BIT_MEDIA3 = 21;
    private static final int ENCODING_PCM_24BIT_LEGACY = 536870912;
    private static final int ENCODING_PCM_32BIT_MEDIA3 = 22;
    private static final int ENCODING_PCM_32BIT_LEGACY = 805306368;

    /** Model context window (frames), fixed by the MDX-Net export. */
    private static final int WINDOW_FRAMES = 261120;
    private static final int WINDOW_BYTES = WINDOW_FRAMES * 4;
    /** Output frames per NPU call: 2.04 s at 44.1 kHz, a multiple of the 1024-frame STFT hop. */
    private static final int HOP_FRAMES = 90112;
    /** Future context after each hop's output slice (0.37 s). */
    private static final int LOOKAHEAD_FRAMES = 16384;
    private static final int XFADE_FRAMES = 512;
    private static final int XFADE_BYTES = XFADE_FRAMES * 4;
    /**
     * Output starts once two hops are dispatched, so the steady-state lag is just under
     * PRIME_HOPS * HOP + XFADE + LOOKAHEAD = 197120 frames (4.47 s).
     */
    private static final int PRIME_HOPS = 2;
    /** Dry history ring at 44.1 kHz. Must hold the lag plus one input buffer (lag < 197120 frames). */
    private static final int RING_FRAMES = 393216;
    private static final int TOGGLE_XFADE_FRAMES = 1323;
    /** Hops queued or running on the worker before dispatch skips a hop. */
    private static final int MAX_IN_FLIGHT = 3;
    /** Total time end of stream may wait for in-flight hops plus the tail separation. */
    private static final long EOS_WAIT_MS = 1500L;
    private static final float GAIN_SMOOTH_SEC = 0.03f;
    private static final float INST_RAMP_SEC = 0.05f;
    private static final float WET_RAMP_SEC = 0.05f;
    private static final float GAIN_SNAP = 1e-4f;
    private static final int POOL_MAX_WINDOWS = 4;
    private static final int POOL_MAX_STEMS = 8;

    /**
     * One hop moving through pending -> worker -> ready -> playing. It owns its pooled arrays until
     * it is released exactly once by whoever drops or finishes it.
     */
    private static final class Hop {
        final int generation;
        /** Sample rate of the window and stems. */
        final int rate;
        /** Global frame index of the first output frame. */
        final long startFrame;
        /** Output frames this hop covers (HOP_FRAMES, or the end-of-stream tail length). */
        final int frames;
        /** Frames requested from the relay (frames + XFADE for regular hops). */
        final int sliceFrames;
        final int outStartInWindow;
        final boolean needInst;
        boolean isCascadeB;
        byte[] window;
        /** K (or B when isCascadeB) slice, null when separation failed: the hop then plays dry. */
        byte[] k;
        /** I slice, null when the Inst pass did not run for this hop. */
        byte[] inst;

        Hop(int generation, int rate, long startFrame, int frames, int sliceFrames, int outStartInWindow,
            boolean needInst, byte[] window, byte[] k, byte[] inst) {
            this.generation = generation;
            this.rate = rate;
            this.startFrame = startFrame;
            this.frames = frames;
            this.sliceFrames = sliceFrames;
            this.outStartInWindow = outStartInWindow;
            this.needInst = needInst;
            this.window = window;
            this.k = k;
            this.inst = inst;
        }

        long endFrame() {
            return startFrame + frames;
        }
    }

    /** Fixed-size byte[] recycler shared by the playback and worker threads. */
    private static final class BufferPool {
        private final int size;
        private final int max;
        private final ArrayDeque<byte[]> free = new ArrayDeque<byte[]>();

        BufferPool(int size, int max) {
            this.size = size;
            this.max = max;
        }

        synchronized byte[] acquire() {
            byte[] b = free.pollFirst();
            return b != null ? b : new byte[size];
        }

        synchronized void release(byte[] b) {
            if (b != null && b.length == size && free.size() < max) {
                free.addFirst(b);
            }
        }

        synchronized void clear() {
            free.clear();
        }
    }

    // The sizes above in frames of the current stream; applyRate() changes them together with the pools.
    private int rate = KaraokeResampler.MODEL_RATE;
    private int windowFrames = WINDOW_FRAMES;
    private int hopFrames = HOP_FRAMES;
    private int lookaheadFrames = LOOKAHEAD_FRAMES;
    private int ringFrames = RING_FRAMES;
    private int ringBytes = RING_FRAMES * 4;
    /** Frames requested per hop: the hop plus the crossfade into the next one. */
    private int sliceFramesAtRate = HOP_FRAMES + XFADE_FRAMES;
    /** Input needed past a hop's first output frame before that hop can be dispatched. */
    private int leadFrames = HOP_FRAMES + XFADE_FRAMES + LOOKAHEAD_FRAMES;
    private volatile BufferPool windowPool = new BufferPool(WINDOW_BYTES, POOL_MAX_WINDOWS);
    private volatile BufferPool stemPool = new BufferPool((HOP_FRAMES + XFADE_FRAMES) * 4, POOL_MAX_STEMS);

    // Worker-thread-only sample rate conversion, for streams that are not 44.1 kHz.
    private KaraokeResampler resampler = null;
    private byte[] modelWindow = null;
    private byte[] modelK = new byte[0];
    private byte[] modelI = new byte[0];

    private final Object queueLock = new Object();
    private final LinkedList<Hop> pendingQueue = new LinkedList<Hop>();
    private final LinkedList<Hop> readyQueue = new LinkedList<Hop>();
    private volatile int generation = 0;
    /** Hop the worker is separating right now (guarded by queueLock). */
    private Hop busyHop = null;

    private boolean workerStarted = false;
    // Worker-thread-only crossfade state: the XFADE frames past the previous hop's end.
    private final byte[] workerPrevTailK = new byte[XFADE_BYTES];
    private final byte[] workerPrevTailI = new byte[XFADE_BYTES];
    private long workerPrevEnd = -1L;
    private int workerPrevGen = -1;
    private boolean workerPrevHasI = false;
    private boolean workerPrevIsB = false;

    private byte[] dryHistory = null;
    private long totalFramesIn = 0L;
    private long totalFramesOut = 0L;
    private long nextDispatchStartFrame = 0L;
    /** Waiting for chunks that start before this frame already timed out once: go dry instead. */
    private long noWaitBeforeFrame = Long.MIN_VALUE;

    private byte[] scratchPcm16 = new byte[16384];
    private byte[] mixSliceScratch = new byte[32768];
    private byte[] drainScratch = null;

    private boolean primed = false;
    private boolean wasEnabled = false;
    private Hop activeOut = null;
    /** Previous completed hop kept only across its XFADE tail so a late next hop fades wet->dry smoothly. */
    private Hop fadeOutHop = null;

    // Mixer state (playback thread only).
    private boolean gainsInit = false;
    private float smLead = 1f;
    private float smBacking = 1f;
    private float smInst = 1f;
    /** 0..1 availability of the Inst stem; ramps in when hops with I follow hops without. */
    private float instAvail = 0f;
    /** 0..1 dry->wet mix; 0 = dry, ramps smoothly to 1 when wet stems are ready. */
    private float wetMix = 0f;
    private float gainCoef = 1f;
    private float instStep = 1f;
    private float wetStep = 1f;
    private int coefRate = -1;

    public KaraokeAudioProcessor() {
        // Zero background threads while Karaoke is OFF.
    }

    // ------------------------------------------------------------------ worker

    private synchronized void ensureWorkerStarted() {
        if (workerStarted) {
            return;
        }
        workerStarted = true;
        Thread worker = new Thread(new Runnable() {
            @Override
            public void run() {
                workerLoop();
            }
        }, "Karaoke-HTP-Worker");
        worker.setDaemon(true);
        worker.start();
    }

    private void workerLoop() {
        while (true) {
            Hop task;
            synchronized (queueLock) {
                while (pendingQueue.isEmpty()) {
                    try {
                        queueLock.wait();
                    } catch (InterruptedException e) {
                        return;
                    }
                }
                task = pendingQueue.pollFirst();
                busyHop = task;
                queueLock.notifyAll();
            }
            if (task.generation != generation) {
                releaseHop(task);
                synchronized (queueLock) {
                    busyHop = null;
                    queueLock.notifyAll();
                }
                continue;
            }

            int mask;
            try {
                boolean wantInst = task.needInst || KaraokeBridge.needsInstPass();
                if (wantInst && task.inst == null) {
                    task.inst = acquireStem(task.sliceFrames);
                }
                mask = separate(task, wantInst);
            } catch (Throwable t) {
                // Never let the worker die with busyHop set: this hop just plays dry.
                Log.w(TAG, "separateStems threw: " + t);
                mask = 0;
            }
            windowPool.release(task.window);
            task.window = null;
            finishSeparatedHop(task, mask);

            synchronized (queueLock) {
                busyHop = null;
                if (task.generation == generation && KaraokeBridge.isEnabled()) {
                    readyQueue.addLast(task);
                } else {
                    releaseHop(task);
                }
                queueLock.notifyAll();
            }
        }
    }

    /** Worker thread: separates the hop's window into its stem buffers, at 44.1 kHz whatever the stream's rate is. */
    private int separate(Hop task, boolean wantInst) {
        if (task.rate == KaraokeResampler.MODEL_RATE) {
            return KaraokeBridge.separateStems(task.window, WINDOW_BYTES, task.outStartInWindow,
                    task.sliceFrames, wantInst, task.k, task.inst);
        }
        if (resampler == null || resampler.rate != task.rate) {
            resampler = KaraokeResampler.create(task.rate);
            if (resampler == null) {
                Log.w(TAG, "Unsupported sample rate " + task.rate + "; playing dry");
                return 0;
            }
        }
        if (modelWindow == null) modelWindow = new byte[WINDOW_BYTES];
        resampler.toModel(task.window, task.window.length / 4, modelWindow, WINDOW_FRAMES);
        int start = resampler.modelStart(task.outStartInWindow);
        int frames = resampler.modelEnd(task.outStartInWindow + task.sliceFrames, WINDOW_FRAMES) - start;
        if (modelK.length < frames * 4) modelK = new byte[frames * 4];
        if (wantInst && modelI.length < frames * 4) modelI = new byte[frames * 4];
        int mask = KaraokeBridge.separateStems(modelWindow, WINDOW_BYTES, start, frames, wantInst, modelK,
                wantInst ? modelI : null);
        if ((mask & (KaraokeBridge.STEMS_K | KaraokeBridge.STEMS_B)) != 0) {
            resampler.toStream(modelK, frames, start, task.k, task.outStartInWindow, task.sliceFrames);
        }
        if ((mask & KaraokeBridge.STEMS_I) != 0 && task.inst != null) {
            resampler.toStream(modelI, frames, start, task.inst, task.outStartInWindow, task.sliceFrames);
        }
        return mask;
    }

    private byte[] acquireStem(int frames) {
        byte[] b = stemPool.acquire();
        return b.length >= frames * 4 ? b : new byte[frames * 4];
    }

    /** Playback thread, queues already cleared. */
    private void applyRate(int newRate) {
        if (newRate <= 0 || newRate == rate) return;
        rate = newRate;
        double scale = (double) newRate / KaraokeResampler.MODEL_RATE;
        windowFrames = (int) Math.ceil(WINDOW_FRAMES * scale);
        hopFrames = (int) Math.round(HOP_FRAMES * scale);
        lookaheadFrames = (int) Math.round(LOOKAHEAD_FRAMES * scale);
        ringFrames = (int) Math.ceil(RING_FRAMES * scale);
        ringBytes = ringFrames * 4;
        sliceFramesAtRate = hopFrames + XFADE_FRAMES;
        leadFrames = sliceFramesAtRate + lookaheadFrames;
        windowPool = new BufferPool(windowFrames * 4, POOL_MAX_WINDOWS);
        stemPool = new BufferPool(sliceFramesAtRate * 4, POOL_MAX_STEMS);
        dryHistory = null;
    }

    /** Worker thread: crossfades hop boundaries and keeps the next boundary's tail. */
    private void finishSeparatedHop(Hop task, int mask) {
        boolean hasK = (mask & KaraokeBridge.STEMS_K) != 0;
        boolean hasI = (mask & KaraokeBridge.STEMS_I) != 0 && task.inst != null;
        boolean hasB = (mask & KaraokeBridge.STEMS_B) != 0 && hasI;
        if (!hasK && !hasB) {
            stemPool.release(task.k);
            stemPool.release(task.inst);
            task.k = null;
            task.inst = null;
            task.isCascadeB = false;
            workerPrevGen = -1;
            return;
        }
        task.isCascadeB = hasB;
        if (!hasI && task.inst != null) {
            stemPool.release(task.inst);
            task.inst = null;
        }
        boolean contiguous = workerPrevGen == task.generation && workerPrevEnd == task.startFrame;
        int xf = Math.min(XFADE_FRAMES, task.frames);
        if (contiguous) {
            if (workerPrevIsB == hasB) {
                crossfadeInPlace(workerPrevTailK, task.k, xf);
            }
            if (hasI && workerPrevHasI) {
                crossfadeInPlace(workerPrevTailI, task.inst, xf);
            }
        }
        if (task.sliceFrames >= task.frames + XFADE_FRAMES) {
            System.arraycopy(task.k, task.frames * 4, workerPrevTailK, 0, XFADE_BYTES);
            if (hasI) {
                System.arraycopy(task.inst, task.frames * 4, workerPrevTailI, 0, XFADE_BYTES);
            }
            workerPrevGen = task.generation;
            workerPrevEnd = task.endFrame();
            workerPrevHasI = hasI;
            workerPrevIsB = hasB;
        } else {
            workerPrevGen = -1;
        }
    }

    private void releaseHop(Hop h) {
        if (h == null) return;
        windowPool.release(h.window);
        stemPool.release(h.k);
        stemPool.release(h.inst);
        h.window = null;
        h.k = null;
        h.inst = null;
    }

    private static void crossfadeInPlace(byte[] prevTail, byte[] nextHead, int frames) {
        for (int i = 0; i < frames; i++) {
            float alpha = (i + 0.5f) / (float) frames;
            float inv = 1f - alpha;
            int idx = i * 4;
            blendStereoSample(prevTail, idx, nextHead, idx, inv, alpha, nextHead, idx);
        }
    }

    private static void blendStereoSample(
            byte[] srcA, int offA,
            byte[] srcB, int offB,
            float weightA, float weightB,
            byte[] dst, int dstOff) {
        int lA = (srcA[offA] & 0xFF) | (srcA[offA + 1] << 8);
        int lB = (srcB[offB] & 0xFF) | (srcB[offB + 1] << 8);
        int rA = (srcA[offA + 2] & 0xFF) | (srcA[offA + 3] << 8);
        int rB = (srcB[offB + 2] & 0xFF) | (srcB[offB + 3] << 8);
        int l = Math.round(lA * weightA + lB * weightB);
        int r = Math.round(rA * weightA + rB * weightB);
        putSample(dst, dstOff, l);
        putSample(dst, dstOff + 2, r);
    }

    private static int sampleAt(byte[] b, int off) {
        return (b[off] & 0xFF) | (b[off + 1] << 8);
    }

    private static void putSample(byte[] dst, int off, int v) {
        if (v < -32768) v = -32768; else if (v > 32767) v = 32767;
        dst[off] = (byte) (v & 0xFF);
        dst[off + 1] = (byte) ((v >> 8) & 0xFF);
    }

    // ------------------------------------------------------------------ Media3 hooks

    @Override
    public AudioFormat onConfigure(AudioFormat inputAudioFormat) throws UnhandledAudioFormatException {
        if (inputAudioFormat == null || inputAudioFormat.channelCount != 2) {
            return AudioFormat.NOT_SET;
        }
        if (!isSupportedEncoding(inputAudioFormat.encoding)) {
            return AudioFormat.NOT_SET;
        }
        Log.i(TAG, "onConfigure sr=" + inputAudioFormat.sampleRate
                + " ch=" + inputAudioFormat.channelCount
                + " enc=" + inputAudioFormat.encoding);
        return new AudioFormat(inputAudioFormat.sampleRate, 2, ENCODING_PCM_16BIT);
    }

    private static boolean isSupportedEncoding(int enc) {
        return enc == ENCODING_PCM_16BIT
                || enc == ENCODING_PCM_FLOAT
                || enc == ENCODING_PCM_24BIT_MEDIA3
                || enc == ENCODING_PCM_24BIT_LEGACY
                || enc == ENCODING_PCM_32BIT_MEDIA3
                || enc == ENCODING_PCM_32BIT_LEGACY;
    }

    @Override
    public void queueInput(ByteBuffer inputBuffer) {
        int remaining = inputBuffer.remaining();
        int pcm16Bytes = remaining > 0 ? convertInputToPcm16(inputBuffer) : 0;
        boolean enabled = KaraokeBridge.isEnabled();

        if (!enabled) {
            if (wasEnabled) {
                wasEnabled = false;
                drainWetToDryOnDisable(pcm16Bytes);
                return;
            }
            if (pcm16Bytes > 0) {
                appendToHistory(scratchPcm16, 0, pcm16Bytes);
                totalFramesIn += (pcm16Bytes / 4);
                totalFramesOut = totalFramesIn;
                ByteBuffer out = replaceOutputBuffer(pcm16Bytes);
                out.put(scratchPcm16, 0, pcm16Bytes);
                out.flip();
            }
            return;
        }

        ensureWorkerStarted();
        if (!wasEnabled) {
            wasEnabled = true;
            clearQueuesLocked();
            nextDispatchStartFrame = totalFramesOut;
            gainsInit = false;
        }

        if (pcm16Bytes > 0) {
            int offsetBytes = 0;
            while (offsetBytes < pcm16Bytes) {
                long neededEnd = nextDispatchStartFrame + leadFrames;
                long framesUntil = neededEnd - totalFramesIn;
                if (framesUntil > 0L) {
                    int takeBytes = (int) Math.min(framesUntil * 4L, (long) (pcm16Bytes - offsetBytes));
                    appendToHistory(scratchPcm16, offsetBytes, takeBytes);
                    totalFramesIn += (takeBytes / 4);
                    offsetBytes += takeBytes;
                }
                if (totalFramesIn >= neededEnd) {
                    dispatchHop();
                }
            }
        }

        if (!primed) {
            // Start output only once hop k+1 is already on its way, so later hops are computed
            // while the previous one plays. Playback never blocks: if a hop is not back yet, it
            // plays dry and fades in smoothly once ready.
            if (nextDispatchStartFrame - totalFramesOut < (long) PRIME_HOPS * hopFrames) {
                return;
            }
            primed = true;
        }

        if (pcm16Bytes > 0) {
            int frames = pcm16Bytes / 4;
            ByteBuffer out = replaceOutputBuffer(pcm16Bytes);
            emitFrames(out, frames, 0L, true);
            out.flip();
        }
    }

    /** Copies the window that ends at totalFramesIn and queues the hop that starts at nextDispatchStartFrame. */
    private void dispatchHop() {
        long start = nextDispatchStartFrame;
        nextDispatchStartFrame += hopFrames;
        if (!hasDispatchSlot(start)) {
            return; // worker far behind: this hop plays dry
        }
        byte[] window = windowPool.acquire();
        readHistoryWindow(totalFramesIn - windowFrames, windowFrames, window, 0);
        boolean needInst = KaraokeBridge.needsInstPass();
        Hop hop = new Hop(generation, rate, start, hopFrames, sliceFramesAtRate, (windowFrames - lookaheadFrames - sliceFramesAtRate),
                needInst, window, stemPool.acquire(), needInst ? stemPool.acquire() : null);
        enqueueHop(hop);
    }

    /** Separates [nextDispatchStartFrame, totalFramesIn) with a window padded by LOOKAHEAD zero frames. */
    private void dispatchTail() {
        long start = nextDispatchStartFrame;
        long rem = totalFramesIn - start;
        if (rem <= 0L) {
            return;
        }
        int frames = (int) Math.min(rem, (long) leadFrames);
        nextDispatchStartFrame = start + frames;
        byte[] window = windowPool.acquire();
        int historyFrames = windowFrames - lookaheadFrames;
        readHistoryWindow(totalFramesIn - historyFrames, historyFrames, window, 0);
        java.util.Arrays.fill(window, historyFrames * 4, window.length, (byte) 0);
        int outStart = historyFrames - frames;
        boolean needInst = KaraokeBridge.needsInstPass();
        byte[] kBuf = acquireStem(frames);
        byte[] iBuf = needInst ? acquireStem(frames) : null;
        Hop hop = new Hop(generation, rate, start, frames, frames, outStart,
                needInst, window, kBuf, iBuf);
        enqueueHop(hop);
    }

    private boolean hasDispatchSlot(long startFrame) {
        synchronized (queueLock) {
            if (pendingQueue.size() + (busyHop != null ? 1 : 0) >= MAX_IN_FLIGHT) {
                Log.w(TAG, "NPU worker behind; hop at frame " + startFrame + " plays dry");
                return false;
            }
            return KaraokeBridge.isEnabled();
        }
    }

    private void enqueueHop(Hop hop) {
        synchronized (queueLock) {
            if (hop.generation == generation && KaraokeBridge.isEnabled()) {
                pendingQueue.addLast(hop);
                queueLock.notifyAll();
                return;
            }
        }
        releaseHop(hop);
    }

    // ------------------------------------------------------------------ output

    /**
     * Writes exactly {@code frames} frames starting at totalFramesOut into {@code out}: the wet
     * mix where a separated hop covers the position, the dry history elsewhere. Waits (bounded by
     * {@code deadlineMs}) only for a hop that covers the position and is still being separated.
     */
    private void emitFrames(ByteBuffer out, int frames, long deadlineMs, boolean updateGains) {
        if (updateGains) {
            refreshGainTargets();
        }
        int left = frames;
        while (left > 0) {
            long p = totalFramesOut;
            Hop chunk = chunkCovering(p, deadlineMs);
            int n;
            if (chunk == null) {
                long until = dryUntil;
                n = (int) Math.min((long) left, Math.max(1L, until - p));
                emitDry(out, p, n);
            } else {
                int off = (int) (p - chunk.startFrame);
                n = Math.min(chunk.frames - off, left);
                if (chunk.k == null) {
                    emitDry(out, p, n);
                } else {
                    if (fadeOutHop != null) {
                        releaseHop(fadeOutHop);
                        fadeOutHop = null;
                    }
                    emitMixed(out, p, chunk, off, n);
                }
                if (off + n >= chunk.frames) {
                    if (activeOut == chunk) {
                        activeOut = null;
                    }
                    if (chunk.k != null && chunk.sliceFrames > chunk.frames && wetMix > 0f) {
                        if (fadeOutHop != null) {
                            releaseHop(fadeOutHop);
                        }
                        fadeOutHop = chunk;
                    } else {
                        releaseHop(chunk);
                    }
                }
            }
            totalFramesOut += n;
            left -= n;
        }
    }

    /** Set by chunkCovering when it returns null: first frame that may have a wet chunk. */
    private long dryUntil = Long.MAX_VALUE;

    private Hop chunkCovering(long p, long deadlineMs) {
        Hop a = activeOut;
        if (a != null) {
            if (a.generation == generation && p >= a.startFrame && p < a.endFrame()) {
                return a;
            }
            activeOut = null;
            releaseHop(a);
        }
        int myGen = generation;
        synchronized (queueLock) {
            while (true) {
                while (!readyQueue.isEmpty()) {
                    Hop h = readyQueue.peekFirst();
                    if (h.generation != myGen || h.endFrame() <= p) {
                        readyQueue.pollFirst();
                        releaseHop(h);
                        continue;
                    }
                    break;
                }
                Hop head = readyQueue.peekFirst();
                if (head != null && head.startFrame <= p) {
                    readyQueue.pollFirst();
                    queueLock.notifyAll();
                    activeOut = head;
                    return head;
                }
                long nextWet = head != null ? head.startFrame : Long.MAX_VALUE;
                Hop covering = null;
                if (busyHop != null && busyHop.generation == myGen) {
                    if (busyHop.startFrame <= p && p < busyHop.endFrame()) covering = busyHop;
                    else if (busyHop.startFrame > p) nextWet = Math.min(nextWet, busyHop.startFrame);
                }
                for (Iterator<Hop> it = pendingQueue.iterator(); it.hasNext(); ) {
                    Hop h = it.next();
                    if (h.generation != myGen) continue;
                    if (h.startFrame <= p && p < h.endFrame()) covering = h;
                    else if (h.startFrame > p) nextWet = Math.min(nextWet, h.startFrame);
                }
                if (covering == null) {
                    dryUntil = nextWet;
                    return null;
                }
                if (deadlineMs <= 0L) {
                    // Never stall playback while the worker separates: play dry and pick up wet as soon as ready.
                    dryUntil = Math.min(covering.endFrame(), nextWet);
                    return null;
                }
                long now = System.currentTimeMillis();
                if (p < noWaitBeforeFrame || now >= deadlineMs || generation != myGen
                        || !KaraokeBridge.isEnabled()) {
                    if (now >= deadlineMs) {
                        noWaitBeforeFrame = covering.endFrame();
                        Log.w(TAG, "Hop at frame " + covering.startFrame + " not ready in time; playing dry");
                    }
                    dryUntil = Math.min(covering.endFrame(), nextWet);
                    return null;
                }
                try {
                    queueLock.wait(Math.min(20L, deadlineMs - now));
                } catch (InterruptedException ignored) {
                    dryUntil = covering.endFrame();
                    return null;
                }
            }
        }
    }

    private void emitPureDry(ByteBuffer out, long startFrame, int frames) {
        int bytes = frames * 4;
        ensureMixScratchCapacity(bytes);
        readHistoryWindow(startFrame, frames, mixSliceScratch, 0);
        out.put(mixSliceScratch, 0, bytes);
    }

    private void emitDry(ByteBuffer out, long startFrame, int frames) {
        if (fadeOutHop != null && fadeOutHop.k != null && wetMix > 0f) {
            long tailStart = fadeOutHop.endFrame();
            long tailEnd = fadeOutHop.startFrame + fadeOutHop.sliceFrames;
            if (startFrame >= tailStart && startFrame < tailEnd) {
                int tailAvail = (int) Math.min((long) frames, tailEnd - startFrame);
                int tailOff = (int) (startFrame - fadeOutHop.startFrame);
                float tailStep = 1f / Math.max(1, (int) (tailEnd - tailStart));
                int tailBytes = tailAvail * 4;
                ensureMixScratchCapacity(tailBytes);
                readHistoryWindow(startFrame, tailAvail, mixSliceScratch, 0);
                float coef = gainCoef;
                for (int f = 0; f < tailAvail; f++) {
                    smLead = smooth(smLead, tgtLead, coef);
                    smBacking = smooth(smBacking, tgtBacking, coef);
                    smInst = smooth(smInst, tgtInst, coef);
                    wetMix = Math.max(0f, wetMix - tailStep);
                    int idx = f * 4;
                    for (int ch = 0; ch < 4; ch += 2) {
                        int dry = sampleAt(mixSliceScratch, idx + ch);
                        putSample(mixSliceScratch, idx + ch,
                                wetSampleAt(fadeOutHop, tailOff + f, ch, dry, wetMix));
                    }
                }
                out.put(mixSliceScratch, 0, tailBytes);
                if (startFrame + tailAvail >= tailEnd || wetMix <= 0f) {
                    wetMix = 0f;
                    releaseHop(fadeOutHop);
                    fadeOutHop = null;
                }
                if (tailAvail < frames) {
                    emitPureDry(out, startFrame + tailAvail, frames - tailAvail);
                }
                return;
            }
            releaseHop(fadeOutHop);
            fadeOutHop = null;
        }
        wetMix = 0f;
        emitPureDry(out, startFrame, frames);
    }

    private void refreshGainTargets() {
        int sr = inputAudioFormat != null && inputAudioFormat.sampleRate > 0 ? inputAudioFormat.sampleRate : 44100;
        if (sr != coefRate) {
            coefRate = sr;
            gainCoef = (float) (1.0 - Math.exp(-1.0 / (GAIN_SMOOTH_SEC * sr)));
            instStep = 1f / Math.max(1f, INST_RAMP_SEC * sr);
            wetStep = 1f / Math.max(1f, WET_RAMP_SEC * sr);
        }
        tgtLead = clamp01(KaraokeBridge.getEffectiveGain(KaraokeBridge.STEM_LEAD));
        tgtBacking = clamp01(KaraokeBridge.getEffectiveGain(KaraokeBridge.STEM_BACKING));
        tgtInst = clamp01(KaraokeBridge.getEffectiveGain(KaraokeBridge.STEM_INST));
        if (!gainsInit) {
            gainsInit = true;
            smLead = tgtLead;
            smBacking = tgtBacking;
            smInst = tgtInst;
        }
    }

    private float tgtLead = 0f;
    private float tgtBacking = 1f;
    private float tgtInst = 1f;

    private static float clamp01(float v) {
        if (v != v) return 0f;
        return v < 0f ? 0f : (v > 1f ? 1f : v);
    }

    private boolean gainsSettled() {
        return smLead == tgtLead && smBacking == tgtBacking && smInst == tgtInst;
    }

    /**
     * Cascade (isCascadeB && hasI): k holds B = KARA_2(O - I), inst holds I.
     *   out = gL*O + (gI-gL)*I + ((gB-gL) + (1-a)*(gI-gB))*B
     * Legacy: k holds K, inst holds I (optional).
     *   out = gL*O + (gB-gL)*K + (gI-gB)*(K + a*(I-K))
     */
    private void emitMixed(ByteBuffer out, long p, Hop chunk, int off, int frames) {
        int bytes = frames * 4;
        ensureMixScratchCapacity(bytes);
        byte[] k = chunk.k;
        byte[] inst = chunk.inst;
        int kOff = off * 4;
        boolean hasI = inst != null;
        boolean cascade = chunk.isCascadeB && hasI;

        if (wetMix >= 1f && gainsSettled()
                && (!hasI || instAvail >= 1f || smBacking == smInst)) {
            if (!hasI) instAvail = 0f;
            float gL = smLead, gB = smBacking, gI = smInst;
            if (gL == 1f && gB == 1f && gI == 1f) {
                emitPureDry(out, p, frames);
                return;
            }
            if (!cascade && gL == 0f && gB == 1f && gI == 1f) {
                out.put(k, kOff, bytes);
                return;
            }
            if (cascade && instAvail >= 1f && gL == 0f && gB == 1f && gI == 0f) {
                out.put(k, kOff, bytes);
                return;
            }
            if (hasI && gL == 0f && gB == 0f && gI == 1f) {
                out.put(inst, kOff, bytes);
                return;
            }
        }

        readHistoryWindow(p, frames, mixSliceScratch, 0);
        float coef = gainCoef;
        for (int f = 0; f < frames; f++) {
            smLead = smooth(smLead, tgtLead, coef);
            smBacking = smooth(smBacking, tgtBacking, coef);
            smInst = smooth(smInst, tgtInst, coef);
            if (hasI) {
                if (instAvail < 1f) {
                    instAvail = Math.min(1f, instAvail + instStep);
                }
            } else {
                instAvail = 0f;
            }
            if (wetMix < 1f) {
                wetMix = Math.min(1f, wetMix + wetStep);
            }
            float gL = 1f + wetMix * (smLead - 1f);
            float gB = 1f + wetMix * (smBacking - 1f);
            float gI = 1f + wetMix * (smInst - 1f);
            int i = f * 4;
            int ki = kOff + i;
            if (cascade) {
                float cI = gI - gL;
                float cB = (gB - gL) + (1f - instAvail) * (gI - gB);
                for (int ch = 0; ch < 4; ch += 2) {
                    float o = sampleAt(mixSliceScratch, i + ch);
                    float bv = sampleAt(k, ki + ch);
                    float iv = sampleAt(inst, ki + ch);
                    putSample(mixSliceScratch, i + ch, Math.round(gL * o + cI * iv + cB * bv));
                }
            } else {
                float cO = gL;
                float cK = gB - gL;
                float cI = gI - gB;
                for (int ch = 0; ch < 4; ch += 2) {
                    float o = sampleAt(mixSliceScratch, i + ch);
                    float kv = sampleAt(k, ki + ch);
                    float iv = kv;
                    if (hasI) {
                        iv = kv + instAvail * (sampleAt(inst, ki + ch) - kv);
                    }
                    putSample(mixSliceScratch, i + ch, Math.round(cO * o + cK * kv + cI * iv));
                }
            }
        }
        out.put(mixSliceScratch, 0, bytes);
    }

    private static float smooth(float cur, float target, float coef) {
        if (cur == target) return cur;
        float next = cur + (target - cur) * coef;
        float d = target - next;
        if (d < GAIN_SNAP && d > -GAIN_SNAP) return target;
        return next;
    }

    /** Current wet mix for one frame without advancing the smoothers (tail / toggle-off crossfade). */
    private int wetSampleAt(Hop chunk, int frameInChunk, int ch, int dry, float wet) {
        int idx = frameInChunk * 4 + ch;
        float gL = 1f + wet * (smLead - 1f);
        float gB = 1f + wet * (smBacking - 1f);
        float gI = 1f + wet * (smInst - 1f);
        if (chunk.isCascadeB && chunk.inst != null) {
            float bv = sampleAt(chunk.k, idx);
            float iv = sampleAt(chunk.inst, idx);
            float cI = gI - gL;
            float cB = (gB - gL) + (1f - instAvail) * (gI - gB);
            return Math.round(gL * dry + cI * iv + cB * bv);
        }
        float kv = sampleAt(chunk.k, idx);
        float iv = kv;
        if (chunk.inst != null) {
            iv = kv + instAvail * (sampleAt(chunk.inst, idx) - kv);
        }
        return Math.round(gL * dry + (gB - gL) * kv + (gI - gB) * iv);
    }

    private void drainWetToDryOnDisable(int newPcm16Bytes) {
        // Take the hop that covers the first backlog frame (if any) before the queues are cleared.
        long p = totalFramesOut;
        float startWet = wetMix;
        Hop cur = null;
        if (activeOut != null && activeOut.k != null && p >= activeOut.startFrame && p < activeOut.endFrame()) {
            cur = activeOut;
            activeOut = null;
        } else {
            synchronized (queueLock) {
                for (Iterator<Hop> it = readyQueue.iterator(); it.hasNext(); ) {
                    Hop h = it.next();
                    if (h.generation == generation && h.k != null && p >= h.startFrame && p < h.endFrame()) {
                        it.remove();
                        cur = h;
                        break;
                    }
                }
            }
        }
        clearQueuesLocked();

        long backlogFrames = totalFramesIn - totalFramesOut;
        int newFrames = newPcm16Bytes / 4;
        long outFrames = Math.max(0L, backlogFrames) + newFrames;
        if (outFrames <= 0L) {
            totalFramesOut = totalFramesIn;
            releaseHop(cur);
            return;
        }
        int totalOutBytes = (int) (outFrames * 4L);
        if (drainScratch == null || drainScratch.length < totalOutBytes) {
            drainScratch = new byte[totalOutBytes];
        }
        // Read the backlog before appending the new input so a large buffer cannot overwrite it.
        int backlogBytes = (int) (Math.max(0L, backlogFrames) * 4L);
        readHistoryWindow(totalFramesOut, backlogBytes / 4, drainScratch, 0);
        if (newPcm16Bytes > 0) {
            System.arraycopy(scratchPcm16, 0, drainScratch, backlogBytes, newFrames * 4);
            appendToHistory(scratchPcm16, 0, newFrames * 4);
            totalFramesIn += newFrames;
        }

        if (cur != null && startWet > 0f) {
            int off = (int) (p - cur.startFrame);
            int availWetFrames = (int) Math.min((long) TOGGLE_XFADE_FRAMES,
                    Math.min((long) (cur.frames - off), outFrames));
            for (int i = 0; i < availWetFrames; i++) {
                float w = startWet * (1f - ((i + 0.5f) / (float) availWetFrames));
                int idx = i * 4;
                for (int ch = 0; ch < 4; ch += 2) {
                    int dry = sampleAt(drainScratch, idx + ch);
                    putSample(drainScratch, idx + ch, wetSampleAt(cur, off + i, ch, dry, w));
                }
            }
        }
        releaseHop(cur);

        totalFramesOut = totalFramesIn;
        ByteBuffer out = replaceOutputBuffer(totalOutBytes);
        out.put(drainScratch, 0, totalOutBytes);
        out.flip();
    }

    @Override
    public void onQueueEndOfStream() {
        if (wasEnabled && !KaraokeBridge.isEnabled()) {
            wasEnabled = false;
            drainWetToDryOnDisable(0);
            return;
        }
        long remFrames = totalFramesIn - totalFramesOut;
        if (remFrames <= 0L) {
            return;
        }
        int remBytes = (int) (remFrames * 4L);
        ByteBuffer out = replaceOutputBuffer(remBytes);
        if (wasEnabled) {
            // Already-dispatched hops plus one separation of the tail, all within EOS_WAIT_MS;
            // whatever is not back by then plays dry. Never fall back to dry wholesale: that would
            // bring the vocals back for the last few seconds.
            long deadline = System.currentTimeMillis() + EOS_WAIT_MS;
            noWaitBeforeFrame = Long.MIN_VALUE;
            dispatchTail();
            emitFrames(out, (int) remFrames, deadline, true);
        } else {
            emitPureDry(out, totalFramesOut, (int) remFrames);
            totalFramesOut = totalFramesIn;
        }
        out.flip();
    }

    @Override
    public void onFlush() {
        clearQueuesLocked();
        applyRate(inputAudioFormat != null ? inputAudioFormat.sampleRate : 0);
        totalFramesIn = 0L;
        totalFramesOut = 0L;
        nextDispatchStartFrame = 0L;
    }

    @Override
    public void onReset() {
        onFlush();
        wasEnabled = false;
        dryHistory = null;
        drainScratch = null;
        gainsInit = false;
        windowPool.clear();
        stemPool.clear();
    }

    private void clearQueuesLocked() {
        primed = false;
        noWaitBeforeFrame = Long.MIN_VALUE;
        instAvail = 0f;
        wetMix = 0f;
        Hop a = activeOut;
        activeOut = null;
        releaseHop(a);
        Hop f = fadeOutHop;
        fadeOutHop = null;
        releaseHop(f);
        synchronized (queueLock) {
            generation++;
            for (Hop h : pendingQueue) releaseHop(h);
            for (Hop h : readyQueue) releaseHop(h);
            pendingQueue.clear();
            readyQueue.clear();
            queueLock.notifyAll();
        }
    }

    // ------------------------------------------------------------------ dry history ring

    private void appendToHistory(byte[] src, int off, int lenBytes) {
        if (lenBytes <= 0) return;
        if (dryHistory == null) {
            dryHistory = new byte[ringBytes];
        }
        int srcPos = off;
        int left = lenBytes;
        if (left >= ringBytes) {
            srcPos += (left - ringBytes);
            left = ringBytes;
        }
        long startByteGlobal = (totalFramesIn * 4L) + (srcPos - off);
        int ringPos = (int) (startByteGlobal % ringBytes);
        int first = Math.min(left, ringBytes - ringPos);
        System.arraycopy(src, srcPos, dryHistory, ringPos, first);
        if (first < left) {
            System.arraycopy(src, srcPos + first, dryHistory, 0, left - first);
        }
    }

    /** Frames before the stream start or older than the ring read as silence. */
    private void readHistoryWindow(long startFrame, int numFrames, byte[] dst, int dstOff) {
        int bytesNeeded = numFrames * 4;
        if (dryHistory == null || numFrames <= 0) {
            for (int i = 0; i < bytesNeeded; i++) dst[dstOff + i] = 0;
            return;
        }
        long oldestValidFrame = Math.max(0L, totalFramesIn - ringFrames);
        int written = 0;
        if (startFrame < oldestValidFrame) {
            int padFrames = (int) Math.min(numFrames, oldestValidFrame - startFrame);
            int padBytes = padFrames * 4;
            for (int i = 0; i < padBytes; i++) dst[dstOff + i] = 0;
            written += padBytes;
            startFrame += padFrames;
            numFrames -= padFrames;
        }
        if (numFrames <= 0) return;

        int wantedBytes = numFrames * 4;
        int ringPos = (int) ((startFrame * 4L) % ringBytes);
        int first = Math.min(wantedBytes, ringBytes - ringPos);
        System.arraycopy(dryHistory, ringPos, dst, dstOff + written, first);
        if (first < wantedBytes) {
            System.arraycopy(dryHistory, 0, dst, dstOff + written + first, wantedBytes - first);
        }
    }

    // ------------------------------------------------------------------ input conversion

    private int convertInputToPcm16(ByteBuffer inputBuffer) {
        int remaining = inputBuffer.remaining();
        int enc = inputAudioFormat.encoding;
        if (enc == ENCODING_PCM_16BIT) {
            int copyBytes = remaining & ~3;
            ensureScratchCapacity(copyBytes);
            inputBuffer.get(scratchPcm16, 0, copyBytes);
            return copyBytes;
        }

        if (enc == ENCODING_PCM_24BIT_MEDIA3 || enc == ENCODING_PCM_24BIT_LEGACY) {
            int frames = remaining / 6;
            int outBytes = frames * 4;
            ensureScratchCapacity(outBytes);
            int pos = inputBuffer.position();
            int outIdx = 0;
            if (inputBuffer.order() == ByteOrder.LITTLE_ENDIAN) {
                for (int f = 0; f < frames; f++) {
                    int base = pos + f * 6;
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 1);
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 2);
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 4);
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 5);
                }
            } else {
                for (int f = 0; f < frames; f++) {
                    int base = pos + f * 6;
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 1);
                    scratchPcm16[outIdx++] = inputBuffer.get(base);
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 4);
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 3);
                }
            }
            inputBuffer.position(pos + frames * 6);
            return outBytes;
        }

        if (enc == ENCODING_PCM_32BIT_MEDIA3 || enc == ENCODING_PCM_32BIT_LEGACY) {
            int frames = remaining / 8;
            int outBytes = frames * 4;
            ensureScratchCapacity(outBytes);
            int pos = inputBuffer.position();
            int outIdx = 0;
            if (inputBuffer.order() == ByteOrder.LITTLE_ENDIAN) {
                for (int f = 0; f < frames; f++) {
                    int base = pos + f * 8;
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 2);
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 3);
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 6);
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 7);
                }
            } else {
                for (int f = 0; f < frames; f++) {
                    int base = pos + f * 8;
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 1);
                    scratchPcm16[outIdx++] = inputBuffer.get(base);
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 5);
                    scratchPcm16[outIdx++] = inputBuffer.get(base + 4);
                }
            }
            inputBuffer.position(pos + frames * 8);
            return outBytes;
        }

        if (enc == ENCODING_PCM_FLOAT) {
            int frames = remaining / 8;
            int outBytes = frames * 4;
            ensureScratchCapacity(outBytes);
            int outIdx = 0;
            for (int f = 0; f < frames; f++) {
                float fl = inputBuffer.getFloat();
                float fr = inputBuffer.getFloat();
                int sl = Math.round(fl * 32767f);
                int sr = Math.round(fr * 32767f);
                if (sl < -32768) sl = -32768; else if (sl > 32767) sl = 32767;
                if (sr < -32768) sr = -32768; else if (sr > 32767) sr = 32767;
                scratchPcm16[outIdx++] = (byte) (sl & 0xFF);
                scratchPcm16[outIdx++] = (byte) ((sl >> 8) & 0xFF);
                scratchPcm16[outIdx++] = (byte) (sr & 0xFF);
                scratchPcm16[outIdx++] = (byte) ((sr >> 8) & 0xFF);
            }
            return outBytes;
        }

        inputBuffer.position(inputBuffer.limit());
        return 0;
    }

    private void ensureScratchCapacity(int needed) {
        if (scratchPcm16.length < needed) {
            scratchPcm16 = new byte[needed];
        }
    }

    private void ensureMixScratchCapacity(int needed) {
        if (mixSliceScratch.length < needed) {
            mixSliceScratch = new byte[needed];
        }
    }
}
