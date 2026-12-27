package radiant;

import android.graphics.Canvas;
import android.graphics.RecordingCanvas;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.RuntimeShader;
import androidx.compose.ui.graphics.AndroidCanvas;
import androidx.compose.ui.graphics.drawscope.ContentDrawScope;

/**
 * Takes the finished picture of the background and bends it like liquid. Needs Android 13. The picture is a blur, so
 * half resolution looks the same and costs a quarter.
 */
final class BeatLiquid {
    private static final float SCALE = 0.5f;
    /** Dots across the narrow side, as many as still read as dots behind the text. */
    private static final int DOTS_ACROSS = 44;
    private static final String SHADER =
        "uniform shader content;\n" +
        "uniform float2 uSize;\n" +
        "uniform float uFlow;\n" +
        "uniform float uLow;\n" +
        "uniform float uVoice;\n" +
        "uniform float uLight;\n" +
        "uniform float uEnergy;\n" +
        "uniform float uAir;\n" +
        "uniform float uSway;\n" +
        "float2 turned(float2 v, float angle) {\n" +
        "  float c = cos(angle);\n" +
        "  float n = sin(angle);\n" +
        "  return float2(c * v.x - n * v.y, n * v.x + c * v.y);\n" +
        "}\n" +
        "float3 picture(float2 u) {\n" +
        "  return content.eval(clamp(u * uSize, float2(1.0), uSize - 1.0)).rgb;\n" +
        "}\n" +
        "float3 copy(float3 under, float2 from, float radius, float angle) {\n" +
        "  float2 v = turned(from, angle) / radius;\n" +
        "  return mix(picture(0.5 + 0.5 * clamp(v, -1.0, 1.0)), under, smoothstep(0.30, 1.0, length(v)));\n" +
        "}\n" +
        "half4 main(float2 p) {\n" +
        "  float tall = uSize.y / uSize.x;\n" +
        "  float2 q = p / uSize.x;\n" +
        "  float2 mid = float2(0.5, tall * 0.5);\n" +
        // Two areas that wander: one swells with the bass and the hits, the other with the voice and melody
        "  float2 a = float2(0.5 + 0.34 * sin(uFlow * 0.45), tall * (0.30 + 0.15 * cos(uFlow * 0.37)));\n" +
        "  float2 b = float2(0.5 + 0.36 * cos(uFlow * 0.31 + 2.0), tall * (0.71 + 0.15 * sin(uFlow * 0.41 + 1.0)));\n" +
        "  float2 da = q - a;\n" +
        "  float2 db = q - b;\n" +
        "  float ga = exp(-dot(da, da) * 2.4);\n" +
        "  float gb = exp(-dot(db, db) * 2.4);\n" +
        "  float wa = uLow * (0.88 + 0.12 * uSway) + 0.15 * uVoice;\n" +
        "  float wb = uVoice * (0.88 - 0.12 * uSway) + 0.20 * uLow;\n" +
        "  float2 s = q - da * ga * 0.42 * wa - db * gb * 0.42 * wb;\n" +
        // One wide stir around the middle, strongest there and gone before the ends
        "  float2 d = s - mid;\n" +
        "  float near = max(0.0, 1.0 - length(d) / (0.62 * tall));\n" +
        "  s = mid + turned(d, near * near);\n" +
        "  float amp = 0.03 + 0.04 * uEnergy + 0.025 * uLow + 0.02 * uVoice;\n" +
        "  s += amp * float2(sin(q.y * 3.1 + uFlow * 0.9) + 0.5 * sin(q.x * 4.3 - uFlow * 1.2),\n" +
        "                    cos(q.x * 3.7 - uFlow * 0.8) + 0.5 * cos(q.y * 2.7 + uFlow * 1.3));\n" +
        "  float turn = 0.07 * uSway * (0.35 + 0.65 * uLow);\n" +
        "  s = mid + turned((s - mid) * (1.0 - 0.08 * uLow), turn);\n" +
        // Copies of the picture lie on each other and turn at their own pace, like Apple Music stacks the cover. That
        // spreads its strong colours over the whole screen and gives depth. The bottom one is mirrored past its edges
        "  float2 u = 0.5 + 0.75 * turned(s - mid, uFlow * 0.09) * float2(1.0, 1.15 / tall);\n" +
        "  float3 col = picture(1.0 - abs(mod(u, 2.0) - 1.0));\n" +
        "  col = copy(col, s - float2(0.30 + 0.08 * sin(uFlow * 0.13), tall * 0.28), 0.95, 1.3 - uFlow * 0.24);\n" +
        "  float o = uFlow * 0.17 + 0.5;\n" +
        "  col = copy(col, s - float2(0.5 + 0.30 * cos(o), tall * (0.52 + 0.24 * sin(o))), 0.85, 2.6 - uFlow * 0.18);\n" +
        "  o = 3.4 - uFlow * 0.21;\n" +
        "  col = copy(col, s - float2(0.55 + 0.32 * cos(o), tall * (0.6 + 0.28 * sin(o))), 0.62, 0.4 + uFlow * 0.12);\n" +
        "  float glow = wa * ga + wb * gb;\n" +
        "  float grey = dot(col, float3(0.299, 0.587, 0.114));\n" +
        "  float lit = max(col.r, max(col.g, col.b));\n" +
        // The backgrounds arrive washed out. Only what has colour gets richer, or dark greys would turn green or blue
        "  float rich = mix(1.0, 3.4 + 0.25 * glow, smoothstep(0.08, 0.28, lit));\n" +
        // No channel may reach zero before the others, or crimson would turn into another red
        "  float least = min(col.r, min(col.g, col.b));\n" +
        "  rich = min(rich, max(1.0, 0.97 * grey / max(grey - least, 0.001)));\n" +
        "  col = max(mix(float3(grey), col, rich), 0.0);\n" +
        // Black is lifted to a soft, neutral grey
        "  col += 0.055 * (1.0 - smoothstep(0.0, 0.38, lit));\n" +
        // Strong colours stay deep, not neon. Before the light, so that the hits keep their strength
        "  float peak = max(col.r, max(col.g, col.b));\n" +
        "  float extra = max(0.0, peak - 0.36) / 0.24;\n" +
        "  col *= (min(peak, 0.36) + 0.24 * extra / (1.0 + extra)) / max(peak, 0.001);\n" +
        "  col *= 1.0 + uLight * 0.20 * (ga + gb) + 0.06 * glow + 0.08 * uAir * (ga + gb);\n" +
        // Bright covers must not swallow the white text
        "  float top = max(col.r, max(col.g, col.b));\n" +
        "  float over = max(0.0, top - 0.72) / 0.28;\n" +
        "  col *= (min(top, 0.72) + 0.28 * over / (1.0 + over)) / max(top, 0.001);\n" +
        "  col += (fract(52.9829189 * fract(dot(p, float2(0.06711056, 0.00583715)))) - 0.5) / 255.0;\n" +
        "  return half4(half3(clamp(col, 0.0, 1.0)), 1.0);\n" +
        "}\n";

