package radiant;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.SharedPreferences;
import android.os.DeadObjectException;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Parcel;
import android.os.SharedMemory;
import android.os.SystemClock;
import android.util.Log;
import android.widget.Toast;

import java.nio.ByteBuffer;
import java.util.Locale;
import java.util.concurrent.locks.ReentrantLock;

/**
 * On-demand Android Binder + SharedMemory bridge from patched TIDAL to
 * com.meowarex.rlmobile.qnn/.karaoke.KaraokeRelayService.
 * Holds zero threads, zero sockets, and zero NPU memory while disabled.
 *
 * Stems: the relay returns K = KARA_2 output (instrumental + backing vocals) and, on request,
 * I = Inst_HQ_3 output (instrumental only). The processor mixes
 * gL*(O-K) + gB*(K-I) + gI*I, so I is only needed while the backing and instrumental gains differ.
 */
public final class KaraokeBridge {
    private static final String TAG = "RLKaraokeBridge";
    private static final String MANAGER_QNN_PKG = "com.meowarex.rlmobile.qnn";
    private static final String MANAGER_NNAPI_PKG = "com.meowarex.rlmobile.nnapi";
    private static final String MANAGER_STD_PKG = "com.meowarex.rlmobile";
    private static final String RELAY_CLS = "com.meowarex.rlmobile.karaoke.KaraokeRelayService";
    private static final String DESCRIPTOR = "radiant.karaoke.IRelay";

    private static final int TX_GET_STATUS = IBinder.FIRST_CALL_TRANSACTION;
    private static final int TX_SEPARATE_PCM = IBinder.FIRST_CALL_TRANSACTION + 1;
    private static final int TX_UNLOAD = IBinder.FIRST_CALL_TRANSACTION + 2;
    private static final int TX_SEPARATE_HOP = IBinder.FIRST_CALL_TRANSACTION + 3;
    /** apiVersion >= 2: one window in, K (and optionally I) out. */
    private static final int TX_SEPARATE_STEMS = IBinder.FIRST_CALL_TRANSACTION + 4;
    private static final int MAX_CONSECUTIVE_FAILURES = 2;

    /** Request flag bit0 of TX_SEPARATE_STEMS: also run the Inst model. */
    private static final int FLAG_NEED_INST = 1;
    /** Request flag bit1: return pure Backing vocals B = KARA_2(O - I) in slot 0 when I runs. */
    private static final int FLAG_CASCADE_B = 2;
    /** Bits of the stems mask returned by {@link #separateStems}. */
    public static final int STEMS_K = 1;
    public static final int STEMS_I = 2;
    public static final int STEMS_B = 4;

    public static final int STEM_LEAD = 0;
    public static final int STEM_BACKING = 1;
    public static final int STEM_INST = 2;
    private static final int STEM_COUNT = 3;
    private static final float INST_PASS_EPS = 0.01f;

    private static final String PREFS = "radiant_karaoke";
    private static final String KEY_LEVEL = "stem_level_";
    private static final String KEY_MUTE = "stem_mute_";
    private static final String KEY_SOLO = "stem_solo_";
    private static final String KEY_RELAY_API = "relay_api";

    private static final Object LOCK = new Object();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static volatile boolean enabled = false;
    private static volatile String mode = "karaoke";
    private static volatile String lastProvider = "Idle";
    private static volatile double lastMs = 0.0;
    private static volatile int chunkFrames = 261120;
    private static volatile boolean karaInstalled = true;
    private static volatile boolean instInstalled = true;
    private static volatile int consecutiveFailures = 0;
    private static volatile boolean intentionalUnbind = false;
    /**
     * Relay protocol version from TX_GET_STATUS; 0 = never seen, 1 = old Manager (no stems).
     * The last known value is persisted so the menu shows the right layout while karaoke is off;
     * {@link #statusFresh} says whether it was confirmed for the current binding.
     */
    private static volatile int relayApiVersion = 0;
    private static volatile boolean statusFresh = false;
    private static volatile boolean lastInstReturned = false;

