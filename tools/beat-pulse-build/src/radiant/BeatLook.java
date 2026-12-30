package radiant;

/**
 * How bright and how blurred the background is for a cover, like in Apple Music. Compared with 39 screenshots of it
 * that show the cover next to its background. The light depends clearly on the cover. The blur does not: Apple's
 * pictures are about equally soft whatever the cover, and ours only need more blur for covers full of contrast.
 * Covers of middling light and contrast get zeros and a blur of 1, so they look as they did before this existed.
 */
final class BeatLook {
    /** The cover's average colour, 0 to 1. */
    final float[] mean;
    /** 1 for bright covers. Apple keeps those much brighter than the rest, but never white. */
    final float light;
    /** 1 for covers of a single colour that are not bright. That colour keeps its light instead of getting deeper. */
    final float one;
    /** 1 for nearly black covers, which Apple lifts to a dark grey. */
    final float dark;
    /**
     * 1 for covers of many different colours. Blurred together those cancel out to grey, so every field keeps the hue
     * that is left in it, and none may stand out like a lamp.
     */
    final float many;
    /** How low the ceiling for the colour of such covers is. Below 1 for the most colourful ones. */
    final float ceiling;
    /** Factor for the blur. Light and dark parts of a cover would otherwise stay visible as patches. */
    final float blur;
    /**
     * Factor for the finished picture. The brightness of the background follows that of the cover along a straight
     * line, measured on 14 covers from black to white.
     */
    final float gain;
    /** How much of the shade at the foot stays. Most covers need hardly any. */
    final float foot;
    /** How far greys lean to the average colour. More for muted covers, unless that would make them green. */
    final float lean;
    /** Extra contrast between light and dark areas. Muted covers need much of it, and vivid ones none. */
    final float deep;
    /** The brightness that the contrast turns around. */
    final float pivot;
    /** The finished background's average colour. */
    final float[] shade;

    private BeatLook(float[] mean, float light, float one, float dark, float many, float ceiling, float blur, float gain, float foot,
                     float lean, float deep, float pivot, float[] shade) {
        this.mean = mean;
        this.light = light;
        this.one = one;
        this.dark = dark;
        this.many = many;
        this.ceiling = ceiling;
        this.blur = blur;
        this.gain = gain;
        this.foot = foot;
        this.lean = lean;
        this.deep = deep;
        this.pivot = pivot;
        this.shade = shade;
    }

    /** Before the first cover. */
    static BeatLook none() {
        return new BeatLook(new float[3], 0f, 0f, 0f, 0f, 1f, 1f, 1f, 1f, 0.4f, 0f, 0.2f, new float[3]);
    }

    /** @param pixels ARGB */
    static BeatLook of(int[] pixels) {
        double[] sum = new double[3];
        double[] hues = new double[3];
        double lumas = 0, lumaSquares = 0, chromas = 0, ranges = 0;
        for (int c : pixels) {
            double luma = 0;
            int most = Math.max(c >> 16 & 0xFF, Math.max(c >> 8 & 0xFF, c & 0xFF));
            int least = Math.min(c >> 16 & 0xFF, Math.min(c >> 8 & 0xFF, c & 0xFF));
            ranges += (most - least) / 255.0;
            for (int i = 0; i < 3; i++) {
                double v = (c >> 16 - 8 * i & 0xFF) / 255.0;
                sum[i] += v;
                luma += v * (i == 0 ? 0.299 : i == 1 ? 0.587 : 0.114);
            }
            double chroma = 0;
            for (int i = 0; i < 3; i++) {
                double d = (c >> 16 - 8 * i & 0xFF) / 255.0 - luma;
                hues[i] += d;
                chroma += d * d;
            }
            chromas += Math.sqrt(chroma);
            lumas += luma;
            lumaSquares += luma * luma;
        }
        int n = Math.max(1, pixels.length);
        float[] mean = new float[3];
        for (int i = 0; i < 3; i++) mean[i] = (float) (sum[i] / n);
        double luma = lumas / n;
        double contrast = Math.sqrt(Math.max(0, lumaSquares / n - luma * luma));
        float light = step(0.50, 0.72, luma);
        float dark = 1f - step(0.06, 0.20, luma);
        float one = (1f - step(0.08, 0.17, contrast)) * (1f - step(0.40, 0.58, luma)) * (1f - dark);
        // The share of the colour that gets lost when everything is mixed
        double lost = 1 - Math.sqrt(hues[0] * hues[0] + hues[1] * hues[1] + hues[2] * hues[2]) / Math.max(1e-3 * n, chromas);
        float many = step(0.15, 0.45, lost) * step(0.03, 0.09, chromas / n);
        double usual = 0.23 * n / Math.max(1e-3 * n, ranges);
        float ceiling = (float) Math.min(1, usual * usual);
        float blur = Math.max(1f + 0.35f * step(0.22, 0.36, contrast), 1f + 0.5f * many);
        float muted = 1f - step(0.10, 0.20, chromas / n);
        float lean = 0.4f + 1.2f * muted * step(0, 0.06, (Math.max(mean[0], mean[2]) - mean[1]) / Math.max(luma, 0.02));
        float deep = 2f * muted * (1f - 0.8f * light);
        float[] shade = new float[3];
        BeatLook plain = new BeatLook(mean, light, one, dark, many, ceiling, blur, 1f, 1f, lean, deep, 1f, shade);
        // Vivid covers of middling light keep the look that everything else was tuned from
        float kept = step(0.21, 0.26, chromas / n) * (1f - step(0.05, 0.12, Math.abs(luma - 0.29)));
        float pivot = plain.average(pixels, shade);
        double wanted = 0.058 + 0.463 * luma;
        float gain = (float) Math.max(0.35, Math.min(1.5, wanted / Math.max(0.02, pivot)));
        gain = mix(gain, 1f, kept);
        for (int i = 0; i < 3; i++) shade[i] *= gain;
        return new BeatLook(mean, light, one, dark, many, ceiling, blur, gain, mix(0.25f, 1f, kept), lean, deep, pivot, shade);
    }

