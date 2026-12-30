.class final Lradiant/SmoothLine;
.super Ljava/lang/Object;
.source "SmoothLine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lradiant/SmoothLine$Row;,
        Lradiant/SmoothLine$Piece;
    }
.end annotation


# static fields
.field private static final ADLIB:F = 0.55f

.field private static final ASCENT:F = 0.76f

.field private static final DESCENT:F = 0.22f

.field private static final EDGE:F = 0.68f

.field private static final GAP_MS:J = 0x50L

.field private static final GLOW_RADIUS:F = 0.16f

.field private static final HELD_LETTERS:I = 0x8

.field private static final HELD_MS:J = 0x3e8L

.field private static final LIFT:F = 0.068f

.field private static final SRC_OVER:I = 0x3

.field private static final SWELL:F = 0.05f

.field private static final SWELL_LIFT:F = 0.02f

.field private static final UNSEEN:F = 0.003921569f

.field private static final UNSNAP:F = 1.0E-4f

.field private static ink:I

.field private static final layer:Landroid/graphics/Paint;

.field private static final mask:Landroid/graphics/Paint;

.field private static final tint:Landroid/graphics/Paint;


# instance fields
.field private final beg:[I

.field private final dur:[J

.field private laidOut:Landroidx/compose/ui/text/TextLayoutResult;

.field private final length:I

.field private final plain:Ljava/lang/String;

.field private rows:[Lradiant/SmoothLine$Row;

.field private final small:[Z

.field private final start:[J

.field private final syl:[Ljava/lang/String;

.field final text:Landroidx/compose/ui/text/AnnotatedString;

.field private final vis:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 41
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lradiant/SmoothLine;->layer:Landroid/graphics/Paint;

    .line 42
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lradiant/SmoothLine;->mask:Landroid/graphics/Paint;

    .line 43
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lradiant/SmoothLine;->tint:Landroid/graphics/Paint;

    .line 45
    const/4 v0, -0x1

    sput v0, Lradiant/SmoothLine;->ink:I

    .line 47
    sget-object v0, Lradiant/SmoothLine;->tint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 48
    sget-object v0, Lradiant/SmoothLine;->mask:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 49
    return-void
.end method

.method private constructor <init>(Landroidx/compose/ui/text/AnnotatedString;Ljava/lang/String;[Ljava/lang/String;[J[J[Z[I[I)V
    .registers 9

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    iput-object p1, p0, Lradiant/SmoothLine;->text:Landroidx/compose/ui/text/AnnotatedString;

    .line 108
    iput-object p2, p0, Lradiant/SmoothLine;->plain:Ljava/lang/String;

    .line 109
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Lradiant/SmoothLine;->length:I

    .line 110
    iput-object p3, p0, Lradiant/SmoothLine;->syl:[Ljava/lang/String;

    .line 111
    iput-object p4, p0, Lradiant/SmoothLine;->start:[J

    .line 112
    iput-object p5, p0, Lradiant/SmoothLine;->dur:[J

    .line 113
    iput-object p6, p0, Lradiant/SmoothLine;->small:[Z

    .line 114
    iput-object p7, p0, Lradiant/SmoothLine;->beg:[I

    .line 115
    iput-object p8, p0, Lradiant/SmoothLine;->vis:[I

    .line 116
    return-void
.end method

.method private add(Landroidx/compose/ui/text/TextLayoutResult;[Lradiant/SmoothLine$Row;IIDD)Lradiant/SmoothLine$Piece;
    .registers 16

    .line 334
    nop

    .line 335
    nop

    .line 336
    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, v0

    :goto_5
    if-ge p3, p4, :cond_5c

    .line 337
    invoke-virtual {p1, p3}, Landroidx/compose/ui/text/TextLayoutResult;->getLineForOffset(I)I

    move-result v2

    .line 338
    new-instance v3, Lradiant/SmoothLine$Piece;

    invoke-direct {v3, v0}, Lradiant/SmoothLine$Piece;-><init>(Lradiant/SmoothLine-IA;)V

    .line 339
    const v4, 0x7f7fffff    # Float.MAX_VALUE

    iput v4, v3, Lradiant/SmoothLine$Piece;->left:F

    .line 340
    const v4, -0x800001

    iput v4, v3, Lradiant/SmoothLine$Piece;->right:F

    .line 341
    :goto_1a
    if-ge p3, p4, :cond_41

    invoke-virtual {p1, p3}, Landroidx/compose/ui/text/TextLayoutResult;->getLineForOffset(I)I

    move-result v4

    if-ne v4, v2, :cond_41

    .line 342
    invoke-virtual {p1, p3}, Landroidx/compose/ui/text/TextLayoutResult;->getBoundingBox(I)Landroidx/compose/ui/geometry/Rect;

    move-result-object v4

    .line 343
    iget v5, v3, Lradiant/SmoothLine$Piece;->left:F

    invoke-virtual {v4}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iput v5, v3, Lradiant/SmoothLine$Piece;->left:F

    .line 344
    iget v5, v3, Lradiant/SmoothLine$Piece;->right:F

    invoke-virtual {v4}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, v3, Lradiant/SmoothLine$Piece;->right:F

    .line 341
    add-int/lit8 p3, p3, 0x1

    goto :goto_1a

    .line 346
    :cond_41
    iput-wide p5, v3, Lradiant/SmoothLine$Piece;->start:D

    .line 347
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    add-double/2addr v4, p5

    invoke-static {v4, v5, p7, p8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    iput-wide v4, v3, Lradiant/SmoothLine$Piece;->end:D

    .line 348
    aget-object v4, p2, v2

    if-eqz v4, :cond_57

    aget-object v2, p2, v2

    iget-object v2, v2, Lradiant/SmoothLine$Row;->pieces:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 349
    :cond_57
    nop

    .line 350
    add-int/lit8 v1, v1, 0x1

    .line 351
    move-object v2, v3

    goto :goto_5

    .line 352
    :cond_5c
    const/4 p1, 0x1

    if-ne v1, p1, :cond_60

    move-object v0, v2

    :cond_60
    return-object v0
.end method

.method private static between(Lradiant/SmoothLine$Row;Lradiant/SmoothLine$Row;)F
    .registers 4

    .line 281
    iget v0, p0, Lradiant/SmoothLine$Row;->base:F

    const v1, 0x3e6147ae    # 0.22f

    iget p0, p0, Lradiant/SmoothLine$Row;->em:F

    mul-float/2addr p0, v1

    add-float/2addr v0, p0

    iget p0, p1, Lradiant/SmoothLine$Row;->base:F

    add-float/2addr v0, p0

    const p0, 0x3f428f5c    # 0.76f

    iget p1, p1, Lradiant/SmoothLine$Row;->em:F

    mul-float/2addr p1, p0

    sub-float/2addr v0, p1

    const/high16 p0, 0x40000000    # 2.0f

    div-float/2addr v0, p0

    return v0
.end method

.method private static between(IIF)I
    .registers 7

    .line 518
    nop

    .line 519
    const/4 v0, 0x0

    const/16 v1, 0x18

    :goto_4
    if-ltz v1, :cond_1f

    ushr-int v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, p2

    mul-float/2addr v2, v3

    ushr-int v3, p1, v1

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/2addr v2, v1

    or-int/2addr v0, v2

    add-int/lit8 v1, v1, -0x8

    goto :goto_4

    .line 520
    :cond_1f
    return v0
.end method

.method private characters(II)Z
    .registers 5

    .line 325
    nop

    :goto_1
    if-ge p1, p2, :cond_29

    .line 326
    iget-object v0, p0, Lradiant/SmoothLine;->plain:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 327
    const/16 v1, 0x3040

    if-lt v0, v1, :cond_11

    const/16 v1, 0x30ff

    if-le v0, v1, :cond_24

    :cond_11
    const/16 v1, 0x3400

    if-lt v0, v1, :cond_1a

    const v1, 0x9fff

    if-le v0, v1, :cond_24

    :cond_1a
    const v1, 0xf900

    if-lt v0, v1, :cond_26

    const v1, 0xfaff

    if-gt v0, v1, :cond_26

    :cond_24
    const/4 p1, 0x1

    return p1

    .line 325
    :cond_26
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 329
    :cond_29
    const/4 p1, 0x0

    return p1
.end method

.method private glow(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;Lradiant/SmoothLine$Piece;DF)V
    .registers 42

    .line 484
    move-object/from16 v4, p4

    move-object/from16 v0, p5

    move-wide/from16 v1, p6

    iget-wide v5, v0, Lradiant/SmoothLine$Piece;->start:D

    cmpg-double v3, v1, v5

    if-lez v3, :cond_157

    iget-wide v5, v0, Lradiant/SmoothLine$Piece;->end:D

    const-wide v7, 0x4082c00000000000L    # 600.0

    add-double/2addr v5, v7

    cmpl-double v3, v1, v5

    if-lez v3, :cond_1a

    goto/16 :goto_157

    .line 485
    :cond_1a
    iget-object v3, v0, Lradiant/SmoothLine$Piece;->letters:[F

    array-length v3, v3

    const/4 v5, 0x1

    sub-int/2addr v3, v5

    .line 486
    iget v6, v4, Lradiant/SmoothLine$Row;->em:F

    .line 487
    const v7, 0x3f4ccccd    # 0.8f

    sget v8, Lradiant/SmoothLyrics;->glow:F

    mul-float/2addr v8, v7

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v0}, Lradiant/SmoothLine;->held(Lradiant/SmoothLine$Piece;)F

    move-result v9

    mul-float/2addr v8, v9

    mul-float v8, v8, p8

    .line 488
    add-int/lit8 v9, v3, 0x4

    new-array v15, v9, [I

    .line 489
    new-array v13, v9, [F

    .line 490
    const/high16 v9, 0x3f000000    # 0.5f

    mul-float v18, v6, v9

    .line 491
    iget v9, v0, Lradiant/SmoothLine$Piece;->left:F

    sub-float v11, v9, v18

    .line 492
    iget v9, v0, Lradiant/SmoothLine$Piece;->right:F

    add-float v22, v9, v18

    .line 493
    nop

    .line 494
    nop

    .line 495
    const/4 v9, 0x0

    const/4 v10, 0x0

    move v14, v9

    move v12, v10

    :goto_4c
    const/high16 v25, 0x40000000    # 2.0f

    const/16 v16, 0x2

    if-ge v14, v3, :cond_93

    .line 496
    invoke-static {v0, v14, v3, v1, v2}, Lradiant/SmoothLine;->letter(Lradiant/SmoothLine$Piece;IID)[F

    move-result-object v17

    .line 497
    move/from16 v19, v5

    aget v5, v17, v16

    invoke-static {v10, v5}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 498
    aget v5, v17, v9

    int-to-float v9, v3

    div-float/2addr v5, v9

    add-float/2addr v12, v5

    .line 499
    add-int/lit8 v5, v14, 0x2

    aget v9, v17, v16

    mul-float/2addr v9, v8

    invoke-static {v7, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    const/high16 v16, 0x437f0000    # 255.0f

    mul-float v9, v9, v16

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    shl-int/lit8 v9, v9, 0x18

    aput v9, v15, v5

    .line 500
    iget-object v9, v0, Lradiant/SmoothLine$Piece;->letters:[F

    aget v9, v9, v14

    move/from16 v17, v7

    iget-object v7, v0, Lradiant/SmoothLine$Piece;->letters:[F

    add-int/lit8 v14, v14, 0x1

    aget v7, v7, v14

    add-float/2addr v9, v7

    div-float v9, v9, v25

    sub-float/2addr v9, v11

    sub-float v7, v22, v11

    div-float/2addr v9, v7

    aput v9, v13, v5

    .line 495
    move/from16 v7, v17

    move/from16 v5, v19

    const/4 v9, 0x0

    goto :goto_4c

    .line 502
    :cond_93
    move/from16 v19, v5

    move/from16 v17, v7

    const v0, 0x3b83126f    # 0.004f

    cmpg-float v0, v10, v0

    if-gtz v0, :cond_9f

    return-void

    .line 504
    :cond_9f
    aget v0, v15, v16

    aput v0, v15, v19

    .line 505
    const v0, 0x3f19999a    # 0.6f

    mul-float v1, v18, v0

    sub-float v2, v22, v11

    div-float/2addr v1, v2

    aput v1, v13, v19

    .line 506
    add-int/lit8 v1, v3, 0x2

    add-int/lit8 v2, v3, 0x1

    aget v2, v15, v2

    aput v2, v15, v1

    .line 507
    aget v2, v13, v19

    sub-float v7, v17, v2

    aput v7, v13, v1

    .line 508
    add-int/lit8 v3, v3, 0x3

    aput v17, v13, v3

    .line 509
    iget v1, v4, Lradiant/SmoothLine$Row;->top:F

    sub-float v21, v1, v18

    iget v1, v4, Lradiant/SmoothLine$Row;->bottom:F

    add-float v23, v1, v18

    sget-object v24, Lradiant/SmoothLine;->layer:Landroid/graphics/Paint;

    move-object/from16 v19, p2

    move/from16 v20, v11

    invoke-virtual/range {v19 .. v24}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v14

    .line 510
    new-instance v26, Landroidx/compose/ui/graphics/Shadow;

    sget v1, Lradiant/SmoothLyrics;->sungArgb:I

    const v2, 0xffffff

    and-int/2addr v1, v2

    const/high16 v2, -0x2000000

    or-int/2addr v1, v2

    invoke-static {v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v27

    const v1, 0x3e23d70a    # 0.16f

    mul-float/2addr v1, v6

    const v2, 0x3fe66666    # 1.8f

    sget v3, Lradiant/SmoothLyrics;->glow:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float v31, v1, v0

    const/16 v32, 0x0

    const-wide/16 v29, 0x0

    invoke-direct/range {v26 .. v32}, Landroidx/compose/ui/graphics/Shadow;-><init>(JJFLkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 511
    const v0, 0x3d8b4396    # 0.068f

    mul-float/2addr v6, v0

    sget v0, Lradiant/SmoothLyrics;->rise:F

    mul-float/2addr v6, v0

    mul-float/2addr v6, v12

    mul-float v8, v6, p8

    const/4 v10, 0x0

    const v11, 0x3b808081

    const/4 v7, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v5, v20

    move/from16 v6, v22

    move-object/from16 v12, v26

    invoke-direct/range {v0 .. v12}, Lradiant/SmoothLine;->part(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;FFFFFFFLandroidx/compose/ui/graphics/Shadow;)V

    .line 512
    move v11, v5

    sget-object v0, Lradiant/SmoothLine;->mask:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/LinearGradient;

    move v1, v14

    const/4 v14, 0x0

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    move-object/from16 v16, v13

    move/from16 v13, v22

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 513
    sub-float v11, v11, v25

    iget v0, v4, Lradiant/SmoothLine$Row;->top:F

    sub-float v0, v0, v18

    sub-float v0, v0, v25

    add-float v22, v22, v25

    iget v2, v4, Lradiant/SmoothLine$Row;->bottom:F

    add-float v2, v2, v18

    add-float v2, v2, v25

    sget-object v3, Lradiant/SmoothLine;->mask:Landroid/graphics/Paint;

    move-object/from16 p3, p2

    move/from16 p5, v0

    move/from16 p7, v2

    move-object/from16 p8, v3

    move/from16 p4, v11

    move/from16 p6, v22

    invoke-virtual/range {p3 .. p8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 514
    move-object/from16 v2, p2

    invoke-virtual {v2, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 515
    return-void

    .line 484
    :cond_157
    :goto_157
    return-void
.end method

.method private static held(Lradiant/SmoothLine$Piece;)F
    .registers 5

    .line 454
    iget-wide v0, p0, Lradiant/SmoothLine$Piece;->end:D

    iget-wide v2, p0, Lradiant/SmoothLine$Piece;->start:D

    sub-double/2addr v0, v2

    const-wide v2, 0x408f400000000000L    # 1000.0

    sub-double/2addr v0, v2

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Lradiant/SmoothMath;->clamp(D)F

    move-result p0

    const v0, 0x3f19999a    # 0.6f

    mul-float/2addr p0, v0

    const v0, 0x3ecccccd    # 0.4f

    add-float/2addr p0, v0

    return p0
.end method

.method static lengths(I)[J
    .registers 12

    .line 120
    sget-object v0, Lradiant/WordLyrics;->lineSylDur:[[J

    .line 121
    sget-object v1, Lradiant/WordLyrics;->lineSylStart:[[J

    .line 122
    if-eqz v0, :cond_5d

    if-eqz v1, :cond_5d

    array-length v2, v0

    if-ge p0, v2, :cond_5d

    array-length v2, v1

    if-ge p0, v2, :cond_5d

    aget-object v2, v0, p0

    if-eqz v2, :cond_5d

    aget-object v2, v1, p0

    if-nez v2, :cond_17

    goto :goto_5d

    .line 123
    :cond_17
    aget-object v0, v0, p0

    .line 124
    aget-object v1, v1, p0

    .line 125
    sget-object v2, Lradiant/WordLyrics;->lineStarts:[J

    .line 126
    invoke-static {}, Lradiant/SmoothLyrics;->early()Z

    move-result v3

    if-eqz v3, :cond_5c

    if-eqz v2, :cond_5c

    const/4 v3, 0x1

    add-int/2addr p0, v3

    array-length v4, v2

    if-ge p0, v4, :cond_5c

    array-length v4, v0

    if-eqz v4, :cond_5c

    array-length v4, v1

    array-length v5, v0

    if-ge v4, v5, :cond_32

    goto :goto_5c

    .line 127
    :cond_32
    nop

    .line 128
    const/4 v4, 0x0

    :goto_34
    array-length v5, v0

    if-ge v3, v5, :cond_49

    aget-wide v5, v1, v3

    aget-wide v7, v0, v3

    add-long/2addr v5, v7

    aget-wide v7, v1, v4

    aget-wide v9, v0, v4

    add-long/2addr v7, v9

    cmp-long v5, v5, v7

    if-ltz v5, :cond_46

    move v4, v3

    :cond_46
    add-int/lit8 v3, v3, 0x1

    goto :goto_34

    .line 129
    :cond_49
    invoke-virtual {v0}, [J->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 130
    aget-wide v5, v1, v4

    aget-wide v7, v0, v4

    aget-wide v9, v2, p0

    invoke-static/range {v5 .. v10}, Lradiant/SmoothMath;->last(JJJ)J

    move-result-wide v1

    aput-wide v1, v0, v4

    .line 131
    return-object v0

    .line 126
    :cond_5c
    :goto_5c
    return-object v0

    .line 122
    :cond_5d
    :goto_5d
    const/4 p0, 0x0

    return-object p0
.end method

.method private static letter(Lradiant/SmoothLine$Piece;IID)[F
    .registers 13

    .line 443
    iget-wide v0, p0, Lradiant/SmoothLine$Piece;->end:D

    iget-wide v2, p0, Lradiant/SmoothLine$Piece;->start:D

    sub-double/2addr v0, v2

    .line 444
    iget-wide v2, p0, Lradiant/SmoothLine$Piece;->start:D

    sub-double v2, p3, v2

    const-wide/high16 v4, 0x3fe8000000000000L    # 0.75

    mul-double/2addr v4, v0

    int-to-double v6, p1

    mul-double/2addr v4, v6

    int-to-double p1, p2

    div-double/2addr v4, p1

    sub-double/2addr v2, v4

    .line 445
    const-wide p1, 0x3fd6666666666666L    # 0.35

    mul-double/2addr p1, v0

    const-wide v4, 0x408c200000000000L    # 900.0

    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide p1

    const-wide v4, 0x4072c00000000000L    # 300.0

    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    .line 446
    div-double v4, v2, p1

    invoke-static {v4, v5}, Lradiant/SmoothMath;->ease(D)F

    move-result v4

    .line 447
    const-wide v5, 0x3ff199999999999aL    # 1.1

    mul-double/2addr p1, v5

    sub-double p1, v2, p1

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v5

    const-wide v5, 0x407f400000000000L    # 500.0

    invoke-static {v5, v6, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    div-double/2addr p1, v0

    invoke-static {p1, p2}, Lradiant/SmoothMath;->ease(D)F

    move-result p1

    .line 448
    iget-wide v0, p0, Lradiant/SmoothLine$Piece;->end:D

    sub-double/2addr p3, v0

    div-double/2addr p3, v5

    invoke-static {p3, p4}, Lradiant/SmoothMath;->ease(D)F

    move-result p0

    .line 449
    invoke-static {v2, v3}, Lradiant/SmoothMath;->lift(D)F

    move-result p2

    const/high16 p3, 0x3f800000    # 1.0f

    sub-float p4, p3, p1

    mul-float/2addr p4, v4

    sub-float p0, p3, p0

    mul-float/2addr p4, p0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p1, v0

    sub-float/2addr p3, p1

    mul-float/2addr v4, p3

    mul-float/2addr v4, p0

    const/4 p0, 0x3

    new-array p0, p0, [F

    const/4 p1, 0x0

    aput p2, p0, p1

    const/4 p1, 0x1

    aput p4, p0, p1

    const/4 p1, 0x2

    aput v4, p0, p1

    return-object p0
.end method

.method private letters(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;Lradiant/SmoothLine$Piece;DFFFF)V
    .registers 33

    .line 459
    move-object/from16 v0, p5

    iget-object v1, v0, Lradiant/SmoothLine$Piece;->letters:[F

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 460
    move-object/from16 v7, p4

    iget v3, v7, Lradiant/SmoothLine$Row;->em:F

    .line 461
    invoke-static {v0}, Lradiant/SmoothLine;->held(Lradiant/SmoothLine$Piece;)F

    move-result v4

    sget v5, Lradiant/SmoothLyrics;->rise:F

    mul-float/2addr v4, v5

    mul-float v4, v4, p8

    .line 462
    new-array v5, v1, [F

    .line 463
    new-array v6, v1, [F

    .line 464
    nop

    .line 465
    const/4 v8, 0x0

    const/4 v9, 0x0

    move v10, v9

    :goto_1c
    const/high16 v16, 0x3f800000    # 1.0f

    if-ge v10, v1, :cond_5b

    .line 466
    move-wide/from16 v11, p6

    invoke-static {v0, v10, v1, v11, v12}, Lradiant/SmoothLine;->letter(Lradiant/SmoothLine$Piece;IID)[F

    move-result-object v13

    .line 467
    const v14, 0x3d4ccccd    # 0.05f

    aget v15, v13, v2

    mul-float/2addr v15, v14

    mul-float/2addr v15, v4

    add-float v15, v15, v16

    aput v15, v5, v10

    .line 468
    const v14, 0x3d8b4396    # 0.068f

    aget v15, v13, v9

    mul-float/2addr v15, v14

    sget v14, Lradiant/SmoothLyrics;->rise:F

    mul-float/2addr v15, v14

    mul-float v15, v15, p8

    const v14, 0x3ca3d70a    # 0.02f

    aget v13, v13, v2

    mul-float/2addr v13, v14

    mul-float/2addr v13, v4

    add-float/2addr v15, v13

    mul-float/2addr v15, v3

    aput v15, v6, v10

    .line 469
    aget v13, v5, v10

    sub-float v13, v13, v16

    iget-object v14, v0, Lradiant/SmoothLine$Piece;->letters:[F

    add-int/lit8 v15, v10, 0x1

    aget v14, v14, v15

    iget-object v2, v0, Lradiant/SmoothLine$Piece;->letters:[F

    aget v2, v2, v10

    sub-float/2addr v14, v2

    mul-float/2addr v13, v14

    add-float/2addr v8, v13

    .line 465
    move v10, v15

    const/4 v2, 0x1

    goto :goto_1c

    .line 472
    :cond_5b
    neg-float v2, v8

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 473
    move v10, v2

    move v2, v9

    :goto_61
    if-ge v2, v1, :cond_a4

    .line 474
    iget-object v3, v0, Lradiant/SmoothLine$Piece;->letters:[F

    aget v13, v3, v2

    .line 475
    iget-object v3, v0, Lradiant/SmoothLine$Piece;->letters:[F

    add-int/lit8 v17, v2, 0x1

    aget v18, v3, v17

    .line 476
    if-nez v2, :cond_72

    move/from16 v8, p10

    goto :goto_73

    :cond_72
    move v8, v13

    :goto_73
    add-int/lit8 v3, v1, -0x1

    if-ne v2, v3, :cond_7a

    move/from16 v9, p11

    goto :goto_7c

    :cond_7a
    move/from16 v9, v18

    :goto_7c
    aget v11, v6, v2

    aget v12, v5, v2

    const/4 v15, 0x0

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v14, p9

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    invoke-direct/range {v3 .. v15}, Lradiant/SmoothLine;->part(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;FFFFFFFLandroidx/compose/ui/graphics/Shadow;)V

    .line 477
    aget v2, v19, v2

    sub-float v2, v2, v16

    sub-float v18, v18, v13

    mul-float v2, v2, v18

    add-float/2addr v10, v2

    .line 473
    move-object/from16 v7, p4

    move/from16 v2, v17

    move-object/from16 v5, v19

    move-object/from16 v6, v20

    goto :goto_61

    .line 479
    :cond_a4
    return-void
.end method

.method private measure(Landroidx/compose/ui/text/TextLayoutResult;)V
    .registers 38

    .line 208
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Landroidx/compose/ui/text/TextLayoutResult;->getLineCount()I

    move-result v6

    new-array v2, v6, [Lradiant/SmoothLine$Row;

    .line 209
    invoke-static {v1}, Lradiant/SylLayout;->em(Landroidx/compose/ui/text/TextLayoutResult;)F

    move-result v7

    .line 210
    const/4 v9, 0x0

    :goto_f
    iget-object v3, v0, Lradiant/SmoothLine;->small:[Z

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-nez v3, :cond_17

    move v3, v5

    goto :goto_18

    :cond_17
    move v3, v4

    :goto_18
    if-ge v9, v3, :cond_230

    .line 211
    iget-object v3, v0, Lradiant/SmoothLine;->syl:[Ljava/lang/String;

    array-length v3, v3

    new-array v3, v3, [I

    .line 212
    nop

    .line 213
    move v11, v4

    const/4 v4, 0x0

    const/4 v10, 0x0

    :goto_23
    iget-object v12, v0, Lradiant/SmoothLine;->syl:[Ljava/lang/String;

    array-length v12, v12

    if-ge v10, v12, :cond_3f

    iget-object v12, v0, Lradiant/SmoothLine;->small:[Z

    if-eqz v12, :cond_37

    iget-object v12, v0, Lradiant/SmoothLine;->small:[Z

    aget-boolean v12, v12, v10

    if-ne v9, v5, :cond_34

    move v13, v5

    goto :goto_35

    :cond_34
    const/4 v13, 0x0

    :goto_35
    if-ne v12, v13, :cond_3c

    :cond_37
    add-int/lit8 v12, v4, 0x1

    aput v10, v3, v4

    move v4, v12

    :cond_3c
    add-int/lit8 v10, v10, 0x1

    goto :goto_23

    .line 214
    :cond_3f
    const/4 v10, 0x0

    :goto_40
    if-ge v10, v4, :cond_211

    .line 215
    aget v12, v3, v10

    .line 216
    iget-object v13, v0, Lradiant/SmoothLine;->vis:[I

    aget v13, v13, v12

    iget-object v14, v0, Lradiant/SmoothLine;->beg:[I

    aget v14, v14, v12

    if-gt v13, v14, :cond_5d

    move-object/from16 v19, v2

    move-object/from16 v23, v3

    move v15, v6

    move/from16 v26, v7

    move/from16 v27, v9

    move/from16 v20, v10

    move/from16 v16, v11

    goto/16 :goto_201

    .line 217
    :cond_5d
    iget-object v13, v0, Lradiant/SmoothLine;->start:[J

    aget-wide v14, v13, v12

    long-to-double v13, v14

    .line 218
    iget-object v15, v0, Lradiant/SmoothLine;->dur:[J

    move/from16 v16, v11

    move/from16 v17, v12

    aget-wide v11, v15, v17

    move/from16 v18, v5

    move v15, v6

    const-wide/16 v5, 0x1

    invoke-static {v5, v6, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    long-to-double v5, v5

    add-double/2addr v5, v13

    .line 219
    add-int/lit8 v11, v10, 0x1

    if-ge v11, v4, :cond_83

    iget-object v12, v0, Lradiant/SmoothLine;->start:[J

    aget v19, v3, v11

    move/from16 v20, v9

    aget-wide v8, v12, v19

    long-to-double v8, v8

    goto :goto_8a

    :cond_83
    move/from16 v20, v9

    const-wide v8, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 220
    :goto_8a
    cmpl-double v12, v8, v13

    if-lez v12, :cond_92

    invoke-static {v5, v6, v8, v9}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    .line 222
    :cond_92
    iget-object v12, v0, Lradiant/SmoothLine;->vis:[I

    aget v12, v12, v17

    move-object/from16 v19, v2

    iget-object v2, v0, Lradiant/SmoothLine;->beg:[I

    aget v2, v2, v17

    sub-int/2addr v12, v2

    mul-int/lit8 v12, v12, 0x2

    new-array v2, v12, [F

    .line 223
    nop

    .line 224
    iget-object v12, v0, Lradiant/SmoothLine;->beg:[I

    aget v12, v12, v17

    const/16 v21, 0x0

    move-object/from16 v22, v2

    move/from16 v2, v21

    :goto_ac
    move-object/from16 v23, v3

    iget-object v3, v0, Lradiant/SmoothLine;->vis:[I

    aget v3, v3, v17

    if-ge v12, v3, :cond_e8

    .line 225
    invoke-virtual {v1, v12}, Landroidx/compose/ui/text/TextLayoutResult;->getBoundingBox(I)Landroidx/compose/ui/geometry/Rect;

    move-result-object v3

    .line 226
    move-object/from16 v24, v3

    iget-object v3, v0, Lradiant/SmoothLine;->beg:[I

    aget v3, v3, v17

    sub-int v3, v12, v3

    mul-int/lit8 v3, v3, 0x2

    invoke-virtual/range {v24 .. v24}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v25

    aput v25, v22, v3

    .line 227
    iget-object v3, v0, Lradiant/SmoothLine;->beg:[I

    aget v3, v3, v17

    sub-int v3, v12, v3

    mul-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x1

    invoke-virtual/range {v24 .. v24}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v25

    aput v25, v22, v3

    .line 228
    invoke-virtual/range {v24 .. v24}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v3

    invoke-virtual/range {v24 .. v24}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v24

    sub-float v3, v3, v24

    add-float/2addr v2, v3

    .line 224
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v3, v23

    goto :goto_ac

    .line 230
    :cond_e8
    nop

    .line 231
    iget-object v3, v0, Lradiant/SmoothLine;->beg:[I

    aget v3, v3, v17

    move/from16 v12, v21

    :goto_ef
    move-wide/from16 v24, v5

    iget-object v5, v0, Lradiant/SmoothLine;->vis:[I

    aget v5, v5, v17

    if-ge v3, v5, :cond_1fb

    .line 232
    invoke-virtual {v1, v3}, Landroidx/compose/ui/text/TextLayoutResult;->getLineForOffset(I)I

    move-result v5

    .line 233
    nop

    .line 234
    const v6, 0x7f7fffff    # Float.MAX_VALUE

    const v26, -0x800001

    move/from16 v27, v26

    move/from16 v26, v7

    move/from16 v7, v27

    move/from16 v27, v21

    .line 235
    :goto_10a
    move-wide/from16 v28, v8

    iget-object v8, v0, Lradiant/SmoothLine;->vis:[I

    aget v8, v8, v17

    if-ge v3, v8, :cond_154

    invoke-virtual {v1, v3}, Landroidx/compose/ui/text/TextLayoutResult;->getLineForOffset(I)I

    move-result v8

    if-ne v8, v5, :cond_154

    .line 236
    iget-object v8, v0, Lradiant/SmoothLine;->beg:[I

    aget v8, v8, v17

    sub-int v8, v3, v8

    mul-int/lit8 v8, v8, 0x2

    aget v8, v22, v8

    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 237
    iget-object v8, v0, Lradiant/SmoothLine;->beg:[I

    aget v8, v8, v17

    sub-int v8, v3, v8

    mul-int/lit8 v8, v8, 0x2

    add-int/lit8 v8, v8, 0x1

    aget v8, v22, v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 238
    iget-object v8, v0, Lradiant/SmoothLine;->beg:[I

    aget v8, v8, v17

    sub-int v8, v3, v8

    mul-int/lit8 v8, v8, 0x2

    add-int/lit8 v8, v8, 0x1

    aget v8, v22, v8

    iget-object v9, v0, Lradiant/SmoothLine;->beg:[I

    aget v9, v9, v17

    sub-int v9, v3, v9

    mul-int/lit8 v9, v9, 0x2

    aget v9, v22, v9

    sub-float/2addr v8, v9

    add-float v27, v27, v8

    .line 235
    add-int/lit8 v3, v3, 0x1

    move-wide/from16 v8, v28

    goto :goto_10a

    .line 240
    :cond_154
    aget-object v8, v19, v5

    .line 241
    if-nez v8, :cond_186

    .line 242
    new-instance v8, Lradiant/SmoothLine$Row;

    invoke-direct {v8, v5}, Lradiant/SmoothLine$Row;-><init>(I)V

    aput-object v8, v19, v5

    .line 243
    invoke-virtual {v1, v5}, Landroidx/compose/ui/text/TextLayoutResult;->getLineTop(I)F

    move-result v9

    iput v9, v8, Lradiant/SmoothLine$Row;->top:F

    .line 244
    invoke-virtual {v1, v5}, Landroidx/compose/ui/text/TextLayoutResult;->getLineBottom(I)F

    move-result v9

    iput v9, v8, Lradiant/SmoothLine$Row;->bottom:F

    .line 245
    invoke-virtual {v1, v5}, Landroidx/compose/ui/text/TextLayoutResult;->getLineBaseline(I)F

    move-result v9

    iput v9, v8, Lradiant/SmoothLine$Row;->base:F

    .line 246
    move/from16 v9, v20

    move/from16 v20, v10

    move/from16 v10, v18

    if-ne v9, v10, :cond_17f

    const v10, 0x3f0ccccd    # 0.55f

    mul-float v10, v10, v26

    goto :goto_181

    :cond_17f
    move/from16 v10, v26

    :goto_181
    iput v10, v8, Lradiant/SmoothLine$Row;->em:F

    .line 247
    iput v6, v8, Lradiant/SmoothLine$Row;->left:F

    goto :goto_18a

    .line 241
    :cond_186
    move/from16 v9, v20

    move/from16 v20, v10

    .line 249
    :goto_18a
    iget v10, v8, Lradiant/SmoothLine$Row;->right:F

    invoke-static {v10, v7}, Ljava/lang/Math;->max(FF)F

    move-result v10

    iput v10, v8, Lradiant/SmoothLine$Row;->right:F

    .line 250
    sub-double v30, v24, v13

    move-wide/from16 v32, v13

    float-to-double v13, v12

    mul-double v13, v13, v30

    const/high16 v10, 0x3f800000    # 1.0f

    move/from16 v34, v12

    invoke-static {v10, v2}, Ljava/lang/Math;->max(FF)F

    move-result v12

    move/from16 v35, v11

    float-to-double v10, v12

    div-double/2addr v13, v10

    add-double v13, v32, v13

    .line 251
    add-float v12, v34, v27

    .line 252
    float-to-double v10, v12

    mul-double v30, v30, v10

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v10, v2}, Ljava/lang/Math;->max(FF)F

    move-result v10

    float-to-double v10, v10

    div-double v30, v30, v10

    add-double v10, v32, v30

    .line 253
    move/from16 v27, v9

    move-wide/from16 v30, v10

    float-to-double v9, v6

    invoke-virtual {v8, v13, v14, v9, v10}, Lradiant/SmoothLine$Row;->key(DD)V

    .line 255
    move/from16 v10, v35

    if-ge v10, v4, :cond_1d2

    iget-object v6, v0, Lradiant/SmoothLine;->beg:[I

    aget v9, v23, v10

    aget v6, v6, v9

    invoke-virtual {v1, v6}, Landroidx/compose/ui/text/TextLayoutResult;->getLineForOffset(I)I

    move-result v6

    if-eq v6, v5, :cond_1d0

    goto :goto_1d2

    :cond_1d0
    const/4 v5, 0x0

    goto :goto_1d3

    :cond_1d2
    :goto_1d2
    const/4 v5, 0x1

    .line 256
    :goto_1d3
    iget-object v6, v0, Lradiant/SmoothLine;->vis:[I

    aget v6, v6, v17

    if-lt v3, v6, :cond_1e3

    if-nez v5, :cond_1e3

    sub-double v5, v28, v30

    const-wide/high16 v13, 0x4054000000000000L    # 80.0

    cmpl-double v5, v5, v13

    if-lez v5, :cond_1e9

    :cond_1e3
    float-to-double v5, v7

    move-wide/from16 v13, v30

    invoke-virtual {v8, v13, v14, v5, v6}, Lradiant/SmoothLine$Row;->key(DD)V

    .line 257
    :cond_1e9
    nop

    .line 258
    move v11, v10

    move/from16 v10, v20

    move-wide/from16 v5, v24

    move/from16 v7, v26

    move/from16 v20, v27

    move-wide/from16 v8, v28

    move-wide/from16 v13, v32

    const/16 v18, 0x1

    goto/16 :goto_ef

    .line 231
    :cond_1fb
    move/from16 v26, v7

    move/from16 v27, v20

    move/from16 v20, v10

    .line 214
    :goto_201
    add-int/lit8 v10, v20, 0x1

    move v6, v15

    move/from16 v11, v16

    move-object/from16 v2, v19

    move-object/from16 v3, v23

    move/from16 v7, v26

    move/from16 v9, v27

    const/4 v5, 0x1

    goto/16 :goto_40

    .line 260
    :cond_211
    move-object/from16 v19, v2

    move-object/from16 v23, v3

    move v15, v6

    move/from16 v26, v7

    move/from16 v27, v9

    const/4 v10, 0x1

    if-ne v9, v10, :cond_21f

    move v5, v10

    goto :goto_220

    :cond_21f
    const/4 v5, 0x0

    :goto_220
    move-object/from16 v2, v19

    move-object/from16 v3, v23

    invoke-direct/range {v0 .. v5}, Lradiant/SmoothLine;->words(Landroidx/compose/ui/text/TextLayoutResult;[Lradiant/SmoothLine$Row;[IIZ)V

    .line 210
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p1

    move v6, v15

    move/from16 v7, v26

    goto/16 :goto_f

    .line 262
    :cond_230
    move v15, v6

    .line 263
    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_233
    if-ge v1, v15, :cond_23e

    aget-object v4, v2, v1

    if-eqz v4, :cond_23b

    add-int/lit8 v3, v3, 0x1

    :cond_23b
    add-int/lit8 v1, v1, 0x1

    goto :goto_233

    .line 264
    :cond_23e
    new-array v1, v3, [Lradiant/SmoothLine$Row;

    .line 265
    nop

    .line 266
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_243
    if-ge v3, v15, :cond_25e

    aget-object v5, v2, v3

    .line 267
    if-nez v5, :cond_24a

    goto :goto_25b

    .line 268
    :cond_24a
    iget-object v6, v5, Lradiant/SmoothLine$Row;->t:[D

    iget-object v7, v5, Lradiant/SmoothLine$Row;->x:[D

    iget v8, v5, Lradiant/SmoothLine$Row;->n:I

    invoke-static {v6, v7, v8}, Lradiant/SmoothMath;->slopes([D[DI)[D

    move-result-object v6

    iput-object v6, v5, Lradiant/SmoothLine$Row;->slope:[D

    .line 269
    add-int/lit8 v6, v4, 0x1

    aput-object v5, v1, v4

    move v4, v6

    .line 266
    :goto_25b
    add-int/lit8 v3, v3, 0x1

    goto :goto_243

    .line 271
    :cond_25e
    const/4 v8, 0x0

    :goto_25f
    if-ge v8, v4, :cond_28c

    .line 272
    aget-object v2, v1, v8

    .line 273
    if-nez v8, :cond_26b

    iget v3, v2, Lradiant/SmoothLine$Row;->top:F

    iget v5, v2, Lradiant/SmoothLine$Row;->em:F

    sub-float/2addr v3, v5

    goto :goto_273

    :cond_26b
    add-int/lit8 v3, v8, -0x1

    aget-object v3, v1, v3

    invoke-static {v3, v2}, Lradiant/SmoothLine;->between(Lradiant/SmoothLine$Row;Lradiant/SmoothLine$Row;)F

    move-result v3

    :goto_273
    iput v3, v2, Lradiant/SmoothLine$Row;->over:F

    .line 274
    add-int/lit8 v3, v4, -0x1

    if-ne v8, v3, :cond_27f

    iget v3, v2, Lradiant/SmoothLine$Row;->bottom:F

    iget v5, v2, Lradiant/SmoothLine$Row;->em:F

    add-float/2addr v3, v5

    goto :goto_287

    :cond_27f
    add-int/lit8 v3, v8, 0x1

    aget-object v3, v1, v3

    invoke-static {v2, v3}, Lradiant/SmoothLine;->between(Lradiant/SmoothLine$Row;Lradiant/SmoothLine$Row;)F

    move-result v3

    :goto_287
    iput v3, v2, Lradiant/SmoothLine$Row;->under:F

    .line 271
    add-int/lit8 v8, v8, 0x1

    goto :goto_25f

    .line 276
    :cond_28c
    iput-object v1, v0, Lradiant/SmoothLine;->rows:[Lradiant/SmoothLine$Row;

    .line 277
    return-void
.end method

.method static of(I)Lradiant/SmoothLine;
    .registers 18

    .line 136
    move/from16 v0, p0

    sget-object v1, Lradiant/WordLyrics;->lineSylText:[[Ljava/lang/String;

    .line 137
    sget-object v2, Lradiant/WordLyrics;->lineSylStart:[[J

    .line 138
    sget-object v3, Lradiant/WordLyrics;->lineSylDur:[[J

    .line 139
    if-eqz v1, :cond_145

    if-eqz v2, :cond_145

    if-eqz v3, :cond_145

    array-length v5, v1

    if-ge v0, v5, :cond_145

    array-length v5, v2

    if-ge v0, v5, :cond_145

    array-length v3, v3

    if-lt v0, v3, :cond_1b

    const/16 v16, 0x0

    goto/16 :goto_147

    .line 140
    :cond_1b
    aget-object v8, v1, v0

    .line 141
    aget-object v9, v2, v0

    .line 142
    invoke-static {v0}, Lradiant/SmoothLine;->lengths(I)[J

    move-result-object v10

    .line 143
    if-eqz v8, :cond_142

    if-eqz v9, :cond_142

    if-eqz v10, :cond_142

    array-length v1, v8

    if-eqz v1, :cond_142

    array-length v1, v9

    array-length v2, v8

    if-lt v1, v2, :cond_142

    array-length v1, v10

    array-length v2, v8

    if-ge v1, v2, :cond_38

    const/16 v16, 0x0

    goto/16 :goto_144

    .line 144
    :cond_38
    array-length v1, v8

    .line 145
    sget-object v2, Lradiant/WordLyrics;->lineSylBg:[[Z

    invoke-static {v2, v0, v1}, Lradiant/WordLyrics;->bgFlags([[ZII)[Z

    move-result-object v11

    .line 147
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 148
    new-array v12, v1, [I

    .line 149
    new-array v13, v1, [I

    .line 150
    nop

    .line 151
    const/4 v6, 0x0

    const/4 v7, -0x1

    :goto_4b
    const/4 v14, 0x1

    if-nez v11, :cond_50

    move v15, v14

    goto :goto_51

    :cond_50
    const/4 v15, 0x2

    :goto_51
    if-ge v6, v15, :cond_cd

    .line 152
    const/4 v15, 0x0

    :goto_54
    if-ge v15, v1, :cond_c7

    .line 153
    if-eqz v11, :cond_64

    aget-boolean v3, v11, v15

    if-ne v6, v14, :cond_5e

    move v4, v14

    goto :goto_5f

    :cond_5e
    const/4 v4, 0x0

    :goto_5f
    const/16 v16, 0x0

    if-eq v3, v4, :cond_66

    goto :goto_c3

    :cond_64
    const/16 v16, 0x0

    .line 154
    :cond_66
    const/16 v3, 0x20

    if-ne v6, v14, :cond_98

    if-gez v7, :cond_98

    .line 156
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    move v7, v4

    .line 157
    :goto_71
    if-lez v7, :cond_7e

    add-int/lit8 v4, v7, -0x1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v4

    if-gt v4, v3, :cond_7e

    add-int/lit8 v7, v7, -0x1

    goto :goto_71

    .line 158
    :cond_7e
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 159
    const/4 v4, 0x0

    :goto_82
    if-ge v4, v1, :cond_97

    .line 160
    aget v5, v12, v4

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    aput v5, v12, v4

    .line 161
    aget v5, v13, v4

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    aput v5, v13, v4

    .line 159
    add-int/lit8 v4, v4, 0x1

    goto :goto_82

    .line 163
    :cond_97
    nop

    .line 165
    :cond_98
    if-ne v6, v14, :cond_a1

    aget-object v4, v8, v15

    invoke-static {v4}, Lradiant/WordLyrics;->stripBrackets(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_a3

    :cond_a1
    aget-object v4, v8, v15

    .line 166
    :goto_a3
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    aput v5, v12, v15

    .line 167
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    .line 169
    :goto_b0
    if-lez v5, :cond_be

    add-int/lit8 v14, v5, -0x1

    invoke-virtual {v4, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-gt v14, v3, :cond_be

    add-int/lit8 v5, v5, -0x1

    const/4 v14, 0x1

    goto :goto_b0

    .line 170
    :cond_be
    aget v3, v12, v15

    add-int/2addr v3, v5

    aput v3, v13, v15

    .line 152
    :goto_c3
    add-int/lit8 v15, v15, 0x1

    const/4 v14, 0x1

    goto :goto_54

    .line 151
    :cond_c7
    const/16 v16, 0x0

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_4b

    .line 173
    :cond_cd
    const/16 v16, 0x0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 174
    const/4 v2, 0x0

    :goto_d4
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_f4

    .line 175
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 176
    const/16 v4, 0x590

    if-lt v3, v4, :cond_e6

    const/16 v4, 0x8ff

    if-le v3, v4, :cond_f0

    :cond_e6
    const v4, 0xfb1d

    if-lt v3, v4, :cond_f1

    const v4, 0xfefc

    if-gt v3, v4, :cond_f1

    :cond_f0
    return-object v16

    .line 174
    :cond_f1
    add-int/lit8 v2, v2, 0x1

    goto :goto_d4

    .line 178
    :cond_f4
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    .line 179
    if-nez v2, :cond_fb

    return-object v16

    .line 180
    :cond_fb
    new-instance v3, Landroidx/compose/ui/text/AnnotatedString$Builder;

    invoke-direct {v3, v1}, Landroidx/compose/ui/text/AnnotatedString$Builder;-><init>(Ljava/lang/String;)V

    .line 181
    invoke-static {}, Lradiant/WordLyrics;->ctxSingers()Z

    move-result v4

    if-eqz v4, :cond_10f

    sget-boolean v4, Lradiant/WordLyrics;->dualSide:Z

    if-eqz v4, :cond_10f

    invoke-static {v0}, Lradiant/WordLyrics;->sideOf(I)I

    move-result v0

    goto :goto_110

    :cond_10f
    const/4 v0, -0x1

    .line 182
    :goto_110
    if-ltz v7, :cond_114

    move v4, v7

    goto :goto_115

    :cond_114
    move v4, v2

    .line 183
    :goto_115
    if-ltz v0, :cond_121

    if-lez v4, :cond_121

    const/4 v5, 0x0

    invoke-static {v0, v5}, Lradiant/WordLyrics;->paraStyle(IZ)Landroidx/compose/ui/text/ParagraphStyle;

    move-result-object v6

    invoke-virtual {v3, v6, v5, v4}, Landroidx/compose/ui/text/AnnotatedString$Builder;->addStyle(Landroidx/compose/ui/text/ParagraphStyle;II)V

    .line 184
    :cond_121
    if-ltz v7, :cond_137

    if-ge v7, v2, :cond_137

    .line 185
    const/4 v4, 0x1

    invoke-static {v0, v4}, Lradiant/WordLyrics;->paraStyle(IZ)Landroidx/compose/ui/text/ParagraphStyle;

    move-result-object v0

    invoke-virtual {v3, v0, v7, v2}, Landroidx/compose/ui/text/AnnotatedString$Builder;->addStyle(Landroidx/compose/ui/text/ParagraphStyle;II)V

    .line 186
    const v0, 0x3f0ccccd    # 0.55f

    invoke-static {v0}, Lradiant/WordLyrics;->emSpan(F)Landroidx/compose/ui/text/SpanStyle;

    move-result-object v0

    invoke-virtual {v3, v0, v7, v2}, Landroidx/compose/ui/text/AnnotatedString$Builder;->addStyle(Landroidx/compose/ui/text/SpanStyle;II)V

    .line 188
    :cond_137
    new-instance v5, Lradiant/SmoothLine;

    invoke-virtual {v3}, Landroidx/compose/ui/text/AnnotatedString$Builder;->toAnnotatedString()Landroidx/compose/ui/text/AnnotatedString;

    move-result-object v6

    move-object v7, v1

    invoke-direct/range {v5 .. v13}, Lradiant/SmoothLine;-><init>(Landroidx/compose/ui/text/AnnotatedString;Ljava/lang/String;[Ljava/lang/String;[J[J[Z[I[I)V

    return-object v5

    .line 143
    :cond_142
    const/16 v16, 0x0

    :goto_144
    return-object v16

    .line 139
    :cond_145
    const/16 v16, 0x0

    :goto_147
    return-object v16
.end method

.method private static paint(Landroidx/compose/ui/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;FLandroidx/compose/ui/graphics/Shadow;)V
    .registers 13

    .line 524
    sget v0, Lradiant/SmoothLine;->ink:I

    .line 525
    ushr-int/lit8 v1, v0, 0x18

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    mul-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 526
    invoke-virtual {p1}, Landroidx/compose/ui/text/TextLayoutResult;->getMultiParagraph()Landroidx/compose/ui/text/MultiParagraph;

    move-result-object v1

    const p1, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    invoke-static {p1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v3

    .line 527
    if-nez p3, :cond_27

    sget-object p1, Landroidx/compose/ui/graphics/Shadow;->Companion:Landroidx/compose/ui/graphics/Shadow$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/graphics/Shadow$Companion;->getNone()Landroidx/compose/ui/graphics/Shadow;

    move-result-object p3

    :cond_27
    move-object v5, p3

    .line 526
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x3

    move-object v2, p0

    invoke-virtual/range {v1 .. v8}, Landroidx/compose/ui/text/MultiParagraph;->paint-LG529CI(Landroidx/compose/ui/graphics/Canvas;JLandroidx/compose/ui/graphics/Shadow;Landroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/graphics/drawscope/DrawStyle;I)V

    .line 528
    return-void
.end method

.method private part(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;FFFFFFFLandroidx/compose/ui/graphics/Shadow;)V
    .registers 15

    .line 432
    invoke-virtual {p2}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 433
    neg-float v1, p8

    invoke-virtual {p2, p7, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 434
    const/high16 p7, 0x3f800000    # 1.0f

    cmpl-float p7, p9, p7

    if-eqz p7, :cond_13

    iget p7, p4, Lradiant/SmoothLine$Row;->base:F

    invoke-virtual {p2, p9, p9, p10, p7}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 435
    :cond_13
    iget p7, p4, Lradiant/SmoothLine$Row;->over:F

    iget p4, p4, Lradiant/SmoothLine$Row;->under:F

    invoke-virtual {p2, p5, p7, p6, p4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 436
    const/4 p4, 0x0

    cmpl-float p5, p8, p4

    if-eqz p5, :cond_25

    const p5, 0x38d1b717    # 1.0E-4f

    invoke-virtual {p2, p4, p5}, Landroid/graphics/Canvas;->skew(FF)V

    .line 437
    :cond_25
    invoke-static {p1, p3, p11, p12}, Lradiant/SmoothLine;->paint(Landroidx/compose/ui/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;FLandroidx/compose/ui/graphics/Shadow;)V

    .line 438
    invoke-virtual {p2, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 439
    return-void
.end method

.method private pieces(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;DFF)V
    .registers 25

    .line 413
    move-object/from16 v4, p4

    iget v13, v4, Lradiant/SmoothLine$Row;->em:F

    .line 414
    iget-object v0, v4, Lradiant/SmoothLine$Row;->pieces:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v14

    .line 415
    const/4 v0, 0x0

    move v15, v0

    :goto_c
    if-ge v15, v14, :cond_94

    .line 416
    iget-object v0, v4, Lradiant/SmoothLine$Row;->pieces:Ljava/util/ArrayList;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lradiant/SmoothLine$Piece;

    .line 418
    const/high16 v0, 0x40000000    # 2.0f

    if-nez v15, :cond_1f

    iget v1, v5, Lradiant/SmoothLine$Piece;->left:F

    sub-float/2addr v1, v13

    goto :goto_2f

    :cond_1f
    iget-object v1, v4, Lradiant/SmoothLine$Row;->pieces:Ljava/util/ArrayList;

    add-int/lit8 v2, v15, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lradiant/SmoothLine$Piece;

    iget v1, v1, Lradiant/SmoothLine$Piece;->right:F

    iget v2, v5, Lradiant/SmoothLine$Piece;->left:F

    add-float/2addr v1, v2

    div-float/2addr v1, v0

    :goto_2f
    move v10, v1

    .line 419
    add-int/lit8 v1, v14, -0x1

    if-ne v15, v1, :cond_38

    iget v0, v5, Lradiant/SmoothLine$Piece;->right:F

    add-float/2addr v0, v13

    goto :goto_49

    :cond_38
    iget v1, v5, Lradiant/SmoothLine$Piece;->right:F

    iget-object v2, v4, Lradiant/SmoothLine$Row;->pieces:Ljava/util/ArrayList;

    add-int/lit8 v3, v15, 0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lradiant/SmoothLine$Piece;

    iget v2, v2, Lradiant/SmoothLine$Piece;->left:F

    add-float/2addr v1, v2

    div-float v0, v1, v0

    :goto_49
    move v11, v0

    .line 420
    iget-object v0, v5, Lradiant/SmoothLine$Piece;->letters:[F

    if-eqz v0, :cond_66

    iget-wide v0, v5, Lradiant/SmoothLine$Piece;->start:D

    cmpl-double v0, p5, v0

    if-lez v0, :cond_66

    .line 421
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-wide/from16 v6, p5

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v0 .. v11}, Lradiant/SmoothLine;->letters(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;Lradiant/SmoothLine$Piece;DFFFF)V

    .line 422
    goto :goto_8e

    .line 424
    :cond_66
    const v0, 0x3d8b4396    # 0.068f

    mul-float/2addr v0, v13

    sget v1, Lradiant/SmoothLyrics;->rise:F

    mul-float/2addr v0, v1

    iget-wide v1, v5, Lradiant/SmoothLine$Piece;->start:D

    sub-double v1, p5, v1

    invoke-static {v1, v2}, Lradiant/SmoothMath;->lift(D)F

    move-result v1

    mul-float/2addr v0, v1

    mul-float v8, v0, p7

    .line 425
    move v5, v10

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move v6, v11

    move/from16 v11, p8

    invoke-direct/range {v0 .. v12}, Lradiant/SmoothLine;->part(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;FFFFFFFLandroidx/compose/ui/graphics/Shadow;)V

    .line 415
    :goto_8e
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v4, p4

    goto/16 :goto_c

    .line 427
    :cond_94
    return-void
.end method

.method private row(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;DFZF)V
    .registers 29

    .line 378
    move-object/from16 v4, p4

    iget v0, v4, Lradiant/SmoothLine$Row;->em:F

    .line 379
    const v1, 0x3ee66666    # 0.45f

    mul-float v9, v0, v1

    .line 380
    iget-object v10, v4, Lradiant/SmoothLine$Row;->t:[D

    iget-object v11, v4, Lradiant/SmoothLine$Row;->x:[D

    iget-object v12, v4, Lradiant/SmoothLine$Row;->slope:[D

    iget v13, v4, Lradiant/SmoothLine$Row;->n:I

    move-wide/from16 v14, p5

    invoke-static/range {v10 .. v15}, Lradiant/SmoothMath;->at([D[D[DID)D

    move-result-wide v1

    .line 381
    const v3, 0x3f2e147b    # 0.68f

    mul-float/2addr v0, v3

    sget v3, Lradiant/SmoothLyrics;->soft:F

    mul-float/2addr v0, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 382
    iget v0, v4, Lradiant/SmoothLine$Row;->left:F

    float-to-double v5, v0

    sub-double v5, v1, v5

    iget v0, v4, Lradiant/SmoothLine$Row;->right:F

    iget v7, v4, Lradiant/SmoothLine$Row;->left:F

    sub-float/2addr v0, v7

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v7, v0

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Lradiant/SmoothMath;->clamp(D)F

    move-result v0

    .line 384
    double-to-float v1, v1

    sub-float v0, v3, v0

    mul-float/2addr v0, v10

    sub-float v12, v1, v0

    .line 385
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p8, :cond_50

    iget-object v2, v4, Lradiant/SmoothLine$Row;->t:[D

    iget v5, v4, Lradiant/SmoothLine$Row;->n:I

    sub-int/2addr v5, v1

    aget-wide v5, v2, v5

    cmpl-double v2, p5, v5

    if-ltz v2, :cond_4e

    goto :goto_50

    :cond_4e
    move v11, v0

    goto :goto_51

    :cond_50
    :goto_50
    move v11, v1

    .line 386
    :goto_51
    if-eqz p8, :cond_5d

    iget-object v2, v4, Lradiant/SmoothLine$Row;->t:[D

    aget-wide v5, v2, v0

    cmpg-double v2, p5, v5

    if-gtz v2, :cond_5d

    move v13, v1

    goto :goto_5e

    :cond_5d
    move v13, v0

    .line 387
    :goto_5e
    sub-float v3, v3, p9

    mul-float v3, v3, p7

    add-float v14, p9, v3

    .line 389
    sget v0, Lradiant/SmoothLyrics;->glow:F

    const/4 v15, 0x0

    cmpl-float v0, v0, v15

    if-lez v0, :cond_9a

    if-nez v13, :cond_9a

    .line 390
    iget-object v0, v4, Lradiant/SmoothLine$Row;->pieces:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_73
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_98

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lradiant/SmoothLine$Piece;

    iget-object v0, v5, Lradiant/SmoothLine$Piece;->letters:[F

    if-eqz v0, :cond_95

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-wide/from16 v6, p5

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lradiant/SmoothLine;->glow(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;Lradiant/SmoothLine$Piece;DF)V

    move-object v6, v4

    goto :goto_96

    :cond_95
    move-object v6, v4

    :goto_96
    move-object v4, v6

    goto :goto_73

    :cond_98
    move-object v6, v4

    goto :goto_9b

    .line 389
    :cond_9a
    move-object v6, v4

    .line 392
    :goto_9b
    if-nez v13, :cond_153

    if-eqz v11, :cond_a3

    move-object/from16 v2, p2

    goto/16 :goto_155

    .line 397
    :cond_a3
    iget v0, v6, Lradiant/SmoothLine$Row;->left:F

    sub-float v1, v0, v9

    iget v0, v6, Lradiant/SmoothLine$Row;->top:F

    sub-float v2, v0, v9

    iget v0, v6, Lradiant/SmoothLine$Row;->right:F

    add-float v3, v0, v9

    iget v0, v6, Lradiant/SmoothLine$Row;->bottom:F

    add-float v4, v0, v9

    sget-object v5, Lradiant/SmoothLine;->layer:Landroid/graphics/Paint;

    move-object/from16 v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v11

    .line 398
    sget v0, Lradiant/SmoothLyrics;->sungArgb:I

    sput v0, Lradiant/SmoothLine;->ink:I

    .line 399
    const/high16 v8, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v7, p7

    move-object v4, v6

    move-wide/from16 v5, p5

    invoke-direct/range {v0 .. v8}, Lradiant/SmoothLine;->pieces(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;DFF)V

    .line 400
    move-object v6, v4

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float v0, v0, p9

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v17, v0, 0x18

    .line 401
    sget-object v0, Lradiant/SmoothLine;->mask:Landroid/graphics/Paint;

    move v1, v11

    new-instance v11, Landroid/graphics/LinearGradient;

    add-float v14, v12, v10

    const/high16 v16, -0x1000000

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v13, 0x0

    const/4 v15, 0x0

    move v7, v1

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 402
    iget v0, v6, Lradiant/SmoothLine$Row;->left:F

    sub-float/2addr v0, v9

    const/high16 v8, 0x40000000    # 2.0f

    sub-float v1, v0, v8

    iget v0, v6, Lradiant/SmoothLine$Row;->top:F

    sub-float/2addr v0, v9

    sub-float v2, v0, v8

    iget v0, v6, Lradiant/SmoothLine$Row;->right:F

    add-float/2addr v0, v9

    add-float v3, v0, v8

    iget v0, v6, Lradiant/SmoothLine$Row;->bottom:F

    add-float/2addr v0, v9

    add-float v4, v0, v8

    sget-object v5, Lradiant/SmoothLine;->mask:Landroid/graphics/Paint;

    move-object/from16 v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 403
    sget v0, Lradiant/SmoothLyrics;->unsungArgb:I

    const v1, 0xffffff

    and-int/2addr v0, v1

    .line 404
    sget v2, Lradiant/SmoothLyrics;->sungArgb:I

    and-int/2addr v1, v2

    if-eq v0, v1, :cond_14d

    .line 405
    sget-object v1, Lradiant/SmoothLine;->tint:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const/high16 v2, -0x1000000

    or-int v17, v0, v2

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v13, 0x0

    const/4 v15, 0x0

    move/from16 v16, v0

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 406
    iget v0, v6, Lradiant/SmoothLine$Row;->left:F

    sub-float/2addr v0, v9

    sub-float/2addr v0, v8

    iget v1, v6, Lradiant/SmoothLine$Row;->top:F

    sub-float/2addr v1, v9

    sub-float/2addr v1, v8

    iget v2, v6, Lradiant/SmoothLine$Row;->right:F

    add-float/2addr v2, v9

    add-float/2addr v2, v8

    iget v3, v6, Lradiant/SmoothLine$Row;->bottom:F

    add-float/2addr v3, v9

    add-float/2addr v3, v8

    sget-object v4, Lradiant/SmoothLine;->tint:Landroid/graphics/Paint;

    move-object/from16 p3, p2

    move/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move-object/from16 p8, v4

    invoke-virtual/range {p3 .. p8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 408
    :cond_14d
    move-object/from16 v2, p2

    invoke-virtual {v2, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 409
    return-void

    .line 392
    :cond_153
    move-object/from16 v2, p2

    .line 393
    :goto_155
    sget v0, Lradiant/SmoothLyrics;->unsungArgb:I

    sget v1, Lradiant/SmoothLyrics;->sungArgb:I

    if-eqz v13, :cond_15c

    goto :goto_15e

    :cond_15c
    move/from16 v15, p7

    :goto_15e
    invoke-static {v0, v1, v15}, Lradiant/SmoothLine;->between(IIF)I

    move-result v0

    sput v0, Lradiant/SmoothLine;->ink:I

    .line 394
    if-eqz v13, :cond_169

    move/from16 v8, p9

    goto :goto_16a

    :cond_169
    move v8, v14

    :goto_16a
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p3

    move/from16 v7, p7

    move-object v4, v6

    move-wide/from16 v5, p5

    invoke-direct/range {v0 .. v8}, Lradiant/SmoothLine;->pieces(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;DFF)V

    .line 395
    return-void
.end method

.method private words(Landroidx/compose/ui/text/TextLayoutResult;[Lradiant/SmoothLine$Row;[IIZ)V
    .registers 25

    .line 285
    move-object/from16 v0, p0

    move/from16 v9, p4

    .line 286
    const/4 v10, 0x0

    move v1, v10

    move v11, v1

    :goto_7
    if-ge v11, v9, :cond_17b

    .line 287
    iget-object v2, v0, Lradiant/SmoothLine;->syl:[Ljava/lang/String;

    aget v3, p3, v11

    aget-object v2, v2, v3

    .line 288
    add-int/lit8 v3, v9, -0x1

    const/4 v12, 0x1

    if-eq v11, v3, :cond_2c

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2a

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v12

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_2a

    goto :goto_2c

    :cond_2a
    move v2, v10

    goto :goto_2d

    :cond_2c
    :goto_2c
    move v2, v12

    .line 289
    :goto_2d
    if-nez v2, :cond_33

    move-object/from16 v6, p1

    goto/16 :goto_177

    .line 290
    :cond_33
    iget-object v2, v0, Lradiant/SmoothLine;->beg:[I

    aget v3, p3, v1

    aget v3, v2, v3

    .line 291
    iget-object v2, v0, Lradiant/SmoothLine;->vis:[I

    aget v4, p3, v11

    aget v4, v2, v4

    .line 292
    iget-object v2, v0, Lradiant/SmoothLine;->start:[J

    aget v5, p3, v1

    aget-wide v5, v2, v5

    long-to-double v5, v5

    .line 293
    iget-object v2, v0, Lradiant/SmoothLine;->start:[J

    aget v7, p3, v11

    aget-wide v7, v2, v7

    iget-object v2, v0, Lradiant/SmoothLine;->dur:[J

    aget v13, p3, v11

    aget-wide v13, v2, v13

    add-long/2addr v7, v13

    long-to-double v7, v7

    .line 294
    add-int/lit8 v13, v11, 0x1

    if-ge v13, v9, :cond_6e

    iget-object v2, v0, Lradiant/SmoothLine;->start:[J

    aget v14, p3, v13

    aget-wide v14, v2, v14

    long-to-double v14, v14

    cmpl-double v2, v14, v5

    if-lez v2, :cond_6e

    iget-object v2, v0, Lradiant/SmoothLine;->start:[J

    aget v14, p3, v13

    aget-wide v14, v2, v14

    long-to-double v14, v14

    invoke-static {v7, v8, v14, v15}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    .line 295
    :cond_6e
    nop

    .line 296
    nop

    .line 297
    if-gt v4, v3, :cond_76

    move-object/from16 v6, p1

    goto/16 :goto_176

    .line 298
    :cond_76
    invoke-direct {v0, v3, v4}, Lradiant/SmoothLine;->characters(II)Z

    move-result v2

    if-eqz v2, :cond_e0

    .line 299
    move v12, v1

    :goto_7d
    if-gt v12, v11, :cond_da

    .line 300
    aget v14, p3, v12

    .line 301
    iget-object v1, v0, Lradiant/SmoothLine;->vis:[I

    aget v1, v1, v14

    iget-object v2, v0, Lradiant/SmoothLine;->beg:[I

    aget v2, v2, v14

    sub-int v15, v1, v2

    .line 302
    iget-object v1, v0, Lradiant/SmoothLine;->beg:[I

    aget v1, v1, v14

    move v3, v1

    :goto_90
    iget-object v1, v0, Lradiant/SmoothLine;->vis:[I

    aget v1, v1, v14

    if-ge v3, v1, :cond_d5

    .line 303
    iget-object v1, v0, Lradiant/SmoothLine;->vis:[I

    aget v1, v1, v14

    iget-object v2, v0, Lradiant/SmoothLine;->plain:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->charCount(I)I

    move-result v2

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 304
    iget-object v1, v0, Lradiant/SmoothLine;->start:[J

    aget-wide v5, v1, v14

    long-to-double v1, v5

    iget-object v5, v0, Lradiant/SmoothLine;->dur:[J

    aget-wide v6, v5, v14

    long-to-double v5, v6

    iget-object v7, v0, Lradiant/SmoothLine;->beg:[I

    aget v7, v7, v14

    sub-int v7, v3, v7

    int-to-double v7, v7

    mul-double/2addr v5, v7

    int-to-double v7, v15

    div-double/2addr v5, v7

    add-double/2addr v5, v1

    iget-object v1, v0, Lradiant/SmoothLine;->start:[J

    aget-wide v7, v1, v14

    iget-object v1, v0, Lradiant/SmoothLine;->dur:[J

    aget-wide v16, v1, v14

    add-long v7, v7, v16

    long-to-double v7, v7

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v8}, Lradiant/SmoothLine;->add(Landroidx/compose/ui/text/TextLayoutResult;[Lradiant/SmoothLine$Row;IIDD)Lradiant/SmoothLine$Piece;

    .line 305
    nop

    .line 306
    move-object/from16 v0, p0

    move v3, v4

    goto :goto_90

    .line 299
    :cond_d5
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    goto :goto_7d

    .line 308
    :cond_da
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    goto/16 :goto_176

    .line 310
    :cond_e0
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v8}, Lradiant/SmoothLine;->add(Landroidx/compose/ui/text/TextLayoutResult;[Lradiant/SmoothLine$Row;IIDD)Lradiant/SmoothLine$Piece;

    move-result-object v14

    .line 311
    if-eqz v14, :cond_174

    if-nez p5, :cond_174

    sub-double/2addr v7, v5

    const-wide v1, 0x408f400000000000L    # 1000.0

    cmpg-double v1, v7, v1

    if-ltz v1, :cond_174

    sub-int v1, v4, v3

    const/16 v2, 0x10

    if-le v1, v2, :cond_102

    move-object/from16 v6, p1

    goto/16 :goto_176

    .line 312
    :cond_102
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 313
    invoke-static {}, Ljava/text/BreakIterator;->getCharacterInstance()Ljava/text/BreakIterator;

    move-result-object v2

    .line 314
    iget-object v5, v0, Lradiant/SmoothLine;->plain:Ljava/lang/String;

    invoke-virtual {v5, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 315
    invoke-virtual {v2, v4}, Ljava/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 316
    invoke-virtual {v2}, Ljava/text/BreakIterator;->first()I

    move-result v4

    :goto_118
    invoke-virtual {v2}, Ljava/text/BreakIterator;->next()I

    move-result v5

    move/from16 v18, v5

    move v5, v4

    move/from16 v4, v18

    const/4 v6, -0x1

    if-eq v4, v6, :cond_137

    add-int/2addr v5, v3

    move-object/from16 v6, p1

    invoke-virtual {v6, v5}, Landroidx/compose/ui/text/TextLayoutResult;->getBoundingBox(I)Landroidx/compose/ui/geometry/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_118

    .line 317
    :cond_137
    move-object/from16 v6, p1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v2, v12, :cond_176

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0x8

    if-le v2, v3, :cond_148

    goto :goto_176

    .line 318
    :cond_148
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/2addr v2, v12

    new-array v2, v2, [F

    iput-object v2, v14, Lradiant/SmoothLine$Piece;->letters:[F

    .line 319
    move v2, v10

    :goto_152
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_169

    iget-object v3, v14, Lradiant/SmoothLine$Piece;->letters:[F

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_152

    .line 320
    :cond_169
    iget-object v2, v14, Lradiant/SmoothLine$Piece;->letters:[F

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget v3, v14, Lradiant/SmoothLine$Piece;->right:F

    aput v3, v2, v1

    goto :goto_176

    .line 311
    :cond_174
    move-object/from16 v6, p1

    .line 286
    :cond_176
    :goto_176
    move v1, v13

    :goto_177
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_7

    .line 322
    :cond_17b
    return-void
.end method


# virtual methods
.method current()Z
    .registers 7

    .line 193
    sget-object v0, Lradiant/WordLyrics;->lineSylText:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_12

    aget-object v4, v0, v3

    iget-object v5, p0, Lradiant/SmoothLine;->syl:[Ljava/lang/String;

    if-ne v4, v5, :cond_f

    const/4 v0, 0x1

    return v0

    :cond_f
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 194
    :cond_12
    return v2
.end method

.method draw(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;DFZFF)V
    .registers 27

    .line 363
    move/from16 v0, p9

    move-object/from16 v1, p0

    iget-object v14, v1, Lradiant/SmoothLine;->rows:[Lradiant/SmoothLine$Row;

    array-length v15, v14

    const/4 v2, 0x0

    move v11, v2

    :goto_9
    if-ge v11, v15, :cond_70

    aget-object v5, v14, v11

    .line 364
    sget v2, Lradiant/SmoothLyrics;->dim:F

    .line 365
    const/4 v3, 0x0

    cmpl-float v4, v0, v3

    if-lez v4, :cond_25

    iget v4, v5, Lradiant/SmoothLine$Row;->top:F

    iget v6, v5, Lradiant/SmoothLine$Row;->bottom:F

    add-float/2addr v4, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    add-float v4, p8, v4

    iget v6, v5, Lradiant/SmoothLine$Row;->em:F

    invoke-static {v4, v6, v0}, Lradiant/SmoothLyrics;->left(FFF)F

    move-result v4

    mul-float/2addr v2, v4

    :cond_25
    move v10, v2

    .line 366
    cmpl-float v2, p6, v3

    if-lez v2, :cond_3c

    .line 367
    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-wide/from16 v6, p4

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v1 .. v10}, Lradiant/SmoothLine;->row(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;DFZF)V

    move/from16 v16, v11

    goto :goto_6b

    .line 368
    :cond_3c
    const v1, 0x3b83126f    # 0.004f

    cmpl-float v1, v10, v1

    if-lez v1, :cond_69

    .line 369
    sget v1, Lradiant/SmoothLyrics;->unsungArgb:I

    sput v1, Lradiant/SmoothLine;->ink:I

    .line 370
    iget v1, v5, Lradiant/SmoothLine$Row;->left:F

    iget v2, v5, Lradiant/SmoothLine$Row;->em:F

    sub-float v6, v1, v2

    iget v1, v5, Lradiant/SmoothLine$Row;->right:F

    iget v2, v5, Lradiant/SmoothLine$Row;->em:F

    add-float v7, v1, v2

    move v2, v11

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move v12, v10

    const/high16 v10, 0x3f800000    # 1.0f

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v16, v2

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v13}, Lradiant/SmoothLine;->part(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;Lradiant/SmoothLine$Row;FFFFFFFLandroidx/compose/ui/graphics/Shadow;)V

    goto :goto_6b

    .line 368
    :cond_69
    move/from16 v16, v11

    .line 363
    :goto_6b
    add-int/lit8 v11, v16, 0x1

    move-object/from16 v1, p0

    goto :goto_9

    .line 373
    :cond_70
    sget v0, Lradiant/SmoothLyrics;->sungArgb:I

    sput v0, Lradiant/SmoothLine;->ink:I

    .line 374
    return-void
.end method

.method fits(Landroidx/compose/ui/text/TextLayoutResult;)Z
    .registers 6

    .line 199
    iget-object v0, p0, Lradiant/SmoothLine;->laidOut:Landroidx/compose/ui/text/TextLayoutResult;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_d

    iget-object p1, p0, Lradiant/SmoothLine;->rows:[Lradiant/SmoothLine$Row;

    if-eqz p1, :cond_b

    goto :goto_c

    :cond_b
    move v1, v2

    :goto_c
    return v1

    .line 200
    :cond_d
    const/4 v0, 0x0

    iput-object v0, p0, Lradiant/SmoothLine;->rows:[Lradiant/SmoothLine$Row;

    .line 201
    iput-object p1, p0, Lradiant/SmoothLine;->laidOut:Landroidx/compose/ui/text/TextLayoutResult;

    .line 202
    invoke-virtual {p1}, Landroidx/compose/ui/text/TextLayoutResult;->getLayoutInput()Landroidx/compose/ui/text/TextLayoutInput;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/ui/text/TextLayoutInput;->getText()Landroidx/compose/ui/text/AnnotatedString;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/ui/text/AnnotatedString;->getLength()I

    move-result v0

    iget v3, p0, Lradiant/SmoothLine;->length:I

    if-ne v0, v3, :cond_3b

    iget-object v0, p0, Lradiant/SmoothLine;->plain:Ljava/lang/String;

    invoke-virtual {p1}, Landroidx/compose/ui/text/TextLayoutResult;->getLayoutInput()Landroidx/compose/ui/text/TextLayoutInput;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/compose/ui/text/TextLayoutInput;->getText()Landroidx/compose/ui/text/AnnotatedString;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/compose/ui/text/AnnotatedString;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_37

    goto :goto_3b

    .line 203
    :cond_37
    invoke-direct {p0, p1}, Lradiant/SmoothLine;->measure(Landroidx/compose/ui/text/TextLayoutResult;)V

    .line 204
    return v1

    .line 202
    :cond_3b
    :goto_3b
    return v2
.end method