    // Stem mixer state, persisted in TIDAL's SharedPreferences and loaded lazily.
    private static final Object STEM_LOCK = new Object();
    private static volatile boolean stemsLoaded = false;
    private static final float[] stemLevel = { 0.0f, 1.0f, 1.0f };
    private static final boolean[] stemMuted = new boolean[STEM_COUNT];
    private static final boolean[] stemSolo = new boolean[STEM_COUNT];
    private static volatile float effLead = 0.0f;
    private static volatile float effBacking = 1.0f;
    private static volatile float effInst = 1.0f;

    private static IBinder serviceBinder;
    private static boolean bound;
    private static Context boundContext;

    // One SharedMemory + mapping reused across separate calls (guarded by SEP).
    private static final ReentrantLock SEP = new ReentrantLock();
    private static SharedMemory shm;
    private static ByteBuffer shmMap;
    private static IBinder shmBinder;
    private static volatile boolean shmStale = false;

    private static final ServiceConnection CONN = new ServiceConnection() {
        @Override
        public void onServiceConnected(ComponentName name, IBinder binder) {
            synchronized (LOCK) {
                serviceBinder = binder;
                statusFresh = false;
                LOCK.notifyAll();
            }
            shmStale = true;
            queryStatusAsync();
            Log.i(TAG, "Bound to KaraokeRelayService: " + name.flattenToShortString());
        }

        @Override
        public void onServiceDisconnected(ComponentName name) {
            boolean shouldTrip;
            Context ctxSnapshot;
            synchronized (LOCK) {
                serviceBinder = null;
                statusFresh = false;
                shouldTrip = enabled && !intentionalUnbind;
                ctxSnapshot = boundContext;
                LOCK.notifyAll();
            }
            shmStale = true;
            lastProvider = "Idle";
            if (shouldTrip) {
                Log.w(TAG, "KaraokeRelayService disconnected unexpectedly; tripping circuit breaker");
                tripCircuitBreaker(ctxSnapshot != null ? ctxSnapshot : appContext(),
                        "Karaoke NPU crashed — auto-disabled");
            }
        }
    };

    private KaraokeBridge() {}

    public static boolean isEnabled() {
        return enabled;
    }

    public static String getMode() {
        return mode;
    }

    public static String getLastProvider() {
        return lastProvider;
    }

    public static double getLastMs() {
        return lastMs;
    }

    public static int getChunkFrames() {
        return chunkFrames;
    }

    // ---------------------------------------------------------------- stems API

    /**
     * True unless the bound relay is confirmed to be older than apiVersion 2 (relayApiVersion == 1).
     * When relayApiVersion == 0 (never connected yet), show the full 3-stem mixer by default.
     */
    public static boolean isStemsSupported() {
        ensureStemsLoaded();
        return relayApiVersion != 1;
    }

    /** True while the backing and instrumental gains differ enough that the Inst model must run. */
    public static boolean needsInstPass() {
        ensureStemsLoaded();
        return Math.abs(effBacking - effInst) > INST_PASS_EPS;
    }

    /** True when the most recent hop came back with the Inst stem. */
    public static boolean isInstPassActive() {
        return lastInstReturned;
    }

    public static float getStemLevel(int stem) {
        if (!validStem(stem)) return 0f;
        ensureStemsLoaded();
        synchronized (STEM_LOCK) {
            return stemLevel[stem];
        }
    }

    public static void setStemLevel(Context ctx, int stem, float level) {
        if (!validStem(stem)) return;
        if (level != level) level = 0f; // NaN
        if (level < 0f) level = 0f;
        if (level > 1f) level = 1f;
        ensureStemsLoaded();
        synchronized (STEM_LOCK) {
            stemLevel[stem] = level;
            recomputeEffectiveLocked();
        }
        saveStems(ctx);
    }

    public static boolean isStemMuted(int stem) {
        if (!validStem(stem)) return false;
        ensureStemsLoaded();
        synchronized (STEM_LOCK) {
            return stemMuted[stem];
        }
    }

    public static void toggleStemMute(Context ctx, int stem) {
        if (!validStem(stem)) return;
        ensureStemsLoaded();
        synchronized (STEM_LOCK) {
            stemMuted[stem] = !stemMuted[stem];
            recomputeEffectiveLocked();
        }
        saveStems(ctx);
    }

