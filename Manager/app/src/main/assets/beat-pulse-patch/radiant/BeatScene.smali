.class final Lradiant/BeatScene;
.super Ljava/lang/Object;
.source "BeatScene.java"


# static fields
.field private static final BLUR:F = 0.155f

.field private static final FADE_NS:J = 0x35a4e900L

.field private static final GRADE:Ljava/lang/String; = "uniform shader content;\nuniform float2 uSize;\nuniform float uLight;\nuniform float3 uMean;\nuniform float3 uLook;\nuniform float2 uMany;\nuniform float2 uLevel;\nuniform float3 uDepth;\nhalf4 main(float2 p) {\n  float tall = uSize.y / uSize.x;\n  float2 q = p / uSize.x;\n  float3 col = mix(content.eval(p).rgb, uMean, 0.10);\n  float3 luma = float3(0.299, 0.587, 0.114);\n  float grey = dot(col, luma);\n  float least = min(col.r, min(col.g, col.b));\n  float hue = max(col.r, max(col.g, col.b)) - least;\n  float vivid = smoothstep(0.05, 0.22, hue);\n  float calm = 1.0 - (1.0 - 0.57 * uLook.x) * (1.0 - 0.88 * uLook.y);\n  float full = 3.0 / (1.0 + 3.0 * uMany.y * hue);\n  float rich = min(mix(mix(mix(1.6, 2.6, vivid), 1.0, calm), full, uMany.x), max(1.0 - uMany.x, 0.97 * grey / max(grey - least, 0.001)));\n  float3 strong = max(mix(float3(grey), col, rich), 0.0);\n  float3 plain = max(grey * mix(float3(1.0), uMean / max(dot(uMean, luma), 0.02), uDepth.x), 0.0);\n  col = mix(plain, strong, mix(max(vivid, smoothstep(0.02, 0.30, hue)), 1.0, uMany.x));\n  vivid *= 1.0 - uMany.x;\n  float lit = max(col.r, max(col.g, col.b));\n  float3 lift = 0.048 + 0.037 * uMean / max(max(uMean.r, max(uMean.g, uMean.b)), 0.02);\n  lift *= 1.0 + 1.07 * uLook.z;\n  col = col * mix(0.56, 0.73, vivid) * (1.0 + 0.47 * uLook.x + 0.84 * uLook.y) + lift * (1.0 - smoothstep(0.0, 0.75, lit));\n  float top = max(col.r, max(col.g, col.b));\n  float knee = mix(0.50, 0.66, vivid);\n  float room = mix(0.16, 0.19, vivid);\n  float over = max(0.0, top - knee) / room;\n  col *= (min(top, knee) + room * over / (1.0 + over)) / max(top, 0.001);\n  float at = dot(col, luma) / uDepth.z;\n  col *= at < 1.0 ? pow(max(at, 0.12), uDepth.y) : 1.0 + 0.6 * uDepth.y * (1.0 - exp(1.0 - at));\n  float2 da = q - float2(0.58, tall * 0.27);\n  float beat = uLight * (mix(1.0, 0.45, q.y / tall) + 0.75 * exp(-dot(da, da) * 3.0));\n  col = col * (1.0 + 0.05 * beat) + 0.018 * beat * (0.5 + 0.5 * uMean / max(max(uMean.r, max(uMean.g, uMean.b)), 0.02));\n  float foot = mix(0.52, 0.40, vivid) * (1.0 - 0.32 * uLook.x) * (1.0 - 0.81 * uLook.y);\n  col *= uLevel.x * (1.0 - uLevel.y * foot * smoothstep(0.42, 1.05, q.y / tall));\n  col += (fract(52.9829189 * fract(dot(p, float2(0.06711056, 0.00583715)))) - 0.5) / 255.0;\n  return half4(half3(clamp(col, 0.0, 1.0)), 1.0);\n}\n"

.field private static final SCALE:F = 0.125f

