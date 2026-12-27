.class final Lradiant/BeatLiquid;
.super Ljava/lang/Object;
.source "BeatLiquid.java"


# static fields
.field private static final ACCENT:Ljava/lang/String; = "uniform shader content;\nuniform float uCell;\nuniform float uAcross;\nuniform float4 uSpots;\nuniform float2 uSwell;\nhalf4 main(float2 p) {\n  float3 col = content.eval(p).rgb;\n  float2 mid = (floor(p / uCell) + 0.5) * uCell;\n  float2 q = mid / (uCell * uAcross);\n  float2 da = q - uSpots.xy;\n  float2 db = q - uSpots.zw;\n  float swell = uSwell.x * exp(-dot(da, da) * 9.0) + uSwell.y * exp(-dot(db, db) * 9.0);\n  float up = smoothstep(0.12, 0.85, swell);\n  float edge = clamp((0.06 + 0.15 * up) * uCell - length(p - mid) + 0.5, 0.0, 1.0);\n  float3 lighter = min(col * 1.5 + 0.10, float3(0.80));\n  return half4(half3(mix(col, max(col, lighter), edge * up * 0.75)), 1.0);\n}\n"

.field private static final DOTS:Ljava/lang/String; = "uniform shader content;\nuniform float2 uCells;\nuniform float uCell;\nuniform float4 uSpots;\nuniform float2 uSwell;\nuniform float uAir;\nuniform float4 uRed;\nuniform float uTint;\nhalf4 main(float2 p) {\n  float2 cell = min(floor(p / uCell), uCells - 1.0);\n  float2 mid = (cell + 0.5) * uCell;\n  float3 seen = content.eval(mid).rgb;\n  float grey = dot(seen, float3(0.299, 0.587, 0.114));\n  float lit = smoothstep(0.02, 0.62, grey);\n  float2 q = (cell + 0.5) / uCells.x;\n  float2 da = q - uSpots.xy;\n  float2 db = q - uSpots.zw;\n  float swell = uSwell.x * exp(-dot(da, da) * 5.0) + uSwell.y * exp(-dot(db, db) * 5.0);\n  float size = min(0.44, 0.07 + 0.20 * lit + (0.05 + 0.17 * lit) * swell + 0.03 * uAir * lit);\n  float3 col = float3(min(0.44, 0.13 + 0.20 * lit + 0.13 * swell));\n  float3 tone = seen / max(max(seen.r, max(seen.g, seen.b)), 0.04);\n  col *= mix(float3(1.0), tone * 1.9, uTint * smoothstep(0.01, 0.08, grey));\n  float2 gap = abs(cell - uRed.xy);\n  float red = 1.0 - step(0.5, max(gap.x, gap.y));\n  size = mix(size, uRed.z, red);\n  col = mix(col, float3(0.843, 0.098, 0.129) * uRed.w, red);\n  float edge = clamp(size * uCell - length(p - mid) + 0.5, 0.0, 1.0);\n  return half4(half3(mix(float3(0.055), max(col, 0.055), edge)), 1.0);\n}\n"

.field private static final DOTS_ACROSS:I = 0x2c

.field private static final SCALE:F = 0.5f

