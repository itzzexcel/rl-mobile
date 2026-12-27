package radiant;

/**
 * Turns the sound into movement. What is heard leads: the bass swells one area for as long as it lasts, the voice and
 * melody swell the other, and every hit pushes, on the beat or not. The planned beats only add weight to the main hits
 * and decide the light, which must never flash quickly.
 */
final class BeatMotion {
    static final double RISE_SEC = 0.075;
    /** Accents closer than this are final. */
    private static final double COMMIT_SEC = 0.15;
    private static final int KEPT = 64;
    /** Reach of a planned beat's quick and slow part, the same at any tempo. */
    private static final double QUICK_SEC = 0.09;
    private static final double SLOW_SEC = 0.24;

    /** 0..1 each, read after {@link #step}. */
    float low;
    float voice;
    float light;
    float energy;
    float air;
    /** -1..1, the side that leads. */
    float sway;
    /** Counts the clear hits, at most one every 0.42 s. */
    int hops;
    /** Ever growing position of the flow. */
    float flow;

    private final BeatFeatures features;
    private final BeatTracker tracker;
    private double[] times = new double[KEPT];
    private float[] strengths = new float[KEPT];
    private int count;
    private volatile float bassReference = 1f;
    private volatile float voiceReference = 1f;
    private volatile float kickReference = 1f;
    private volatile float songEnergy = 1f;
    private float push;
    private float sinceTurn;
    private float side = 1f;
    private float swaySpeed;

    BeatMotion(BeatFeatures features) {
        this.features = features;
        tracker = new BeatTracker(features);
    }

    boolean reads(BeatFeatures other) {
        return features == other;
    }

    void continueFrom(BeatMotion old) {
        low = old.low;
        voice = old.voice;
        light = old.light;
        push = old.push;
        energy = old.energy;
        air = old.air;
        sway = old.sway;
        swaySpeed = old.swaySpeed;
        side = old.side;
        hops = old.hops;
        flow = old.flow;
    }

    /** Worker thread: plans the accents after {@code frame}, the one being heard. */
    void plan(double frame) {
        tracker.update((int) Math.round(frame));
        bassReference = tracker.bassReference;
        voiceReference = tracker.voiceReference;
        kickReference = tracker.kickReference;
        songEnergy = tracker.songEnergy;
        double fps = features.framesPerSec;
        double open = frame + COMMIT_SEC * fps;
        double[] t = new double[KEPT];
        float[] s = new float[KEPT];
        int n = 0;
        for (int i = 0; i < count; i++) {
            if (times[i] > open || times[i] < frame - 3 * fps) continue;
            t[n] = times[i];
            s[n++] = strengths[i];
        }
        double gap = BeatTracker.MIN_ACCENT_GAP_SEC * fps;
        for (int i = 0; i < tracker.accentCount && n < KEPT; i++) {
            double at = tracker.accentFrame[i];
            if (at <= open || (n > 0 && at - t[n - 1] < gap)) continue;
            t[n] = at;
            s[n++] = tracker.accentStrength[i];
        }
        synchronized (this) {
            times = t;
            strengths = s;
            count = n;
        }
    }

