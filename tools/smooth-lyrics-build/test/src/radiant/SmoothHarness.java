package radiant;

import java.util.Random;

/** Checks the clock and the curves without a phone. */
public final class SmoothHarness {
    private static int failed;

    private static void check(String what, boolean ok, String detail) {
        System.out.println((ok ? "ok    " : "FAIL  ") + what + "  " + detail);
        if (!ok) failed++;
    }

    public static void main(String[] args) {
        for (int gap : new int[] {50, 100, 250, 500, 1000}) steady(gap);
        pauses(false);
        pauses(true);
        seeks();
        curves();
        System.exit(failed == 0 ? 0 : 1);
    }

    /** Reports that arrive late by up to 40 ms must still give an even motion. */
    private static void steady(int gap) {
        SmoothClock c = new SmoothClock();
        Random r = new Random(1);
        long reported = 0, at = 0;
        double next = 0, before = -1, worst = 0, back = 0, off = 0;
        for (double t = 0; t < 20000; t += 1000 / 120.0) {
            if (t >= next) {
                reported = (long) t;
                at = (long) t + r.nextInt(40);
                if (at > t) at = (long) t;
                reported -= r.nextInt(40);
                reported = Math.max(0, reported);
                next += gap;
            }
            double p = c.step(t, reported, at);
            if (t > 3000) {
                worst = Math.max(worst, Math.abs(p - before - 1000 / 120.0));
                back = Math.min(back, p - before);
                off = Math.max(off, Math.abs(p - t));
            }
            before = p;
        }
        check("reports every " + gap + " ms", worst < 3 && back >= 0 && off < 60,
                String.format("uneven by %.2f ms, off by %.0f ms", worst, off));
    }

    private static void pauses(boolean repeats) {
        SmoothClock c = new SmoothClock();
        long reported = 0, at = 0;
        double held = 0, p = 0, back = 0;
        for (double t = 0; t < 12000; t += 1000 / 120.0) {
            boolean stopped = t >= 5000 && t < 9000;
            double song = t < 5000 ? t : t < 9000 ? 5000 : t - 4000;
            if ((!stopped || repeats) && t - at >= 200) {
                at = (long) t;
                reported = (long) song;
            }
            double q = c.step(t, reported, at);
            back = Math.min(back, q - p);
            p = q;
            if (t > 6000 && t < 6010) held = p;
            if (t > 8980 && t < 8990) check("still while paused" + (repeats ? ", repeated reports" : ""), Math.abs(p - held) < 0.01 && c.paused, String.format("at %.0f of 5000", p));
        }
        check("goes on after it", Math.abs(p - 8000) < 60 && back >= -500, String.format("at %.0f of 8000", p));
    }

    private static void seeks() {
        SmoothClock c = new SmoothClock();
        double p = 0;
        for (double t = 0; t < 4000; t += 1000 / 120.0) {
            long at = (long) (t - t % 200);
            p = c.step(t, t < 2000 ? at : at + 60000, at);
            if (t > 2030 && t < 2040) check("seek", Math.abs(p - t - 60000) < 20, String.format("%.0f", p));
        }
        for (double t = 4000; t < 5000; t += 1000 / 120.0) {
            long at = (long) (t - t % 200);
            p = c.step(t, at, at);
        }
        check("seek back", Math.abs(p - 5000) < 30, String.format("%.0f", p));
    }

    private static void curves() {
        // Measured places of a line on its way up, out of 594 pixels
        double[] ms = {47, 81, 114, 147, 181, 214, 247, 281, 314, 347, 380};
        double[] px = {45, 124, 282, 391, 456, 497, 527, 548, 564, 575, 583};
        double worst = 0;
        for (int i = 0; i < ms.length; i++) worst = Math.max(worst, Math.abs(SmoothMath.scroll(ms[i]) - px[i] / 594));
        check("scroll as measured", worst < 0.02, String.format("off by %.3f", worst));
        check("moves on between the lines", SmoothMath.turn(1000, 3000, 650, 60) == 2350 && SmoothMath.turn(2700, 3000, 650, 60) == 2760
                && SmoothMath.turn(3400, 3000, 650, 60) == 3000 && SmoothMath.turn(Double.MAX_VALUE, 3000, 650, 60) == 3000, "");
        check("last word leaves time to move on", SmoothMath.last(1000, 2000, 3000) == 1520 && SmoothMath.last(1000, 300, 1300) == 300
                && SmoothMath.last(1000, 800, 1800) == 480 && SmoothMath.last(1000, 1000, 5000) == 1000 && SmoothMath.last(1000, 1000, 900) == 1000, "");
        double[] t = {0, 200, 260, 900, 1000};
        double[] x = {0, 80, 200, 260, 400};
        double[] m = SmoothMath.slopes(t, x, 5);
        boolean ok = true;
        double before = -1;
        for (double n = -10; n < 1010; n++) {
            double v = SmoothMath.at(t, x, m, 5, n);
            ok &= v >= before && v >= 0 && v <= 400;
            before = v;
        }
        for (int i = 0; i < 5; i++) ok &= Math.abs(SmoothMath.at(t, x, m, 5, t[i]) - x[i]) < 1e-6;
        check("wipe never turns back and meets every syllable", ok, "");
    }
}