.field private static final SHADER:Ljava/lang/String; = "uniform shader content;\nuniform float2 uSize;\nuniform float uFlow;\nuniform float uLow;\nuniform float uVoice;\nuniform float uLight;\nuniform float uEnergy;\nuniform float uAir;\nuniform float uSway;\nfloat2 turned(float2 v, float angle) {\n  float c = cos(angle);\n  float n = sin(angle);\n  return float2(c * v.x - n * v.y, n * v.x + c * v.y);\n}\nfloat3 picture(float2 u) {\n  return content.eval(clamp(u * uSize, float2(1.0), uSize - 1.0)).rgb;\n}\nfloat3 copy(float3 under, float2 from, float radius, float angle) {\n  float2 v = turned(from, angle) / radius;\n  return mix(picture(0.5 + 0.5 * clamp(v, -1.0, 1.0)), under, smoothstep(0.30, 1.0, length(v)));\n}\nhalf4 main(float2 p) {\n  float tall = uSize.y / uSize.x;\n  float2 q = p / uSize.x;\n  float2 mid = float2(0.5, tall * 0.5);\n  float2 a = float2(0.5 + 0.34 * sin(uFlow * 0.45), tall * (0.30 + 0.15 * cos(uFlow * 0.37)));\n  float2 b = float2(0.5 + 0.36 * cos(uFlow * 0.31 + 2.0), tall * (0.71 + 0.15 * sin(uFlow * 0.41 + 1.0)));\n  float2 da = q - a;\n  float2 db = q - b;\n  float ga = exp(-dot(da, da) * 2.4);\n  float gb = exp(-dot(db, db) * 2.4);\n  float wa = uLow * (0.88 + 0.12 * uSway) + 0.15 * uVoice;\n  float wb = uVoice * (0.88 - 0.12 * uSway) + 0.20 * uLow;\n  float2 s = q - da * ga * 0.42 * wa - db * gb * 0.42 * wb;\n  float2 d = s - mid;\n  float near = max(0.0, 1.0 - length(d) / (0.62 * tall));\n  s = mid + turned(d, near * near);\n  float amp = 0.03 + 0.04 * uEnergy + 0.025 * uLow + 0.02 * uVoice;\n  s += amp * float2(sin(q.y * 3.1 + uFlow * 0.9) + 0.5 * sin(q.x * 4.3 - uFlow * 1.2),\n                    cos(q.x * 3.7 - uFlow * 0.8) + 0.5 * cos(q.y * 2.7 + uFlow * 1.3));\n  float turn = 0.07 * uSway * (0.35 + 0.65 * uLow);\n  s = mid + turned((s - mid) * (1.0 - 0.08 * uLow), turn);\n  float2 u = 0.5 + 0.75 * turned(s - mid, uFlow * 0.09) * float2(1.0, 1.15 / tall);\n  float3 col = picture(1.0 - abs(mod(u, 2.0) - 1.0));\n  col = copy(col, s - float2(0.30 + 0.08 * sin(uFlow * 0.13), tall * 0.28), 0.95, 1.3 - uFlow * 0.24);\n  float o = uFlow * 0.17 + 0.5;\n  col = copy(col, s - float2(0.5 + 0.30 * cos(o), tall * (0.52 + 0.24 * sin(o))), 0.85, 2.6 - uFlow * 0.18);\n  o = 3.4 - uFlow * 0.21;\n  col = copy(col, s - float2(0.55 + 0.32 * cos(o), tall * (0.6 + 0.28 * sin(o))), 0.62, 0.4 + uFlow * 0.12);\n  float glow = wa * ga + wb * gb;\n  float grey = dot(col, float3(0.299, 0.587, 0.114));\n  float lit = max(col.r, max(col.g, col.b));\n  float rich = mix(1.0, 3.4 + 0.25 * glow, smoothstep(0.08, 0.28, lit));\n  float least = min(col.r, min(col.g, col.b));\n  rich = min(rich, max(1.0, 0.97 * grey / max(grey - least, 0.001)));\n  col = max(mix(float3(grey), col, rich), 0.0);\n  col += 0.055 * (1.0 - smoothstep(0.0, 0.38, lit));\n  float peak = max(col.r, max(col.g, col.b));\n  float extra = max(0.0, peak - 0.36) / 0.24;\n  col *= (min(peak, 0.36) + 0.24 * extra / (1.0 + extra)) / max(peak, 0.001);\n  col *= 1.0 + uLight * 0.20 * (ga + gb) + 0.06 * glow + 0.08 * uAir * (ga + gb);\n  float top = max(col.r, max(col.g, col.b));\n  float over = max(0.0, top - 0.72) / 0.28;\n  col *= (min(top, 0.72) + 0.28 * over / (1.0 + over)) / max(top, 0.001);\n  col += (fract(52.9829189 * fract(dot(p, float2(0.06711056, 0.00583715)))) - 0.5) / 255.0;\n  return half4(half3(clamp(col, 0.0, 1.0)), 1.0);\n}\n"


# instance fields
.field private accentShader:Landroid/graphics/RuntimeShader;

.field private dotNode:Landroid/graphics/RenderNode;

.field private dotShader:Landroid/graphics/RuntimeShader;

.field private final node:Landroid/graphics/RenderNode;

.field private redHop:I

.field private redSize:F

.field private redX:I

.field private redY:I

.field private final scene:Lradiant/BeatScene;

.field private final shader:Landroid/graphics/RuntimeShader;


