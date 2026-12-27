package radiant;

import android.graphics.BlendMode;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.os.Build;
import android.util.Log;
import android.view.Choreographer;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.SnapshotIntStateKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.draw.DrawModifierKt;
import androidx.compose.ui.geometry.Size;
import androidx.compose.ui.graphics.AndroidCanvas;
import androidx.compose.ui.graphics.drawscope.ContentDrawScope;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Makes the player background move with the music. It wraps whichever background is installed and bends the picture
 * that one drew, so it works with all of them and changes none.
 */
public final class BeatPulse implements yl0.l, Choreographer.FrameCallback {  // MARKER: R8 yl0.l
    private static final float MAX_ZOOM = 0.10f;
    private static final float MAX_LIGHT = 0.13f;
    /** Time from drawing a frame to seeing it. */
    private static final double DISPLAY_SEC = 0.02;
    private static final long PLAN_EVERY_NS = 200_000_000L;
    private static final long IDLE_STOP_NS = 500_000_000L;

    private static final MutableIntState frameState = SnapshotIntStateKt.mutableIntStateOf(0);
    private static final BeatPulse SELF = new BeatPulse();
    private static ExecutorService planner;

    private static float strength = 1f;
    private static double offsetSec;
    private static boolean dots;
    private static boolean tint;
    private static boolean accent;
    private static BeatTap tap;
    private static BeatMotion motion;
    private static volatile boolean planning;
    private static long lastPlanNs;
    private static long lastDrawNs;
    private static long frameNs;
    private static int tick;
    private static boolean scheduled;
    /** A {@link BeatLiquid}; not typed, so older Androids never look for its classes. */
    private static Object liquid;
    private static boolean noLiquid;
    private static boolean broken;
    private static final Paint light = new Paint();

    private BeatPulse() {}

    /**
     * For Nothing phones: 1 draws the background as a grid of dots, 3 gives them the cover's colours and 4 keeps the
     * liquid with dots only as an accent.
     * Called right before {@link #wrap}.
     */
    public static void style(int style) {
        tint = (style & 2) != 0;
        boolean here = Build.VERSION.SDK_INT >= 33 && "Nothing".equalsIgnoreCase(Build.MANUFACTURER);
        dots = here && (style & 1) != 0;
        accent = here && (style & 4) != 0;
    }

    /** Called while the player is composed, with the background's own modifier. */
    public static Modifier wrap(Modifier modifier, int strengthPercent, int offsetMs) {
        strength = Math.max(0, strengthPercent) / 100f;
        offsetSec = offsetMs / 1000.0;
        if (broken || strength == 0f) return modifier;
        try {
            return DrawModifierKt.drawWithContent(modifier, SELF);
        } catch (Throwable t) {
            broken = true;
            return modifier;
        }
    }

    public Object invoke(Object o) {
        ContentDrawScope scope = (ContentDrawScope) o;
        frameState.getIntValue(); // ties drawing to the frame clock
        boolean moving = false;
        if (!broken) {
            try {
                moving = advance();
                schedule();
            } catch (Throwable t) {
                broken = true;
                Log.w("BeatPulse", "Stopped", t);
            }
        }
        if (!moving) {
            scope.drawContent();
            return kotlin.u.a;  // MARKER: R8 u.a
        }

        long size = scope.getSizeNHjbRc();
        float width = Size.getWidthImpl(size);
        float height = Size.getHeightImpl(size);
        AndroidCanvas compose = (AndroidCanvas) scope.getDrawContext().getCanvas();
        Canvas canvas = compose.getInternalCanvas();
        int saved = canvas.save();
        try {
            canvas.clipRect(0f, 0f, width, height);
            if (Build.VERSION.SDK_INT >= 33 && !noLiquid && canvas.isHardwareAccelerated()) {
                try {
                    if (liquid == null) liquid = new BeatLiquid();
                    ((BeatLiquid) liquid).draw(scope, compose, canvas, width, height, motion, strength, dots, tint, accent);
                    return kotlin.u.a;  // MARKER: R8 u.a
                } catch (Throwable t) {
                    noLiquid = true;
                    Log.w("BeatPulse", "Liquid effect unavailable, using the simple one", t);
                }
            }
            drawSimple(scope, canvas, width, height);
        } finally {
            canvas.restoreToCount(saved);
        }
        return kotlin.u.a;  // MARKER: R8 u.a
    }

