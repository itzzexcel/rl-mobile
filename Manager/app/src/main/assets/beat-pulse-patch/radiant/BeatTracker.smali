.class final Lradiant/BeatTracker;
.super Ljava/lang/Object;
.source "BeatTracker.java"


# static fields
.field private static final DEFAULT_PERIOD_SEC:D = 0.5

.field private static final DRIFT_COST:D = 40.0

.field private static final DRIFT_STEPS:I = 0x8

.field private static final DRUMS_KICK_REFERENCE:F = 0.3f

.field static final FUTURE:I = 0x82

.field private static final JUMP_COST:F = 1.6f

.field private static final MAX_PERIOD_SEC:D = 0.8

.field static final MIN_ACCENT_GAP_SEC:D = 0.36

.field private static final MIN_ENERGY_REFERENCE:F = 0.01f

.field private static final MIN_KICK_REFERENCE:F = 0.05f

.field private static final MIN_PERIOD_SEC:D = 0.4

.field private static final MIN_VISIBLE_HIT:F = 0.25f

.field private static final OFFBEAT_GAP:F = 0.7f

.field private static final OFFBEAT_MIN_HIT:F = 0.55f

.field private static final OFFBEAT_STRENGTH:F = 0.85f

.field static final PAST:I = 0x15e

.field private static final RIPPLE:F = 0.08f

.field private static final SONG_MEMORY_SEC:D = 60.0

.field private static final TEMPOS:I = 0x40

.field private static final TEMPO_REACH:I = 0x82

.field private static final TEMPO_STEP:I = 0x14

.field private static final TEMPO_WEIGHT:F = 0.45f

.field private static final WINDOW:I = 0x1e0


# instance fields
.field accentCount:I

