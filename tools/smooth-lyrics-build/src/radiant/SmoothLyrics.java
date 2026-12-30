package radiant;

import android.graphics.Canvas;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.Choreographer;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.lazy.LazyListItemInfo;
import androidx.compose.foundation.lazy.LazyListState;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.SnapshotIntStateKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.draw.DrawModifierKt;
import androidx.compose.ui.graphics.AndroidCanvas_androidKt;
import androidx.compose.ui.graphics.ColorKt;
import androidx.compose.ui.graphics.GraphicsLayerModifierKt;
import androidx.compose.ui.graphics.GraphicsLayerScope;
import androidx.compose.ui.graphics.TransformOriginKt;
import androidx.compose.ui.graphics.drawscope.ContentDrawScope;
import androidx.compose.ui.text.AnnotatedString;
import androidx.compose.ui.text.TextLayoutResult;
import java.lang.reflect.Field;
import java.util.Arrays;
import kotlinx.coroutines.flow.MutableStateFlow;

/**
 * Draws Radiant's syllable lyrics at the rate of the screen. Their text is laid out once and never touched again;
 * everything that moves is done while drawing. The words and their times are read from Radiant, and whatever this
 * does not cover goes to Radiant's own renderer.
 */
public final class SmoothLyrics implements yl0.l, Choreographer.FrameCallback, Runnable {  // MARKER: R8 yl0.l
    private static final String TAG = "SmoothLyrics";
    private static final long HEARTBEAT_NS = 1_000_000_000L;
    private static final long GONE_NS = 2_500_000_000L;
    private static final int FAR = 10;

    /** Read by what moves in every frame. */
    private static final MutableIntState frame = SnapshotIntStateKt.mutableIntStateOf(0);
    /** Read by every line; changes when one of them starts or stops moving. */
    private static final MutableIntState epoch = SnapshotIntStateKt.mutableIntStateOf(0);
    private static final SmoothLyrics LOOP = new SmoothLyrics(-1, null);
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static final SmoothClock clock = new SmoothClock();

    // Options from the Manager. 1 is the default
    static float soft = 1f;
    static float rise = 1f;
    static float glow = 1f;
    private static boolean glide = true;
    private static double offsetMs;

    static int sungArgb = 0xFFFFFFFF;
    static long sungColor;
    /** Opacity of words that are not sung yet. */
    static float dim = 0.25f;
    static int unsungArgb = 0xFFFFFFFF;
    static float fade = 1f;
    private static float unsung = 1f;
    /** This much white is added to the background for words that are not sung yet. */
    private static final float ADDED = 0.18f;
    private static Field shade;
    private static boolean shadeKnown;
    private static LazyListState list;

    private static SmoothLyrics[] drawers = new SmoothLyrics[0];
    /** The song that {@link #lines} belongs to. */
    private static String[][] song;
    private static SmoothLine[] lines = new SmoothLine[0];
    /** When each line ended, on the frame clock. 0 if it did long ago or has not yet. */
    private static double[] endedAt = new double[0];
    private static boolean[] lit = new boolean[0];
    private static boolean[] past = new boolean[0];
    // Where each line still has to come from after a scroll
    private static double[] from = new double[0];
    private static double[] fromAt = new double[0];
    /** The line that the list was asked to go to, and when. It gets there with its next layout, maybe a frame later. */
    private static int asked = -1;
    private static double askedAt;
    private static double glideUntil;
    /** When each line came to the front, like {@link #endedAt}. */
    private static double[] litAt = new double[0];
    /** When the lyrics move on to each line, a little before it is sung, and when its last word is over. */
    private static double[] turnAt = new double[0];
    private static double[] overAt = new double[0];
    private static long[] turnsOf;
    private static int front = -1;
    private static boolean fresh;
    /** The current line is this much larger. */
    private static final float ZOOM = 0.024f;
    /** The lyrics move on once the last word is over, but not longer than this before the next one. */
    private static final double LEAD_MS = 650;
    private static final double REST_MS = 60;

    private static double songMs;
    private static double nowMs;
    private static boolean running;
    private static boolean busy;
    private static long lastDrawNs;
    private static long lastBeatNs;
    private static int ticks;
    private static int epochs;
    private static boolean broken;

