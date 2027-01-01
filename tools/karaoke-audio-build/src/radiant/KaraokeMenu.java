package radiant;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.InsetDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.Log;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;

import com.google.android.material.bottomsheet.BottomSheetBehavior;
import com.google.android.material.bottomsheet.BottomSheetDialog;

/**
 * Self-contained native TIDAL BottomSheet quick menu matching RLMenu & RLSwitch
 * design.
 */
public final class KaraokeMenu implements View.OnClickListener, View.OnApplyWindowInsetsListener, Runnable {
    private static final String TAG = "RLKaraokeMenu";

    private static final int ACT_NOOP = 0;
    private static final int ACT_TOGGLE_ENABLED = 1;
    private static final int ACT_TOGGLE_MUTE = 2;
    private static final int ACT_TOGGLE_SOLO = 3;
    private static final int ACT_TICK = 4;

    // Moises-style 3-stem mixer rows, indexed by KaraokeBridge.STEM_*.
    private static final int[] STEMS = { KaraokeBridge.STEM_LEAD, KaraokeBridge.STEM_BACKING,
            KaraokeBridge.STEM_INST };
    private static final String[] STEM_LABELS = { "Lead vocals", "Backing vocals", "Instrumental" };
    private static final String[] STEM_ICONS = { "ic_objects_mic_large", "ic_human_person_2_large",
            "ic_media_music_note_large" };

    // Same accents as the desktop mixer: red mute, amber solo.
    private static final int COLOR_MUTE = 0xFFEF4444;
    private static final int COLOR_SOLO = 0xFFEAB308;
    private static final int COLOR_SOLO_ROW = 0x1AEAB308;
    private static final float DIM_ALPHA = 0.45f;

    private static final long TICK_MS = 1000L;

    private static final KaraokeMenu INSETS = new KaraokeMenu(ACT_NOOP, 0);
    private static final KaraokeMenu TICK = new KaraokeMenu(ACT_TICK, 0);
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static BottomSheetDialog dialog;
    private static LinearLayout list;
    private static TextView statusTv;
    private static boolean shownStemsSupported;
    private static boolean sliderDragging;
    private static long lastOpenMs;

    private final int action;
    private final int arg;

    private KaraokeMenu(int action, int arg) {
        this.action = action;
        this.arg = arg;
    }

    public static void open(View hostView) {
        long now = SystemClock.uptimeMillis();
        if (now - lastOpenMs < 500L)
            return;
        lastOpenMs = now;
        if (dialog != null && dialog.isShowing())
            return;

        Activity a = findActivity(hostView);
        if (a == null || a.isFinishing())
            return;
        try {
            show(a);
        } catch (Throwable t) {
            Log.e(TAG, "Failed opening KaraokeMenu", t);
        }
    }

    private static Activity findActivity(View v) {
        Context c = v == null ? null : v.getContext();
        while (c instanceof ContextWrapper) {
            if (c instanceof Activity)
                return (Activity) c;
            c = ((ContextWrapper) c).getBaseContext();
        }
        return null;
    }