    /** Older Androids cannot bend the picture, so it only zooms, leans and drifts. */
    private static void drawSimple(ContentDrawScope scope, Canvas canvas, float width, float height) {
        float beat = Math.min(1.6f, motion.low * strength);
        float zoom = 1.12f + MAX_ZOOM * beat;
        canvas.save();
        canvas.scale(zoom, zoom, width * (0.5f + 0.2f * (float) Math.sin(motion.flow * 0.45)), height * 0.42f);
        canvas.rotate(1.6f * motion.sway * (0.3f + 0.7f * beat), width * 0.5f, height * 0.5f);
        scope.drawContent();
        canvas.restore();
        if (Build.VERSION.SDK_INT >= 29) {
            // Dodge multiplies the colours that are there, so the cover's tone stays and black stays black
            int grey = Math.min(255, Math.round(255 * MAX_LIGHT * Math.min(1.6f, motion.light * strength)));
            light.setBlendMode(BlendMode.COLOR_DODGE);
            light.setColor(Color.rgb(grey, grey, grey));
            canvas.drawRect(0f, 0f, width, height, light);
        }
    }

    /** Moves everything to the current moment. False until there is something to show. */
    private static boolean advance() {
        long now = System.nanoTime();
        float dt = Math.min(0.05f, Math.max(0f, (now - lastDrawNs) * 1e-9f));
        lastDrawNs = now;
        BeatTap current = BeatTap.current();
        if (current != tap) {
            if (tap != null) tap.loseClock();
            tap = current;
            if (current != null && (motion == null || !motion.reads(current.features))) {
                BeatMotion next = new BeatMotion(current.features);
                // The picture carries on from where the last song left it
                if (motion != null) next.continueFrom(motion);
                motion = next;
            }
            lastPlanNs = 0;
        }
        if (motion == null) {
            // Drawn before the first sound too, or the colours would jump when it comes
            motion = new BeatMotion(new BeatFeatures(44100f));
        }
        double heard = current != null ? current.heardSec(now) : -1;
        if (heard < 0) {
            motion.rest(dt);
            return true;
        }
        // The frame clock is steadier than the moment this code happens to run
        double drawn = heard + Math.max(-0.03, Math.min(0.0, (frameNs - now) * 1e-9));
        double frame = current.features.frameAt(drawn + DISPLAY_SEC + offsetSec);
        if (now - lastPlanNs > PLAN_EVERY_NS && !planning) {
            lastPlanNs = now;
            planning = true;
            if (planner == null) planner = Executors.newSingleThreadExecutor();
            planner.execute(new Plan(motion, frame));
        }
        motion.step(frame, dt);
        return true;
    }

    private static void schedule() {
        if (scheduled) return;
        scheduled = true;
        Choreographer.getInstance().postFrameCallback(SELF);
    }

    public void doFrame(long frameTimeNanos) {
        scheduled = false;
        frameNs = frameTimeNanos;
        // Not drawn for a while: the player is closed or the screen is off
        if (System.nanoTime() - lastDrawNs > IDLE_STOP_NS) return;
        frameState.setIntValue(++tick);
        schedule();
    }

    private static final class Plan implements Runnable {
        private final BeatMotion motion;
        private final double frame;

        Plan(BeatMotion motion, double frame) {
            this.motion = motion;
            this.frame = frame;
        }

        public void run() {
            try {
                motion.plan(frame);
            } catch (Throwable t) {
                broken = true;
            } finally {
                planning = false;
            }
        }
    }
}
