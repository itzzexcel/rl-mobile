.class public final Lradiant/KaraokeAudioProcessor;
.super Landroidx/media3/common/audio/BaseAudioProcessor;
.source "KaraokeAudioProcessor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lradiant/KaraokeAudioProcessor$BufferPool;,
        Lradiant/KaraokeAudioProcessor$Hop;
    }
.end annotation


# static fields
.field private static final DISPATCH_LEAD_FRAMES:I = 0x1a200

.field private static final DISPATCH_OUT_START:I = 0x25a00

.field private static final DISPATCH_SLICE_BYTES:I = 0x58800

.field private static final DISPATCH_SLICE_FRAMES:I = 0x16200

.field private static final ENCODING_PCM_16BIT:I = 0x2

.field private static final ENCODING_PCM_24BIT_LEGACY:I = 0x20000000

.field private static final ENCODING_PCM_24BIT_MEDIA3:I = 0x15

.field private static final ENCODING_PCM_32BIT_LEGACY:I = 0x30000000

.field private static final ENCODING_PCM_32BIT_MEDIA3:I = 0x16

.field private static final ENCODING_PCM_FLOAT:I = 0x4

.field private static final EOS_WAIT_MS:J = 0x5dcL

.field private static final GAIN_SMOOTH_SEC:F = 0.03f

.field private static final GAIN_SNAP:F = 1.0E-4f

.field private static final HOP_FRAMES:I = 0x16000

.field private static final INST_RAMP_SEC:F = 0.05f

.field private static final LOOKAHEAD_FRAMES:I = 0x4000

.field private static final MAX_IN_FLIGHT:I = 0x2

.field private static final POOL_MAX_STEMS:I = 0x6

.field private static final POOL_MAX_WINDOWS:I = 0x3

.field private static final PRIME_HOPS:I = 0x2

.field private static final RING_BYTES:I = 0x180000

.field private static final RING_FRAMES:I = 0x60000

.field private static final TAG:Ljava/lang/String; = "RLKaraokeAudio"

.field private static final TOGGLE_XFADE_FRAMES:I = 0x52b

.field private static final WAIT_READY_TIMEOUT_MS:J = 0x708L

.field private static final WINDOW_BYTES:I = 0xff000

.field private static final WINDOW_FRAMES:I = 0x3fc00

.field private static final XFADE_BYTES:I = 0x800

.field private static final XFADE_FRAMES:I = 0x200


# instance fields
.field private activeOut:Lradiant/KaraokeAudioProcessor$Hop;

.field private busyHop:Lradiant/KaraokeAudioProcessor$Hop;

.field private coefRate:I

