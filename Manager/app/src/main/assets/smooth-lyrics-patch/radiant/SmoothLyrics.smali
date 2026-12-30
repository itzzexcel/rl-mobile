.class public final Lradiant/SmoothLyrics;
.super Ljava/lang/Object;
.source "SmoothLyrics.java"

# interfaces
.implements Lyl0/l;
.implements Landroid/view/Choreographer$FrameCallback;
.implements Ljava/lang/Runnable;


# static fields
.field private static final ADDED:F = 0.18f

.field private static final FAR:I = 0xa

.field private static final GONE_NS:J = 0x9502f900L

.field private static final HEARTBEAT_NS:J = 0x3b9aca00L

.field private static final LEAD_MS:D = 650.0

.field private static final LOOP:Lradiant/SmoothLyrics;

.field private static final REST_MS:D = 60.0

.field private static final TAG:Ljava/lang/String; = "SmoothLyrics"

.field private static final ZOOM:F = 0.024f

.field private static asked:I

.field private static askedAt:D

.field private static broken:Z

.field private static busy:Z

.field private static final clock:Lradiant/SmoothClock;

.field static dim:F

.field private static drawers:[Lradiant/SmoothLyrics;

.field private static endedAt:[D

.field private static final epoch:Landroidx/compose/runtime/MutableIntState;

.field private static epochs:I

.field static fade:F

.field private static final frame:Landroidx/compose/runtime/MutableIntState;

.field private static fresh:Z

.field private static from:[D

.field private static fromAt:[D

.field private static front:I

.field private static glide:Z

.field private static glideUntil:D

.field static glow:F

.field private static lastBeatNs:J

.field private static lastDrawNs:J

.field private static lines:[Lradiant/SmoothLine;

.field private static list:Landroidx/compose/foundation/lazy/LazyListState;

.field private static lit:[Z

.field private static litAt:[D

.field private static final main:Landroid/os/Handler;

.field private static nowMs:D

.field private static offsetMs:D

.field private static overAt:[D

.field private static past:[Z

.field static rise:F

.field private static running:Z

.field private static shade:Ljava/lang/reflect/Field;

.field private static shadeKnown:Z

.field static soft:F

.field private static song:[[Ljava/lang/String;

.field private static songMs:D

.field static sungArgb:I

.field static sungColor:J

.field private static ticks:I

.field private static turnAt:[D

.field private static turnsOf:[J

.field private static unsung:F

.field static unsungArgb:I


# instance fields
.field private final drawer:Lradiant/SmoothLyrics;

.field private final idx:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 40
    const/4 v0, 0x0

    invoke-static {v0}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;

    move-result-object v1

    sput-object v1, Lradiant/SmoothLyrics;->frame:Landroidx/compose/runtime/MutableIntState;

    .line 42
    invoke-static {v0}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;

    move-result-object v1

    sput-object v1, Lradiant/SmoothLyrics;->epoch:Landroidx/compose/runtime/MutableIntState;

    .line 43
    new-instance v1, Lradiant/SmoothLyrics;

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Lradiant/SmoothLyrics;-><init>(ILradiant/SmoothLyrics;)V

    sput-object v1, Lradiant/SmoothLyrics;->LOOP:Lradiant/SmoothLyrics;

    .line 44
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lradiant/SmoothLyrics;->main:Landroid/os/Handler;

    .line 45
    new-instance v1, Lradiant/SmoothClock;

    invoke-direct {v1}, Lradiant/SmoothClock;-><init>()V

    sput-object v1, Lradiant/SmoothLyrics;->clock:Lradiant/SmoothClock;

    .line 48
    const/high16 v1, 0x3f800000    # 1.0f

    sput v1, Lradiant/SmoothLyrics;->soft:F

    .line 49
    sput v1, Lradiant/SmoothLyrics;->rise:F

    .line 50
    sput v1, Lradiant/SmoothLyrics;->glow:F

    .line 51
    const/4 v2, 0x1

    sput-boolean v2, Lradiant/SmoothLyrics;->glide:Z

    .line 54
    sput v3, Lradiant/SmoothLyrics;->sungArgb:I

    .line 57
    const/high16 v2, 0x3e800000    # 0.25f

    sput v2, Lradiant/SmoothLyrics;->dim:F

    .line 58
    sput v3, Lradiant/SmoothLyrics;->unsungArgb:I

    .line 59
    sput v1, Lradiant/SmoothLyrics;->fade:F

    .line 60
    sput v1, Lradiant/SmoothLyrics;->unsung:F

    .line 67
    new-array v1, v0, [Lradiant/SmoothLyrics;

    sput-object v1, Lradiant/SmoothLyrics;->drawers:[Lradiant/SmoothLyrics;

    .line 70
    new-array v1, v0, [Lradiant/SmoothLine;

    sput-object v1, Lradiant/SmoothLyrics;->lines:[Lradiant/SmoothLine;

    .line 72
    new-array v1, v0, [D

    sput-object v1, Lradiant/SmoothLyrics;->endedAt:[D

    .line 73
    new-array v1, v0, [Z

    sput-object v1, Lradiant/SmoothLyrics;->lit:[Z

    .line 74
    new-array v1, v0, [Z

    sput-object v1, Lradiant/SmoothLyrics;->past:[Z

    .line 76
    new-array v1, v0, [D

    sput-object v1, Lradiant/SmoothLyrics;->from:[D

    .line 77
    new-array v1, v0, [D

    sput-object v1, Lradiant/SmoothLyrics;->fromAt:[D

    .line 79
    sput v3, Lradiant/SmoothLyrics;->asked:I

    .line 83
    new-array v1, v0, [D

    sput-object v1, Lradiant/SmoothLyrics;->litAt:[D

    .line 85
    new-array v1, v0, [D

    sput-object v1, Lradiant/SmoothLyrics;->turnAt:[D

    .line 86
    new-array v0, v0, [D

    sput-object v0, Lradiant/SmoothLyrics;->overAt:[D

    .line 88
    sput v3, Lradiant/SmoothLyrics;->front:I

    return-void
.end method

.method private constructor <init>(ILradiant/SmoothLyrics;)V
    .registers 3

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    iput p1, p0, Lradiant/SmoothLyrics;->idx:I

    .line 112
    iput-object p2, p0, Lradiant/SmoothLyrics;->drawer:Lradiant/SmoothLyrics;

    .line 113
    return-void
.end method

.method private static behind()D
    .registers 4

    .line 341
    sget v0, Lradiant/SmoothLyrics;->asked:I

    const-wide/16 v1, 0x0

    if-ltz v0, :cond_1c

    sget-object v0, Lradiant/SmoothLyrics;->list:Landroidx/compose/foundation/lazy/LazyListState;

    if-nez v0, :cond_b

    goto :goto_1c

    .line 342
    :cond_b
    sget-object v0, Lradiant/SmoothLyrics;->list:Landroidx/compose/foundation/lazy/LazyListState;

    sget v3, Lradiant/SmoothLyrics;->asked:I

    invoke-static {v0, v3}, Lradiant/SmoothLyrics;->place(Landroidx/compose/foundation/lazy/LazyListState;I)Ljava/lang/Integer;

    move-result-object v0

    .line 343
    if-nez v0, :cond_16

    goto :goto_1b

    :cond_16
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-double v1, v0

    :goto_1b
    return-wide v1

    .line 341
    :cond_1c
    :goto_1c
    return-wide v1
.end method

.method private static changed()V
    .registers 2

    .line 425
    sget-object v0, Lradiant/SmoothLyrics;->epoch:Landroidx/compose/runtime/MutableIntState;

    sget v1, Lradiant/SmoothLyrics;->epochs:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lradiant/SmoothLyrics;->epochs:I

    invoke-interface {v0, v1}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V

    .line 426
    return-void
.end method

.method private static clockMs(J)D
    .registers 4

    .line 421
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    add-long/2addr p0, v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr p0, v0

    long-to-double p0, p0

    const-wide v0, 0x412e848000000000L    # 1000000.0

    div-double/2addr p0, v0

    return-wide p0
.end method

.method static early()Z
    .registers 1

    .line 128
    sget-boolean v0, Lradiant/SmoothLyrics;->glide:Z

    return v0
.end method

.method public static fade(I)V
    .registers 2

    .line 121
    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    sput p0, Lradiant/SmoothLyrics;->fade:F

    return-void
.end method

.method private static fail(Ljava/lang/Throwable;)V
    .registers 3

    .line 517
    sget-boolean v0, Lradiant/SmoothLyrics;->broken:Z

    if-nez v0, :cond_b

    const-string v0, "SmoothLyrics"

    const-string v1, "Stopped, back to Radiant\'s own lyrics"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 518
    :cond_b
    const/4 p0, 0x1

    sput-boolean p0, Lradiant/SmoothLyrics;->broken:Z

    .line 520
    :try_start_e
    invoke-static {}, Lradiant/RLLyrics;->bump()V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_12

    .line 522
    goto :goto_13

    .line 521
    :catchall_12
    move-exception p0

    .line 523
    :goto_13
    return-void
.end method

.method private static follow()D
    .registers 19

    .line 473
    sget-object v0, Lradiant/WordLyrics;->lineStarts:[J

    .line 474
    sget-object v1, Lradiant/WordLyrics;->lineEff:[J

    .line 475
    sget-object v2, Lradiant/SmoothLyrics;->song:[[Ljava/lang/String;

    if-eqz v2, :cond_d1

    sget-object v2, Lradiant/SmoothLyrics;->song:[[Ljava/lang/String;

    sget-object v5, Lradiant/WordLyrics;->lineSylText:[[Ljava/lang/String;

    if-ne v2, v5, :cond_d1

    if-nez v0, :cond_17

    const-wide v15, 0x7fefffffffffffffL    # Double.MAX_VALUE

    goto/16 :goto_d6

    .line 476
    :cond_17
    sget-object v2, Lradiant/SmoothLyrics;->lit:[Z

    array-length v2, v2

    array-length v5, v0

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 477
    sget-object v5, Lradiant/SmoothLyrics;->turnsOf:[J

    if-eq v5, v0, :cond_26

    invoke-static {v0, v2}, Lradiant/SmoothLyrics;->turns([JI)V

    .line 478
    :cond_26
    const/4 v0, -0x1

    .line 479
    :goto_27
    add-int/lit8 v5, v0, 0x1

    if-ge v5, v2, :cond_37

    sget-object v6, Lradiant/SmoothLyrics;->turnAt:[D

    aget-wide v7, v6, v5

    sget-wide v9, Lradiant/SmoothLyrics;->songMs:D

    cmpg-double v6, v7, v9

    if-gtz v6, :cond_37

    move v0, v5

    goto :goto_27

    .line 480
    :cond_37
    sget v6, Lradiant/SmoothLyrics;->front:I

    if-eq v0, v6, :cond_4c

    .line 481
    sget-boolean v6, Lradiant/SmoothLyrics;->glide:Z

    if-eqz v6, :cond_4a

    sget v6, Lradiant/SmoothLyrics;->front:I

    if-ltz v6, :cond_4a

    if-ltz v0, :cond_4a

    sget v6, Lradiant/SmoothLyrics;->front:I

    invoke-static {v6, v0}, Lradiant/SmoothLyrics;->turn(II)V

    .line 482
    :cond_4a
    sput v0, Lradiant/SmoothLyrics;->front:I

    .line 484
    :cond_4c
    nop

    .line 485
    const/4 v6, 0x0

    move v7, v6

    move v8, v7

    :goto_50
    if-ge v7, v2, :cond_be

    .line 486
    const/4 v9, 0x1

    if-eq v7, v0, :cond_7a

    if-ge v7, v0, :cond_73

    if-eqz v1, :cond_73

    array-length v10, v1

    if-ge v7, v10, :cond_73

    sget-wide v10, Lradiant/SmoothLyrics;->songMs:D

    aget-wide v12, v1, v7

    long-to-double v12, v12

    sget-object v14, Lradiant/SmoothLyrics;->overAt:[D

    const-wide v15, 0x7fefffffffffffffL    # Double.MAX_VALUE

    aget-wide v3, v14, v7

    invoke-static {v12, v13, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    cmpg-double v3, v10, v3

    if-gez v3, :cond_78

    goto :goto_7f

    :cond_73
    const-wide v15, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :cond_78
    move v3, v6

    goto :goto_80

    :cond_7a
    const-wide v15, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :goto_7f
    move v3, v9

    .line 487
    :goto_80
    sget-object v4, Lradiant/SmoothLyrics;->lit:[Z

    aget-boolean v4, v4, v7

    if-eq v3, v4, :cond_b3

    .line 488
    sget-object v4, Lradiant/SmoothLyrics;->endedAt:[D

    const-wide/16 v10, 0x0

    if-nez v3, :cond_92

    if-le v7, v0, :cond_8f

    goto :goto_92

    :cond_8f
    sget-wide v12, Lradiant/SmoothLyrics;->nowMs:D

    goto :goto_93

    :cond_92
    :goto_92
    move-wide v12, v10

    :goto_93
    aput-wide v12, v4, v7

    .line 489
    sget-object v4, Lradiant/SmoothLyrics;->litAt:[D

    if-eqz v3, :cond_9b

    sget-wide v10, Lradiant/SmoothLyrics;->nowMs:D

    :cond_9b
    aput-wide v10, v4, v7

    .line 490
    sget-wide v10, Lradiant/SmoothLyrics;->glideUntil:D

    sget-wide v12, Lradiant/SmoothLyrics;->nowMs:D

    const-wide v17, 0x407c200000000000L    # 450.0

    add-double v12, v12, v17

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(DD)D

    move-result-wide v10

    sput-wide v10, Lradiant/SmoothLyrics;->glideUntil:D

    .line 491
    sget-object v4, Lradiant/SmoothLyrics;->lit:[Z

    aput-boolean v3, v4, v7

    .line 492
    move v8, v9

    .line 494
    :cond_b3
    sget-object v3, Lradiant/SmoothLyrics;->past:[Z

    if-ge v7, v0, :cond_b8

    goto :goto_b9

    :cond_b8
    move v9, v6

    :goto_b9
    aput-boolean v9, v3, v7

    .line 485
    add-int/lit8 v7, v7, 0x1

    goto :goto_50

    .line 496
    :cond_be
    const-wide v15, 0x7fefffffffffffffL    # Double.MAX_VALUE

    if-eqz v8, :cond_c8

    invoke-static {}, Lradiant/SmoothLyrics;->changed()V

    .line 497
    :cond_c8
    if-ge v5, v2, :cond_cf

    sget-object v0, Lradiant/SmoothLyrics;->turnAt:[D

    aget-wide v3, v0, v5

    goto :goto_d0

    :cond_cf
    move-wide v3, v15

    :goto_d0
    return-wide v3

    .line 475
    :cond_d1
    const-wide v15, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :goto_d6
    return-wide v15
.end method

.method public static glide(I)V
    .registers 1

    .line 125
    if-eqz p0, :cond_4

    const/4 p0, 0x1

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    sput-boolean p0, Lradiant/SmoothLyrics;->glide:Z

    return-void
.end method

.method private static glideFrom(DI)V
    .registers 12

    .line 307
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    sget-object v2, Lradiant/SmoothLyrics;->from:[D

    array-length v2, v2

    if-ge v1, v2, :cond_2f

    .line 308
    sget-object v2, Lradiant/SmoothLyrics;->from:[D

    sget-wide v3, Lradiant/SmoothLyrics;->nowMs:D

    invoke-static {v1, v3, v4}, Lradiant/SmoothLyrics;->shift(ID)D

    move-result-wide v3

    add-double/2addr v3, p0

    aput-wide v3, v2, v1

    .line 309
    sget-object v2, Lradiant/SmoothLyrics;->fromAt:[D

    sget-wide v3, Lradiant/SmoothLyrics;->nowMs:D

    const/16 v5, 0xa

    sub-int v6, v1, p2

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-double v5, v5

    const-wide v7, 0x4041800000000000L    # 35.0

    mul-double/2addr v5, v7

    add-double/2addr v3, v5

    aput-wide v3, v2, v1

    .line 307
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 311
    :cond_2f
    sget-wide p0, Lradiant/SmoothLyrics;->nowMs:D

    const-wide v0, 0x407c200000000000L    # 450.0

    add-double/2addr p0, v0

    const-wide v0, 0x4075e00000000000L    # 350.0

    add-double/2addr p0, v0

    sput-wide p0, Lradiant/SmoothLyrics;->glideUntil:D

    .line 312
    return-void
.end method

.method public static glow(I)V
    .registers 2

    .line 119
    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    sput p0, Lradiant/SmoothLyrics;->glow:F

    return-void
.end method

.method static left(FFF)F
    .registers 7

    .line 203
    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-gez v0, :cond_13

    .line 204
    const p2, 0x3fd9999a    # 1.7f

    mul-float/2addr p1, p2

    div-float/2addr p0, p1

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    double-to-float p0, p0

    goto :goto_34

    .line 206
    :cond_13
    const v0, 0x40a66666    # 5.2f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v0, p2

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 207
    sub-float/2addr p0, p1

    sub-float/2addr p2, p1

    invoke-static {v1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    div-float/2addr p0, p1

    float-to-double p0, p0

    invoke-static {p0, p1}, Lradiant/SmoothMath;->clamp(D)F

    move-result p0

    .line 208
    sub-float p0, v1, p0

    float-to-double p0, p0

    const-wide/high16 v2, 0x3ff4000000000000L    # 1.25

    invoke-static {p0, p1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    double-to-float p0, p0

    .line 210
    :goto_34
    sget p1, Lradiant/SmoothLyrics;->fade:F

    cmpl-float p1, p1, v1

    if-nez p1, :cond_3b

    goto :goto_44

    :cond_3b
    float-to-double p0, p0

    sget p2, Lradiant/SmoothLyrics;->fade:F

    float-to-double v0, p2

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    double-to-float p0, p0

    :goto_44
    return p0
.end method

.method public static lift(I)V
    .registers 2

    .line 117
    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    sput p0, Lradiant/SmoothLyrics;->rise:F

    return-void
.end method

.method public static loading(Ljava/lang/Object;Lkotlinx/coroutines/flow/MutableStateFlow;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 247
    :try_start_0
    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    .line 248
    if-eqz p1, :cond_11

    sget-boolean v0, Lradiant/RLAPILyricsHook;->isRlState:Z

    if-eqz v0, :cond_11

    invoke-static {p0}, Lradiant/RLLyrics;->ownsVm(Ljava/lang/Object;)Z

    move-result p0
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_12

    if-eqz p0, :cond_11

    return-object p1

    .line 250
    :cond_11
    goto :goto_13

    .line 249
    :catchall_12
    move-exception p0

    .line 251
    :goto_13
    return-object p2
.end method

.method public static offset(I)V
    .registers 3

    .line 130
    int-to-double v0, p0

    sput-wide v0, Lradiant/SmoothLyrics;->offsetMs:D

    return-void
.end method

.method private static own(IJJ)Landroidx/compose/ui/text/AnnotatedString;
    .registers 6

    .line 149
    sget-object p3, Lradiant/RLLyrics;->version:Landroidx/compose/runtime/MutableState;

    invoke-interface {p3}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    .line 150
    sget-boolean p3, Lradiant/RLAPILyricsHook;->isRlState:Z

    const/4 p4, 0x0

    if-eqz p3, :cond_58

    invoke-static {}, Lradiant/RLSettings;->sync()I

    move-result p3

    const/4 v0, 0x2

    if-ne p3, v0, :cond_58

    invoke-static {}, Lradiant/RLSettings;->translate()Z

    move-result p3

    if-eqz p3, :cond_18

    goto :goto_58

    .line 151
    :cond_18
    sget-object p3, Lradiant/WordLyrics;->lineSylText:[[Ljava/lang/String;

    .line 152
    if-eqz p3, :cond_57

    array-length v0, p3

    if-lt p0, v0, :cond_20

    goto :goto_57

    .line 153
    :cond_20
    sget-object v0, Lradiant/SmoothLyrics;->song:[[Ljava/lang/String;

    if-eq p3, v0, :cond_27

    invoke-static {p3}, Lradiant/SmoothLyrics;->reset([[Ljava/lang/String;)V

    .line 155
    :cond_27
    invoke-static {p0, p1, p2}, Lradiant/RLKaraoke;->renderBreak(IJ)Landroidx/compose/ui/text/AnnotatedString;

    move-result-object p3

    if-eqz p3, :cond_2e

    return-object p4

    .line 156
    :cond_2e
    sget-object p3, Lradiant/SmoothLyrics;->lines:[Lradiant/SmoothLine;

    aget-object p3, p3, p0

    .line 157
    if-eqz p3, :cond_3a

    invoke-virtual {p3}, Lradiant/SmoothLine;->current()Z

    move-result v0

    if-nez v0, :cond_46

    .line 158
    :cond_3a
    sget-object p3, Lradiant/SmoothLyrics;->lines:[Lradiant/SmoothLine;

    invoke-static {p0}, Lradiant/SmoothLine;->of(I)Lradiant/SmoothLine;

    move-result-object v0

    aput-object v0, p3, p0

    .line 159
    const/4 p0, 0x1

    sput-boolean p0, Lradiant/SmoothLyrics;->fresh:Z

    move-object p3, v0

    .line 161
    :cond_46
    if-nez p3, :cond_49

    return-object p4

    .line 162
    :cond_49
    invoke-static {p1, p2}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result p0

    sput p0, Lradiant/SmoothLyrics;->sungArgb:I

    .line 163
    sput-wide p1, Lradiant/SmoothLyrics;->sungColor:J

    .line 164
    invoke-static {}, Lradiant/SmoothLyrics;->tone()V

    .line 165
    iget-object p0, p3, Lradiant/SmoothLine;->text:Landroidx/compose/ui/text/AnnotatedString;

    return-object p0

    .line 152
    :cond_57
    :goto_57
    return-object p4

    .line 150
    :cond_58
    :goto_58
    return-object p4
.end method

.method private static place(Landroidx/compose/foundation/lazy/LazyListState;I)Ljava/lang/Integer;
    .registers 4

    .line 332
    invoke-virtual {p0}, Landroidx/compose/foundation/lazy/LazyListState;->getLayoutInfo()Landroidx/compose/foundation/lazy/LazyListLayoutInfo;

    move-result-object p0

    invoke-interface {p0}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getVisibleItemsInfo()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 333
    check-cast v0, Landroidx/compose/foundation/lazy/LazyListItemInfo;

    .line 334
    invoke-interface {v0}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getIndex()I

    move-result v1

    if-ne v1, p1, :cond_27

    invoke-interface {v0}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getOffset()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 335
    :cond_27
    goto :goto_c

    .line 336
    :cond_28
    const/4 p0, 0x0

    return-object p0
.end method

.method public static render(IILjava/lang/String;JJ)Landroidx/compose/ui/text/AnnotatedString;
    .registers 9

    .line 136
    sget-boolean v0, Lradiant/SmoothLyrics;->broken:Z

    if-nez v0, :cond_12

    if-ltz p0, :cond_12

    .line 138
    :try_start_6
    invoke-static {p0, p3, p4, p5, p6}, Lradiant/SmoothLyrics;->own(IJJ)Landroidx/compose/ui/text/AnnotatedString;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_e

    .line 139
    if-eqz v0, :cond_d

    return-object v0

    .line 142
    :cond_d
    goto :goto_12

    .line 140
    :catchall_e
    move-exception v0

    .line 141
    invoke-static {v0}, Lradiant/SmoothLyrics;->fail(Ljava/lang/Throwable;)V

    .line 144
    :cond_12
    :goto_12
    if-ltz p0, :cond_1e

    sget-object v0, Lradiant/SmoothLyrics;->lines:[Lradiant/SmoothLine;

    array-length v0, v0

    if-ge p0, v0, :cond_1e

    sget-object v0, Lradiant/SmoothLyrics;->lines:[Lradiant/SmoothLine;

    const/4 v1, 0x0

    aput-object v1, v0, p0

    .line 145
    :cond_1e
    invoke-static/range {p0 .. p6}, Lradiant/RLLyrics;->render(IILjava/lang/String;JJ)Landroidx/compose/ui/text/AnnotatedString;

    move-result-object p0

    return-object p0
.end method

.method private static reset([[Ljava/lang/String;)V
    .registers 3

    .line 214
    sput-object p0, Lradiant/SmoothLyrics;->song:[[Ljava/lang/String;

    .line 215
    array-length p0, p0

    .line 216
    new-array v0, p0, [Lradiant/SmoothLine;

    sput-object v0, Lradiant/SmoothLyrics;->lines:[Lradiant/SmoothLine;

    .line 217
    new-array v0, p0, [D

    sput-object v0, Lradiant/SmoothLyrics;->endedAt:[D

    .line 218
    new-array v0, p0, [Z

    sput-object v0, Lradiant/SmoothLyrics;->lit:[Z

    .line 219
    new-array v0, p0, [Z

    sput-object v0, Lradiant/SmoothLyrics;->past:[Z

    .line 220
    new-array v0, p0, [D

    sput-object v0, Lradiant/SmoothLyrics;->from:[D

    .line 221
    new-array v0, p0, [D

    sput-object v0, Lradiant/SmoothLyrics;->fromAt:[D

    .line 222
    new-array p0, p0, [D

    sput-object p0, Lradiant/SmoothLyrics;->litAt:[D

    .line 223
    const/4 p0, 0x0

    sput-object p0, Lradiant/SmoothLyrics;->turnsOf:[J

    .line 224
    const/4 p0, -0x1

    sput p0, Lradiant/SmoothLyrics;->front:I

    .line 225
    sput p0, Lradiant/SmoothLyrics;->asked:I

    .line 226
    const-wide/16 v0, 0x0

    sput-wide v0, Lradiant/SmoothLyrics;->glideUntil:D

    .line 227
    return-void
.end method

.method private static right(I)Z
    .registers 2

    .line 256
    invoke-static {}, Lradiant/WordLyrics;->ctxSingers()Z

    move-result v0

    if-eqz v0, :cond_12

    sget-boolean v0, Lradiant/WordLyrics;->dualSide:Z

    if-eqz v0, :cond_12

    invoke-static {p0}, Lradiant/WordLyrics;->sideOf(I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_12

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method public static scroll(Landroidx/compose/foundation/lazy/LazyListState;IILkotlin/coroutines/e;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 281
    sput-object p0, Lradiant/SmoothLyrics;->list:Landroidx/compose/foundation/lazy/LazyListState;

    .line 282
    nop

    .line 283
    sget-boolean v0, Lradiant/SmoothLyrics;->glide:Z

    if-eqz v0, :cond_1f

    sget-boolean v0, Lradiant/SmoothLyrics;->broken:Z

    if-nez v0, :cond_1f

    sget-object v0, Lradiant/SmoothLyrics;->from:[D

    array-length v0, v0

    if-ge p1, v0, :cond_1f

    sget-object v0, Lradiant/SmoothLyrics;->song:[[Ljava/lang/String;

    if-eqz v0, :cond_1f

    sget-object v0, Lradiant/SmoothLyrics;->song:[[Ljava/lang/String;

    sget-object v1, Lradiant/WordLyrics;->lineSylText:[[Ljava/lang/String;

    if-ne v0, v1, :cond_1f

    invoke-static {p0, p1}, Lradiant/SmoothLyrics;->place(Landroidx/compose/foundation/lazy/LazyListState;I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_20

    .line 284
    :cond_1f
    const/4 v0, 0x0

    :goto_20
    if-nez v0, :cond_27

    invoke-static/range {p0 .. p5}, Landroidx/compose/foundation/lazy/LazyListState;->animateScrollToItem$default(Landroidx/compose/foundation/lazy/LazyListState;IILkotlin/coroutines/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 285
    :cond_27
    invoke-static {}, Lradiant/SmoothLyrics;->behind()D

    move-result-wide p4

    .line 286
    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2, p3}, Landroidx/compose/foundation/lazy/LazyListState;->scrollToItem(IILkotlin/coroutines/e;)Ljava/lang/Object;

    move-result-object p3

    .line 288
    sget v1, Lradiant/SmoothLyrics;->asked:I

    if-ne v1, p1, :cond_35

    return-object p3

    .line 289
    :cond_35
    const/4 v1, -0x1

    sput v1, Lradiant/SmoothLyrics;->asked:I

    .line 291
    :try_start_38
    invoke-static {p0, p1}, Lradiant/SmoothLyrics;->place(Landroidx/compose/foundation/lazy/LazyListState;I)Ljava/lang/Integer;

    move-result-object p0

    .line 292
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez p0, :cond_43

    goto :goto_47

    :cond_43
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    :goto_47
    sub-int/2addr v0, p2

    int-to-double v0, v0

    .line 293
    const-wide/16 v2, 0x0

    cmpl-double p0, v0, v2

    if-eqz p0, :cond_63

    .line 294
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Lradiant/SmoothLyrics;->clockMs(J)D

    move-result-wide v2

    sput-wide v2, Lradiant/SmoothLyrics;->nowMs:D

    .line 295
    sub-double/2addr v0, p4

    invoke-static {v0, v1, p1}, Lradiant/SmoothLyrics;->glideFrom(DI)V

    .line 296
    invoke-static {}, Lradiant/SmoothLyrics;->changed()V

    .line 297
    invoke-static {}, Lradiant/SmoothLyrics;->wake()V
    :try_end_63
    .catchall {:try_start_38 .. :try_end_63} :catchall_64

    .line 301
    :cond_63
    goto :goto_69

    .line 299
    :catchall_64
    move-exception v0

    move-object p0, v0

    .line 300
    invoke-static {p0}, Lradiant/SmoothLyrics;->fail(Ljava/lang/Throwable;)V

    .line 302
    :goto_69
    return-object p3
.end method

.method private static settle()V
    .registers 11

    .line 348
    sget v0, Lradiant/SmoothLyrics;->asked:I

    if-ltz v0, :cond_49

    sget-wide v0, Lradiant/SmoothLyrics;->nowMs:D

    sget-wide v2, Lradiant/SmoothLyrics;->askedAt:D

    sub-double/2addr v0, v2

    const-wide/high16 v2, 0x4049000000000000L    # 50.0

    cmpg-double v0, v0, v2

    if-gez v0, :cond_10

    goto :goto_49

    .line 349
    :cond_10
    invoke-static {}, Lradiant/SmoothLyrics;->behind()D

    move-result-wide v0

    .line 350
    const/4 v2, -0x1

    sput v2, Lradiant/SmoothLyrics;->asked:I

    .line 351
    const-wide/16 v2, 0x0

    cmpl-double v2, v0, v2

    if-nez v2, :cond_1e

    return-void

    .line 352
    :cond_1e
    const/4 v2, 0x0

    :goto_1f
    sget-object v3, Lradiant/SmoothLyrics;->from:[D

    array-length v3, v3

    if-ge v2, v3, :cond_48

    sget-object v3, Lradiant/SmoothLyrics;->from:[D

    aget-wide v4, v3, v2

    sget-wide v6, Lradiant/SmoothLyrics;->nowMs:D

    sget-object v8, Lradiant/SmoothLyrics;->fromAt:[D

    aget-wide v9, v8, v2

    sub-double/2addr v6, v9

    invoke-static {v6, v7}, Lradiant/SmoothMath;->scroll(D)F

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v7, v6

    float-to-double v6, v7

    const-wide v8, 0x3fa999999999999aL    # 0.05

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    div-double v6, v0, v6

    sub-double/2addr v4, v6

    aput-wide v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 353
    :cond_48
    return-void

    .line 348
    :cond_49
    :goto_49
    return-void
.end method

.method private static shift(ID)D
    .registers 8

    .line 356
    sget-object v0, Lradiant/SmoothLyrics;->from:[D

    array-length v0, v0

    const-wide/16 v1, 0x0

    if-ge p0, v0, :cond_23

    sget-object v0, Lradiant/SmoothLyrics;->from:[D

    aget-wide v3, v0, p0

    cmpl-double v0, v3, v1

    if-nez v0, :cond_10

    goto :goto_23

    .line 357
    :cond_10
    sget-object v0, Lradiant/SmoothLyrics;->from:[D

    aget-wide v1, v0, p0

    sget-object v0, Lradiant/SmoothLyrics;->fromAt:[D

    aget-wide v3, v0, p0

    sub-double/2addr p1, v3

    invoke-static {p1, p2}, Lradiant/SmoothMath;->scroll(D)F

    move-result p0

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float/2addr p1, p0

    float-to-double p0, p1

    mul-double/2addr v1, p0

    return-wide v1

    .line 356
    :cond_23
    :goto_23
    return-wide v1
.end method

.method public static softness(I)V
    .registers 2

    .line 115
    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    sput p0, Lradiant/SmoothLyrics;->soft:F

    return-void
.end method

.method private static tone()V
    .registers 7

    .line 173
    nop

    .line 175
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_3
    sget-boolean v2, Lradiant/SmoothLyrics;->shadeKnown:Z

    if-nez v2, :cond_17

    .line 176
    sput-boolean v0, Lradiant/SmoothLyrics;->shadeKnown:Z

    .line 177
    const-string v2, "radiant.BeatScene"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "shade"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Lradiant/SmoothLyrics;->shade:Ljava/lang/reflect/Field;

    .line 179
    :cond_17
    sget-object v2, Lradiant/SmoothLyrics;->shade:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_24

    sget-object v2, Lradiant/SmoothLyrics;->shade:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_25

    move-object v1, v2

    .line 182
    :cond_24
    goto :goto_26

    .line 180
    :catchall_25
    move-exception v2

    .line 183
    :goto_26
    const v2, 0x3e3851ec    # 0.18f

    sget v3, Lradiant/SmoothLyrics;->unsung:F

    mul-float/2addr v3, v2

    .line 184
    sget v2, Lradiant/SmoothLyrics;->sungArgb:I

    const v4, 0xe0e0e0

    and-int/2addr v2, v4

    const/4 v5, 0x0

    if-ne v2, v4, :cond_37

    move v2, v0

    goto :goto_38

    :cond_37
    move v2, v5

    .line 185
    :goto_38
    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v1, :cond_7b

    if-nez v2, :cond_3f

    goto :goto_7b

    .line 190
    :cond_3f
    aget v2, v1, v5

    aget v0, v1, v0

    const/4 v6, 0x2

    aget v6, v1, v6

    invoke-static {v0, v6}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v2, 0x3f333333    # 0.7f

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sub-float v0, v4, v0

    .line 191
    div-float/2addr v3, v0

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sput v2, Lradiant/SmoothLyrics;->dim:F

    .line 192
    nop

    .line 193
    const/16 v2, 0xff

    :goto_61
    const/4 v3, 0x3

    if-ge v5, v3, :cond_78

    shl-int/lit8 v2, v2, 0x8

    aget v3, v1, v5

    add-float/2addr v3, v0

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v6, 0x437f0000    # 255.0f

    mul-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v5, v5, 0x1

    goto :goto_61

    .line 194
    :cond_78
    sput v2, Lradiant/SmoothLyrics;->unsungArgb:I

    .line 195
    return-void

    .line 186
    :cond_7b
    :goto_7b
    const v0, 0x3f3851ec    # 0.72f

    div-float/2addr v3, v0

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sput v0, Lradiant/SmoothLyrics;->dim:F

    .line 187
    sget v0, Lradiant/SmoothLyrics;->sungArgb:I

    sput v0, Lradiant/SmoothLyrics;->unsungArgb:I

    .line 188
    return-void
.end method

.method private static turn(II)V
    .registers 6

    .line 319
    sget-object v0, Lradiant/SmoothLyrics;->list:Landroidx/compose/foundation/lazy/LazyListState;

    .line 320
    if-eqz v0, :cond_45

    sub-int v1, p1, p0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_45

    invoke-virtual {v0}, Landroidx/compose/foundation/lazy/LazyListState;->isScrollInProgress()Z

    move-result v1

    if-eqz v1, :cond_14

    goto :goto_45

    .line 321
    :cond_14
    invoke-static {v0, p0}, Lradiant/SmoothLyrics;->place(Landroidx/compose/foundation/lazy/LazyListState;I)Ljava/lang/Integer;

    move-result-object p0

    .line 322
    invoke-static {v0, p1}, Lradiant/SmoothLyrics;->place(Landroidx/compose/foundation/lazy/LazyListState;I)Ljava/lang/Integer;

    move-result-object v1

    .line 323
    if-eqz p0, :cond_44

    if-eqz v1, :cond_44

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    const/4 v2, 0x2

    if-le p0, v2, :cond_2c

    goto :goto_44

    .line 324
    :cond_2c
    invoke-static {}, Lradiant/SmoothLyrics;->behind()D

    move-result-wide v2

    .line 325
    const/4 p0, 0x0

    invoke-virtual {v0, p1, p0}, Landroidx/compose/foundation/lazy/LazyListState;->requestScrollToItem(II)V

    .line 326
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    int-to-double v0, p0

    sub-double/2addr v0, v2

    invoke-static {v0, v1, p1}, Lradiant/SmoothLyrics;->glideFrom(DI)V

    .line 327
    sput p1, Lradiant/SmoothLyrics;->asked:I

    .line 328
    sget-wide p0, Lradiant/SmoothLyrics;->nowMs:D

    sput-wide p0, Lradiant/SmoothLyrics;->askedAt:D

    .line 329
    return-void

    .line 323
    :cond_44
    :goto_44
    return-void

    .line 320
    :cond_45
    :goto_45
    return-void
.end method

.method private static turns([JI)V
    .registers 15

    .line 501
    sput-object p0, Lradiant/SmoothLyrics;->turnsOf:[J

    .line 502
    new-array v0, p1, [D

    sput-object v0, Lradiant/SmoothLyrics;->turnAt:[D

    .line 503
    new-array v0, p1, [D

    sput-object v0, Lradiant/SmoothLyrics;->overAt:[D

    .line 504
    const/4 v0, 0x0

    move v1, v0

    :goto_c
    if-ge v1, p1, :cond_75

    .line 505
    sget-object v2, Lradiant/WordLyrics;->lineSylStart:[[J

    if-eqz v2, :cond_1c

    sget-object v2, Lradiant/WordLyrics;->lineSylStart:[[J

    array-length v2, v2

    if-ge v1, v2, :cond_1c

    sget-object v2, Lradiant/WordLyrics;->lineSylStart:[[J

    aget-object v2, v2, v1

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    .line 506
    :goto_1d
    invoke-static {v1}, Lradiant/SmoothLine;->lengths(I)[J

    move-result-object v3

    .line 507
    nop

    .line 508
    const-wide/16 v4, 0x0

    if-eqz v2, :cond_3f

    if-eqz v3, :cond_3f

    move v6, v0

    move-wide v7, v4

    :goto_2a
    array-length v9, v2

    array-length v10, v3

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    if-ge v6, v9, :cond_40

    aget-wide v9, v2, v6

    aget-wide v11, v3, v6

    add-long/2addr v9, v11

    long-to-double v9, v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_2a

    .line 509
    :cond_3f
    move-wide v7, v4

    :cond_40
    sget-object v2, Lradiant/SmoothLyrics;->overAt:[D

    cmpl-double v3, v7, v4

    if-nez v3, :cond_4b

    const-wide v7, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :cond_4b
    aput-wide v7, v2, v1

    .line 510
    sget-object v2, Lradiant/SmoothLyrics;->turnAt:[D

    aget-wide v3, p0, v1

    long-to-double v3, v3

    aput-wide v3, v2, v1

    .line 512
    sget-boolean v2, Lradiant/SmoothLyrics;->glide:Z

    if-eqz v2, :cond_72

    if-lez v1, :cond_72

    sget-object v2, Lradiant/SmoothLyrics;->turnAt:[D

    sget-object v3, Lradiant/SmoothLyrics;->overAt:[D

    add-int/lit8 v4, v1, -0x1

    aget-wide v5, v3, v4

    aget-wide v3, p0, v1

    long-to-double v7, v3

    const-wide v9, 0x4084500000000000L    # 650.0

    const-wide/high16 v11, 0x404e000000000000L    # 60.0

    invoke-static/range {v5 .. v12}, Lradiant/SmoothMath;->turn(DDDD)D

    move-result-wide v3

    aput-wide v3, v2, v1

    .line 504
    :cond_72
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 514
    :cond_75
    return-void
.end method

.method public static unsung(I)V
    .registers 2

    .line 123
    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    sput p0, Lradiant/SmoothLyrics;->unsung:F

    return-void
.end method

.method private static wake()V
    .registers 2

    .line 429
    sget-boolean v0, Lradiant/SmoothLyrics;->running:Z

    if-eqz v0, :cond_5

    return-void

    .line 430
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lradiant/SmoothLyrics;->running:Z

    .line 431
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    sget-object v1, Lradiant/SmoothLyrics;->LOOP:Lradiant/SmoothLyrics;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 432
    return-void
.end method

.method public static wrap(Landroidx/compose/ui/Modifier;I)Landroidx/compose/ui/Modifier;
    .registers 6

    .line 261
    sget-boolean v0, Lradiant/SmoothLyrics;->broken:Z

    if-nez v0, :cond_54

    if-gez p1, :cond_7

    goto :goto_54

    .line 262
    :cond_7
    sget-object v0, Lradiant/SmoothLyrics;->drawers:[Lradiant/SmoothLyrics;

    array-length v0, v0

    if-lt p1, v0, :cond_1e

    sget-object v0, Lradiant/SmoothLyrics;->drawers:[Lradiant/SmoothLyrics;

    add-int/lit8 v1, p1, 0x20

    const/16 v2, 0x40

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lradiant/SmoothLyrics;

    sput-object v0, Lradiant/SmoothLyrics;->drawers:[Lradiant/SmoothLyrics;

    .line 263
    :cond_1e
    sget-object v0, Lradiant/SmoothLyrics;->drawers:[Lradiant/SmoothLyrics;

    aget-object v0, v0, p1

    .line 264
    if-nez v0, :cond_34

    sget-object v0, Lradiant/SmoothLyrics;->drawers:[Lradiant/SmoothLyrics;

    new-instance v1, Lradiant/SmoothLyrics;

    new-instance v2, Lradiant/SmoothLyrics;

    const/4 v3, 0x0

    invoke-direct {v2, p1, v3}, Lradiant/SmoothLyrics;-><init>(ILradiant/SmoothLyrics;)V

    invoke-direct {v1, p1, v2}, Lradiant/SmoothLyrics;-><init>(ILradiant/SmoothLyrics;)V

    aput-object v1, v0, p1

    move-object v0, v1

    .line 267
    :cond_34
    :try_start_34
    sget-boolean v1, Lradiant/RLAPILyricsHook;->isRlState:Z

    if-eqz v1, :cond_44

    invoke-static {p1}, Lradiant/SmoothLyrics;->right(I)Z

    move-result p1

    if-eqz p1, :cond_44

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object p0

    .line 269
    :cond_44
    invoke-static {p0, v0}, Landroidx/compose/ui/graphics/GraphicsLayerModifierKt;->graphicsLayer(Landroidx/compose/ui/Modifier;Lyl0/l;)Landroidx/compose/ui/Modifier;

    move-result-object p1

    iget-object v0, v0, Lradiant/SmoothLyrics;->drawer:Lradiant/SmoothLyrics;

    invoke-static {p1, v0}, Landroidx/compose/ui/draw/DrawModifierKt;->drawWithContent(Landroidx/compose/ui/Modifier;Lyl0/l;)Landroidx/compose/ui/Modifier;

    move-result-object p0
    :try_end_4e
    .catchall {:try_start_34 .. :try_end_4e} :catchall_4f

    return-object p0

    .line 270
    :catchall_4f
    move-exception p1

    .line 271
    invoke-static {p1}, Lradiant/SmoothLyrics;->fail(Ljava/lang/Throwable;)V

    .line 272
    return-object p0

    .line 261
    :cond_54
    :goto_54
    return-object p0
.end method

.method public static zoom(I)F
    .registers 4

    .line 231
    sget-boolean v0, Lradiant/SmoothLyrics;->broken:Z

    const v1, 0x3f851eb8    # 1.04f

    if-nez v0, :cond_40

    if-ltz p0, :cond_40

    sget-boolean v0, Lradiant/RLAPILyricsHook;->isRlState:Z

    if-eqz v0, :cond_40

    invoke-static {}, Lradiant/RLSettings;->sync()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_40

    invoke-static {}, Lradiant/RLSettings;->translate()Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_40

    .line 234
    :cond_1b
    :try_start_1b
    sget-object v0, Lradiant/SmoothLyrics;->song:[[Ljava/lang/String;

    if-eqz v0, :cond_32

    sget-object v0, Lradiant/SmoothLyrics;->song:[[Ljava/lang/String;

    sget-object v2, Lradiant/WordLyrics;->lineSylText:[[Ljava/lang/String;

    if-ne v0, v2, :cond_32

    sget-object v0, Lradiant/SmoothLyrics;->lines:[Lradiant/SmoothLine;

    array-length v0, v0

    if-ge p0, v0, :cond_32

    sget-object v0, Lradiant/SmoothLyrics;->lines:[Lradiant/SmoothLine;

    aget-object v0, v0, p0

    if-eqz v0, :cond_32

    const/4 v0, 0x1

    goto :goto_33

    :cond_32
    const/4 v0, 0x0

    .line 235
    :goto_33
    if-nez v0, :cond_3b

    invoke-static {p0}, Lradiant/SmoothLine;->of(I)Lradiant/SmoothLine;

    move-result-object p0
    :try_end_39
    .catchall {:try_start_1b .. :try_end_39} :catchall_3e

    if-eqz p0, :cond_3d

    :cond_3b
    const/high16 v1, 0x3f800000    # 1.0f

    :cond_3d
    return v1

    .line 236
    :catchall_3e
    move-exception p0

    .line 237
    return v1

    .line 231
    :cond_40
    :goto_40
    return v1
.end method


# virtual methods
.method public doFrame(J)V
    .registers 14

    .line 440
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 441
    sget-boolean v0, Lradiant/SmoothLyrics;->broken:Z

    const/4 v3, 0x0

    if-nez v0, :cond_ad

    sget-wide v4, Lradiant/SmoothLyrics;->lastDrawNs:J

    sub-long v4, v1, v4

    const-wide v6, 0x9502f900L

    cmp-long v0, v4, v6

    if-lez v0, :cond_18

    goto/16 :goto_ad

    .line 445
    :cond_18
    nop

    .line 447
    :try_start_19
    invoke-static {p1, p2}, Lradiant/SmoothLyrics;->clockMs(J)D

    move-result-wide p1

    sput-wide p1, Lradiant/SmoothLyrics;->nowMs:D

    .line 448
    sget-object v4, Lradiant/SmoothLyrics;->clock:Lradiant/SmoothClock;

    sget-wide v5, Lradiant/SmoothLyrics;->nowMs:D

    sget-wide v7, Lradiant/WordLyrics;->baseMs:J

    sget-wide v9, Lradiant/WordLyrics;->baseAnchor:J

    invoke-virtual/range {v4 .. v10}, Lradiant/SmoothClock;->step(DJJ)D

    move-result-wide p1

    sget-wide v4, Lradiant/SmoothLyrics;->offsetMs:D

    add-double/2addr p1, v4

    sput-wide p1, Lradiant/SmoothLyrics;->songMs:D

    .line 449
    invoke-static {}, Lradiant/SmoothLyrics;->settle()V

    .line 450
    invoke-static {}, Lradiant/SmoothLyrics;->follow()D

    move-result-wide p1
    :try_end_37
    .catchall {:try_start_19 .. :try_end_37} :catchall_38

    .line 453
    goto :goto_42

    .line 451
    :catchall_38
    move-exception v0

    move-object p1, v0

    .line 452
    invoke-static {p1}, Lradiant/SmoothLyrics;->fail(Ljava/lang/Throwable;)V

    const-wide p1, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 455
    :goto_42
    sget-boolean v0, Lradiant/SmoothLyrics;->fresh:Z

    if-nez v0, :cond_51

    sget-wide v4, Lradiant/SmoothLyrics;->lastBeatNs:J

    sub-long v4, v1, v4

    const-wide/32 v6, 0x3b9aca00

    cmp-long v0, v4, v6

    if-lez v0, :cond_5b

    .line 456
    :cond_51
    sput-boolean v3, Lradiant/SmoothLyrics;->fresh:Z

    .line 457
    sput-wide v1, Lradiant/SmoothLyrics;->lastBeatNs:J

    .line 458
    invoke-static {}, Lradiant/SmoothLyrics;->tone()V

    .line 459
    invoke-static {}, Lradiant/SmoothLyrics;->changed()V

    .line 461
    :cond_5b
    sget-boolean v0, Lradiant/SmoothLyrics;->busy:Z

    const/4 v1, 0x1

    if-nez v0, :cond_68

    sget-wide v4, Lradiant/SmoothLyrics;->nowMs:D

    sget-wide v6, Lradiant/SmoothLyrics;->glideUntil:D

    cmpg-double v0, v4, v6

    if-gez v0, :cond_77

    :cond_68
    sget-object v0, Lradiant/SmoothLyrics;->clock:Lradiant/SmoothClock;

    iget-boolean v0, v0, Lradiant/SmoothClock;->paused:Z

    if-eqz v0, :cond_79

    sget-wide v4, Lradiant/SmoothLyrics;->nowMs:D

    sget-wide v6, Lradiant/SmoothLyrics;->glideUntil:D

    cmpl-double v0, v4, v6

    if-gez v0, :cond_77

    goto :goto_79

    :cond_77
    move v0, v3

    goto :goto_7a

    :cond_79
    :goto_79
    move v0, v1

    .line 462
    :goto_7a
    sput-boolean v3, Lradiant/SmoothLyrics;->busy:Z

    .line 463
    sget-object v2, Lradiant/SmoothLyrics;->frame:Landroidx/compose/runtime/MutableIntState;

    sget v3, Lradiant/SmoothLyrics;->ticks:I

    add-int/2addr v3, v1

    sput v3, Lradiant/SmoothLyrics;->ticks:I

    invoke-interface {v2, v3}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V

    .line 464
    if-eqz v0, :cond_92

    .line 465
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    sget-object p2, Lradiant/SmoothLyrics;->LOOP:Lradiant/SmoothLyrics;

    invoke-virtual {p1, p2}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    goto :goto_ac

    .line 467
    :cond_92
    sget-object v0, Lradiant/SmoothLyrics;->main:Landroid/os/Handler;

    sget-object v1, Lradiant/SmoothLyrics;->LOOP:Lradiant/SmoothLyrics;

    sget-wide v2, Lradiant/SmoothLyrics;->songMs:D

    sub-double/2addr p1, v2

    const-wide/high16 v2, 0x4028000000000000L    # 12.0

    sub-double/2addr p1, v2

    const-wide/high16 v2, 0x4054000000000000L    # 80.0

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide p1

    const-wide/high16 v2, 0x4020000000000000L    # 8.0

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    double-to-long p1, p1

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 469
    :goto_ac
    return-void

    .line 442
    :cond_ad
    :goto_ad
    sput-boolean v3, Lradiant/SmoothLyrics;->running:Z

    .line 443
    return-void
.end method

.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 23

    .line 363
    move-object/from16 v1, p0

    iget-object v0, v1, Lradiant/SmoothLyrics;->drawer:Lradiant/SmoothLyrics;

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v0, :cond_a1

    .line 364
    sget-object v0, Lradiant/SmoothLyrics;->epoch:Landroidx/compose/runtime/MutableIntState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I

    .line 365
    sget-boolean v0, Lradiant/SmoothLyrics;->broken:Z

    if-nez v0, :cond_1e

    sget-wide v8, Lradiant/SmoothLyrics;->nowMs:D

    sget-wide v10, Lradiant/SmoothLyrics;->glideUntil:D

    cmpg-double v0, v8, v10

    if-gez v0, :cond_1e

    move v4, v5

    .line 366
    :cond_1e
    if-eqz v4, :cond_25

    sget-object v0, Lradiant/SmoothLyrics;->frame:Landroidx/compose/runtime/MutableIntState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I

    .line 367
    :cond_25
    move-object/from16 v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    .line 368
    if-eqz v4, :cond_3a

    iget v4, v1, Lradiant/SmoothLyrics;->idx:I

    sget-wide v8, Lradiant/SmoothLyrics;->nowMs:D

    invoke-static {v4, v8, v9}, Lradiant/SmoothLyrics;->shift(ID)D

    move-result-wide v4

    invoke-static {}, Lradiant/SmoothLyrics;->behind()D

    move-result-wide v8

    sub-double/2addr v4, v8

    double-to-float v4, v4

    goto :goto_3b

    :cond_3a
    const/4 v4, 0x0

    :goto_3b
    invoke-interface {v0, v4}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 369
    nop

    .line 370
    sget-boolean v4, Lradiant/SmoothLyrics;->broken:Z

    if-nez v4, :cond_98

    iget v4, v1, Lradiant/SmoothLyrics;->idx:I

    sget-object v5, Lradiant/SmoothLyrics;->lines:[Lradiant/SmoothLine;

    array-length v5, v5

    if-ge v4, v5, :cond_98

    sget-object v4, Lradiant/SmoothLyrics;->lines:[Lradiant/SmoothLine;

    iget v5, v1, Lradiant/SmoothLyrics;->idx:I

    aget-object v4, v4, v5

    if-eqz v4, :cond_98

    .line 371
    sget-object v4, Lradiant/SmoothLyrics;->lit:[Z

    iget v5, v1, Lradiant/SmoothLyrics;->idx:I

    aget-boolean v4, v4, v5

    if-eqz v4, :cond_61

    sget-object v4, Lradiant/SmoothLyrics;->litAt:[D

    iget v5, v1, Lradiant/SmoothLyrics;->idx:I

    aget-wide v8, v4, v5

    goto :goto_67

    :cond_61
    sget-object v4, Lradiant/SmoothLyrics;->endedAt:[D

    iget v5, v1, Lradiant/SmoothLyrics;->idx:I

    aget-wide v8, v4, v5

    .line 372
    :goto_67
    cmpl-double v2, v8, v2

    if-nez v2, :cond_6d

    move v2, v6

    goto :goto_74

    :cond_6d
    sget-wide v2, Lradiant/SmoothLyrics;->nowMs:D

    sub-double/2addr v2, v8

    invoke-static {v2, v3}, Lradiant/SmoothMath;->scroll(D)F

    move-result v2

    .line 373
    :goto_74
    sget-object v3, Lradiant/SmoothLyrics;->lit:[Z

    iget v4, v1, Lradiant/SmoothLyrics;->idx:I

    aget-boolean v3, v3, v4

    if-eqz v3, :cond_7d

    goto :goto_7f

    :cond_7d
    sub-float v2, v6, v2

    :goto_7f
    const v3, 0x3cc49ba6    # 0.024f

    mul-float/2addr v2, v3

    add-float/2addr v2, v6

    .line 374
    iget v3, v1, Lradiant/SmoothLyrics;->idx:I

    invoke-static {v3}, Lradiant/SmoothLyrics;->right(I)Z

    move-result v3

    if-eqz v3, :cond_8d

    goto :goto_8e

    :cond_8d
    const/4 v6, 0x0

    :goto_8e
    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {v6, v3}, Landroidx/compose/ui/graphics/TransformOriginKt;->TransformOrigin(FF)J

    move-result-wide v3

    invoke-interface {v0, v3, v4}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTransformOrigin-__ExYCQ(J)V

    move v6, v2

    .line 376
    :cond_98
    invoke-interface {v0, v6}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 377
    invoke-interface {v0, v6}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    .line 378
    sget-object v0, Lkotlin/u;->a:Lkotlin/u;

    return-object v0

    .line 380
    :cond_a1
    move-object/from16 v8, p1

    check-cast v8, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    .line 381
    sget-object v0, Lradiant/SmoothLyrics;->epoch:Landroidx/compose/runtime/MutableIntState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I

    .line 382
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    sput-wide v9, Lradiant/SmoothLyrics;->lastDrawNs:J

    .line 383
    invoke-static {}, Lradiant/SmoothLyrics;->wake()V

    .line 384
    iget v0, v1, Lradiant/SmoothLyrics;->idx:I

    sget-object v9, Lradiant/SmoothLyrics;->lines:[Lradiant/SmoothLine;

    array-length v9, v9

    const/4 v10, 0x0

    if-ge v0, v9, :cond_c3

    sget-object v0, Lradiant/SmoothLyrics;->lines:[Lradiant/SmoothLine;

    iget v9, v1, Lradiant/SmoothLyrics;->idx:I

    aget-object v0, v0, v9

    move-object v11, v0

    goto :goto_c4

    :cond_c3
    move-object v11, v10

    .line 385
    :goto_c4
    if-eqz v11, :cond_d3

    sget-boolean v0, Lradiant/SmoothLyrics;->broken:Z

    if-eqz v0, :cond_cb

    goto :goto_d3

    :cond_cb
    iget v0, v1, Lradiant/SmoothLyrics;->idx:I

    invoke-static {v0}, Lradiant/SylLayout;->get(I)Landroidx/compose/ui/text/TextLayoutResult;

    move-result-object v0

    move-object v14, v0

    goto :goto_d4

    :cond_d3
    :goto_d3
    move-object v14, v10

    .line 386
    :goto_d4
    if-eqz v14, :cond_de

    invoke-virtual {v11, v14}, Lradiant/SmoothLine;->fits(Landroidx/compose/ui/text/TextLayoutResult;)Z

    move-result v0

    if-eqz v0, :cond_de

    move v0, v5

    goto :goto_df

    :cond_de
    move v0, v4

    .line 387
    :goto_df
    iget v9, v1, Lradiant/SmoothLyrics;->idx:I

    sget-object v12, Lradiant/SmoothLyrics;->endedAt:[D

    array-length v12, v12

    if-ge v9, v12, :cond_ed

    sget-object v9, Lradiant/SmoothLyrics;->endedAt:[D

    iget v12, v1, Lradiant/SmoothLyrics;->idx:I

    aget-wide v12, v9, v12

    goto :goto_ee

    :cond_ed
    move-wide v12, v2

    .line 388
    :goto_ee
    cmpl-double v2, v12, v2

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    if-nez v2, :cond_f6

    move-wide v2, v15

    goto :goto_ff

    :cond_f6
    sget-wide v2, Lradiant/SmoothLyrics;->nowMs:D

    sub-double/2addr v2, v12

    const-wide v12, 0x4075e00000000000L    # 350.0

    div-double/2addr v2, v12

    .line 389
    :goto_ff
    if-eqz v0, :cond_10c

    sget-object v9, Lradiant/SmoothLyrics;->lit:[Z

    iget v12, v1, Lradiant/SmoothLyrics;->idx:I

    aget-boolean v9, v9, v12

    if-eqz v9, :cond_10c

    move/from16 v18, v5

    goto :goto_10e

    :cond_10c
    move/from16 v18, v4

    .line 390
    :goto_10e
    sget-wide v12, Lradiant/SmoothLyrics;->nowMs:D

    sget-wide v19, Lradiant/SmoothLyrics;->glideUntil:D

    cmpg-double v9, v12, v19

    if-gez v9, :cond_117

    move v4, v5

    .line 391
    :cond_117
    if-nez v18, :cond_121

    if-nez v4, :cond_121

    if-eqz v0, :cond_128

    cmpg-double v9, v2, v15

    if-gez v9, :cond_128

    .line 392
    :cond_121
    sget-object v9, Lradiant/SmoothLyrics;->frame:Landroidx/compose/runtime/MutableIntState;

    invoke-interface {v9}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I

    .line 393
    sput-boolean v5, Lradiant/SmoothLyrics;->busy:Z

    .line 395
    :cond_128
    invoke-interface {v8}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v5

    invoke-interface {v5}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v12

    .line 396
    invoke-static {v12}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v13

    .line 397
    invoke-virtual {v13}, Landroid/graphics/Canvas;->save()I

    move-result v5

    .line 399
    if-eqz v0, :cond_1a9

    .line 400
    if-eqz v18, :cond_13f

    :goto_13c
    move/from16 v17, v6

    goto :goto_14f

    :cond_13f
    :try_start_13f
    sget-object v0, Lradiant/SmoothLyrics;->past:[Z

    iget v9, v1, Lradiant/SmoothLyrics;->idx:I

    aget-boolean v0, v0, v9

    if-eqz v0, :cond_14d

    invoke-static {v2, v3}, Lradiant/SmoothMath;->ease(D)F

    move-result v0

    sub-float/2addr v6, v0

    goto :goto_13c

    :cond_14d
    const/16 v17, 0x0

    .line 402
    :goto_14f
    sget-object v0, Lradiant/SmoothLyrics;->list:Landroidx/compose/foundation/lazy/LazyListState;

    .line 403
    if-nez v0, :cond_154

    :goto_153
    goto :goto_15b

    :cond_154
    iget v2, v1, Lradiant/SmoothLyrics;->idx:I

    invoke-static {v0, v2}, Lradiant/SmoothLyrics;->place(Landroidx/compose/foundation/lazy/LazyListState;I)Ljava/lang/Integer;

    move-result-object v10

    goto :goto_153

    .line 404
    :goto_15b
    if-nez v10, :cond_162

    move-object/from16 p1, v8

    const/16 v19, 0x0

    goto :goto_180

    :cond_162
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-float v2, v2

    if-eqz v4, :cond_17a

    iget v3, v1, Lradiant/SmoothLyrics;->idx:I
    :try_end_16b
    .catchall {:try_start_13f .. :try_end_16b} :catchall_19d

    move-object/from16 p1, v8

    :try_start_16d
    sget-wide v7, Lradiant/SmoothLyrics;->nowMs:D

    invoke-static {v3, v7, v8}, Lradiant/SmoothLyrics;->shift(ID)D

    move-result-wide v6

    invoke-static {}, Lradiant/SmoothLyrics;->behind()D

    move-result-wide v8

    sub-double/2addr v6, v8

    double-to-float v3, v6

    goto :goto_17d

    :cond_17a
    move-object/from16 p1, v8

    const/4 v3, 0x0

    :goto_17d
    add-float/2addr v2, v3

    move/from16 v19, v2

    .line 405
    :goto_180
    if-nez v10, :cond_185

    const/16 v20, 0x0

    goto :goto_190

    :cond_185
    invoke-virtual {v0}, Landroidx/compose/foundation/lazy/LazyListState;->getLayoutInfo()Landroidx/compose/foundation/lazy/LazyListLayoutInfo;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getViewportEndOffset()I

    move-result v0

    int-to-float v7, v0

    move/from16 v20, v7

    .line 406
    :goto_190
    sget-wide v15, Lradiant/SmoothLyrics;->songMs:D

    invoke-virtual/range {v11 .. v20}, Lradiant/SmoothLine;->draw(Landroidx/compose/ui/graphics/Canvas;Landroid/graphics/Canvas;Landroidx/compose/ui/text/TextLayoutResult;DFZFF)V

    .line 407
    sget-object v0, Lkotlin/u;->a:Lkotlin/u;
    :try_end_197
    .catchall {:try_start_16d .. :try_end_197} :catchall_19b

    .line 412
    invoke-virtual {v13, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 407
    return-object v0

    .line 409
    :catchall_19b
    move-exception v0

    goto :goto_1a0

    :catchall_19d
    move-exception v0

    move-object/from16 p1, v8

    .line 410
    :goto_1a0
    :try_start_1a0
    invoke-static {v0}, Lradiant/SmoothLyrics;->fail(Ljava/lang/Throwable;)V
    :try_end_1a3
    .catchall {:try_start_1a0 .. :try_end_1a3} :catchall_1a4

    goto :goto_1ab

    .line 412
    :catchall_1a4
    move-exception v0

    invoke-virtual {v13, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 413
    throw v0

    .line 412
    :cond_1a9
    move-object/from16 p1, v8

    :goto_1ab
    invoke-virtual {v13, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 413
    nop

    .line 414
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    .line 415
    sget-object v0, Lkotlin/u;->a:Lkotlin/u;

    return-object v0
.end method

.method public run()V
    .registers 3

    .line 436
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    sget-object v1, Lradiant/SmoothLyrics;->LOOP:Lradiant/SmoothLyrics;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 437
    return-void
.end method
