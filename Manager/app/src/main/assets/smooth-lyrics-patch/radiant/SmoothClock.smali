.class final Lradiant/SmoothClock;
.super Ljava/lang/Object;
.source "SmoothClock.java"


# static fields
.field private static final MIN_LIMIT_MS:D = 400.0

.field private static final PULL_MS:D = 250.0

.field private static final SEEK_MS:D = 350.0


# instance fields
.field private anchor:J

.field private base:J

.field private interval:D

.field private last:D

.field paused:Z

.field private pos:D

.field private still:Z


# direct methods
.method constructor <init>()V
    .registers 3

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    iput-wide v0, p0, Lradiant/SmoothClock;->pos:D

    .line 15
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lradiant/SmoothClock;->base:J

    .line 17
    const-wide/high16 v0, 0x4069000000000000L    # 200.0

    iput-wide v0, p0, Lradiant/SmoothClock;->interval:D

    return-void
.end method


# virtual methods
.method step(DJJ)D
    .registers 25

    .line 29
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    iget-wide v7, v0, Lradiant/SmoothClock;->anchor:J

    cmp-long v7, v5, v7

    const/4 v8, 0x1

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    if-nez v7, :cond_1a

    iget-wide v12, v0, Lradiant/SmoothClock;->base:J

    const-wide/high16 v14, -0x8000000000000000L

    cmp-long v7, v12, v14

    if-nez v7, :cond_53

    .line 30
    :cond_1a
    iget-wide v12, v0, Lradiant/SmoothClock;->anchor:J

    sub-long v12, v5, v12

    long-to-double v12, v12

    .line 32
    iget-wide v14, v0, Lradiant/SmoothClock;->base:J

    cmp-long v7, v14, v3

    if-nez v7, :cond_30

    const-wide v14, 0x40b3880000000000L    # 5000.0

    cmpg-double v7, v12, v14

    if-gez v7, :cond_30

    move v7, v8

    goto :goto_31

    :cond_30
    move v7, v9

    :goto_31
    iput-boolean v7, v0, Lradiant/SmoothClock;->still:Z

    .line 33
    cmpl-double v7, v12, v10

    if-lez v7, :cond_4f

    const-wide v14, 0x409f400000000000L    # 2000.0

    cmpg-double v7, v12, v14

    if-gez v7, :cond_4f

    iget-wide v14, v0, Lradiant/SmoothClock;->interval:D

    const-wide v16, 0x3feccccccccccccdL    # 0.9

    mul-double v14, v14, v16

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    iput-wide v12, v0, Lradiant/SmoothClock;->interval:D

    .line 34
    :cond_4f
    iput-wide v5, v0, Lradiant/SmoothClock;->anchor:J

    .line 35
    iput-wide v3, v0, Lradiant/SmoothClock;->base:J

    .line 37
    :cond_53
    long-to-double v5, v5

    sub-double v5, v1, v5

    invoke-static {v10, v11, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    .line 38
    iget-wide v12, v0, Lradiant/SmoothClock;->interval:D

    const-wide/high16 v14, 0x4004000000000000L    # 2.5

    mul-double/2addr v12, v14

    const-wide/high16 v14, 0x4079000000000000L    # 400.0

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    .line 39
    iget-boolean v7, v0, Lradiant/SmoothClock;->still:Z

    if-nez v7, :cond_6f

    cmpl-double v7, v5, v12

    if-lez v7, :cond_6e

    goto :goto_6f

    :cond_6e
    move v8, v9

    :cond_6f
    :goto_6f
    iput-boolean v8, v0, Lradiant/SmoothClock;->paused:Z

    .line 40
    long-to-double v3, v3

    iget-boolean v7, v0, Lradiant/SmoothClock;->still:Z

    if-eqz v7, :cond_78

    move-wide v5, v10

    goto :goto_7c

    :cond_78
    invoke-static {v5, v6, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    :goto_7c
    add-double/2addr v3, v5

    .line 41
    iget-wide v5, v0, Lradiant/SmoothClock;->pos:D

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-eqz v5, :cond_87

    move-wide v5, v10

    goto :goto_8f

    :cond_87
    iget-wide v5, v0, Lradiant/SmoothClock;->last:D

    sub-double v5, v1, v5

    invoke-static {v10, v11, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    .line 42
    :goto_8f
    iput-wide v1, v0, Lradiant/SmoothClock;->last:D

    .line 43
    iget-wide v1, v0, Lradiant/SmoothClock;->pos:D

    iget-boolean v7, v0, Lradiant/SmoothClock;->paused:Z

    if-eqz v7, :cond_98

    goto :goto_99

    :cond_98
    move-wide v10, v5

    :goto_99
    add-double/2addr v1, v10

    .line 44
    iget-wide v7, v0, Lradiant/SmoothClock;->pos:D

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-nez v7, :cond_db

    sub-double v7, v3, v1

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    const-wide v14, 0x4075e00000000000L    # 350.0

    cmpl-double v9, v9, v14

    if-lez v9, :cond_be

    iget-boolean v9, v0, Lradiant/SmoothClock;->paused:Z

    if-eqz v9, :cond_db

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    cmpg-double v9, v9, v12

    if-lez v9, :cond_be

    goto :goto_db

    .line 46
    :cond_be
    iget-boolean v3, v0, Lradiant/SmoothClock;->paused:Z

    if-nez v3, :cond_dd

    .line 48
    iget-wide v3, v0, Lradiant/SmoothClock;->pos:D

    neg-double v5, v5

    const-wide v9, 0x406f400000000000L    # 250.0

    div-double/2addr v5, v9

    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v5

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v9, v5

    mul-double/2addr v7, v9

    add-double/2addr v1, v7

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    iput-wide v1, v0, Lradiant/SmoothClock;->pos:D

    goto :goto_dd

    .line 45
    :cond_db
    :goto_db
    iput-wide v3, v0, Lradiant/SmoothClock;->pos:D

    .line 50
    :cond_dd
    :goto_dd
    iget-wide v1, v0, Lradiant/SmoothClock;->pos:D

    return-wide v1
.end method
