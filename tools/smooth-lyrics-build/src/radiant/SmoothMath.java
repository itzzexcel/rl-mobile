package radiant;

/** Curves of the lyrics. The numbers were measured frame by frame at 120 Hz. */
final class SmoothMath {
    /** How long a line takes to reach its new place, and how much later each line below it starts. */
    static final double SCROLL_MS = 450;
    static final double STAGGER_MS = 35;
    static final double LIFT_MS = 650;
    static final double FADE_MS = 350;

    private SmoothMath() {}

    /**
     * How long the last word of a line lasts. Radiant often holds it until the next line starts, which leaves no time to
     * move on. A long one is over a little earlier, but never loses more than 40 %.
     */
    static long last(long start, long length, long next) {
        if (length < 400 || next <= start) return length;
        return Math.min(length, Math.max(length * 6 / 10, next - start - 480));
    }

    /** When to move on to a line that starts at a time, after one that is over at another. */
    static double turn(double over, double start, double lead, double rest) {
        return Math.min(start, Math.max(start - lead, over + rest));
    }

    static float clamp(double v) {
        return v <= 0 ? 0f : v >= 1 ? 1f : (float) v;
    }

    /** Share of the way that is done, for the scroll from line to line. */
    static float scroll(double ms) {
        return bezier(clamp(ms / SCROLL_MS), 0.4f, 0.2f, 0f, 0.9f);
    }

    static float lift(double ms) {
        return bezier(clamp(ms / LIFT_MS), 0.25f, 0.2f, 0.5f, 1f);
    }

    static float ease(double t) {
        float v = clamp(t);
        return v * v * (3f - 2f * v);
    }

    /** CSS cubic-bezier. */
    static float bezier(float x, float x1, float y1, float x2, float y2) {
        if (x <= 0f) return 0f;
        if (x >= 1f) return 1f;
        float low = 0f, high = 1f, t = x;
        for (int i = 0; i < 20; i++) {
            float at = curve(t, x1, x2);
            if (Math.abs(at - x) < 1e-5f) break;
            if (at < x) low = t; else high = t;
            t = (low + high) / 2f;
        }
        return curve(t, y1, y2);
    }

    private static float curve(float t, float a, float b) {
        float u = 1f - t;
        return 3f * u * u * t * a + 3f * u * t * t * b + t * t * t;
    }

    /**
     * Slopes for a curve through the points that never overshoots them (Fritsch-Carlson), so the wipe changes speed
     * softly from one syllable to the next and still meets every one in time.
     */
    static double[] slopes(double[] t, double[] x, int n) {
        double[] m = new double[n];
        if (n < 2) return m;
        double[] d = new double[n - 1];
        for (int i = 0; i < n - 1; i++) d[i] = (x[i + 1] - x[i]) / Math.max(1e-3, t[i + 1] - t[i]);
        m[0] = d[0];
        m[n - 1] = d[n - 2];
        for (int i = 1; i < n - 1; i++) {
            if (d[i - 1] * d[i] <= 0) continue;
            double a = t[i] - t[i - 1], b = t[i + 1] - t[i];
            double w1 = 2 * b + a, w2 = b + 2 * a;
            m[i] = (w1 + w2) / (w1 / d[i - 1] + w2 / d[i]);
        }
        return m;
    }

    static double at(double[] t, double[] x, double[] m, int n, double now) {
        if (now <= t[0]) return x[0];
        if (now >= t[n - 1]) return x[n - 1];
        int i = 0;
        while (i < n - 2 && now >= t[i + 1]) i++;
        double h = Math.max(1e-3, t[i + 1] - t[i]);
        double s = Math.min(1, (now - t[i]) / h);
        double s2 = s * s, s3 = s2 * s;
        return (2 * s3 - 3 * s2 + 1) * x[i] + (s3 - 2 * s2 + s) * h * m[i] + (-2 * s3 + 3 * s2) * x[i + 1] + (s3 - s2) * h * m[i + 1];
    }
}