    public static boolean isStemSolo(int stem) {
        if (!validStem(stem)) return false;
        ensureStemsLoaded();
        synchronized (STEM_LOCK) {
            return stemSolo[stem];
        }
    }

    public static void toggleStemSolo(Context ctx, int stem) {
        if (!validStem(stem)) return;
        ensureStemsLoaded();
        synchronized (STEM_LOCK) {
            stemSolo[stem] = !stemSolo[stem];
            recomputeEffectiveLocked();
        }
        saveStems(ctx);
    }

    /** Any solo active: soloed stems get their level, others 0. Otherwise muted: 0, else level. */
    public static float getEffectiveGain(int stem) {
        ensureStemsLoaded();
        switch (stem) {
            case STEM_LEAD: return effLead;
            case STEM_BACKING: return effBacking;
            case STEM_INST: return effInst;
            default: return 0f;
        }
    }

    private static boolean validStem(int stem) {
        return stem >= 0 && stem < STEM_COUNT;
    }

    private static void recomputeEffectiveLocked() {
        boolean anySolo = false;
        for (int i = 0; i < STEM_COUNT; i++) {
            if (stemSolo[i]) anySolo = true;
        }
        float[] eff = new float[STEM_COUNT];
        for (int i = 0; i < STEM_COUNT; i++) {
            if (anySolo) {
                eff[i] = stemSolo[i] ? stemLevel[i] : 0f;
            } else {
                eff[i] = stemMuted[i] ? 0f : stemLevel[i];
            }
        }
        effLead = eff[STEM_LEAD];
        effBacking = eff[STEM_BACKING];
        effInst = eff[STEM_INST];
    }

    private static void ensureStemsLoaded() {
        if (stemsLoaded) return;
        Context app = appContext();
        synchronized (STEM_LOCK) {
            if (stemsLoaded) return;
            if (app != null) {
                try {
                    SharedPreferences p = app.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
                    for (int i = 0; i < STEM_COUNT; i++) {
                        float lv = p.getFloat(KEY_LEVEL + i, stemLevel[i]);
                        if (lv != lv) lv = stemLevel[i];
                        stemLevel[i] = Math.max(0f, Math.min(1f, lv));
                        stemMuted[i] = p.getBoolean(KEY_MUTE + i, false);
                        stemSolo[i] = p.getBoolean(KEY_SOLO + i, false);
                    }
                    if (relayApiVersion == 0) relayApiVersion = p.getInt(KEY_RELAY_API, 0);
                } catch (Throwable t) {
                    Log.w(TAG, "Loading stem prefs failed: " + t.getMessage());
                }
            }
            recomputeEffectiveLocked();
            // Without a context (very early) keep defaults but retry the load on the next access.
            stemsLoaded = app != null;
        }
    }

    private static void saveStems(Context ctx) {
        Context app = ctx != null ? ctx.getApplicationContext() : appContext();
        if (app == null) return;
        try {
            SharedPreferences.Editor e = app.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit();
            synchronized (STEM_LOCK) {
                for (int i = 0; i < STEM_COUNT; i++) {
                    e.putFloat(KEY_LEVEL + i, stemLevel[i]);
                    e.putBoolean(KEY_MUTE + i, stemMuted[i]);
                    e.putBoolean(KEY_SOLO + i, stemSolo[i]);
                }
            }
            e.apply();
        } catch (Throwable t) {
            Log.w(TAG, "Saving stem prefs failed: " + t.getMessage());
        }
    }

    private static void saveRelayApi(int api) {
        Context app = appContext();
        if (app == null) return;
        try {
            app.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putInt(KEY_RELAY_API, api).apply();
        } catch (Throwable ignored) {}
    }

    // ---------------------------------------------------------------- legacy API

    /** Legacy single "vocal" slider: maps to the lead vocal level. */
    public static float getVocalGain() {
        return getStemLevel(STEM_LEAD);
    }

    public static void setVocalGain(Context ctx, float gain) {
        setStemLevel(ctx, STEM_LEAD, gain);
    }