    private final int idx;
    /** Draws the line. This one only moves it. */
    private final SmoothLyrics drawer;

    private SmoothLyrics(int idx, SmoothLyrics drawer) {
        this.idx = idx;
        this.drawer = drawer;
    }

    public static void softness(int percent) { soft = percent / 100f; }

    public static void lift(int percent) { rise = percent / 100f; }

    public static void glow(int percent) { glow = percent / 100f; }

    public static void fade(int percent) { fade = percent / 100f; }

    public static void unsung(int percent) { unsung = percent / 100f; }

    public static void glide(int on) { glide = on != 0; }

    /** Whether the lyrics move on before the next line is sung. */
    static boolean early() { return glide; }

    public static void offset(int ms) { offsetMs = ms; }

    // Called from the patched lyrics

    /** In place of Radiant's own, with the same arguments. */
    public static AnnotatedString render(int idx, int active, String text, long sung, long unsung) {
        if (!broken && idx >= 0) {
            try {
                AnnotatedString own = own(idx, sung, unsung);
                if (own != null) return own;
            } catch (Throwable t) {
                fail(t);
            }
        }
        if (idx >= 0 && idx < lines.length) lines[idx] = null;
        return RLLyrics.render(idx, active, text, sung, unsung);
    }

    private static AnnotatedString own(int idx, long sung, long unsung) {
        RLLyrics.version.getValue(); // recompose when a setting changes
        if (!RLAPILyricsHook.isRlState || RLSettings.sync() != RLSettings.SYNC_SYLLABLE || RLSettings.translate()) return null;
        String[][] all = WordLyrics.lineSylText;
        if (all == null || idx >= all.length) return null;
        if (all != song) reset(all);
        // Instrumental breaks have a line of their own without words
        if (RLKaraoke.renderBreak(idx, sung) != null) return null;
        SmoothLine line = lines[idx];
        if (line == null || !line.current()) {
            line = lines[idx] = SmoothLine.of(idx);
            fresh = true;
        }
        if (line == null) return null;
        sungArgb = ColorKt.toArgb8_81llA(sung);
        sungColor = sung;
        tone();
        return line.text;
    }

    /**
     * Picks a colour and an opacity that together do the same as adding light to the background. The list is drawn in a
     * layer of its own, where really adding it is not possible.
     */
    private static void tone() {
        float[] back = null;
        try {
            if (!shadeKnown) {
                shadeKnown = true;
                shade = Class.forName("radiant.BeatScene").getField("shade");
            }
            if (shade != null) back = (float[]) shade.get(null);
        } catch (Throwable ignored) {
            // Without Beat Pulse
        }
        float added = ADDED * unsung;
        boolean white = (sungArgb & 0xE0E0E0) == 0xE0E0E0;
        if (back == null || !white) {
            dim = Math.min(1f, added / 0.72f);
            unsungArgb = sungArgb;
            return;
        }
        float room = 1f - Math.min(0.7f, Math.max(back[0], Math.max(back[1], back[2])));
        dim = Math.min(1f, added / room);
        int c = 0xFF;
        for (int i = 0; i < 3; i++) c = c << 8 | Math.round(255 * Math.min(1f, back[i] + room));
        unsungArgb = c;
    }

    /**
     * How much is left of an unsung row at a height, counted from where the current line rests: all of it for the next
     * few rows, then less and less to the end of the list, and quickly less above.
     */
    static float left(float y, float em, float end) {
        float most;
        if (y < 0) {
            most = (float) Math.exp(y / (1.7f * em));
        } else {
            float from = Math.min(5.2f * em, 0.5f * end);
            float way = SmoothMath.clamp((y - from) / Math.max(1f, end - from));
            most = (float) Math.pow(1f - way, 1.25);
        }
        return fade == 1f ? most : (float) Math.pow(most, fade);
    }

    private static void reset(String[][] all) {
        song = all;
        int n = all.length;
        lines = new SmoothLine[n];
        endedAt = new double[n];
        lit = new boolean[n];
        past = new boolean[n];
        from = new double[n];
        fromAt = new double[n];
        litAt = new double[n];
        turnsOf = null;
        front = -1;
        asked = -1;
        glideUntil = 0;
    }

