package radiant;

import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Shader;
import androidx.compose.ui.geometry.Rect;
import androidx.compose.ui.graphics.ColorKt;
import androidx.compose.ui.graphics.Shadow;
import androidx.compose.ui.text.AnnotatedString;
import androidx.compose.ui.text.TextLayoutResult;
import java.text.BreakIterator;
import java.util.ArrayList;

/** One line of lyrics: its text, where its words lie and how they look at a given moment. */
final class SmoothLine {
    // In font sizes
    private static final float EDGE = 0.68f;
    private static final float LIFT = 0.068f;
    private static final float SWELL_LIFT = 0.02f;
    private static final float GLOW_RADIUS = 0.16f;
    private static final float SWELL = 0.05f;
    private static final float ADLIB = 0.55f;
    private static final float ASCENT = 0.76f;
    private static final float DESCENT = 0.22f;

    /** A held word is one that lasts this long and is short enough to be a single note. */
    private static final long HELD_MS = 1000;
    private static final int HELD_LETTERS = 8;
    /** Shorter silences between syllables are not worth stopping the wipe. */
    private static final long GAP_MS = 80;
    private static final int SRC_OVER = 3;
    /** Text on an upright canvas snaps to whole pixels, which would make the lift climb in steps. */
    private static final float UNSNAP = 1e-4f;

    /** Only the shadow is wanted. Android gives it its own light as long as the shadow's colour is not quite opaque. */
    private static final float UNSEEN = 1f / 255;

