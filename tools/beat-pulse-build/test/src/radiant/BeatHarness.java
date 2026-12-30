package radiant;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/** Plays signals through the detector as the phone would: only 1.5 seconds ahead of the listener. */
public final class BeatHarness {
    private static final double AHEAD_SEC = 1.5;
    private static final int UI_FPS = 120;
    private static int failures;

    static final class Result {
        final List<Double> peaks = new ArrayList<Double>();
        final List<Float> heights = new ArrayList<Float>();
        double maxStep;
        double mean;
        double max;
        double planMs;
        double swayMax;
        double lowStep;
        double voiceMax;
        int moves;
    }

    static Result play(float[] x, int rate) {
        BeatFeatures features = new BeatFeatures(rate);
        BeatMotion motion = new BeatMotion(features);
        Result r = new Result();
        int written = 0;
        double nextPlan = 0;
        float before = 0f;
        float last = 0f;
        float lastLow = 0f;
        float lowFloor = 0f;
        boolean rising = false;
        int n = 0;
        int plans = 0;
        long planNs = 0;
        for (double t = 0; t < (double) x.length / rate; t += 1.0 / UI_FPS) {
            int until = (int) Math.min(x.length, (t + AHEAD_SEC) * rate);
            while (written < until) features.add(x[written++]);
            double frame = features.frameAt(t);
            if (t >= nextPlan) {
                long at = System.nanoTime();
                motion.plan(frame);
                planNs += System.nanoTime() - at;
                plans++;
                nextPlan = t + 0.2;
            }
            motion.step(frame, 1f / UI_FPS);
            float v = motion.light;
            float low = motion.low;
            r.lowStep = Math.max(r.lowStep, t > 4 ? Math.abs(low - lastLow) : 0);
            if (low > 0.2f && low > lowFloor + 0.12f && !rising) {
                rising = true;
                r.moves++;
            }
            if (low < lastLow) {
                rising = false;
                lowFloor = low;
            }
            lastLow = low;
            r.voiceMax = Math.max(r.voiceMax, motion.voice);
            r.swayMax = Math.max(r.swayMax, Math.abs(motion.sway));
            check(motion.flow == motion.flow && motion.sway == motion.sway, "not a number");
            if (n > 1 && last > before && last >= v && last > 0.3f) {
                r.peaks.add(t - 1.0 / UI_FPS);
                r.heights.add(last);
            }
            if (t > 4) r.maxStep = Math.max(r.maxStep, Math.abs(v - last));
            r.mean += v;
            r.max = Math.max(r.max, v);
            before = last;
            last = v;
            n++;
        }
        r.mean /= n;
        r.planMs = planNs / 1e6 / plans;
        return r;
    }

    static void check(boolean ok, String what) {
        if (ok) return;
        failures++;
        System.out.println("   FAIL: " + what);
    }

    static void drum(float[] x, int rate, double at, double gain) {
        int start = (int) (at * rate);
        for (int i = 0; i < rate / 5 && start + i < x.length; i++) {
            double t = (double) i / rate;
            double phase = 2 * Math.PI * (50 * t + 90 * 0.03 * (1 - Math.exp(-t / 0.03)));
            x[start + i] += (float) (gain * Math.sin(phase) * Math.exp(-t / 0.07) * Math.min(1, t / 0.002));
        }
    }

    /** Beats whose tempo follows {@code from} to {@code to} BPM, over a held bass note. */
    static void tempo(String name, int rate, double from, double to, double wobble) {
        float[] x = new float[40 * rate];
        List<Double> truth = new ArrayList<Double>();
        for (double t = 0.5; t < 39.5; ) {
            drum(x, rate, t, 0.6);
            truth.add(t);
            double bpm = from + (to - from) * t / 40 + wobble * Math.sin(t * 0.7);
            t += 60 / bpm;
        }
        for (int i = 0; i < x.length; i++) x[i] += (float) (0.12 * Math.sin(2 * Math.PI * 70 * i / rate));
        Result r = play(x, rate);
        int found = 0;
        int total = 0;
        double error = 0;
        for (double b : truth) {
            if (b < 5) continue;
            total++;
            double nearest = 1;
            for (double p : r.peaks) if (Math.abs(p - b) < Math.abs(nearest)) nearest = p - b;
            if (Math.abs(nearest) < 0.05) {
                found++;
                error += nearest;
            }
        }
        System.out.println(String.format("== %-26s on the beat %d/%d, average error %+.0f ms, biggest step %.3f",
                name, found, total, 1000 * error / Math.max(1, found), r.maxStep));
        check(found >= total * 0.95, "beats missed");
        check(Math.abs(error / Math.max(1, found)) < 0.015, "peaks not centred on the beats");
        check(r.maxStep < 0.17, "visible jump");
    }

    /** A cover split in two halves of the given colours. */
    static BeatLook cover(int a, int b) {
        int[] pixels = new int[64];
        for (int i = 0; i < pixels.length; i++) pixels[i] = i < 32 ? a : b;
        return BeatLook.of(pixels);
    }

