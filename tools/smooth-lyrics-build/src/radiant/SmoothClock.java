package radiant;

/**
 * The song's position for every frame. TIDAL only reports it now and then, and using each report as it is makes the
 * text jump, so this runs on its own and lets the reports pull it gently.
 */
final class SmoothClock {
    /** Further away than this is a seek, not drift. */
    private static final double SEEK_MS = 350;
    private static final double PULL_MS = 250;
    private static final double MIN_LIMIT_MS = 400;

    private double pos = Double.NaN;
    private double last;
    private long base = Long.MIN_VALUE;
    private long anchor;
    private double interval = 200;
    private boolean still;

    /** True while the song does not advance. */
    boolean paused;

    /**
     * @param now        time of the frame, on the same clock as {@code reportedAt}
     * @param reported   last position TIDAL reported
     * @param reportedAt when it did
     */
    double step(double now, long reported, long reportedAt) {
        if (reportedAt != anchor || base == Long.MIN_VALUE) {
            double gap = reportedAt - anchor;
            // Reports that repeat the same position mean it is paused
            still = base == reported && gap < 5000;
            if (gap > 0 && gap < 2000) interval = Math.max(gap, interval * 0.9);
            anchor = reportedAt;
            base = reported;
        }
        double since = Math.max(0, now - reportedAt);
        double limit = Math.max(MIN_LIMIT_MS, interval * 2.5);
        paused = still || since > limit;
        double target = reported + (still ? 0 : Math.min(since, limit));
        double dt = Double.isNaN(pos) ? 0 : Math.max(0, now - last);
        last = now;
        double next = pos + (paused ? 0 : dt);
        if (Double.isNaN(pos) || Math.abs(target - next) > SEEK_MS && !(paused && Math.abs(target - next) <= limit)) {
            pos = target;
        } else if (!paused) {
            // Drift slows it down or speeds it up, but never turns it back
            pos = Math.max(pos, next + (target - next) * (1 - Math.exp(-dt / PULL_MS)));
        }
        return pos;
    }
}