.field private static final SCENE:Ljava/lang/String; = "uniform shader before;\nuniform shader now;\nuniform float uFade;\nuniform float2 uSize;\nuniform float uFlow;\nuniform float uLow;\nuniform float uVoice;\nuniform float uEnergy;\nuniform float uSway;\nuniform float uBeat;\nfloat2 turned(float2 v, float angle) {\n  float c = cos(angle);\n  float n = sin(angle);\n  return float2(c * v.x - n * v.y, n * v.x + c * v.y);\n}\nfloat3 cover(float2 u) {\n  float2 at = clamp(u, 0.0, 1.0) * 127.0 + 0.5;\n  return mix(before.eval(at).rgb, now.eval(at).rgb, uFade);\n}\nfloat2 stirred(float2 s, float2 mid, float amount) {\n  float2 d = s - mid;\n  float near = max(0.0, 1.0 - length(d));\n  return mid + turned(d, amount * near * near);\n}\nfloat3 copy(float3 under, float2 from, float size, float angle) {\n  float2 v = turned(from, angle) / size;\n  return mix(cover(v + 0.5), under, smoothstep(0.34, 0.5, max(abs(v.x), abs(v.y))));\n}\nhalf4 main(float2 p) {\n  float tall = uSize.y / uSize.x;\n  float2 q = p / uSize.x;\n  float2 mid = float2(0.5, tall * 0.5);\n  float2 da = q - float2(0.58, tall * 0.27);\n  float2 db = q - float2(0.40, tall * 0.70);\n  float wa = 0.50 * uLow + 0.55 * uBeat + 0.10 * uVoice;\n  float wb = 0.45 * uVoice + 0.45 * uBeat + 0.15 * uLow;\n  float2 s = q - 0.13 * (da * exp(-dot(da, da) * 2.4) * wa + db * exp(-dot(db, db) * 2.4) * wb);\n  float amp = 0.02 + 0.01 * uEnergy;\n  s += amp * float2(sin(q.y * 3.1 + uFlow * 0.9), cos(q.x * 3.7 - uFlow * 0.8));\n  s = stirred(s, float2(0.5 + 0.03 * sin(uFlow * 0.22), tall * (0.32 + 0.012 * cos(uFlow * 0.18))), 2.5);\n  s = stirred(s, float2(0.5 - 0.03 * sin(uFlow * 0.16 + 1.0), tall * (0.72 + 0.012 * sin(uFlow * 0.20))), -2.0);\n  s = mid + turned(s - mid, 0.055 * uSway);\n  float bass = 0.45 * uLow + 0.60 * uBeat;\n  float tune = 0.45 * uVoice + 0.50 * uBeat;\n  float2 u = turned(s - mid, 0.6 + uFlow * 0.18) / (5.7 * (1.0 + 0.02 * bass)) + 0.5;\n  float3 col = cover(1.0 - abs(mod(u, 2.0) - 1.0));\n  col = copy(col, s - float2(0.36, tall * 0.36), 3.8 * (1.0 + 0.03 * tune), 2.2 - uFlow * 0.26);\n  float o = uFlow * 0.20 + 2.0;\n  col = copy(col, s - float2(0.5 + 0.17 * cos(o), tall * (0.5 + 0.12 * sin(o))), 3.0 * (1.0 + 0.04 * bass), 4.0 - uFlow * 0.22);\n  o = uFlow * 0.26 + 5.0;\n  col = copy(col, s - float2(0.55 + 0.17 * cos(o), tall * (0.52 + 0.144 * sin(o))), 2.0 * (1.0 + 0.025 * (bass + tune)), 1.0 + uFlow * 0.24);\n  return half4(half3(col), 1.0);\n}\n"

