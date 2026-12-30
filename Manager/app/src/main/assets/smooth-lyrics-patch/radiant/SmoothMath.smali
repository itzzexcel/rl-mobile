.class final Lradiant/SmoothMath;
.super Ljava/lang/Object;
.source "SmoothMath.java"


# static fields
.field static final FADE_MS:D = 350.0

.field static final LIFT_MS:D = 650.0

.field static final SCROLL_MS:D = 450.0

.field static final STAGGER_MS:D = 35.0


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static at([D[D[DID)D
    .registers 24

    .line 85
    const/4 v0, 0x0

    aget-wide v1, p0, v0

    cmpg-double v1, p4, v1

    if-gtz v1, :cond_a

    aget-wide v0, p1, v0

    return-wide v0

    .line 86
    :cond_a
    add-int/lit8 v1, p3, -0x1

    aget-wide v2, p0, v1

    cmpl-double v2, p4, v2

    if-ltz v2, :cond_15

    aget-wide v0, p1, v1

    return-wide v0

    .line 87
    :cond_15
    nop

    .line 88
    :goto_16
    add-int/lit8 v1, p3, -0x2

    if-ge v0, v1, :cond_24

    add-int/lit8 v1, v0, 0x1

    aget-wide v2, p0, v1

    cmpl-double v2, p4, v2

    if-ltz v2, :cond_24

    move v0, v1

    goto :goto_16

    .line 89
    :cond_24
    add-int/lit8 v1, v0, 0x1

    aget-wide v2, p0, v1

    aget-wide v4, p0, v0

    sub-double/2addr v2, v4

    const-wide v4, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    .line 90
    aget-wide v4, p0, v0

    sub-double v4, p4, v4

    div-double/2addr v4, v2

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    .line 91
    mul-double v8, v4, v4

    mul-double v10, v8, v4

    .line 92
    const-wide/high16 v12, 0x4000000000000000L    # 2.0

    mul-double v14, v10, v12

    const-wide/high16 v16, 0x4008000000000000L    # 3.0

    mul-double v16, v16, v8

    sub-double v14, v14, v16

    add-double/2addr v14, v6

    aget-wide v6, p1, v0

    mul-double/2addr v14, v6

    mul-double/2addr v12, v8

    sub-double v6, v10, v12

    add-double/2addr v6, v4

    mul-double/2addr v6, v2

    aget-wide v4, p2, v0

    mul-double/2addr v6, v4

    add-double/2addr v14, v6

    const-wide/high16 v4, -0x4000000000000000L    # -2.0

    mul-double/2addr v4, v10

    add-double v4, v4, v16

    aget-wide v6, p1, v1

    mul-double/2addr v4, v6

    add-double/2addr v14, v4

    sub-double/2addr v10, v8

    mul-double/2addr v10, v2

    aget-wide v0, p2, v1

    mul-double/2addr v10, v0

    add-double/2addr v14, v10

    return-wide v14
.end method

.method static bezier(FFFFF)F
    .registers 12

    .line 47
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    return v0

    .line 48
    :cond_6
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, p0, v1

    if-ltz v2, :cond_d

    return v1

    .line 49
    :cond_d
    nop

    .line 50
    const/4 v2, 0x0

    move v3, p0

    :goto_10
    const/16 v4, 0x14

    if-ge v2, v4, :cond_35

    .line 51
    invoke-static {v3, p1, p3}, Lradiant/SmoothMath;->curve(FFF)F

    move-result v4

    .line 52
    sub-float v5, v4, p0

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v6, 0x3727c5ac    # 1.0E-5f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_26

    goto :goto_35

    .line 53
    :cond_26
    cmpg-float v4, v4, p0

    if-gez v4, :cond_2c

    move v0, v3

    goto :goto_2d

    :cond_2c
    move v1, v3

    .line 54
    :goto_2d
    add-float v3, v0, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    .line 50
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 56
    :cond_35
    :goto_35
    invoke-static {v3, p2, p4}, Lradiant/SmoothMath;->curve(FFF)F

    move-result p0

    return p0
.end method

.method static clamp(D)F
    .registers 4

    .line 28
    const-wide/16 v0, 0x0

    cmpg-double v0, p0, v0

    if-gtz v0, :cond_8

    const/4 p0, 0x0

    goto :goto_12

    :cond_8
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, p0, v0

    if-ltz v0, :cond_11

    const/high16 p0, 0x3f800000    # 1.0f

    goto :goto_12

    :cond_11
    double-to-float p0, p0

    :goto_12
    return p0
.end method

.method private static curve(FFF)F
    .registers 5

    .line 60
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p0

    .line 61
    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v0

    mul-float/2addr v0, v1

    mul-float/2addr v0, p0

    mul-float/2addr v0, p1

    mul-float/2addr v1, p0

    mul-float/2addr v1, p0

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    mul-float p1, p0, p0

    mul-float/2addr p1, p0

    add-float/2addr v0, p1

    return v0
.end method

.method static ease(D)F
    .registers 3

    .line 41
    invoke-static {p0, p1}, Lradiant/SmoothMath;->clamp(D)F

    move-result p0

    .line 42
    mul-float p1, p0, p0

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p0, v0

    const/high16 v0, 0x40400000    # 3.0f

    sub-float/2addr v0, p0

    mul-float/2addr p1, v0

    return p1
.end method

.method static last(JJJ)J
    .registers 10

    .line 18
    const-wide/16 v0, 0x190

    cmp-long v0, p2, v0

    if-ltz v0, :cond_1e

    cmp-long v0, p4, p0

    if-gtz v0, :cond_b

    goto :goto_1e

    .line 19
    :cond_b
    const-wide/16 v0, 0x6

    mul-long/2addr v0, p2

    const-wide/16 v2, 0xa

    div-long/2addr v0, v2

    sub-long/2addr p4, p0

    const-wide/16 p0, 0x1e0

    sub-long/2addr p4, p0

    invoke-static {v0, v1, p4, p5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    return-wide p0

    .line 18
    :cond_1e
    :goto_1e
    return-wide p2
.end method

.method static lift(D)F
    .registers 5

    .line 37
    const-wide v0, 0x4084500000000000L    # 650.0

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Lradiant/SmoothMath;->clamp(D)F

    move-result p0

    const/high16 p1, 0x3f000000    # 0.5f

    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v1, 0x3e800000    # 0.25f

    const v2, 0x3e4ccccd    # 0.2f

    invoke-static {p0, v1, v2, p1, v0}, Lradiant/SmoothMath;->bezier(FFFFF)F

    move-result p0

    return p0
.end method

.method static scroll(D)F
    .registers 5

    .line 33
    const-wide v0, 0x407c200000000000L    # 450.0

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Lradiant/SmoothMath;->clamp(D)F

    move-result p0

    const/4 p1, 0x0

    const v0, 0x3f666666    # 0.9f

    const v1, 0x3ecccccd    # 0.4f

    const v2, 0x3e4ccccd    # 0.2f

    invoke-static {p0, v1, v2, p1, v0}, Lradiant/SmoothMath;->bezier(FFFFF)F

    move-result p0

    return p0
.end method

.method static slopes([D[DI)[D
    .registers 16

    .line 69
    new-array v0, p2, [D

    .line 70
    const/4 v1, 0x2

    if-ge p2, v1, :cond_6

    return-object v0

    .line 71
    :cond_6
    add-int/lit8 v2, p2, -0x1

    new-array v3, v2, [D

    .line 72
    const/4 v4, 0x0

    move v5, v4

    :goto_c
    if-ge v5, v2, :cond_28

    add-int/lit8 v6, v5, 0x1

    aget-wide v7, p1, v6

    aget-wide v9, p1, v5

    sub-double/2addr v7, v9

    aget-wide v9, p0, v6

    aget-wide v11, p0, v5

    sub-double/2addr v9, v11

    const-wide v11, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v9

    div-double/2addr v7, v9

    aput-wide v7, v3, v5

    move v5, v6

    goto :goto_c

    .line 73
    :cond_28
    aget-wide v5, v3, v4

    aput-wide v5, v0, v4

    .line 74
    sub-int/2addr p2, v1

    aget-wide p1, v3, p2

    aput-wide p1, v0, v2

    .line 75
    const/4 p1, 0x1

    :goto_32
    if-ge p1, v2, :cond_64

    .line 76
    add-int/lit8 p2, p1, -0x1

    aget-wide v4, v3, p2

    aget-wide v6, v3, p1

    mul-double/2addr v4, v6

    const-wide/16 v6, 0x0

    cmpg-double v1, v4, v6

    if-gtz v1, :cond_42

    goto :goto_61

    .line 77
    :cond_42
    aget-wide v4, p0, p1

    aget-wide v6, p0, p2

    sub-double/2addr v4, v6

    add-int/lit8 v1, p1, 0x1

    aget-wide v6, p0, v1

    aget-wide v8, p0, p1

    sub-double/2addr v6, v8

    .line 78
    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double v10, v6, v8

    add-double/2addr v10, v4

    mul-double/2addr v4, v8

    add-double/2addr v6, v4

    .line 79
    add-double v4, v10, v6

    aget-wide v8, v3, p2

    div-double/2addr v10, v8

    aget-wide v8, v3, p1

    div-double/2addr v6, v8

    add-double/2addr v10, v6

    div-double/2addr v4, v10

    aput-wide v4, v0, p1

    .line 75
    :goto_61
    add-int/lit8 p1, p1, 0x1

    goto :goto_32

    .line 81
    :cond_64
    return-object v0
.end method

.method static turn(DDDD)D
    .registers 8

    .line 24
    sub-double p4, p2, p4

    add-double/2addr p0, p6

    invoke-static {p4, p5, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    return-wide p0
.end method
