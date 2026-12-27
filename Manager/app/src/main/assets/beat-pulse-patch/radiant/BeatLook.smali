.class final Lradiant/BeatLook;
.super Ljava/lang/Object;
.source "BeatLook.java"


# instance fields
.field final blur:F

.field final ceiling:F

.field final dark:F

.field final light:F

.field final many:F

.field final mean:[F

.field final one:F


# direct methods
.method private constructor <init>([FFFFFFF)V
    .registers 8

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lradiant/BeatLook;->mean:[F

    .line 30
    iput p2, p0, Lradiant/BeatLook;->light:F

    .line 31
    iput p3, p0, Lradiant/BeatLook;->one:F

    .line 32
    iput p4, p0, Lradiant/BeatLook;->dark:F

    .line 33
    iput p5, p0, Lradiant/BeatLook;->many:F

    .line 34
    iput p6, p0, Lradiant/BeatLook;->ceiling:F

    .line 35
    iput p7, p0, Lradiant/BeatLook;->blur:F

    .line 36
    return-void
.end method

.method private static mix(FFF)F
    .registers 3

    .line 94
    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method static none()Lradiant/BeatLook;
    .registers 8

    .line 40
    new-instance v0, Lradiant/BeatLook;

    const/4 v1, 0x3

    new-array v1, v1, [F

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v7}, Lradiant/BeatLook;-><init>([FFFFFFF)V

    return-object v0
.end method

.method static of([I)Lradiant/BeatLook;
    .registers 36

    .line 45
    move-object/from16 v0, p0

    const/4 v1, 0x3

    new-array v2, v1, [D

    .line 46
    new-array v3, v1, [D

    .line 47
    nop

    .line 48
    array-length v4, v0

    const-wide/16 v5, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    :goto_12
    const/16 v17, 0x0

    if-ge v8, v4, :cond_b3

    aget v15, v0, v8

    .line 49
    nop

    .line 50
    shr-int/lit8 v7, v15, 0x10

    and-int/lit16 v7, v7, 0xff

    shr-int/lit8 v1, v15, 0x8

    and-int/lit16 v1, v1, 0xff

    move-object/from16 v21, v2

    and-int/lit16 v2, v15, 0xff

    move-object/from16 v22, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 51
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 52
    sub-int/2addr v3, v1

    int-to-double v1, v3

    const-wide v23, 0x406fe00000000000L    # 255.0

    div-double v1, v1, v23

    add-double/2addr v9, v1

    .line 53
    move/from16 v1, v17

    const-wide/16 v2, 0x0

    :goto_45
    const/4 v7, 0x3

    if-ge v1, v7, :cond_78

    .line 54
    mul-int/lit8 v7, v1, 0x8

    rsub-int/lit8 v7, v7, 0x10

    shr-int v7, v15, v7

    and-int/lit16 v7, v7, 0xff

    move-wide/from16 v25, v2

    int-to-double v2, v7

    div-double v2, v2, v23

    .line 55
    aget-wide v27, v21, v1

    add-double v27, v27, v2

    aput-wide v27, v21, v1

    .line 56
    if-nez v1, :cond_63

    const-wide v27, 0x3fd322d0e5604189L    # 0.299

    goto :goto_71

    :cond_63
    const/4 v7, 0x1

    if-ne v1, v7, :cond_6c

    const-wide v27, 0x3fe2c8b439581062L    # 0.587

    goto :goto_71

    :cond_6c
    const-wide v27, 0x3fbd2f1a9fbe76c9L    # 0.114

    :goto_71
    mul-double v2, v2, v27

    add-double v2, v25, v2

    .line 53
    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    .line 58
    :cond_78
    move-wide/from16 v25, v2

    .line 59
    move/from16 v1, v17

    const-wide/16 v2, 0x0

    :goto_7e
    const/4 v7, 0x3

    if-ge v1, v7, :cond_9e

    .line 60
    mul-int/lit8 v7, v1, 0x8

    rsub-int/lit8 v7, v7, 0x10

    shr-int v7, v15, v7

    and-int/lit16 v7, v7, 0xff

    move/from16 v16, v1

    move-wide/from16 v27, v2

    int-to-double v1, v7

    div-double v1, v1, v23

    sub-double v1, v1, v25

    .line 61
    aget-wide v29, v22, v16

    add-double v29, v29, v1

    aput-wide v29, v22, v16

    .line 62
    mul-double/2addr v1, v1

    add-double v2, v27, v1

    .line 59
    add-int/lit8 v1, v16, 0x1

    goto :goto_7e

    .line 64
    :cond_9e
    move-wide/from16 v27, v2

    invoke-static/range {v27 .. v28}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    add-double/2addr v5, v1

    .line 65
    add-double v11, v11, v25

    .line 66
    mul-double v2, v25, v25

    add-double/2addr v13, v2

    .line 48
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v2, v21

    move-object/from16 v3, v22

    const/4 v1, 0x3

    goto/16 :goto_12

    .line 68
    :cond_b3
    move-object/from16 v21, v2

    move-object/from16 v22, v3

    array-length v0, v0

    const/4 v7, 0x1

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 69
    const/4 v7, 0x3

    new-array v1, v7, [F

    .line 70
    move/from16 v2, v17

    :goto_c2
    if-ge v2, v7, :cond_cf

    aget-wide v3, v21, v2

    int-to-double v7, v0

    div-double/2addr v3, v7

    double-to-float v3, v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    const/4 v7, 0x3

    goto :goto_c2

    .line 71
    :cond_cf
    int-to-double v2, v0

    div-double v27, v11, v2

    .line 72
    div-double/2addr v13, v2

    mul-double v7, v27, v27

    sub-double/2addr v13, v7

    const-wide/16 v7, 0x0

    invoke-static {v7, v8, v13, v14}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v33

    .line 73
    const-wide/high16 v23, 0x3fe0000000000000L    # 0.5

    const-wide v25, 0x3fe70a3d70a3d70aL    # 0.72

    invoke-static/range {v23 .. v28}, Lradiant/BeatLook;->step(DDD)F

    move-result v0

    .line 74
    const-wide v23, 0x3faeb851eb851eb8L    # 0.06

    const-wide v25, 0x3fc999999999999aL    # 0.2

    invoke-static/range {v23 .. v28}, Lradiant/BeatLook;->step(DDD)F

    move-result v4

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v4, v7, v4

    .line 75
    const-wide v29, 0x3fb47ae147ae147bL    # 0.08

    const-wide v31, 0x3fc5c28f5c28f5c3L    # 0.17

    invoke-static/range {v29 .. v34}, Lradiant/BeatLook;->step(DDD)F

    move-result v8

    sub-float v8, v7, v8

    const-wide v23, 0x3fd999999999999aL    # 0.4

    const-wide v25, 0x3fe28f5c28f5c28fL    # 0.58

    invoke-static/range {v23 .. v28}, Lradiant/BeatLook;->step(DDD)F

    move-result v11

    sub-float v11, v7, v11

    mul-float/2addr v8, v11

    sub-float v11, v7, v4

    mul-float v26, v8, v11

    .line 77
    aget-wide v11, v22, v17

    aget-wide v13, v22, v17

    mul-double/2addr v11, v13

    const/16 v16, 0x1

    aget-wide v13, v22, v16

    aget-wide v15, v22, v16

    mul-double/2addr v13, v15

    add-double/2addr v11, v13

    const/4 v8, 0x2

    aget-wide v13, v22, v8

    aget-wide v15, v22, v8

    mul-double/2addr v13, v15

    add-double/2addr v11, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    const-wide v13, 0x3f50624dd2f1a9fcL    # 0.001

    mul-double/2addr v13, v2

    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v15

    div-double/2addr v11, v15

    move/from16 p0, v7

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    sub-double v19, v7, v11

    .line 78
    const-wide v15, 0x3fc3333333333333L    # 0.15

    const-wide v17, 0x3fdccccccccccccdL    # 0.45

    invoke-static/range {v15 .. v20}, Lradiant/BeatLook;->step(DDD)F

    move-result v11

    const-wide v17, 0x3fb70a3d70a3d70aL    # 0.09

    div-double v19, v5, v2

    const-wide v15, 0x3f9eb851eb851eb8L    # 0.03

    invoke-static/range {v15 .. v20}, Lradiant/BeatLook;->step(DDD)F

    move-result v5

    mul-float v28, v11, v5

    .line 79
    const-wide v5, 0x3fcd70a3d70a3d71L    # 0.23

    mul-double/2addr v2, v5

    invoke-static {v13, v14, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    div-double/2addr v2, v5

    .line 80
    mul-double/2addr v2, v2

    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    double-to-float v2, v2

    .line 81
    const-wide v29, 0x3fcc28f5c28f5c29L    # 0.22

    const-wide v31, 0x3fd70a3d70a3d70aL    # 0.36

    invoke-static/range {v29 .. v34}, Lradiant/BeatLook;->step(DDD)F

    move-result v3

    const v5, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v5

    add-float v3, v3, p0

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v5, v5, v28

    add-float v5, v5, p0

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v30

    .line 82
    new-instance v23, Lradiant/BeatLook;

    move/from16 v25, v0

    move-object/from16 v24, v1

    move/from16 v29, v2

    move/from16 v27, v4

    invoke-direct/range {v23 .. v30}, Lradiant/BeatLook;-><init>([FFFFFFF)V

    return-object v23
.end method

.method private static step(DDD)F
    .registers 6

    .line 98
    sub-double/2addr p4, p0

    sub-double/2addr p2, p0

    div-double/2addr p4, p2

    const-wide/high16 p0, 0x3ff0000000000000L    # 1.0

    invoke-static {p0, p1, p4, p5}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    const-wide/16 p2, 0x0

    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    .line 99
    mul-double p2, p0, p0

    const-wide/high16 p4, 0x4000000000000000L    # 2.0

    mul-double/2addr p0, p4

    const-wide/high16 p4, 0x4008000000000000L    # 3.0

    sub-double/2addr p4, p0

    mul-double/2addr p2, p4

    double-to-float p0, p2

    return p0
.end method


# virtual methods
.method towards(Lradiant/BeatLook;F)Lradiant/BeatLook;
    .registers 12

    .line 87
    const/4 v0, 0x3

    new-array v2, v0, [F

    .line 88
    const/4 v1, 0x0

    :goto_4
    if-ge v1, v0, :cond_17

    iget-object v3, p0, Lradiant/BeatLook;->mean:[F

    aget v3, v3, v1

    iget-object v4, p1, Lradiant/BeatLook;->mean:[F

    aget v4, v4, v1

    invoke-static {v3, v4, p2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 89
    :cond_17
    new-instance v1, Lradiant/BeatLook;

    iget v0, p0, Lradiant/BeatLook;->light:F

    iget v3, p1, Lradiant/BeatLook;->light:F

    invoke-static {v0, v3, p2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v3

    iget v0, p0, Lradiant/BeatLook;->one:F

    iget v4, p1, Lradiant/BeatLook;->one:F

    invoke-static {v0, v4, p2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v4

    iget v0, p0, Lradiant/BeatLook;->dark:F

    iget v5, p1, Lradiant/BeatLook;->dark:F

    invoke-static {v0, v5, p2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v5

    iget v0, p0, Lradiant/BeatLook;->many:F

    iget v6, p1, Lradiant/BeatLook;->many:F

    .line 90
    invoke-static {v0, v6, p2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v6

    iget v0, p0, Lradiant/BeatLook;->ceiling:F

    iget v7, p1, Lradiant/BeatLook;->ceiling:F

    invoke-static {v0, v7, p2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v7

    iget v0, p0, Lradiant/BeatLook;->blur:F

    iget p1, p1, Lradiant/BeatLook;->blur:F

    invoke-static {v0, p1, p2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v8

    invoke-direct/range {v1 .. v8}, Lradiant/BeatLook;-><init>([FFFFFFF)V

    .line 89
    return-object v1
.end method
