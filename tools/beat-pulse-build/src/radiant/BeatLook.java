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

    private BeatLook(float[] mean, float light, float one, float dark, float many, float ceiling, float blur) {
        this.mean = mean;
        this.light = light;
        this.one = one;
        this.dark = dark;
        this.many = many;
        this.ceiling = ceiling;
        this.blur = blur;
    }

    /** Before the first cover. */
    static BeatLook none() {
        return new BeatLook(new float[3], 0f, 0f, 0f, 0f, 1f, 1f);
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
        return new BeatLook(mean, light, one, dark, many, ceiling, blur);
    }

    /** On the way from this look to the next one. */
    BeatLook towards(BeatLook next, float t) {
        float[] m = new float[3];
        for (int i = 0; i < 3; i++) m[i] = mix(mean[i], next.mean[i], t);
        return new BeatLook(m, mix(light, next.light, t), mix(one, next.one, t), mix(dark, next.dark, t),
                mix(many, next.many, t), mix(ceiling, next.ceiling, t), mix(blur, next.blur, t));
    }

    private static float mix(float a, float b, float t) {
        return a + (b - a) * t;
    }

    private static float step(double from, double to, double v) {
        double t = Math.max(0, Math.min(1, (v - from) / (to - from)));
        return (float) (t * t * (3 - 2 * t));
    }
}
