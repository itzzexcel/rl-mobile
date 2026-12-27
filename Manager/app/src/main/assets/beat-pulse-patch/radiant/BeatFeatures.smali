.class final Lradiant/BeatFeatures;
.super Ljava/lang/Object;
.source "BeatFeatures.java"


# static fields
.field private static final COS:[F

.field static final HOP:I = 0x400

.field static final KEPT:I = 0x800

.field private static final ONSET_POINT:F = 0.44f

.field private static final SHAPE:[F

.field private static final SIN:[F

.field static final WINDOW:I = 0x800


# instance fields
.field private final air:[F

.field private final airFirst:I

.field private final airLast:I

.field private final bass:[F

.field private final bassFirst:I

.field private final bassLast:I

.field private volatile count:I

.field private final energy:[F

.field final framesPerSec:F

.field private hasPrevious:Z

.field private final im:[F

.field private final kick:[F

.field private final kickFirst:I

.field private final kickLast:I

.field private final previous:[F

.field private previousAir:F

.field private final rate:F

.field private final re:[F

.field private final ring:[F

.field private ringPos:I

.field private samples:J

.field private final voice:[F

.field private final voiceFirst:I


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 27
    const/16 v0, 0x800

    new-array v1, v0, [F

    sput-object v1, Lradiant/BeatFeatures;->SHAPE:[F

    .line 28
    const/16 v1, 0x400

    new-array v2, v1, [F

    sput-object v2, Lradiant/BeatFeatures;->COS:[F

    .line 29
    new-array v2, v1, [F

    sput-object v2, Lradiant/BeatFeatures;->SIN:[F

    .line 32
    const/4 v2, 0x0

    move v3, v2

    :goto_12
    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    if-ge v3, v0, :cond_39

    sget-object v6, Lradiant/BeatFeatures;->SHAPE:[F

    int-to-double v7, v3

    mul-double/2addr v7, v4

    const-wide v4, 0x409ffc0000000000L    # 2047.0

    div-double/2addr v7, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    const-wide v7, 0x3fdd70a3d70a3d71L    # 0.46

    mul-double/2addr v4, v7

    const-wide v7, 0x3fe147ae147ae148L    # 0.54

    sub-double/2addr v7, v4

    double-to-float v4, v7

    aput v4, v6, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 33
    :cond_39
    nop

    :goto_3a
    if-ge v2, v1, :cond_57

    .line 34
    sget-object v0, Lradiant/BeatFeatures;->COS:[F

    int-to-double v6, v2

    mul-double/2addr v6, v4

    const-wide/high16 v8, 0x40a0000000000000L    # 2048.0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v3, v8

    aput v3, v0, v2

    .line 35
    sget-object v0, Lradiant/BeatFeatures;->SIN:[F

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    neg-double v6, v6

    double-to-float v3, v6

    aput v3, v0, v2

    .line 33
    add-int/lit8 v2, v2, 0x1

    goto :goto_3a

    .line 37
    :cond_57
    return-void
.end method

.method constructor <init>(F)V
    .registers 5

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/16 v0, 0x800

    new-array v1, v0, [F

    iput-object v1, p0, Lradiant/BeatFeatures;->ring:[F

    .line 18
    new-array v1, v0, [F

    iput-object v1, p0, Lradiant/BeatFeatures;->kick:[F

    .line 19
    new-array v1, v0, [F

    iput-object v1, p0, Lradiant/BeatFeatures;->energy:[F

    .line 20
    new-array v1, v0, [F

    iput-object v1, p0, Lradiant/BeatFeatures;->bass:[F

    .line 21
    new-array v1, v0, [F

    iput-object v1, p0, Lradiant/BeatFeatures;->air:[F

    .line 22
    new-array v1, v0, [F

    iput-object v1, p0, Lradiant/BeatFeatures;->voice:[F

    .line 39
    new-array v1, v0, [F

    iput-object v1, p0, Lradiant/BeatFeatures;->re:[F

    .line 40
    new-array v0, v0, [F

    iput-object v0, p0, Lradiant/BeatFeatures;->im:[F

    .line 53
    iput p1, p0, Lradiant/BeatFeatures;->rate:F

    .line 54
    const/high16 v0, 0x44800000    # 1024.0f

    div-float v0, p1, v0

    iput v0, p0, Lradiant/BeatFeatures;->framesPerSec:F

    .line 55
    const/high16 v0, 0x45000000    # 2048.0f

    div-float/2addr p1, v0

    .line 56
    const/high16 v0, 0x420c0000    # 35.0f

    div-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lradiant/BeatFeatures;->kickFirst:I

    .line 57
    iget v0, p0, Lradiant/BeatFeatures;->kickFirst:I

    const/high16 v2, 0x43160000    # 150.0f

    div-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lradiant/BeatFeatures;->kickLast:I

    .line 58
    const/high16 v0, 0x42200000    # 40.0f

    div-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lradiant/BeatFeatures;->bassFirst:I

    .line 59
    iget v0, p0, Lradiant/BeatFeatures;->bassFirst:I

    const/high16 v2, 0x42f00000    # 120.0f

    div-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lradiant/BeatFeatures;->bassLast:I

    .line 60
    iget v0, p0, Lradiant/BeatFeatures;->kickLast:I

    add-int/2addr v0, v1

    new-array v0, v0, [F

    iput-object v0, p0, Lradiant/BeatFeatures;->previous:[F

    .line 61
    const/high16 v0, 0x43960000    # 300.0f

    div-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Lradiant/BeatFeatures;->voiceFirst:I

    .line 62
    const v0, 0x451c4000    # 2500.0f

    div-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Lradiant/BeatFeatures;->airFirst:I

    .line 63
    const v0, 0x461c4000    # 10000.0f

    div-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 v0, 0x3ff

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lradiant/BeatFeatures;->airLast:I

    .line 64
    return-void
.end method

.method private analyse()V
    .registers 13

    .line 108
    nop

    .line 109
    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v0

    :goto_4
    const/16 v3, 0x800

    if-ge v1, v3, :cond_23

    .line 110
    iget-object v4, p0, Lradiant/BeatFeatures;->ring:[F

    iget v5, p0, Lradiant/BeatFeatures;->ringPos:I

    add-int/2addr v5, v1

    rem-int/2addr v5, v3

    aget v3, v4, v5

    .line 111
    mul-float v4, v3, v3

    add-float/2addr v2, v4

    .line 112
    iget-object v4, p0, Lradiant/BeatFeatures;->re:[F

    sget-object v5, Lradiant/BeatFeatures;->SHAPE:[F

    aget v5, v5, v1

    mul-float/2addr v3, v5

    aput v3, v4, v1

    .line 113
    iget-object v3, p0, Lradiant/BeatFeatures;->im:[F

    aput v0, v3, v1

    .line 109
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 115
    :cond_23
    invoke-direct {p0}, Lradiant/BeatFeatures;->transform()V

    .line 116
    nop

    .line 117
    iget v1, p0, Lradiant/BeatFeatures;->kickFirst:I

    move v4, v0

    :goto_2a
    iget v5, p0, Lradiant/BeatFeatures;->kickLast:I

    const/high16 v6, 0x3f800000    # 1.0f

    if-gt v1, v5, :cond_50

    .line 118
    const/high16 v5, 0x42c80000    # 100.0f

    invoke-direct {p0, v1}, Lradiant/BeatFeatures;->magnitude(I)F

    move-result v7

    mul-float/2addr v7, v5

    add-float/2addr v7, v6

    float-to-double v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->log(D)D

    move-result-wide v5

    double-to-float v5, v5

    .line 119
    iget-object v6, p0, Lradiant/BeatFeatures;->previous:[F

    aget v6, v6, v1

    sub-float v6, v5, v6

    invoke-static {v0, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    add-float/2addr v4, v6

    .line 120
    iget-object v6, p0, Lradiant/BeatFeatures;->previous:[F

    aput v5, v6, v1

    .line 117
    add-int/lit8 v1, v1, 0x1

    goto :goto_2a

    .line 122
    :cond_50
    nop

    .line 123
    iget v1, p0, Lradiant/BeatFeatures;->bassFirst:I

    move v5, v0

    :goto_54
    iget v7, p0, Lradiant/BeatFeatures;->bassLast:I

    if-gt v1, v7, :cond_61

    .line 124
    invoke-direct {p0, v1}, Lradiant/BeatFeatures;->magnitude(I)F

    move-result v7

    .line 125
    mul-float/2addr v7, v7

    add-float/2addr v5, v7

    .line 123
    add-int/lit8 v1, v1, 0x1

    goto :goto_54

    .line 127
    :cond_61
    nop

    .line 128
    iget v1, p0, Lradiant/BeatFeatures;->voiceFirst:I

    move v7, v0

    :goto_65
    iget v8, p0, Lradiant/BeatFeatures;->airFirst:I

    if-ge v1, v8, :cond_72

    .line 129
    invoke-direct {p0, v1}, Lradiant/BeatFeatures;->magnitude(I)F

    move-result v8

    .line 130
    mul-float/2addr v8, v8

    add-float/2addr v7, v8

    .line 128
    add-int/lit8 v1, v1, 0x1

    goto :goto_65

    .line 132
    :cond_72
    nop

    .line 133
    iget v1, p0, Lradiant/BeatFeatures;->airFirst:I

    move v8, v0

    :goto_76
    iget v9, p0, Lradiant/BeatFeatures;->airLast:I

    if-gt v1, v9, :cond_82

    invoke-direct {p0, v1}, Lradiant/BeatFeatures;->magnitude(I)F

    move-result v9

    add-float/2addr v8, v9

    add-int/lit8 v1, v1, 0x1

    goto :goto_76

    .line 134
    :cond_82
    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v8, v1

    iget v1, p0, Lradiant/BeatFeatures;->airLast:I

    iget v9, p0, Lradiant/BeatFeatures;->airFirst:I

    sub-int/2addr v1, v9

    const/4 v9, 0x1

    add-int/2addr v1, v9

    int-to-float v1, v1

    div-float/2addr v8, v1

    add-float/2addr v8, v6

    float-to-double v10, v8

    invoke-static {v10, v11}, Ljava/lang/Math;->log(D)D

    move-result-wide v10

    double-to-float v1, v10

    .line 135
    iget v6, p0, Lradiant/BeatFeatures;->count:I

    rem-int/2addr v6, v3

    .line 136
    iget-object v3, p0, Lradiant/BeatFeatures;->voice:[F

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    double-to-float v7, v7

    invoke-static {v7}, Lradiant/BeatFeatures;->finite(F)F

    move-result v7

    aput v7, v3, v6

    .line 137
    iget-object v3, p0, Lradiant/BeatFeatures;->air:[F

    iget-boolean v7, p0, Lradiant/BeatFeatures;->hasPrevious:Z

    if-eqz v7, :cond_b5

    iget v7, p0, Lradiant/BeatFeatures;->previousAir:F

    sub-float v7, v1, v7

    invoke-static {v0, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    goto :goto_b6

    :cond_b5
    move v7, v0

    :goto_b6
    invoke-static {v7}, Lradiant/BeatFeatures;->finite(F)F

    move-result v7

    aput v7, v3, v6

    .line 138
    iput v1, p0, Lradiant/BeatFeatures;->previousAir:F

    .line 139
    iget-object v1, p0, Lradiant/BeatFeatures;->kick:[F

    iget-boolean v3, p0, Lradiant/BeatFeatures;->hasPrevious:Z

    if-eqz v3, :cond_cd

    iget v0, p0, Lradiant/BeatFeatures;->kickLast:I

    iget v3, p0, Lradiant/BeatFeatures;->kickFirst:I

    sub-int/2addr v0, v3

    add-int/2addr v0, v9

    int-to-float v0, v0

    div-float v0, v4, v0

    :cond_cd
    invoke-static {v0}, Lradiant/BeatFeatures;->finite(F)F

    move-result v0

    aput v0, v1, v6

    .line 140
    iget-object v0, p0, Lradiant/BeatFeatures;->energy:[F

    const/high16 v1, 0x45000000    # 2048.0f

    div-float/2addr v2, v1

    float-to-double v1, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    invoke-static {v1}, Lradiant/BeatFeatures;->finite(F)F

    move-result v1

    aput v1, v0, v6

    .line 141
    iget-object v0, p0, Lradiant/BeatFeatures;->bass:[F

    float-to-double v1, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    invoke-static {v1}, Lradiant/BeatFeatures;->finite(F)F

    move-result v1

    aput v1, v0, v6

    .line 142
    iput-boolean v9, p0, Lradiant/BeatFeatures;->hasPrevious:Z

    .line 143
    iget v0, p0, Lradiant/BeatFeatures;->count:I

    add-int/2addr v0, v9

    iput v0, p0, Lradiant/BeatFeatures;->count:I

    .line 144
    return-void
.end method

.method private static finite(F)F
    .registers 3

    .line 147
    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-ltz v1, :cond_d

    const v1, 0x49742400    # 1000000.0f

    cmpg-float v1, p0, v1

    if-gez v1, :cond_d

    goto :goto_e

    :cond_d
    move p0, v0

    :goto_e
    return p0
.end method

.method private magnitude(I)F
    .registers 5

    .line 151
    iget-object v0, p0, Lradiant/BeatFeatures;->re:[F

    aget v0, v0, p1

    iget-object v1, p0, Lradiant/BeatFeatures;->re:[F

    aget v1, v1, p1

    mul-float/2addr v0, v1

    iget-object v1, p0, Lradiant/BeatFeatures;->im:[F

    aget v1, v1, p1

    iget-object v2, p0, Lradiant/BeatFeatures;->im:[F

    aget p1, v2, p1

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p1, v0

    const/high16 v0, 0x45000000    # 2048.0f

    div-float/2addr p1, v0

    return p1
.end method

.method private readable(I)Z
    .registers 3

    .line 91
    iget v0, p0, Lradiant/BeatFeatures;->count:I

    .line 92
    if-ltz p1, :cond_e

    if-ge p1, v0, :cond_e

    add-int/lit16 v0, v0, -0x800

    add-int/lit8 v0, v0, 0x8

    if-le p1, v0, :cond_e

    const/4 p1, 0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    return p1
.end method

.method private transform()V
    .registers 14

    .line 155
    const/4 v0, 0x1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    const/16 v3, 0x800

    if-ge v0, v3, :cond_27

    .line 156
    const/16 v3, 0x400

    .line 157
    :goto_9
    and-int v4, v2, v3

    if-eqz v4, :cond_11

    xor-int/2addr v2, v3

    shr-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 158
    :cond_11
    xor-int/2addr v2, v3

    .line 159
    if-ge v0, v2, :cond_24

    .line 160
    iget-object v3, p0, Lradiant/BeatFeatures;->re:[F

    aget v3, v3, v0

    .line 161
    iget-object v4, p0, Lradiant/BeatFeatures;->re:[F

    iget-object v5, p0, Lradiant/BeatFeatures;->re:[F

    aget v5, v5, v2

    aput v5, v4, v0

    .line 162
    iget-object v4, p0, Lradiant/BeatFeatures;->re:[F

    aput v3, v4, v2

    .line 155
    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 165
    :cond_27
    const/4 v0, 0x2

    :goto_28
    if-gt v0, v3, :cond_80

    .line 166
    shr-int/lit8 v2, v0, 0x1

    .line 167
    div-int v4, v3, v0

    .line 168
    move v5, v1

    :goto_2f
    if-ge v5, v3, :cond_7d

    .line 169
    move v6, v1

    :goto_32
    if-ge v6, v2, :cond_7b

    .line 170
    sget-object v7, Lradiant/BeatFeatures;->COS:[F

    mul-int v8, v6, v4

    aget v7, v7, v8

    .line 171
    sget-object v9, Lradiant/BeatFeatures;->SIN:[F

    aget v8, v9, v8

    .line 172
    add-int v9, v5, v6

    .line 173
    add-int v10, v9, v2

    .line 174
    iget-object v11, p0, Lradiant/BeatFeatures;->re:[F

    aget v11, v11, v10

    mul-float/2addr v11, v7

    iget-object v12, p0, Lradiant/BeatFeatures;->im:[F

    aget v12, v12, v10

    mul-float/2addr v12, v8

    sub-float/2addr v11, v12

    .line 175
    iget-object v12, p0, Lradiant/BeatFeatures;->re:[F

    aget v12, v12, v10

    mul-float/2addr v12, v8

    iget-object v8, p0, Lradiant/BeatFeatures;->im:[F

    aget v8, v8, v10

    mul-float/2addr v8, v7

    add-float/2addr v12, v8

    .line 176
    iget-object v7, p0, Lradiant/BeatFeatures;->re:[F

    iget-object v8, p0, Lradiant/BeatFeatures;->re:[F

    aget v8, v8, v9

    sub-float/2addr v8, v11

    aput v8, v7, v10

    .line 177
    iget-object v7, p0, Lradiant/BeatFeatures;->im:[F

    iget-object v8, p0, Lradiant/BeatFeatures;->im:[F

    aget v8, v8, v9

    sub-float/2addr v8, v12

    aput v8, v7, v10

    .line 178
    iget-object v7, p0, Lradiant/BeatFeatures;->re:[F

    aget v8, v7, v9

    add-float/2addr v8, v11

    aput v8, v7, v9

    .line 179
    iget-object v7, p0, Lradiant/BeatFeatures;->im:[F

    aget v8, v7, v9

    add-float/2addr v8, v12

    aput v8, v7, v9

    .line 169
    add-int/lit8 v6, v6, 0x1

    goto :goto_32

    .line 168
    :cond_7b
    add-int/2addr v5, v0

    goto :goto_2f

    .line 165
    :cond_7d
    shl-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 183
    :cond_80
    return-void
.end method


# virtual methods
.method add(F)V
    .registers 6

    .line 101
    iget-object v0, p0, Lradiant/BeatFeatures;->ring:[F

    iget v1, p0, Lradiant/BeatFeatures;->ringPos:I

    aput p1, v0, v1

    .line 102
    iget p1, p0, Lradiant/BeatFeatures;->ringPos:I

    add-int/lit8 p1, p1, 0x1

    rem-int/lit16 p1, p1, 0x800

    iput p1, p0, Lradiant/BeatFeatures;->ringPos:I

    .line 103
    iget-wide v0, p0, Lradiant/BeatFeatures;->samples:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lradiant/BeatFeatures;->samples:J

    .line 104
    iget-wide v0, p0, Lradiant/BeatFeatures;->samples:J

    const-wide/16 v2, 0x800

    cmp-long p1, v0, v2

    if-ltz p1, :cond_2c

    iget-wide v0, p0, Lradiant/BeatFeatures;->samples:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x400

    rem-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-nez p1, :cond_2c

    invoke-direct {p0}, Lradiant/BeatFeatures;->analyse()V

    .line 105
    :cond_2c
    return-void
.end method

.method air(I)F
    .registers 3

    .line 87
    invoke-direct {p0, p1}, Lradiant/BeatFeatures;->readable(I)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lradiant/BeatFeatures;->air:[F

    rem-int/lit16 p1, p1, 0x800

    aget p1, v0, p1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    return p1
.end method

.method bass(I)F
    .registers 3

    .line 79
    invoke-direct {p0, p1}, Lradiant/BeatFeatures;->readable(I)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lradiant/BeatFeatures;->bass:[F

    rem-int/lit16 p1, p1, 0x800

    aget p1, v0, p1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    return p1
.end method

.method count()I
    .registers 2

    .line 67
    iget v0, p0, Lradiant/BeatFeatures;->count:I

    return v0
.end method

.method energy(I)F
    .registers 3

    .line 75
    invoke-direct {p0, p1}, Lradiant/BeatFeatures;->readable(I)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lradiant/BeatFeatures;->energy:[F

    rem-int/lit16 p1, p1, 0x800

    aget p1, v0, p1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    return p1
.end method

.method frameAt(D)D
    .registers 5

    .line 97
    iget v0, p0, Lradiant/BeatFeatures;->rate:F

    float-to-double v0, v0

    mul-double/2addr p1, v0

    const-wide v0, 0x408c28f5c0000000L    # 901.1199951171875

    sub-double/2addr p1, v0

    const-wide/high16 v0, 0x4090000000000000L    # 1024.0

    div-double/2addr p1, v0

    return-wide p1
.end method

.method kick(I)F
    .registers 3

    .line 71
    invoke-direct {p0, p1}, Lradiant/BeatFeatures;->readable(I)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lradiant/BeatFeatures;->kick:[F

    rem-int/lit16 p1, p1, 0x800

    aget p1, v0, p1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    return p1
.end method

.method voice(I)F
    .registers 3

    .line 83
    invoke-direct {p0, p1}, Lradiant/BeatFeatures;->readable(I)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lradiant/BeatFeatures;->voice:[F

    rem-int/lit16 p1, p1, 0x800

    aget p1, v0, p1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    return p1
.end method
