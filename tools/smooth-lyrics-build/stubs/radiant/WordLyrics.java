package radiant;
import androidx.compose.ui.text.ParagraphStyle;
import androidx.compose.ui.text.SpanStyle;
// Upstream's (patches/extension/radiant/WordLyrics.smali), only what is read here
public final class WordLyrics {
    public static boolean dualSide;
    public static String[][] lineSylText;
    public static long[][] lineSylStart, lineSylDur;
    public static boolean[][] lineSylBg;
    public static long[] lineStarts, lineEff;
    public static volatile long baseMs, baseAnchor;
    static SpanStyle emSpan(float f) { return null; }
    static ParagraphStyle paraStyle(int side, boolean small) { return null; }
    static boolean ctxSingers() { return false; }
    static boolean[] bgFlags(boolean[][] all, int line, int n) { return null; }
    static String stripBrackets(String s) { return null; }
    static int sideOf(int i) { return -1; }
}
