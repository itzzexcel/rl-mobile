package radiant;

import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RecordingCanvas;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.RuntimeShader;
import android.graphics.Shader;

/**
 * The background built the way Apple Music builds its own: four big copies of the cover lie on each other, turn and
 * wander at their own pace, get stirred, and only then blurred. Bending a picture that is already blurred gives bands
 * instead of soft fields. Needs Android 13.
 */
final class BeatScene {
    /** The blur hides everything finer than this. */
    private static final float SCALE = 0.125f;
    /** Spread of the blur, in screen widths. {@link BeatLook} adapts it to the cover. */
    private static final float BLUR = 0.155f;
    /** Average colour of what is on screen. Smooth Lyrics matches its text to it. */
    public static volatile float[] shade;
    private static final long FADE_NS = 900_000_000L;

    /** Lengths are in screen widths. */
    private static final String SCENE =
        "uniform shader before;\n" +
        "uniform shader now;\n" +
        "uniform float uFade;\n" +
        "uniform float2 uSize;\n" +
        "uniform float uFlow;\n" +
        "uniform float uLow;\n" +
        "uniform float uVoice;\n" +
        "uniform float uEnergy;\n" +
        "uniform float uSway;\n" +
        "uniform float uBeat;\n" +
        "float2 turned(float2 v, float angle) {\n" +
        "  float c = cos(angle);\n" +
        "  float n = sin(angle);\n" +
        "  return float2(c * v.x - n * v.y, n * v.x + c * v.y);\n" +
        "}\n" +
        "float3 cover(float2 u) {\n" +
        "  float2 at = clamp(u, 0.0, 1.0) * " + (BeatCover.SIZE - 1) + ".0 + 0.5;\n" +
        "  return mix(before.eval(at).rgb, now.eval(at).rgb, uFade);\n" +
        "}\n" +
        // The turn grows towards the middle of the stirred area, as in Apple's twist
        "float2 stirred(float2 s, float2 mid, float amount) {\n" +
        "  float2 d = s - mid;\n" +
        "  float near = max(0.0, 1.0 - length(d));\n" +
        "  return mid + turned(d, amount * near * near);\n" +
        "}\n" +
        "float3 copy(float3 under, float2 from, float size, float angle) {\n" +
        "  float2 v = turned(from, angle) / size;\n" +
        "  return mix(cover(v + 0.5), under, smoothstep(0.34, 0.5, max(abs(v.x), abs(v.y))));\n" +
        "}\n" +
        "half4 main(float2 p) {\n" +
        "  float tall = uSize.y / uSize.x;\n" +
        "  float2 q = p / uSize.x;\n" +
        "  float2 mid = float2(0.5, tall * 0.5);\n" +
        // Filmed in Apple Music: the folds stay in their place for the whole song and the colours flow through them. A beat
        // does not push along that flow, it swells the cover inside the folds, always in the same spots
        "  float2 da = q - float2(0.58, tall * 0.27);\n" +
        "  float2 db = q - float2(0.40, tall * 0.70);\n" +
        "  float wa = 0.50 * uLow + 0.55 * uBeat + 0.10 * uVoice;\n" +
        "  float wb = 0.45 * uVoice + 0.45 * uBeat + 0.15 * uLow;\n" +
        "  float2 s = q - 0.13 * (da * exp(-dot(da, da) * 2.4) * wa + db * exp(-dot(db, db) * 2.4) * wb);\n" +
        "  float amp = 0.02 + 0.01 * uEnergy;\n" +
        "  s += amp * float2(sin(q.y * 3.1 + uFlow * 0.9), cos(q.x * 3.7 - uFlow * 0.8));\n" +
        "  s = stirred(s, float2(0.5 + 0.03 * sin(uFlow * 0.22), tall * (0.32 + 0.012 * cos(uFlow * 0.18))), 2.5);\n" +
        "  s = stirred(s, float2(0.5 - 0.03 * sin(uFlow * 0.16 + 1.0), tall * (0.72 + 0.012 * sin(uFlow * 0.20))), -2.0);\n" +
        // The sway from one hit to the next, slower than the beat
        "  s = mid + turned(s - mid, 0.055 * uSway);\n" +
        "  float bass = 0.45 * uLow + 0.60 * uBeat;\n" +
        "  float tune = 0.45 * uVoice + 0.50 * uBeat;\n" +
        // The biggest copy fills the screen, mirrored past its edges
        "  float2 u = turned(s - mid, 0.6 + uFlow * 0.18) / (5.7 * (1.0 + 0.02 * bass)) + 0.5;\n" +
        "  float3 col = cover(1.0 - abs(mod(u, 2.0) - 1.0));\n" +
        "  col = copy(col, s - float2(0.36, tall * 0.36), 3.8 * (1.0 + 0.03 * tune), 2.2 - uFlow * 0.26);\n" +
        "  float o = uFlow * 0.20 + 2.0;\n" +
        "  col = copy(col, s - float2(0.5 + 0.17 * cos(o), tall * (0.5 + 0.12 * sin(o))), 3.0 * (1.0 + 0.04 * bass), 4.0 - uFlow * 0.22);\n" +
        "  o = uFlow * 0.26 + 5.0;\n" +
        "  col = copy(col, s - float2(0.55 + 0.17 * cos(o), tall * (0.52 + 0.144 * sin(o))), 2.0 * (1.0 + 0.025 * (bass + tune)), 1.0 + uFlow * 0.24);\n" +
        "  return half4(half3(col), 1.0);\n" +
        "}\n";