# direct methods
.method constructor <init>()V
    .registers 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    new-instance v0, Lradiant/BeatScene;

    invoke-direct {v0}, Lradiant/BeatScene;-><init>()V

    iput-object v0, p0, Lradiant/BeatLiquid;->scene:Lradiant/BeatScene;

    .line 156
    new-instance v0, Landroid/graphics/RuntimeShader;

    const-string v1, "uniform shader content;\nuniform float2 uSize;\nuniform float uFlow;\nuniform float uLow;\nuniform float uVoice;\nuniform float uLight;\nuniform float uEnergy;\nuniform float uAir;\nuniform float uSway;\nfloat2 turned(float2 v, float angle) {\n  float c = cos(angle);\n  float n = sin(angle);\n  return float2(c * v.x - n * v.y, n * v.x + c * v.y);\n}\nfloat3 picture(float2 u) {\n  return content.eval(clamp(u * uSize, float2(1.0), uSize - 1.0)).rgb;\n}\nfloat3 copy(float3 under, float2 from, float radius, float angle) {\n  float2 v = turned(from, angle) / radius;\n  return mix(picture(0.5 + 0.5 * clamp(v, -1.0, 1.0)), under, smoothstep(0.30, 1.0, length(v)));\n}\nhalf4 main(float2 p) {\n  float tall = uSize.y / uSize.x;\n  float2 q = p / uSize.x;\n  float2 mid = float2(0.5, tall * 0.5);\n  float2 a = float2(0.5 + 0.34 * sin(uFlow * 0.45), tall * (0.30 + 0.15 * cos(uFlow * 0.37)));\n  float2 b = float2(0.5 + 0.36 * cos(uFlow * 0.31 + 2.0), tall * (0.71 + 0.15 * sin(uFlow * 0.41 + 1.0)));\n  float2 da = q - a;\n  float2 db = q - b;\n  float ga = exp(-dot(da, da) * 2.4);\n  float gb = exp(-dot(db, db) * 2.4);\n  float wa = uLow * (0.88 + 0.12 * uSway) + 0.15 * uVoice;\n  float wb = uVoice * (0.88 - 0.12 * uSway) + 0.20 * uLow;\n  float2 s = q - da * ga * 0.42 * wa - db * gb * 0.42 * wb;\n  float2 d = s - mid;\n  float near = max(0.0, 1.0 - length(d) / (0.62 * tall));\n  s = mid + turned(d, near * near);\n  float amp = 0.03 + 0.04 * uEnergy + 0.025 * uLow + 0.02 * uVoice;\n  s += amp * float2(sin(q.y * 3.1 + uFlow * 0.9) + 0.5 * sin(q.x * 4.3 - uFlow * 1.2),\n                    cos(q.x * 3.7 - uFlow * 0.8) + 0.5 * cos(q.y * 2.7 + uFlow * 1.3));\n  float turn = 0.07 * uSway * (0.35 + 0.65 * uLow);\n  s = mid + turned((s - mid) * (1.0 - 0.08 * uLow), turn);\n  float2 u = 0.5 + 0.75 * turned(s - mid, uFlow * 0.09) * float2(1.0, 1.15 / tall);\n  float3 col = picture(1.0 - abs(mod(u, 2.0) - 1.0));\n  col = copy(col, s - float2(0.30 + 0.08 * sin(uFlow * 0.13), tall * 0.28), 0.95, 1.3 - uFlow * 0.24);\n  float o = uFlow * 0.17 + 0.5;\n  col = copy(col, s - float2(0.5 + 0.30 * cos(o), tall * (0.52 + 0.24 * sin(o))), 0.85, 2.6 - uFlow * 0.18);\n  o = 3.4 - uFlow * 0.21;\n  col = copy(col, s - float2(0.55 + 0.32 * cos(o), tall * (0.6 + 0.28 * sin(o))), 0.62, 0.4 + uFlow * 0.12);\n  float glow = wa * ga + wb * gb;\n  float grey = dot(col, float3(0.299, 0.587, 0.114));\n  float lit = max(col.r, max(col.g, col.b));\n  float rich = mix(1.0, 3.4 + 0.25 * glow, smoothstep(0.08, 0.28, lit));\n  float least = min(col.r, min(col.g, col.b));\n  rich = min(rich, max(1.0, 0.97 * grey / max(grey - least, 0.001)));\n  col = max(mix(float3(grey), col, rich), 0.0);\n  col += 0.055 * (1.0 - smoothstep(0.0, 0.38, lit));\n  float peak = max(col.r, max(col.g, col.b));\n  float extra = max(0.0, peak - 0.36) / 0.24;\n  col *= (min(peak, 0.36) + 0.24 * extra / (1.0 + extra)) / max(peak, 0.001);\n  col *= 1.0 + uLight * 0.20 * (ga + gb) + 0.06 * glow + 0.08 * uAir * (ga + gb);\n  float top = max(col.r, max(col.g, col.b));\n  float over = max(0.0, top - 0.72) / 0.28;\n  col *= (min(top, 0.72) + 0.28 * over / (1.0 + over)) / max(top, 0.001);\n  col += (fract(52.9829189 * fract(dot(p, float2(0.06711056, 0.00583715)))) - 0.5) / 255.0;\n  return half4(half3(clamp(col, 0.0, 1.0)), 1.0);\n}\n"

    invoke-direct {v0, v1}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lradiant/BeatLiquid;->shader:Landroid/graphics/RuntimeShader;

    .line 157
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "BeatPulse"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lradiant/BeatLiquid;->node:Landroid/graphics/RenderNode;

    .line 161
    const v0, 0x3e4ccccd    # 0.2f

    iput v0, p0, Lradiant/BeatLiquid;->redSize:F

    .line 162
    const/4 v0, -0x1

    iput v0, p0, Lradiant/BeatLiquid;->redHop:I

    return-void