.field final accentFrame:[D

.field final accentPeriod:[F

.field final accentStrength:[F

.field private final accents:[F

.field bassReference:F

.field private final basses:[F

.field private beatCount:I

.field private final beats:[I

.field private final best:[I

.field private final cameFrom:[B

.field private final driftCost:[F

.field private final energies:[F

.field private energyReference:F

.field private final fps:D

.field private final gaps:[D

.field private hitReference:F

.field private final hits:[F

.field kickReference:F

.field private final kicks:[F

.field private lastEnd:I

.field private length:I

.field private final onsets:[F

.field private final periods:[F

.field private final rises:[F

.field private final scores:[F

.field private final similarity:[F

.field songEnergy:F

.field private songHit:F

.field private songKick:F

.field private songRise:F

.field private final source:Lradiant/BeatFeatures;

.field private final tempoScores:[F

.field voiceReference:F

.field private final voices:[F


# direct methods
.method constructor <init>(Lradiant/BeatFeatures;)V
    .registers 11

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const/16 v0, 0x1e0

    new-array v1, v0, [D

    iput-object v1, p0, Lradiant/BeatTracker;->accentFrame:[D

    .line 46
    new-array v1, v0, [F

    iput-object v1, p0, Lradiant/BeatTracker;->accentStrength:[F

    .line 47
    new-array v1, v0, [F

    iput-object v1, p0, Lradiant/BeatTracker;->accentPeriod:[F

    .line 49
    const v1, 0x3c23d70a    # 0.01f

    iput v1, p0, Lradiant/BeatTracker;->bassReference:F

    .line 50
    iput v1, p0, Lradiant/BeatTracker;->voiceReference:F

    .line 51
    const v2, 0x3d4ccccd    # 0.05f

    iput v2, p0, Lradiant/BeatTracker;->kickReference:F

    .line 53
    iput v1, p0, Lradiant/BeatTracker;->songEnergy:F

    .line 62
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Lradiant/BeatTracker;->hitReference:F

    .line 63
    iput v1, p0, Lradiant/BeatTracker;->energyReference:F

    .line 64
    const/16 v1, 0x40

    new-array v2, v1, [D

    iput-object v2, p0, Lradiant/BeatTracker;->gaps:[D

    .line 65
    const/16 v2, 0x9

    new-array v2, v2, [F

    iput-object v2, p0, Lradiant/BeatTracker;->driftCost:[F

    .line 66
    new-array v2, v0, [F

    iput-object v2, p0, Lradiant/BeatTracker;->onsets:[F

    .line 67
    new-array v2, v0, [F

    iput-object v2, p0, Lradiant/BeatTracker;->kicks:[F

    .line 68
    new-array v2, v0, [F

    iput-object v2, p0, Lradiant/BeatTracker;->rises:[F

    .line 69
    new-array v2, v0, [F

    iput-object v2, p0, Lradiant/BeatTracker;->energies:[F

    .line 70
    new-array v2, v0, [F

    iput-object v2, p0, Lradiant/BeatTracker;->basses:[F

    .line 71
    new-array v2, v0, [F

    iput-object v2, p0, Lradiant/BeatTracker;->voices:[F

    .line 72
    new-array v2, v0, [F

    iput-object v2, p0, Lradiant/BeatTracker;->hits:[F

    .line 73
    new-array v2, v0, [F

    iput-object v2, p0, Lradiant/BeatTracker;->accents:[F

    .line 74
    new-array v2, v0, [F

    iput-object v2, p0, Lradiant/BeatTracker;->periods:[F

    .line 75
    const/16 v2, 0x680

    new-array v2, v2, [F

    iput-object v2, p0, Lradiant/BeatTracker;->tempoScores:[F

    .line 77
    const/16 v2, 0x7800

    new-array v3, v2, [F

    iput-object v3, p0, Lradiant/BeatTracker;->scores:[F

    .line 78
    new-array v2, v2, [B

    iput-object v2, p0, Lradiant/BeatTracker;->cameFrom:[B

    .line 79
    new-array v2, v0, [I

    iput-object v2, p0, Lradiant/BeatTracker;->best:[I

    .line 80
    new-array v0, v0, [I

    iput-object v0, p0, Lradiant/BeatTracker;->beats:[I

    .line 84
    iput-object p1, p0, Lradiant/BeatTracker;->source:Lradiant/BeatFeatures;

    .line 85
    iget p1, p1, Lradiant/BeatFeatures;->framesPerSec:F

    float-to-double v2, p1

    iput-wide v2, p0, Lradiant/BeatTracker;->fps:D

    .line 86
    const-wide v2, 0x3fe999999999999aL    # 0.8

    iget-wide v4, p0, Lradiant/BeatTracker;->fps:D

    mul-double/2addr v4, v2

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    mul-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int p1, v2

    add-int/lit8 p1, p1, 0x3

    new-array p1, p1, [F

    iput-object p1, p0, Lradiant/BeatTracker;->similarity:[F

    .line 87
    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    const-wide v4, 0x404f800000000000L    # 63.0

    div-double/2addr v2, v4

    .line 88
    const/4 p1, 0x0

    move v0, p1

    :goto_98
    if-ge v0, v1, :cond_b0

    iget-object v4, p0, Lradiant/BeatTracker;->gaps:[D

    const-wide v5, 0x3fd999999999999aL    # 0.4

    iget-wide v7, p0, Lradiant/BeatTracker;->fps:D

    mul-double/2addr v7, v5

    int-to-double v5, v0

    mul-double/2addr v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v5

    mul-double/2addr v7, v5

    aput-wide v7, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_98

    .line 89
    :cond_b0
    nop

    :goto_b1
    const/16 v0, 0x8

    if-gt p1, v0, :cond_c3

    iget-object v0, p0, Lradiant/BeatTracker;->driftCost:[F

    int-to-double v4, p1

    mul-double/2addr v4, v2

    const-wide/high16 v6, 0x4044000000000000L    # 40.0

    mul-double/2addr v6, v4

    mul-double/2addr v6, v4

    double-to-float v1, v6

    aput v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b1

    .line 90
    :cond_c3
    return-void
.end method

.method private at(D)F
    .registers 10

    .line 189
    double-to-int v0, p1

    iget-object v1, p0, Lradiant/BeatTracker;->similarity:[F

    array-length v1, v1

    add-int/lit8 v1, v1, -0x2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 190
    iget-object v1, p0, Lradiant/BeatTracker;->similarity:[F

    aget v1, v1, v0

    float-to-double v1, v1

    iget-object v3, p0, Lradiant/BeatTracker;->similarity:[F

    add-int/lit8 v4, v0, 0x1

    aget v3, v3, v4

    iget-object v4, p0, Lradiant/BeatTracker;->similarity:[F

    aget v4, v4, v0

    sub-float/2addr v3, v4

    float-to-double v3, v3

    int-to-double v5, v0

    sub-double/2addr p1, v5

    mul-double/2addr v3, p1

    add-double/2addr v1, v3

    double-to-float p1, v1

    return p1
.end method

.method private hitAt(I)F
    .registers 6

    .line 302
    nop

    .line 303
    add-int/lit8 v0, p1, -0x2

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    :goto_9
    iget v2, p0, Lradiant/BeatTracker;->length:I

    add-int/lit8 v2, v2, -0x1

    add-int/lit8 v3, p1, 0x2

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-gt v0, v2, :cond_20

    iget-object v2, p0, Lradiant/BeatTracker;->hits:[F

    aget v2, v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 304
    :cond_20
    return v1
.end method

.method private isFree(I)Z
    .registers 7

    .line 280
    iget-object v0, p0, Lradiant/BeatTracker;->periods:[F

    aget v0, v0, p1

    const v1, 0x3f333333    # 0.7f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 281
    iget v1, p0, Lradiant/BeatTracker;->length:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    add-int v3, p1, v0

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 282
    sub-int/2addr p1, v0

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_19
    if-gt p1, v1, :cond_28

    .line 283
    iget-object v3, p0, Lradiant/BeatTracker;->accents:[F

    aget v3, v3, p1

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_25

    return v0

    .line 282
    :cond_25
    add-int/lit8 p1, p1, 0x1

    goto :goto_19

    .line 285
    :cond_28
    return v2
.end method

.method private isGroove(I)Z
    .registers 7

    .line 290
    iget-object v0, p0, Lradiant/BeatTracker;->hits:[F

    aget v0, v0, p1

    iget v1, p0, Lradiant/BeatTracker;->hitReference:F

    cmpl-float v0, v0, v1

    const/4 v1, 0x1

    if-ltz v0, :cond_c

    return v1

    .line 291
    :cond_c
    const/4 v0, -0x4

    :goto_d
    const/4 v2, 0x4

    if-gt v0, v2, :cond_30

    .line 292
    if-eqz v0, :cond_2d

    int-to-float v2, p1

    int-to-float v3, v0

    iget-object v4, p0, Lradiant/BeatTracker;->periods:[F

    aget v4, v4, p1

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-direct {p0, v2}, Lradiant/BeatTracker;->hitAt(I)F

    move-result v2

    const v3, 0x3f0ccccd    # 0.55f

    iget v4, p0, Lradiant/BeatTracker;->hitReference:F

    mul-float/2addr v4, v3

    cmpl-float v2, v2, v4

    if-ltz v2, :cond_2d

    return v1

    .line 291
    :cond_2d
    add-int/lit8 v0, v0, 0x2

    goto :goto_d

    .line 294
    :cond_30
    const/4 p1, 0x0

    return p1
.end method

.method private measureTempos()V
    .registers 18

    .line 161
    move-object/from16 v0, p0

    iget-object v1, v0, Lradiant/BeatTracker;->gaps:[D

    const/4 v2, 0x0

    aget-wide v3, v1, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v1, v3

    .line 162
    iget-object v3, v0, Lradiant/BeatTracker;->similarity:[F

    array-length v3, v3

    add-int/lit8 v3, v3, -0x2

    .line 163
    move v4, v2

    :goto_12
    mul-int/lit8 v5, v4, 0x14

    iget v6, v0, Lradiant/BeatTracker;->length:I

    add-int/lit8 v6, v6, 0x14

    if-ge v5, v6, :cond_dd

    .line 164
    iget v6, v0, Lradiant/BeatTracker;->length:I

    iget-wide v7, v0, Lradiant/BeatTracker;->fps:D

    double-to-int v7, v7

    sub-int/2addr v6, v7

    add-int/lit16 v7, v5, -0x82

    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 165
    iget v7, v0, Lradiant/BeatTracker;->length:I

    add-int/lit16 v5, v5, 0x82

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 166
    nop

    .line 167
    const/4 v7, 0x0

    move v8, v6

    move v9, v7

    :goto_36
    if-ge v8, v5, :cond_40

    iget-object v10, v0, Lradiant/BeatTracker;->onsets:[F

    aget v10, v10, v8

    add-float/2addr v9, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_36

    .line 168
    :cond_40
    sub-int v8, v5, v6

    int-to-float v8, v8

    div-float/2addr v9, v8

    .line 169
    nop

    .line 170
    const v10, 0x3a83126f    # 0.001f

    move v11, v6

    :goto_49
    if-ge v11, v5, :cond_5a

    iget-object v12, v0, Lradiant/BeatTracker;->onsets:[F

    aget v12, v12, v11

    sub-float/2addr v12, v9

    iget-object v13, v0, Lradiant/BeatTracker;->onsets:[F

    aget v13, v13, v11

    sub-float/2addr v13, v9

    mul-float/2addr v12, v13

    add-float/2addr v10, v12

    add-int/lit8 v11, v11, 0x1

    goto :goto_49

    .line 171
    :cond_5a
    div-float/2addr v10, v8

    .line 173
    move v8, v1

    :goto_5c
    if-gt v8, v3, :cond_8c

    .line 174
    iget v11, v0, Lradiant/BeatTracker;->length:I

    sub-int/2addr v11, v8

    invoke-static {v5, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 175
    nop

    .line 176
    move v12, v6

    move v13, v7

    :goto_68
    if-ge v12, v11, :cond_7b

    iget-object v14, v0, Lradiant/BeatTracker;->onsets:[F

    aget v14, v14, v12

    sub-float/2addr v14, v9

    iget-object v15, v0, Lradiant/BeatTracker;->onsets:[F

    add-int v16, v12, v8

    aget v15, v15, v16

    sub-float/2addr v15, v9

    mul-float/2addr v14, v15

    add-float/2addr v13, v14

    add-int/lit8 v12, v12, 0x1

    goto :goto_68

    .line 177
    :cond_7b
    iget-object v12, v0, Lradiant/BeatTracker;->similarity:[F

    sub-int/2addr v11, v6

    const/16 v14, 0x41

    if-le v11, v14, :cond_86

    int-to-float v11, v11

    div-float/2addr v13, v11

    div-float/2addr v13, v10

    goto :goto_87

    :cond_86
    move v13, v7

    :goto_87
    aput v13, v12, v8

    .line 173
    add-int/lit8 v8, v8, 0x1

    goto :goto_5c

    .line 179
    :cond_8c
    move v5, v2

    :goto_8d
    const/16 v6, 0x40

    if-ge v5, v6, :cond_d9

    .line 180
    iget-object v6, v0, Lradiant/BeatTracker;->gaps:[D

    aget-wide v7, v6, v5

    .line 181
    iget-wide v9, v0, Lradiant/BeatTracker;->fps:D

    div-double v9, v7, v9

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    div-double/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->log(D)D

    move-result-wide v9

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    invoke-static {v11, v12}, Ljava/lang/Math;->log(D)D

    move-result-wide v13

    div-double/2addr v9, v13

    .line 182
    invoke-direct {v0, v7, v8}, Lradiant/BeatTracker;->at(D)F

    move-result v6

    mul-double/2addr v11, v7

    invoke-direct {v0, v11, v12}, Lradiant/BeatTracker;->at(D)F

    move-result v11

    add-float/2addr v6, v11

    float-to-double v11, v6

    const-wide/high16 v13, 0x4010000000000000L    # 4.0

    mul-double/2addr v7, v13

    invoke-direct {v0, v7, v8}, Lradiant/BeatTracker;->at(D)F

    move-result v6

    float-to-double v6, v6

    const-wide v13, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v6, v13

    add-double/2addr v11, v6

    const-wide/high16 v6, -0x4020000000000000L    # -0.5

    mul-double/2addr v6, v9

    mul-double/2addr v6, v9

    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    mul-double/2addr v11, v6

    .line 183
    iget-object v6, v0, Lradiant/BeatTracker;->tempoScores:[F

    mul-int/lit8 v7, v4, 0x40

    add-int/2addr v7, v5

    double-to-float v8, v11

    const v9, 0x3ee66666    # 0.45f

    mul-float/2addr v8, v9

    aput v8, v6, v7

    .line 179
    add-int/lit8 v5, v5, 0x1

    goto :goto_8d

    .line 163
    :cond_d9
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_12

    .line 186
    :cond_dd
    return-void
.end method

.method private peakNear(I)I
    .registers 6

    .line 309
    nop

    .line 310
    add-int/lit8 v0, p1, -0x2

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v1, p1

    :goto_9
    iget v2, p0, Lradiant/BeatTracker;->length:I

    add-int/lit8 v2, v2, -0x1

    add-int/lit8 v3, p1, 0x2

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-gt v0, v2, :cond_25

    .line 311
    iget-object v2, p0, Lradiant/BeatTracker;->hits:[F

    aget v2, v2, v0

    iget-object v3, p0, Lradiant/BeatTracker;->hits:[F

    aget v3, v3, v1

    cmpl-float v2, v2, v3

    if-lez v2, :cond_22

    move v1, v0

    .line 310
    :cond_22
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 313
    :cond_25
    return v1
.end method

.method private placeAccents()V
    .registers 10

    .line 258
    iget-object v0, p0, Lradiant/BeatTracker;->accents:[F

    iget v1, p0, Lradiant/BeatTracker;->length:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Ljava/util/Arrays;->fill([FIIF)V

    .line 259
    nop

    :goto_a
    iget v0, p0, Lradiant/BeatTracker;->beatCount:I

    if-ge v3, v0, :cond_25

    iget-object v0, p0, Lradiant/BeatTracker;->accents:[F

    iget-object v1, p0, Lradiant/BeatTracker;->beats:[I

    aget v1, v1, v3

    iget-object v2, p0, Lradiant/BeatTracker;->beats:[I

    aget v2, v2, v3

    invoke-direct {p0, v2}, Lradiant/BeatTracker;->relativeHit(I)F

    move-result v2

    invoke-static {v2}, Lradiant/BeatTracker;->visibleStrength(F)F

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 262
    :cond_25
    nop

    .line 263
    const/4 v0, -0x1

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    move v2, v0

    .line 265
    :goto_2b
    nop

    .line 266
    const/4 v3, 0x2

    move v5, v0

    move v4, v3

    :goto_2f
    iget v6, p0, Lradiant/BeatTracker;->length:I

    sub-int/2addr v6, v3

    if-ge v4, v6, :cond_82

    .line 267
    iget-object v6, p0, Lradiant/BeatTracker;->hits:[F

    aget v6, v6, v4

    .line 268
    const v7, 0x3f0ccccd    # 0.55f

    iget v8, p0, Lradiant/BeatTracker;->hitReference:F

    mul-float/2addr v8, v7

    cmpg-float v7, v6, v8

    if-ltz v7, :cond_7f

    cmpl-float v7, v6, v1

    if-gtz v7, :cond_7f

    if-nez v7, :cond_4b

    if-gt v4, v2, :cond_4b

    goto :goto_7f

    .line 269
    :cond_4b
    iget-object v7, p0, Lradiant/BeatTracker;->hits:[F

    add-int/lit8 v8, v4, -0x1

    aget v7, v7, v8

    cmpg-float v7, v6, v7

    if-lez v7, :cond_7f

    iget-object v7, p0, Lradiant/BeatTracker;->hits:[F

    add-int/lit8 v8, v4, 0x1

    aget v7, v7, v8

    cmpg-float v7, v6, v7

    if-ltz v7, :cond_7f

    iget-object v7, p0, Lradiant/BeatTracker;->hits:[F

    add-int/lit8 v8, v4, -0x2

    aget v7, v7, v8

    cmpg-float v7, v6, v7

    if-lez v7, :cond_7f

    iget-object v7, p0, Lradiant/BeatTracker;->hits:[F

    add-int/lit8 v8, v4, 0x2

    aget v7, v7, v8

    cmpg-float v7, v6, v7

    if-gez v7, :cond_74

    goto :goto_7f

    .line 270
    :cond_74
    if-ltz v5, :cond_7e

    iget-object v7, p0, Lradiant/BeatTracker;->hits:[F

    aget v7, v7, v5

    cmpl-float v6, v6, v7

    if-lez v6, :cond_7f

    :cond_7e
    move v5, v4

    .line 266
    :cond_7f
    :goto_7f
    add-int/lit8 v4, v4, 0x1

    goto :goto_2f

    .line 272
    :cond_82
    if-gez v5, :cond_85

    return-void

    .line 273
    :cond_85
    iget-object v1, p0, Lradiant/BeatTracker;->hits:[F

    aget v1, v1, v5

    .line 274
    nop

    .line 275
    invoke-direct {p0, v5}, Lradiant/BeatTracker;->isGroove(I)Z

    move-result v2

    if-eqz v2, :cond_a6

    invoke-direct {p0, v5}, Lradiant/BeatTracker;->isFree(I)Z

    move-result v2

    if-eqz v2, :cond_a6

    iget-object v2, p0, Lradiant/BeatTracker;->accents:[F

    invoke-direct {p0, v5}, Lradiant/BeatTracker;->relativeHit(I)F

    move-result v3

    invoke-static {v3}, Lradiant/BeatTracker;->visibleStrength(F)F

    move-result v3

    const v4, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v4

    aput v3, v2, v5

    .line 276
    :cond_a6
    move v2, v5

    goto :goto_2b
.end method

.method private placeBeats()V
    .registers 23

    .line 198
    move-object/from16 v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_4
    iget v3, v0, Lradiant/BeatTracker;->length:I

    const/16 v6, 0x3f

    if-ge v2, v3, :cond_d0

    .line 200
    iget-object v3, v0, Lradiant/BeatTracker;->onsets:[F

    aget v3, v3, v2

    if-lez v2, :cond_17

    iget-object v8, v0, Lradiant/BeatTracker;->onsets:[F

    add-int/lit8 v9, v2, -0x1

    aget v8, v8, v9

    goto :goto_18

    :cond_17
    const/4 v8, 0x0

    :goto_18
    add-int/lit8 v9, v2, 0x1

    iget v10, v0, Lradiant/BeatTracker;->length:I

    if-ge v9, v10, :cond_23

    iget-object v10, v0, Lradiant/BeatTracker;->onsets:[F

    aget v10, v10, v9

    goto :goto_24

    :cond_23
    const/4 v10, 0x0

    :goto_24
    add-float/2addr v8, v10

    const v10, 0x3ecccccd    # 0.4f

    mul-float/2addr v8, v10

    add-float/2addr v3, v8

    .line 201
    int-to-float v8, v2

    const/high16 v10, 0x41a00000    # 20.0f

    div-float/2addr v8, v10

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/16 v10, 0x40

    mul-int/2addr v8, v10

    .line 202
    nop

    .line 203
    move v11, v1

    move v12, v11

    :goto_38
    if-ge v11, v10, :cond_c9

    .line 204
    iget-object v13, v0, Lradiant/BeatTracker;->gaps:[D

    aget-wide v14, v13, v11

    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v13

    long-to-int v13, v13

    sub-int v13, v2, v13

    .line 205
    nop

    .line 206
    nop

    .line 207
    if-ltz v13, :cond_8c

    .line 208
    mul-int/lit8 v14, v13, 0x40

    .line 209
    iget-object v15, v0, Lradiant/BeatTracker;->best:[I

    aget v13, v15, v13

    .line 210
    iget-object v15, v0, Lradiant/BeatTracker;->scores:[F

    add-int v16, v14, v13

    aget v15, v15, v16

    const v16, 0x3fcccccd    # 1.6f

    sub-float v15, v15, v16

    .line 211
    const-wide/high16 v16, 0x3fe0000000000000L    # 0.5

    add-int/lit8 v4, v11, 0x8

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 212
    add-int/lit8 v5, v11, -0x8

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    :goto_68
    if-gt v5, v4, :cond_89

    .line 213
    move/from16 v18, v6

    iget-object v6, v0, Lradiant/BeatTracker;->scores:[F

    add-int v19, v14, v5

    aget v6, v6, v19

    iget-object v7, v0, Lradiant/BeatTracker;->driftCost:[F

    sub-int v20, v5, v11

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->abs(I)I

    move-result v20

    aget v7, v7, v20

    sub-float/2addr v6, v7

    .line 214
    cmpl-float v7, v6, v15

    if-lez v7, :cond_84

    .line 215
    nop

    .line 216
    move v13, v5

    move v15, v6

    .line 212
    :cond_84
    add-int/lit8 v5, v5, 0x1

    move/from16 v6, v18

    goto :goto_68

    :cond_89
    move/from16 v18, v6

    goto :goto_92

    .line 207
    :cond_8c
    move/from16 v18, v6

    const-wide/high16 v16, 0x3fe0000000000000L    # 0.5

    const/4 v13, -0x1

    const/4 v15, 0x0

    .line 221
    :goto_92
    iget-object v4, v0, Lradiant/BeatTracker;->gaps:[D

    aget-wide v5, v4, v11

    move v7, v11

    iget-wide v10, v0, Lradiant/BeatTracker;->fps:D

    mul-double v10, v10, v16

    div-double/2addr v5, v10

    double-to-float v5, v5

    .line 222
    mul-int/lit8 v6, v2, 0x40

    add-int v11, v6, v7

    .line 223
    iget-object v10, v0, Lradiant/BeatTracker;->scores:[F

    iget-object v14, v0, Lradiant/BeatTracker;->tempoScores:[F

    add-int v20, v8, v7

    aget v14, v14, v20

    add-float/2addr v14, v3

    mul-float/2addr v14, v5

    add-float/2addr v15, v14

    aput v15, v10, v11

    .line 224
    iget-object v5, v0, Lradiant/BeatTracker;->cameFrom:[B

    int-to-byte v10, v13

    aput-byte v10, v5, v11

    .line 225
    iget-object v5, v0, Lradiant/BeatTracker;->scores:[F

    aget v5, v5, v11

    iget-object v10, v0, Lradiant/BeatTracker;->scores:[F

    add-int/2addr v6, v12

    aget v6, v10, v6

    cmpl-float v5, v5, v6

    if-lez v5, :cond_c1

    move v12, v7

    .line 203
    :cond_c1
    add-int/lit8 v11, v7, 0x1

    move/from16 v6, v18

    const/16 v10, 0x40

    goto/16 :goto_38

    .line 227
    :cond_c9
    iget-object v3, v0, Lradiant/BeatTracker;->best:[I

    aput v12, v3, v2

    .line 198
    move v2, v9

    goto/16 :goto_4

    .line 230
    :cond_d0
    move/from16 v18, v6

    const-wide/high16 v16, 0x3fe0000000000000L    # 0.5

    iget v2, v0, Lradiant/BeatTracker;->length:I

    add-int/lit8 v2, v2, -0x1

    .line 231
    iget v3, v0, Lradiant/BeatTracker;->length:I

    iget-object v4, v0, Lradiant/BeatTracker;->gaps:[D

    aget-wide v5, v4, v18

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    sub-int/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    :goto_e8
    iget v4, v0, Lradiant/BeatTracker;->length:I

    if-ge v3, v4, :cond_10a

    .line 232
    iget-object v4, v0, Lradiant/BeatTracker;->scores:[F

    mul-int/lit8 v5, v3, 0x40

    iget-object v6, v0, Lradiant/BeatTracker;->best:[I

    aget v6, v6, v3

    add-int/2addr v5, v6

    aget v4, v4, v5

    iget-object v5, v0, Lradiant/BeatTracker;->scores:[F

    mul-int/lit8 v6, v2, 0x40

    iget-object v7, v0, Lradiant/BeatTracker;->best:[I

    aget v7, v7, v2

    add-int/2addr v6, v7

    aget v5, v5, v6

    cmpl-float v4, v4, v5

    if-lez v4, :cond_107

    move v2, v3

    .line 231
    :cond_107
    add-int/lit8 v3, v3, 0x1

    goto :goto_e8

    .line 234
    :cond_10a
    iget-object v3, v0, Lradiant/BeatTracker;->best:[I

    aget v3, v3, v2

    .line 235
    iget v4, v0, Lradiant/BeatTracker;->length:I

    .line 236
    iget v5, v0, Lradiant/BeatTracker;->length:I

    new-array v5, v5, [F

    .line 237
    iput v1, v0, Lradiant/BeatTracker;->beatCount:I

    .line 238
    :goto_116
    if-ltz v2, :cond_151

    if-ltz v3, :cond_151

    .line 239
    iget v6, v0, Lradiant/BeatTracker;->beatCount:I

    invoke-direct {v0, v2}, Lradiant/BeatTracker;->hitAt(I)F

    move-result v7

    aput v7, v5, v6

    .line 240
    iget-object v6, v0, Lradiant/BeatTracker;->beats:[I

    iget v7, v0, Lradiant/BeatTracker;->beatCount:I

    add-int/lit8 v8, v7, 0x1

    iput v8, v0, Lradiant/BeatTracker;->beatCount:I

    aput v2, v6, v7

    .line 241
    iget-object v6, v0, Lradiant/BeatTracker;->periods:[F

    iget-object v7, v0, Lradiant/BeatTracker;->gaps:[D

    aget-wide v8, v7, v3

    double-to-float v7, v8

    invoke-static {v6, v2, v4, v7}, Ljava/util/Arrays;->fill([FIIF)V

    .line 242
    nop

    .line 243
    iget-object v4, v0, Lradiant/BeatTracker;->cameFrom:[B

    mul-int/lit8 v6, v2, 0x40

    add-int/2addr v6, v3

    aget-byte v4, v4, v6

    .line 244
    iget-object v6, v0, Lradiant/BeatTracker;->gaps:[D

    aget-wide v7, v6, v3

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    long-to-int v3, v6

    sub-int v3, v2, v3

    .line 245
    nop

    .line 246
    move/from16 v21, v4

    move v4, v2

    move v2, v3

    move/from16 v3, v21

    goto :goto_116

    .line 247
    :cond_151
    iget-object v2, v0, Lradiant/BeatTracker;->periods:[F

    iget v3, v0, Lradiant/BeatTracker;->length:I

    if-ge v4, v3, :cond_15c

    iget-object v3, v0, Lradiant/BeatTracker;->periods:[F

    aget v3, v3, v4

    goto :goto_161

    :cond_15c
    iget-wide v6, v0, Lradiant/BeatTracker;->fps:D

    mul-double v6, v6, v16

    double-to-float v3, v6

    :goto_161
    invoke-static {v2, v1, v4, v3}, Ljava/util/Arrays;->fill([FIIF)V

    .line 250
    iget v2, v0, Lradiant/BeatTracker;->beatCount:I

    invoke-static {v5, v1, v2}, Ljava/util/Arrays;->sort([FII)V

    .line 251
    iget v1, v0, Lradiant/BeatTracker;->beatCount:I

    if-lez v1, :cond_182

    iget v1, v0, Lradiant/BeatTracker;->beatCount:I

    add-int/lit8 v1, v1, -0x1

    iget v2, v0, Lradiant/BeatTracker;->beatCount:I

    int-to-double v2, v2

    const-wide v6, 0x3fe999999999999aL    # 0.8

    mul-double/2addr v2, v6

    double-to-int v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    aget v7, v5, v1

    goto :goto_183

    :cond_182
    const/4 v7, 0x0

    .line 252
    :goto_183
    iget v1, v0, Lradiant/BeatTracker;->songHit:F

    invoke-static {v1, v7}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lradiant/BeatTracker;->songHit:F

    .line 253
    iget v1, v0, Lradiant/BeatTracker;->songHit:F

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v2

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v2, 0x3e4ccccd    # 0.2f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lradiant/BeatTracker;->hitReference:F

    .line 254
    return-void
.end method

.method private reference([FF)F
    .registers 11

    .line 142
    nop

    .line 143
    nop

    .line 144
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move-wide v4, v0

    move v3, v2

    :goto_7
    iget v6, p0, Lradiant/BeatTracker;->length:I

    if-ge v2, v6, :cond_1e

    .line 145
    aget v6, p1, v2

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-lez v6, :cond_1b

    .line 146
    aget v6, p1, v2

    aget v7, p1, v2

    mul-float/2addr v6, v7

    float-to-double v6, v6

    add-double/2addr v4, v6

    .line 147
    add-int/lit8 v3, v3, 0x1

    .line 144
    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 150
    :cond_1e
    float-to-double p1, p2

    if-lez v3, :cond_2d

    int-to-double v0, v3

    div-double/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x400199999999999aL    # 2.2

    mul-double/2addr v0, v2

    :cond_2d
    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method private refine(I)D
    .registers 11

    .line 318
    const/4 v0, 0x1

    if-lt p1, v0, :cond_39

    add-int/lit8 v0, p1, 0x1

    iget v1, p0, Lradiant/BeatTracker;->length:I

    if-lt v0, v1, :cond_a

    goto :goto_39

    .line 319
    :cond_a
    iget-object v1, p0, Lradiant/BeatTracker;->hits:[F

    add-int/lit8 v2, p1, -0x1

    aget v1, v1, v2

    float-to-double v1, v1

    .line 320
    iget-object v3, p0, Lradiant/BeatTracker;->hits:[F

    aget v0, v3, v0

    float-to-double v3, v0

    .line 321
    iget-object v0, p0, Lradiant/BeatTracker;->hits:[F

    aget v0, v0, p1

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v0, v5

    float-to-double v5, v0

    sub-double v5, v1, v5

    add-double/2addr v5, v3

    .line 322
    const-wide/16 v7, 0x0

    cmpg-double v0, v5, v7

    int-to-double v7, p1

    if-gez v0, :cond_38

    sub-double/2addr v1, v3

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v1, v3

    div-double/2addr v1, v5

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-wide/high16 v2, -0x4020000000000000L    # -0.5

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    add-double/2addr v7, v0

    :cond_38
    return-wide v7

    .line 318
    :cond_39
    :goto_39
    int-to-double v0, p1

    return-wide v0
.end method

.method private relativeHit(I)F
    .registers 3

    .line 298
    invoke-direct {p0, p1}, Lradiant/BeatTracker;->hitAt(I)F

    move-result p1

    iget v0, p0, Lradiant/BeatTracker;->hitReference:F

    div-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    return p1
.end method

.method private static visibleStrength(F)F
    .registers 5

    .line 155
    const/high16 v0, 0x3e800000    # 0.25f

    sub-float/2addr p0, v0

    const/high16 v0, 0x3f400000    # 0.75f

    div-float/2addr p0, v0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 156
    cmpl-float v1, p0, v0

    if-lez v1, :cond_2c

    float-to-double v0, p0

    const-wide v2, 0x3fe999999999999aL    # 0.8

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide v2, 0x3feb333333333333L    # 0.85

    mul-double/2addr v0, v2

    const-wide v2, 0x3fc3333333333333L    # 0.15

    add-double/2addr v0, v2

    double-to-float v0, v0

    :cond_2c
    return v0
.end method


# virtual methods
.method update(I)V
    .registers 14

    .line 94
    iget-object v0, p0, Lradiant/BeatTracker;->source:Lradiant/BeatFeatures;

    invoke-virtual {v0}, Lradiant/BeatFeatures;->count()I

    move-result v0

    add-int/lit16 v1, p1, 0x82

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 95
    add-int/lit16 p1, p1, -0x15e

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 96
    sub-int v2, v0, p1

    iput v2, p0, Lradiant/BeatTracker;->length:I

    .line 97
    iput v1, p0, Lradiant/BeatTracker;->accentCount:I

    .line 98
    iget v2, p0, Lradiant/BeatTracker;->length:I

    int-to-double v2, v2

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    iget-wide v6, p0, Lradiant/BeatTracker;->fps:D

    mul-double/2addr v6, v4

    cmpg-double v2, v2, v6

    if-gez v2, :cond_26

    return-void

    .line 100
    :cond_26
    move v2, v1

    :goto_27
    iget v3, p0, Lradiant/BeatTracker;->length:I

    const/4 v4, 0x0

    if-ge v2, v3, :cond_76

    .line 101
    iget-object v3, p0, Lradiant/BeatTracker;->energies:[F

    iget-object v5, p0, Lradiant/BeatTracker;->source:Lradiant/BeatFeatures;

    add-int v6, p1, v2

    invoke-virtual {v5, v6}, Lradiant/BeatFeatures;->energy(I)F

    move-result v5

    aput v5, v3, v2

    .line 102
    iget-object v3, p0, Lradiant/BeatTracker;->kicks:[F

    iget-object v5, p0, Lradiant/BeatTracker;->source:Lradiant/BeatFeatures;

    invoke-virtual {v5, v6}, Lradiant/BeatFeatures;->kick(I)F

    move-result v5

    aput v5, v3, v2

    .line 103
    iget-object v3, p0, Lradiant/BeatTracker;->basses:[F

    iget-object v5, p0, Lradiant/BeatTracker;->source:Lradiant/BeatFeatures;

    invoke-virtual {v5, v6}, Lradiant/BeatFeatures;->bass(I)F

    move-result v5

    aput v5, v3, v2

    .line 104
    iget-object v3, p0, Lradiant/BeatTracker;->voices:[F

    iget-object v5, p0, Lradiant/BeatTracker;->source:Lradiant/BeatFeatures;

    invoke-virtual {v5, v6}, Lradiant/BeatFeatures;->voice(I)F

    move-result v5

    aput v5, v3, v2

    .line 105
    iget-object v3, p0, Lradiant/BeatTracker;->source:Lradiant/BeatFeatures;

    add-int/lit8 v6, v6, -0x2

    invoke-virtual {v3, v6}, Lradiant/BeatFeatures;->energy(I)F

    move-result v3

    .line 107
    iget-object v5, p0, Lradiant/BeatTracker;->rises:[F

    cmpl-float v6, v3, v4

    if-lez v6, :cond_71

    iget-object v6, p0, Lradiant/BeatTracker;->energies:[F

    aget v6, v6, v2

    const v7, 0x3f6b851f    # 0.92f

    mul-float/2addr v6, v7

    sub-float/2addr v6, v3

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    :cond_71
    aput v4, v5, v2

    .line 100
    add-int/lit8 v2, v2, 0x1

    goto :goto_27

    .line 109
    :cond_76
    iget-object v2, p0, Lradiant/BeatTracker;->energies:[F

    const v3, 0x3ca3d70a    # 0.02f

    invoke-direct {p0, v2, v3}, Lradiant/BeatTracker;->reference([FF)F

    move-result v2

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v2, v3

    iput v2, p0, Lradiant/BeatTracker;->energyReference:F

    .line 110
    iget-object v2, p0, Lradiant/BeatTracker;->basses:[F

    const v5, 0x3b23d70a    # 0.0025f

    invoke-direct {p0, v2, v5}, Lradiant/BeatTracker;->reference([FF)F

    move-result v2

    mul-float/2addr v2, v3

    iput v2, p0, Lradiant/BeatTracker;->bassReference:F

    .line 111
    iget-object v2, p0, Lradiant/BeatTracker;->voices:[F

    invoke-direct {p0, v2, v5}, Lradiant/BeatTracker;->reference([FF)F

    move-result v2

    mul-float/2addr v2, v3

    iput v2, p0, Lradiant/BeatTracker;->voiceReference:F

    .line 112
    iget-object v2, p0, Lradiant/BeatTracker;->kicks:[F

    const v3, 0x3d4ccccd    # 0.05f

    invoke-direct {p0, v2, v3}, Lradiant/BeatTracker;->reference([FF)F

    move-result v2

    .line 113
    iget-object v3, p0, Lradiant/BeatTracker;->rises:[F

    const v5, 0x3c23d70a    # 0.01f

    invoke-direct {p0, v3, v5}, Lradiant/BeatTracker;->reference([FF)F

    move-result v3

    .line 114
    iget v5, p0, Lradiant/BeatTracker;->lastEnd:I

    sub-int v5, v0, v5

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    neg-int v5, v5

    int-to-double v5, v5

    const-wide/high16 v7, 0x404e000000000000L    # 60.0

    iget-wide v9, p0, Lradiant/BeatTracker;->fps:D

    mul-double/2addr v9, v7

    div-double/2addr v5, v9

    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v5

    double-to-float v5, v5

    .line 115
    iput v0, p0, Lradiant/BeatTracker;->lastEnd:I

    .line 116
    iget v0, p0, Lradiant/BeatTracker;->songKick:F

    mul-float/2addr v0, v5

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lradiant/BeatTracker;->songKick:F

    .line 117
    iget v0, p0, Lradiant/BeatTracker;->songKick:F

    iput v0, p0, Lradiant/BeatTracker;->kickReference:F

    .line 118
    iget v0, p0, Lradiant/BeatTracker;->songRise:F

    mul-float/2addr v0, v5

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lradiant/BeatTracker;->songRise:F

    .line 119
    iget v0, p0, Lradiant/BeatTracker;->songHit:F

    mul-float/2addr v0, v5

    iput v0, p0, Lradiant/BeatTracker;->songHit:F

    .line 120
    iget v0, p0, Lradiant/BeatTracker;->songEnergy:F

    mul-float/2addr v0, v5

    iget v5, p0, Lradiant/BeatTracker;->energyReference:F

    invoke-static {v0, v5}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lradiant/BeatTracker;->songEnergy:F

    .line 121
    iget v0, p0, Lradiant/BeatTracker;->songKick:F

    const v5, 0x3e99999a    # 0.3f

    div-float/2addr v0, v5

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v0, v5, v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 122
    move v6, v1

    :goto_f8
    iget v7, p0, Lradiant/BeatTracker;->length:I

    if-ge v6, v7, :cond_130

    .line 124
    iget-object v7, p0, Lradiant/BeatTracker;->onsets:[F

    iget-object v8, p0, Lradiant/BeatTracker;->kicks:[F

    aget v8, v8, v6

    div-float/2addr v8, v2

    const v9, 0x3f19999a    # 0.6f

    mul-float/2addr v8, v9

    iget-object v10, p0, Lradiant/BeatTracker;->rises:[F

    aget v10, v10, v6

    div-float/2addr v10, v3

    const v11, 0x3eb33333    # 0.35f

    mul-float/2addr v10, v11

    add-float/2addr v8, v10

    invoke-static {v5, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    aput v8, v7, v6

    .line 125
    iget-object v7, p0, Lradiant/BeatTracker;->hits:[F

    iget-object v8, p0, Lradiant/BeatTracker;->kicks:[F

    aget v8, v8, v6

    iget v10, p0, Lradiant/BeatTracker;->songKick:F

    div-float/2addr v8, v10

    mul-float/2addr v8, v9

    iget-object v9, p0, Lradiant/BeatTracker;->rises:[F

    aget v9, v9, v6

    iget v10, p0, Lradiant/BeatTracker;->songRise:F

    div-float/2addr v9, v10

    mul-float/2addr v9, v11

    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    aput v8, v7, v6

    .line 122
    add-int/lit8 v6, v6, 0x1

    goto :goto_f8

    .line 127
    :cond_130
    invoke-direct {p0}, Lradiant/BeatTracker;->measureTempos()V

    .line 128
    invoke-direct {p0}, Lradiant/BeatTracker;->placeBeats()V

    .line 129
    invoke-direct {p0}, Lradiant/BeatTracker;->placeAccents()V

    .line 130
    nop

    :goto_13a
    iget v0, p0, Lradiant/BeatTracker;->length:I

    if-ge v1, v0, :cond_186

    .line 131
    iget-object v0, p0, Lradiant/BeatTracker;->accents:[F

    aget v0, v0, v1

    cmpg-float v0, v0, v4

    if-gtz v0, :cond_147

    goto :goto_183

    .line 132
    :cond_147
    invoke-direct {p0, v1}, Lradiant/BeatTracker;->peakNear(I)I

    move-result v0

    .line 134
    iget-object v2, p0, Lradiant/BeatTracker;->energies:[F

    aget v2, v2, v0

    iget v3, p0, Lradiant/BeatTracker;->energyReference:F

    div-float/2addr v2, v3

    const/high16 v3, 0x40200000    # 2.5f

    mul-float/2addr v2, v3

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 135
    iget-object v3, p0, Lradiant/BeatTracker;->accentFrame:[D

    iget v6, p0, Lradiant/BeatTracker;->accentCount:I

    int-to-double v7, p1

    invoke-direct {p0, v0}, Lradiant/BeatTracker;->refine(I)D

    move-result-wide v9

    add-double/2addr v7, v9

    aput-wide v7, v3, v6

    .line 136
    iget-object v0, p0, Lradiant/BeatTracker;->accentStrength:[F

    iget v3, p0, Lradiant/BeatTracker;->accentCount:I

    iget-object v6, p0, Lradiant/BeatTracker;->accents:[F

    aget v6, v6, v1

    mul-float/2addr v6, v2

    aput v6, v0, v3

    .line 137
    iget-object v0, p0, Lradiant/BeatTracker;->accentPeriod:[F

    iget v2, p0, Lradiant/BeatTracker;->accentCount:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lradiant/BeatTracker;->accentCount:I

    iget-object v3, p0, Lradiant/BeatTracker;->periods:[F

    aget v3, v3, v1

    float-to-double v6, v3

    iget-wide v8, p0, Lradiant/BeatTracker;->fps:D

    div-double/2addr v6, v8

    double-to-float v3, v6

    aput v3, v0, v2

    .line 130
    :goto_183
    add-int/lit8 v1, v1, 0x1

    goto :goto_13a

    .line 139
    :cond_186
    return-void
.end method