    static void looks() {
        BeatLook white = cover(0xFFFFFFFF, 0xFFE0E0E0);
        BeatLook black = cover(0xFF000000, 0xFF101010);
        BeatLook pink = cover(0xFFD02090, 0xFFC02098);
        // Average light and contrast of the cover that the background was tuned on
        BeatLook tuned = cover(0xFFFF4D6B, 0xFF1A1A1A);
        BeatLook many = cover(0xFFD06010, 0xFF1070C0);
        BeatLook hard = cover(0xFFFFFFFF, 0xFF000000);
        check(white.light == 1f && white.one == 0f && white.dark == 0f, "white cover not bright");
        check(black.dark == 1f && black.light == 0f && black.one == 0f, "black cover not lifted");
        check(pink.one > 0.9f && pink.light == 0f && pink.dark == 0f, "single colour not recognised");
        check(tuned.light == 0f && tuned.one == 0f && tuned.dark == 0f && tuned.many == 0f, "tuned cover changes its light");
        check(tuned.blur == 1f, "tuned cover changes its blur: " + tuned.blur);
        check(hard.blur > 1.3f && pink.blur == 1f && white.blur == 1f, "blur does not follow the contrast");
        check(many.many == 1f && many.blur == 1.5f && many.ceiling <= 1f, "many colours not recognised");
        check(white.many == 0f && black.many == 0f && pink.many == 0f && hard.many == 0f, "colours seen where there are none");
        check(tuned.gain == 1f && tuned.foot == 1f && tuned.deep == 0f && tuned.lean == 0.4f, "tuned cover changes its brightness: " + tuned.gain);
        check(black.deep > 1f && white.deep < 0.5f && white.lean == 0.4f, "contrast does not follow the cover");
        check(white.gain < 1f && black.gain < 1f && black.gain >= 0.35f && white.foot < 0.5f, "brightness does not follow the cover");
        BeatLook half = black.towards(white, 0.5f);
        check(Math.abs(half.light - 0.5f) < 1e-6 && Math.abs(half.dark - 0.5f) < 1e-6, "covers do not blend");
    }

    public static void main(String[] args) throws Exception {
        looks();
        if (args.length == 0) {
            for (int rate : new int[] {44100, 48000}) {
                tempo("steady 120, " + rate, rate, 120, 120, 0);
                tempo("steady 90, " + rate, rate, 90, 90, 0);
            }
            tempo("speeding up 85 to 140", 44100, 85, 140, 0);
            tempo("wandering 110 +-12", 44100, 110, 110, 12);
            Result silence = play(new float[44100 * 10], 44100);
            check(silence.max < 0.05, "moves in silence");
            float[] pad = new float[44100 * 20];
            for (int i = 0; i < pad.length; i++) pad[i] = (float) (0.2 * Math.sin(2 * Math.PI * 65 * i / 44100.0) + 0.1 * Math.sin(2 * Math.PI * 262 * i / 44100.0));
            Result held = play(pad, 44100);
            System.out.println("== held notes: " + held.peaks.size() + " beats shown");
            check(held.peaks.size() <= 1, "beats in held notes");
        }
        for (String path : args) {
            byte[] raw = Files.readAllBytes(Paths.get(path));
            ByteBuffer b = ByteBuffer.wrap(raw).order(ByteOrder.LITTLE_ENDIAN);
            float[] x = new float[raw.length / 2];
            for (int i = 0; i < x.length; i++) x[i] = b.getShort() / 32768f;
            Result r = play(x, 44100);
            double[] gaps = new double[Math.max(0, r.peaks.size() - 1)];
            double shortest = 9;
            for (int i = 0; i < gaps.length; i++) {
                gaps[i] = r.peaks.get(i + 1) - r.peaks.get(i);
                shortest = Math.min(shortest, gaps[i]);
            }
            double[] sorted = gaps.clone();
            java.util.Arrays.sort(sorted);
            double median = sorted.length > 0 ? sorted[sorted.length / 2] : 0;
            int regular = 0;
            for (double g : gaps) {
                double beats = g / median;
                if (Math.abs(beats - Math.rint(beats * 2) / 2) < 0.12) regular++;
            }
            System.out.println(String.format("%-10s light beats %3d, movements %3d, biggest %.3f, voice up to %.2f, typical gap %.2fs, on the grid %3d%%, shortest %.2fs, step %.3f, mean %.2f, sway %.2f, plan %.1f ms",
                    Paths.get(path).getFileName(), r.peaks.size(), r.moves, r.lowStep, r.voiceMax, median, gaps.length == 0 ? 0 : 100 * regular / gaps.length, shortest, r.maxStep, r.mean, r.swayMax, r.planMs));
            check(shortest > 0.33, "more than three pulses per second");
        }
        System.out.println(failures == 0 ? "ALL PASSED" : failures + " FAILURE(S)");
        if (failures > 0) System.exit(1);
    }
}