.end method

.method private bend(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/ui/graphics/AndroidCanvas;Landroid/graphics/Canvas;FFIILradiant/BeatMotion;F)V
    .registers 12

    .line 191
    iget-object v0, p0, Lradiant/BeatLiquid;->node:Landroid/graphics/RenderNode;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, p6, p7}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 192
    iget-object v0, p0, Lradiant/BeatLiquid;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    .line 194
    int-to-float p6, p6

    div-float p4, p6, p4

    int-to-float p7, p7

    div-float p5, p7, p5

    :try_start_12
    invoke-virtual {v0, p4, p5}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    .line 195
    invoke-virtual {p2, v0}, Landroidx/compose/ui/graphics/AndroidCanvas;->setInternalCanvas(Landroid/graphics/Canvas;)V

    .line 196
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V
    :try_end_1b
    .catchall {:try_start_12 .. :try_end_1b} :catchall_94

    .line 198
    invoke-virtual {p2, p3}, Landroidx/compose/ui/graphics/AndroidCanvas;->setInternalCanvas(Landroid/graphics/Canvas;)V

    .line 199
    iget-object p1, p0, Lradiant/BeatLiquid;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 200
    nop

    .line 201
    iget-object p1, p0, Lradiant/BeatLiquid;->shader:Landroid/graphics/RuntimeShader;

    const-string p2, "uSize"

    invoke-virtual {p1, p2, p6, p7}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 202
    iget-object p1, p0, Lradiant/BeatLiquid;->shader:Landroid/graphics/RuntimeShader;

    const-string p2, "uFlow"

    iget p3, p8, Lradiant/BeatMotion;->flow:F

    invoke-virtual {p1, p2, p3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 203
    iget-object p1, p0, Lradiant/BeatLiquid;->shader:Landroid/graphics/RuntimeShader;

    iget p2, p8, Lradiant/BeatMotion;->low:F

    mul-float/2addr p2, p9

    const p3, 0x3fcccccd    # 1.6f

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const-string p4, "uLow"

    invoke-virtual {p1, p4, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 204
    iget-object p1, p0, Lradiant/BeatLiquid;->shader:Landroid/graphics/RuntimeShader;

    iget p2, p8, Lradiant/BeatMotion;->voice:F

    mul-float/2addr p2, p9

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const-string p4, "uVoice"

    invoke-virtual {p1, p4, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 205
    iget-object p1, p0, Lradiant/BeatLiquid;->shader:Landroid/graphics/RuntimeShader;

    iget p2, p8, Lradiant/BeatMotion;->light:F

    mul-float/2addr p2, p9

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const-string p4, "uLight"

    invoke-virtual {p1, p4, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 206
    iget-object p1, p0, Lradiant/BeatLiquid;->shader:Landroid/graphics/RuntimeShader;

    iget p2, p8, Lradiant/BeatMotion;->energy:F

    mul-float/2addr p2, p9

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const-string p4, "uEnergy"

    invoke-virtual {p1, p4, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 207
    iget-object p1, p0, Lradiant/BeatLiquid;->shader:Landroid/graphics/RuntimeShader;

    iget p2, p8, Lradiant/BeatMotion;->air:F

    mul-float/2addr p2, p9

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const-string p3, "uAir"

    invoke-virtual {p1, p3, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 208
    iget-object p1, p0, Lradiant/BeatLiquid;->shader:Landroid/graphics/RuntimeShader;

    const-string p2, "uSway"

    iget p3, p8, Lradiant/BeatMotion;->sway:F

    invoke-virtual {p1, p2, p3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 210
    iget-object p1, p0, Lradiant/BeatLiquid;->node:Landroid/graphics/RenderNode;

    iget-object p2, p0, Lradiant/BeatLiquid;->shader:Landroid/graphics/RuntimeShader;

    const-string p3, "content"

    invoke-static {p2, p3}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 211
    return-void

    .line 198
    :catchall_94
    move-exception p1

    invoke-virtual {p2, p3}, Landroidx/compose/ui/graphics/AndroidCanvas;->setInternalCanvas(Landroid/graphics/Canvas;)V

    .line 199
    iget-object p2, p0, Lradiant/BeatLiquid;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p2}, Landroid/graphics/RenderNode;->endRecording()V

    .line 200
    throw p1
.end method

.method private drawAccent(Landroid/graphics/Canvas;FFFIILradiant/BeatMotion;F)V
    .registers 13

    .line 215
    iget-object v0, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    if-nez v0, :cond_d

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "BeatPulseDots"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    .line 216
    :cond_d
    iget-object v0, p0, Lradiant/BeatLiquid;->accentShader:Landroid/graphics/RuntimeShader;

    if-nez v0, :cond_1a

    new-instance v0, Landroid/graphics/RuntimeShader;

    const-string v1, "uniform shader content;\nuniform float uCell;\nuniform float uAcross;\nuniform float4 uSpots;\nuniform float2 uSwell;\nhalf4 main(float2 p) {\n  float3 col = content.eval(p).rgb;\n  float2 mid = (floor(p / uCell) + 0.5) * uCell;\n  float2 q = mid / (uCell * uAcross);\n  float2 da = q - uSpots.xy;\n  float2 db = q - uSpots.zw;\n  float swell = uSwell.x * exp(-dot(da, da) * 9.0) + uSwell.y * exp(-dot(db, db) * 9.0);\n  float up = smoothstep(0.12, 0.85, swell);\n  float edge = clamp((0.06 + 0.15 * up) * uCell - length(p - mid) + 0.5, 0.0, 1.0);\n  float3 lighter = min(col * 1.5 + 0.10, float3(0.80));\n  return half4(half3(mix(col, max(col, lighter), edge * up * 0.75)), 1.0);\n}\n"

    invoke-direct {v0, v1}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lradiant/BeatLiquid;->accentShader:Landroid/graphics/RuntimeShader;

    .line 217
    :cond_1a
    iget-object v0, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 218
    iget-object v0, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    .line 220
    int-to-float p5, p5

    int-to-float p6, p6

    :try_start_39
    invoke-static {v0, p5, p6, p2, p3}, Lradiant/BeatScene;->stretch(Landroid/graphics/Canvas;FFFF)V

    .line 221
    iget-object p5, p0, Lradiant/BeatLiquid;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0, p5}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_41
    .catchall {:try_start_39 .. :try_end_41} :catchall_8b

    .line 223
    iget-object p5, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    invoke-virtual {p5}, Landroid/graphics/RenderNode;->endRecording()V

    .line 224
    nop

    .line 225
    iget-object p5, p0, Lradiant/BeatLiquid;->accentShader:Landroid/graphics/RuntimeShader;

    const-string p6, "uCell"

    invoke-virtual {p5, p6, p4}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 226
    iget-object p5, p0, Lradiant/BeatLiquid;->accentShader:Landroid/graphics/RuntimeShader;

    const-string p6, "uAcross"

    div-float p4, p2, p4

    invoke-virtual {p5, p6, p4}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 227
    iget-object p4, p0, Lradiant/BeatLiquid;->accentShader:Landroid/graphics/RuntimeShader;

    iget p5, p7, Lradiant/BeatMotion;->flow:F

    float-to-double p5, p5

    div-float/2addr p3, p2

    invoke-static {p4, p5, p6, p3}, Lradiant/BeatLiquid;->setSpots(Landroid/graphics/RuntimeShader;DF)V

    .line 228
    iget-object p2, p0, Lradiant/BeatLiquid;->accentShader:Landroid/graphics/RuntimeShader;

    iget p3, p7, Lradiant/BeatMotion;->low:F

    mul-float/2addr p3, p8

    const p4, 0x3fcccccd    # 1.6f

    invoke-static {p4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    iget p5, p7, Lradiant/BeatMotion;->voice:F

    mul-float/2addr p5, p8

    invoke-static {p4, p5}, Ljava/lang/Math;->min(FF)F

    move-result p4

    const-string p5, "uSwell"

    invoke-virtual {p2, p5, p3, p4}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 229
    iget-object p2, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    iget-object p3, p0, Lradiant/BeatLiquid;->accentShader:Landroid/graphics/RuntimeShader;

    const-string p4, "content"

    invoke-static {p3, p4}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 230
    iget-object p2, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 231
    return-void

    .line 223
    :catchall_8b
    move-exception p1

    iget-object p2, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    invoke-virtual {p2}, Landroid/graphics/RenderNode;->endRecording()V

    .line 224
    throw p1
.end method

.method private drawDots(Landroid/graphics/Canvas;FFFIILradiant/BeatMotion;FZ)V
    .registers 15

    .line 243
    iget-object v0, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    if-nez v0, :cond_d

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "BeatPulseDots"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    .line 244
    :cond_d
    iget-object v0, p0, Lradiant/BeatLiquid;->dotShader:Landroid/graphics/RuntimeShader;

    if-nez v0, :cond_1a

    new-instance v0, Landroid/graphics/RuntimeShader;

    const-string v1, "uniform shader content;\nuniform float2 uCells;\nuniform float uCell;\nuniform float4 uSpots;\nuniform float2 uSwell;\nuniform float uAir;\nuniform float4 uRed;\nuniform float uTint;\nhalf4 main(float2 p) {\n  float2 cell = min(floor(p / uCell), uCells - 1.0);\n  float2 mid = (cell + 0.5) * uCell;\n  float3 seen = content.eval(mid).rgb;\n  float grey = dot(seen, float3(0.299, 0.587, 0.114));\n  float lit = smoothstep(0.02, 0.62, grey);\n  float2 q = (cell + 0.5) / uCells.x;\n  float2 da = q - uSpots.xy;\n  float2 db = q - uSpots.zw;\n  float swell = uSwell.x * exp(-dot(da, da) * 5.0) + uSwell.y * exp(-dot(db, db) * 5.0);\n  float size = min(0.44, 0.07 + 0.20 * lit + (0.05 + 0.17 * lit) * swell + 0.03 * uAir * lit);\n  float3 col = float3(min(0.44, 0.13 + 0.20 * lit + 0.13 * swell));\n  float3 tone = seen / max(max(seen.r, max(seen.g, seen.b)), 0.04);\n  col *= mix(float3(1.0), tone * 1.9, uTint * smoothstep(0.01, 0.08, grey));\n  float2 gap = abs(cell - uRed.xy);\n  float red = 1.0 - step(0.5, max(gap.x, gap.y));\n  size = mix(size, uRed.z, red);\n  col = mix(col, float3(0.843, 0.098, 0.129) * uRed.w, red);\n  float edge = clamp(size * uCell - length(p - mid) + 0.5, 0.0, 1.0);\n  return half4(half3(mix(float3(0.055), max(col, 0.055), edge)), 1.0);\n}\n"

    invoke-direct {v0, v1}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lradiant/BeatLiquid;->dotShader:Landroid/graphics/RuntimeShader;

    .line 245
    :cond_1a
    iget-object v0, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/4 v1, 0x1

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, p2, p3}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 246
    iget-object p2, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    invoke-virtual {p2}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object p2

    .line 248
    :try_start_37
    invoke-virtual {p2, p4, p4}, Landroid/graphics/RecordingCanvas;->scale(FF)V

    .line 249
    iget-object p3, p0, Lradiant/BeatLiquid;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p2, p3}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_3f
    .catchall {:try_start_37 .. :try_end_3f} :catchall_12a

    .line 251
    iget-object p2, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    invoke-virtual {p2}, Landroid/graphics/RenderNode;->endRecording()V

    .line 252
    nop

    .line 253
    iget p2, p7, Lradiant/BeatMotion;->low:F

    mul-float/2addr p2, p8

    const p3, 0x3fcccccd    # 1.6f

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 254
    iget v0, p7, Lradiant/BeatMotion;->voice:F

    mul-float/2addr v0, p8

    invoke-static {p3, v0}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 255
    int-to-float p6, p6

    int-to-float v0, p5

    div-float v2, p6, v0

    .line 256
    iget-object v3, p0, Lradiant/BeatLiquid;->dotShader:Landroid/graphics/RuntimeShader;

    const-string v4, "uCells"

    invoke-virtual {v3, v4, v0, p6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 257
    iget-object v0, p0, Lradiant/BeatLiquid;->dotShader:Landroid/graphics/RuntimeShader;

    const-string v3, "uCell"

    invoke-virtual {v0, v3, p4}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 258
    iget-object p4, p0, Lradiant/BeatLiquid;->dotShader:Landroid/graphics/RuntimeShader;

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p9, :cond_70

    move p9, v0

    goto :goto_71

    :cond_70
    const/4 p9, 0x0

    :goto_71
    const-string v3, "uTint"

    invoke-virtual {p4, v3, p9}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 259
    iget-object p4, p0, Lradiant/BeatLiquid;->dotShader:Landroid/graphics/RuntimeShader;

    iget p9, p7, Lradiant/BeatMotion;->flow:F

    float-to-double v3, p9

    invoke-static {p4, v3, v4, v2}, Lradiant/BeatLiquid;->setSpots(Landroid/graphics/RuntimeShader;DF)V

    .line 260
    iget-object p4, p0, Lradiant/BeatLiquid;->dotShader:Landroid/graphics/RuntimeShader;

    const-string p9, "uSwell"

    invoke-virtual {p4, p9, p2, p3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 261
    iget-object p3, p0, Lradiant/BeatLiquid;->dotShader:Landroid/graphics/RuntimeShader;

    iget p4, p7, Lradiant/BeatMotion;->air:F

    mul-float/2addr p4, p8

    invoke-static {v0, p4}, Ljava/lang/Math;->min(FF)F

    move-result p4

    const-string p8, "uAir"

    invoke-virtual {p3, p8, p4}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 262
    iget p3, p0, Lradiant/BeatLiquid;->redHop:I

    iget p4, p7, Lradiant/BeatMotion;->hops:I

    if-eq p3, p4, :cond_e5

    .line 263
    iget p3, p7, Lradiant/BeatMotion;->hops:I

    iput p3, p0, Lradiant/BeatLiquid;->redHop:I

    .line 265
    iget p3, p0, Lradiant/BeatLiquid;->redHop:I

    const p4, -0x61c8864f

    mul-int/2addr p3, p4

    .line 266
    ushr-int/lit8 p4, p3, 0xf

    xor-int/2addr p3, p4

    .line 267
    add-int/lit8 p5, p5, -0x4

    invoke-static {v1, p5}, Ljava/lang/Math;->max(II)I

    move-result p4

    invoke-static {p3, p4}, Ljava/lang/Math;->floorMod(II)I

    move-result p4

    add-int/lit8 p4, p4, 0x2

    iput p4, p0, Lradiant/BeatLiquid;->redX:I

    .line 268
    ushr-int/lit8 p3, p3, 0x8

    const/16 p4, 0x64

    invoke-static {p3, p4}, Ljava/lang/Math;->floorMod(II)I

    move-result p3

    .line 269
    const/16 p4, 0x23

    if-ge p3, p4, :cond_cc

    const p4, 0x3dcccccd    # 0.1f

    int-to-float p3, p3

    mul-float/2addr p3, p4

    const/high16 p4, 0x420c0000    # 35.0f

    div-float/2addr p3, p4

    const p4, 0x3d4ccccd    # 0.05f

    goto :goto_d8

    :cond_cc
    sub-int/2addr p3, p4

    int-to-float p3, p3

    const p4, 0x3ea3d70a    # 0.32f

    mul-float/2addr p3, p4

    const/high16 p4, 0x42820000    # 65.0f

    div-float/2addr p3, p4

    const p4, 0x3f1eb852    # 0.62f

    :goto_d8
    add-float/2addr p3, p4

    mul-float/2addr p6, p3

    invoke-static {p6}, Ljava/lang/Math;->round(F)I

    move-result p3

    iput p3, p0, Lradiant/BeatLiquid;->redY:I

    .line 270
    const p3, 0x3df5c28f    # 0.12f

    iput p3, p0, Lradiant/BeatLiquid;->redSize:F

    .line 272
    :cond_e5
    iget p3, p0, Lradiant/BeatLiquid;->redSize:F

    const p4, 0x3e75c28f    # 0.24f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p5

    mul-float/2addr p5, p4

    const p4, 0x3e6147ae    # 0.22f

    add-float/2addr p5, p4

    iget p4, p0, Lradiant/BeatLiquid;->redSize:F

    sub-float/2addr p5, p4

    const/high16 p4, 0x3e800000    # 0.25f

    mul-float/2addr p5, p4

    add-float/2addr p3, p5

    iput p3, p0, Lradiant/BeatLiquid;->redSize:F

    .line 273
    iget-object p4, p0, Lradiant/BeatLiquid;->dotShader:Landroid/graphics/RuntimeShader;

    iget p3, p0, Lradiant/BeatLiquid;->redX:I

    int-to-float p6, p3

    iget p3, p0, Lradiant/BeatLiquid;->redY:I

    int-to-float p7, p3

    iget p8, p0, Lradiant/BeatLiquid;->redSize:F

    const p3, 0x3e99999a    # 0.3f

    mul-float/2addr p2, p3

    const p3, 0x3f333333    # 0.7f

    add-float/2addr p2, p3

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p9

    const-string p5, "uRed"

    invoke-virtual/range {p4 .. p9}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    .line 274
    iget-object p2, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    iget-object p3, p0, Lradiant/BeatLiquid;->dotShader:Landroid/graphics/RuntimeShader;

    const-string p4, "content"

    invoke-static {p3, p4}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 275
    iget-object p2, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 276
    return-void

    .line 251
    :catchall_12a
    move-exception v0

    move-object p1, v0

    iget-object p2, p0, Lradiant/BeatLiquid;->dotNode:Landroid/graphics/RenderNode;

    invoke-virtual {p2}, Landroid/graphics/RenderNode;->endRecording()V

    .line 252
    throw p1
.end method

.method private static setSpots(Landroid/graphics/RuntimeShader;DF)V
    .registers 15

    .line 235
    const-wide v0, 0x3fdccccccccccccdL    # 0.45

    mul-double/2addr v0, p1

    .line 236
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    const-wide v2, 0x3fd5c28f5c28f5c3L    # 0.34

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    double-to-float v6, v0

    float-to-double v0, p3

    const-wide v4, 0x3fd7ae147ae147aeL    # 0.37

    mul-double/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    const-wide v7, 0x3fc3333333333333L    # 0.15

    mul-double/2addr v4, v7

    const-wide v9, 0x3fd3333333333333L    # 0.3

    add-double/2addr v4, v9

    mul-double/2addr v4, v0

    double-to-float p3, v4

    const-wide v4, 0x3fd3d70a3d70a3d7L    # 0.31

    mul-double/2addr v4, p1

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    add-double/2addr v4, v9

    .line 237
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    const-wide v9, 0x3fd70a3d70a3d70aL    # 0.36

    mul-double/2addr v4, v9

    add-double/2addr v4, v2

    double-to-float v2, v4

    const-wide v3, 0x3fda3d70a3d70a3dL    # 0.41

    mul-double/2addr p1, v3

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    add-double/2addr p1, v3

    .line 238
    invoke-static {p1, p2}, Ljava/lang/Math;->sin(D)D

    move-result-wide p1

    mul-double/2addr p1, v7

    const-wide v3, 0x3fe6b851eb851eb8L    # 0.71

    add-double/2addr p1, v3

    mul-double/2addr v0, p1

    double-to-float v9, v0

    .line 235
    const-string v5, "uSpots"

    move-object v4, p0

    move v7, p3

    move v8, v2

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    .line 239
    return-void
.end method


# virtual methods
.method draw(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/ui/graphics/AndroidCanvas;Landroid/graphics/Canvas;FFLradiant/BeatMotion;FZZZ)V
    .registers 22

    .line 168
    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x42300000    # 44.0f

    div-float v10, v0, v1

    .line 169
    const/high16 v0, 0x3f000000    # 0.5f

    if-eqz p8, :cond_15

    div-float v1, p4, v10

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    goto :goto_1b

    :cond_15
    mul-float v1, p4, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    :goto_1b
    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 170
    if-eqz p8, :cond_2b

    div-float v0, p5, v10

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    goto :goto_31

    :cond_2b
    mul-float v0, v0, p5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    :goto_31
    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 171
    iget-object v0, p0, Lradiant/BeatLiquid;->scene:Lradiant/BeatScene;

    iget-object v1, p0, Lradiant/BeatLiquid;->node:Landroid/graphics/RenderNode;

    move v4, p4

    move/from16 v7, p7

    move v2, v5

    move v3, v6

    move/from16 v5, p5

    move-object/from16 v6, p6

    invoke-virtual/range {v0 .. v7}, Lradiant/BeatScene;->render(Landroid/graphics/RenderNode;IIFFLradiant/BeatMotion;F)Z

    move-result v0

    move v5, v2

    move v6, v3

    if-nez v0, :cond_5c

    .line 172
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object/from16 v8, p6

    move/from16 v9, p7

    move v7, v6

    move v6, v5

    move/from16 v5, p5

    invoke-direct/range {v0 .. v9}, Lradiant/BeatLiquid;->bend(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/ui/graphics/AndroidCanvas;Landroid/graphics/Canvas;FFIILradiant/BeatMotion;F)V

    move v5, v6

    move v6, v7

    .line 174
    :cond_5c
    if-eqz p8, :cond_6e

    .line 175
    move-object v0, p0

    move-object v1, p3

    move v2, p4

    move/from16 v3, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p9

    move v4, v10

    invoke-direct/range {v0 .. v9}, Lradiant/BeatLiquid;->drawDots(Landroid/graphics/Canvas;FFFIILradiant/BeatMotion;FZ)V

    .line 176
    return-void

    .line 178
    :cond_6e
    move v4, v10

    if-eqz p10, :cond_7e

    .line 179
    move-object v0, p0

    move-object v1, p3

    move v2, p4

    move/from16 v3, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lradiant/BeatLiquid;->drawAccent(Landroid/graphics/Canvas;FFFIILradiant/BeatMotion;F)V

    .line 180
    return-void

    .line 182
    :cond_7e
    move v7, v6

    move v6, v5

    move/from16 v5, p5

    invoke-virtual {p3}, Landroid/graphics/Canvas;->save()I

    .line 183
    int-to-float p1, v6

    int-to-float p2, v7

    invoke-static {p3, p1, p2, p4, v5}, Lradiant/BeatScene;->stretch(Landroid/graphics/Canvas;FFFF)V

    .line 184
    iget-object p1, p0, Lradiant/BeatLiquid;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p3, p1}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 185
    invoke-virtual {p3}, Landroid/graphics/Canvas;->restore()V

    .line 186
    return-void
.end method