    /** UI thread: moves to a fractional frame, {@code dt} seconds after the last call. */
    void step(double frame, float dt) {
        double fps = features.framesPerSec;
        float beat = plannedBeat(frame);

        // Held notes keep their swell, but what changes moves more than what stays
        float bass = level(BASS, frame, 1.6) / bassReference;
        float bassRise = Math.max(0f, bass - level(BASS, frame, 14) / bassReference);
        float melody = level(VOICE, frame, 2.4) / voiceReference;
        float melodyRise = Math.max(0f, melody - level(VOICE, frame, 18) / voiceReference);

        // Any hit pushes, wherever it falls; the look ahead makes the push start in time
        float hit = Math.max(0f, level(KICK, frame + 0.03 * fps, 0.8) / kickReference * 1.9f - 0.22f);
        push = Math.max(push * (float) Math.exp(-dt / 0.15f), Math.min(1f, hit));
        float played = Math.max(push * 0.7f, beat);

        float lowTarget = Math.min(1f, 0.30f * Math.min(1f, bass) + 0.9f * bassRise + 0.62f * played);
        low += (lowTarget - low) * ease(dt, lowTarget > low ? 0.028f : 0.075f);
        float voiceTarget = Math.min(1f, 0.32f * Math.min(1f, melody) + 1.3f * melodyRise + 0.25f * played);
        voice += (voiceTarget - voice) * ease(dt, voiceTarget > voice ? 0.05f : 0.14f);
        light = beat;

        int at = (int) Math.floor(frame);
        energy += (Math.min(1f, features.energy(at) / songEnergy) - energy) * ease(dt, 0.7f);
        float snap = Math.min(1f, features.air(at) * 1.1f);
        air += (snap - air) * ease(dt, snap > air ? 0.02f : 0.13f);

        // Leans to the other side on a clear hit, never in a hurry
        sinceTurn += dt;
        if (played > 0.55f && sinceTurn > 0.42f) {
            side = -side;
            hops++;
            sinceTurn = 0f;
        }
        // A loose spring: it swings past the side it goes to and comes back
        float pull = 22f * (side * (0.25f + 0.45f * energy + 0.3f * low) - sway) - 5f * swaySpeed;
        swaySpeed += pull * dt;
        sway = Math.max(-1.3f, Math.min(1.3f, sway + swaySpeed * dt));
        flow += dt * (0.17f + 0.055f * energy + 0.04f * low);
        if (flow > 6283f) flow -= 6283.1855f;
    }

    private float plannedBeat(double frame) {
        double[] t;
        float[] s;
        int n;
        synchronized (this) {
            t = times;
            s = strengths;
            n = count;
        }
        double fps = features.framesPerSec;
        double rise = RISE_SEC * fps;
        float now = 0f;
        for (int i = 0; i < n; i++) {
            double since = frame - t[i];
            if (since < -rise) break;
            float shape;
            if (since < 0) {
                float x = (float) (1 + since / rise);
                shape = x * x * (3 - 2 * x);
            } else {
                double quick = since / (QUICK_SEC * fps);
                double slow = since / (SLOW_SEC * fps);
                if (slow > 12) continue;
                shape = (float) (0.55 * (1 + quick) * Math.exp(-quick) + 0.45 * Math.exp(-slow * slow * 0.5 - slow * 0.3));
            }
            // Joins a fading swell with the next one smoothly
            float v = shape * s[i];
            now = now + v - now * v;
        }
        return now;
    }

    private static final int BASS = 0;
    private static final int VOICE = 1;
    private static final int KICK = 2;

    /** Smooth value around a moment. It looks to both sides, so it does not lag behind the sound. */
    private float level(int which, double frame, double spread) {
        int reach = (int) Math.ceil(spread * 2.5);
        int middle = (int) Math.round(frame);
        double sum = 0;
        double weights = 0;
        for (int i = middle - reach; i <= middle + reach; i++) {
            if (i < 0 || i >= features.count()) continue;
            double d = (i - frame) / spread;
            double w = Math.exp(-0.5 * d * d);
            sum += w * (which == BASS ? features.bass(i) : which == VOICE ? features.voice(i) : features.kick(i));
            weights += w;
        }
        return weights > 0 ? (float) (sum / weights) : 0f;
    }

    /** Settles down while nothing plays. */
    void rest(float dt) {
        float keep = (float) Math.exp(-dt / 0.35f);
        low *= keep;
        voice *= keep;
        light *= keep;
        push *= keep;
        energy *= keep;
        air *= keep;
        sway *= keep;
        swaySpeed = 0f;
        flow += dt * 0.08f;
    }

    private static float ease(float dt, float seconds) {
        return 1f - (float) Math.exp(-dt / seconds);
    }
}
