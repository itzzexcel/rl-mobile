.class public final Lradiant/BeatTap;
.super Ljava/lang/Object;
.source "BeatTap.java"


# static fields
.field private static final CLOCK_JUMP_SEC:D = 0.06

.field private static final CLOCK_MAX_AGE_NS:J = 0x2540be400L

.field private static final CLOCK_POLL_NS:J = 0xee6b280L

.field private static final MAX_STREAMS:I = 0x4

.field private static final streams:[Lradiant/BeatTap;


# instance fields
.field private final channels:I

.field private clockOffset:D

.field private final decimation:I

.field private final encoding:I

.field final features:Lradiant/BeatFeatures;

.field private hasClock:Z

.field private lastPollNs:J

.field private final rate:I

.field private sum:F

.field private summed:I

.field private final timestamp:Landroid/media/AudioTimestamp;

.field private final track:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/media/AudioTrack;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    const/4 v0, 0x4

    new-array v0, v0, [Lradiant/BeatTap;

    sput-object v0, Lradiant/BeatTap;->streams:[Lradiant/BeatTap;

    return-void
.end method

.method private constructor <init>(Landroid/media/AudioTrack;)V
    .registers 4

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Landroid/media/AudioTimestamp;

    invoke-direct {v0}, Landroid/media/AudioTimestamp;-><init>()V

    iput-object v0, p0, Lradiant/BeatTap;->timestamp:Landroid/media/AudioTimestamp;

    .line 43
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lradiant/BeatTap;->track:Ljava/lang/ref/WeakReference;

    .line 44
    invoke-virtual {p1}, Landroid/media/AudioTrack;->getChannelCount()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lradiant/BeatTap;->channels:I

    .line 45
    invoke-virtual {p1}, Landroid/media/AudioTrack;->getAudioFormat()I

    move-result v0

    iput v0, p0, Lradiant/BeatTap;->encoding:I

    .line 46
    invoke-virtual {p1}, Landroid/media/AudioTrack;->getSampleRate()I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lradiant/BeatTap;->rate:I

    .line 47
    iget p1, p0, Lradiant/BeatTap;->rate:I

    int-to-float p1, p1

    const v0, 0x4733b000    # 46000.0f

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lradiant/BeatTap;->decimation:I

    .line 48
    new-instance p1, Lradiant/BeatFeatures;

    iget v0, p0, Lradiant/BeatTap;->rate:I

    int-to-float v0, v0

    iget v1, p0, Lradiant/BeatTap;->decimation:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-direct {p1, v0}, Lradiant/BeatFeatures;-><init>(F)V

    iput-object p1, p0, Lradiant/BeatTap;->features:Lradiant/BeatFeatures;

    .line 49
    return-void
.end method

.method private add(Ljava/nio/ByteBuffer;I)V
    .registers 8

    .line 87
    invoke-direct {p0}, Lradiant/BeatTap;->bytesPerSample()I

    move-result v0

    .line 88
    if-nez v0, :cond_7

    return-void

    .line 89
    :cond_7
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 90
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    .line 91
    sub-int p2, p1, p2

    :goto_17
    iget v2, p0, Lradiant/BeatTap;->channels:I

    mul-int/2addr v2, v0

    add-int/2addr v2, p2

    if-gt v2, p1, :cond_54

    .line 93
    invoke-direct {p0, v1, p2}, Lradiant/BeatTap;->sample(Ljava/nio/ByteBuffer;I)F

    move-result v2

    .line 94
    iget v3, p0, Lradiant/BeatTap;->channels:I

    const/4 v4, 0x1

    if-le v3, v4, :cond_30

    add-int v3, p2, v0

    invoke-direct {p0, v1, v3}, Lradiant/BeatTap;->sample(Ljava/nio/ByteBuffer;I)F

    move-result v3

    add-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    .line 95
    :cond_30
    iget v3, p0, Lradiant/BeatTap;->sum:F

    add-float/2addr v3, v2

    iput v3, p0, Lradiant/BeatTap;->sum:F

    .line 96
    iget v2, p0, Lradiant/BeatTap;->summed:I

    add-int/2addr v2, v4

    iput v2, p0, Lradiant/BeatTap;->summed:I

    iget v3, p0, Lradiant/BeatTap;->decimation:I

    if-ne v2, v3, :cond_4f

    .line 97
    iget-object v2, p0, Lradiant/BeatTap;->features:Lradiant/BeatFeatures;

    iget v3, p0, Lradiant/BeatTap;->sum:F

    iget v4, p0, Lradiant/BeatTap;->decimation:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-virtual {v2, v3}, Lradiant/BeatFeatures;->add(F)V

    .line 98
    const/4 v2, 0x0

    iput v2, p0, Lradiant/BeatTap;->sum:F

    .line 99
    const/4 v2, 0x0

    iput v2, p0, Lradiant/BeatTap;->summed:I

    .line 91
    :cond_4f
    iget v2, p0, Lradiant/BeatTap;->channels:I

    mul-int/2addr v2, v0

    add-int/2addr p2, v2

    goto :goto_17

    .line 102
    :cond_54
    return-void
.end method

.method private bytesPerSample()I
    .registers 4

    .line 105
    iget v0, p0, Lradiant/BeatTap;->encoding:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_6

    return v1

    .line 106
    :cond_6
    iget v0, p0, Lradiant/BeatTap;->encoding:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_c

    return v1

    .line 107
    :cond_c
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_21

    .line 108
    iget v0, p0, Lradiant/BeatTap;->encoding:I

    const/16 v2, 0x15

    if-ne v0, v2, :cond_1a

    const/4 v0, 0x3

    return v0

    .line 109
    :cond_1a
    iget v0, p0, Lradiant/BeatTap;->encoding:I

    const/16 v2, 0x16

    if-ne v0, v2, :cond_21

    return v1

    .line 111
    :cond_21
    const/4 v0, 0x0

    return v0
.end method

.method static current()Lradiant/BeatTap;
    .registers 6

    .line 73
    sget-object v0, Lradiant/BeatTap;->streams:[Lradiant/BeatTap;

    monitor-enter v0

    .line 74
    :try_start_3
    sget-object v1, Lradiant/BeatTap;->streams:[Lradiant/BeatTap;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v2, :cond_18

    aget-object v4, v1, v3

    .line 75
    if-eqz v4, :cond_15

    invoke-direct {v4}, Lradiant/BeatTap;->isPlaying()Z

    move-result v5

    if-eqz v5, :cond_15

    monitor-exit v0

    return-object v4

    .line 74
    :cond_15
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 77
    :cond_18
    monitor-exit v0

    .line 78
    const/4 v0, 0x0

    return-object v0

    .line 77
    :catchall_1b
    move-exception v1

    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_1b

    throw v1
.end method

.method private isPlaying()Z
    .registers 3

    .line 82
    iget-object v0, p0, Lradiant/BeatTap;->track:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioTrack;

    .line 83
    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1b

    iget-object v0, p0, Lradiant/BeatTap;->features:Lradiant/BeatFeatures;

    invoke-virtual {v0}, Lradiant/BeatFeatures;->count()I

    move-result v0

    if-lez v0, :cond_1b

    const/4 v0, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    :goto_1c
    return v0
.end method

.method public static onWrite(Landroid/media/AudioTrack;Ljava/nio/ByteBuffer;I)V
    .registers 3

    .line 53
    if-gtz p2, :cond_3

    return-void

    .line 55
    :cond_3
    :try_start_3
    invoke-static {p0}, Lradiant/BeatTap;->streamOf(Landroid/media/AudioTrack;)Lradiant/BeatTap;

    move-result-object p0

    invoke-direct {p0, p1, p2}, Lradiant/BeatTap;->add(Ljava/nio/ByteBuffer;I)V
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_b

    .line 58
    goto :goto_c

    .line 56
    :catchall_b
    move-exception p0

    .line 59
    :goto_c
    return-void
.end method

.method private pollClock(J)V
    .registers 13

    .line 128
    iget-object v0, p0, Lradiant/BeatTap;->track:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioTrack;

    .line 130
    iget-wide v1, p0, Lradiant/BeatTap;->lastPollNs:J

    sub-long v1, p1, v1

    const-wide/32 v3, 0x77359400

    cmp-long v1, v1, v3

    if-lez v1, :cond_16

    const/4 v1, 0x0

    iput-boolean v1, p0, Lradiant/BeatTap;->hasClock:Z

    .line 131
    :cond_16
    iput-wide p1, p0, Lradiant/BeatTap;->lastPollNs:J

    .line 132
    if-nez v0, :cond_1b

    return-void

    .line 134
    :cond_1b
    iget-object v1, p0, Lradiant/BeatTap;->timestamp:Landroid/media/AudioTimestamp;

    invoke-virtual {v0, v1}, Landroid/media/AudioTrack;->getTimestamp(Landroid/media/AudioTimestamp;)Z

    move-result v1

    const-wide v2, 0x3e112e0be826d695L    # 1.0E-9

    const-wide/16 v4, 0x0

    if-eqz v1, :cond_56

    iget-object v1, p0, Lradiant/BeatTap;->timestamp:Landroid/media/AudioTimestamp;

    iget-wide v6, v1, Landroid/media/AudioTimestamp;->framePosition:J

    cmp-long v1, v6, v4

    if-lez v1, :cond_56

    iget-object v1, p0, Lradiant/BeatTap;->timestamp:Landroid/media/AudioTimestamp;

    iget-wide v6, v1, Landroid/media/AudioTimestamp;->nanoTime:J

    sub-long v6, p1, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    const-wide v8, 0x2540be400L

    cmp-long v1, v6, v8

    if-gez v1, :cond_56

    .line 135
    iget-object p1, p0, Lradiant/BeatTap;->timestamp:Landroid/media/AudioTimestamp;

    iget-wide p1, p1, Landroid/media/AudioTimestamp;->framePosition:J

    long-to-double p1, p1

    iget v0, p0, Lradiant/BeatTap;->rate:I

    int-to-double v0, v0

    div-double/2addr p1, v0

    iget-object v0, p0, Lradiant/BeatTap;->timestamp:Landroid/media/AudioTimestamp;

    iget-wide v0, v0, Landroid/media/AudioTimestamp;->nanoTime:J

    long-to-double v0, v0

    mul-double/2addr v0, v2

    sub-double/2addr p1, v0

    goto :goto_74

    .line 136
    :cond_56
    iget-boolean v1, p0, Lradiant/BeatTap;->hasClock:Z

    if-nez v1, :cond_99

    .line 137
    invoke-virtual {v0}, Landroid/media/AudioTrack;->getPlaybackHeadPosition()I

    move-result v0

    int-to-long v0, v0

    const-wide v6, 0xffffffffL

    and-long/2addr v0, v6

    .line 138
    cmp-long v4, v0, v4

    if-nez v4, :cond_6a

    return-void

    .line 139
    :cond_6a
    long-to-double v0, v0

    iget v4, p0, Lradiant/BeatTap;->rate:I

    int-to-double v4, v4

    div-double/2addr v0, v4

    long-to-double p1, p1

    mul-double/2addr p1, v2

    sub-double p1, v0, p1

    .line 140
    nop

    .line 143
    :goto_74
    iget-wide v0, p0, Lradiant/BeatTap;->clockOffset:D

    sub-double v0, p1, v0

    .line 144
    iget-boolean v2, p0, Lradiant/BeatTap;->hasClock:Z

    if-eqz v2, :cond_93

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x3faeb851eb851eb8L    # 0.06

    cmpl-double v2, v2, v4

    if-lez v2, :cond_8a

    goto :goto_93

    :cond_8a
    iget-wide p1, p0, Lradiant/BeatTap;->clockOffset:D

    const-wide v2, 0x3fc999999999999aL    # 0.2

    mul-double/2addr v0, v2

    add-double/2addr p1, v0

    :cond_93
    :goto_93
    iput-wide p1, p0, Lradiant/BeatTap;->clockOffset:D

    .line 145
    const/4 p1, 0x1

    iput-boolean p1, p0, Lradiant/BeatTap;->hasClock:Z

    .line 146
    return-void

    .line 141
    :cond_99
    return-void
.end method

.method private sample(Ljava/nio/ByteBuffer;I)F
    .registers 7

    .line 115
    iget v0, p0, Lradiant/BeatTap;->encoding:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x47000000    # 32768.0f

    div-float/2addr p1, p2

    return p1

    .line 116
    :cond_e
    iget v0, p0, Lradiant/BeatTap;->encoding:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_18

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result p1

    return p1

    .line 117
    :cond_18
    invoke-direct {p0}, Lradiant/BeatTap;->bytesPerSample()I

    move-result v0

    const/4 v2, 0x3

    const/high16 v3, 0x4f000000

    if-ne v0, v2, :cond_3f

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v2, p2, 0x1

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v0, v2

    add-int/2addr p2, v1

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p1, v0

    int-to-float p1, p1

    div-float/2addr p1, v3

    return p1

    .line 118
    :cond_3f
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v3

    return p1
.end method

.method private static streamOf(Landroid/media/AudioTrack;)Lradiant/BeatTap;
    .registers 8

    .line 62
    sget-object v0, Lradiant/BeatTap;->streams:[Lradiant/BeatTap;

    monitor-enter v0

    .line 63
    :try_start_3
    sget-object v1, Lradiant/BeatTap;->streams:[Lradiant/BeatTap;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_8
    if-ge v4, v2, :cond_1b

    aget-object v5, v1, v4

    .line 64
    if-eqz v5, :cond_18

    iget-object v6, v5, Lradiant/BeatTap;->track:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, p0, :cond_18

    monitor-exit v0

    return-object v5

    .line 63
    :cond_18
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 66
    :cond_1b
    sget-object v1, Lradiant/BeatTap;->streams:[Lradiant/BeatTap;

    sget-object v2, Lradiant/BeatTap;->streams:[Lradiant/BeatTap;

    const/4 v4, 0x3

    const/4 v5, 0x1

    invoke-static {v1, v3, v2, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 67
    sget-object v1, Lradiant/BeatTap;->streams:[Lradiant/BeatTap;

    new-instance v2, Lradiant/BeatTap;

    invoke-direct {v2, p0}, Lradiant/BeatTap;-><init>(Landroid/media/AudioTrack;)V

    aput-object v2, v1, v3

    monitor-exit v0

    return-object v2

    .line 68
    :catchall_2f
    move-exception p0

    monitor-exit v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_2f

    throw p0
.end method


# virtual methods
.method heardSec(J)D
    .registers 7

    .line 123
    iget-boolean v0, p0, Lradiant/BeatTap;->hasClock:Z

    if-eqz v0, :cond_f

    iget-wide v0, p0, Lradiant/BeatTap;->lastPollNs:J

    sub-long v0, p1, v0

    const-wide/32 v2, 0xee6b280

    cmp-long v0, v0, v2

    if-lez v0, :cond_12

    :cond_f
    invoke-direct {p0, p1, p2}, Lradiant/BeatTap;->pollClock(J)V

    .line 124
    :cond_12
    iget-boolean v0, p0, Lradiant/BeatTap;->hasClock:Z

    if-eqz v0, :cond_21

    iget-wide v0, p0, Lradiant/BeatTap;->clockOffset:D

    long-to-double p1, p1

    const-wide v2, 0x3e112e0be826d695L    # 1.0E-9

    mul-double/2addr p1, v2

    add-double/2addr v0, p1

    goto :goto_23

    :cond_21
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    :goto_23
    return-wide v0
.end method

.method loseClock()V
    .registers 2

    .line 150
    const/4 v0, 0x0

    iput-boolean v0, p0, Lradiant/BeatTap;->hasClock:Z

    .line 151
    return-void
.end method