    private static void show(Activity a) {
        BottomSheetDialog d = new BottomSheetDialog(a, res(a, "BottomSheetDialogTheme", "style"));
        Context c = d.getContext();
        ViewGroup root = (ViewGroup) LayoutInflater.from(c)
                .inflate(res(c, "bottom_sheet_context_menu_dialog", "layout"), null);
        int headerId = res(c, "headerContainer", "id");
        View headerView = root.findViewById(headerId);
        View rv = root.findViewById(res(c, "recyclerView", "id"));
        Drawable sheetBg = rv == null ? null : rv.getBackground();

        if (headerView instanceof FrameLayout) {
            FrameLayout header = (FrameLayout) headerView;
            boolean addedTrackHeader = false;
            try {
                Class<?> rlLyricsCls = Class.forName("radiant.RLLyrics");
                java.lang.reflect.Field trackField = rlLyricsCls.getDeclaredField("track");
                trackField.setAccessible(true);
                Object trackObj = trackField.get(null);
                if (trackObj != null) {
                    Class<?> trackCls = Class.forName("com.aspiro.wamp.model.Track");
                    Class<?> hdrCls = Class.forName(
                            "com.aspiro.wamp.contextmenu.presentation.header.track.BottomSheetTrackHeader");
                    View hdr = (View) hdrCls.getConstructor(Context.class, trackCls)
                            .newInstance(c, trackObj);
                    header.addView(hdr);
                    addedTrackHeader = true;
                }
            } catch (Throwable t) {
                Log.w(TAG, "Using fallback Karaoke header", t);
            }
            if (!addedTrackHeader) {
                int bgColor = (sheetBg instanceof ColorDrawable)
                        ? ((ColorDrawable) sheetBg).getColor()
                        : 0xFF141414;
                header.addView(buildFallbackHeader(c, bgColor));
            }
        }

        ScrollView scroll = new ScrollView(c);
        scroll.setNestedScrollingEnabled(true);
        scroll.setClipToPadding(false);
        if (sheetBg != null && sheetBg.getConstantState() != null) {
            scroll.setBackground(sheetBg.getConstantState().newDrawable());
        } else {
            scroll.setBackgroundColor(0xFF141414);
        }
        if (rv != null)
            rv.setVisibility(View.GONE);

        LinearLayout rows = new LinearLayout(c);
        rows.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(rows, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        RelativeLayout.LayoutParams lp = new RelativeLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.addRule(RelativeLayout.BELOW, headerId);
        root.addView(scroll, lp);
        scroll.setOnApplyWindowInsetsListener(INSETS);

        d.setContentView(root);
        if (root.getParent() instanceof View) {
            ((View) root.getParent()).setBackgroundColor(0x00000000);
        }
        try {
            BottomSheetBehavior b = d.getBehavior();
            b.setSkipCollapsed(true);
            b.setState(3);
        } catch (Throwable ignored) {
        }

        dialog = d;
        list = rows;
        refresh();
        d.show();
        scroll.requestApplyInsets();
        MAIN.removeCallbacks(TICK);
        MAIN.postDelayed(TICK, TICK_MS);
    }

    private static View buildFallbackHeader(Context c, int bgColor) {
        LinearLayout box = new LinearLayout(c);
        box.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(bgColor);
        float r = dp(c, 16);
        bg.setCornerRadii(new float[] { r, r, r, r, 0f, 0f, 0f, 0f });
        box.setBackground(bg);

        LinearLayout textCol = new LinearLayout(c);
        textCol.setOrientation(LinearLayout.VERTICAL);
        int padH = dp(c, 20);
        textCol.setPadding(padH, dp(c, 16), padH, dp(c, 14));

        TextView title = new TextView(c);
        title.setText("Karaoke");
        title.setTextColor(0xFFFFFFFF);
        title.setTextSize(17f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        textCol.addView(title);

        TextView sub = new TextView(c);
        sub.setText("Accelerated by Qualcomm® Hexagon™ NPU");
        sub.setTextColor(0x80FFFFFF);
        sub.setTextSize(12f);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        subLp.topMargin = dp(c, 2);
        textCol.addView(sub, subLp);

        box.addView(textCol);

        View div = new View(c);
        div.setBackgroundColor(0x14FFFFFF);
        box.addView(div, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(c, 1))));
        return box;
    }