    /**
     * The same moving picture as a grid of white dots on black: the brighter the picture and the stronger the swell,
     * the bigger the dot. One red dot hops on the clear hits. The picture arrives with one pixel for each dot.
     */
    private static final String DOTS =
        "uniform shader content;\n" +
        "uniform float2 uCells;\n" +
        "uniform float uCell;\n" +
        "uniform float4 uSpots;\n" +
        "uniform float2 uSwell;\n" +
        "uniform float uAir;\n" +
        "uniform float4 uRed;\n" +
        "uniform float uTint;\n" +
        "half4 main(float2 p) {\n" +
        "  float2 cell = min(floor(p / uCell), uCells - 1.0);\n" +
        "  float2 mid = (cell + 0.5) * uCell;\n" +
        "  float3 seen = content.eval(mid).rgb;\n" +
        "  float grey = dot(seen, float3(0.299, 0.587, 0.114));\n" +
        "  float lit = smoothstep(0.02, 0.62, grey);\n" +
        "  float2 q = (cell + 0.5) / uCells.x;\n" +
        "  float2 da = q - uSpots.xy;\n" +
        "  float2 db = q - uSpots.zw;\n" +
        "  float swell = uSwell.x * exp(-dot(da, da) * 5.0) + uSwell.y * exp(-dot(db, db) * 5.0);\n" +
        "  float size = min(0.44, 0.07 + 0.20 * lit + (0.05 + 0.17 * lit) * swell + 0.03 * uAir * lit);\n" +
        "  float3 col = float3(min(0.44, 0.13 + 0.20 * lit + 0.13 * swell));\n" +
        "  float3 tone = seen / max(max(seen.r, max(seen.g, seen.b)), 0.04);\n" +
        "  col *= mix(float3(1.0), tone * 1.9, uTint * smoothstep(0.01, 0.08, grey));\n" +
        "  float2 gap = abs(cell - uRed.xy);\n" +
        "  float red = 1.0 - step(0.5, max(gap.x, gap.y));\n" +
        "  size = mix(size, uRed.z, red);\n" +
        "  col = mix(col, float3(0.843, 0.098, 0.129) * uRed.w, red);\n" +
        "  float edge = clamp(size * uCell - length(p - mid) + 0.5, 0.0, 1.0);\n" +
        "  return half4(half3(mix(float3(0.055), max(col, 0.055), edge)), 1.0);\n" +
        "}\n";