    /**
     * Compared with Apple Music on the same cover: deep colours, black lifted to a soft grey, a darker foot. Richer than
     * the numbers of its screenshots, because an iPhone shows Display P3 and Android draws this in sRGB.
     */
    private static final String GRADE =
        "uniform shader content;\n" +
        "uniform float2 uSize;\n" +
        "uniform float uLight;\n" +
        "uniform float3 uMean;\n" +
        // From BeatLook: bright cover, one colour, nearly black
        "uniform float3 uLook;\n" +
        // Many colours, and the ceiling for them
        "uniform float2 uMany;\n" +
        // Brightness of the finished picture, and how much of the foot's shade stays
        "uniform float2 uLevel;\n" +
        // How far greys lean to the average colour, extra contrast and the brightness that it turns around
        "uniform float3 uDepth;\n" +
        "half4 main(float2 p) {\n" +
        "  float tall = uSize.y / uSize.x;\n" +
        "  float2 q = p / uSize.x;\n" +
        // The cover's average colour runs through everything, so that no field looks cut out
        "  float3 col = mix(content.eval(p).rgb, uMean, 0.10);\n" +
        "  float3 luma = float3(0.299, 0.587, 0.114);\n" +
        "  float grey = dot(col, luma);\n" +
        "  float least = min(col.r, min(col.g, col.b));\n" +
        "  float hue = max(col.r, max(col.g, col.b)) - least;\n" +
        // How much of a real colour it is. Colours get richer and brighter with it, and greys stay as they are
        "  float vivid = smoothstep(0.05, 0.22, hue);\n" +
        // No channel may reach zero before the others, or crimson would turn into another red
        // A bright cover or one of a single colour is already full of it
        "  float calm = 1.0 - (1.0 - 0.57 * uLook.x) * (1.0 - 0.88 * uLook.y);\n" +
        "  float full = 3.0 / (1.0 + 3.0 * uMany.y * hue);\n" +
        "  float rich = min(mix(mix(mix(1.6, 2.6, vivid), 1.0, calm), full, uMany.x), max(1.0 - uMany.x, 0.97 * grey / max(grey - least, 0.001)));\n" +
        "  float3 strong = max(mix(float3(grey), col, rich), 0.0);\n" +
        // Only real colour gets richer. Greys lean to the average colour: a hint of green in them looked wrong
        "  float3 plain = max(grey * mix(float3(1.0), uMean / max(dot(uMean, luma), 0.02), uDepth.x), 0.0);\n" +
        "  col = mix(plain, strong, mix(max(vivid, smoothstep(0.02, 0.30, hue)), 1.0, uMany.x));\n" +
        "  vivid *= 1.0 - uMany.x;\n" +
        "  float lit = max(col.r, max(col.g, col.b));\n" +
        "  float3 lift = 0.048 + 0.037 * uMean / max(max(uMean.r, max(uMean.g, uMean.b)), 0.02);\n" +
        "  lift *= 1.0 + 1.07 * uLook.z;\n" +
        "  col = col * mix(0.56, 0.73, vivid) * (1.0 + 0.47 * uLook.x + 0.84 * uLook.y) + lift * (1.0 - smoothstep(0.0, 0.75, lit));\n" +
        // Bright covers must not swallow the white text
        "  float top = max(col.r, max(col.g, col.b));\n" +
        "  float knee = mix(0.50, 0.66, vivid);\n" +
        "  float room = mix(0.16, 0.19, vivid);\n" +
        "  float over = max(0.0, top - knee) / room;\n" +
        "  col *= (min(top, knee) + room * over / (1.0 + over)) / max(top, 0.001);\n" +
        // Shadows get much deeper and lights only a little lighter, or they would look like lamps
        "  float at = dot(col, luma) / uDepth.z;\n" +
        "  col *= at < 1.0 ? pow(max(at, 0.12), uDepth.y) : 1.0 + 0.6 * uDepth.y * (1.0 - exp(1.0 - at));\n" +
        // A beat in Apple Music, filmed and overlaid: a veil of light, uneven over the screen and stronger at the top
        "  float2 da = q - float2(0.58, tall * 0.27);\n" +
        "  float beat = uLight * (mix(1.0, 0.45, q.y / tall) + 0.75 * exp(-dot(da, da) * 3.0));\n" +
        "  col = col * (1.0 + 0.05 * beat) + 0.018 * beat * (0.5 + 0.5 * uMean / max(max(uMean.r, max(uMean.g, uMean.b)), 0.02));\n" +
        // Apple shades the foot of those same covers less
        "  float foot = mix(0.52, 0.40, vivid) * (1.0 - 0.32 * uLook.x) * (1.0 - 0.81 * uLook.y);\n" +
        "  col *= uLevel.x * (1.0 - uLevel.y * foot * smoothstep(0.42, 1.05, q.y / tall));\n" +
        "  col += (fract(52.9829189 * fract(dot(p, float2(0.06711056, 0.00583715)))) - 0.5) / 255.0;\n" +
        "  return half4(half3(clamp(col, 0.0, 1.0)), 1.0);\n" +
        "}\n";