.field private drainScratch:[B

.field private dryHistory:[B

.field private dryUntil:J

.field private fadeInFramesDone:I

.field private gainCoef:F

.field private gainsInit:Z

.field private volatile generation:I

.field private instAvail:F

.field private instStep:F

.field private mixSliceScratch:[B

.field private nextDispatchStartFrame:J

.field private noWaitBeforeFrame:J

.field private final pendingQueue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lradiant/KaraokeAudioProcessor$Hop;",
            ">;"
        }
    .end annotation
.end field

.field private primed:Z

.field private final queueLock:Ljava/lang/Object;

.field private final readyQueue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lradiant/KaraokeAudioProcessor$Hop;",
            ">;"
        }
    .end annotation
.end field

.field private scratchPcm16:[B

.field private smBacking:F

.field private smInst:F

.field private smLead:F

.field private final stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

.field private tgtBacking:F

.field private tgtInst:F

.field private tgtLead:F

.field private totalFramesIn:J

.field private totalFramesOut:J

.field private wasEnabled:Z

.field private final windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

.field private workerPrevEnd:J

.field private workerPrevGen:I

.field private workerPrevHasI:Z

.field private final workerPrevTailI:[B

.field private final workerPrevTailK:[B

.field private workerStarted:Z


# direct methods
.method static bridge synthetic -$$Nest$mworkerLoop(Lradiant/KaraokeAudioProcessor;)V
    .registers 1

    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->workerLoop()V

    return-void
.end method

.method public constructor <init>()V
    .registers 6

    .line 180
    invoke-direct {p0}, Landroidx/media3/common/audio/BaseAudioProcessor;-><init>()V

    .line 135
    new-instance v0, Lradiant/KaraokeAudioProcessor$BufferPool;

    const v1, 0xff000

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lradiant/KaraokeAudioProcessor$BufferPool;-><init>(II)V

    iput-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    .line 136
    new-instance v0, Lradiant/KaraokeAudioProcessor$BufferPool;

    const v1, 0x58800

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lradiant/KaraokeAudioProcessor$BufferPool;-><init>(II)V

    iput-object v0, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    .line 138
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    .line 139
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    .line 140
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    .line 141
    const/4 v0, 0x0

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    .line 143
    const/4 v1, 0x0

    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 145
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->workerStarted:Z

    .line 147
    const/16 v2, 0x800

    new-array v3, v2, [B

    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailK:[B

    .line 148
    new-array v2, v2, [B

    iput-object v2, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailI:[B

    .line 149
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lradiant/KaraokeAudioProcessor;->workerPrevEnd:J

    .line 150
    const/4 v2, -0x1

    iput v2, p0, Lradiant/KaraokeAudioProcessor;->workerPrevGen:I

    .line 151
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->workerPrevHasI:Z

    .line 153
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    .line 154
    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 155
    iput-wide v3, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 156
    iput-wide v3, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 158
    const-wide/high16 v3, -0x8000000000000000L

    iput-wide v3, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    .line 160
    const/16 v3, 0x4000

    new-array v3, v3, [B

    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    .line 161
    const v3, 0x8000

    new-array v3, v3, [B

    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    .line 162
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    .line 164
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->primed:Z

    .line 165
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 166
    const/16 v3, 0x52b

    iput v3, p0, Lradiant/KaraokeAudioProcessor;->fadeInFramesDone:I

    .line 167
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 170
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    .line 171
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smLead:F

    .line 172
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    .line 173
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 175
    const/4 v1, 0x0

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    .line 176
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->gainCoef:F

    .line 177
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->instStep:F

    .line 178
    iput v2, p0, Lradiant/KaraokeAudioProcessor;->coefRate:I

    .line 532
    const-wide v2, 0x7fffffffffffffffL

    iput-wide v2, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 623
    iput v1, p0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    .line 624
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    .line 625
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    .line 182
    return-void
.end method

.method private appendToHistory([BII)V
    .registers 10

    .line 863
    if-gtz p3, :cond_3

    return-void

    .line 864
    :cond_3
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    const/high16 v1, 0x180000

    if-nez v0, :cond_d

    .line 865
    new-array v0, v1, [B

    iput-object v0, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    .line 867
    :cond_d
    nop

    .line 868
    nop

    .line 869
    if-lt p3, v1, :cond_15

    .line 870
    sub-int/2addr p3, v1

    add-int/2addr p3, p2

    .line 871
    move v0, v1

    goto :goto_17

    .line 869
    :cond_15
    move v0, p3

    move p3, p2

    .line 873
    :goto_17
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    const-wide/16 v4, 0x4

    mul-long/2addr v2, v4

    sub-int p2, p3, p2

    int-to-long v4, p2

    add-long/2addr v2, v4

    .line 874
    const-wide/32 v4, 0x180000

    rem-long/2addr v2, v4

    long-to-int p2, v2

    .line 875
    sub-int/2addr v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 876
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    invoke-static {p1, p3, v2, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 877
    if-ge v1, v0, :cond_39

    .line 878
    add-int/2addr p3, v1

    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    const/4 v2, 0x0

    sub-int/2addr v0, v1

    invoke-static {p1, p3, p2, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 880
    :cond_39
    return-void
.end method

.method private static blendStereoSample([BI[BIFF[BI)V
    .registers 11

    .line 310
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    .line 311
    aget-byte v1, p2, p3

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, p3, 0x1

    aget-byte v2, p2, v2

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    .line 312
    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v2

    .line 313
    add-int/lit8 p1, p3, 0x2

    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    add-int/lit8 p3, p3, 0x3

    aget-byte p2, p2, p3

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    .line 314
    int-to-float p2, v0

    mul-float/2addr p2, p4

    int-to-float p3, v1

    mul-float/2addr p3, p5

    add-float/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 315
    int-to-float p0, p0

    mul-float/2addr p0, p4

    int-to-float p1, p1

    mul-float/2addr p1, p5

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 316
    invoke-static {p6, p7, p2}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 317
    add-int/lit8 p7, p7, 0x2

    invoke-static {p6, p7, p0}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 318
    return-void
.end method

.method private chunkCovering(JJ)Lradiant/KaraokeAudioProcessor$Hop;
    .registers 15

    .line 535
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 536
    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    .line 537
    iget v2, v0, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iget v3, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v2, v3, :cond_1a

    iget-wide v2, v0, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v2, p1, v2

    if-ltz v2, :cond_1a

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v2

    cmp-long v2, p1, v2

    if-gez v2, :cond_1a

    .line 538
    return-object v0

    .line 540
    :cond_1a
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 541
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 543
    :cond_1f
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    .line 544
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v2

    .line 546
    :goto_24
    :try_start_24
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_49

    .line 547
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lradiant/KaraokeAudioProcessor$Hop;

    .line 548
    iget v4, v3, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    if-ne v4, v0, :cond_40

    invoke-virtual {v3}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v4

    cmp-long v4, v4, p1

    if-gtz v4, :cond_49

    .line 549
    :cond_40
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v4}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    .line 550
    invoke-direct {p0, v3}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 551
    goto :goto_24

    .line 555
    :cond_49
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lradiant/KaraokeAudioProcessor$Hop;

    .line 556
    if-eqz v3, :cond_67

    iget-wide v4, v3, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v4, v4, p1

    if-gtz v4, :cond_67

    .line 557
    iget-object p1, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    .line 558
    iget-object p1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 559
    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 560
    monitor-exit v2

    return-object v3

    .line 562
    :cond_67
    if-eqz v3, :cond_6c

    iget-wide v3, v3, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    goto :goto_71

    :cond_6c
    const-wide v3, 0x7fffffffffffffffL

    .line 563
    :goto_71
    nop

    .line 564
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    if-eqz v5, :cond_a3

    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    iget v5, v5, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    if-ne v5, v0, :cond_a3

    .line 565
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    iget-wide v5, v5, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v5, v5, p1

    if-gtz v5, :cond_91

    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    invoke-virtual {v5}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v5

    cmp-long v5, p1, v5

    if-gez v5, :cond_91

    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    goto :goto_a4

    .line 566
    :cond_91
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    iget-wide v5, v5, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v5, v5, p1

    if-lez v5, :cond_a3

    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    iget-wide v5, v5, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    move-object v5, v1

    goto :goto_a4

    .line 568
    :cond_a3
    move-object v5, v1

    :goto_a4
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v6}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_aa
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d8

    .line 569
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lradiant/KaraokeAudioProcessor$Hop;

    .line 570
    iget v8, v7, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    if-eq v8, v0, :cond_bb

    goto :goto_aa

    .line 571
    :cond_bb
    iget-wide v8, v7, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v8, v8, p1

    if-gtz v8, :cond_cb

    invoke-virtual {v7}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v8

    cmp-long v8, p1, v8

    if-gez v8, :cond_cb

    move-object v5, v7

    goto :goto_d7

    .line 572
    :cond_cb
    iget-wide v8, v7, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v8, v8, p1

    if-lez v8, :cond_d7

    iget-wide v7, v7, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    .line 573
    :cond_d7
    :goto_d7
    goto :goto_aa

    .line 574
    :cond_d8
    if-nez v5, :cond_de

    .line 575
    iput-wide v3, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 576
    monitor-exit v2

    return-object v1

    .line 578
    :cond_de
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 579
    iget-wide v8, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    cmp-long v8, p1, v8

    if-ltz v8, :cond_110

    cmp-long v8, v6, p3

    if-gez v8, :cond_110

    iget v8, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v8, v0, :cond_110

    .line 580
    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v8
    :try_end_f4
    .catchall {:try_start_24 .. :try_end_f4} :catchall_146

    if-nez v8, :cond_f7

    goto :goto_110

    .line 589
    :cond_f7
    :try_start_f7
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    const-wide/16 v8, 0x14

    sub-long v6, p3, v6

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Ljava/lang/Object;->wait(J)V
    :try_end_104
    .catch Ljava/lang/InterruptedException; {:try_start_f7 .. :try_end_104} :catch_107
    .catchall {:try_start_f7 .. :try_end_104} :catchall_146

    .line 593
    nop

    .line 594
    goto/16 :goto_24

    .line 590
    :catch_107
    move-exception p1

    .line 591
    :try_start_108
    invoke-virtual {v5}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide p1

    iput-wide p1, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 592
    monitor-exit v2

    return-object v1

    .line 581
    :cond_110
    :goto_110
    cmp-long p1, v6, p3

    if-ltz p1, :cond_13a

    .line 582
    invoke-virtual {v5}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide p1

    iput-wide p1, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    .line 583
    const-string p1, "RLKaraokeAudio"

    iget-wide p2, v5, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Hop at frame "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " not ready in time; playing dry"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 585
    :cond_13a
    invoke-virtual {v5}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide p1

    invoke-static {p1, p2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 586
    monitor-exit v2

    return-object v1

    .line 595
    :catchall_146
    move-exception p1

    monitor-exit v2
    :try_end_148
    .catchall {:try_start_108 .. :try_end_148} :catchall_146

    throw p1
.end method

.method private static clamp01(F)F
    .registers 3

    .line 628
    cmpl-float v0, p0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 629
    :cond_6
    cmpg-float v0, p0, v1

    if-gez v0, :cond_c

    move p0, v1

    goto :goto_13

    :cond_c
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_13

    move p0, v0

    :cond_13
    :goto_13
    return p0
.end method

.method private clearQueuesLocked()V
    .registers 4

    .line 844
    const/4 v0, 0x0

    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->primed:Z

    .line 845
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    .line 846
    const/4 v0, 0x0

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    .line 847
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 848
    const/4 v1, 0x0

    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 849
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 850
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v0

    .line 851
    :try_start_15
    iget v1, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    .line 852
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lradiant/KaraokeAudioProcessor$Hop;

    invoke-direct {p0, v2}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    goto :goto_21

    .line 853
    :cond_31
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_37
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_47

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lradiant/KaraokeAudioProcessor$Hop;

    invoke-direct {p0, v2}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    goto :goto_37

    .line 854
    :cond_47
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 855
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 856
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 857
    monitor-exit v0

    .line 858
    return-void

    .line 857
    :catchall_58
    move-exception v1

    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_15 .. :try_end_5a} :catchall_58

    throw v1
.end method

.method private convertInputToPcm16(Ljava/nio/ByteBuffer;)I
    .registers 12

    .line 913
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 914
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->inputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget v1, v1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    .line 915
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v1, v2, :cond_17

    .line 916
    and-int/lit8 v0, v0, -0x4

    .line 917
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->ensureScratchCapacity(I)V

    .line 918
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-virtual {p1, v1, v3, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 919
    return v0

    .line 922
    :cond_17
    const/16 v2, 0x15

    if-eq v1, v2, :cond_127

    const/high16 v2, 0x20000000

    if-ne v1, v2, :cond_21

    goto/16 :goto_127

    .line 949
    :cond_21
    const/16 v2, 0x16

    const/4 v4, 0x4

    if-eq v1, v2, :cond_98

    const/high16 v2, 0x30000000

    if-ne v1, v2, :cond_2c

    goto/16 :goto_98

    .line 976
    :cond_2c
    if-ne v1, v4, :cond_8d

    .line 977
    div-int/lit8 v0, v0, 0x8

    .line 978
    mul-int/lit8 v1, v0, 0x4

    .line 979
    invoke-direct {p0, v1}, Lradiant/KaraokeAudioProcessor;->ensureScratchCapacity(I)V

    .line 980
    nop

    .line 981
    move v2, v3

    :goto_37
    if-ge v3, v0, :cond_8c

    .line 982
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v4

    .line 983
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v5

    .line 984
    const v6, 0x46fffe00    # 32767.0f

    mul-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 985
    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 986
    const/16 v6, 0x7fff

    const/16 v7, -0x8000

    if-ge v4, v7, :cond_56

    move v4, v7

    goto :goto_59

    :cond_56
    if-le v4, v6, :cond_59

    move v4, v6

    .line 987
    :cond_59
    :goto_59
    if-ge v5, v7, :cond_5d

    move v5, v7

    goto :goto_60

    :cond_5d
    if-le v5, v6, :cond_60

    move v5, v6

    .line 988
    :cond_60
    :goto_60
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v2, 0x1

    and-int/lit16 v8, v4, 0xff

    int-to-byte v8, v8

    aput-byte v8, v6, v2

    .line 989
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    shr-int/lit8 v4, v4, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v2, v7

    .line 990
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v4, v6, 0x1

    and-int/lit16 v7, v5, 0xff

    int-to-byte v7, v7

    aput-byte v7, v2, v6

    .line 991
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v4, 0x1

    shr-int/lit8 v5, v5, 0x8

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    .line 981
    add-int/lit8 v3, v3, 0x1

    move v2, v6

    goto :goto_37

    .line 993
    :cond_8c
    return v1

    .line 996
    :cond_8d
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 997
    return v3

    .line 950
    :cond_98
    :goto_98
    div-int/lit8 v0, v0, 0x8

    .line 951
    mul-int/lit8 v1, v0, 0x4

    .line 952
    invoke-direct {p0, v1}, Lradiant/KaraokeAudioProcessor;->ensureScratchCapacity(I)V

    .line 953
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    .line 954
    nop

    .line 955
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v5

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v5, v6, :cond_e6

    .line 956
    move v4, v3

    :goto_ad
    if-ge v3, v0, :cond_11d

    .line 957
    mul-int/lit8 v5, v3, 0x8

    add-int/2addr v5, v2

    .line 958
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v4, 0x1

    add-int/lit8 v8, v5, 0x2

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v6, v4

    .line 959
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v8, v5, 0x3

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v7

    .line 960
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v6, 0x1

    add-int/lit8 v8, v5, 0x6

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v6

    .line 961
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v5, v5, 0x7

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    aput-byte v5, v4, v7

    .line 956
    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_ad

    .line 964
    :cond_e6
    move v5, v3

    :goto_e7
    if-ge v3, v0, :cond_11d

    .line 965
    mul-int/lit8 v6, v3, 0x8

    add-int/2addr v6, v2

    .line 966
    iget-object v7, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v8, v5, 0x1

    add-int/lit8 v9, v6, 0x1

    invoke-virtual {p1, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    aput-byte v9, v7, v5

    .line 967
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v8, 0x1

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    aput-byte v9, v5, v8

    .line 968
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v8, v7, 0x1

    add-int/lit8 v9, v6, 0x5

    invoke-virtual {p1, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    aput-byte v9, v5, v7

    .line 969
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v8, 0x1

    add-int/2addr v6, v4

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v6

    aput-byte v6, v5, v8

    .line 964
    add-int/lit8 v3, v3, 0x1

    move v5, v7

    goto :goto_e7

    .line 972
    :cond_11d
    mul-int/lit8 v0, v0, 0x8

    add-int/2addr v2, v0

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 973
    return v1

    .line 923
    :cond_127
    :goto_127
    div-int/lit8 v0, v0, 0x6

    .line 924
    mul-int/lit8 v1, v0, 0x4

    .line 925
    invoke-direct {p0, v1}, Lradiant/KaraokeAudioProcessor;->ensureScratchCapacity(I)V

    .line 926
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    .line 927
    nop

    .line 928
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v4

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v4, v5, :cond_175

    .line 929
    move v4, v3

    :goto_13c
    if-ge v3, v0, :cond_1ad

    .line 930
    mul-int/lit8 v5, v3, 0x6

    add-int/2addr v5, v2

    .line 931
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v4, 0x1

    add-int/lit8 v8, v5, 0x1

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v6, v4

    .line 932
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v8, v5, 0x2

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v7

    .line 933
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v6, 0x1

    add-int/lit8 v8, v5, 0x4

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v6

    .line 934
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v5, v5, 0x5

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    aput-byte v5, v4, v7

    .line 929
    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_13c

    .line 937
    :cond_175
    move v4, v3

    :goto_176
    if-ge v3, v0, :cond_1ad

    .line 938
    mul-int/lit8 v5, v3, 0x6

    add-int/2addr v5, v2

    .line 939
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v4, 0x1

    add-int/lit8 v8, v5, 0x1

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v6, v4

    .line 940
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v7

    .line 941
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v6, 0x1

    add-int/lit8 v8, v5, 0x4

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v6

    .line 942
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v5, v5, 0x3

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    aput-byte v5, v4, v7

    .line 937
    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_176

    .line 945
    :cond_1ad
    mul-int/lit8 v0, v0, 0x6

    add-int/2addr v2, v0

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 946
    return v1
.end method

.method private static crossfadeInPlace([B[BI)V
    .registers 14

    .line 297
    const/4 v0, 0x0

    :goto_1
    if-ge v0, p2, :cond_1b

    .line 298
    int-to-float v1, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    int-to-float v2, p2

    div-float v8, v1, v2

    .line 299
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v7, v1, v8

    .line 300
    mul-int/lit8 v4, v0, 0x4

    .line 301
    move v6, v4

    move-object v9, p1

    move v10, v4

    move-object v3, p0

    move-object v5, p1

    invoke-static/range {v3 .. v10}, Lradiant/KaraokeAudioProcessor;->blendStereoSample([BI[BIFF[BI)V

    .line 297
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 303
    :cond_1b
    return-void
.end method

.method private dispatchHop()V
    .registers 13

    .line 424
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 425
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    const-wide/32 v4, 0x16000

    add-long/2addr v0, v4

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 426
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->waitForDispatchSlot()Z

    move-result v0

    if-nez v0, :cond_11

    .line 427
    return-void

    .line 429
    :cond_11
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v8

    .line 430
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    const-wide/32 v4, 0x3fc00

    sub-long v5, v0, v4

    const v7, 0x3fc00

    const/4 v9, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 431
    move-object v11, v4

    invoke-static {}, Lradiant/KaraokeBridge;->needsInstPass()Z

    move-result v7

    .line 432
    new-instance v0, Lradiant/KaraokeAudioProcessor$Hop;

    iget v1, v11, Lradiant/KaraokeAudioProcessor;->generation:I

    iget-object v4, v11, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    .line 433
    invoke-virtual {v4}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v9

    if-eqz v7, :cond_3e

    iget-object v4, v11, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v4}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v4

    goto :goto_3f

    :cond_3e
    const/4 v4, 0x0

    :goto_3f
    move-object v10, v4

    const v4, 0x16000

    const v5, 0x16200

    const v6, 0x25a00

    invoke-direct/range {v0 .. v10}, Lradiant/KaraokeAudioProcessor$Hop;-><init>(IJIIIZ[B[B[B)V

    .line 434
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->enqueueHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 435
    return-void
.end method

.method private dispatchTail()V
    .registers 13

    .line 439
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 440
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    sub-long/2addr v0, v2

    .line 441
    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-gtz v4, :cond_c

    .line 442
    return-void

    .line 444
    :cond_c
    const-wide/32 v4, 0x1a200

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v4, v0

    .line 445
    int-to-long v0, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 446
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v8

    .line 447
    nop

    .line 448
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    move-object v9, v8

    const v8, 0x3bc00

    int-to-long v5, v8

    sub-long v6, v0, v5

    const/4 v10, 0x0

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 449
    move-object v11, v5

    const v0, 0xff000

    const/4 v1, 0x0

    const v5, 0xef000

    invoke-static {v9, v5, v0, v1}, Ljava/util/Arrays;->fill([BIIB)V

    .line 450
    sub-int v6, v8, v4

    .line 451
    invoke-static {}, Lradiant/KaraokeBridge;->needsInstPass()Z

    move-result v7

    .line 452
    const v0, 0x16200

    if-gt v4, v0, :cond_4a

    iget-object v1, v11, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v1}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v1

    goto :goto_4e

    :cond_4a
    mul-int/lit8 v1, v4, 0x4

    new-array v1, v1, [B

    .line 453
    :goto_4e
    if-eqz v7, :cond_5e

    if-gt v4, v0, :cond_59

    iget-object v0, v11, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v0

    goto :goto_5f

    :cond_59
    mul-int/lit8 v0, v4, 0x4

    new-array v0, v0, [B

    goto :goto_5f

    :cond_5e
    const/4 v0, 0x0

    :goto_5f
    move-object v10, v0

    .line 454
    new-instance v0, Lradiant/KaraokeAudioProcessor$Hop;

    move-object v8, v9

    move-object v9, v1

    iget v1, v11, Lradiant/KaraokeAudioProcessor;->generation:I

    move v5, v4

    invoke-direct/range {v0 .. v10}, Lradiant/KaraokeAudioProcessor$Hop;-><init>(IJIIIZ[B[B[B)V

    .line 456
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->enqueueHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 457
    return-void
.end method

.method private drainWetToDryOnDisable(I)V
    .registers 20

    .line 733
    move-object/from16 v1, p0

    iget-wide v7, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 734
    nop

    .line 735
    iget-object v0, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    const/4 v2, 0x0

    if-eqz v0, :cond_27

    iget-object v0, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    iget-object v0, v0, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    if-eqz v0, :cond_27

    iget-object v0, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    iget-wide v3, v0, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v0, v7, v3

    if-ltz v0, :cond_27

    iget-object v0, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v3

    cmp-long v0, v7, v3

    if-gez v0, :cond_27

    .line 736
    iget-object v0, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 737
    iput-object v2, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    goto :goto_5d

    .line 739
    :cond_27
    iget-object v3, v1, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v3

    .line 740
    :try_start_2a
    iget-object v0, v1, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5b

    .line 741
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lradiant/KaraokeAudioProcessor$Hop;

    .line 742
    iget v5, v4, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iget v6, v1, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v5, v6, :cond_5a

    iget-object v5, v4, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    if-eqz v5, :cond_5a

    iget-wide v5, v4, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v5, v7, v5

    if-ltz v5, :cond_5a

    invoke-virtual {v4}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v5

    cmp-long v5, v7, v5

    if-gez v5, :cond_5a

    .line 743
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 744
    nop

    .line 745
    move-object v2, v4

    goto :goto_5b

    .line 747
    :cond_5a
    goto :goto_30

    .line 748
    :cond_5b
    :goto_5b
    monitor-exit v3
    :try_end_5c
    .catchall {:try_start_2a .. :try_end_5c} :catchall_117

    move-object v0, v2

    .line 750
    :goto_5d
    invoke-direct {v1}, Lradiant/KaraokeAudioProcessor;->clearQueuesLocked()V

    .line 752
    iget-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iget-wide v4, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    sub-long/2addr v2, v4

    .line 753
    div-int/lit8 v9, p1, 0x4

    .line 754
    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    int-to-long v12, v9

    add-long/2addr v10, v12

    .line 755
    cmp-long v6, v10, v4

    if-gtz v6, :cond_7b

    .line 756
    iget-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iput-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 757
    invoke-direct {v1, v0}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 758
    return-void

    .line 760
    :cond_7b
    const-wide/16 v16, 0x4

    mul-long v14, v10, v16

    long-to-int v14, v14

    .line 761
    iget-object v6, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    if-eqz v6, :cond_89

    iget-object v6, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    array-length v6, v6

    if-ge v6, v14, :cond_8d

    .line 762
    :cond_89
    new-array v6, v14, [B

    iput-object v6, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    .line 765
    :cond_8d
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    mul-long v2, v2, v16

    long-to-int v15, v2

    .line 766
    iget-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    div-int/lit8 v4, v15, 0x4

    iget-object v5, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v6}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 767
    const/4 v2, 0x0

    const/4 v3, 0x4

    if-lez p1, :cond_b4

    .line 768
    iget-object v4, v1, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    iget-object v5, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    mul-int/2addr v9, v3

    invoke-static {v4, v2, v5, v15, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 769
    iget-object v4, v1, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-direct {v1, v4, v2, v9}, Lradiant/KaraokeAudioProcessor;->appendToHistory([BII)V

    .line 770
    iget-wide v4, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    add-long/2addr v4, v12

    iput-wide v4, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 773
    :cond_b4
    if-eqz v0, :cond_103

    .line 774
    iget-wide v4, v0, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    sub-long/2addr v7, v4

    long-to-int v4, v7

    .line 775
    iget v5, v0, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    sub-int/2addr v5, v4

    int-to-long v5, v5

    .line 776
    invoke-static {v5, v6, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 775
    const-wide/16 v7, 0x52b

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v5, v5

    .line 777
    move v6, v2

    :goto_ca
    if-ge v6, v5, :cond_100

    .line 778
    int-to-float v7, v6

    const/high16 v8, 0x3f000000    # 0.5f

    add-float/2addr v7, v8

    int-to-float v8, v5

    div-float/2addr v7, v8

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float v7, v8, v7

    .line 779
    mul-int/lit8 v9, v6, 0x4

    .line 780
    move v10, v2

    :goto_d9
    if-ge v10, v3, :cond_fd

    .line 781
    iget-object v11, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    add-int v12, v9, v10

    invoke-static {v11, v12}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v11

    .line 782
    add-int v13, v4, v6

    invoke-direct {v1, v0, v13, v10, v11}, Lradiant/KaraokeAudioProcessor;->wetSampleAt(Lradiant/KaraokeAudioProcessor$Hop;III)I

    move-result v13

    .line 783
    iget-object v15, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    int-to-float v13, v13

    mul-float/2addr v13, v7

    int-to-float v11, v11

    sub-float v16, v8, v7

    mul-float v11, v11, v16

    add-float/2addr v13, v11

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v15, v12, v11}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 780
    add-int/lit8 v10, v10, 0x2

    goto :goto_d9

    .line 777
    :cond_fd
    add-int/lit8 v6, v6, 0x1

    goto :goto_ca

    .line 786
    :cond_100
    invoke-direct {v1, v0}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 789
    :cond_103
    iget-wide v3, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iput-wide v3, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 790
    invoke-virtual {v1, v14}, Lradiant/KaraokeAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 791
    iget-object v3, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    invoke-virtual {v0, v3, v2, v14}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 792
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 793
    return-void

    .line 748
    :catchall_117
    move-exception v0

    :try_start_118
    monitor-exit v3
    :try_end_119
    .catchall {:try_start_118 .. :try_end_119} :catchall_117

    throw v0
.end method

.method private emitDry(Ljava/nio/ByteBuffer;JI)V
    .registers 12

    .line 599
    mul-int/lit8 v0, p4, 0x4

    .line 600
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->ensureMixScratchCapacity(I)V

    .line 601
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 v6, 0x0

    move-object v1, p0

    move-wide v2, p2

    move v4, p4

    invoke-direct/range {v1 .. v6}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 602
    iget-object p2, v1, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 603
    return-void
.end method

.method private emitFrames(Ljava/nio/ByteBuffer;IJZ)V
    .registers 14

    .line 499
    if-eqz p5, :cond_5

    .line 500
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->refreshGainTargets()V

    .line 502
    :cond_5
    nop

    .line 503
    :goto_6
    if-lez p2, :cond_59

    .line 504
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 505
    invoke-direct {p0, v2, v3, p3, p4}, Lradiant/KaraokeAudioProcessor;->chunkCovering(JJ)Lradiant/KaraokeAudioProcessor$Hop;

    move-result-object v4

    .line 507
    if-nez v4, :cond_25

    .line 508
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 509
    int-to-long v4, p2

    const-wide/16 v6, 0x1

    sub-long/2addr v0, v2

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p5, v0

    .line 510
    invoke-direct {p0, p1, v2, v3, p5}, Lradiant/KaraokeAudioProcessor;->emitDry(Ljava/nio/ByteBuffer;JI)V

    .line 511
    move-object v0, p0

    move-object v1, p1

    goto :goto_50

    .line 512
    :cond_25
    iget-wide v0, v4, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    sub-long v0, v2, v0

    long-to-int v5, v0

    .line 513
    iget p5, v4, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    sub-int/2addr p5, v5

    invoke-static {p5, p2}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 514
    iget-object p5, v4, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    if-nez p5, :cond_3b

    .line 515
    invoke-direct {p0, p1, v2, v3, v6}, Lradiant/KaraokeAudioProcessor;->emitDry(Ljava/nio/ByteBuffer;JI)V

    move-object v0, p0

    move-object v1, p1

    goto :goto_40

    .line 517
    :cond_3b
    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lradiant/KaraokeAudioProcessor;->emitMixed(Ljava/nio/ByteBuffer;JLradiant/KaraokeAudioProcessor$Hop;II)V

    .line 519
    :goto_40
    add-int/2addr v5, v6

    iget p1, v4, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    if-lt v5, p1, :cond_4f

    .line 520
    iget-object p1, v0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    if-ne p1, v4, :cond_4c

    .line 521
    const/4 p1, 0x0

    iput-object p1, v0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 523
    :cond_4c
    invoke-direct {p0, v4}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 526
    :cond_4f
    move p5, v6

    :goto_50
    iget-wide v2, v0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    int-to-long v4, p5

    add-long/2addr v2, v4

    iput-wide v2, v0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 527
    sub-int/2addr p2, p5

    .line 528
    move-object p1, v1

    goto :goto_6

    .line 529
    :cond_59
    move-object v0, p0

    return-void
.end method

.method private emitMixed(Ljava/nio/ByteBuffer;JLradiant/KaraokeAudioProcessor$Hop;II)V
    .registers 28

    .line 641
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-object/from16 v1, p4

    move/from16 v3, p6

    mul-int/lit8 v7, v3, 0x4

    .line 642
    invoke-direct {v0, v7}, Lradiant/KaraokeAudioProcessor;->ensureMixScratchCapacity(I)V

    .line 643
    iget-object v8, v1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    .line 644
    iget-object v9, v1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 645
    const/4 v10, 0x4

    mul-int/lit8 v11, p5, 0x4

    .line 646
    if-eqz v9, :cond_18

    const/4 v14, 0x1

    goto :goto_19

    :cond_18
    const/4 v14, 0x0

    .line 648
    :goto_19
    iget v1, v0, Lradiant/KaraokeAudioProcessor;->fadeInFramesDone:I

    const/16 v15, 0x52b

    const/4 v2, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    if-lt v1, v15, :cond_7a

    invoke-direct {v0}, Lradiant/KaraokeAudioProcessor;->gainsSettled()Z

    move-result v1

    if-eqz v1, :cond_7a

    if-eqz v14, :cond_3c

    iget v1, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    cmpl-float v1, v1, v4

    if-gez v1, :cond_3c

    iget v1, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    cmpl-float v1, v1, v5

    if-nez v1, :cond_39

    goto :goto_3c

    :cond_39
    move/from16 p4, v2

    goto :goto_7c

    .line 650
    :cond_3c
    :goto_3c
    if-nez v14, :cond_40

    iput v2, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    .line 651
    :cond_40
    iget v1, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    move/from16 p4, v2

    iget v2, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 652
    cmpl-float v16, v1, v4

    if-nez v16, :cond_5a

    cmpl-float v16, v5, v4

    if-nez v16, :cond_5a

    cmpl-float v16, v2, v4

    if-nez v16, :cond_5a

    .line 653
    move-wide/from16 v1, p2

    invoke-direct {v0, v6, v1, v2, v3}, Lradiant/KaraokeAudioProcessor;->emitDry(Ljava/nio/ByteBuffer;JI)V

    .line 654
    return-void

    .line 656
    :cond_5a
    cmpl-float v1, v1, p4

    if-nez v1, :cond_6a

    cmpl-float v16, v5, v4

    if-nez v16, :cond_6a

    cmpl-float v16, v2, v4

    if-nez v16, :cond_6a

    .line 657
    invoke-virtual {v6, v8, v11, v7}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 658
    return-void

    .line 660
    :cond_6a
    if-eqz v14, :cond_7c

    if-nez v1, :cond_7c

    cmpl-float v1, v5, p4

    if-nez v1, :cond_7c

    cmpl-float v1, v2, v4

    if-nez v1, :cond_7c

    .line 661
    invoke-virtual {v6, v9, v11, v7}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 662
    return-void

    .line 648
    :cond_7a
    move/from16 p4, v2

    .line 666
    :cond_7c
    :goto_7c
    move v1, v4

    iget-object v4, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 v5, 0x0

    move/from16 v12, p4

    move v13, v1

    const/16 p5, 0x1

    move-wide/from16 v1, p2

    invoke-direct/range {v0 .. v5}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 667
    iget v1, v0, Lradiant/KaraokeAudioProcessor;->gainCoef:F

    .line 668
    const/4 v2, 0x0

    :goto_8d
    if-ge v2, v3, :cond_14d

    .line 669
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    .line 670
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    .line 671
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 672
    if-eqz v14, :cond_c1

    .line 673
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    cmpg-float v4, v4, v13

    if-gez v4, :cond_c3

    .line 674
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->instStep:F

    add-float/2addr v4, v5

    invoke-static {v13, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    goto :goto_c3

    .line 677
    :cond_c1
    iput v12, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    .line 679
    :cond_c3
    :goto_c3
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    iget v12, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 680
    move/from16 v17, v13

    iget v13, v0, Lradiant/KaraokeAudioProcessor;->fadeInFramesDone:I

    if-ge v13, v15, :cond_f0

    .line 681
    iget v13, v0, Lradiant/KaraokeAudioProcessor;->fadeInFramesDone:I

    int-to-float v13, v13

    const/high16 v18, 0x3f000000    # 0.5f

    add-float v13, v13, v18

    const v18, 0x44a56000    # 1323.0f

    div-float v13, v13, v18

    .line 682
    iget v15, v0, Lradiant/KaraokeAudioProcessor;->fadeInFramesDone:I

    add-int/lit8 v15, v15, 0x1

    iput v15, v0, Lradiant/KaraokeAudioProcessor;->fadeInFramesDone:I

    .line 683
    sub-float v4, v4, v17

    mul-float/2addr v4, v13

    add-float v4, v4, v17

    .line 684
    sub-float v5, v5, v17

    mul-float/2addr v5, v13

    add-float v5, v5, v17

    .line 685
    sub-float v12, v12, v17

    mul-float/2addr v13, v12

    add-float v12, v13, v17

    .line 687
    :cond_f0
    mul-int/lit8 v13, v2, 0x4

    .line 688
    add-int v15, v11, v13

    .line 689
    nop

    .line 690
    sub-float v19, v5, v4

    .line 691
    sub-float/2addr v12, v5

    .line 692
    const/4 v5, 0x0

    :goto_f9
    if-ge v5, v10, :cond_13d

    .line 693
    iget-object v10, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    move/from16 p2, v1

    add-int v1, v13, v5

    invoke-static {v10, v1}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v10

    int-to-float v10, v10

    .line 694
    move/from16 p3, v2

    add-int v2, v15, v5

    invoke-static {v8, v2}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v3

    int-to-float v3, v3

    .line 695
    nop

    .line 696
    if-eqz v14, :cond_121

    .line 697
    move/from16 v20, v3

    iget v3, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    invoke-static {v9, v2}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v2, v20

    mul-float/2addr v3, v2

    add-float v3, v20, v3

    goto :goto_123

    .line 696
    :cond_121
    move/from16 v20, v3

    .line 699
    :goto_123
    iget-object v2, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    mul-float/2addr v10, v4

    mul-float v20, v20, v19

    add-float v10, v10, v20

    mul-float/2addr v3, v12

    add-float/2addr v10, v3

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v1, v3}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 692
    add-int/lit8 v5, v5, 0x2

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p6

    const/4 v10, 0x4

    goto :goto_f9

    .line 668
    :cond_13d
    move/from16 p2, v1

    move/from16 p3, v2

    add-int/lit8 v2, p3, 0x1

    move/from16 v3, p6

    move/from16 v13, v17

    const/4 v10, 0x4

    const/4 v12, 0x0

    const/16 v15, 0x52b

    goto/16 :goto_8d

    .line 702
    :cond_14d
    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 v2, 0x0

    invoke-virtual {v6, v1, v2, v7}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 703
    return-void
.end method

.method private enqueueHop(Lradiant/KaraokeAudioProcessor$Hop;)V
    .registers 5

    .line 481
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v0

    .line 482
    :try_start_3
    iget v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iget v2, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v1, v2, :cond_1b

    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 483
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 484
    iget-object p1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 485
    monitor-exit v0

    return-void

    .line 487
    :cond_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_20

    .line 488
    invoke-direct {p0, p1}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 489
    return-void

    .line 487
    :catchall_20
    move-exception p1

    :try_start_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_20

    throw p1
.end method

.method private ensureMixScratchCapacity(I)V
    .registers 3

    .line 1007
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    array-length v0, v0

    if-ge v0, p1, :cond_9

    .line 1008
    new-array p1, p1, [B

    iput-object p1, p0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    .line 1010
    :cond_9
    return-void
.end method

.method private ensureScratchCapacity(I)V
    .registers 3

    .line 1001
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    array-length v0, v0

    if-ge v0, p1, :cond_9

    .line 1002
    new-array p1, p1, [B

    iput-object p1, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    .line 1004
    :cond_9
    return-void
.end method

.method private declared-synchronized ensureWorkerStarted()V
    .registers 5

    monitor-enter p0

    .line 187
    :try_start_1
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->workerStarted:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_1e

    if-eqz v0, :cond_7

    .line 188
    monitor-exit p0

    return-void

    .line 190
    :cond_7
    const/4 v0, 0x1

    :try_start_8
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->workerStarted:Z

    .line 191
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lradiant/KaraokeAudioProcessor$1;

    invoke-direct {v2, p0}, Lradiant/KaraokeAudioProcessor$1;-><init>(Lradiant/KaraokeAudioProcessor;)V

    const-string v3, "Karaoke-HTP-Worker"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 197
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 198
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_1e

    .line 199
    monitor-exit p0

    return-void

    .line 186
    :catchall_1e
    move-exception v0

    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw v0
.end method

.method private finishSeparatedHop(Lradiant/KaraokeAudioProcessor$Hop;I)V
    .registers 11

    .line 252
    and-int/lit8 v0, p2, 0x1

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1b

    .line 253
    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    invoke-virtual {p2, v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 254
    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-virtual {p2, v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 255
    iput-object v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    .line 256
    iput-object v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 257
    iput v1, p0, Lradiant/KaraokeAudioProcessor;->workerPrevGen:I

    .line 258
    return-void

    .line 260
    :cond_1b
    and-int/lit8 p2, p2, 0x2

    const/4 v0, 0x0

    const/4 v3, 0x1

    if-eqz p2, :cond_27

    iget-object p2, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    if-eqz p2, :cond_27

    move p2, v3

    goto :goto_28

    :cond_27
    move p2, v0

    .line 261
    :goto_28
    if-nez p2, :cond_37

    iget-object v4, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    if-eqz v4, :cond_37

    .line 262
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v5, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-virtual {v4, v5}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 263
    iput-object v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 265
    :cond_37
    iget v2, p0, Lradiant/KaraokeAudioProcessor;->workerPrevGen:I

    iget v4, p1, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    if-ne v2, v4, :cond_46

    iget-wide v4, p0, Lradiant/KaraokeAudioProcessor;->workerPrevEnd:J

    iget-wide v6, p1, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v2, v4, v6

    if-nez v2, :cond_46

    goto :goto_47

    :cond_46
    move v3, v0

    .line 266
    :goto_47
    iget v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    const/16 v4, 0x200

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 267
    if-eqz v3, :cond_65

    .line 268
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailK:[B

    iget-object v5, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    invoke-static {v3, v5, v2}, Lradiant/KaraokeAudioProcessor;->crossfadeInPlace([B[BI)V

    .line 269
    if-eqz p2, :cond_65

    iget-boolean v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevHasI:Z

    if-eqz v3, :cond_65

    .line 270
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailI:[B

    iget-object v5, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-static {v3, v5, v2}, Lradiant/KaraokeAudioProcessor;->crossfadeInPlace([B[BI)V

    .line 273
    :cond_65
    iget v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    iget v3, p1, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    add-int/2addr v3, v4

    if-lt v2, v3, :cond_93

    .line 274
    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    iget v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    mul-int/lit8 v2, v2, 0x4

    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailK:[B

    const/16 v4, 0x800

    invoke-static {v1, v2, v3, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 275
    if-eqz p2, :cond_86

    .line 276
    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    iget v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    mul-int/lit8 v2, v2, 0x4

    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailI:[B

    invoke-static {v1, v2, v3, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 278
    :cond_86
    iget v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->workerPrevGen:I

    .line 279
    invoke-virtual {p1}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v0

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->workerPrevEnd:J

    .line 280
    iput-boolean p2, p0, Lradiant/KaraokeAudioProcessor;->workerPrevHasI:Z

    goto :goto_95

    .line 282
    :cond_93
    iput v1, p0, Lradiant/KaraokeAudioProcessor;->workerPrevGen:I

    .line 284
    :goto_95
    return-void
.end method

.method private gainsSettled()Z
    .registers 3

    .line 633
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->smLead:F

    iget v1, p0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1a

    iget v0, p0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    iget v1, p0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1a

    iget v0, p0, Lradiant/KaraokeAudioProcessor;->smInst:F

    iget v1, p0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    return v0
.end method

.method private static isSupportedEncoding(I)Z
    .registers 2

    .line 347
    const/4 v0, 0x2

    if-eq p0, v0, :cond_19

    const/4 v0, 0x4

    if-eq p0, v0, :cond_19

    const/16 v0, 0x15

    if-eq p0, v0, :cond_19

    const/high16 v0, 0x20000000

    if-eq p0, v0, :cond_19

    const/16 v0, 0x16

    if-eq p0, v0, :cond_19

    const/high16 v0, 0x30000000

    if-ne p0, v0, :cond_17

    goto :goto_19

    :cond_17
    const/4 p0, 0x0

    goto :goto_1a

    :cond_19
    :goto_19
    const/4 p0, 0x1

    :goto_1a
    return p0
.end method

.method private static putSample([BII)V
    .registers 4

    .line 325
    const/16 v0, -0x8000

    if-ge p2, v0, :cond_6

    :goto_4
    move p2, v0

    goto :goto_b

    :cond_6
    const/16 v0, 0x7fff

    if-le p2, v0, :cond_b

    goto :goto_4

    .line 326
    :cond_b
    :goto_b
    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 327
    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 328
    return-void
.end method

.method private readHistoryWindow(JI[BI)V
    .registers 11

    .line 884
    mul-int/lit8 v0, p3, 0x4

    .line 885
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    const/4 v2, 0x0

    if-eqz v1, :cond_58

    if-gtz p3, :cond_a

    goto :goto_58

    .line 889
    :cond_a
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    const-wide/32 v3, 0x60000

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 890
    nop

    .line 891
    cmp-long v3, p1, v0

    if-gez v3, :cond_33

    .line 892
    int-to-long v3, p3

    sub-long/2addr v0, p1

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 893
    mul-int/lit8 v1, v0, 0x4

    .line 894
    move v3, v2

    :goto_25
    if-ge v3, v1, :cond_2e

    add-int v4, p5, v3

    aput-byte v2, p4, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    .line 895
    :cond_2e
    add-int/2addr v1, v2

    .line 896
    int-to-long v3, v0

    add-long/2addr p1, v3

    .line 897
    sub-int/2addr p3, v0

    goto :goto_34

    .line 891
    :cond_33
    move v1, v2

    .line 899
    :goto_34
    if-gtz p3, :cond_37

    return-void

    .line 901
    :cond_37
    mul-int/lit8 p3, p3, 0x4

    .line 902
    const-wide/16 v3, 0x4

    mul-long/2addr p1, v3

    const-wide/32 v3, 0x180000

    rem-long/2addr p1, v3

    long-to-int p1, p1

    .line 903
    const/high16 p2, 0x180000

    sub-int/2addr p2, p1

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 904
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    add-int/2addr p5, v1

    invoke-static {v0, p1, p4, p5, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 905
    if-ge p2, p3, :cond_57

    .line 906
    iget-object p1, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    add-int/2addr p5, p2

    sub-int/2addr p3, p2

    invoke-static {p1, v2, p4, p5, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 908
    :cond_57
    return-void

    .line 886
    :cond_58
    :goto_58
    move p1, v2

    :goto_59
    if-ge p1, v0, :cond_62

    add-int p2, p5, p1

    aput-byte v2, p4, p2

    add-int/lit8 p1, p1, 0x1

    goto :goto_59

    .line 887
    :cond_62
    return-void
.end method

.method private refreshGainTargets()V
    .registers 6

    .line 606
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->inputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->inputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget v0, v0, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    if-lez v0, :cond_f

    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->inputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget v0, v0, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    goto :goto_12

    :cond_f
    const v0, 0xac44

    .line 607
    :goto_12
    iget v1, p0, Lradiant/KaraokeAudioProcessor;->coefRate:I

    if-eq v0, v1, :cond_38

    .line 608
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->coefRate:I

    .line 609
    int-to-float v0, v0

    const v1, 0x3cf5c28f    # 0.03f

    mul-float/2addr v1, v0

    float-to-double v1, v1

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    div-double/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v3, v1

    double-to-float v1, v3

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->gainCoef:F

    .line 610
    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr v1, v0

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->instStep:F

    .line 612
    :cond_38
    const/4 v0, 0x0

    invoke-static {v0}, Lradiant/KaraokeBridge;->getEffectiveGain(I)F

    move-result v0

    invoke-static {v0}, Lradiant/KaraokeAudioProcessor;->clamp01(F)F

    move-result v0

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    .line 613
    const/4 v0, 0x1

    invoke-static {v0}, Lradiant/KaraokeBridge;->getEffectiveGain(I)F

    move-result v1

    invoke-static {v1}, Lradiant/KaraokeAudioProcessor;->clamp01(F)F

    move-result v1

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    .line 614
    const/4 v1, 0x2

    invoke-static {v1}, Lradiant/KaraokeBridge;->getEffectiveGain(I)F

    move-result v1

    invoke-static {v1}, Lradiant/KaraokeAudioProcessor;->clamp01(F)F

    move-result v1

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    .line 615
    iget-boolean v1, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    if-nez v1, :cond_6b

    .line 616
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    .line 617
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smLead:F

    .line 618
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    .line 619
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 621
    :cond_6b
    return-void
.end method

.method private releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V
    .registers 4

    .line 287
    if-nez p1, :cond_3

    return-void

    .line 288
    :cond_3
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    invoke-virtual {v0, v1}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 289
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    invoke-virtual {v0, v1}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 290
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-virtual {v0, v1}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 291
    const/4 v0, 0x0

    iput-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    .line 292
    iput-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    .line 293
    iput-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 294
    return-void
.end method

.method private static sampleAt([BI)I
    .registers 3

    .line 321
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static smooth(FFF)F
    .registers 4

    .line 706
    cmpl-float v0, p0, p1

    if-nez v0, :cond_5

    return p0

    .line 707
    :cond_5
    sub-float v0, p1, p0

    mul-float/2addr v0, p2

    add-float/2addr p0, v0

    .line 708
    sub-float p2, p1, p0

    .line 709
    const v0, 0x38d1b717    # 1.0E-4f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_1a

    const v0, -0x472e48e9    # -1.0E-4f

    cmpl-float p2, p2, v0

    if-lez p2, :cond_1a

    return p1

    .line 710
    :cond_1a
    return p0
.end method

.method private waitForDispatchSlot()Z
    .registers 11

    .line 460
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    .line 461
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x708

    add-long/2addr v1, v3

    .line 462
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v3

    .line 463
    :goto_c
    :try_start_c
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v4}, Ljava/util/LinkedList;->size()I

    move-result v4

    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_1a

    move v5, v6

    goto :goto_1b

    :cond_1a
    move v5, v7

    :goto_1b
    add-int/2addr v4, v5

    const/4 v5, 0x2

    if-lt v4, v5, :cond_67

    iget v4, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v4, v0, :cond_67

    .line 464
    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v4

    if-eqz v4, :cond_67

    .line 465
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long v4, v1, v4

    .line 466
    const-wide/16 v8, 0x0

    cmp-long v6, v4, v8

    if-gtz v6, :cond_57

    .line 467
    const-string v0, "RLKaraokeAudio"

    iget-wide v1, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "NPU worker behind; hop at frame "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " plays dry"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    monitor-exit v3
    :try_end_56
    .catchall {:try_start_c .. :try_end_56} :catchall_75

    return v7

    .line 471
    :cond_57
    :try_start_57
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    const-wide/16 v8, 0x14

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Ljava/lang/Object;->wait(J)V
    :try_end_62
    .catch Ljava/lang/InterruptedException; {:try_start_57 .. :try_end_62} :catch_64
    .catchall {:try_start_57 .. :try_end_62} :catchall_75

    .line 474
    nop

    .line 475
    goto :goto_c

    .line 472
    :catch_64
    move-exception v0

    .line 473
    :try_start_65
    monitor-exit v3

    return v7

    .line 476
    :cond_67
    iget v1, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v1, v0, :cond_72

    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_72

    goto :goto_73

    :cond_72
    move v6, v7

    :goto_73
    monitor-exit v3

    return v6

    .line 477
    :catchall_75
    move-exception v0

    monitor-exit v3
    :try_end_77
    .catchall {:try_start_65 .. :try_end_77} :catchall_75

    throw v0
.end method

.method private wetSampleAt(Lradiant/KaraokeAudioProcessor$Hop;III)I
    .registers 9

    .line 715
    mul-int/lit8 p2, p2, 0x4

    add-int/2addr p2, p3

    .line 716
    iget-object p3, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    invoke-static {p3, p2}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result p3

    int-to-float p3, p3

    .line 717
    nop

    .line 718
    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    if-eqz v0, :cond_1c

    .line 719
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    iget-object p1, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-static {p1, p2}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr p1, p3

    mul-float/2addr v0, p1

    add-float/2addr v0, p3

    goto :goto_1d

    .line 718
    :cond_1c
    move v0, p3

    .line 721
    :goto_1d
    iget p1, p0, Lradiant/KaraokeAudioProcessor;->smLead:F

    iget p2, p0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    iget v1, p0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 722
    iget v2, p0, Lradiant/KaraokeAudioProcessor;->fadeInFramesDone:I

    const/16 v3, 0x52b

    if-ge v2, v3, :cond_3f

    .line 723
    iget v2, p0, Lradiant/KaraokeAudioProcessor;->fadeInFramesDone:I

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    const v3, 0x44a56000    # 1323.0f

    div-float/2addr v2, v3

    .line 724
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr p1, v3

    mul-float/2addr p1, v2

    add-float/2addr p1, v3

    .line 725
    sub-float/2addr p2, v3

    mul-float/2addr p2, v2

    add-float/2addr p2, v3

    .line 726
    sub-float/2addr v1, v3

    mul-float/2addr v2, v1

    add-float v1, v2, v3

    .line 728
    :cond_3f
    int-to-float p4, p4

    mul-float/2addr p4, p1

    sub-float p1, p2, p1

    mul-float/2addr p1, p3

    add-float/2addr p4, p1

    sub-float/2addr v1, p2

    mul-float/2addr v1, v0

    add-float/2addr p4, v1

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private workerLoop()V
    .registers 12

    .line 204
    nop

    :goto_1
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v1

    .line 205
    :goto_4
    :try_start_4
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_a2

    if-eqz v0, :cond_15

    .line 207
    :try_start_c
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_11} :catch_12
    .catchall {:try_start_c .. :try_end_11} :catchall_a2

    .line 210
    goto :goto_4

    .line 208
    :catch_12
    move-exception v0

    .line 209
    :try_start_13
    monitor-exit v1

    return-void

    .line 212
    :cond_15
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lradiant/KaraokeAudioProcessor$Hop;

    .line 213
    iput-object v2, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 214
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 215
    monitor-exit v1
    :try_end_26
    .catchall {:try_start_13 .. :try_end_26} :catchall_a2

    .line 216
    iget v0, v2, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iget v1, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    const/4 v3, 0x0

    if-eq v0, v1, :cond_3f

    .line 217
    invoke-direct {p0, v2}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 218
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v1

    .line 219
    :try_start_33
    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 220
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 221
    monitor-exit v1

    .line 222
    goto :goto_1

    .line 221
    :catchall_3c
    move-exception v0

    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_33 .. :try_end_3e} :catchall_3c

    throw v0

    .line 227
    :cond_3f
    :try_start_3f
    iget-object v4, v2, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    iget v6, v2, Lradiant/KaraokeAudioProcessor$Hop;->outStartInWindow:I

    iget v7, v2, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    iget-boolean v8, v2, Lradiant/KaraokeAudioProcessor$Hop;->needInst:Z

    iget-object v9, v2, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    iget-object v10, v2, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    const v5, 0xff000

    invoke-static/range {v4 .. v10}, Lradiant/KaraokeBridge;->separateStems([BIIIZ[B[B)I

    move-result v0
    :try_end_52
    .catchall {:try_start_3f .. :try_end_52} :catchall_53

    .line 233
    goto :goto_71

    .line 229
    :catchall_53
    move-exception v0

    .line 231
    const-string v1, "RLKaraokeAudio"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "separateStems threw: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    const/4 v0, 0x0

    .line 234
    :goto_71
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v4, v2, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    invoke-virtual {v1, v4}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 235
    iput-object v3, v2, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    .line 236
    invoke-direct {p0, v2, v0}, Lradiant/KaraokeAudioProcessor;->finishSeparatedHop(Lradiant/KaraokeAudioProcessor$Hop;I)V

    .line 238
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v4

    .line 239
    :try_start_80
    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 240
    iget v0, v2, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iget v1, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v0, v1, :cond_94

    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_94

    .line 241
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    goto :goto_97

    .line 243
    :cond_94
    invoke-direct {p0, v2}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 245
    :goto_97
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 246
    monitor-exit v4

    .line 247
    goto/16 :goto_1

    .line 246
    :catchall_9f
    move-exception v0

    monitor-exit v4
    :try_end_a1
    .catchall {:try_start_80 .. :try_end_a1} :catchall_9f

    throw v0

    .line 215
    :catchall_a2
    move-exception v0

    :try_start_a3
    monitor-exit v1
    :try_end_a4
    .catchall {:try_start_a3 .. :try_end_a4} :catchall_a2

    throw v0
.end method


# virtual methods
.method public onConfigure(Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)Landroidx/media3/common/audio/AudioProcessor$AudioFormat;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/audio/AudioProcessor$UnhandledAudioFormatException;
        }
    .end annotation

    .line 334
    if-eqz p1, :cond_4d

    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_8

    goto :goto_4d

    .line 337
    :cond_8
    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    invoke-static {v0}, Lradiant/KaraokeAudioProcessor;->isSupportedEncoding(I)Z

    move-result v0

    if-nez v0, :cond_13

    .line 338
    sget-object p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->NOT_SET:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    return-object p1

    .line 340
    :cond_13
    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    iget v2, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    iget v3, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onConfigure sr="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " ch="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " enc="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "RLKaraokeAudio"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    new-instance v0, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget p1, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-direct {v0, p1, v1, v1}, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;-><init>(III)V

    return-object v0

    .line 335
    :cond_4d
    :goto_4d
    sget-object p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->NOT_SET:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    return-object p1
.end method

.method public onFlush()V
    .registers 3

    .line 825
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->clearQueuesLocked()V

    .line 826
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 827
    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 828
    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 829
    const/16 v0, 0x52b

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->fadeInFramesDone:I

    .line 830
    return-void
.end method

.method public onQueueEndOfStream()V
    .registers 10

    .line 797
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    if-eqz v0, :cond_11

    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_11

    .line 798
    const/4 v0, 0x0

    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 799
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->drainWetToDryOnDisable(I)V

    .line 800
    return-void

    .line 802
    :cond_11
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    sub-long/2addr v0, v2

    .line 803
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_1d

    .line 804
    return-void

    .line 806
    :cond_1d
    const-wide/16 v2, 0x4

    mul-long/2addr v2, v0

    long-to-int v2, v2

    .line 807
    invoke-virtual {p0, v2}, Lradiant/KaraokeAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 808
    iget-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    if-eqz v2, :cond_3f

    .line 812
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v5, 0x5dc

    add-long v6, v2, v5

    .line 813
    const-wide/high16 v2, -0x8000000000000000L

    iput-wide v2, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    .line 814
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->dispatchTail()V

    .line 815
    long-to-int v5, v0

    const/4 v8, 0x1

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lradiant/KaraokeAudioProcessor;->emitFrames(Ljava/nio/ByteBuffer;IJZ)V

    .line 816
    goto :goto_4a

    .line 817
    :cond_3f
    move-object v3, p0

    iget-wide v5, v3, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    long-to-int v0, v0

    invoke-direct {p0, v4, v5, v6, v0}, Lradiant/KaraokeAudioProcessor;->emitDry(Ljava/nio/ByteBuffer;JI)V

    .line 818
    iget-wide v0, v3, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iput-wide v0, v3, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 820
    :goto_4a
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 821
    return-void
.end method

.method public onReset()V
    .registers 3

    .line 834
    invoke-virtual {p0}, Lradiant/KaraokeAudioProcessor;->onFlush()V

    .line 835
    const/4 v0, 0x0

    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 836
    const/4 v1, 0x0

    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    .line 837
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    .line 838
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    .line 839
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->clear()V

    .line 840
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->clear()V

    .line 841
    return-void
.end method

.method public queueInput(Ljava/nio/ByteBuffer;)V
    .registers 11

    .line 357
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 358
    const/4 v1, 0x0

    if-lez v0, :cond_c

    invoke-direct {p0, p1}, Lradiant/KaraokeAudioProcessor;->convertInputToPcm16(Ljava/nio/ByteBuffer;)I

    move-result p1

    goto :goto_d

    :cond_c
    move p1, v1

    .line 359
    :goto_d
    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v0

    .line 361
    if-nez v0, :cond_40

    .line 362
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    if-eqz v0, :cond_1d

    .line 363
    iput-boolean v1, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 364
    invoke-direct {p0, p1}, Lradiant/KaraokeAudioProcessor;->drainWetToDryOnDisable(I)V

    .line 365
    return-void

    .line 367
    :cond_1d
    if-lez p1, :cond_3f

    .line 368
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-direct {p0, v0, v1, p1}, Lradiant/KaraokeAudioProcessor;->appendToHistory([BII)V

    .line 369
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    div-int/lit8 v0, p1, 0x4

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 370
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iput-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 371
    invoke-virtual {p0, p1}, Lradiant/KaraokeAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 372
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-virtual {v0, v2, v1, p1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 373
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 375
    :cond_3f
    return-void

    .line 378
    :cond_40
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->ensureWorkerStarted()V

    .line 379
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    const/4 v2, 0x1

    if-nez v0, :cond_55

    .line 380
    iput-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 381
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->clearQueuesLocked()V

    .line 382
    iget-wide v3, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    iput-wide v3, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 383
    iput v1, p0, Lradiant/KaraokeAudioProcessor;->fadeInFramesDone:I

    .line 384
    iput-boolean v1, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    .line 387
    :cond_55
    if-lez p1, :cond_8d

    .line 388
    nop

    .line 389
    :goto_58
    if-ge v1, p1, :cond_8d

    .line 390
    iget-wide v3, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    const-wide/32 v5, 0x1a200

    add-long/2addr v3, v5

    .line 391
    iget-wide v5, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    sub-long v5, v3, v5

    .line 392
    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-lez v0, :cond_83

    .line 393
    const-wide/16 v7, 0x4

    mul-long/2addr v5, v7

    sub-int v0, p1, v1

    int-to-long v7, v0

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v0, v5

    .line 394
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-direct {p0, v5, v1, v0}, Lradiant/KaraokeAudioProcessor;->appendToHistory([BII)V

    .line 395
    iget-wide v5, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    div-int/lit8 v7, v0, 0x4

    int-to-long v7, v7

    add-long/2addr v5, v7

    iput-wide v5, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 396
    add-int/2addr v1, v0

    .line 398
    :cond_83
    iget-wide v5, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    cmp-long v0, v5, v3

    if-ltz v0, :cond_8c

    .line 399
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->dispatchHop()V

    .line 401
    :cond_8c
    goto :goto_58

    .line 404
    :cond_8d
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->primed:Z

    if-nez v0, :cond_a0

    .line 408
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    iget-wide v3, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    sub-long/2addr v0, v3

    const-wide/32 v3, 0x2c000

    cmp-long v0, v0, v3

    if-gez v0, :cond_9e

    .line 409
    return-void

    .line 411
    :cond_9e
    iput-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->primed:Z

    .line 414
    :cond_a0
    if-lez p1, :cond_bb

    .line 415
    div-int/lit8 v5, p1, 0x4

    .line 416
    invoke-virtual {p0, p1}, Lradiant/KaraokeAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 417
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x708

    add-long v6, v0, v2

    const/4 v8, 0x1

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lradiant/KaraokeAudioProcessor;->emitFrames(Ljava/nio/ByteBuffer;IJZ)V

    .line 418
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 420
    :cond_bb
    return-void
.end method
