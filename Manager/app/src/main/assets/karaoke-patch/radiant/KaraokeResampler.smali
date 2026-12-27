.class final Lradiant/KaraokeResampler;
.super Ljava/lang/Object;
.source "KaraokeResampler.java"


# static fields
.field private static final HALF_WIDTH:I = 0x18

.field private static final KAISER_BETA:D = 9.0

.field private static final MAX_PHASES:I = 0x800

.field static final MODEL_RATE:I = 0xac44


# instance fields
.field private final den:I

.field private left:[F

.field private final num:I

.field final rate:I

.field private right:[F

.field private final toModelFilters:[[F

.field private final toStreamFilters:[[F


# direct methods
.method private constructor <init>(III)V
    .registers 12

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const/4 v0, 0x0

    new-array v1, v0, [F

    iput-object v1, p0, Lradiant/KaraokeResampler;->left:[F

    .line 24
    new-array v0, v0, [F

    iput-object v0, p0, Lradiant/KaraokeResampler;->right:[F

    .line 27
    iput p1, p0, Lradiant/KaraokeResampler;->rate:I

    .line 28
    iput p2, p0, Lradiant/KaraokeResampler;->num:I

    .line 29
    iput p3, p0, Lradiant/KaraokeResampler;->den:I

    .line 30
    int-to-double v0, p3

    int-to-double v2, p2

    div-double v4, v0, v2

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    invoke-static {p3, v4, v5}, Lradiant/KaraokeResampler;->filters(ID)[[F

    move-result-object p1

    iput-object p1, p0, Lradiant/KaraokeResampler;->toModelFilters:[[F

    .line 31
    div-double/2addr v2, v0

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    invoke-static {p2, v0, v1}, Lradiant/KaraokeResampler;->filters(ID)[[F

    move-result-object p1

    iput-object p1, p0, Lradiant/KaraokeResampler;->toStreamFilters:[[F

    .line 32
    return-void
.end method

.method private static bessel(D)D
    .registers 9

    .line 135
    nop

    .line 136
    nop

    .line 137
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    const/4 v2, 0x1

    move v4, v2

    move-wide v2, v0

    :goto_7
    const/16 v5, 0x28

    if-ge v4, v5, :cond_16

    .line 138
    mul-int/lit8 v5, v4, 0x2

    int-to-double v5, v5

    div-double v5, p0, v5

    mul-double/2addr v5, v5

    mul-double/2addr v2, v5

    .line 139
    add-double/2addr v0, v2

    .line 137
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 141
    :cond_16
    return-wide v0
.end method

.method private convert([BIJ[BIIII[[F)V
    .registers 31

    .line 75
    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p5

    iget-object v3, v0, Lradiant/KaraokeResampler;->left:[F

    array-length v3, v3

    if-ge v3, v1, :cond_13

    .line 76
    new-array v3, v1, [F

    iput-object v3, v0, Lradiant/KaraokeResampler;->left:[F

    .line 77
    new-array v3, v1, [F

    iput-object v3, v0, Lradiant/KaraokeResampler;->right:[F

    .line 79
    :cond_13
    iget-object v3, v0, Lradiant/KaraokeResampler;->left:[F

    .line 80
    iget-object v4, v0, Lradiant/KaraokeResampler;->right:[F

    .line 81
    const/4 v5, 0x0

    move v6, v5

    :goto_19
    if-ge v6, v1, :cond_3e

    .line 82
    mul-int/lit8 v7, v6, 0x4

    .line 83
    aget-byte v8, p1, v7

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v9, v7, 0x1

    aget-byte v9, p1, v9

    shl-int/lit8 v9, v9, 0x8

    or-int/2addr v8, v9

    int-to-float v8, v8

    aput v8, v3, v6

    .line 84
    add-int/lit8 v8, v7, 0x2

    aget-byte v8, p1, v8

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v7, v7, 0x3

    aget-byte v7, p1, v7

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v7, v8

    int-to-float v7, v7

    aput v7, v4, v6

    .line 81
    add-int/lit8 v6, v6, 0x1

    goto :goto_19

    .line 86
    :cond_3e
    aget-object v6, p10, v5

    array-length v6, v6

    .line 87
    div-int/lit8 v7, v6, 0x2

    add-int/lit8 v7, v7, -0x1

    .line 88
    move v8, v5

    :goto_46
    move/from16 v9, p6

    if-ge v8, v9, :cond_9b

    .line 89
    add-int v10, p7, v8

    int-to-long v10, v10

    move/from16 v12, p8

    int-to-long v13, v12

    mul-long/2addr v10, v13

    .line 90
    move/from16 v13, p9

    int-to-long v14, v13

    move/from16 p1, v6

    rem-long v5, v10, v14

    long-to-int v5, v5

    aget-object v5, p10, v5

    .line 91
    div-long/2addr v10, v14

    sub-long v10, v10, p3

    long-to-int v6, v10

    sub-int/2addr v6, v7

    .line 92
    neg-int v10, v6

    const/4 v11, 0x0

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 93
    sub-int v14, v1, v6

    move/from16 v15, p1

    invoke-static {v15, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 94
    nop

    .line 95
    nop

    .line 96
    const/16 v16, 0x0

    move/from16 v0, v16

    move v11, v0

    :goto_75
    if-ge v10, v14, :cond_8a

    .line 97
    aget v17, v5, v10

    .line 98
    add-int v18, v6, v10

    aget v19, v3, v18

    mul-float v19, v19, v17

    add-float v11, v11, v19

    .line 99
    aget v18, v4, v18

    mul-float v17, v17, v18

    add-float v0, v0, v17

    .line 96
    add-int/lit8 v10, v10, 0x1

    goto :goto_75

    .line 101
    :cond_8a
    mul-int/lit8 v5, v8, 0x4

    invoke-static {v2, v5, v11}, Lradiant/KaraokeResampler;->put([BIF)V

    .line 102
    add-int/lit8 v5, v5, 0x2

    invoke-static {v2, v5, v0}, Lradiant/KaraokeResampler;->put([BIF)V

    .line 88
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p0

    move v6, v15

    const/4 v5, 0x0

    goto :goto_46

    .line 104
    :cond_9b
    return-void
.end method

.method static create(I)Lradiant/KaraokeResampler;
    .registers 6

    .line 36
    const/4 v0, 0x0

    if-gtz p0, :cond_4

    return-object v0

    .line 37
    :cond_4
    nop

    .line 38
    const v1, 0xac44

    move v3, p0

    move v2, v1

    .line 39
    :goto_a
    if-eqz v2, :cond_13

    .line 40
    rem-int/2addr v3, v2

    .line 41
    nop

    .line 42
    nop

    .line 43
    move v4, v3

    move v3, v2

    move v2, v4

    goto :goto_a

    .line 44
    :cond_13
    div-int v2, p0, v3

    .line 45
    div-int/2addr v1, v3

    .line 46
    const/16 v3, 0x800

    if-gt v2, v3, :cond_21

    if-gt v1, v3, :cond_21

    new-instance v0, Lradiant/KaraokeResampler;

    invoke-direct {v0, p0, v2, v1}, Lradiant/KaraokeResampler;-><init>(III)V

    :cond_21
    return-object v0
.end method

.method private static filters(ID)[[F
    .registers 26

    .line 114
    move/from16 v0, p0

    const-wide/high16 v1, 0x4038000000000000L    # 24.0

    div-double v1, v1, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    .line 115
    mul-int/lit8 v2, v1, 0x2

    .line 116
    const/4 v3, 0x2

    new-array v3, v3, [I

    const/4 v4, 0x1

    aput v2, v3, v4

    const/4 v4, 0x0

    aput v0, v3, v4

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[F

    .line 117
    const-wide/high16 v5, 0x4022000000000000L    # 9.0

    invoke-static {v5, v6}, Lradiant/KaraokeResampler;->bessel(D)D

    move-result-wide v7

    .line 118
    move v9, v4

    :goto_25
    if-ge v9, v0, :cond_9f

    .line 119
    new-array v10, v2, [D

    .line 120
    nop

    .line 121
    move v13, v4

    const-wide/16 v14, 0x0

    :goto_2d
    if-ge v13, v2, :cond_85

    .line 122
    add-int/lit8 v16, v1, -0x1

    sub-int v4, v13, v16

    move-wide/from16 v17, v5

    int-to-double v5, v4

    int-to-double v11, v9

    move-object/from16 v16, v3

    int-to-double v3, v0

    div-double/2addr v11, v3

    sub-double/2addr v5, v11

    .line 123
    int-to-double v3, v1

    div-double v3, v5, v3

    .line 124
    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    const-wide/high16 v19, 0x3ff0000000000000L    # 1.0

    cmpl-double v11, v11, v19

    if-ltz v11, :cond_4c

    const-wide/16 v3, 0x0

    goto :goto_5a

    :cond_4c
    mul-double/2addr v3, v3

    sub-double v3, v19, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    mul-double v3, v3, v17

    invoke-static {v3, v4}, Lradiant/KaraokeResampler;->bessel(D)D

    move-result-wide v3

    div-double/2addr v3, v7

    .line 125
    :goto_5a
    const-wide v11, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v5, v11

    mul-double v5, v5, p1

    .line 126
    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    const-wide v21, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v11, v11, v21

    if-gez v11, :cond_70

    goto :goto_76

    :cond_70
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    div-double v19, v11, v5

    :goto_76
    mul-double v3, v3, v19

    aput-wide v3, v10, v13

    .line 127
    aget-wide v3, v10, v13

    add-double/2addr v14, v3

    .line 121
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v3, v16

    move-wide/from16 v5, v17

    const/4 v4, 0x0

    goto :goto_2d

    .line 129
    :cond_85
    move-object/from16 v16, v3

    move-wide/from16 v17, v5

    const/4 v3, 0x0

    :goto_8a
    if-ge v3, v2, :cond_97

    aget-object v4, v16, v9

    aget-wide v5, v10, v3

    div-double/2addr v5, v14

    double-to-float v5, v5

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_8a

    .line 118
    :cond_97
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v3, v16

    move-wide/from16 v5, v17

    const/4 v4, 0x0

    goto :goto_25

    .line 131
    :cond_9f
    move-object/from16 v16, v3

    return-object v16
.end method

.method private static put([BIF)V
    .registers 4

    .line 107
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 108
    const/16 v0, -0x8000

    if-ge p2, v0, :cond_a

    :goto_8
    move p2, v0

    goto :goto_f

    :cond_a
    const/16 v0, 0x7fff

    if-le p2, v0, :cond_f

    goto :goto_8

    .line 109
    :cond_f
    :goto_f
    int-to-byte v0, p2

    aput-byte v0, p0, p1

    .line 110
    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 111
    return-void
.end method


# virtual methods
.method modelEnd(II)I
    .registers 7

    .line 56
    int-to-long v0, p2

    int-to-long p1, p1

    iget v2, p0, Lradiant/KaraokeResampler;->den:I

    int-to-long v2, v2

    mul-long/2addr p1, v2

    iget v2, p0, Lradiant/KaraokeResampler;->num:I

    int-to-long v2, v2

    div-long/2addr p1, v2

    const-wide/16 v2, 0x18

    add-long/2addr p1, v2

    const-wide/16 v2, 0x3

    add-long/2addr p1, v2

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    long-to-int p1, p1

    return p1
.end method

.method modelStart(I)I
    .registers 6

    .line 51
    int-to-long v0, p1

    iget p1, p0, Lradiant/KaraokeResampler;->den:I

    int-to-long v2, p1

    mul-long/2addr v0, v2

    iget p1, p0, Lradiant/KaraokeResampler;->num:I

    int-to-long v2, p1

    div-long/2addr v0, v2

    long-to-int p1, v0

    add-int/lit8 p1, p1, -0x18

    add-int/lit8 p1, p1, -0x2

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method toModel([BI[BI)V
    .registers 16

    .line 61
    iget v8, p0, Lradiant/KaraokeResampler;->num:I

    iget v9, p0, Lradiant/KaraokeResampler;->den:I

    iget-object v10, p0, Lradiant/KaraokeResampler;->toModelFilters:[[F

    const-wide/16 v3, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v0 .. v10}, Lradiant/KaraokeResampler;->convert([BIJ[BIIII[[F)V

    .line 62
    return-void
.end method

.method toStream([BII[BII)V
    .registers 18

    .line 69
    int-to-long v3, p3

    iget v8, p0, Lradiant/KaraokeResampler;->den:I

    iget v9, p0, Lradiant/KaraokeResampler;->num:I

    iget-object v10, p0, Lradiant/KaraokeResampler;->toStreamFilters:[[F

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v5, p4

    move/from16 v7, p5

    move/from16 v6, p6

    invoke-direct/range {v0 .. v10}, Lradiant/KaraokeResampler;->convert([BIJ[BIIII[[F)V

    .line 70
    return-void
.end method