    /** How much TIDAL itself enlarges the current line. Not at all if {@link #ZOOM} does it. */
    public static float zoom(int idx) {
        if (broken || idx < 0 || !RLAPILyricsHook.isRlState || RLSettings.sync() != RLSettings.SYNC_SYLLABLE || RLSettings.translate()) return 1.04f;
        try {
            // TIDAL asks before the line is rendered, so it may not be in lines yet
            boolean known = song != null && song == WordLyrics.lineSylText && idx < lines.length && lines[idx] != null;
            return known || SmoothLine.of(idx) != null ? 1f : 1.04f;
        } catch (Throwable t) {
            return 1.04f;
        }
    }

    /**
     * What a player shows when TIDAL starts it. Radiant has just handed over the lyrics if it already had them for this
     * track. Going back to loading would then never end, because Radiant also keeps TIDAL's own lyrics out.
     */
    public static Object loading(Object player, MutableStateFlow shown, Object loading) {
        try {
            Object now = shown.getValue();
            if (now != null && RLAPILyricsHook.isRlState && RLLyrics.ownsVm(player)) return now;
        } catch (Throwable ignored) {
        }
        return loading;
    }

    /** Whether a line belongs to the singer on the right. */
    private static boolean right(int idx) {
        return WordLyrics.ctxSingers() && WordLyrics.dualSide && WordLyrics.sideOf(idx) == 1;
    }

    /** Around the text of a line. */
    public static Modifier wrap(Modifier modifier, int idx) {
        if (broken || idx < 0) return modifier;
        if (idx >= drawers.length) drawers = Arrays.copyOf(drawers, Math.max(64, idx + 32));
        SmoothLyrics d = drawers[idx];
        if (d == null) d = drawers[idx] = new SmoothLyrics(idx, new SmoothLyrics(idx, null));
        try {
            // A single row is only as wide as its text, which leaves it no room to go to the right
            if (RLAPILyricsHook.isRlState && right(idx)) modifier = SizeKt.fillMaxWidth(modifier, 1f);
            // A layer of its own, because Android leaves out clipped text that is drawn outside of its layer
            return DrawModifierKt.drawWithContent(GraphicsLayerModifierKt.graphicsLayer(modifier, d), d.drawer);
        } catch (Throwable t) {
            fail(t);
            return modifier;
        }
    }

    /**
     * In place of the list's own scroll to the current line, with the same arguments. The list goes there at once, and
     * every line is drawn on its way from where it was, the lower ones a little later.
     */
    public static Object scroll(LazyListState list, int index, int offset, kotlin.coroutines.e c, int mask, Object marker) {
        SmoothLyrics.list = list;
        Integer before = null;
        if (glide && !broken && index < from.length && song != null && song == WordLyrics.lineSylText) before = place(list, index);
        if (before == null) return LazyListState.animateScrollToItem$default(list, index, offset, c, mask, marker);
        double owed = behind();
        Object result = list.scrollToItem(index, 0, c);
        // The lines are already gliding there
        if (asked == index) return result;
        asked = -1;
        try {
            Integer after = place(list, index);
            double moved = before - (after == null ? 0 : after);
            if (moved != 0) {
                nowMs = clockMs(System.nanoTime());
                glideFrom(moved - owed, index);
                changed();
                wake();
            }
        } catch (Throwable t) {
            fail(t);
        }
        return result;
    }

    /** Every line is as far from its new place as the list has just moved. */
    private static void glideFrom(double moved, int index) {
        for (int i = 0; i < from.length; i++) {
            from[i] = shift(i, nowMs) + moved;
            fromAt[i] = nowMs + SmoothMath.STAGGER_MS * Math.max(0, Math.min(FAR, i - index));
        }
        glideUntil = nowMs + SmoothMath.SCROLL_MS + SmoothMath.STAGGER_MS * FAR;
    }