    private static void refresh() {
        LinearLayout l = list;
        if (l == null)
            return;
        l.removeAllViews();
        Context c = l.getContext();

        boolean on = KaraokeBridge.isEnabled();
        boolean stemsOk = KaraokeBridge.isStemsSupported();
        shownStemsSupported = stemsOk;

        l.addView(toggleRow(l, "ic_objects_mic_large", "Karaoke", on, ACT_TOGGLE_ENABLED));

        boolean anySolo = false;
        if (stemsOk) {
            for (int i = 0; i < STEMS.length; i++) {
                if (KaraokeBridge.isStemSolo(STEMS[i]))
                    anySolo = true;
            }
        }
        // Old Manager builds only split vocals / instrumental: expose just the lead level.
        int rowCount = stemsOk ? STEMS.length : 1;
        for (int i = 0; i < rowCount; i++) {
            l.addView(stemRow(l, i, !stemsOk, anySolo));
        }
        if (!stemsOk) {
            l.addView(hintRow(l, "Update Afterglow Manager for backing/instrumental control"));
        }

        View div = new View(c);
        div.setBackgroundColor(0x14FFFFFF);
        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(c, 1)));
        dlp.setMargins(dp(c, 16), dp(c, 4), dp(c, 16), dp(c, 4));
        l.addView(div, dlp);

        String npuLabel = KaraokeBridge.getLastProvider().startsWith("NNAPI") ? "NNAPI NPU" : "Hexagon NPU";
        l.addView(statusRow(l, "ic_music_note", npuLabel, statusText()));
    }

    private static String statusText() {
        if (!KaraokeBridge.isEnabled())
            return "Idle · 0 MB";
        if (KaraokeBridge.isStemsSupported() && KaraokeBridge.needsInstPass()
                && !KaraokeBridge.isInstPassActive())
            return "Inst · computing";
        double ms = KaraokeBridge.getLastMs();
        String msStr = ms > 0.0 ? (" · " + Math.round(ms) + " ms") : "";
        return KaraokeBridge.getLastProvider() + msStr;
    }

    private static View row(ViewGroup parent, String iconName, CharSequence title, int textColor, int iconColor,
            int action) {
        Context c = parent.getContext();
        View v = LayoutInflater.from(c).inflate(res(c, "context_menu_item", "layout"), parent, false);
        ImageView icon = (ImageView) v.findViewById(res(c, "icon", "id"));
        TextView tv = (TextView) v.findViewById(res(c, "title", "id"));
        if (icon != null) {
            Drawable d = drawable(c, iconName);
            if (d != null) {
                d = d.mutate();
                d.setTint(iconColor);
                icon.setImageDrawable(d);
                int px = dp(c, 24);
                ViewGroup.LayoutParams ip = icon.getLayoutParams();
                if (ip != null) {
                    ip.width = px;
                    ip.height = px;
                    icon.setLayoutParams(ip);
                }
            }
        }
        if (tv != null) {
            tv.setText(title);
            tv.setTextColor(textColor);
        }
        v.setEnabled(action != ACT_NOOP);
        v.setClickable(action != ACT_NOOP);
        v.setOnClickListener(action != ACT_NOOP ? new KaraokeMenu(action, 0) : null);
        return v;
    }

    private static View toggleRow(ViewGroup parent, String iconName, String title, boolean on, int action) {
        Context c = parent.getContext();
        View base = row(parent, iconName, title, 0xFFFFFFFF, 0xFFFFFFFF, action);
        ImageView sw = new ImageView(c);
        sw.setImageDrawable(new ToggleDrawable(on, c.getResources().getDisplayMetrics().density));
        return wrapEnd(parent, base, sw);
    }

    /**
     * One mixer row (92dp tall). Content column spans 72dp..(width - 12dp):
     * on a 360dp screen that is 276dp = label (flex, ~152dp) + value 44dp +
     * M 40dp + S 40dp on a 40dp header line, then a 40dp-tall slider line.
     */
    private static View stemRow(ViewGroup parent, int idx, boolean legacy, boolean anySolo) {
        Context c = parent.getContext();
        int stem = STEMS[idx];
        boolean muted = KaraokeBridge.isStemMuted(stem);
        boolean solo = !legacy && KaraokeBridge.isStemSolo(stem);
        boolean audible = !muted && (!anySolo || solo);
        String label = legacy ? "Vocals" : STEM_LABELS[idx];

        int h = dp(c, 92);
        int touch = dp(c, 40);
        View base = row(parent, STEM_ICONS[idx], "", 0xFFFFFFFF, solo ? COLOR_SOLO : 0xFFFFFFFF, ACT_NOOP);
        if (!audible)
            base.setAlpha(DIM_ALPHA);
        FrameLayout f = new FrameLayout(c);
        f.addView(base, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, h));

        if (solo) {
            View hl = new View(c);
            GradientDrawable hlBg = new GradientDrawable();
            hlBg.setCornerRadius(dp(c, 12));
            hlBg.setColor(COLOR_SOLO_ROW);
            hl.setBackground(hlBg);
            FrameLayout.LayoutParams hp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
            hp.setMargins(dp(c, 8), dp(c, 2), dp(c, 8), dp(c, 2));
            f.addView(hl, hp);
        }

        LinearLayout col = new LinearLayout(c);
        col.setOrientation(LinearLayout.VERTICAL);

        LinearLayout headerRow = new LinearLayout(c);
        headerRow.setOrientation(LinearLayout.HORIZONTAL);
        headerRow.setGravity(Gravity.CENTER_VERTICAL);

        TextView labelTv = new TextView(c);
        labelTv.setText(label);
        labelTv.setTextColor(0xFFFFFFFF);
        labelTv.setTextSize(14f);
        labelTv.setSingleLine(true);
        labelTv.setEllipsize(TextUtils.TruncateAt.END);
        if (solo)
            labelTv.setTypeface(Typeface.DEFAULT_BOLD);
        headerRow.addView(labelTv, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        int pct = Math.max(0, Math.min(100, Math.round(KaraokeBridge.getStemLevel(stem) * 100f)));
        TextView valTv = new TextView(c);
        valTv.setText(pct + "%");
        valTv.setTextColor(0xB3FFFFFF);
        valTv.setTextSize(13f);
        valTv.setTypeface(Typeface.DEFAULT_BOLD);
        valTv.setSingleLine(true);
        valTv.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);
        headerRow.addView(valTv, new LinearLayout.LayoutParams(
                dp(c, 44), ViewGroup.LayoutParams.WRAP_CONTENT));

        headerRow.addView(chip(c, "M", muted, COLOR_MUTE, ACT_TOGGLE_MUTE, stem,
                (muted ? "Unmute " : "Mute ") + label), new LinearLayout.LayoutParams(touch, touch));
        if (!legacy) {
            headerRow.addView(chip(c, "S", solo, COLOR_SOLO, ACT_TOGGLE_SOLO, stem,
                    (solo ? "Unsolo " : "Solo ") + label), new LinearLayout.LayoutParams(touch, touch));
        }

        col.addView(headerRow, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, touch));

        SeekBar sb = new SeekBar(c);
        sb.setMax(100);
        sb.setProgress(pct);
        sb.setSplitTrack(false);
        sb.setProgressTintList(ColorStateList.valueOf(0xFFFFFFFF));
        sb.setProgressBackgroundTintList(ColorStateList.valueOf(0x33FFFFFF));

        GradientDrawable thumb = new GradientDrawable();
        thumb.setShape(GradientDrawable.OVAL);
        thumb.setColor(0xFFFFFFFF);
        int thumbPx = dp(c, 16);
        thumb.setSize(thumbPx, thumbPx);
        sb.setThumb(thumb);
        sb.setThumbOffset(dp(c, 8));
        int hPad = dp(c, 8);
        sb.setPadding(hPad, 0, hPad, 0);
        sb.setContentDescription(label + " level");
        sb.setOnSeekBarChangeListener(new StemSliderListener(stem, valTv));

        col.addView(sb, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, touch));

        if (!audible) {
            labelTv.setAlpha(DIM_ALPHA);
            valTv.setAlpha(DIM_ALPHA);
            sb.setAlpha(DIM_ALPHA);
        }

        FrameLayout.LayoutParams sp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.CENTER_VERTICAL);
        sp.setMarginStart(dp(c, 72));
        sp.setMarginEnd(dp(c, 12));
        f.addView(col, sp);
        f.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, h));
        return f;
    }

    /** 40x40dp touch target with a 30dp rounded chip drawn inside it. */
    private static View chip(Context c, String text, boolean active, int activeColor, int action, int stem,
            String desc) {
        TextView b = new TextView(c);
        b.setText(text);
        b.setGravity(Gravity.CENTER);
        b.setTextSize(12f);
        b.setTypeface(Typeface.DEFAULT_BOLD);
        b.setIncludeFontPadding(false);
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(dp(c, 8));
        if (active) {
            bg.setColor(activeColor);
            b.setTextColor(0xFF0A0A0A);
        } else {
            bg.setColor(0x14FFFFFF);
            bg.setStroke(Math.max(1, dp(c, 1)), 0x29FFFFFF);
            b.setTextColor(0x99FFFFFF);
        }
        b.setBackground(new InsetDrawable(bg, dp(c, 5)));
        b.setPadding(0, 0, 0, 0);
        b.setSelected(active);
        b.setContentDescription(desc);
        b.setClickable(true);
        b.setOnClickListener(new KaraokeMenu(action, stem));
        return b;
    }

    private static View hintRow(ViewGroup parent, String text) {
        Context c = parent.getContext();
        TextView tv = new TextView(c);
        tv.setText(text);
        tv.setTextColor(0x80FFFFFF);
        tv.setTextSize(12f);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.setMarginStart(dp(c, 72));
        lp.setMarginEnd(dp(c, 16));
        lp.bottomMargin = dp(c, 8);
        tv.setLayoutParams(lp);
        return tv;
    }

    private static View statusRow(ViewGroup parent, String iconName, String title, String val) {
        Context c = parent.getContext();
        View base = row(parent, iconName, title, 0xB3FFFFFF, 0x99FFFFFF, ACT_NOOP);
        TextView tv = new TextView(c);
        tv.setText(val);
        tv.setTextColor(0x99FFFFFF);
        tv.setTextSize(13f);
        tv.setSingleLine(true);
        tv.setEllipsize(TextUtils.TruncateAt.END);
        tv.setMaxWidth(dp(c, 168));
        statusTv = tv;
        return wrapEnd(parent, base, tv);
    }

    private static View wrapEnd(ViewGroup parent, View base, View end) {
        Context c = parent.getContext();
        FrameLayout f = new FrameLayout(c);
        ViewGroup.LayoutParams rp = base.getLayoutParams();
        int h = rp != null && rp.height > 0 ? rp.height : dp(c, 56);
        f.addView(base, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, h));
        FrameLayout.LayoutParams ep = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.END | Gravity.CENTER_VERTICAL);
        ep.setMarginEnd(dp(c, 16));
        end.setClickable(false);
        end.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        f.addView(end, ep);
        f.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, h));
        return f;
    }

    @Override
    public void onClick(View v) {
        Context c = v.getContext();
        switch (action) {
            case ACT_TOGGLE_ENABLED:
                KaraokeBridge.toggle(c);
                break;
            case ACT_TOGGLE_MUTE:
                KaraokeBridge.toggleStemMute(c, arg);
                break;
            case ACT_TOGGLE_SOLO:
                KaraokeBridge.toggleStemSolo(c, arg);
                break;
            default:
                return;
        }
        refresh();
    }

    /** 1 Hz status ticker while the sheet is showing ("Inst · computing", provider, ms). */
    @Override
    public void run() {
        if (action != ACT_TICK)
            return;
        BottomSheetDialog d = dialog;
        if (d == null || !d.isShowing()) {
            statusTv = null;
            return;
        }
        if (KaraokeBridge.isStemsSupported() != shownStemsSupported && !sliderDragging) {
            // Manager capabilities arrive asynchronously after bind: rebuild the mixer once.
            refresh();
        } else {
            TextView tv = statusTv;
            if (tv != null)
                tv.setText(statusText());
        }
        MAIN.postDelayed(this, TICK_MS);
    }

    @Override
    public WindowInsets onApplyWindowInsets(View v, WindowInsets insets) {
        int bottom = Build.VERSION.SDK_INT >= 30
                ? insets.getInsets(WindowInsets.Type.navigationBars()).bottom
                : insets.getSystemWindowInsetBottom();
        v.setPadding(v.getPaddingLeft(), v.getPaddingTop(), v.getPaddingRight(), bottom);
        return insets;
    }

    private static int res(Context c, String name, String type) {
        Resources r = c.getResources();
        String pkg;
        try {
            pkg = r.getResourcePackageName(com.aspiro.wamp.R.drawable.ic_music_note);
        } catch (Throwable t) {
            pkg = c.getPackageName();
        }
        return r.getIdentifier(name, type, pkg);
    }

    private static Drawable drawable(Context c, String name) {
        int id = res(c, name, "drawable");
        if (id == 0)
            id = res(c, "ic_music_note", "drawable");
        try {
            return id == 0 ? null : c.getDrawable(id);
        } catch (Throwable t) {
            return null;
        }
    }

    private static int dp(Context c, int v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    /**
     * Pixel-exact match of radiant.RLSwitch so KaraokeMenu has zero external
     * dependencies.
     */
    private static final class ToggleDrawable extends Drawable {
        private final boolean on;
        private final int w;
        private final int h;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();

        ToggleDrawable(boolean on, float density) {
            this.on = on;
            this.w = Math.round(40f * density);
            this.h = Math.round(24f * density);
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            float bw = b.width();
            float bh = b.height();
            float r = bh / 2f;
            rect.set(b.left, b.top, b.left + bw, b.top + bh);
            paint.setColor(on ? 0xFFFFFFFF : 0x33FFFFFF);
            paint.setAlpha(on ? 0xFF : 0x33);
            canvas.drawRoundRect(rect, r, r, paint);
            float inset = bh * 0.15f;
            float kr = r - inset;
            float cx = on ? b.left + bw - r : b.left + r;
            paint.setColor(on ? 0xFF000000 : 0xFFFFFFFF);
            paint.setAlpha(on ? 0xFF : 0xCC);
            canvas.drawCircle(cx, b.top + r, kr, paint);
        }

        @Override
        public int getIntrinsicWidth() {
            return w;
        }

        @Override
        public int getIntrinsicHeight() {
            return h;
        }

        @Override
        public void setAlpha(int alpha) {
        }

        @Override
        public void setColorFilter(ColorFilter colorFilter) {
        }

        @Override
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }

    private static final class StemSliderListener implements SeekBar.OnSeekBarChangeListener {
        private final int stem;
        private final TextView valTv;

        StemSliderListener(int stem, TextView valTv) {
            this.stem = stem;
            this.valTv = valTv;
        }

        @Override
        public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
            valTv.setText(progress + "%");
            if (fromUser) {
                KaraokeBridge.setStemLevel(seekBar.getContext(), stem, progress / 100f);
            }
        }

        @Override
        public void onStartTrackingTouch(SeekBar seekBar) {
            sliderDragging = true;
            if (seekBar.getParent() != null) {
                seekBar.getParent().requestDisallowInterceptTouchEvent(true);
            }
        }

        @Override
        public void onStopTrackingTouch(SeekBar seekBar) {
            sliderDragging = false;
            if (seekBar.getParent() != null) {
                seekBar.getParent().requestDisallowInterceptTouchEvent(false);
            }
        }
    }
}