    public static void cycleVocalGain(Context ctx) {
        float g = getStemLevel(STEM_LEAD);
        float next;
        if (g < 0.10f) {
            next = 0.20f;
        } else if (g < 0.35f) {
            next = 0.45f;
        } else {
            next = 0.0f;
        }
        setStemLevel(ctx, STEM_LEAD, next);
    }

    /** Kept for old callers. On relays with apiVersion >= 2 the mode no longer selects the model. */
    public static void setMode(Context ctx, String nextMode) {
        mode = "instrumental".equalsIgnoreCase(nextMode) ? "instrumental" : "karaoke";
        if (enabled && ctx != null) {
            toast(ctx, "Mode: " + ("instrumental".equals(mode) ? "Inst_HQ_3" : "KARA_2"));
        }
    }

    // ---------------------------------------------------------------- lifecycle

    public static void toggle(Context ctx) {
        setEnabled(ctx, !enabled);
    }

    public static void setEnabled(Context ctx, boolean next) {
        final Context app = ctx != null ? ctx.getApplicationContext() : appContext();
        enabled = next;
        KaraokeButton.syncState(next);

        if (next) {
            consecutiveFailures = 0;
            intentionalUnbind = false;
            lastInstReturned = false;
            ensureStemsLoaded();
            ensureBound(app);
            toast(app, "Karaoke NPU: ON");
        } else {
            intentionalUnbind = true;
            unbindAndUnload();
            lastProvider = "Idle";
            lastInstReturned = false;
            toast(app, "Karaoke NPU: OFF");
        }
    }

    private static void tripCircuitBreaker(Context ctx, String reason) {
        boolean shouldTrip;
        synchronized (LOCK) {
            shouldTrip = enabled;
            if (shouldTrip) {
                enabled = false;
                intentionalUnbind = true;
                lastProvider = "Error";
            }
        }
        if (!shouldTrip) return;
        KaraokeButton.syncState(false);
        unbindAndUnload();
        toast(ctx != null ? ctx : appContext(), reason);
    }