    /**
     * Moves the list on before TIDAL does, which then finds it in place. Leaves it alone if somebody has scrolled away
     * from the line that was current.
     */
    private static void turn(int before, int index) {
        LazyListState state = list;
        if (state == null || Math.abs(index - before) != 1 || state.isScrollInProgress()) return;
        Integer rest = place(state, before);
        Integer next = place(state, index);
        if (rest == null || next == null || Math.abs(rest) > 2) return;
        double owed = behind();
        state.requestScrollToItem(index, 0);
        glideFrom(next - owed, index);
        asked = index;
        askedAt = nowMs;
    }

    private static Integer place(LazyListState list, int index) {
        for (Object o : list.getLayoutInfo().getVisibleItemsInfo()) {
            LazyListItemInfo item = (LazyListItemInfo) o;
            if (item.getIndex() == index) return item.getOffset();
        }
        return null;
    }

    /** How far the list still is from where it was asked to go. Lines must not glide from there before it has moved. */
    private static double behind() {
        if (asked < 0 || list == null) return 0;
        Integer at = place(list, asked);
        return at == null ? 0 : at;
    }

    /** The end of the list may keep it from ever getting there. */
    private static void settle() {
        if (asked < 0 || nowMs - askedAt < 50) return;
        double rest = behind();
        asked = -1;
        if (rest == 0) return;
        for (int i = 0; i < from.length; i++) from[i] -= rest / Math.max(0.05, 1 - SmoothMath.scroll(nowMs - fromAt[i]));
    }

    private static double shift(int i, double now) {
        if (i >= from.length || from[i] == 0) return 0;
        return from[i] * (1 - SmoothMath.scroll(now - fromAt[i]));
    }

    // Drawing

    public Object invoke(Object o) {
        if (drawer != null) {
            epoch.getIntValue();
            boolean gliding = !broken && nowMs < glideUntil;
            if (gliding) frame.getIntValue();
            GraphicsLayerScope layer = (GraphicsLayerScope) o;
            layer.setTranslationY(gliding ? (float) (shift(idx, nowMs) - behind()) : 0f);
            float zoom = 1f;
            if (!broken && idx < lines.length && lines[idx] != null) {
                double since = lit[idx] ? litAt[idx] : endedAt[idx];
                float way = since == 0 ? 1f : SmoothMath.scroll(nowMs - since);
                zoom += ZOOM * (lit[idx] ? way : 1f - way);
                layer.setTransformOrigin__ExYCQ(TransformOriginKt.TransformOrigin(right(idx) ? 1f : 0f, 0.5f));
            }
            layer.setScaleX(zoom);
            layer.setScaleY(zoom);
            return kotlin.u.a;  // MARKER: R8 u.a
        }
        ContentDrawScope scope = (ContentDrawScope) o;
        epoch.getIntValue();
        lastDrawNs = System.nanoTime();
        wake();
        SmoothLine line = idx < lines.length ? lines[idx] : null;
        TextLayoutResult layout = line == null || broken ? null : SylLayout.get(idx);
        boolean own = layout != null && line.fits(layout);
        double end = idx < endedAt.length ? endedAt[idx] : 0;
        double fade = end == 0 ? 1 : (nowMs - end) / SmoothMath.FADE_MS;
        boolean on = own && lit[idx];
        boolean gliding = nowMs < glideUntil;
        if (on || gliding || own && fade < 1) {
            frame.getIntValue(); // ties this line to the frame clock
            busy = true;
        }
        androidx.compose.ui.graphics.Canvas compose = scope.getDrawContext().getCanvas();
        Canvas canvas = AndroidCanvas_androidKt.getNativeCanvas(compose);
        int saved = canvas.save();
        try {
            if (own) {
                float left = on ? 1f : past[idx] ? 1f - SmoothMath.ease(fade) : 0f;
                // Reading the list here also redraws the line when somebody scrolls
                LazyListState state = list;
                Integer at = state == null ? null : place(state, idx);
                float y = at == null ? 0f : at + (gliding ? (float) (shift(idx, nowMs) - behind()) : 0f);
                float bottom = at == null ? 0f : state.getLayoutInfo().getViewportEndOffset();
                line.draw(compose, canvas, layout, songMs, left, on, y, bottom);
                return kotlin.u.a;  // MARKER: R8 u.a
            }
        } catch (Throwable t) {
            fail(t);
        } finally {
            canvas.restoreToCount(saved);
        }
        scope.drawContent();
        return kotlin.u.a;  // MARKER: R8 u.a
    }

