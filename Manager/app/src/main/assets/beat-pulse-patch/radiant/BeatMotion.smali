.class final Lradiant/BeatMotion;
.super Ljava/lang/Object;
.source "BeatMotion.java"


# static fields
.field private static final BASS:I = 0x0

.field private static final COMMIT_SEC:D = 0.15

.field private static final KEPT:I = 0x40

.field private static final KICK:I = 0x2

.field private static final QUICK_SEC:D = 0.09

.field static final RISE_SEC:D = 0.075

.field private static final SLOW_SEC:D = 0.24

.field private static final VOICE:I = 0x1


# instance fields
.field air:F

.field private volatile bassReference:F

.field private count:I

.field energy:F

.field private final features:Lradiant/BeatFeatures;

.field flow:F

.field hops:I

.field private volatile kickReference:F

.field light:F

.field low:F

.field private push:F

.field private side:F

.field private sinceTurn:F

.field private volatile songEnergy:F

.field private strengths:[F

.field sway:F

.field private swaySpeed:F

.field private times:[D

.field private final tracker:Lradiant/BeatTracker;

.field voice:F

.field private volatile voiceReference:F


# direct methods
.method constructor <init>(Lradiant/BeatFeatures;)V
    .registers 4

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/16 v0, 0x40

    new-array v1, v0, [D

    iput-object v1, p0, Lradiant/BeatMotion;->times:[D

    .line 33
    new-array v0, v0, [F

    iput-object v0, p0, Lradiant/BeatMotion;->strengths:[F

    .line 35
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lradiant/BeatMotion;->bassReference:F

    .line 36
    iput v0, p0, Lradiant/BeatMotion;->voiceReference:F

    .line 37
    iput v0, p0, Lradiant/BeatMotion;->kickReference:F

    .line 38
    iput v0, p0, Lradiant/BeatMotion;->songEnergy:F

    .line 41
    iput v0, p0, Lradiant/BeatMotion;->side:F

    .line 45
    iput-object p1, p0, Lradiant/BeatMotion;->features:Lradiant/BeatFeatures;

    .line 46
    new-instance v0, Lradiant/BeatTracker;

    invoke-direct {v0, p1}, Lradiant/BeatTracker;-><init>(Lradiant/BeatFeatures;)V

    iput-object v0, p0, Lradiant/BeatMotion;->tracker:Lradiant/BeatTracker;

    .line 47
    return-void
.end method

.method private static ease(FF)F
    .registers 2

    .line 207
    neg-float p0, p0

    div-float/2addr p0, p1

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    double-to-float p0, p0

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float/2addr p1, p0

    return p1
.end method

.method private level(IDD)F
    .registers 19

    .line 178
    const-wide/high16 v0, 0x4004000000000000L    # 2.5

    mul-double v0, v0, p4

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 179
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    .line 180
    nop

    .line 181
    nop

    .line 182
    sub-int v2, v1, v0

    const-wide/16 v3, 0x0

    move-wide v5, v3

    move-wide v7, v5

    :goto_16
    add-int v9, v1, v0

    if-gt v2, v9, :cond_51

    .line 183
    if-ltz v2, :cond_4e

    iget-object v9, p0, Lradiant/BeatMotion;->features:Lradiant/BeatFeatures;

    invoke-virtual {v9}, Lradiant/BeatFeatures;->count()I

    move-result v9

    if-lt v2, v9, :cond_25

    goto :goto_4e

    .line 184
    :cond_25
    int-to-double v9, v2

    sub-double/2addr v9, p2

    div-double v9, v9, p4

    .line 185
    const-wide/high16 v11, -0x4020000000000000L    # -0.5

    mul-double/2addr v11, v9

    mul-double/2addr v11, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v9

    .line 186
    if-nez p1, :cond_3a

    iget-object v11, p0, Lradiant/BeatMotion;->features:Lradiant/BeatFeatures;

    invoke-virtual {v11, v2}, Lradiant/BeatFeatures;->bass(I)F

    move-result v11

    goto :goto_4a

    :cond_3a
    const/4 v11, 0x1

    if-ne p1, v11, :cond_44

    iget-object v11, p0, Lradiant/BeatMotion;->features:Lradiant/BeatFeatures;

    invoke-virtual {v11, v2}, Lradiant/BeatFeatures;->voice(I)F

    move-result v11

    goto :goto_4a

    :cond_44
    iget-object v11, p0, Lradiant/BeatMotion;->features:Lradiant/BeatFeatures;

    invoke-virtual {v11, v2}, Lradiant/BeatFeatures;->kick(I)F

    move-result v11

    :goto_4a
    float-to-double v11, v11

    mul-double/2addr v11, v9

    add-double/2addr v7, v11

    .line 187
    add-double/2addr v5, v9

    .line 182
    :cond_4e
    :goto_4e
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    .line 189
    :cond_51
    cmpl-double p1, v5, v3

    if-lez p1, :cond_58

    div-double/2addr v7, v5

    double-to-float p1, v7

    goto :goto_59

    :cond_58
    const/4 p1, 0x0

    :goto_59
    return p1
.end method

.method private plannedBeat(D)F
    .registers 22

    .line 144
    move-object/from16 v1, p0

    monitor-enter p0

    .line 145
    :try_start_3
    iget-object v0, v1, Lradiant/BeatMotion;->times:[D

    .line 146
    iget-object v2, v1, Lradiant/BeatMotion;->strengths:[F

    .line 147
    iget v3, v1, Lradiant/BeatMotion;->count:I

    .line 148
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_86

    .line 149
    iget-object v4, v1, Lradiant/BeatMotion;->features:Lradiant/BeatFeatures;

    iget v4, v4, Lradiant/BeatFeatures;->framesPerSec:F

    float-to-double v4, v4

    .line 150
    const-wide v6, 0x3fb3333333333333L    # 0.075

    mul-double/2addr v6, v4

    .line 151
    nop

    .line 152
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_18
    if-ge v9, v3, :cond_85

    .line 153
    aget-wide v10, v0, v9

    sub-double v10, p1, v10

    .line 154
    neg-double v12, v6

    cmpg-double v12, v10, v12

    if-gez v12, :cond_24

    goto :goto_85

    .line 156
    :cond_24
    const-wide/16 v12, 0x0

    cmpg-double v12, v10, v12

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    if-gez v12, :cond_39

    .line 157
    div-double/2addr v10, v6

    add-double/2addr v10, v13

    double-to-float v10, v10

    .line 158
    mul-float v11, v10, v10

    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v10, v12

    const/high16 v12, 0x40400000    # 3.0f

    sub-float/2addr v12, v10

    mul-float/2addr v11, v12

    .line 159
    goto :goto_7a

    .line 160
    :cond_39
    const-wide v15, 0x3fb70a3d70a3d70aL    # 0.09

    mul-double/2addr v15, v4

    move-wide/from16 v17, v13

    div-double v13, v10, v15

    .line 161
    const-wide v15, 0x3fceb851eb851eb8L    # 0.24

    mul-double/2addr v15, v4

    div-double/2addr v10, v15

    .line 162
    const-wide/high16 v15, 0x4028000000000000L    # 12.0

    cmpl-double v12, v10, v15

    if-lez v12, :cond_51

    goto :goto_82

    .line 163
    :cond_51
    const-wide v15, 0x3fe199999999999aL    # 0.55

    add-double v17, v13, v17

    mul-double v17, v17, v15

    neg-double v12, v13

    invoke-static {v12, v13}, Ljava/lang/Math;->exp(D)D

    move-result-wide v12

    mul-double v17, v17, v12

    neg-double v12, v10

    mul-double/2addr v12, v10

    const-wide/high16 v14, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v12, v14

    const-wide v14, 0x3fd3333333333333L    # 0.3

    mul-double/2addr v10, v14

    sub-double/2addr v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->exp(D)D

    move-result-wide v10

    const-wide v12, 0x3fdccccccccccccdL    # 0.45

    mul-double/2addr v10, v12

    add-double v10, v17, v10

    double-to-float v11, v10

    .line 166
    :goto_7a
    aget v10, v2, v9

    mul-float/2addr v11, v10

    .line 167
    add-float v10, v8, v11

    mul-float/2addr v8, v11

    sub-float/2addr v10, v8

    move v8, v10

    .line 152
    :goto_82
    add-int/lit8 v9, v9, 0x1

    goto :goto_18

    .line 169
    :cond_85
    :goto_85
    return v8

    .line 148
    :catchall_86
    move-exception v0

    :try_start_87
    monitor-exit p0
    :try_end_88
    .catchall {:try_start_87 .. :try_end_88} :catchall_86

    throw v0
.end method


# virtual methods
.method continueFrom(Lradiant/BeatMotion;)V
    .registers 3

    .line 54
    iget v0, p1, Lradiant/BeatMotion;->low:F

    iput v0, p0, Lradiant/BeatMotion;->low:F

    .line 55
    iget v0, p1, Lradiant/BeatMotion;->voice:F

    iput v0, p0, Lradiant/BeatMotion;->voice:F

    .line 56
    iget v0, p1, Lradiant/BeatMotion;->light:F

    iput v0, p0, Lradiant/BeatMotion;->light:F

    .line 57
    iget v0, p1, Lradiant/BeatMotion;->push:F

    iput v0, p0, Lradiant/BeatMotion;->push:F

    .line 58
    iget v0, p1, Lradiant/BeatMotion;->energy:F

    iput v0, p0, Lradiant/BeatMotion;->energy:F

    .line 59
    iget v0, p1, Lradiant/BeatMotion;->air:F

    iput v0, p0, Lradiant/BeatMotion;->air:F

    .line 60
    iget v0, p1, Lradiant/BeatMotion;->sway:F

    iput v0, p0, Lradiant/BeatMotion;->sway:F

    .line 61
    iget v0, p1, Lradiant/BeatMotion;->swaySpeed:F

    iput v0, p0, Lradiant/BeatMotion;->swaySpeed:F

    .line 62
    iget v0, p1, Lradiant/BeatMotion;->side:F

    iput v0, p0, Lradiant/BeatMotion;->side:F

    .line 63
    iget v0, p1, Lradiant/BeatMotion;->hops:I

    iput v0, p0, Lradiant/BeatMotion;->hops:I

    .line 64
    iget p1, p1, Lradiant/BeatMotion;->flow:F

    iput p1, p0, Lradiant/BeatMotion;->flow:F

    .line 65
    return-void
.end method

.method plan(D)V
    .registers 19

    .line 69
    move-object/from16 v1, p0

    iget-object v0, v1, Lradiant/BeatMotion;->tracker:Lradiant/BeatTracker;

    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {v0, v2}, Lradiant/BeatTracker;->update(I)V

    .line 70
    iget-object v0, v1, Lradiant/BeatMotion;->tracker:Lradiant/BeatTracker;

    iget v0, v0, Lradiant/BeatTracker;->bassReference:F

    iput v0, v1, Lradiant/BeatMotion;->bassReference:F

    .line 71
    iget-object v0, v1, Lradiant/BeatMotion;->tracker:Lradiant/BeatTracker;

    iget v0, v0, Lradiant/BeatTracker;->voiceReference:F

    iput v0, v1, Lradiant/BeatMotion;->voiceReference:F

    .line 72
    iget-object v0, v1, Lradiant/BeatMotion;->tracker:Lradiant/BeatTracker;

    iget v0, v0, Lradiant/BeatTracker;->kickReference:F

    iput v0, v1, Lradiant/BeatMotion;->kickReference:F

    .line 73
    iget-object v0, v1, Lradiant/BeatMotion;->tracker:Lradiant/BeatTracker;

    iget v0, v0, Lradiant/BeatTracker;->songEnergy:F

    iput v0, v1, Lradiant/BeatMotion;->songEnergy:F

    .line 74
    iget-object v0, v1, Lradiant/BeatMotion;->features:Lradiant/BeatFeatures;

    iget v0, v0, Lradiant/BeatFeatures;->framesPerSec:F

    float-to-double v2, v0

    .line 75
    const-wide v4, 0x3fc3333333333333L    # 0.15

    mul-double/2addr v4, v2

    add-double v4, p1, v4

    .line 76
    const/16 v0, 0x40

    new-array v6, v0, [D

    .line 77
    new-array v7, v0, [F

    .line 78
    nop

    .line 79
    const/4 v8, 0x0

    move v9, v8

    move v10, v9

    :goto_3b
    iget v11, v1, Lradiant/BeatMotion;->count:I

    if-ge v9, v11, :cond_67

    .line 80
    iget-object v11, v1, Lradiant/BeatMotion;->times:[D

    aget-wide v12, v11, v9

    cmpl-double v11, v12, v4

    if-gtz v11, :cond_64

    iget-object v11, v1, Lradiant/BeatMotion;->times:[D

    aget-wide v12, v11, v9

    const-wide/high16 v14, 0x4008000000000000L    # 3.0

    mul-double/2addr v14, v2

    sub-double v14, p1, v14

    cmpg-double v11, v12, v14

    if-gez v11, :cond_55

    goto :goto_64

    .line 81
    :cond_55
    iget-object v11, v1, Lradiant/BeatMotion;->times:[D

    aget-wide v12, v11, v9

    aput-wide v12, v6, v10

    .line 82
    add-int/lit8 v11, v10, 0x1

    iget-object v12, v1, Lradiant/BeatMotion;->strengths:[F

    aget v12, v12, v9

    aput v12, v7, v10

    move v10, v11

    .line 79
    :cond_64
    :goto_64
    add-int/lit8 v9, v9, 0x1

    goto :goto_3b

    .line 84
    :cond_67
    const-wide v11, 0x3fd70a3d70a3d70aL    # 0.36

    mul-double/2addr v2, v11

    .line 85
    nop

    :goto_6e
    iget-object v9, v1, Lradiant/BeatMotion;->tracker:Lradiant/BeatTracker;

    iget v9, v9, Lradiant/BeatTracker;->accentCount:I

    if-ge v8, v9, :cond_9d

    if-ge v10, v0, :cond_9d

    .line 86
    iget-object v9, v1, Lradiant/BeatMotion;->tracker:Lradiant/BeatTracker;

    iget-object v9, v9, Lradiant/BeatTracker;->accentFrame:[D

    aget-wide v11, v9, v8

    .line 87
    cmpg-double v9, v11, v4

    if-lez v9, :cond_9a

    if-lez v10, :cond_8d

    add-int/lit8 v9, v10, -0x1

    aget-wide v13, v6, v9

    sub-double v13, v11, v13

    cmpg-double v9, v13, v2

    if-gez v9, :cond_8d

    goto :goto_9a

    .line 88
    :cond_8d
    aput-wide v11, v6, v10

    .line 89
    add-int/lit8 v9, v10, 0x1

    iget-object v11, v1, Lradiant/BeatMotion;->tracker:Lradiant/BeatTracker;

    iget-object v11, v11, Lradiant/BeatTracker;->accentStrength:[F

    aget v11, v11, v8

    aput v11, v7, v10

    move v10, v9

    .line 85
    :cond_9a
    :goto_9a
    add-int/lit8 v8, v8, 0x1

    goto :goto_6e

    .line 91
    :cond_9d
    monitor-enter p0

    .line 92
    :try_start_9e
    iput-object v6, v1, Lradiant/BeatMotion;->times:[D

    .line 93
    iput-object v7, v1, Lradiant/BeatMotion;->strengths:[F

    .line 94
    iput v10, v1, Lradiant/BeatMotion;->count:I

    .line 95
    monitor-exit p0

    .line 96
    return-void

    .line 95
    :catchall_a6
    move-exception v0

    monitor-exit p0
    :try_end_a8
    .catchall {:try_start_9e .. :try_end_a8} :catchall_a6

    throw v0
.end method

.method reads(Lradiant/BeatFeatures;)Z
    .registers 3

    .line 50
    iget-object v0, p0, Lradiant/BeatMotion;->features:Lradiant/BeatFeatures;

    if-ne v0, p1, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    return p1
.end method

.method rest(F)V
    .registers 4

    .line 194
    neg-float v0, p1

    const v1, 0x3eb33333    # 0.35f

    div-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 195
    iget v1, p0, Lradiant/BeatMotion;->low:F

    mul-float/2addr v1, v0

    iput v1, p0, Lradiant/BeatMotion;->low:F

    .line 196
    iget v1, p0, Lradiant/BeatMotion;->voice:F

    mul-float/2addr v1, v0

    iput v1, p0, Lradiant/BeatMotion;->voice:F

    .line 197
    iget v1, p0, Lradiant/BeatMotion;->light:F

    mul-float/2addr v1, v0

    iput v1, p0, Lradiant/BeatMotion;->light:F

    .line 198
    iget v1, p0, Lradiant/BeatMotion;->push:F

    mul-float/2addr v1, v0

    iput v1, p0, Lradiant/BeatMotion;->push:F

    .line 199
    iget v1, p0, Lradiant/BeatMotion;->energy:F

    mul-float/2addr v1, v0

    iput v1, p0, Lradiant/BeatMotion;->energy:F

    .line 200
    iget v1, p0, Lradiant/BeatMotion;->air:F

    mul-float/2addr v1, v0

    iput v1, p0, Lradiant/BeatMotion;->air:F

    .line 201
    iget v1, p0, Lradiant/BeatMotion;->sway:F

    mul-float/2addr v1, v0

    iput v1, p0, Lradiant/BeatMotion;->sway:F

    .line 202
    const/4 v0, 0x0

    iput v0, p0, Lradiant/BeatMotion;->swaySpeed:F

    .line 203
    iget v0, p0, Lradiant/BeatMotion;->flow:F

    const v1, 0x3da3d70a    # 0.08f

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    iput v0, p0, Lradiant/BeatMotion;->flow:F

    .line 204
    return-void
.end method

.method step(DF)V
    .registers 19

    .line 100
    move/from16 v0, p3

    iget-object v1, p0, Lradiant/BeatMotion;->features:Lradiant/BeatFeatures;

    iget v1, v1, Lradiant/BeatFeatures;->framesPerSec:F

    float-to-double v1, v1

    .line 101
    invoke-direct/range {p0 .. p2}, Lradiant/BeatMotion;->plannedBeat(D)F

    move-result v3

    .line 104
    const/4 v5, 0x0

    const-wide v8, 0x3ff999999999999aL    # 1.6

    move-object v4, p0

    move-wide/from16 v6, p1

    invoke-direct/range {v4 .. v9}, Lradiant/BeatMotion;->level(IDD)F

    move-result v5

    iget v4, p0, Lradiant/BeatMotion;->bassReference:F

    div-float/2addr v5, v4

    .line 105
    const/4 v7, 0x0

    const-wide/high16 v10, 0x402c000000000000L    # 14.0

    move-object v6, p0

    move-wide/from16 v8, p1

    invoke-direct/range {v6 .. v11}, Lradiant/BeatMotion;->level(IDD)F

    move-result v4

    iget v7, p0, Lradiant/BeatMotion;->bassReference:F

    div-float/2addr v4, v7

    sub-float v4, v5, v4

    const/4 v12, 0x0

    invoke-static {v12, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 106
    const/4 v7, 0x1

    const-wide v10, 0x4003333333333333L    # 2.4

    invoke-direct/range {v6 .. v11}, Lradiant/BeatMotion;->level(IDD)F

    move-result v7

    iget v8, p0, Lradiant/BeatMotion;->voiceReference:F

    div-float v13, v7, v8

    .line 107
    const/4 v7, 0x1

    const-wide/high16 v10, 0x4032000000000000L    # 18.0

    move-wide/from16 v8, p1

    invoke-direct/range {v6 .. v11}, Lradiant/BeatMotion;->level(IDD)F

    move-result v7

    iget v8, p0, Lradiant/BeatMotion;->voiceReference:F

    div-float/2addr v7, v8

    sub-float v7, v13, v7

    invoke-static {v12, v7}, Ljava/lang/Math;->max(FF)F

    move-result v14

    .line 110
    const-wide v7, 0x3f9eb851eb851eb8L    # 0.03

    mul-double/2addr v1, v7

    add-double v8, p1, v1

    const-wide v10, 0x3fe999999999999aL    # 0.8

    const/4 v7, 0x2

    invoke-direct/range {v6 .. v11}, Lradiant/BeatMotion;->level(IDD)F

    move-result v1

    iget v2, p0, Lradiant/BeatMotion;->kickReference:F

    div-float/2addr v1, v2

    const v2, 0x3ff33333    # 1.9f

    mul-float/2addr v1, v2

    const v2, 0x3e6147ae    # 0.22f

    sub-float/2addr v1, v2

    invoke-static {v12, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 111
    iget v2, p0, Lradiant/BeatMotion;->push:F

    neg-float v7, v0

    const v8, 0x3e19999a    # 0.15f

    div-float/2addr v7, v8

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float/2addr v2, v7

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lradiant/BeatMotion;->push:F

    .line 112
    iget v1, p0, Lradiant/BeatMotion;->push:F

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v1, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 114
    invoke-static {v7, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const v8, 0x3e99999a    # 0.3f

    mul-float/2addr v5, v8

    const v9, 0x3f666666    # 0.9f

    mul-float/2addr v4, v9

    add-float/2addr v5, v4

    const v4, 0x3f1eb852    # 0.62f

    mul-float/2addr v4, v1

    add-float/2addr v5, v4

    invoke-static {v7, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 115
    iget v5, p0, Lradiant/BeatMotion;->low:F

    iget v9, p0, Lradiant/BeatMotion;->low:F

    sub-float v9, v4, v9

    iget v10, p0, Lradiant/BeatMotion;->low:F

    cmpl-float v4, v4, v10

    if-lez v4, :cond_ba

    const v4, 0x3ce56042    # 0.028f

    goto :goto_bd

    :cond_ba
    const v4, 0x3d99999a    # 0.075f

    :goto_bd
    invoke-static {v0, v4}, Lradiant/BeatMotion;->ease(FF)F

    move-result v4

    mul-float/2addr v9, v4

    add-float/2addr v5, v9

    iput v5, p0, Lradiant/BeatMotion;->low:F

    .line 116
    const v4, 0x3ea3d70a    # 0.32f

    invoke-static {v7, v13}, Ljava/lang/Math;->min(FF)F

    move-result v5

    mul-float/2addr v5, v4

    const v4, 0x3fa66666    # 1.3f

    mul-float/2addr v14, v4

    add-float/2addr v5, v14

    const/high16 v9, 0x3e800000    # 0.25f

    mul-float v10, v1, v9

    add-float/2addr v5, v10

    invoke-static {v7, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 117
    iget v10, p0, Lradiant/BeatMotion;->voice:F

    iget v11, p0, Lradiant/BeatMotion;->voice:F

    sub-float v11, v5, v11

    iget v13, p0, Lradiant/BeatMotion;->voice:F

    cmpl-float v5, v5, v13

    if-lez v5, :cond_eb

    const v5, 0x3d4ccccd    # 0.05f

    goto :goto_ee

    :cond_eb
    const v5, 0x3e0f5c29    # 0.14f

    :goto_ee
    invoke-static {v0, v5}, Lradiant/BeatMotion;->ease(FF)F

    move-result v5

    mul-float/2addr v11, v5

    add-float/2addr v10, v11

    iput v10, p0, Lradiant/BeatMotion;->voice:F

    .line 118
    iput v3, p0, Lradiant/BeatMotion;->light:F

    .line 120
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-int v3, v10

    .line 121
    iget v5, p0, Lradiant/BeatMotion;->energy:F

    iget-object v10, p0, Lradiant/BeatMotion;->features:Lradiant/BeatFeatures;

    invoke-virtual {v10, v3}, Lradiant/BeatFeatures;->energy(I)F

    move-result v10

    iget v11, p0, Lradiant/BeatMotion;->songEnergy:F

    div-float/2addr v10, v11

    invoke-static {v7, v10}, Ljava/lang/Math;->min(FF)F

    move-result v10

    iget v11, p0, Lradiant/BeatMotion;->energy:F

    sub-float/2addr v10, v11

    invoke-static {v0, v2}, Lradiant/BeatMotion;->ease(FF)F

    move-result v2

    mul-float/2addr v10, v2

    add-float/2addr v5, v10

    iput v5, p0, Lradiant/BeatMotion;->energy:F

    .line 122
    iget-object v2, p0, Lradiant/BeatMotion;->features:Lradiant/BeatFeatures;

    invoke-virtual {v2, v3}, Lradiant/BeatFeatures;->air(I)F

    move-result v2

    const v3, 0x3f8ccccd    # 1.1f

    mul-float/2addr v2, v3

    invoke-static {v7, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 123
    iget v3, p0, Lradiant/BeatMotion;->air:F

    iget v5, p0, Lradiant/BeatMotion;->air:F

    sub-float v5, v2, v5

    iget v7, p0, Lradiant/BeatMotion;->air:F

    cmpl-float v2, v2, v7

    if-lez v2, :cond_135

    const v2, 0x3ca3d70a    # 0.02f

    goto :goto_138

    :cond_135
    const v2, 0x3e051eb8    # 0.13f

    :goto_138
    invoke-static {v0, v2}, Lradiant/BeatMotion;->ease(FF)F

    move-result v2

    mul-float/2addr v5, v2

    add-float/2addr v3, v5

    iput v3, p0, Lradiant/BeatMotion;->air:F

    .line 126
    iget v2, p0, Lradiant/BeatMotion;->sinceTurn:F

    add-float/2addr v2, v0

    iput v2, p0, Lradiant/BeatMotion;->sinceTurn:F

    .line 127
    const v2, 0x3f0ccccd    # 0.55f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_162

    iget v1, p0, Lradiant/BeatMotion;->sinceTurn:F

    const v2, 0x3ed70a3d    # 0.42f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_162

    .line 128
    iget v1, p0, Lradiant/BeatMotion;->side:F

    neg-float v1, v1

    iput v1, p0, Lradiant/BeatMotion;->side:F

    .line 129
    iget v1, p0, Lradiant/BeatMotion;->hops:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lradiant/BeatMotion;->hops:I

    .line 130
    iput v12, p0, Lradiant/BeatMotion;->sinceTurn:F

    .line 133
    :cond_162
    iget v1, p0, Lradiant/BeatMotion;->side:F

    const v2, 0x3ee66666    # 0.45f

    iget v3, p0, Lradiant/BeatMotion;->energy:F

    mul-float/2addr v3, v2

    add-float/2addr v3, v9

    iget v2, p0, Lradiant/BeatMotion;->low:F

    mul-float/2addr v2, v8

    add-float/2addr v3, v2

    mul-float/2addr v1, v3

    iget v2, p0, Lradiant/BeatMotion;->sway:F

    sub-float/2addr v1, v2

    const/high16 v2, 0x41b00000    # 22.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x40a00000    # 5.0f

    iget v3, p0, Lradiant/BeatMotion;->swaySpeed:F

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    .line 134
    iget v2, p0, Lradiant/BeatMotion;->swaySpeed:F

    mul-float/2addr v1, v0

    add-float/2addr v2, v1

    iput v2, p0, Lradiant/BeatMotion;->swaySpeed:F

    .line 135
    iget v1, p0, Lradiant/BeatMotion;->sway:F

    iget v2, p0, Lradiant/BeatMotion;->swaySpeed:F

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, -0x4059999a    # -1.3f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lradiant/BeatMotion;->sway:F

    .line 136
    iget v1, p0, Lradiant/BeatMotion;->flow:F

    const v2, 0x3d6147ae    # 0.055f

    iget v3, p0, Lradiant/BeatMotion;->energy:F

    mul-float/2addr v3, v2

    const v2, 0x3e2e147b    # 0.17f

    add-float/2addr v3, v2

    const v2, 0x3d23d70a    # 0.04f

    iget v4, p0, Lradiant/BeatMotion;->low:F

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    mul-float/2addr v0, v3

    add-float/2addr v1, v0

    iput v1, p0, Lradiant/BeatMotion;->flow:F

    .line 137
    iget v0, p0, Lradiant/BeatMotion;->flow:F

    const v1, 0x45c45800    # 6283.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1bd

    iget v0, p0, Lradiant/BeatMotion;->flow:F

    const v1, 0x45c4597c

    sub-float/2addr v0, v1

    iput v0, p0, Lradiant/BeatMotion;->flow:F

    .line 138
    :cond_1bd
    return-void
.end method