    private static final Paint layer = new Paint();
    private static final Paint mask = new Paint();
    private static final Paint tint = new Paint();
    /** The colour of the text that is drawn next. */
    private static int ink = 0xFFFFFFFF;
    static {
        tint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_ATOP));
        mask.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
    }

    final AnnotatedString text;
    private final int length;
    private final String[] syl;
    private final long[] start;
    private final long[] dur;
    private final boolean[] small;
    private final int[] beg;
    private final int[] vis;
    private final String plain;

    private TextLayoutResult laidOut;
    private Row[] rows;

    /** The words of one row on screen, and how far the wipe is at which time. */
    private static final class Row {
        final int line;
        float top, bottom, base, left, right, em;
        /** Between these there is nothing of the rows above and below. */
        float over, under;
        double[] t = new double[8];
        double[] x = new double[8];
        double[] slope;
        int n;
        final ArrayList<Piece> pieces = new ArrayList<Piece>();

        Row(int line) {
            this.line = line;
        }

        void key(double time, double at) {
            if (n > 0) {
                time = Math.max(time, t[n - 1]);
                at = Math.max(at, x[n - 1]);
                if (time - t[n - 1] < 1) {
                    x[n - 1] = at;
                    return;
                }
            }
            if (n == t.length) {
                t = java.util.Arrays.copyOf(t, n * 2);
                x = java.util.Arrays.copyOf(x, n * 2);
            }
            t[n] = time;
            x[n++] = at;
        }
    }

    /** What rises together: a word, a single character in Chinese or Japanese, or the letters of a held word. */
    private static final class Piece {
        float left, right;
        double start, end;
        /** Edges of the letters if the word is held, else null. */
        float[] letters;
    }

    private SmoothLine(AnnotatedString text, String plain, String[] syl, long[] start, long[] dur, boolean[] small, int[] beg, int[] vis) {
        this.text = text;
        this.plain = plain;
        this.length = plain.length();
        this.syl = syl;
        this.start = start;
        this.dur = dur;
        this.small = small;
        this.beg = beg;
        this.vis = vis;
    }

    /** How long the syllables of a line last. Null if that is not known. */
    static long[] lengths(int idx) {
        long[][] all = WordLyrics.lineSylDur;
        long[][] starts = WordLyrics.lineSylStart;
        if (all == null || starts == null || idx >= all.length || idx >= starts.length || all[idx] == null || starts[idx] == null) return null;
        long[] d = all[idx];
        long[] s = starts[idx];
        long[] lines = WordLyrics.lineStarts;
        if (!SmoothLyrics.early() || lines == null || idx + 1 >= lines.length || d.length == 0 || s.length < d.length) return d;
        int last = 0;
        for (int i = 1; i < d.length; i++) if (s[i] + d[i] >= s[last] + d[last]) last = i;
        d = d.clone();
        d[last] = SmoothMath.last(s[last], d[last], lines[idx + 1]);
        return d;
    }

    /** Null if Radiant has no syllables for the line, or it is written from right to left. */
    static SmoothLine of(int idx) {
        String[][] allText = WordLyrics.lineSylText;
        long[][] allStart = WordLyrics.lineSylStart;
        long[][] allDur = WordLyrics.lineSylDur;
        if (allText == null || allStart == null || allDur == null || idx >= allText.length || idx >= allStart.length || idx >= allDur.length) return null;
        String[] syl = allText[idx];
        long[] st = allStart[idx];
        long[] du = lengths(idx);
        if (syl == null || st == null || du == null || syl.length == 0 || st.length < syl.length || du.length < syl.length) return null;
        int n = syl.length;
        boolean[] bg = WordLyrics.bgFlags(WordLyrics.lineSylBg, idx, n);
        // Lead first and adlibs below, in the same layout as Radiant
        StringBuilder sb = new StringBuilder();
        int[] beg = new int[n];
        int[] vis = new int[n];
        int adlibs = -1;
        for (int g = 0; g < (bg == null ? 1 : 2); g++) {
            for (int i = 0; i < n; i++) {
                if (bg != null && bg[i] != (g == 1)) continue;
                if (g == 1 && adlibs < 0) {
                    // The space before the adlibs would push a line on the right off its edge
                    int end = sb.length();
                    while (end > 0 && sb.charAt(end - 1) <= ' ') end--;
                    sb.setLength(end);
                    for (int k = 0; k < n; k++) {
                        beg[k] = Math.min(beg[k], end);
                        vis[k] = Math.min(vis[k], end);
                    }
                    adlibs = end;
                }
                String s = g == 1 ? WordLyrics.stripBrackets(syl[i]) : syl[i];
                beg[i] = sb.length();
                sb.append(s);
                int shown = s.length();
                while (shown > 0 && s.charAt(shown - 1) <= ' ') shown--;
                vis[i] = beg[i] + shown;
            }
        }
        String plain = sb.toString();
        for (int i = 0; i < plain.length(); i++) {
            char c = plain.charAt(i);
            if (c >= 0x0590 && c <= 0x08FF || c >= 0xFB1D && c <= 0xFEFC) return null;
        }
        int total = plain.length();
        if (total == 0) return null;
        AnnotatedString.Builder b = new AnnotatedString.Builder(plain);
        int side = WordLyrics.ctxSingers() && WordLyrics.dualSide ? WordLyrics.sideOf(idx) : -1;
        int lead = adlibs >= 0 ? adlibs : total;
        if (side >= 0 && lead > 0) b.addStyle(WordLyrics.paraStyle(side, false), 0, lead);
        if (adlibs >= 0 && adlibs < total) {
            b.addStyle(WordLyrics.paraStyle(side, true), adlibs, total);
            b.addStyle(WordLyrics.emSpan(ADLIB), adlibs, total);
        }
        return new SmoothLine(b.toAnnotatedString(), plain, syl, st, du, bg, beg, vis);
    }

    /** False once Radiant has loaded something else. */
    boolean current() {
        for (String[] s : WordLyrics.lineSylText) if (s == syl) return true;
        return false;
    }

    /** Whether this is the layout of this text. */
    boolean fits(TextLayoutResult layout) {
        if (layout == laidOut) return rows != null;
        rows = null;
        laidOut = layout;
        if (layout.getLayoutInput().getText().getLength() != length || !plain.equals(layout.getLayoutInput().getText().getText())) return false;
        measure(layout);
        return true;
    }

    private void measure(TextLayoutResult layout) {
        Row[] all = new Row[layout.getLineCount()];
        float em = SylLayout.em(layout);
        for (int g = 0; g < (small == null ? 1 : 2); g++) {
            int[] ids = new int[syl.length];
            int n = 0;
            for (int i = 0; i < syl.length; i++) if (small == null || small[i] == (g == 1)) ids[n++] = i;
            for (int k = 0; k < n; k++) {
                int i = ids[k];
                if (vis[i] <= beg[i]) continue;
                double from = start[i];
                double to = from + Math.max(1, dur[i]);
                double next = k + 1 < n ? start[ids[k + 1]] : Double.MAX_VALUE;
                if (next > from) to = Math.min(to, next);
                // A syllable may be split between two rows; each part takes its share of the time
                float[] box = new float[2 * (vis[i] - beg[i])];
                float whole = 0;
                for (int c = beg[i]; c < vis[i]; c++) {
                    Rect r = layout.getBoundingBox(c);
                    box[2 * (c - beg[i])] = r.getLeft();
                    box[2 * (c - beg[i]) + 1] = r.getRight();
                    whole += r.getRight() - r.getLeft();
                }
                float done = 0;
                for (int c = beg[i]; c < vis[i]; ) {
                    int line = layout.getLineForOffset(c);
                    float left = Float.MAX_VALUE, right = -Float.MAX_VALUE, part = 0;
                    int e = c;
                    for (; e < vis[i] && layout.getLineForOffset(e) == line; e++) {
                        left = Math.min(left, box[2 * (e - beg[i])]);
                        right = Math.max(right, box[2 * (e - beg[i]) + 1]);
                        part += box[2 * (e - beg[i]) + 1] - box[2 * (e - beg[i])];
                    }
                    Row row = all[line];
                    if (row == null) {
                        row = all[line] = new Row(line);
                        row.top = layout.getLineTop(line);
                        row.bottom = layout.getLineBottom(line);
                        row.base = layout.getLineBaseline(line);
                        row.em = g == 1 ? em * ADLIB : em;
                        row.left = left;
                    }
                    row.right = Math.max(row.right, right);
                    double a = from + (to - from) * done / Math.max(1f, whole);
                    done += part;
                    double b = from + (to - from) * done / Math.max(1f, whole);
                    row.key(a, left);
                    // Without a pause the wipe runs straight into the next word, over the space between them
                    boolean last = k + 1 >= n || layout.getLineForOffset(beg[ids[k + 1]]) != line;
                    if (e < vis[i] || last || next - b > GAP_MS) row.key(b, right);
                    c = e;
                }
            }
            words(layout, all, ids, n, g == 1);
        }
        int count = 0;
        for (Row r : all) if (r != null) count++;
        Row[] found = new Row[count];
        count = 0;
        for (Row r : all) {
            if (r == null) continue;
            r.slope = SmoothMath.slopes(r.t, r.x, r.n);
            found[count++] = r;
        }
        for (int i = 0; i < count; i++) {
            Row r = found[i];
            r.over = i == 0 ? r.top - r.em : between(found[i - 1], r);
            r.under = i == count - 1 ? r.bottom + r.em : between(r, found[i + 1]);
        }
        rows = found;
    }

    /** Halfway from the descenders of a row to the ascenders of the next. */
    private static float between(Row a, Row b) {
        return (a.base + DESCENT * a.em + b.base - ASCENT * b.em) / 2f;
    }

    private void words(TextLayoutResult layout, Row[] all, int[] ids, int n, boolean adlib) {
        int first = 0;
        for (int k = 0; k < n; k++) {
            String s = syl[ids[k]];
            boolean ends = k == n - 1 || s.length() > 0 && Character.isWhitespace(s.charAt(s.length() - 1));
            if (!ends) continue;
            int from = beg[ids[first]];
            int to = vis[ids[k]];
            double begins = start[ids[first]];
            double stops = start[ids[k]] + dur[ids[k]];
            if (k + 1 < n && start[ids[k + 1]] > begins) stops = Math.min(stops, start[ids[k + 1]]);
            int f = first;
            first = k + 1;
            if (to <= from) continue;
            if (characters(from, to)) {
                for (int j = f; j <= k; j++) {
                    int i = ids[j];
                    int len = vis[i] - beg[i];
                    for (int c = beg[i]; c < vis[i]; ) {
                        int e = Math.min(vis[i], c + Character.charCount(plain.codePointAt(c)));
                        add(layout, all, c, e, start[i] + dur[i] * (double) (c - beg[i]) / len, start[i] + dur[i]);
                        c = e;
                    }
                }
                continue;
            }
            Piece p = add(layout, all, from, to, begins, stops);
            if (p == null || adlib || stops - begins < HELD_MS || to - from > HELD_LETTERS * 2) continue;
            ArrayList<Float> edges = new ArrayList<Float>();
            BreakIterator it = BreakIterator.getCharacterInstance();
            String word = plain.substring(from, to);
            it.setText(word);
            for (int a = it.first(), z = it.next(); z != BreakIterator.DONE; a = z, z = it.next()) edges.add(layout.getBoundingBox(from + a).getLeft());
            if (edges.size() < 1 || edges.size() > HELD_LETTERS) continue;
            p.letters = new float[edges.size() + 1];
            for (int i = 0; i < edges.size(); i++) p.letters[i] = edges.get(i);
            p.letters[edges.size()] = p.right;
        }
    }

    private boolean characters(int from, int to) {
        for (int i = from; i < to; i++) {
            char c = plain.charAt(i);
            if (c >= 0x3040 && c <= 0x30FF || c >= 0x3400 && c <= 0x9FFF || c >= 0xF900 && c <= 0xFAFF) return true;
        }
        return false;
    }

    /** Null if the word does not fit in one row; each part then rises with it but is not held. */
    private Piece add(TextLayoutResult layout, Row[] all, int from, int to, double begins, double stops) {
        Piece only = null;
        int parts = 0;
        for (int c = from; c < to; ) {
            int line = layout.getLineForOffset(c);
            Piece p = new Piece();
            p.left = Float.MAX_VALUE;
            p.right = -Float.MAX_VALUE;
            for (; c < to && layout.getLineForOffset(c) == line; c++) {
                Rect r = layout.getBoundingBox(c);
                p.left = Math.min(p.left, r.getLeft());
                p.right = Math.max(p.right, r.getRight());
            }
            p.start = begins;
            p.end = Math.max(begins + 1, stops);
            if (all[line] != null) all[line].pieces.add(p);
            only = p;
            parts++;
        }
        return parts == 1 ? only : null;
    }

    /**
     * @param left how much of its light the line still has: 1 while it is sung, 0 long before and after
     * @param on   it is being sung
     * @param y    how far the line is below the place of the current one
     * @param end  where the list ends, counted from the same place, or 0 if that is not known
     */
    void draw(androidx.compose.ui.graphics.Canvas compose, Canvas canvas, TextLayoutResult layout, double now, float left, boolean on,
              float y, float end) {
        for (Row row : rows) {
            float dim = SmoothLyrics.dim;
            if (end > 0f) dim *= SmoothLyrics.left(y + (row.top + row.bottom) / 2f, row.em, end);
            if (left > 0f) {
                row(compose, canvas, layout, row, now, left, on, dim);
            } else if (dim > 0.004f) {
                ink = SmoothLyrics.unsungArgb;
                part(compose, canvas, layout, row, row.left - row.em, row.right + row.em, 0f, 0f, 1f, 0f, dim, null);
            }
        }
        ink = SmoothLyrics.sungArgb;
    }

    private void row(androidx.compose.ui.graphics.Canvas compose, Canvas canvas, TextLayoutResult layout, Row row,
                     double now, float left, boolean on, float dim) {
        float em = row.em;
        float pad = em * 0.45f;
        double front = SmoothMath.at(row.t, row.x, row.slope, row.n, now);
        float width = Math.max(1f, EDGE * em * SmoothLyrics.soft);
        float done = SmoothMath.clamp((front - row.left) / Math.max(1f, row.right - row.left));
        // Ahead of the row at its start and past its end when it is over, so both ends are complete
        float edge = (float) front - width * (1f - done);
        boolean all = !on || now >= row.t[row.n - 1];
        boolean none = on && now <= row.t[0];
        float bright = dim + (1f - dim) * left;

        if (SmoothLyrics.glow > 0f && !none) {
            for (Piece p : row.pieces) if (p.letters != null) glow(compose, canvas, layout, row, p, now, left);
        }
        if (none || all) {
            ink = between(SmoothLyrics.unsungArgb, SmoothLyrics.sungArgb, none ? 0f : left);
            pieces(compose, canvas, layout, row, now, left, none ? dim : bright);
            return;
        }
        int saved = canvas.saveLayer(row.left - pad, row.top - pad, row.right + pad, row.bottom + pad, layer);
        ink = SmoothLyrics.sungArgb;
        pieces(compose, canvas, layout, row, now, left, 1f);
        int unsung = Math.round(255 * dim) << 24;
        mask.setShader(new LinearGradient(edge, 0f, edge + width, 0f, 0xFF000000, unsung, Shader.TileMode.CLAMP));
        canvas.drawRect(row.left - pad - 2f, row.top - pad - 2f, row.right + pad + 2f, row.bottom + pad + 2f, mask);
        int c = SmoothLyrics.unsungArgb & 0xFFFFFF;
        if (c != (SmoothLyrics.sungArgb & 0xFFFFFF)) {
            tint.setShader(new LinearGradient(edge, 0f, edge + width, 0f, c, c | 0xFF000000, Shader.TileMode.CLAMP));
            canvas.drawRect(row.left - pad - 2f, row.top - pad - 2f, row.right + pad + 2f, row.bottom + pad + 2f, tint);
        }
        canvas.restoreToCount(saved);
    }

    private void pieces(androidx.compose.ui.graphics.Canvas compose, Canvas canvas, TextLayoutResult layout, Row row,
                        double now, float left, float alpha) {
        float em = row.em;
        int n = row.pieces.size();
        for (int i = 0; i < n; i++) {
            Piece p = row.pieces.get(i);
            // Up to the middle of the spaces around the word, for letters that reach out of their box
            float a = i == 0 ? p.left - em : (row.pieces.get(i - 1).right + p.left) / 2f;
            float z = i == n - 1 ? p.right + em : (p.right + row.pieces.get(i + 1).left) / 2f;
            if (p.letters != null && now > p.start) {
                letters(compose, canvas, layout, row, p, now, left, alpha, a, z);
                continue;
            }
            float up = LIFT * em * SmoothLyrics.rise * SmoothMath.lift(now - p.start) * left;
            part(compose, canvas, layout, row, a, z, 0f, up, 1f, 0f, alpha, null);
        }
    }

    /** Draws what lies between two edges, moved and scaled around a point on the baseline. */
    private void part(androidx.compose.ui.graphics.Canvas compose, Canvas canvas, TextLayoutResult layout, Row row,
                      float a, float z, float dx, float up, float scale, float mid, float alpha, Shadow shadow) {
        int saved = canvas.save();
        canvas.translate(dx, -up);
        if (scale != 1f) canvas.scale(scale, scale, mid, row.base);
        canvas.clipRect(a, row.over, z, row.under);
        if (up != 0f) canvas.skew(0f, UNSNAP);
        paint(compose, layout, alpha, shadow);
        canvas.restoreToCount(saved);
    }

    /** 0 to 1 as the wipe reaches the letter, and how much it is swollen right now. */
    private static float[] letter(Piece p, int k, int count, double now) {
        double length = p.end - p.start;
        double since = now - p.start - length * 0.75 * k / count;
        double grow = Math.max(300, Math.min(900, length * 0.35));
        float up = SmoothMath.ease(since / grow);
        float down = SmoothMath.ease((since - grow * 1.1) / Math.max(500, length * 0.5));
        float over = SmoothMath.ease((now - p.end) / 500);
        return new float[] {SmoothMath.lift(since), up * (1f - down) * (1f - over), up * (1f - 0.5f * down) * (1f - over)};
    }

    /** How much a word is held: 0 at the shortest length that counts, 1 for long notes. */
    private static float held(Piece p) {
        return 0.4f + 0.6f * SmoothMath.clamp((p.end - p.start - HELD_MS) / 1000);
    }

    private void letters(androidx.compose.ui.graphics.Canvas compose, Canvas canvas, TextLayoutResult layout, Row row, Piece p,
                         double now, float left, float alpha, float a, float z) {
        int count = p.letters.length - 1;
        float em = row.em;
        float strong = held(p) * SmoothLyrics.rise * left;
        float[] scale = new float[count];
        float[] up = new float[count];
        float extra = 0f;
        for (int k = 0; k < count; k++) {
            float[] l = letter(p, k, count, now);
            scale[k] = 1f + SWELL * l[1] * strong;
            up[k] = em * (LIFT * l[0] * SmoothLyrics.rise * left + SWELL_LIFT * l[1] * strong);
            extra += (scale[k] - 1f) * (p.letters[k + 1] - p.letters[k]);
        }
        // Swollen letters push the others away to both sides
        float dx = -extra / 2f;
        for (int k = 0; k < count; k++) {
            float l = p.letters[k];
            float r = p.letters[k + 1];
            part(compose, canvas, layout, row, k == 0 ? a : l, k == count - 1 ? z : r, dx, up[k], scale[k], l, alpha, null);
            dx += (scale[k] - 1f) * (r - l);
        }
    }

    /** The halo of a held word, following its letters. */
    private void glow(androidx.compose.ui.graphics.Canvas compose, Canvas canvas, TextLayoutResult layout, Row row, Piece p,
                      double now, float left) {
        if (now <= p.start || now > p.end + 600) return;
        int count = p.letters.length - 1;
        float em = row.em;
        float strong = Math.min(1f, 0.8f * SmoothLyrics.glow) * held(p) * left;
        int[] colors = new int[count + 4];
        float[] stops = new float[count + 4];
        float pad = em * 0.5f;
        float a = p.left - pad;
        float z = p.right + pad;
        float most = 0f;
        float up = 0f;
        for (int k = 0; k < count; k++) {
            float[] l = letter(p, k, count, now);
            most = Math.max(most, l[2]);
            up += l[0] / count;
            colors[k + 2] = Math.round(255 * Math.min(1f, l[2] * strong)) << 24;
            stops[k + 2] = ((p.letters[k] + p.letters[k + 1]) / 2f - a) / (z - a);
        }
        if (most <= 0.004f) return;
        // It fades out over the spaces, or the words beside this one would glow too
        colors[1] = colors[2];
        stops[1] = 0.6f * pad / (z - a);
        colors[count + 2] = colors[count + 1];
        stops[count + 2] = 1f - stops[1];
        stops[count + 3] = 1f;
        int saved = canvas.saveLayer(a, row.top - pad, z, row.bottom + pad, layer);
        Shadow halo = new Shadow(ColorKt.Color(SmoothLyrics.sungArgb & 0xFFFFFF | 0xFE000000), 0L, GLOW_RADIUS * em * Math.max(0.6f, Math.min(1.8f, SmoothLyrics.glow)), null);
        part(compose, canvas, layout, row, a, z, 0f, em * LIFT * SmoothLyrics.rise * up * left, 1f, 0f, UNSEEN, halo);
        mask.setShader(new LinearGradient(a, 0f, z, 0f, colors, stops, Shader.TileMode.CLAMP));
        canvas.drawRect(a - 2f, row.top - pad - 2f, z + 2f, row.bottom + pad + 2f, mask);
        canvas.restoreToCount(saved);
    }

    private static int between(int from, int to, float t) {
        int c = 0;
        for (int s = 24; s >= 0; s -= 8) c |= Math.round((from >>> s & 0xFF) * (1f - t) + (to >>> s & 0xFF) * t) << s;
        return c;
    }

    private static void paint(androidx.compose.ui.graphics.Canvas compose, TextLayoutResult layout, float alpha, Shadow shadow) {
        int argb = ink;
        int a = Math.round((argb >>> 24) * Math.min(1f, alpha));
        layout.getMultiParagraph().paintLG529CI(compose, ColorKt.Color(argb & 0xFFFFFF | a << 24),
                shadow == null ? Shadow.Companion.getNone() : shadow, null, null, SRC_OVER);
    }
}