    // Frames

    private static double clockMs(long nanoTime) {
        return (nanoTime + SystemClock.elapsedRealtimeNanos() - System.nanoTime()) / 1e6;
    }

    private static void changed() {
        epoch.setIntValue(++epochs);
    }

    private static void wake() {
        if (running) return;
        running = true;
        Choreographer.getInstance().postFrameCallback(LOOP);
    }

    /** After waiting while nothing moved. */
    public void run() {
        Choreographer.getInstance().postFrameCallback(LOOP);
    }

    public void doFrame(long frameTimeNanos) {
        long real = System.nanoTime();
        if (broken || real - lastDrawNs > GONE_NS) {
            running = false;
            return;
        }
        double next = Double.MAX_VALUE;
        try {
            nowMs = clockMs(frameTimeNanos);
            songMs = clock.step(nowMs, WordLyrics.baseMs, WordLyrics.baseAnchor) + offsetMs;
            settle();
            next = follow();
        } catch (Throwable t) {
            fail(t);
        }
        // Lines that stand still are not drawn, so ask now and then whether they are still on screen
        if (fresh || real - lastBeatNs > HEARTBEAT_NS) {
            fresh = false;
            lastBeatNs = real;
            tone();
            changed();
        }
        boolean fast = (busy || nowMs < glideUntil) && !(clock.paused && nowMs >= glideUntil);
        busy = false;
        frame.setIntValue(++ticks);
        if (fast) {
            Choreographer.getInstance().postFrameCallback(LOOP);
        } else {
            main.postDelayed(LOOP, (long) Math.max(8, Math.min(80, next - songMs - 12)));
        }
    }

    /** Finds which lines are being sung. Returns when the next one starts. */
    private static double follow() {
        long[] starts = WordLyrics.lineStarts;
        long[] ends = WordLyrics.lineEff;
        if (song == null || song != WordLyrics.lineSylText || starts == null) return Double.MAX_VALUE;
        int n = Math.min(lit.length, starts.length);
        if (turnsOf != starts) turns(starts, n);
        int current = -1;
        while (current + 1 < n && turnAt[current + 1] <= songMs) current++;
        if (current != front) {
            if (glide && front >= 0 && current >= 0) turn(front, current);
            front = current;
        }
        boolean different = false;
        for (int i = 0; i < n; i++) {
            boolean on = i == current || i < current && ends != null && i < ends.length && songMs < Math.min(ends[i], overAt[i]);
            if (on != lit[i]) {
                endedAt[i] = on || i > current ? 0 : nowMs;
                litAt[i] = on ? nowMs : 0;
                glideUntil = Math.max(glideUntil, nowMs + SmoothMath.SCROLL_MS);
                lit[i] = on;
                different = true;
            }
            past[i] = i < current;
        }
        if (different) changed();
        return current + 1 < n ? turnAt[current + 1] : Double.MAX_VALUE;
    }

    private static void turns(long[] starts, int n) {
        turnsOf = starts;
        turnAt = new double[n];
        overAt = new double[n];
        for (int i = 0; i < n; i++) {
            long[] s = WordLyrics.lineSylStart != null && i < WordLyrics.lineSylStart.length ? WordLyrics.lineSylStart[i] : null;
            long[] d = SmoothLine.lengths(i);
            double over = 0;
            if (s != null && d != null) for (int k = 0; k < Math.min(s.length, d.length); k++) over = Math.max(over, s[k] + d[k]);
            overAt[i] = over == 0 ? Double.MAX_VALUE : over;
            turnAt[i] = starts[i];
            // After a break there is no last word to wait for
            if (glide && i > 0) turnAt[i] = SmoothMath.turn(overAt[i - 1], starts[i], LEAD_MS, REST_MS);
        }
    }

    private static void fail(Throwable t) {
        if (!broken) Log.w(TAG, "Stopped, back to Radiant's own lyrics", t);
        broken = true;
        try {
            RLLyrics.bump();
        } catch (Throwable ignored) {
        }
    }
}