    private static void toast(final Context ctx, final String msg) {
        if (ctx == null) return;
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    Toast.makeText(ctx, msg, Toast.LENGTH_SHORT).show();
                } catch (Throwable ignored) {}
            }
        });
    }

    private static Context appContext() {
        try {
            return (Context) Class.forName("android.app.ActivityThread")
                    .getMethod("currentApplication").invoke(null);
        } catch (Throwable t) {
            return null;
        }
    }

    private static void ensureBound(Context app) {
        if (app == null) return;
        synchronized (LOCK) {
            if (bound && serviceBinder != null && serviceBinder.isBinderAlive()) {
                return;
            }
            boundContext = app;
            boolean ok = false;
            try {
                Intent i1 = new Intent().setComponent(new ComponentName(MANAGER_QNN_PKG, RELAY_CLS));
                ok = app.bindService(i1, CONN, Context.BIND_AUTO_CREATE);
            } catch (Throwable t) {
                Log.w(TAG, "Bind qnn failed: " + t.getMessage());
            }
            if (!ok) {
                try {
                    Intent i2 = new Intent().setComponent(new ComponentName(MANAGER_NNAPI_PKG, RELAY_CLS));
                    ok = app.bindService(i2, CONN, Context.BIND_AUTO_CREATE);
                } catch (Throwable t) {
                    Log.w(TAG, "Bind nnapi failed: " + t.getMessage());
                }
            }
            if (!ok) {
                try {
                    Intent i3 = new Intent().setComponent(new ComponentName(MANAGER_STD_PKG, RELAY_CLS));
                    ok = app.bindService(i3, CONN, Context.BIND_AUTO_CREATE);
                } catch (Throwable t) {
                    Log.w(TAG, "Bind std failed: " + t.getMessage());
                }
            }
            bound = ok;
            if (!ok) {
                Log.w(TAG, "KaraokeRelayService not reachable; disabling");
                enabled = false;
                KaraokeButton.syncState(false);
                toast(app, "Install Radiant Manager first");
            }
        }
    }

    private static void unbindAndUnload() {
        IBinder b;
        Context c;
        boolean wasBound;
        synchronized (LOCK) {
            intentionalUnbind = true;
            b = serviceBinder;
            c = boundContext;
            wasBound = bound;
            serviceBinder = null;
            bound = false;
            boundContext = null;
            statusFresh = false;
        }
        // Free the shared buffer now if no separate call is running; otherwise that call frees it.
        shmStale = true;
        if (SEP.tryLock()) {
            try {
                closeShmLocked();
            } finally {
                SEP.unlock();
            }
        }
        if (b != null) {
            Parcel data = Parcel.obtain();
            Parcel reply = Parcel.obtain();
            try {
                data.writeInterfaceToken(DESCRIPTOR);
                b.transact(TX_UNLOAD, data, reply, 0);
                reply.readException();
            } catch (Throwable ignored) {
            } finally {
                data.recycle();
                reply.recycle();
            }
        }
        if (wasBound && c != null) {
            try {
                c.unbindService(CONN);
            } catch (Throwable ignored) {}
        }
    }

    private static void queryStatusAsync() {
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                IBinder b;
                synchronized (LOCK) {
                    b = serviceBinder;
                }
                if (b != null) queryStatus(b);
            }
        }, "Karaoke-Status");
        t.setDaemon(true);
        t.start();
    }

    /** TX_GET_STATUS; also learns the relay apiVersion (trailing int, absent on old Managers). */
    private static void queryStatus(IBinder b) {
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(DESCRIPTOR);
            data.writeString(mode);
            if (b.transact(TX_GET_STATUS, data, reply, 0)) {
                reply.readException();
                karaInstalled = reply.readInt() != 0;
                instInstalled = reply.readInt() != 0;
                String prov = reply.readString();
                if (prov != null) lastProvider = prov;
                lastMs = reply.readDouble();
                int cf = reply.readInt();
                if (cf >= 4096 && cf <= 524288) chunkFrames = cf;
                int api = reply.dataAvail() >= 4 ? reply.readInt() : 1;
                if (api < 1) api = 1;
                boolean changed;
                synchronized (LOCK) {
                    if (serviceBinder != b) return;
                    changed = relayApiVersion != api;
                    relayApiVersion = api;
                    statusFresh = true;
                }
                if (changed) saveRelayApi(api);
            }
        } catch (Throwable t2) {
            Log.w(TAG, "Status check error: " + t2.getMessage());
        } finally {
            data.recycle();
            reply.recycle();
        }
    }

    // ---------------------------------------------------------------- separation

    /**
     * Separates one window: {@code window[0, windowBytes)} is int16 LE stereo; frames
     * [outStartFrame, outStartFrame + outFrames) of K are written to {@code kOut} and, when the Inst
     * pass ran, of I to {@code iOut} (both need outFrames * 4 bytes; iOut may be null).
     * On relays older than apiVersion 2 only K is produced (via TX_SEPARATE_HOP, KARA_2).
     *
     * @return stems mask ({@link #STEMS_K} | {@link #STEMS_I}); 0 when nothing usable came back,
     *         in which case the caller plays the dry signal.
     */
    public static int separateStems(byte[] window, int windowBytes, int outStartFrame, int outFrames,
                                    boolean needInst, byte[] kOut, byte[] iOut) {
        int outBytes = outFrames * 4;
        if (!enabled || window == null || windowBytes < 4 || windowBytes > window.length
                || outFrames <= 0 || kOut == null || kOut.length < outBytes) {
            return 0;
        }
        IBinder b = awaitBinder(3500L);
        if (b == null) {
            onSeparateFailure("Karaoke NPU service unavailable", false);
            return 0;
        }
        if (!statusFresh) {
            queryStatus(b);
        }
        int api = relayApiVersion;
        boolean stems = api >= 2;
        boolean wantInst = stems && needInst && iOut != null && iOut.length >= outBytes;
        int need = stems ? Math.max(windowBytes, 2 * outBytes) : Math.max(windowBytes, outBytes);

        SEP.lock();
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            ByteBuffer mapped = ensureShmLocked(b, need);
            mapped.position(0);
            mapped.put(window, 0, windowBytes);

            int txCode;
            data.writeInterfaceToken(DESCRIPTOR);
            if (stems) {
                txCode = TX_SEPARATE_STEMS;
                data.writeInt(windowBytes);
                data.writeInt(outStartFrame);
                data.writeInt(outFrames);
                data.writeInt(wantInst ? (FLAG_NEED_INST | FLAG_CASCADE_B) : 0);
            } else {
                txCode = TX_SEPARATE_HOP;
                data.writeString("karaoke");
                data.writeInt(windowBytes);
                data.writeInt(outStartFrame);
                data.writeInt(outFrames);
            }
            shm.writeToParcel(data, 0);

            if (!b.transact(txCode, data, reply, 0)) {
                closeShmLocked();
                onSeparateFailure("Karaoke Binder call failed", false);
                return 0;
            }
            reply.readException();
            int ok = reply.readInt();
            if (ok != 1) {
                handleRelayError(reply.readString());
                return 0;
            }
            consecutiveFailures = 0;
            String prov = reply.readString();
            double ms = reply.readDouble();
            int mask = stems ? reply.readInt() : STEMS_K;
            if (prov != null) lastProvider = prov;
            lastMs = ms;

            if ((mask & (STEMS_K | STEMS_B)) == 0) {
                return 0;
            }
            mapped.position(0);
            mapped.get(kOut, 0, outBytes);
            if ((mask & STEMS_I) != 0 && iOut != null && iOut.length >= outBytes) {
                mapped.position(outBytes);
                mapped.get(iOut, 0, outBytes);
            } else {
                mask &= ~(STEMS_I | STEMS_B);
            }
            lastInstReturned = (mask & STEMS_I) != 0;
            return mask;
        } catch (DeadObjectException doe) {
            Log.w(TAG, "KaraokeRelayService died during separate: " + doe.getMessage());
            closeShmLocked();
            tripCircuitBreaker(appContext(), "Karaoke NPU process died — auto-disabled");
            return 0;
        } catch (Throwable t) {
            Log.w(TAG, "separate Binder error: " + t.getMessage());
            closeShmLocked();
            onSeparateFailure("Karaoke NPU error — auto-disabled", false);
            return 0;
        } finally {
            if (!enabled || shmStale) {
                closeShmLocked();
            }
            SEP.unlock();
            data.recycle();
            reply.recycle();
        }
    }

    /** Legacy: whole-chunk separation through TX_SEPARATE_PCM (returns the dry input on failure). */
    public static byte[] separatePcm(String reqMode, byte[] dryBytes) {
        if (dryBytes == null || dryBytes.length < 4) return dryBytes;
        return separateLegacy(TX_SEPARATE_PCM, reqMode, dryBytes, 0, dryBytes.length / 4);
    }

    /** Legacy: one hop through TX_SEPARATE_HOP (returns the dry slice on failure). */
    public static byte[] separateHop(String reqMode, byte[] windowDryBytes, int outStartFrame, int outFrames) {
        if (windowDryBytes == null || outFrames <= 0) return windowDryBytes;
        return separateLegacy(TX_SEPARATE_HOP, reqMode, windowDryBytes, outStartFrame, outFrames);
    }

    private static byte[] separateLegacy(int txCode, String reqMode, byte[] dryBytes, int outStartFrame, int outFrames) {
        int outByteLen = outFrames * 4;
        if (!enabled || dryBytes == null || dryBytes.length < 4) {
            return sliceDryFallback(dryBytes, outStartFrame * 4, outByteLen);
        }
        IBinder b = awaitBinder(3500L);
        if (b == null) {
            onSeparateFailure("Karaoke NPU service unavailable", false);
            return sliceDryFallback(dryBytes, outStartFrame * 4, outByteLen);
        }

        SEP.lock();
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            ByteBuffer mapped = ensureShmLocked(b, Math.max(dryBytes.length, outByteLen));
            mapped.position(0);
            mapped.put(dryBytes, 0, dryBytes.length);

            data.writeInterfaceToken(DESCRIPTOR);
            data.writeString(reqMode);
            data.writeInt(dryBytes.length);
            if (txCode == TX_SEPARATE_HOP) {
                data.writeInt(outStartFrame);
                data.writeInt(outFrames);
            }
            shm.writeToParcel(data, 0);

            if (!b.transact(txCode, data, reply, 0)) {
                closeShmLocked();
                onSeparateFailure("Karaoke Binder call failed", false);
                return sliceDryFallback(dryBytes, outStartFrame * 4, outByteLen);
            }
            reply.readException();
            int ok = reply.readInt();
            if (ok != 1) {
                handleRelayError(reply.readString());
                return sliceDryFallback(dryBytes, outStartFrame * 4, outByteLen);
            }
            consecutiveFailures = 0;
            String prov = reply.readString();
            double ms = reply.readDouble();
            if (prov != null) lastProvider = prov;
            lastMs = ms;

            byte[] out = new byte[outByteLen];
            mapped.position(0);
            mapped.get(out, 0, out.length);
            return out;
        } catch (DeadObjectException doe) {
            Log.w(TAG, "KaraokeRelayService died during separate: " + doe.getMessage());
            closeShmLocked();
            tripCircuitBreaker(appContext(), "Karaoke NPU process died — auto-disabled");
            return sliceDryFallback(dryBytes, outStartFrame * 4, outByteLen);
        } catch (Throwable t) {
            Log.w(TAG, "separate Binder error: " + t.getMessage());
            closeShmLocked();
            onSeparateFailure("Karaoke NPU error — auto-disabled", false);
            return sliceDryFallback(dryBytes, outStartFrame * 4, outByteLen);
        } finally {
            if (!enabled || shmStale) {
                closeShmLocked();
            }
            SEP.unlock();
            data.recycle();
            reply.recycle();
        }
    }

    private static void handleRelayError(String err) {
        Log.w(TAG, "Relay returned failure: " + err);
        String errLower = err != null ? err.toLowerCase(Locale.US) : "";
        boolean immediate = errLower.contains("outdated fp32")
                || errLower.contains("not installed")
                || errLower.contains("unsupported");
        onSeparateFailure(err != null ? err : "QNN separation failed", immediate);
    }

    /** Returns the reusable mapping, (re)creating the SharedMemory when too small, stale or for a new binder. */
    private static ByteBuffer ensureShmLocked(IBinder b, int minBytes) throws Exception {
        if (shm != null && (shmStale || shmBinder != b || shm.getSize() < minBytes || shmMap == null)) {
            closeShmLocked();
        }
        if (shm == null) {
            shmStale = false;
            shm = SharedMemory.create("rl_kara", minBytes);
            shmMap = shm.mapReadWrite();
            shmBinder = b;
        }
        return shmMap;
    }

    private static void closeShmLocked() {
        if (shmMap != null) {
            try { SharedMemory.unmap(shmMap); } catch (Throwable ignored) {}
            shmMap = null;
        }
        if (shm != null) {
            try { shm.close(); } catch (Throwable ignored) {}
            shm = null;
        }
        shmBinder = null;
    }

    private static void onSeparateFailure(String reason, boolean immediate) {
        if (!enabled) return;
        int fails = immediate ? MAX_CONSECUTIVE_FAILURES : (++consecutiveFailures);
        if (fails >= MAX_CONSECUTIVE_FAILURES) {
            tripCircuitBreaker(appContext(), "Karaoke disabled: " + reason);
        }
    }

    private static byte[] sliceDryFallback(byte[] src, int off, int len) {
        if (src == null) return null;
        if (off == 0 && len == src.length) return src;
        byte[] out = new byte[len];
        if (off >= 0 && off < src.length) {
            System.arraycopy(src, off, out, 0, Math.min(len, src.length - off));
        }
        return out;
    }

    private static IBinder awaitBinder(long timeoutMs) {
        Context app = appContext();
        ensureBound(app);
        long deadline = SystemClock.uptimeMillis() + timeoutMs;
        synchronized (LOCK) {
            while ((serviceBinder == null || !serviceBinder.isBinderAlive()) && enabled) {
                long left = deadline - SystemClock.uptimeMillis();
                if (left <= 0L) break;
                try {
                    LOCK.wait(left);
                } catch (InterruptedException e) {
                    break;
                }
            }
            return serviceBinder;
        }
    }
}
