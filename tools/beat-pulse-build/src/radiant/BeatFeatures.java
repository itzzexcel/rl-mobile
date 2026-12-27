package radiant;

/**
 * Turns samples into about 43 frames per second of five numbers: how sharply the kick range rose, the overall
 * loudness, the bass and the voice loudness, and how sharply the high range (snares, cymbals) rose. One thread adds samples; others may read frames below {@link #count()}.
 */
final class BeatFeatures {
    static final int WINDOW = 2048;
    static final int HOP = 1024;
    /** Frames kept, over 40 seconds. */
    static final int KEPT = 2048;
    /** Where inside its window a frame's kick is felt, measured with clicks. */
    private static final float ONSET_POINT = 0.44f;

    final float framesPerSec;
    private final float rate;
    private final float[] ring = new float[WINDOW];
    private final float[] kick = new float[KEPT];
    private final float[] energy = new float[KEPT];
    private final float[] bass = new float[KEPT];
    private final float[] air = new float[KEPT];
    private final float[] voice = new float[KEPT];
    private int ringPos;
    private long samples;
    private volatile int count;

    private static final float[] SHAPE = new float[WINDOW];
    private static final float[] COS = new float[WINDOW / 2];
    private static final float[] SIN = new float[WINDOW / 2];

    static {
        for (int i = 0; i < WINDOW; i++) SHAPE[i] = (float) (0.54 - 0.46 * Math.cos(2 * Math.PI * i / (WINDOW - 1)));
        for (int i = 0; i < WINDOW / 2; i++) {
            COS[i] = (float) Math.cos(2 * Math.PI * i / WINDOW);
            SIN[i] = (float) -Math.sin(2 * Math.PI * i / WINDOW);
        }
    }

    private final float[] re = new float[WINDOW];
    private final float[] im = new float[WINDOW];
    private final int kickFirst;
    private final int kickLast;
    private final int bassFirst;
    private final int bassLast;
    private final float[] previous;
    private final int voiceFirst;
    private final int airFirst;
    private final int airLast;
    private float previousAir;
    private boolean hasPrevious;

    BeatFeatures(float rate) {
        this.rate = rate;
        framesPerSec = rate / HOP;
        float bin = rate / WINDOW;
        kickFirst = Math.max(1, Math.round(35 / bin));
        kickLast = Math.max(kickFirst, Math.round(150 / bin));
        bassFirst = Math.max(1, Math.round(40 / bin));
        bassLast = Math.max(bassFirst, Math.round(120 / bin));
        previous = new float[kickLast + 1];
        voiceFirst = Math.round(300 / bin);
        airFirst = Math.round(2500 / bin);
        airLast = Math.min(WINDOW / 2 - 1, Math.round(10000 / bin));
    }

    int count() {
        return count;
    }

    float kick(int frame) {
        return readable(frame) ? kick[frame % KEPT] : 0f;
    }

    float energy(int frame) {
        return readable(frame) ? energy[frame % KEPT] : 0f;
    }

    float bass(int frame) {
        return readable(frame) ? bass[frame % KEPT] : 0f;
    }

    float voice(int frame) {
        return readable(frame) ? voice[frame % KEPT] : 0f;
    }

    float air(int frame) {
        return readable(frame) ? air[frame % KEPT] : 0f;
    }

    private boolean readable(int frame) {
        int n = count;
        return frame >= 0 && frame < n && frame > n - KEPT + 8;
    }

    /** Fractional frame whose content sounds at this moment of the stream. */
    double frameAt(double sec) {
        return (sec * rate - WINDOW * ONSET_POINT) / HOP;
    }

    void add(float sample) {
        ring[ringPos] = sample;
        ringPos = (ringPos + 1) % WINDOW;
        samples++;
        if (samples >= WINDOW && (samples - WINDOW) % HOP == 0) analyse();
    }

    private void analyse() {
        float power = 0f;
        for (int i = 0; i < WINDOW; i++) {
            float s = ring[(ringPos + i) % WINDOW];
            power += s * s;
            re[i] = s * SHAPE[i];
            im[i] = 0f;
        }
        transform();
        float rise = 0f;
        for (int bin = kickFirst; bin <= kickLast; bin++) {
            float level = (float) Math.log(1f + 100f * magnitude(bin));
            rise += Math.max(0f, level - previous[bin]);
            previous[bin] = level;
        }
        float low = 0f;
        for (int bin = bassFirst; bin <= bassLast; bin++) {
            float m = magnitude(bin);
            low += m * m;
        }
        float middle = 0f;
        for (int bin = voiceFirst; bin < airFirst; bin++) {
            float m = magnitude(bin);
            middle += m * m;
        }
        float high = 0f;
        for (int bin = airFirst; bin <= airLast; bin++) high += magnitude(bin);
        high = (float) Math.log(1f + 1000f * high / (airLast - airFirst + 1));
        int at = count % KEPT;
        voice[at] = finite((float) Math.sqrt(middle));
        air[at] = finite(hasPrevious ? Math.max(0f, high - previousAir) : 0f);
        previousAir = high;
        kick[at] = finite(hasPrevious ? rise / (kickLast - kickFirst + 1) : 0f);
        energy[at] = finite((float) Math.sqrt(power / WINDOW));
        bass[at] = finite((float) Math.sqrt(low));
        hasPrevious = true;
        count = count + 1;
    }

    private static float finite(float v) {
        return v >= 0f && v < 1e6f ? v : 0f;
    }

    private float magnitude(int bin) {
        return (float) Math.sqrt(re[bin] * re[bin] + im[bin] * im[bin]) / WINDOW;
    }

    private void transform() {
        for (int i = 1, j = 0; i < WINDOW; i++) {
            int bit = WINDOW >> 1;
            for (; (j & bit) != 0; bit >>= 1) j ^= bit;
            j ^= bit;
            if (i < j) {
                float t = re[i];
                re[i] = re[j];
                re[j] = t;
            }
        }
        for (int len = 2; len <= WINDOW; len <<= 1) {
            int half = len >> 1;
            int step = WINDOW / len;
            for (int start = 0; start < WINDOW; start += len) {
                for (int k = 0; k < half; k++) {
                    float c = COS[k * step];
                    float s = SIN[k * step];
                    int a = start + k;
                    int b = a + half;
                    float x = re[b] * c - im[b] * s;
                    float y = re[b] * s + im[b] * c;
                    re[b] = re[a] - x;
                    im[b] = im[a] - y;
                    re[a] += x;
                    im[a] += y;
                }
            }
        }
    }
}