.field public static volatile shade:[F


# instance fields
.field private cover:Landroid/graphics/Bitmap;

.field private final grade:Landroid/graphics/RuntimeShader;

.field private look:Lradiant/BeatLook;

.field private lookBefore:Lradiant/BeatLook;

.field private now:Landroid/graphics/BitmapShader;

.field private final paint:Landroid/graphics/Paint;

.field private final scene:Landroid/graphics/RuntimeShader;

.field private since:J

.field private final small:Landroid/graphics/RenderNode;


# direct methods
.method constructor <init>()V
    .registers 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 150
    new-instance v0, Landroid/graphics/RuntimeShader;

    const-string v1, "uniform shader before;\nuniform shader now;\nuniform float uFade;\nuniform float2 uSize;\nuniform float uFlow;\nuniform float uLow;\nuniform float uVoice;\nuniform float uEnergy;\nuniform float uSway;\nuniform float uBeat;\nfloat2 turned(float2 v, float angle) {\n  float c = cos(angle);\n  float n = sin(angle);\n  return float2(c * v.x - n * v.y, n * v.x + c * v.y);\n}\nfloat3 cover(float2 u) {\n  float2 at = clamp(u, 0.0, 1.0) * 127.0 + 0.5;\n  return mix(before.eval(at).rgb, now.eval(at).rgb, uFade);\n}\nfloat2 stirred(float2 s, float2 mid, float amount) {\n  float2 d = s - mid;\n  float near = max(0.0, 1.0 - length(d));\n  return mid + turned(d, amount * near * near);\n}\nfloat3 copy(float3 under, float2 from, float size, float angle) {\n  float2 v = turned(from, angle) / size;\n  return mix(cover(v + 0.5), under, smoothstep(0.34, 0.5, max(abs(v.x), abs(v.y))));\n}\nhalf4 main(float2 p) {\n  float tall = uSize.y / uSize.x;\n  float2 q = p / uSize.x;\n  float2 mid = float2(0.5, tall * 0.5);\n  float2 da = q - float2(0.58, tall * 0.27);\n  float2 db = q - float2(0.40, tall * 0.70);\n  float wa = 0.50 * uLow + 0.55 * uBeat + 0.10 * uVoice;\n  float wb = 0.45 * uVoice + 0.45 * uBeat + 0.15 * uLow;\n  float2 s = q - 0.13 * (da * exp(-dot(da, da) * 2.4) * wa + db * exp(-dot(db, db) * 2.4) * wb);\n  float amp = 0.02 + 0.01 * uEnergy;\n  s += amp * float2(sin(q.y * 3.1 + uFlow * 0.9), cos(q.x * 3.7 - uFlow * 0.8));\n  s = stirred(s, float2(0.5 + 0.03 * sin(uFlow * 0.22), tall * (0.32 + 0.012 * cos(uFlow * 0.18))), 2.5);\n  s = stirred(s, float2(0.5 - 0.03 * sin(uFlow * 0.16 + 1.0), tall * (0.72 + 0.012 * sin(uFlow * 0.20))), -2.0);\n  s = mid + turned(s - mid, 0.055 * uSway);\n  float bass = 0.45 * uLow + 0.60 * uBeat;\n  float tune = 0.45 * uVoice + 0.50 * uBeat;\n  float2 u = turned(s - mid, 0.6 + uFlow * 0.18) / (5.7 * (1.0 + 0.02 * bass)) + 0.5;\n  float3 col = cover(1.0 - abs(mod(u, 2.0) - 1.0));\n  col = copy(col, s - float2(0.36, tall * 0.36), 3.8 * (1.0 + 0.03 * tune), 2.2 - uFlow * 0.26);\n  float o = uFlow * 0.20 + 2.0;\n  col = copy(col, s - float2(0.5 + 0.17 * cos(o), tall * (0.5 + 0.12 * sin(o))), 3.0 * (1.0 + 0.04 * bass), 4.0 - uFlow * 0.22);\n  o = uFlow * 0.26 + 5.0;\n  col = copy(col, s - float2(0.55 + 0.17 * cos(o), tall * (0.52 + 0.144 * sin(o))), 2.0 * (1.0 + 0.025 * (bass + tune)), 1.0 + uFlow * 0.24);\n  return half4(half3(col), 1.0);\n}\n"

    invoke-direct {v0, v1}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lradiant/BeatScene;->scene:Landroid/graphics/RuntimeShader;

    .line 151
    new-instance v0, Landroid/graphics/RuntimeShader;

    const-string v1, "uniform shader content;\nuniform float2 uSize;\nuniform float uLight;\nuniform float3 uMean;\nuniform float3 uLook;\nuniform float2 uMany;\nuniform float2 uLevel;\nuniform float3 uDepth;\nhalf4 main(float2 p) {\n  float tall = uSize.y / uSize.x;\n  float2 q = p / uSize.x;\n  float3 col = mix(content.eval(p).rgb, uMean, 0.10);\n  float3 luma = float3(0.299, 0.587, 0.114);\n  float grey = dot(col, luma);\n  float least = min(col.r, min(col.g, col.b));\n  float hue = max(col.r, max(col.g, col.b)) - least;\n  float vivid = smoothstep(0.05, 0.22, hue);\n  float calm = 1.0 - (1.0 - 0.57 * uLook.x) * (1.0 - 0.88 * uLook.y);\n  float full = 3.0 / (1.0 + 3.0 * uMany.y * hue);\n  float rich = min(mix(mix(mix(1.6, 2.6, vivid), 1.0, calm), full, uMany.x), max(1.0 - uMany.x, 0.97 * grey / max(grey - least, 0.001)));\n  float3 strong = max(mix(float3(grey), col, rich), 0.0);\n  float3 plain = max(grey * mix(float3(1.0), uMean / max(dot(uMean, luma), 0.02), uDepth.x), 0.0);\n  col = mix(plain, strong, mix(max(vivid, smoothstep(0.02, 0.30, hue)), 1.0, uMany.x));\n  vivid *= 1.0 - uMany.x;\n  float lit = max(col.r, max(col.g, col.b));\n  float3 lift = 0.048 + 0.037 * uMean / max(max(uMean.r, max(uMean.g, uMean.b)), 0.02);\n  lift *= 1.0 + 1.07 * uLook.z;\n  col = col * mix(0.56, 0.73, vivid) * (1.0 + 0.47 * uLook.x + 0.84 * uLook.y) + lift * (1.0 - smoothstep(0.0, 0.75, lit));\n  float top = max(col.r, max(col.g, col.b));\n  float knee = mix(0.50, 0.66, vivid);\n  float room = mix(0.16, 0.19, vivid);\n  float over = max(0.0, top - knee) / room;\n  col *= (min(top, knee) + room * over / (1.0 + over)) / max(top, 0.001);\n  float at = dot(col, luma) / uDepth.z;\n  col *= at < 1.0 ? pow(max(at, 0.12), uDepth.y) : 1.0 + 0.6 * uDepth.y * (1.0 - exp(1.0 - at));\n  float2 da = q - float2(0.58, tall * 0.27);\n  float beat = uLight * (mix(1.0, 0.45, q.y / tall) + 0.75 * exp(-dot(da, da) * 3.0));\n  col = col * (1.0 + 0.05 * beat) + 0.018 * beat * (0.5 + 0.5 * uMean / max(max(uMean.r, max(uMean.g, uMean.b)), 0.02));\n  float foot = mix(0.52, 0.40, vivid) * (1.0 - 0.32 * uLook.x) * (1.0 - 0.81 * uLook.y);\n  col *= uLevel.x * (1.0 - uLevel.y * foot * smoothstep(0.42, 1.05, q.y / tall));\n  col += (fract(52.9829189 * fract(dot(p, float2(0.06711056, 0.00583715)))) - 0.5) / 255.0;\n  return half4(half3(clamp(col, 0.0, 1.0)), 1.0);\n}\n"

    invoke-direct {v0, v1}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lradiant/BeatScene;->grade:Landroid/graphics/RuntimeShader;

    .line 152
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "BeatScene"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lradiant/BeatScene;->small:Landroid/graphics/RenderNode;

    .line 153
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lradiant/BeatScene;->paint:Landroid/graphics/Paint;

    .line 157
    invoke-static {}, Lradiant/BeatLook;->none()Lradiant/BeatLook;

    move-result-object v0

    iput-object v0, p0, Lradiant/BeatScene;->look:Lradiant/BeatLook;

    .line 158
    iget-object v0, p0, Lradiant/BeatScene;->look:Lradiant/BeatLook;

    iput-object v0, p0, Lradiant/BeatScene;->lookBefore:Lradiant/BeatLook;

    return-void
.end method

.method private static lookOf(Landroid/graphics/Bitmap;)Lradiant/BeatLook;
    .registers 9

    .line 161
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 162
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 163
    mul-int v0, v3, v7

    new-array v1, v0, [I

    .line 164
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move v6, v3

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 165
    invoke-static {v1}, Lradiant/BeatLook;->of([I)Lradiant/BeatLook;

    move-result-object p0

    return-object p0
.end method

.method static stretch(Landroid/graphics/Canvas;FFFF)V
    .registers 8

    .line 170
    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v0, v1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v0, v2

    .line 171
    div-float/2addr p3, p1

    mul-float/2addr p3, v0

    div-float/2addr p4, p2

    mul-float/2addr p4, v0

    invoke-virtual {p0, p3, p4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 172
    div-float p3, v2, v0

    sub-float/2addr p3, v2

    mul-float/2addr p1, p3

    div-float/2addr p1, v1

    mul-float/2addr p2, p3

    div-float/2addr p2, v1

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 173
    return-void
.end method


# virtual methods
.method render(Landroid/graphics/RenderNode;IIFFLradiant/BeatMotion;F)Z
    .registers 32

    .line 177
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v0, p2

    move/from16 v3, p3

    move-object/from16 v4, p6

    sget-object v5, Lradiant/BeatCover;->current:Landroid/graphics/Bitmap;

    .line 178
    const/4 v6, 0x0

    if-nez v5, :cond_10

    return v6

    .line 179
    :cond_10
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    .line 180
    iget-object v9, v1, Lradiant/BeatScene;->cover:Landroid/graphics/Bitmap;

    const/4 v10, 0x2

    if-eq v5, v9, :cond_56

    .line 181
    new-instance v9, Landroid/graphics/BitmapShader;

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v9, v5, v11, v12}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 182
    invoke-virtual {v9, v10}, Landroid/graphics/BitmapShader;->setFilterMode(I)V

    .line 183
    iget-object v11, v1, Lradiant/BeatScene;->now:Landroid/graphics/BitmapShader;

    if-nez v11, :cond_2f

    const-wide/32 v11, 0x35a4e900

    sub-long v11, v7, v11

    goto :goto_30

    :cond_2f
    move-wide v11, v7

    :goto_30
    iput-wide v11, v1, Lradiant/BeatScene;->since:J

    .line 184
    iget-object v11, v1, Lradiant/BeatScene;->scene:Landroid/graphics/RuntimeShader;

    iget-object v12, v1, Lradiant/BeatScene;->now:Landroid/graphics/BitmapShader;

    if-nez v12, :cond_3a

    move-object v12, v9

    goto :goto_3c

    :cond_3a
    iget-object v12, v1, Lradiant/BeatScene;->now:Landroid/graphics/BitmapShader;

    :goto_3c
    const-string v13, "before"

    invoke-virtual {v11, v13, v12}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    .line 185
    iget-object v11, v1, Lradiant/BeatScene;->scene:Landroid/graphics/RuntimeShader;

    const-string v12, "now"

    invoke-virtual {v11, v12, v9}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    .line 186
    iput-object v9, v1, Lradiant/BeatScene;->now:Landroid/graphics/BitmapShader;

    .line 187
    iput-object v5, v1, Lradiant/BeatScene;->cover:Landroid/graphics/Bitmap;

    .line 188
    iget-object v9, v1, Lradiant/BeatScene;->look:Lradiant/BeatLook;

    iput-object v9, v1, Lradiant/BeatScene;->lookBefore:Lradiant/BeatLook;

    .line 189
    invoke-static {v5}, Lradiant/BeatScene;->lookOf(Landroid/graphics/Bitmap;)Lradiant/BeatLook;

    move-result-object v5

    iput-object v5, v1, Lradiant/BeatScene;->look:Lradiant/BeatLook;

    .line 191
    :cond_56
    iget-wide v11, v1, Lradiant/BeatScene;->since:J

    sub-long/2addr v7, v11

    long-to-float v5, v7

    const v7, 0x4e5693a4    # 9.0E8f

    div-float/2addr v5, v7

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 192
    iget v8, v4, Lradiant/BeatMotion;->low:F

    mul-float v8, v8, p7

    const v9, 0x3fcccccd    # 1.6f

    invoke-static {v9, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 193
    iget v11, v4, Lradiant/BeatMotion;->voice:F

    mul-float v11, v11, p7

    invoke-static {v9, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 195
    const/high16 v12, 0x3e000000    # 0.125f

    mul-float v13, p4, v12

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    const/4 v14, 0x1

    invoke-static {v14, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 196
    mul-float v12, v12, p5

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v14, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 197
    mul-float v15, v5, v5

    const/high16 v16, 0x40000000    # 2.0f

    mul-float v5, v5, v16

    const/high16 v16, 0x40400000    # 3.0f

    sub-float v16, v16, v5

    mul-float v15, v15, v16

    .line 198
    iget-object v5, v1, Lradiant/BeatScene;->scene:Landroid/graphics/RuntimeShader;

    move/from16 v16, v10

    const-string v10, "uFade"

    invoke-virtual {v5, v10, v15}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 199
    iget-object v5, v1, Lradiant/BeatScene;->lookBefore:Lradiant/BeatLook;

    iget-object v10, v1, Lradiant/BeatScene;->look:Lradiant/BeatLook;

    invoke-virtual {v5, v10, v15}, Lradiant/BeatLook;->towards(Lradiant/BeatLook;F)Lradiant/BeatLook;

    move-result-object v5

    .line 200
    iget-object v10, v1, Lradiant/BeatScene;->scene:Landroid/graphics/RuntimeShader;

    int-to-float v15, v13

    move/from16 p4, v14

    int-to-float v14, v12

    const-string v7, "uSize"

    invoke-virtual {v10, v7, v15, v14}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 201
    iget-object v10, v1, Lradiant/BeatScene;->scene:Landroid/graphics/RuntimeShader;

    const-string v6, "uFlow"

    iget v9, v4, Lradiant/BeatMotion;->flow:F

    invoke-virtual {v10, v6, v9}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 202
    iget-object v6, v1, Lradiant/BeatScene;->scene:Landroid/graphics/RuntimeShader;

    const-string v9, "uLow"

    invoke-virtual {v6, v9, v8}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 203
    iget-object v6, v1, Lradiant/BeatScene;->scene:Landroid/graphics/RuntimeShader;

    const-string v8, "uVoice"

    invoke-virtual {v6, v8, v11}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 204
    iget-object v6, v1, Lradiant/BeatScene;->scene:Landroid/graphics/RuntimeShader;

    iget v8, v4, Lradiant/BeatMotion;->energy:F

    mul-float v8, v8, p7

    const v9, 0x3fcccccd    # 1.6f

    invoke-static {v9, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const-string v10, "uEnergy"

    invoke-virtual {v6, v10, v8}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 205
    iget-object v6, v1, Lradiant/BeatScene;->scene:Landroid/graphics/RuntimeShader;

    const-string v8, "uSway"

    iget v10, v4, Lradiant/BeatMotion;->sway:F

    invoke-virtual {v6, v8, v10}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 206
    iget v4, v4, Lradiant/BeatMotion;->light:F

    mul-float v4, v4, p7

    invoke-static {v9, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 207
    iget-object v6, v1, Lradiant/BeatScene;->scene:Landroid/graphics/RuntimeShader;

    const-string v8, "uBeat"

    invoke-virtual {v6, v8, v4}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 208
    iget-object v6, v1, Lradiant/BeatScene;->paint:Landroid/graphics/Paint;

    iget-object v8, v1, Lradiant/BeatScene;->scene:Landroid/graphics/RuntimeShader;

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 209
    iget-object v6, v1, Lradiant/BeatScene;->small:Landroid/graphics/RenderNode;

    const/4 v8, 0x0

    invoke-virtual {v6, v8, v8, v13, v12}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 210
    iget-object v6, v1, Lradiant/BeatScene;->small:Landroid/graphics/RenderNode;

    invoke-virtual {v6}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v17

    .line 212
    :try_start_10a
    iget-object v6, v1, Lradiant/BeatScene;->paint:Landroid/graphics/Paint;

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v22, v6

    move/from16 v21, v14

    move/from16 v20, v15

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/RecordingCanvas;->drawRect(FFFFLandroid/graphics/Paint;)V
    :try_end_119
    .catchall {:try_start_10a .. :try_end_119} :catchall_1c3

    move/from16 v6, v20

    move/from16 v8, v21

    .line 214
    iget-object v9, v1, Lradiant/BeatScene;->small:Landroid/graphics/RenderNode;

    invoke-virtual {v9}, Landroid/graphics/RenderNode;->endRecording()V

    .line 215
    nop

    .line 217
    invoke-static {v13, v12}, Ljava/lang/Math;->min(II)I

    move-result v9

    int-to-float v9, v9

    const v10, 0x3e1eb852    # 0.155f

    mul-float/2addr v9, v10

    iget v10, v5, Lradiant/BeatLook;->blur:F

    mul-float/2addr v9, v10

    const/high16 v10, 0x3f000000    # 0.5f

    sub-float/2addr v9, v10

    const v10, 0x3f13cd36

    div-float/2addr v9, v10

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v10, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 218
    iget-object v10, v1, Lradiant/BeatScene;->small:Landroid/graphics/RenderNode;

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v9, v9, v11}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v9

    invoke-virtual {v10, v9}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 220
    const/4 v9, 0x0

    invoke-virtual {v2, v9, v9, v0, v3}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 221
    invoke-virtual {v2}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v9

    .line 223
    int-to-float v0, v0

    int-to-float v3, v3

    :try_start_151
    invoke-static {v9, v6, v8, v0, v3}, Lradiant/BeatScene;->stretch(Landroid/graphics/Canvas;FFFF)V

    .line 224
    iget-object v6, v1, Lradiant/BeatScene;->small:Landroid/graphics/RenderNode;

    invoke-virtual {v9, v6}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_159
    .catchall {:try_start_151 .. :try_end_159} :catchall_1be

    .line 226
    invoke-virtual {v2}, Landroid/graphics/RenderNode;->endRecording()V

    .line 227
    nop

    .line 228
    iget-object v6, v1, Lradiant/BeatScene;->grade:Landroid/graphics/RuntimeShader;

    iget-object v8, v5, Lradiant/BeatLook;->mean:[F

    const/16 v23, 0x0

    aget v8, v8, v23

    iget-object v9, v5, Lradiant/BeatLook;->mean:[F

    aget v9, v9, p4

    iget-object v10, v5, Lradiant/BeatLook;->mean:[F

    aget v10, v10, v16

    const-string v11, "uMean"

    invoke-virtual {v6, v11, v8, v9, v10}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFF)V

    .line 229
    iget-object v6, v1, Lradiant/BeatScene;->grade:Landroid/graphics/RuntimeShader;

    iget v8, v5, Lradiant/BeatLook;->light:F

    iget v9, v5, Lradiant/BeatLook;->one:F

    iget v10, v5, Lradiant/BeatLook;->dark:F

    const-string v11, "uLook"

    invoke-virtual {v6, v11, v8, v9, v10}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFF)V

    .line 230
    iget-object v6, v1, Lradiant/BeatScene;->grade:Landroid/graphics/RuntimeShader;

    iget v8, v5, Lradiant/BeatLook;->many:F

    iget v9, v5, Lradiant/BeatLook;->ceiling:F

    const-string v10, "uMany"

    invoke-virtual {v6, v10, v8, v9}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 231
    iget-object v6, v5, Lradiant/BeatLook;->shade:[F

    sput-object v6, Lradiant/BeatScene;->shade:[F

    .line 232
    iget-object v6, v1, Lradiant/BeatScene;->grade:Landroid/graphics/RuntimeShader;

    iget v8, v5, Lradiant/BeatLook;->lean:F

    iget v9, v5, Lradiant/BeatLook;->deep:F

    iget v10, v5, Lradiant/BeatLook;->pivot:F

    const-string v11, "uDepth"

    invoke-virtual {v6, v11, v8, v9, v10}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFF)V

    .line 233
    iget-object v6, v1, Lradiant/BeatScene;->grade:Landroid/graphics/RuntimeShader;

    iget v8, v5, Lradiant/BeatLook;->gain:F

    iget v5, v5, Lradiant/BeatLook;->foot:F

    const-string v9, "uLevel"

    invoke-virtual {v6, v9, v8, v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 234
    iget-object v5, v1, Lradiant/BeatScene;->grade:Landroid/graphics/RuntimeShader;

    invoke-virtual {v5, v7, v0, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 235
    iget-object v0, v1, Lradiant/BeatScene;->grade:Landroid/graphics/RuntimeShader;

    const-string v3, "uLight"

    invoke-virtual {v0, v3, v4}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 236
    iget-object v0, v1, Lradiant/BeatScene;->grade:Landroid/graphics/RuntimeShader;

    const-string v3, "content"

    invoke-static {v0, v3}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 237
    return p4

    .line 226
    :catchall_1be
    move-exception v0

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->endRecording()V

    .line 227
    throw v0

    .line 214
    :catchall_1c3
    move-exception v0

    iget-object v2, v1, Lradiant/BeatScene;->small:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->endRecording()V

    .line 215
    throw v0
.end method