    private final RuntimeShader scene = new RuntimeShader(SCENE);
    private final RuntimeShader grade = new RuntimeShader(GRADE);
    private final RenderNode small = new RenderNode("BeatScene");
    private final Paint paint = new Paint();
    private Bitmap cover;
    private BitmapShader now;
    private long since;
    private BeatLook look = BeatLook.none();
    private BeatLook lookBefore = look;

    private static BeatLook lookOf(Bitmap b) {
        int w = b.getWidth();
        int h = b.getHeight();
        int[] pixels = new int[w * h];
        b.getPixels(pixels, 0, w, 0, 0, w, h);
        return BeatLook.of(pixels);
    }

    /** Scales a picture up to a size, with its soft outermost pixels just outside, or they would show as a dark line. */
    static void stretch(Canvas canvas, float fromWidth, float fromHeight, float width, float height) {
        float over = 1f + 2f / Math.min(fromWidth, fromHeight);
        canvas.scale(width / fromWidth * over, height / fromHeight * over);
        canvas.translate(fromWidth * (1f / over - 1f) / 2f, fromHeight * (1f / over - 1f) / 2f);
    }

    /** Fills {@code target} with the picture. False while there is no cover. */
    boolean render(RenderNode target, int w, int h, float width, float height, BeatMotion m, float strength) {
        Bitmap latest = BeatCover.current;
        if (latest == null) return false;
        long time = System.nanoTime();
        if (latest != cover) {
            BitmapShader next = new BitmapShader(latest, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            next.setFilterMode(BitmapShader.FILTER_MODE_LINEAR);
            since = now == null ? time - FADE_NS : time;
            scene.setInputShader("before", now == null ? next : now);
            scene.setInputShader("now", next);
            now = next;
            cover = latest;
            lookBefore = look;
            look = lookOf(latest);
        }
        float fade = Math.min(1f, (time - since) / (float) FADE_NS);
        float low = Math.min(1.6f, m.low * strength);
        float voice = Math.min(1.6f, m.voice * strength);

        int sw = Math.max(1, Math.round(width * SCALE));
        int sh = Math.max(1, Math.round(height * SCALE));
        fade = fade * fade * (3f - 2f * fade);
        scene.setFloatUniform("uFade", fade);
        BeatLook shown = lookBefore.towards(look, fade);
        scene.setFloatUniform("uSize", sw, sh);
        scene.setFloatUniform("uFlow", m.flow);
        scene.setFloatUniform("uLow", low);
        scene.setFloatUniform("uVoice", voice);
        scene.setFloatUniform("uEnergy", Math.min(1.6f, m.energy * strength));
        scene.setFloatUniform("uSway", m.sway);
        float beat = Math.min(1.6f, m.light * strength);
        scene.setFloatUniform("uBeat", beat);
        paint.setShader(scene);
        small.setPosition(0, 0, sw, sh);
        RecordingCanvas recording = small.beginRecording();
        try {
            recording.drawRect(0f, 0f, sw, sh, paint);
        } finally {
            small.endRecording();
        }
        // Android takes a radius: spread = radius * 0.57735 + 0.5
        float radius = Math.max(1f, (Math.min(sw, sh) * BLUR * shown.blur - 0.5f) / 0.57735f);
        small.setRenderEffect(RenderEffect.createBlurEffect(radius, radius, Shader.TileMode.CLAMP));

        target.setPosition(0, 0, w, h);
        recording = target.beginRecording();
        try {
            stretch(recording, sw, sh, w, h);
            recording.drawRenderNode(small);
        } finally {
            target.endRecording();
        }
        grade.setFloatUniform("uMean", shown.mean[0], shown.mean[1], shown.mean[2]);
        grade.setFloatUniform("uLook", shown.light, shown.one, shown.dark);
        grade.setFloatUniform("uMany", shown.many, shown.ceiling);
        shade = shown.shade;
        grade.setFloatUniform("uDepth", shown.lean, shown.deep, shown.pivot);
        grade.setFloatUniform("uLevel", shown.gain, shown.foot);
        grade.setFloatUniform("uSize", w, h);
        grade.setFloatUniform("uLight", beat);
        target.setRenderEffect(RenderEffect.createRuntimeShaderEffect(grade, "content"));
        return true;
    }
}