    /**
     * The colour that the shader in BeatScene gives this cover on average, above the shaded foot. The copies there are
     * larger than the screen, so the middle of the cover counts most. Returns its luma.
     */
    private float average(int[] pixels, float[] out) {
        int side = (int) Math.round(Math.sqrt(pixels.length));
        int parts = Math.min(16, side);
        if (parts == 0 || side * side != pixels.length) return 0.2f;
        float[][] cells = new float[parts * parts][3];
        float[] weights = new float[parts * parts];
        float[] middle = new float[3];
        float whole = 0;
        for (int k = 0; k < cells.length; k++) {
            int x0 = k % parts * side / parts, x1 = (k % parts + 1) * side / parts;
            int y0 = k / parts * side / parts, y1 = (k / parts + 1) * side / parts;
            for (int y = y0; y < y1; y++) for (int x = x0; x < x1; x++) for (int i = 0; i < 3; i++) {
                cells[k][i] += (pixels[y * side + x] >> 16 - 8 * i & 0xFF) / 255f / ((x1 - x0) * (y1 - y0));
            }
            double dx = (k % parts + 0.5) / parts - 0.5, dy = (k / parts + 0.5) / parts - 0.5;
            weights[k] = (float) Math.exp(-(dx * dx + dy * dy) / (2 * 0.27 * 0.27));
            whole += weights[k];
            for (int i = 0; i < 3; i++) middle[i] += cells[k][i] * weights[k];
        }
        for (int i = 0; i < 3; i++) middle[i] /= whole;
        for (int k = 0; k < cells.length; k++) {
            // The blur takes some of the difference away
            for (int i = 0; i < 3; i++) cells[k][i] = mix(middle[i], cells[k][i], 0.8f);
            graded(cells[k]);
            for (int i = 0; i < 3; i++) out[i] += cells[k][i] * weights[k] / whole;
        }
        return Math.max(0.02f, luma(out));
    }

    /** What GRADE in BeatScene does to a colour, without the contrast. Keep both the same. */
    private void graded(float[] c) {
        float grey = luma(c);
        float least = Math.min(c[0], Math.min(c[1], c[2]));
        float hue = most(c) - least;
        float vivid = step(0.05, 0.22, hue);
        float calm = 1f - (1f - 0.57f * light) * (1f - 0.88f * one);
        float full = 3f / (1f + 3f * ceiling * hue);
        float rich = Math.min(mix(mix(mix(1.6f, 2.6f, vivid), 1f, calm), full, many), Math.max(1f - many, 0.97f * grey / Math.max(grey - least, 0.001f)));
        float real = mix(Math.max(vivid, step(0.02, 0.30, hue)), 1f, many);
        vivid *= 1f - many;
        float[] o = new float[3];
        for (int i = 0; i < 3; i++) {
            float strong = Math.max(0f, mix(grey, c[i], rich));
            float plain = grey * mix(1f, mean[i] / Math.max(luma(mean), 0.02f), lean);
            o[i] = Math.max(0f, mix(plain, strong, real));
        }
        float dim = 1f - step(0, 0.75, most(o));
        for (int i = 0; i < 3; i++) {
            float lift = (0.048f + 0.037f * mean[i] / Math.max(most(mean), 0.02f)) * (1f + 1.07f * dark);
            o[i] = o[i] * mix(0.56f, 0.73f, vivid) * (1f + 0.47f * light + 0.84f * one) + lift * dim;
        }
        float top = most(o);
        float knee = mix(0.50f, 0.66f, vivid);
        float room = mix(0.16f, 0.19f, vivid);
        float over = Math.max(0f, top - knee) / room;
        for (int i = 0; i < 3; i++) c[i] = o[i] * (Math.min(top, knee) + room * over / (1f + over)) / Math.max(top, 0.001f);
    }

    private static float luma(float[] c) {
        return 0.299f * c[0] + 0.587f * c[1] + 0.114f * c[2];
    }

    private static float most(float[] c) {
        return Math.max(c[0], Math.max(c[1], c[2]));
    }

    /** On the way from this look to the next one. */
    BeatLook towards(BeatLook next, float t) {
        float[] m = new float[3];
        float[] s = new float[3];
        for (int i = 0; i < 3; i++) {
            m[i] = mix(mean[i], next.mean[i], t);
            s[i] = mix(shade[i], next.shade[i], t);
        }
        return new BeatLook(m, mix(light, next.light, t), mix(one, next.one, t), mix(dark, next.dark, t),
                mix(many, next.many, t), mix(ceiling, next.ceiling, t), mix(blur, next.blur, t),
                mix(gain, next.gain, t), mix(foot, next.foot, t),
                mix(lean, next.lean, t), mix(deep, next.deep, t), mix(pivot, next.pivot, t), s);
    }

    private static float mix(float a, float b, float t) {
        return a + (b - a) * t;
    }

    private static float step(double from, double to, double v) {
        double t = Math.max(0, Math.min(1, (v - from) / (to - from)));
        return (float) (t * t * (3 - 2 * t));
    }
}
