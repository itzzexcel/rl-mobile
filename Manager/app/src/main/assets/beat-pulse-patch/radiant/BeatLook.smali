.class final Lradiant/BeatLook;
.super Ljava/lang/Object;
.source "BeatLook.java"


# instance fields
.field final blur:F

.field final ceiling:F

.field final dark:F

.field final deep:F

.field final foot:F

.field final gain:F

.field final lean:F

.field final light:F

.field final many:F

.field final mean:[F

.field final one:F

.field final pivot:F

.field final shade:[F


# direct methods
.method private constructor <init>([FFFFFFFFFFFF[F)V
    .registers 14

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lradiant/BeatLook;->mean:[F

    .line 46
    iput p2, p0, Lradiant/BeatLook;->light:F

    .line 47
    iput p3, p0, Lradiant/BeatLook;->one:F

    .line 48
    iput p4, p0, Lradiant/BeatLook;->dark:F

    .line 49
    iput p5, p0, Lradiant/BeatLook;->many:F

    .line 50
    iput p6, p0, Lradiant/BeatLook;->ceiling:F

    .line 51
    iput p7, p0, Lradiant/BeatLook;->blur:F

    .line 52
    iput p8, p0, Lradiant/BeatLook;->gain:F

    .line 53
    iput p9, p0, Lradiant/BeatLook;->foot:F

    .line 54
    iput p10, p0, Lradiant/BeatLook;->lean:F

    .line 55
    iput p11, p0, Lradiant/BeatLook;->deep:F

    .line 56
    iput p12, p0, Lradiant/BeatLook;->pivot:F

    .line 57
    iput-object p13, p0, Lradiant/BeatLook;->shade:[F

    .line 58
    return-void
.end method

.method private average([I[F)F
    .registers 27

    .line 124
    move-object/from16 v0, p1

    array-length v1, v0

    int-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    .line 125
    const/16 v2, 0x10

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 126
    if-eqz v3, :cond_12e

    mul-int v4, v1, v1

    array-length v5, v0

    if-eq v4, v5, :cond_1e

    move-object/from16 v2, p0

    goto/16 :goto_130

    .line 127
    :cond_1e
    mul-int v4, v3, v3

    const/4 v5, 0x2

    new-array v5, v5, [I

    const/4 v6, 0x1

    const/4 v7, 0x3

    aput v7, v5, v6

    const/4 v6, 0x0

    aput v4, v5, v6

    sget-object v8, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v8, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[F

    .line 128
    new-array v4, v4, [F

    .line 129
    new-array v8, v7, [F

    .line 130
    nop

    .line 131
    const/4 v9, 0x0

    move v10, v6

    :goto_39
    array-length v11, v5

    if-ge v10, v11, :cond_da

    .line 132
    rem-int v11, v10, v3

    mul-int v12, v11, v1

    div-int/2addr v12, v3

    add-int/lit8 v13, v11, 0x1

    mul-int/2addr v13, v1

    div-int/2addr v13, v3

    .line 133
    div-int v14, v10, v3

    mul-int v15, v14, v1

    div-int/2addr v15, v3

    add-int/lit8 v16, v14, 0x1

    mul-int v16, v16, v1

    move/from16 v17, v2

    div-int v2, v16, v3

    .line 134
    move v6, v15

    :goto_53
    if-ge v6, v2, :cond_9a

    move v7, v12

    :goto_56
    if-ge v7, v13, :cond_92

    const/4 v0, 0x0

    :goto_59
    move/from16 v18, v1

    const/4 v1, 0x3

    if-ge v0, v1, :cond_8b

    .line 135
    aget-object v1, v5, v10

    aget v19, v1, v0

    mul-int v20, v6, v18

    add-int v20, v20, v7

    aget v20, p1, v20

    mul-int/lit8 v21, v0, 0x8

    rsub-int/lit8 v21, v21, 0x10

    move/from16 v22, v0

    shr-int v0, v20, v21

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const/high16 v20, 0x437f0000    # 255.0f

    div-float v0, v0, v20

    sub-int v20, v13, v12

    sub-int v21, v2, v15

    move/from16 v23, v0

    mul-int v0, v20, v21

    int-to-float v0, v0

    div-float v0, v23, v0

    add-float v19, v19, v0

    aput v19, v1, v22

    .line 134
    add-int/lit8 v0, v22, 0x1

    move/from16 v1, v18

    goto :goto_59

    :cond_8b
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p1

    move/from16 v1, v18

    goto :goto_56

    :cond_92
    move/from16 v18, v1

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, p1

    const/4 v7, 0x3

    goto :goto_53

    .line 137
    :cond_9a
    move/from16 v18, v1

    int-to-double v0, v11

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v6

    int-to-double v11, v3

    div-double/2addr v0, v11

    sub-double/2addr v0, v6

    int-to-double v13, v14

    add-double/2addr v13, v6

    div-double/2addr v13, v11

    sub-double/2addr v13, v6

    .line 138
    mul-double/2addr v0, v0

    mul-double/2addr v13, v13

    add-double/2addr v0, v13

    neg-double v0, v0

    const-wide v6, 0x3fc2a9930be0ded3L    # 0.1458

    div-double/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    double-to-float v0, v0

    aput v0, v4, v10

    .line 139
    aget v0, v4, v10

    add-float/2addr v9, v0

    .line 140
    const/4 v0, 0x0

    :goto_bc
    const/4 v1, 0x3

    if-ge v0, v1, :cond_ce

    aget v1, v8, v0

    aget-object v2, v5, v10

    aget v2, v2, v0

    aget v6, v4, v10

    mul-float/2addr v2, v6

    add-float/2addr v1, v2

    aput v1, v8, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_bc

    .line 131
    :cond_ce
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p1

    move/from16 v2, v17

    move/from16 v1, v18

    const/4 v6, 0x0

    const/4 v7, 0x3

    goto/16 :goto_39

    .line 142
    :cond_da
    const/4 v0, 0x0

    :goto_db
    const/4 v1, 0x3

    if-ge v0, v1, :cond_e6

    aget v1, v8, v0

    div-float/2addr v1, v9

    aput v1, v8, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_db

    .line 143
    :cond_e6
    const/4 v0, 0x0

    :goto_e7
    array-length v1, v5

    if-ge v0, v1, :cond_120

    .line 145
    const/4 v1, 0x0

    :goto_eb
    const/4 v2, 0x3

    if-ge v1, v2, :cond_102

    aget-object v2, v5, v0

    aget v3, v8, v1

    aget-object v6, v5, v0

    aget v6, v6, v1

    const v7, 0x3f4ccccd    # 0.8f

    invoke-static {v3, v6, v7}, Lradiant/BeatLook;->mix(FFF)F

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_eb

    .line 146
    :cond_102
    aget-object v1, v5, v0

    move-object/from16 v2, p0

    invoke-direct {v2, v1}, Lradiant/BeatLook;->graded([F)V

    .line 147
    const/4 v1, 0x0

    :goto_10a
    const/4 v3, 0x3

    if-ge v1, v3, :cond_11d

    aget v6, p2, v1

    aget-object v7, v5, v0

    aget v7, v7, v1

    aget v10, v4, v0

    mul-float/2addr v7, v10

    div-float/2addr v7, v9

    add-float/2addr v6, v7

    aput v6, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_10a

    .line 143
    :cond_11d
    add-int/lit8 v0, v0, 0x1

    goto :goto_e7

    .line 149
    :cond_120
    move-object/from16 v2, p0

    const v0, 0x3ca3d70a    # 0.02f

    invoke-static/range {p2 .. p2}, Lradiant/BeatLook;->luma([F)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    .line 126
    :cond_12e
    move-object/from16 v2, p0

    :goto_130
    const v0, 0x3e4ccccd    # 0.2f

    return v0
.end method

.method private graded([F)V
    .registers 22

    .line 154
    move-object/from16 v0, p0

    invoke-static/range {p1 .. p1}, Lradiant/BeatLook;->luma([F)F

    move-result v1

    .line 155
    const/4 v2, 0x0

    aget v3, p1, v2

    const/4 v4, 0x1

    aget v4, p1, v4

    const/4 v5, 0x2

    aget v5, p1, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 156
    invoke-static/range {p1 .. p1}, Lradiant/BeatLook;->most([F)F

    move-result v4

    sub-float/2addr v4, v3

    .line 157
    float-to-double v9, v4

    const-wide v5, 0x3fa999999999999aL    # 0.05

    const-wide v7, 0x3fcc28f5c28f5c29L    # 0.22

    invoke-static/range {v5 .. v10}, Lradiant/BeatLook;->step(DDD)F

    move-result v11

    .line 158
    const v5, 0x3f11eb85    # 0.57f

    iget v6, v0, Lradiant/BeatLook;->light:F

    mul-float/2addr v6, v5

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float v5, v12, v6

    const v6, 0x3f6147ae    # 0.88f

    iget v7, v0, Lradiant/BeatLook;->one:F

    mul-float/2addr v7, v6

    sub-float v6, v12, v7

    mul-float/2addr v5, v6

    sub-float v5, v12, v5

    .line 159
    iget v6, v0, Lradiant/BeatLook;->ceiling:F

    const/high16 v7, 0x40400000    # 3.0f

    mul-float/2addr v6, v7

    mul-float/2addr v6, v4

    add-float/2addr v6, v12

    div-float/2addr v7, v6

    .line 160
    const v4, 0x3fcccccd    # 1.6f

    const v6, 0x40266666    # 2.6f

    invoke-static {v4, v6, v11}, Lradiant/BeatLook;->mix(FFF)F

    move-result v4

    invoke-static {v4, v12, v5}, Lradiant/BeatLook;->mix(FFF)F

    move-result v4

    iget v5, v0, Lradiant/BeatLook;->many:F

    invoke-static {v4, v7, v5}, Lradiant/BeatLook;->mix(FFF)F

    move-result v4

    iget v5, v0, Lradiant/BeatLook;->many:F

    sub-float v5, v12, v5

    const v6, 0x3f7851ec    # 0.97f

    mul-float/2addr v6, v1

    sub-float v3, v1, v3

    const v13, 0x3a83126f    # 0.001f

    invoke-static {v3, v13}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v6, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 161
    const-wide v5, 0x3f947ae147ae147bL    # 0.02

    const-wide v7, 0x3fd3333333333333L    # 0.3

    invoke-static/range {v5 .. v10}, Lradiant/BeatLook;->step(DDD)F

    move-result v4

    invoke-static {v11, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget v5, v0, Lradiant/BeatLook;->many:F

    invoke-static {v4, v12, v5}, Lradiant/BeatLook;->mix(FFF)F

    move-result v4

    .line 162
    iget v5, v0, Lradiant/BeatLook;->many:F

    sub-float v5, v12, v5

    mul-float/2addr v11, v5

    .line 163
    const/4 v5, 0x3

    new-array v6, v5, [F

    .line 164
    move v7, v2

    :goto_97
    const v8, 0x3ca3d70a    # 0.02f

    const/4 v9, 0x0

    if-ge v7, v5, :cond_ca

    .line 165
    aget v10, p1, v7

    invoke-static {v1, v10, v3}, Lradiant/BeatLook;->mix(FFF)F

    move-result v10

    invoke-static {v9, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 166
    iget-object v14, v0, Lradiant/BeatLook;->mean:[F

    aget v14, v14, v7

    iget-object v15, v0, Lradiant/BeatLook;->mean:[F

    invoke-static {v15}, Lradiant/BeatLook;->luma([F)F

    move-result v15

    invoke-static {v15, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    div-float/2addr v14, v8

    iget v8, v0, Lradiant/BeatLook;->lean:F

    invoke-static {v12, v14, v8}, Lradiant/BeatLook;->mix(FFF)F

    move-result v8

    mul-float/2addr v8, v1

    .line 167
    invoke-static {v8, v10, v4}, Lradiant/BeatLook;->mix(FFF)F

    move-result v8

    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    aput v8, v6, v7

    .line 164
    add-int/lit8 v7, v7, 0x1

    goto :goto_97

    .line 169
    :cond_ca
    invoke-static {v6}, Lradiant/BeatLook;->most([F)F

    move-result v1

    float-to-double v3, v1

    const-wide/16 v14, 0x0

    const-wide/high16 v16, 0x3fe8000000000000L    # 0.75

    move-wide/from16 v18, v3

    invoke-static/range {v14 .. v19}, Lradiant/BeatLook;->step(DDD)F

    move-result v1

    sub-float v1, v12, v1

    .line 170
    move v3, v2

    :goto_dc
    if-ge v3, v5, :cond_120

    .line 171
    iget-object v4, v0, Lradiant/BeatLook;->mean:[F

    aget v4, v4, v3

    const v7, 0x3d178d50    # 0.037f

    mul-float/2addr v4, v7

    iget-object v7, v0, Lradiant/BeatLook;->mean:[F

    invoke-static {v7}, Lradiant/BeatLook;->most([F)F

    move-result v7

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    div-float/2addr v4, v7

    const v7, 0x3d449ba6    # 0.048f

    add-float/2addr v4, v7

    const v7, 0x3f88f5c3    # 1.07f

    iget v10, v0, Lradiant/BeatLook;->dark:F

    mul-float/2addr v10, v7

    add-float/2addr v10, v12

    mul-float/2addr v4, v10

    .line 172
    aget v7, v6, v3

    const v10, 0x3f0f5c29    # 0.56f

    const v14, 0x3f3ae148    # 0.73f

    invoke-static {v10, v14, v11}, Lradiant/BeatLook;->mix(FFF)F

    move-result v10

    mul-float/2addr v7, v10

    const v10, 0x3ef0a3d7    # 0.47f

    iget v14, v0, Lradiant/BeatLook;->light:F

    mul-float/2addr v14, v10

    add-float/2addr v14, v12

    const v10, 0x3f570a3d    # 0.84f

    iget v15, v0, Lradiant/BeatLook;->one:F

    mul-float/2addr v15, v10

    add-float/2addr v14, v15

    mul-float/2addr v7, v14

    mul-float/2addr v4, v1

    add-float/2addr v7, v4

    aput v7, v6, v3

    .line 170
    add-int/lit8 v3, v3, 0x1

    goto :goto_dc

    .line 174
    :cond_120
    invoke-static {v6}, Lradiant/BeatLook;->most([F)F

    move-result v1

    .line 175
    const/high16 v3, 0x3f000000    # 0.5f

    const v4, 0x3f28f5c3    # 0.66f

    invoke-static {v3, v4, v11}, Lradiant/BeatLook;->mix(FFF)F

    move-result v3

    .line 176
    const v4, 0x3e23d70a    # 0.16f

    const v7, 0x3e428f5c    # 0.19f

    invoke-static {v4, v7, v11}, Lradiant/BeatLook;->mix(FFF)F

    move-result v4

    .line 177
    sub-float v7, v1, v3

    invoke-static {v9, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    div-float/2addr v7, v4

    .line 178
    nop

    :goto_13f
    if-ge v2, v5, :cond_158

    aget v8, v6, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v9

    mul-float v10, v4, v7

    add-float v11, v7, v12

    div-float/2addr v10, v11

    add-float/2addr v9, v10

    mul-float/2addr v8, v9

    invoke-static {v1, v13}, Ljava/lang/Math;->max(FF)F

    move-result v9

    div-float/2addr v8, v9

    aput v8, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_13f

    .line 179
    :cond_158
    return-void
.end method

.method private static luma([F)F
    .registers 4

    .line 182
    const/4 v0, 0x0

    aget v0, p0, v0

    const v1, 0x3e991687    # 0.299f

    mul-float/2addr v0, v1

    const/4 v1, 0x1

    aget v1, p0, v1

    const v2, 0x3f1645a2    # 0.587f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    const/4 v1, 0x2

    aget p0, p0, v1

    const v1, 0x3de978d5    # 0.114f

    mul-float/2addr p0, v1

    add-float/2addr v0, p0

    return v0
.end method

.method private static mix(FFF)F
    .registers 3

    .line 204
    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method private static most([F)F
    .registers 4

    .line 186
    const/4 v0, 0x0

    aget v0, p0, v0

    const/4 v1, 0x1

    aget v1, p0, v1

    const/4 v2, 0x2

    aget p0, p0, v2

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static none()Lradiant/BeatLook;
    .registers 14

    .line 62
    new-instance v0, Lradiant/BeatLook;

    const/4 v1, 0x3

    move v2, v1

    new-array v1, v2, [F

    const v12, 0x3e4ccccd    # 0.2f

    new-array v13, v2, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3ecccccd    # 0.4f

    const/4 v11, 0x0

    invoke-direct/range {v0 .. v13}, Lradiant/BeatLook;-><init>([FFFFFFFFFFFF[F)V

    return-object v0
.end method

.method static of([I)Lradiant/BeatLook;
    .registers 41

    .line 67
    move-object/from16 v0, p0

    const/4 v1, 0x3

    new-array v2, v1, [D

    .line 68
    new-array v3, v1, [D

    .line 69
    nop

    .line 70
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

    .line 71
    nop

    .line 72
    shr-int/lit8 v7, v15, 0x10

    and-int/lit16 v7, v7, 0xff

    shr-int/lit8 v1, v15, 0x8

    and-int/lit16 v1, v1, 0xff

    move-object/from16 v20, v2

    and-int/lit16 v2, v15, 0xff

    move-object/from16 v21, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 73
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 74
    sub-int/2addr v3, v1

    int-to-double v1, v3

    const-wide v22, 0x406fe00000000000L    # 255.0

    div-double v1, v1, v22

    add-double/2addr v9, v1

    .line 75
    move/from16 v1, v17

    const-wide/16 v2, 0x0

    :goto_45
    const/4 v7, 0x3

    if-ge v1, v7, :cond_78

    .line 76
    mul-int/lit8 v7, v1, 0x8

    rsub-int/lit8 v7, v7, 0x10

    shr-int v7, v15, v7

    and-int/lit16 v7, v7, 0xff

    move-wide/from16 v24, v2

    int-to-double v2, v7

    div-double v2, v2, v22

    .line 77
    aget-wide v26, v20, v1

    add-double v26, v26, v2

    aput-wide v26, v20, v1

    .line 78
    if-nez v1, :cond_63

    const-wide v26, 0x3fd322d0e5604189L    # 0.299

    goto :goto_71

    :cond_63
    const/4 v7, 0x1

    if-ne v1, v7, :cond_6c

    const-wide v26, 0x3fe2c8b439581062L    # 0.587

    goto :goto_71

    :cond_6c
    const-wide v26, 0x3fbd2f1a9fbe76c9L    # 0.114

    :goto_71
    mul-double v2, v2, v26

    add-double v2, v24, v2

    .line 75
    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    .line 80
    :cond_78
    move-wide/from16 v24, v2

    .line 81
    move/from16 v1, v17

    const-wide/16 v2, 0x0

    :goto_7e
    const/4 v7, 0x3

    if-ge v1, v7, :cond_9e

    .line 82
    mul-int/lit8 v7, v1, 0x8

    rsub-int/lit8 v7, v7, 0x10

    shr-int v7, v15, v7

    and-int/lit16 v7, v7, 0xff

    move/from16 v16, v1

    move-wide/from16 v26, v2

    int-to-double v1, v7

    div-double v1, v1, v22

    sub-double v1, v1, v24

    .line 83
    aget-wide v28, v21, v16

    add-double v28, v28, v1

    aput-wide v28, v21, v16

    .line 84
    mul-double/2addr v1, v1

    add-double v2, v26, v1

    .line 81
    add-int/lit8 v1, v16, 0x1

    goto :goto_7e

    .line 86
    :cond_9e
    move-wide/from16 v26, v2

    invoke-static/range {v26 .. v27}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    add-double/2addr v5, v1

    .line 87
    add-double v11, v11, v24

    .line 88
    mul-double v2, v24, v24

    add-double/2addr v13, v2

    .line 70
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v2, v20

    move-object/from16 v3, v21

    const/4 v1, 0x3

    goto/16 :goto_12

    .line 90
    :cond_b3
    move-object/from16 v20, v2

    move-object/from16 v21, v3

    array-length v1, v0

    const/4 v7, 0x1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 91
    const/4 v7, 0x3

    new-array v2, v7, [F

    .line 92
    move/from16 v3, v17

    :goto_c2
    if-ge v3, v7, :cond_d4

    aget-wide v7, v20, v3

    move-object/from16 v23, v2

    move v4, v3

    int-to-double v2, v1

    div-double/2addr v7, v2

    double-to-float v2, v7

    aput v2, v23, v4

    add-int/lit8 v3, v4, 0x1

    move-object/from16 v2, v23

    const/4 v7, 0x3

    goto :goto_c2

    .line 93
    :cond_d4
    move-object/from16 v23, v2

    int-to-double v1, v1

    div-double v28, v11, v1

    .line 94
    div-double/2addr v13, v1

    mul-double v3, v28, v28

    sub-double/2addr v13, v3

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v13, v14}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v34

    .line 95
    const-wide/high16 v24, 0x3fe0000000000000L    # 0.5

    const-wide v26, 0x3fe70a3d70a3d70aL    # 0.72

    invoke-static/range {v24 .. v29}, Lradiant/BeatLook;->step(DDD)F

    move-result v3

    .line 96
    const-wide v24, 0x3faeb851eb851eb8L    # 0.06

    const-wide v26, 0x3fc999999999999aL    # 0.2

    invoke-static/range {v24 .. v29}, Lradiant/BeatLook;->step(DDD)F

    move-result v4

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v4, v7, v4

    .line 97
    const-wide v30, 0x3fb47ae147ae147bL    # 0.08

    const-wide v32, 0x3fc5c28f5c28f5c3L    # 0.17

    invoke-static/range {v30 .. v35}, Lradiant/BeatLook;->step(DDD)F

    move-result v8

    sub-float v8, v7, v8

    const-wide v24, 0x3fd999999999999aL    # 0.4

    const-wide v26, 0x3fe28f5c28f5c28fL    # 0.58

    invoke-static/range {v24 .. v29}, Lradiant/BeatLook;->step(DDD)F

    move-result v11

    move-wide/from16 v12, v28

    sub-float v11, v7, v11

    mul-float/2addr v8, v11

    sub-float v11, v7, v4

    mul-float v25, v8, v11

    .line 99
    aget-wide v14, v21, v17

    aget-wide v18, v21, v17

    mul-double v14, v14, v18

    const/16 v16, 0x1

    aget-wide v18, v21, v16

    aget-wide v26, v21, v16

    mul-double v18, v18, v26

    add-double v14, v14, v18

    const/4 v8, 0x2

    aget-wide v18, v21, v8

    aget-wide v20, v21, v8

    mul-double v18, v18, v20

    add-double v14, v14, v18

    invoke-static {v14, v15}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v14

    const-wide v18, 0x3f50624dd2f1a9fcL    # 0.001

    move v11, v7

    move/from16 v20, v8

    mul-double v7, v1, v18

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v18

    div-double v14, v14, v18

    move-wide/from16 v18, v12

    move v13, v11

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    sub-double v30, v11, v14

    .line 100
    const-wide v26, 0x3fc3333333333333L    # 0.15

    const-wide v28, 0x3fdccccccccccccdL    # 0.45

    invoke-static/range {v26 .. v31}, Lradiant/BeatLook;->step(DDD)F

    move-result v14

    div-double v30, v5, v1

    const-wide v26, 0x3f9eb851eb851eb8L    # 0.03

    const-wide v28, 0x3fb70a3d70a3d70aL    # 0.09

    invoke-static/range {v26 .. v31}, Lradiant/BeatLook;->step(DDD)F

    move-result v5

    move-wide/from16 v21, v30

    mul-float/2addr v14, v5

    .line 101
    const-wide v5, 0x3fcd70a3d70a3d71L    # 0.23

    mul-double/2addr v1, v5

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    div-double/2addr v1, v5

    .line 102
    mul-double/2addr v1, v1

    invoke-static {v11, v12, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    double-to-float v1, v1

    .line 103
    const-wide v30, 0x3fcc28f5c28f5c29L    # 0.22

    const-wide v32, 0x3fd70a3d70a3d70aL    # 0.36

    invoke-static/range {v30 .. v35}, Lradiant/BeatLook;->step(DDD)F

    move-result v2

    const v5, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v5

    add-float/2addr v2, v13

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v5, v14

    add-float/2addr v5, v13

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 104
    const-wide v26, 0x3fb999999999999aL    # 0.1

    const-wide v28, 0x3fc999999999999aL    # 0.2

    move-wide/from16 v30, v21

    invoke-static/range {v26 .. v31}, Lradiant/BeatLook;->step(DDD)F

    move-result v5

    move-wide/from16 v6, v30

    sub-float v5, v13, v5

    .line 105
    const v8, 0x3f99999a    # 1.2f

    mul-float/2addr v8, v5

    aget v9, v23, v17

    aget v10, v23, v20

    invoke-static {v9, v10}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const/16 v16, 0x1

    aget v10, v23, v16

    sub-float/2addr v9, v10

    float-to-double v9, v9

    const-wide v11, 0x3f947ae147ae147bL    # 0.02

    move v15, v13

    move/from16 v27, v14

    move-wide/from16 v13, v18

    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v18

    div-double v32, v9, v18

    const-wide/16 v28, 0x0

    const-wide v30, 0x3faeb851eb851eb8L    # 0.06

    invoke-static/range {v28 .. v33}, Lradiant/BeatLook;->step(DDD)F

    move-result v9

    mul-float/2addr v8, v9

    const v9, 0x3ecccccd    # 0.4f

    add-float v32, v8, v9

    .line 106
    const/high16 v8, 0x40000000    # 2.0f

    mul-float/2addr v5, v8

    const v8, 0x3f4ccccd    # 0.8f

    mul-float/2addr v8, v3

    sub-float v8, v15, v8

    mul-float v33, v5, v8

    .line 107
    const/4 v5, 0x3

    new-array v8, v5, [F

    .line 108
    new-instance v22, Lradiant/BeatLook;

    const/high16 v31, 0x3f800000    # 1.0f

    const/high16 v34, 0x3f800000    # 1.0f

    const/high16 v30, 0x3f800000    # 1.0f

    move/from16 v28, v1

    move/from16 v29, v2

    move/from16 v24, v3

    move/from16 v26, v4

    move-object/from16 v35, v8

    invoke-direct/range {v22 .. v35}, Lradiant/BeatLook;-><init>([FFFFFFFFFFFF[F)V

    .line 110
    move-object/from16 v8, v22

    move/from16 v1, v26

    move/from16 v2, v27

    move/from16 v3, v28

    move/from16 v4, v29

    move-object/from16 v5, v35

    const-wide v26, 0x3fcae147ae147ae1L    # 0.21

    const-wide v28, 0x3fd0a3d70a3d70a4L    # 0.26

    move-wide/from16 v30, v6

    invoke-static/range {v26 .. v31}, Lradiant/BeatLook;->step(DDD)F

    move-result v6

    const-wide v9, 0x3fd28f5c28f5c28fL    # 0.29

    sub-double v28, v13, v9

    invoke-static/range {v28 .. v29}, Ljava/lang/Math;->abs(D)D

    move-result-wide v38

    const-wide v34, 0x3fa999999999999aL    # 0.05

    const-wide v36, 0x3fbeb851eb851eb8L    # 0.12

    invoke-static/range {v34 .. v39}, Lradiant/BeatLook;->step(DDD)F

    move-result v7

    sub-float v7, v15, v7

    mul-float/2addr v6, v7

    .line 111
    invoke-direct {v8, v0, v5}, Lradiant/BeatLook;->average([I[F)F

    move-result v0

    .line 112
    const-wide v7, 0x3fdda1cac083126fL    # 0.463

    mul-double v28, v13, v7

    const-wide v7, 0x3fadb22d0e560419L    # 0.058

    add-double v28, v28, v7

    .line 113
    float-to-double v7, v0

    invoke-static {v11, v12, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    div-double v7, v28, v7

    const-wide/high16 v9, 0x3ff8000000000000L    # 1.5

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    const-wide v9, 0x3fd6666666666666L    # 0.35

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    double-to-float v7, v7

    .line 114
    move v11, v15

    invoke-static {v7, v11, v6}, Lradiant/BeatLook;->mix(FFF)F

    move-result v30

    .line 115
    move/from16 v7, v17

    :goto_27e
    const/4 v8, 0x3

    if-ge v7, v8, :cond_28a

    aget v9, v5, v7

    mul-float v9, v9, v30

    aput v9, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_27e

    .line 116
    :cond_28a
    new-instance v22, Lradiant/BeatLook;

    const/high16 v7, 0x3e800000    # 0.25f

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v7, v11, v6}, Lradiant/BeatLook;->mix(FFF)F

    move-result v31

    move/from16 v34, v0

    move/from16 v26, v1

    move/from16 v27, v2

    move/from16 v28, v3

    move/from16 v29, v4

    move-object/from16 v35, v5

    invoke-direct/range {v22 .. v35}, Lradiant/BeatLook;-><init>([FFFFFFFFFFFF[F)V

    return-object v22
.end method

.method private static step(DDD)F
    .registers 6

    .line 208
    sub-double/2addr p4, p0

    sub-double/2addr p2, p0

    div-double/2addr p4, p2

    const-wide/high16 p0, 0x3ff0000000000000L    # 1.0

    invoke-static {p0, p1, p4, p5}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    const-wide/16 p2, 0x0

    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    .line 209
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
    .registers 21

    .line 191
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x3

    new-array v5, v3, [F

    .line 192
    new-array v4, v3, [F

    .line 193
    const/4 v6, 0x0

    :goto_c
    if-ge v6, v3, :cond_2d

    .line 194
    iget-object v7, v0, Lradiant/BeatLook;->mean:[F

    aget v7, v7, v6

    iget-object v8, v1, Lradiant/BeatLook;->mean:[F

    aget v8, v8, v6

    invoke-static {v7, v8, v2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v7

    aput v7, v5, v6

    .line 195
    iget-object v7, v0, Lradiant/BeatLook;->shade:[F

    aget v7, v7, v6

    iget-object v8, v1, Lradiant/BeatLook;->shade:[F

    aget v8, v8, v6

    invoke-static {v7, v8, v2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v7

    aput v7, v4, v6

    .line 193
    add-int/lit8 v6, v6, 0x1

    goto :goto_c

    .line 197
    :cond_2d
    move-object/from16 v17, v4

    new-instance v4, Lradiant/BeatLook;

    iget v3, v0, Lradiant/BeatLook;->light:F

    iget v6, v1, Lradiant/BeatLook;->light:F

    invoke-static {v3, v6, v2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v6

    iget v3, v0, Lradiant/BeatLook;->one:F

    iget v7, v1, Lradiant/BeatLook;->one:F

    invoke-static {v3, v7, v2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v7

    iget v3, v0, Lradiant/BeatLook;->dark:F

    iget v8, v1, Lradiant/BeatLook;->dark:F

    invoke-static {v3, v8, v2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v8

    iget v3, v0, Lradiant/BeatLook;->many:F

    iget v9, v1, Lradiant/BeatLook;->many:F

    .line 198
    invoke-static {v3, v9, v2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v9

    iget v3, v0, Lradiant/BeatLook;->ceiling:F

    iget v10, v1, Lradiant/BeatLook;->ceiling:F

    invoke-static {v3, v10, v2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v10

    iget v3, v0, Lradiant/BeatLook;->blur:F

    iget v11, v1, Lradiant/BeatLook;->blur:F

    invoke-static {v3, v11, v2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v11

    iget v3, v0, Lradiant/BeatLook;->gain:F

    iget v12, v1, Lradiant/BeatLook;->gain:F

    .line 199
    invoke-static {v3, v12, v2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v12

    iget v3, v0, Lradiant/BeatLook;->foot:F

    iget v13, v1, Lradiant/BeatLook;->foot:F

    invoke-static {v3, v13, v2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v13

    iget v3, v0, Lradiant/BeatLook;->lean:F

    iget v14, v1, Lradiant/BeatLook;->lean:F

    .line 200
    invoke-static {v3, v14, v2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v14

    iget v3, v0, Lradiant/BeatLook;->deep:F

    iget v15, v1, Lradiant/BeatLook;->deep:F

    invoke-static {v3, v15, v2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v15

    iget v3, v0, Lradiant/BeatLook;->pivot:F

    iget v1, v1, Lradiant/BeatLook;->pivot:F

    invoke-static {v3, v1, v2}, Lradiant/BeatLook;->mix(FFF)F

    move-result v16

    invoke-direct/range {v4 .. v17}, Lradiant/BeatLook;-><init>([FFFFFFFFFFFF[F)V

    .line 197
    return-object v4
.end method
