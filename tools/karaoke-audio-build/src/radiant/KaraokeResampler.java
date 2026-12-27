package radiant;

/**
 * Converts 16-bit stereo PCM between the stream's sample rate and the 44.1 kHz the models were trained at.
 * Fed at any other rate they hear the music at the wrong pitch, and separate it badly.
 *
 * Windowed-sinc interpolation with one precomputed filter per phase. Positions are exact fractions, so hops line
 * up with each other and with the dry signal. Used by the worker thread only.
 */
final class KaraokeResampler {
    static final int MODEL_RATE = 44100;
    /** Zero crossings on each side of the filter's centre. */
    private static final int HALF_WIDTH = 24;
    private static final double KAISER_BETA = 9.0;
    private static final int MAX_PHASES = 2048;

    final int rate;
    /** Stream frames per model frame, as the fraction num / den. */
    private final int num;
    private final int den;
    private final float[][] toModelFilters;
    private final float[][] toStreamFilters;
    private float[] left = new float[0];
    private float[] right = new float[0];

    private KaraokeResampler(int rate, int num, int den) {
        this.rate = rate;
        this.num = num;
        this.den = den;
        toModelFilters = filters(den, Math.min(1.0, (double) den / num));
        toStreamFilters = filters(num, Math.min(1.0, (double) num / den));
    }

    /** Null for rates without a small enough ratio to 44.1 kHz; no music service uses one. */
    static KaraokeResampler create(int rate) {
        if (rate <= 0) return null;
        int a = rate;
        int b = MODEL_RATE;
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        int num = rate / a;
        int den = MODEL_RATE / a;
        return num <= MAX_PHASES && den <= MAX_PHASES ? new KaraokeResampler(rate, num, den) : null;
    }

    /** First model frame needed to rebuild the stream frames from {@code streamFrame} on. */
    int modelStart(int streamFrame) {
        return Math.max(0, (int) ((long) streamFrame * den / num) - HALF_WIDTH - 2);
    }

    /** End (exclusive) of the model frames needed to rebuild the stream frames before {@code streamEnd}. */
    int modelEnd(int streamEnd, int modelFrames) {
        return (int) Math.min((long) modelFrames, (long) streamEnd * den / num + HALF_WIDTH + 3);
    }

    /** Fills {@code dst} with {@code dstFrames} model frames; frame 0 of both buffers is the same instant. */
    void toModel(byte[] src, int srcFrames, byte[] dst, int dstFrames) {
        convert(src, srcFrames, 0L, dst, dstFrames, 0, num, den, toModelFilters);
    }

    /**
     * Writes {@code dstFrames} stream frames starting at stream frame {@code dstStart}, from model frames whose
     * first one is model frame {@code srcStart}.
     */
    void toStream(byte[] src, int srcFrames, int srcStart, byte[] dst, int dstStart, int dstFrames) {
        convert(src, srcFrames, srcStart, dst, dstFrames, dstStart, den, num, toStreamFilters);
    }

    /** Output frame n sits at input position n * step / phases. */
    private void convert(byte[] src, int srcFrames, long srcStart, byte[] dst, int dstFrames, int dstStart,
                         int step, int phases, float[][] filters) {
        if (left.length < srcFrames) {
            left = new float[srcFrames];
            right = new float[srcFrames];
        }
        float[] l = left;
        float[] r = right;
        for (int i = 0; i < srcFrames; i++) {
            int o = i * 4;
            l[i] = (src[o] & 0xFF) | (src[o + 1] << 8);
            r[i] = (src[o + 2] & 0xFF) | (src[o + 3] << 8);
        }
        int taps = filters[0].length;
        int before = taps / 2 - 1;
        for (int n = 0; n < dstFrames; n++) {
            long pos = (long) (dstStart + n) * step;
            float[] h = filters[(int) (pos % phases)];
            int first = (int) (pos / phases - srcStart) - before;
            int from = Math.max(0, -first);
            int to = Math.min(taps, srcFrames - first);
            float sl = 0f;
            float sr = 0f;
            for (int k = from; k < to; k++) {
                float w = h[k];
                sl += w * l[first + k];
                sr += w * r[first + k];
            }
            put(dst, n * 4, sl);
            put(dst, n * 4 + 2, sr);
        }
    }

    private static void put(byte[] dst, int off, float v) {
        int s = Math.round(v);
        if (s < -32768) s = -32768; else if (s > 32767) s = 32767;
        dst[off] = (byte) s;
        dst[off + 1] = (byte) (s >> 8);
    }

    private static float[][] filters(int phases, double cutoff) {
        int half = (int) Math.ceil(HALF_WIDTH / cutoff);
        int taps = 2 * half;
        float[][] out = new float[phases][taps];
        double norm = bessel(KAISER_BETA);
        for (int p = 0; p < phases; p++) {
            double[] h = new double[taps];
            double sum = 0.0;
            for (int k = 0; k < taps; k++) {
                double x = k - (half - 1) - (double) p / phases;
                double u = x / half;
                double win = Math.abs(u) >= 1.0 ? 0.0 : bessel(KAISER_BETA * Math.sqrt(1.0 - u * u)) / norm;
                double a = Math.PI * x * cutoff;
                h[k] = win * (Math.abs(a) < 1e-9 ? 1.0 : Math.sin(a) / a);
                sum += h[k];
            }
            for (int k = 0; k < taps; k++) out[p][k] = (float) (h[k] / sum);
        }
        return out;
    }

    private static double bessel(double x) {
        double sum = 1.0;
        double term = 1.0;
        for (int k = 1; k < 40; k++) {
            term *= (x / (2 * k)) * (x / (2 * k));
            sum += term;
        }
        return sum;
    }
}
