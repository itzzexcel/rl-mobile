package radiant;

import android.graphics.Typeface;
import android.os.Build;
import android.util.Log;
import androidx.compose.ui.text.font.AndroidTypeface_androidKt;
import androidx.compose.ui.text.font.FontFamily;
import java.io.File;
import java.util.HashMap;

/**
 * Gives the player the typefaces of today's Nothing OS: Geist for the title and the artist, and the dot matrix only
 * as an accent, for the times. They are read from the phone and never shipped, so any other phone keeps TIDAL's own.
 *
 * TIDAL's styles name their font with a resource number. The styles made here carry a number that belongs to no
 * resource, and the lookup of fonts asks {@link #family} first.
 */
public final class NothingType {
    private static final int FIRST = 0x7e00d077;
    private static final int TITLE = 0;
    private static final int TEXT = 1;
    private static final int DIGITS = 2;

    private static final FontFamily[] families = new FontFamily[3];
    private static final HashMap<Object, w10.c2>[] styles = new HashMap[] {
            new HashMap<>(), new HashMap<>(), new HashMap<>()};
    private static boolean loaded;

    private NothingType() {}

    public static w10.c2 title(w10.c2 style) {
        return with(style, TITLE);
    }

    public static w10.c2 text(w10.c2 style) {
        return with(style, TEXT);
    }

    public static w10.c2 digits(w10.c2 style) {
        return with(style, DIGITS);
    }

    /** The typeface behind one of the numbers above, null for TIDAL's own. */
    public static FontFamily family(int font) {
        int which = font - FIRST;
        return which >= 0 && which < families.length ? families[which] : null;
    }

    private static w10.c2 with(w10.c2 style, int which) {
        load();
        if (families[which] == null) return style;
        try {
            w10.s4 text = style.a();
            if (text.a().d() == FIRST + which) return style;
            // The same object every time, or the player would be laid out again on each pass
            HashMap<Object, w10.c2> made = styles[which];
            w10.c2 known = made.get(style);
            if (known != null) return known;
            w10.s4 changed = new w10.s4(new q10.a(FIRST + which), text.b(), text.c(), text.d(), text.e(), text.f(),
                    text.g(), text.h(), text.i());
            known = new w10.c2(changed, style.b(), style.c(), style.d(), style.e());
            if (made.size() > 32) made.clear();
            made.put(style, known);
            return known;
        } catch (Throwable t) {
            Log.w("NothingMode", "Keeping TIDAL's typeface", t);
            return style;
        }
    }

    private static void load() {
        if (loaded) return;
        loaded = true;
        if (!"Nothing".equalsIgnoreCase(Build.MANUFACTURER) || Build.VERSION.SDK_INT < 28) return;
        families[TITLE] = read("Geist-Regular.ttf", 600);
        families[TEXT] = read("Geist-Regular.ttf", 400);
        families[DIGITS] = read("Ndot-57-Aligned.otf", 0);
    }

    private static FontFamily read(String name, int weight) {
        try {
            File file = new File("/system/fonts/" + name);
            if (!file.canRead()) return null;
            // What the font lacks, such as Japanese, comes from the system's
            Typeface.Builder builder = new Typeface.Builder(file).setFallback("sans-serif");
            if (weight > 0) builder.setFontVariationSettings("'wght' " + weight).setWeight(weight);
            Typeface face = builder.build();
            return face == null ? null : AndroidTypeface_androidKt.FontFamily(face);
        } catch (Throwable t) {
            Log.w("NothingMode", "Could not read " + name, t);
            return null;
        }
    }
}