    /**
     * Today's Nothing OS keeps colour and depth and uses dots as an accent. So this one is the liquid, and fine dots
     * of light only come up where the music swells.
     */
    private static final String ACCENT =
        "uniform shader content;\n" +
        "uniform float uCell;\n" +
        "uniform float uAcross;\n" +
        "uniform float4 uSpots;\n" +
        "uniform float2 uSwell;\n" +
        "half4 main(float2 p) {\n" +
        "  float3 col = content.eval(p).rgb;\n" +
        "  float2 mid = (floor(p / uCell) + 0.5) * uCell;\n" +
        "  float2 q = mid / (uCell * uAcross);\n" +
        "  float2 da = q - uSpots.xy;\n" +
        "  float2 db = q - uSpots.zw;\n" +
        "  float swell = uSwell.x * exp(-dot(da, da) * 9.0) + uSwell.y * exp(-dot(db, db) * 9.0);\n" +
        "  float up = smoothstep(0.12, 0.85, swell);\n" +
        "  float edge = clamp((0.06 + 0.15 * up) * uCell - length(p - mid) + 0.5, 0.0, 1.0);\n" +
        "  float3 lighter = min(col * 1.5 + 0.10, float3(0.80));\n" +
        "  return half4(half3(mix(col, max(col, lighter), edge * up * 0.75)), 1.0);\n" +
        "}\n";

    private final BeatScene scene = new BeatScene();
    private final RuntimeShader shader = new RuntimeShader(SHADER);
    private final RenderNode node = new RenderNode("BeatPulse");
    private RuntimeShader dotShader;
    private RuntimeShader accentShader;
    private RenderNode dotNode;
    private float redSize = 0.2f;
    private int redHop = -1;
    private int redX;
    private int redY;

    void draw(ContentDrawScope scope, AndroidCanvas compose, Canvas canvas, float width, float height,
              BeatMotion m, float strength, boolean dots, boolean tint, boolean accent) {
        float cell = Math.min(width, height) / DOTS_ACROSS;
        int w = Math.max(1, dots ? (int) Math.ceil(width / cell) : Math.round(width * SCALE));
        int h = Math.max(1, dots ? (int) Math.ceil(height / cell) : Math.round(height * SCALE));
        if (!scene.render(node, w, h, width, height, m, strength)) {
            bend(scope, compose, canvas, width, height, w, h, m, strength);
        }
        if (dots) {
            drawDots(canvas, width, height, cell, w, h, m, strength, tint);
            return;
        }
        if (accent) {
            drawAccent(canvas, width, height, cell, w, h, m, strength);
            return;
        }
        canvas.save();
        BeatScene.stretch(canvas, w, h, width, height);
        canvas.drawRenderNode(node);
        canvas.restore();
    }

    /** Without the cover: the installed background's own picture, bent. */
    private void bend(ContentDrawScope scope, AndroidCanvas compose, Canvas canvas, float width, float height,
                      int w, int h, BeatMotion m, float strength) {
        node.setPosition(0, 0, w, h);
        RecordingCanvas recording = node.beginRecording();
        try {
            recording.scale(w / width, h / height);
            compose.setInternalCanvas(recording);
            scope.drawContent();
        } finally {
            compose.setInternalCanvas(canvas);
            node.endRecording();
        }
        shader.setFloatUniform("uSize", w, h);
        shader.setFloatUniform("uFlow", m.flow);
        shader.setFloatUniform("uLow", Math.min(1.6f, m.low * strength));
        shader.setFloatUniform("uVoice", Math.min(1.6f, m.voice * strength));
        shader.setFloatUniform("uLight", Math.min(1.6f, m.light * strength));
        shader.setFloatUniform("uEnergy", Math.min(1.6f, m.energy * strength));
        shader.setFloatUniform("uAir", Math.min(1.6f, m.air * strength));
        shader.setFloatUniform("uSway", m.sway);
        // Uniforms are copied into the effect, so each frame needs a new one
        node.setRenderEffect(RenderEffect.createRuntimeShaderEffect(shader, "content"));
    }

    private void drawAccent(Canvas canvas, float width, float height, float cell, int w, int h,
                            BeatMotion m, float strength) {
        if (dotNode == null) dotNode = new RenderNode("BeatPulseDots");
        if (accentShader == null) accentShader = new RuntimeShader(ACCENT);
        dotNode.setPosition(0, 0, Math.max(1, Math.round(width)), Math.max(1, Math.round(height)));
        RecordingCanvas recording = dotNode.beginRecording();
        try {
            BeatScene.stretch(recording, w, h, width, height);
            recording.drawRenderNode(node);
        } finally {
            dotNode.endRecording();
        }
        accentShader.setFloatUniform("uCell", cell);
        accentShader.setFloatUniform("uAcross", width / cell);
        setSpots(accentShader, m.flow, height / width);
        accentShader.setFloatUniform("uSwell", Math.min(1.6f, m.low * strength), Math.min(1.6f, m.voice * strength));
        dotNode.setRenderEffect(RenderEffect.createRuntimeShaderEffect(accentShader, "content"));
        canvas.drawRenderNode(dotNode);
    }

    /** The same two wandering areas as in the liquid. */
    private static void setSpots(RuntimeShader shader, double flow, float tall) {
        shader.setFloatUniform("uSpots",
                (float) (0.5 + 0.34 * Math.sin(flow * 0.45)), (float) (tall * (0.30 + 0.15 * Math.cos(flow * 0.37))),
                (float) (0.5 + 0.36 * Math.cos(flow * 0.31 + 2.0)),
                (float) (tall * (0.71 + 0.15 * Math.sin(flow * 0.41 + 1.0))));
    }

    private void drawDots(Canvas canvas, float width, float height, float cell, int columns, int rows,
                          BeatMotion m, float strength, boolean tint) {
        if (dotNode == null) dotNode = new RenderNode("BeatPulseDots");
        if (dotShader == null) dotShader = new RuntimeShader(DOTS);
        dotNode.setPosition(0, 0, Math.max(1, Math.round(width)), Math.max(1, Math.round(height)));
        RecordingCanvas recording = dotNode.beginRecording();
        try {
            recording.scale(cell, cell);
            recording.drawRenderNode(node);
        } finally {
            dotNode.endRecording();
        }
        float low = Math.min(1.6f, m.low * strength);
        float voice = Math.min(1.6f, m.voice * strength);
        float tall = rows / (float) columns;
        dotShader.setFloatUniform("uCells", columns, rows);
        dotShader.setFloatUniform("uCell", cell);
        dotShader.setFloatUniform("uTint", tint ? 1f : 0f);
        setSpots(dotShader, m.flow, tall);
        dotShader.setFloatUniform("uSwell", low, voice);
        dotShader.setFloatUniform("uAir", Math.min(1f, m.air * strength));
        if (redHop != m.hops) {
            redHop = m.hops;
            // Scattered but repeatable, and clear of the cover in the middle
            int seed = redHop * 0x9E3779B1;
            seed ^= seed >>> 15;
            redX = 2 + Math.floorMod(seed, Math.max(1, columns - 4));
            int place = Math.floorMod(seed >>> 8, 100);
            redY = Math.round(rows * (place < 35 ? 0.05f + 0.10f * place / 35f : 0.62f + 0.32f * (place - 35) / 65f));
            redSize = 0.12f;
        }
        redSize += (0.22f + 0.24f * Math.min(1f, low) - redSize) * 0.25f;
        dotShader.setFloatUniform("uRed", redX, redY, redSize, Math.min(1f, 0.70f + 0.30f * low));
        dotNode.setRenderEffect(RenderEffect.createRuntimeShaderEffect(dotShader, "content"));
        canvas.drawRenderNode(dotNode);
    }
}
