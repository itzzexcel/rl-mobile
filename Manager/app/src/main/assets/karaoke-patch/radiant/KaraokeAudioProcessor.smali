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

.field private static final MAX_IN_FLIGHT:I = 0x3

.field private static final POOL_MAX_STEMS:I = 0x8

.field private static final POOL_MAX_WINDOWS:I = 0x4

.field private static final PRIME_HOPS:I = 0x2

.field private static final RING_BYTES:I = 0x180000

.field private static final RING_FRAMES:I = 0x60000

.field private static final TAG:Ljava/lang/String; = "RLKaraokeAudio"

.field private static final TOGGLE_XFADE_FRAMES:I = 0x52b

.field private static final WET_RAMP_SEC:F = 0.05f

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

.field private fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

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

.field private wetMix:F

.field private wetStep:F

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

    .line 184
    invoke-direct {p0}, Landroidx/media3/common/audio/BaseAudioProcessor;-><init>()V

    .line 135
    new-instance v0, Lradiant/KaraokeAudioProcessor$BufferPool;

    const v1, 0xff000

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lradiant/KaraokeAudioProcessor$BufferPool;-><init>(II)V

    iput-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    .line 136
    new-instance v0, Lradiant/KaraokeAudioProcessor$BufferPool;

    const v1, 0x58800

    const/16 v2, 0x8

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
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 168
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 171
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    .line 172
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smLead:F

    .line 173
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    .line 174
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 176
    const/4 v1, 0x0

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    .line 178
    iput v1, p0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 179
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->gainCoef:F

    .line 180
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->instStep:F

    .line 181
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->wetStep:F

    .line 182
    iput v2, p0, Lradiant/KaraokeAudioProcessor;->coefRate:I

    .line 541
    const-wide v2, 0x7fffffffffffffffL

    iput-wide v2, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 680
    iput v1, p0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    .line 681
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    .line 682
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    .line 186
    return-void
.end method

.method private appendToHistory([BII)V
    .registers 10

    .line 917
    if-gtz p3, :cond_3

    return-void

    .line 918
    :cond_3
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    const/high16 v1, 0x180000

    if-nez v0, :cond_d

    .line 919
    new-array v0, v1, [B

    iput-object v0, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    .line 921
    :cond_d
    nop

    .line 922
    nop

    .line 923
    if-lt p3, v1, :cond_15

    .line 924
    sub-int/2addr p3, v1

    add-int/2addr p3, p2

    .line 925
    move v0, v1

    goto :goto_17

    .line 923
    :cond_15
    move v0, p3

    move p3, p2

    .line 927
    :goto_17
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    const-wide/16 v4, 0x4

    mul-long/2addr v2, v4

    sub-int p2, p3, p2

    int-to-long v4, p2

    add-long/2addr v2, v4

    .line 928
    const-wide/32 v4, 0x180000

    rem-long/2addr v2, v4

    long-to-int p2, v2

    .line 929
    sub-int/2addr v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 930
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    invoke-static {p1, p3, v2, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 931
    if-ge v1, v0, :cond_39

    .line 932
    add-int/2addr p3, v1

    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    const/4 v2, 0x0

    sub-int/2addr v0, v1

    invoke-static {p1, p3, p2, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 934
    :cond_39
    return-void
.end method

.method private static blendStereoSample([BI[BIFF[BI)V
    .registers 11

    .line 320
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    .line 321
    aget-byte v1, p2, p3

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, p3, 0x1

    aget-byte v2, p2, v2

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    .line 322
    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v2

    .line 323
    add-int/lit8 p1, p3, 0x2

    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    add-int/lit8 p3, p3, 0x3

    aget-byte p2, p2, p3

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    .line 324
    int-to-float p2, v0

    mul-float/2addr p2, p4

    int-to-float p3, v1

    mul-float/2addr p3, p5

    add-float/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 325
    int-to-float p0, p0

    mul-float/2addr p0, p4

    int-to-float p1, p1

    mul-float/2addr p1, p5

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 326
    invoke-static {p6, p7, p2}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 327
    add-int/lit8 p7, p7, 0x2

    invoke-static {p6, p7, p0}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 328
    return-void
.end method

.method private chunkCovering(JJ)Lradiant/KaraokeAudioProcessor$Hop;
    .registers 15

    .line 544
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 545
    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    .line 546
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

    .line 547
    return-object v0

    .line 549
    :cond_1a
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 550
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 552
    :cond_1f
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    .line 553
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v2

    .line 555
    :goto_24
    :try_start_24
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_49

    .line 556
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lradiant/KaraokeAudioProcessor$Hop;

    .line 557
    iget v4, v3, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    if-ne v4, v0, :cond_40

    invoke-virtual {v3}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v4

    cmp-long v4, v4, p1

    if-gtz v4, :cond_49

    .line 558
    :cond_40
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v4}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    .line 559
    invoke-direct {p0, v3}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 560
    goto :goto_24

    .line 564
    :cond_49
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lradiant/KaraokeAudioProcessor$Hop;

    .line 565
    if-eqz v3, :cond_67

    iget-wide v4, v3, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v4, v4, p1

    if-gtz v4, :cond_67

    .line 566
    iget-object p1, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    .line 567
    iget-object p1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 568
    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 569
    monitor-exit v2

    return-object v3

    .line 571
    :cond_67
    if-eqz v3, :cond_6c

    iget-wide v3, v3, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    goto :goto_71

    :cond_6c
    const-wide v3, 0x7fffffffffffffffL

    .line 572
    :goto_71
    nop

    .line 573
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    if-eqz v5, :cond_a3

    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    iget v5, v5, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    if-ne v5, v0, :cond_a3

    .line 574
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

    .line 575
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

    .line 577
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

    .line 578
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lradiant/KaraokeAudioProcessor$Hop;

    .line 579
    iget v8, v7, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    if-eq v8, v0, :cond_bb

    goto :goto_aa

    .line 580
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

    .line 581
    :cond_cb
    iget-wide v8, v7, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v8, v8, p1

    if-lez v8, :cond_d7

    iget-wide v7, v7, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    .line 582
    :cond_d7
    :goto_d7
    goto :goto_aa

    .line 583
    :cond_d8
    if-nez v5, :cond_de

    .line 584
    iput-wide v3, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 585
    monitor-exit v2

    return-object v1

    .line 587
    :cond_de
    const-wide/16 v6, 0x0

    cmp-long v6, p3, v6

    if-gtz v6, :cond_f0

    .line 589
    invoke-virtual {v5}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide p1

    invoke-static {p1, p2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 590
    monitor-exit v2

    return-object v1

    .line 592
    :cond_f0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 593
    iget-wide v8, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    cmp-long v8, p1, v8

    if-ltz v8, :cond_122

    cmp-long v8, v6, p3

    if-gez v8, :cond_122

    iget v8, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v8, v0, :cond_122

    .line 594
    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v8
    :try_end_106
    .catchall {:try_start_24 .. :try_end_106} :catchall_158

    if-nez v8, :cond_109

    goto :goto_122

    .line 603
    :cond_109
    :try_start_109
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    const-wide/16 v8, 0x14

    sub-long v6, p3, v6

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Ljava/lang/Object;->wait(J)V
    :try_end_116
    .catch Ljava/lang/InterruptedException; {:try_start_109 .. :try_end_116} :catch_119
    .catchall {:try_start_109 .. :try_end_116} :catchall_158

    .line 607
    nop

    .line 608
    goto/16 :goto_24

    .line 604
    :catch_119
    move-exception p1

    .line 605
    :try_start_11a
    invoke-virtual {v5}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide p1

    iput-wide p1, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 606
    monitor-exit v2

    return-object v1

    .line 595
    :cond_122
    :goto_122
    cmp-long p1, v6, p3

    if-ltz p1, :cond_14c

    .line 596
    invoke-virtual {v5}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide p1

    iput-wide p1, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    .line 597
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

    .line 599
    :cond_14c
    invoke-virtual {v5}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide p1

    invoke-static {p1, p2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 600
    monitor-exit v2

    return-object v1

    .line 609
    :catchall_158
    move-exception p1

    monitor-exit v2
    :try_end_15a
    .catchall {:try_start_11a .. :try_end_15a} :catchall_158

    throw p1
.end method

.method private static clamp01(F)F
    .registers 3

    .line 685
    cmpl-float v0, p0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 686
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

    .line 894
    const/4 v0, 0x0

    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->primed:Z

    .line 895
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    .line 896
    const/4 v0, 0x0

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    .line 897
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 898
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 899
    const/4 v1, 0x0

    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 900
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 901
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 902
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 903
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 904
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v0

    .line 905
    :try_start_1e
    iget v1, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    .line 906
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lradiant/KaraokeAudioProcessor$Hop;

    invoke-direct {p0, v2}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    goto :goto_2a

    .line 907
    :cond_3a
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_40
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_50

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lradiant/KaraokeAudioProcessor$Hop;

    invoke-direct {p0, v2}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    goto :goto_40

    .line 908
    :cond_50
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 909
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 910
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 911
    monitor-exit v0

    .line 912
    return-void

    .line 911
    :catchall_61
    move-exception v1

    monitor-exit v0
    :try_end_63
    .catchall {:try_start_1e .. :try_end_63} :catchall_61

    throw v1
.end method

.method private convertInputToPcm16(Ljava/nio/ByteBuffer;)I
    .registers 12

    .line 967
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 968
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->inputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget v1, v1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    .line 969
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v1, v2, :cond_17

    .line 970
    and-int/lit8 v0, v0, -0x4

    .line 971
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->ensureScratchCapacity(I)V

    .line 972
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-virtual {p1, v1, v3, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 973
    return v0

    .line 976
    :cond_17
    const/16 v2, 0x15

    if-eq v1, v2, :cond_127

    const/high16 v2, 0x20000000

    if-ne v1, v2, :cond_21

    goto/16 :goto_127

    .line 1003
    :cond_21
    const/16 v2, 0x16

    const/4 v4, 0x4

    if-eq v1, v2, :cond_98

    const/high16 v2, 0x30000000

    if-ne v1, v2, :cond_2c

    goto/16 :goto_98

    .line 1030
    :cond_2c
    if-ne v1, v4, :cond_8d

    .line 1031
    div-int/lit8 v0, v0, 0x8

    .line 1032
    mul-int/lit8 v1, v0, 0x4

    .line 1033
    invoke-direct {p0, v1}, Lradiant/KaraokeAudioProcessor;->ensureScratchCapacity(I)V

    .line 1034
    nop

    .line 1035
    move v2, v3

    :goto_37
    if-ge v3, v0, :cond_8c

    .line 1036
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v4

    .line 1037
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v5

    .line 1038
    const v6, 0x46fffe00    # 32767.0f

    mul-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 1039
    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 1040
    const/16 v6, 0x7fff

    const/16 v7, -0x8000

    if-ge v4, v7, :cond_56

    move v4, v7

    goto :goto_59

    :cond_56
    if-le v4, v6, :cond_59

    move v4, v6

    .line 1041
    :cond_59
    :goto_59
    if-ge v5, v7, :cond_5d

    move v5, v7

    goto :goto_60

    :cond_5d
    if-le v5, v6, :cond_60

    move v5, v6

    .line 1042
    :cond_60
    :goto_60
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v2, 0x1

    and-int/lit16 v8, v4, 0xff

    int-to-byte v8, v8

    aput-byte v8, v6, v2

    .line 1043
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    shr-int/lit8 v4, v4, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v2, v7

    .line 1044
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v4, v6, 0x1

    and-int/lit16 v7, v5, 0xff

    int-to-byte v7, v7

    aput-byte v7, v2, v6

    .line 1045
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v4, 0x1

    shr-int/lit8 v5, v5, 0x8

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    .line 1035
    add-int/lit8 v3, v3, 0x1

    move v2, v6

    goto :goto_37

    .line 1047
    :cond_8c
    return v1

    .line 1050
    :cond_8d
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 1051
    return v3

    .line 1004
    :cond_98
    :goto_98
    div-int/lit8 v0, v0, 0x8

    .line 1005
    mul-int/lit8 v1, v0, 0x4

    .line 1006
    invoke-direct {p0, v1}, Lradiant/KaraokeAudioProcessor;->ensureScratchCapacity(I)V

    .line 1007
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    .line 1008
    nop

    .line 1009
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v5

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v5, v6, :cond_e6

    .line 1010
    move v4, v3

    :goto_ad
    if-ge v3, v0, :cond_11d

    .line 1011
    mul-int/lit8 v5, v3, 0x8

    add-int/2addr v5, v2

    .line 1012
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v4, 0x1

    add-int/lit8 v8, v5, 0x2

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v6, v4

    .line 1013
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v8, v5, 0x3

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v7

    .line 1014
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v6, 0x1

    add-int/lit8 v8, v5, 0x6

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v6

    .line 1015
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v5, v5, 0x7

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    aput-byte v5, v4, v7

    .line 1010
    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_ad

    .line 1018
    :cond_e6
    move v5, v3

    :goto_e7
    if-ge v3, v0, :cond_11d

    .line 1019
    mul-int/lit8 v6, v3, 0x8

    add-int/2addr v6, v2

    .line 1020
    iget-object v7, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v8, v5, 0x1

    add-int/lit8 v9, v6, 0x1

    invoke-virtual {p1, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    aput-byte v9, v7, v5

    .line 1021
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v8, 0x1

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    aput-byte v9, v5, v8

    .line 1022
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v8, v7, 0x1

    add-int/lit8 v9, v6, 0x5

    invoke-virtual {p1, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    aput-byte v9, v5, v7

    .line 1023
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v8, 0x1

    add-int/2addr v6, v4

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v6

    aput-byte v6, v5, v8

    .line 1018
    add-int/lit8 v3, v3, 0x1

    move v5, v7

    goto :goto_e7

    .line 1026
    :cond_11d
    mul-int/lit8 v0, v0, 0x8

    add-int/2addr v2, v0

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 1027
    return v1

    .line 977
    :cond_127
    :goto_127
    div-int/lit8 v0, v0, 0x6

    .line 978
    mul-int/lit8 v1, v0, 0x4

    .line 979
    invoke-direct {p0, v1}, Lradiant/KaraokeAudioProcessor;->ensureScratchCapacity(I)V

    .line 980
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    .line 981
    nop

    .line 982
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v4

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v4, v5, :cond_175

    .line 983
    move v4, v3

    :goto_13c
    if-ge v3, v0, :cond_1ad

    .line 984
    mul-int/lit8 v5, v3, 0x6

    add-int/2addr v5, v2

    .line 985
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v4, 0x1

    add-int/lit8 v8, v5, 0x1

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v6, v4

    .line 986
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v8, v5, 0x2

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v7

    .line 987
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v6, 0x1

    add-int/lit8 v8, v5, 0x4

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v6

    .line 988
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v5, v5, 0x5

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    aput-byte v5, v4, v7

    .line 983
    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_13c

    .line 991
    :cond_175
    move v4, v3

    :goto_176
    if-ge v3, v0, :cond_1ad

    .line 992
    mul-int/lit8 v5, v3, 0x6

    add-int/2addr v5, v2

    .line 993
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v4, 0x1

    add-int/lit8 v8, v5, 0x1

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v6, v4

    .line 994
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v7

    .line 995
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v6, 0x1

    add-int/lit8 v8, v5, 0x4

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v6

    .line 996
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v5, v5, 0x3

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    aput-byte v5, v4, v7

    .line 991
    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_176

    .line 999
    :cond_1ad
    mul-int/lit8 v0, v0, 0x6

    add-int/2addr v2, v0

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 1000
    return v1
.end method

.method private static crossfadeInPlace([B[BI)V
    .registers 14

    .line 307
    const/4 v0, 0x0

    :goto_1
    if-ge v0, p2, :cond_1b

    .line 308
    int-to-float v1, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    int-to-float v2, p2

    div-float v8, v1, v2

    .line 309
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v7, v1, v8

    .line 310
    mul-int/lit8 v4, v0, 0x4

    .line 311
    move v6, v4

    move-object v9, p1

    move v10, v4

    move-object v3, p0

    move-object v5, p1

    invoke-static/range {v3 .. v10}, Lradiant/KaraokeAudioProcessor;->blendStereoSample([BI[BIFF[BI)V

    .line 307
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 313
    :cond_1b
    return-void
.end method

.method private dispatchHop()V
    .registers 13

    .line 433
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 434
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    const-wide/32 v4, 0x16000

    add-long/2addr v0, v4

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 435
    invoke-direct {p0, v2, v3}, Lradiant/KaraokeAudioProcessor;->hasDispatchSlot(J)Z

    move-result v0

    if-nez v0, :cond_11

    .line 436
    return-void

    .line 438
    :cond_11
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v8

    .line 439
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    const-wide/32 v4, 0x3fc00

    sub-long v5, v0, v4

    const v7, 0x3fc00

    const/4 v9, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 440
    move-object v11, v4

    invoke-static {}, Lradiant/KaraokeBridge;->needsInstPass()Z

    move-result v7

    .line 441
    new-instance v0, Lradiant/KaraokeAudioProcessor$Hop;

    iget v1, v11, Lradiant/KaraokeAudioProcessor;->generation:I

    iget-object v4, v11, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    .line 442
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

    .line 443
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->enqueueHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 444
    return-void
.end method

.method private dispatchTail()V
    .registers 13

    .line 448
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 449
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    sub-long/2addr v0, v2

    .line 450
    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-gtz v4, :cond_c

    .line 451
    return-void

    .line 453
    :cond_c
    const-wide/32 v4, 0x1a200

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v4, v0

    .line 454
    int-to-long v0, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 455
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v8

    .line 456
    nop

    .line 457
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    move-object v9, v8

    const v8, 0x3bc00

    int-to-long v5, v8

    sub-long v6, v0, v5

    const/4 v10, 0x0

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 458
    move-object v11, v5

    const v0, 0xff000

    const/4 v1, 0x0

    const v5, 0xef000

    invoke-static {v9, v5, v0, v1}, Ljava/util/Arrays;->fill([BIIB)V

    .line 459
    sub-int v6, v8, v4

    .line 460
    invoke-static {}, Lradiant/KaraokeBridge;->needsInstPass()Z

    move-result v7

    .line 461
    const v0, 0x16200

    if-gt v4, v0, :cond_4a

    iget-object v1, v11, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v1}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v1

    goto :goto_4e

    :cond_4a
    mul-int/lit8 v1, v4, 0x4

    new-array v1, v1, [B

    .line 462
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

    .line 463
    new-instance v0, Lradiant/KaraokeAudioProcessor$Hop;

    move-object v8, v9

    move-object v9, v1

    iget v1, v11, Lradiant/KaraokeAudioProcessor;->generation:I

    move v5, v4

    invoke-direct/range {v0 .. v10}, Lradiant/KaraokeAudioProcessor$Hop;-><init>(IJIIIZ[B[B[B)V

    .line 465
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->enqueueHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 466
    return-void
.end method

.method private drainWetToDryOnDisable(I)V
    .registers 21

    .line 784
    move-object/from16 v1, p0

    iget-wide v7, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 785
    iget v0, v1, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 786
    nop

    .line 787
    iget-object v2, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    const/4 v3, 0x0

    if-eqz v2, :cond_2a

    iget-object v2, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    iget-object v2, v2, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    if-eqz v2, :cond_2a

    iget-object v2, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    iget-wide v4, v2, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v2, v7, v4

    if-ltz v2, :cond_2a

    iget-object v2, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    invoke-virtual {v2}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v4

    cmp-long v2, v7, v4

    if-gez v2, :cond_2a

    .line 788
    iget-object v2, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 789
    iput-object v3, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    move-object v9, v2

    goto :goto_60

    .line 791
    :cond_2a
    iget-object v2, v1, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v2

    .line 792
    :try_start_2d
    iget-object v4, v1, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v4}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_33
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5e

    .line 793
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lradiant/KaraokeAudioProcessor$Hop;

    .line 794
    iget v6, v5, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iget v9, v1, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v6, v9, :cond_5d

    iget-object v6, v5, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    if-eqz v6, :cond_5d

    iget-wide v9, v5, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v6, v7, v9

    if-ltz v6, :cond_5d

    invoke-virtual {v5}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v9

    cmp-long v6, v7, v9

    if-gez v6, :cond_5d

    .line 795
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    .line 796
    nop

    .line 797
    move-object v3, v5

    goto :goto_5e

    .line 799
    :cond_5d
    goto :goto_33

    .line 800
    :cond_5e
    :goto_5e
    monitor-exit v2
    :try_end_5f
    .catchall {:try_start_2d .. :try_end_5f} :catchall_13a

    move-object v9, v3

    .line 802
    :goto_60
    invoke-direct {v1}, Lradiant/KaraokeAudioProcessor;->clearQueuesLocked()V

    .line 804
    iget-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iget-wide v4, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    sub-long/2addr v2, v4

    .line 805
    div-int/lit8 v10, p1, 0x4

    .line 806
    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    int-to-long v13, v10

    add-long/2addr v11, v13

    .line 807
    cmp-long v6, v11, v4

    if-gtz v6, :cond_7e

    .line 808
    iget-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iput-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 809
    invoke-direct {v1, v9}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 810
    return-void

    .line 812
    :cond_7e
    const-wide/16 v15, 0x4

    mul-long v4, v11, v15

    long-to-int v4, v4

    .line 813
    iget-object v5, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    if-eqz v5, :cond_8c

    iget-object v5, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    array-length v5, v5

    if-ge v5, v4, :cond_90

    .line 814
    :cond_8c
    new-array v5, v4, [B

    iput-object v5, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    .line 817
    :cond_90
    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    mul-long/2addr v2, v15

    long-to-int v15, v2

    .line 818
    iget-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    move v5, v4

    div-int/lit8 v4, v15, 0x4

    move v6, v5

    iget-object v5, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    move/from16 v16, v6

    const/4 v6, 0x0

    move/from16 v17, v0

    move/from16 v0, v16

    invoke-direct/range {v1 .. v6}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 819
    const/4 v2, 0x0

    const/4 v3, 0x4

    if-lez p1, :cond_c0

    .line 820
    iget-object v4, v1, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    iget-object v5, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    mul-int/2addr v10, v3

    invoke-static {v4, v2, v5, v15, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 821
    iget-object v4, v1, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-direct {v1, v4, v2, v10}, Lradiant/KaraokeAudioProcessor;->appendToHistory([BII)V

    .line 822
    iget-wide v4, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    add-long/2addr v4, v13

    iput-wide v4, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 825
    :cond_c0
    if-eqz v9, :cond_11e

    const/4 v4, 0x0

    cmpl-float v4, v17, v4

    if-lez v4, :cond_11e

    .line 826
    iget-wide v4, v9, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    sub-long/2addr v7, v4

    long-to-int v7, v7

    .line 827
    iget v4, v9, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    sub-int/2addr v4, v7

    int-to-long v4, v4

    .line 828
    invoke-static {v4, v5, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    .line 827
    const-wide/16 v10, 0x52b

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v8, v4

    .line 829
    move v10, v2

    :goto_db
    if-ge v10, v8, :cond_118

    .line 830
    int-to-float v4, v10

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    int-to-float v5, v8

    div-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v4

    mul-float v6, v17, v5

    .line 831
    mul-int/lit8 v11, v10, 0x4

    .line 832
    move v4, v2

    :goto_eb
    if-ge v4, v3, :cond_10d

    .line 833
    iget-object v5, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    add-int v12, v11, v4

    invoke-static {v5, v12}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v5

    .line 834
    iget-object v13, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    move v14, v3

    add-int v3, v7, v10

    move-object/from16 v18, v9

    move v9, v2

    move-object/from16 v2, v18

    invoke-direct/range {v1 .. v6}, Lradiant/KaraokeAudioProcessor;->wetSampleAt(Lradiant/KaraokeAudioProcessor$Hop;IIIF)I

    move-result v3

    invoke-static {v13, v12, v3}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 832
    add-int/lit8 v4, v4, 0x2

    move v3, v9

    move-object v9, v2

    move v2, v3

    move v3, v14

    goto :goto_eb

    .line 829
    :cond_10d
    move-object v14, v9

    move v9, v2

    move-object v2, v14

    move v14, v3

    add-int/lit8 v10, v10, 0x1

    move v3, v9

    move-object v9, v2

    move v2, v3

    move v3, v14

    goto :goto_db

    :cond_118
    move-object/from16 v18, v9

    move v9, v2

    move-object/from16 v2, v18

    goto :goto_123

    .line 825
    :cond_11e
    move-object/from16 v18, v9

    move v9, v2

    move-object/from16 v2, v18

    .line 838
    :goto_123
    invoke-direct {v1, v2}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 840
    iget-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iput-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 841
    invoke-virtual {v1, v0}, Lradiant/KaraokeAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 842
    iget-object v3, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    invoke-virtual {v2, v3, v9, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 843
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 844
    return-void

    .line 800
    :catchall_13a
    move-exception v0

    :try_start_13b
    monitor-exit v2
    :try_end_13c
    .catchall {:try_start_13b .. :try_end_13c} :catchall_13a

    throw v0
.end method

.method private emitDry(Ljava/nio/ByteBuffer;JI)V
    .registers 28

    .line 620
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move/from16 v7, p4

    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    const/4 v8, 0x0

    if-eqz v1, :cond_fe

    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    iget-object v1, v1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    if-eqz v1, :cond_fe

    iget v1, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    cmpl-float v1, v1, v8

    if-lez v1, :cond_fe

    .line 621
    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    invoke-virtual {v1}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v1

    .line 622
    iget-object v3, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    iget-wide v3, v3, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    iget-object v5, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    iget v5, v5, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    int-to-long v9, v5

    add-long/2addr v9, v3

    .line 623
    cmp-long v3, p2, v1

    if-ltz v3, :cond_f6

    cmp-long v3, p2, v9

    if-gez v3, :cond_f6

    .line 624
    int-to-long v3, v7

    sub-long v12, v9, p2

    invoke-static {v3, v4, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    .line 625
    iget-object v4, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    iget-wide v4, v4, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    sub-long v4, p2, v4

    long-to-int v12, v4

    .line 626
    sub-long v1, v9, v1

    long-to-int v1, v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    div-float v13, v2, v1

    .line 627
    mul-int/lit8 v14, v3, 0x4

    .line 628
    invoke-direct {v0, v14}, Lradiant/KaraokeAudioProcessor;->ensureMixScratchCapacity(I)V

    .line 629
    iget-object v4, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 v5, 0x0

    move-wide/from16 v1, p2

    invoke-direct/range {v0 .. v5}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 630
    move v15, v3

    iget v1, v0, Lradiant/KaraokeAudioProcessor;->gainCoef:F

    .line 631
    const/4 v2, 0x0

    move v3, v2

    :goto_5d
    if-ge v3, v15, :cond_cb

    .line 632
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    .line 633
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    .line 634
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 635
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    sub-float/2addr v4, v13

    invoke-static {v8, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 636
    mul-int/lit8 v16, v3, 0x4

    .line 637
    move v4, v3

    move v3, v2

    :goto_8a
    const/4 v5, 0x4

    if-ge v3, v5, :cond_bd

    .line 638
    iget-object v5, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    add-int v11, v16, v3

    invoke-static {v5, v11}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v5

    .line 639
    move/from16 v17, v8

    iget-object v8, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    move/from16 v18, v1

    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    move/from16 v19, v2

    add-int v2, v12, v4

    move/from16 v20, v4

    move v4, v5

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 640
    move-wide/from16 v21, v9

    move/from16 v9, v19

    invoke-direct/range {v0 .. v5}, Lradiant/KaraokeAudioProcessor;->wetSampleAt(Lradiant/KaraokeAudioProcessor$Hop;IIIF)I

    move-result v1

    .line 639
    invoke-static {v8, v11, v1}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 637
    add-int/lit8 v3, v3, 0x2

    move v2, v9

    move/from16 v8, v17

    move/from16 v1, v18

    move/from16 v4, v20

    move-wide/from16 v9, v21

    goto :goto_8a

    .line 631
    :cond_bd
    move/from16 v18, v1

    move/from16 v20, v4

    move/from16 v17, v8

    move-wide/from16 v21, v9

    move v9, v2

    add-int/lit8 v3, v20, 0x1

    move-wide/from16 v9, v21

    goto :goto_5d

    .line 643
    :cond_cb
    move/from16 v17, v8

    move-wide/from16 v21, v9

    move v9, v2

    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    invoke-virtual {v6, v1, v9, v14}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 644
    int-to-long v1, v15

    add-long v1, p2, v1

    cmp-long v3, v1, v21

    if-gez v3, :cond_e2

    iget v3, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    cmpg-float v3, v3, v17

    if-gtz v3, :cond_ee

    .line 645
    :cond_e2
    move/from16 v3, v17

    iput v3, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 646
    iget-object v3, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    invoke-direct {v0, v3}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 647
    const/4 v3, 0x0

    iput-object v3, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 649
    :cond_ee
    if-ge v15, v7, :cond_f5

    .line 650
    sub-int v3, v7, v15

    invoke-direct {v0, v6, v1, v2, v3}, Lradiant/KaraokeAudioProcessor;->emitPureDry(Ljava/nio/ByteBuffer;JI)V

    .line 652
    :cond_f5
    return-void

    .line 654
    :cond_f6
    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    invoke-direct {v0, v1}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 655
    const/4 v3, 0x0

    iput-object v3, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 657
    :cond_fe
    const/4 v3, 0x0

    iput v3, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 658
    invoke-direct/range {p0 .. p4}, Lradiant/KaraokeAudioProcessor;->emitPureDry(Ljava/nio/ByteBuffer;JI)V

    .line 659
    return-void
.end method

.method private emitFrames(Ljava/nio/ByteBuffer;IJZ)V
    .registers 14

    .line 497
    if-eqz p5, :cond_5

    .line 498
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->refreshGainTargets()V

    .line 500
    :cond_5
    nop

    .line 501
    :goto_6
    if-lez p2, :cond_81

    .line 502
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 503
    invoke-direct {p0, v2, v3, p3, p4}, Lradiant/KaraokeAudioProcessor;->chunkCovering(JJ)Lradiant/KaraokeAudioProcessor$Hop;

    move-result-object v4

    .line 505
    if-nez v4, :cond_25

    .line 506
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 507
    int-to-long v4, p2

    const-wide/16 v6, 0x1

    sub-long/2addr v0, v2

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p5, v0

    .line 508
    invoke-direct {p0, p1, v2, v3, p5}, Lradiant/KaraokeAudioProcessor;->emitDry(Ljava/nio/ByteBuffer;JI)V

    .line 509
    move-object v0, p0

    move-object v1, p1

    goto :goto_78

    .line 510
    :cond_25
    iget-wide v0, v4, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    sub-long v0, v2, v0

    long-to-int v5, v0

    .line 511
    iget p5, v4, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    sub-int/2addr p5, v5

    invoke-static {p5, p2}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 512
    iget-object p5, v4, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    const/4 v7, 0x0

    if-nez p5, :cond_3c

    .line 513
    invoke-direct {p0, p1, v2, v3, v6}, Lradiant/KaraokeAudioProcessor;->emitDry(Ljava/nio/ByteBuffer;JI)V

    move-object v0, p0

    move-object v1, p1

    goto :goto_4c

    .line 515
    :cond_3c
    iget-object p5, p0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    if-eqz p5, :cond_47

    .line 516
    iget-object p5, p0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    invoke-direct {p0, p5}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 517
    iput-object v7, p0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 519
    :cond_47
    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lradiant/KaraokeAudioProcessor;->emitMixed(Ljava/nio/ByteBuffer;JLradiant/KaraokeAudioProcessor$Hop;II)V

    .line 521
    :goto_4c
    add-int/2addr v5, v6

    iget p1, v4, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    if-lt v5, p1, :cond_77

    .line 522
    iget-object p1, v0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    if-ne p1, v4, :cond_57

    .line 523
    iput-object v7, v0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 525
    :cond_57
    iget-object p1, v4, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    if-eqz p1, :cond_74

    iget p1, v4, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    iget p5, v4, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    if-le p1, p5, :cond_74

    iget p1, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    const/4 p5, 0x0

    cmpl-float p1, p1, p5

    if-lez p1, :cond_74

    .line 526
    iget-object p1, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    if-eqz p1, :cond_71

    .line 527
    iget-object p1, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    invoke-direct {p0, p1}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 529
    :cond_71
    iput-object v4, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    goto :goto_77

    .line 531
    :cond_74
    invoke-direct {p0, v4}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 535
    :cond_77
    :goto_77
    move p5, v6

    :goto_78
    iget-wide v2, v0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    int-to-long v4, p5

    add-long/2addr v2, v4

    iput-wide v2, v0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 536
    sub-int/2addr p2, p5

    .line 537
    move-object p1, v1

    goto :goto_6

    .line 538
    :cond_81
    move-object v0, p0

    return-void
.end method

.method private emitMixed(Ljava/nio/ByteBuffer;JLradiant/KaraokeAudioProcessor$Hop;II)V
    .registers 26

    .line 698
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-object/from16 v1, p4

    move/from16 v3, p6

    mul-int/lit8 v7, v3, 0x4

    .line 699
    invoke-direct {v0, v7}, Lradiant/KaraokeAudioProcessor;->ensureMixScratchCapacity(I)V

    .line 700
    iget-object v8, v1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    .line 701
    iget-object v9, v1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 702
    const/4 v10, 0x4

    mul-int/lit8 v11, p5, 0x4

    .line 703
    if-eqz v9, :cond_19

    const/4 v1, 0x1

    move v13, v1

    goto :goto_1a

    :cond_19
    const/4 v13, 0x0

    .line 705
    :goto_1a
    iget v1, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    const/high16 v14, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v14

    const/4 v15, 0x0

    if-ltz v1, :cond_75

    invoke-direct {v0}, Lradiant/KaraokeAudioProcessor;->gainsSettled()Z

    move-result v1

    if-eqz v1, :cond_75

    if-eqz v13, :cond_39

    iget v1, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    cmpl-float v1, v1, v14

    if-gez v1, :cond_39

    iget v1, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    iget v2, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_75

    .line 707
    :cond_39
    if-nez v13, :cond_3d

    iput v15, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    .line 708
    :cond_3d
    iget v1, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    iget v2, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 709
    cmpl-float v5, v1, v14

    if-nez v5, :cond_55

    cmpl-float v5, v2, v14

    if-nez v5, :cond_55

    cmpl-float v5, v4, v14

    if-nez v5, :cond_55

    .line 710
    move-wide/from16 v1, p2

    invoke-direct {v0, v6, v1, v2, v3}, Lradiant/KaraokeAudioProcessor;->emitPureDry(Ljava/nio/ByteBuffer;JI)V

    .line 711
    return-void

    .line 713
    :cond_55
    cmpl-float v1, v1, v15

    if-nez v1, :cond_65

    cmpl-float v5, v2, v14

    if-nez v5, :cond_65

    cmpl-float v5, v4, v14

    if-nez v5, :cond_65

    .line 714
    invoke-virtual {v6, v8, v11, v7}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 715
    return-void

    .line 717
    :cond_65
    if-eqz v13, :cond_75

    if-nez v1, :cond_75

    cmpl-float v1, v2, v15

    if-nez v1, :cond_75

    cmpl-float v1, v4, v14

    if-nez v1, :cond_75

    .line 718
    invoke-virtual {v6, v9, v11, v7}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 719
    return-void

    .line 723
    :cond_75
    iget-object v4, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 v5, 0x0

    move-wide/from16 v1, p2

    invoke-direct/range {v0 .. v5}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 724
    iget v1, v0, Lradiant/KaraokeAudioProcessor;->gainCoef:F

    .line 725
    const/4 v2, 0x0

    :goto_80
    if-ge v2, v3, :cond_139

    .line 726
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    .line 727
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    .line 728
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 729
    if-eqz v13, :cond_b4

    .line 730
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    cmpg-float v4, v4, v14

    if-gez v4, :cond_b6

    .line 731
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->instStep:F

    add-float/2addr v4, v5

    invoke-static {v14, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    goto :goto_b6

    .line 734
    :cond_b4
    iput v15, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    .line 736
    :cond_b6
    :goto_b6
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    cmpg-float v4, v4, v14

    if-gez v4, :cond_c7

    .line 737
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->wetStep:F

    add-float/2addr v4, v5

    invoke-static {v14, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 739
    :cond_c7
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    sub-float/2addr v5, v14

    mul-float/2addr v4, v5

    add-float/2addr v4, v14

    .line 740
    iget v5, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    move/from16 p4, v14

    iget v14, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    sub-float v14, v14, p4

    mul-float/2addr v5, v14

    add-float v5, v5, p4

    .line 741
    iget v14, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    iget v15, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    sub-float v15, v15, p4

    mul-float/2addr v14, v15

    add-float v14, v14, p4

    .line 742
    mul-int/lit8 v15, v2, 0x4

    .line 743
    add-int v16, v11, v15

    .line 744
    nop

    .line 745
    sub-float v17, v5, v4

    .line 746
    sub-float/2addr v14, v5

    .line 747
    const/4 v5, 0x0

    :goto_eb
    if-ge v5, v10, :cond_12d

    .line 748
    iget-object v10, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    add-int v12, v15, v5

    invoke-static {v10, v12}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v10

    int-to-float v10, v10

    .line 749
    move/from16 p2, v1

    add-int v1, v16, v5

    move/from16 p3, v2

    invoke-static {v8, v1}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v2

    int-to-float v2, v2

    .line 750
    nop

    .line 751
    if-eqz v13, :cond_113

    .line 752
    move/from16 v18, v2

    iget v2, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    invoke-static {v9, v1}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v1, v18

    mul-float/2addr v2, v1

    add-float v2, v18, v2

    goto :goto_115

    .line 751
    :cond_113
    move/from16 v18, v2

    .line 754
    :goto_115
    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    mul-float/2addr v10, v4

    mul-float v18, v18, v17

    add-float v10, v10, v18

    mul-float/2addr v2, v14

    add-float/2addr v10, v2

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v12, v2}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 747
    add-int/lit8 v5, v5, 0x2

    move/from16 v1, p2

    move/from16 v2, p3

    const/4 v10, 0x4

    goto :goto_eb

    .line 725
    :cond_12d
    move/from16 p2, v1

    move/from16 p3, v2

    add-int/lit8 v2, p3, 0x1

    move/from16 v14, p4

    const/4 v10, 0x4

    const/4 v15, 0x0

    goto/16 :goto_80

    .line 757
    :cond_139
    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 v2, 0x0

    invoke-virtual {v6, v1, v2, v7}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 758
    return-void
.end method

.method private emitPureDry(Ljava/nio/ByteBuffer;JI)V
    .registers 12

    .line 613
    mul-int/lit8 v0, p4, 0x4

    .line 614
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->ensureMixScratchCapacity(I)V

    .line 615
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 v6, 0x0

    move-object v1, p0

    move-wide v2, p2

    move v4, p4

    invoke-direct/range {v1 .. v6}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 616
    iget-object p2, v1, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 617
    return-void
.end method

.method private enqueueHop(Lradiant/KaraokeAudioProcessor$Hop;)V
    .registers 5

    .line 479
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v0

    .line 480
    :try_start_3
    iget v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iget v2, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v1, v2, :cond_1b

    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 481
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 482
    iget-object p1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 483
    monitor-exit v0

    return-void

    .line 485
    :cond_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_20

    .line 486
    invoke-direct {p0, p1}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 487
    return-void

    .line 485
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

    .line 1061
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    array-length v0, v0

    if-ge v0, p1, :cond_9

    .line 1062
    new-array p1, p1, [B

    iput-object p1, p0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    .line 1064
    :cond_9
    return-void
.end method

.method private ensureScratchCapacity(I)V
    .registers 3

    .line 1055
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    array-length v0, v0

    if-ge v0, p1, :cond_9

    .line 1056
    new-array p1, p1, [B

    iput-object p1, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    .line 1058
    :cond_9
    return-void
.end method

.method private declared-synchronized ensureWorkerStarted()V
    .registers 5

    monitor-enter p0

    .line 191
    :try_start_1
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->workerStarted:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_1e

    if-eqz v0, :cond_7

    .line 192
    monitor-exit p0

    return-void

    .line 194
    :cond_7
    const/4 v0, 0x1

    :try_start_8
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->workerStarted:Z

    .line 195
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lradiant/KaraokeAudioProcessor$1;

    invoke-direct {v2, p0}, Lradiant/KaraokeAudioProcessor$1;-><init>(Lradiant/KaraokeAudioProcessor;)V

    const-string v3, "Karaoke-HTP-Worker"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 201
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 202
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_1e

    .line 203
    monitor-exit p0

    return-void

    .line 190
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

    .line 262
    and-int/lit8 v0, p2, 0x1

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1b

    .line 263
    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    invoke-virtual {p2, v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 264
    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-virtual {p2, v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 265
    iput-object v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    .line 266
    iput-object v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 267
    iput v1, p0, Lradiant/KaraokeAudioProcessor;->workerPrevGen:I

    .line 268
    return-void

    .line 270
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

    .line 271
    :goto_28
    if-nez p2, :cond_37

    iget-object v4, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    if-eqz v4, :cond_37

    .line 272
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v5, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-virtual {v4, v5}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 273
    iput-object v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 275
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

    .line 276
    :goto_47
    iget v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    const/16 v4, 0x200

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 277
    if-eqz v3, :cond_65

    .line 278
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailK:[B

    iget-object v5, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    invoke-static {v3, v5, v2}, Lradiant/KaraokeAudioProcessor;->crossfadeInPlace([B[BI)V

    .line 279
    if-eqz p2, :cond_65

    iget-boolean v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevHasI:Z

    if-eqz v3, :cond_65

    .line 280
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailI:[B

    iget-object v5, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-static {v3, v5, v2}, Lradiant/KaraokeAudioProcessor;->crossfadeInPlace([B[BI)V

    .line 283
    :cond_65
    iget v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    iget v3, p1, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    add-int/2addr v3, v4

    if-lt v2, v3, :cond_93

    .line 284
    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    iget v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    mul-int/lit8 v2, v2, 0x4

    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailK:[B

    const/16 v4, 0x800

    invoke-static {v1, v2, v3, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 285
    if-eqz p2, :cond_86

    .line 286
    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    iget v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    mul-int/lit8 v2, v2, 0x4

    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailI:[B

    invoke-static {v1, v2, v3, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 288
    :cond_86
    iget v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->workerPrevGen:I

    .line 289
    invoke-virtual {p1}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v0

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->workerPrevEnd:J

    .line 290
    iput-boolean p2, p0, Lradiant/KaraokeAudioProcessor;->workerPrevHasI:Z

    goto :goto_95

    .line 292
    :cond_93
    iput v1, p0, Lradiant/KaraokeAudioProcessor;->workerPrevGen:I

    .line 294
    :goto_95
    return-void
.end method

.method private gainsSettled()Z
    .registers 3

    .line 690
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

.method private hasDispatchSlot(J)Z
    .registers 8

    .line 469
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v0

    .line 470
    :try_start_3
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    const/4 v3, 0x0

    if-eqz v2, :cond_10

    const/4 v2, 0x1

    goto :goto_11

    :cond_10
    move v2, v3

    :goto_11
    add-int/2addr v1, v2

    const/4 v2, 0x3

    if-lt v1, v2, :cond_35

    .line 471
    const-string v1, "RLKaraokeAudio"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "NPU worker behind; hop at frame "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " plays dry"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 472
    monitor-exit v0

    return v3

    .line 474
    :cond_35
    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result p1

    monitor-exit v0

    return p1

    .line 475
    :catchall_3b
    move-exception p1

    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_3b

    throw p1
.end method

.method private static isSupportedEncoding(I)Z
    .registers 2

    .line 357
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

    .line 335
    const/16 v0, -0x8000

    if-ge p2, v0, :cond_6

    :goto_4
    move p2, v0

    goto :goto_b

    :cond_6
    const/16 v0, 0x7fff

    if-le p2, v0, :cond_b

    goto :goto_4

    .line 336
    :cond_b
    :goto_b
    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 337
    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 338
    return-void
.end method

.method private readHistoryWindow(JI[BI)V
    .registers 11

    .line 938
    mul-int/lit8 v0, p3, 0x4

    .line 939
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    const/4 v2, 0x0

    if-eqz v1, :cond_58

    if-gtz p3, :cond_a

    goto :goto_58

    .line 943
    :cond_a
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    const-wide/32 v3, 0x60000

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 944
    nop

    .line 945
    cmp-long v3, p1, v0

    if-gez v3, :cond_33

    .line 946
    int-to-long v3, p3

    sub-long/2addr v0, p1

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 947
    mul-int/lit8 v1, v0, 0x4

    .line 948
    move v3, v2

    :goto_25
    if-ge v3, v1, :cond_2e

    add-int v4, p5, v3

    aput-byte v2, p4, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    .line 949
    :cond_2e
    add-int/2addr v1, v2

    .line 950
    int-to-long v3, v0

    add-long/2addr p1, v3

    .line 951
    sub-int/2addr p3, v0

    goto :goto_34

    .line 945
    :cond_33
    move v1, v2

    .line 953
    :goto_34
    if-gtz p3, :cond_37

    return-void

    .line 955
    :cond_37
    mul-int/lit8 p3, p3, 0x4

    .line 956
    const-wide/16 v3, 0x4

    mul-long/2addr p1, v3

    const-wide/32 v3, 0x180000

    rem-long/2addr p1, v3

    long-to-int p1, p1

    .line 957
    const/high16 p2, 0x180000

    sub-int/2addr p2, p1

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 958
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    add-int/2addr p5, v1

    invoke-static {v0, p1, p4, p5, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 959
    if-ge p2, p3, :cond_57

    .line 960
    iget-object p1, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    add-int/2addr p5, p2

    sub-int/2addr p3, p2

    invoke-static {p1, v2, p4, p5, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 962
    :cond_57
    return-void

    .line 940
    :cond_58
    :goto_58
    move p1, v2

    :goto_59
    if-ge p1, v0, :cond_62

    add-int p2, p5, p1

    aput-byte v2, p4, p2

    add-int/lit8 p1, p1, 0x1

    goto :goto_59

    .line 941
    :cond_62
    return-void
.end method

.method private refreshGainTargets()V
    .registers 6

    .line 662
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

    .line 663
    :goto_12
    iget v1, p0, Lradiant/KaraokeAudioProcessor;->coefRate:I

    if-eq v0, v1, :cond_40

    .line 664
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->coefRate:I

    .line 665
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

    .line 666
    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float v2, v1, v2

    iput v2, p0, Lradiant/KaraokeAudioProcessor;->instStep:F

    .line 667
    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr v1, v0

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->wetStep:F

    .line 669
    :cond_40
    const/4 v0, 0x0

    invoke-static {v0}, Lradiant/KaraokeBridge;->getEffectiveGain(I)F

    move-result v0

    invoke-static {v0}, Lradiant/KaraokeAudioProcessor;->clamp01(F)F

    move-result v0

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    .line 670
    const/4 v0, 0x1

    invoke-static {v0}, Lradiant/KaraokeBridge;->getEffectiveGain(I)F

    move-result v1

    invoke-static {v1}, Lradiant/KaraokeAudioProcessor;->clamp01(F)F

    move-result v1

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    .line 671
    const/4 v1, 0x2

    invoke-static {v1}, Lradiant/KaraokeBridge;->getEffectiveGain(I)F

    move-result v1

    invoke-static {v1}, Lradiant/KaraokeAudioProcessor;->clamp01(F)F

    move-result v1

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    .line 672
    iget-boolean v1, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    if-nez v1, :cond_73

    .line 673
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    .line 674
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smLead:F

    .line 675
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    .line 676
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 678
    :cond_73
    return-void
.end method

.method private releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V
    .registers 4

    .line 297
    if-nez p1, :cond_3

    return-void

    .line 298
    :cond_3
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    invoke-virtual {v0, v1}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 299
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    invoke-virtual {v0, v1}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 300
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-virtual {v0, v1}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 301
    const/4 v0, 0x0

    iput-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    .line 302
    iput-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    .line 303
    iput-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 304
    return-void
.end method

.method private static sampleAt([BI)I
    .registers 3

    .line 331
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

    .line 761
    cmpl-float v0, p0, p1

    if-nez v0, :cond_5

    return p0

    .line 762
    :cond_5
    sub-float v0, p1, p0

    mul-float/2addr v0, p2

    add-float/2addr p0, v0

    .line 763
    sub-float p2, p1, p0

    .line 764
    const v0, 0x38d1b717    # 1.0E-4f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_1a

    const v0, -0x472e48e9    # -1.0E-4f

    cmpl-float p2, p2, v0

    if-lez p2, :cond_1a

    return p1

    .line 765
    :cond_1a
    return p0
.end method

.method private wetSampleAt(Lradiant/KaraokeAudioProcessor$Hop;IIIF)I
    .registers 9

    .line 770
    mul-int/lit8 p2, p2, 0x4

    add-int/2addr p2, p3

    .line 771
    iget-object p3, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    invoke-static {p3, p2}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result p3

    int-to-float p3, p3

    .line 772
    nop

    .line 773
    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    if-eqz v0, :cond_1c

    .line 774
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    iget-object p1, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-static {p1, p2}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr p1, p3

    mul-float/2addr v0, p1

    add-float/2addr v0, p3

    goto :goto_1d

    .line 773
    :cond_1c
    move v0, p3

    .line 776
    :goto_1d
    iget p1, p0, Lradiant/KaraokeAudioProcessor;->smLead:F

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float/2addr p1, p2

    mul-float/2addr p1, p5

    add-float/2addr p1, p2

    .line 777
    iget v1, p0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    sub-float/2addr v1, p2

    mul-float/2addr v1, p5

    add-float/2addr v1, p2

    .line 778
    iget v2, p0, Lradiant/KaraokeAudioProcessor;->smInst:F

    sub-float/2addr v2, p2

    mul-float/2addr p5, v2

    add-float/2addr p5, p2

    .line 779
    int-to-float p2, p4

    mul-float/2addr p2, p1

    sub-float p1, v1, p1

    mul-float/2addr p1, p3

    add-float/2addr p2, p1

    sub-float/2addr p5, v1

    mul-float/2addr p5, v0

    add-float/2addr p2, p5

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private workerLoop()V
    .registers 12

    .line 208
    nop

    :goto_1
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v1

    .line 209
    :goto_4
    :try_start_4
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_cc

    if-eqz v0, :cond_15

    .line 211
    :try_start_c
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_11} :catch_12
    .catchall {:try_start_c .. :try_end_11} :catchall_cc

    .line 214
    goto :goto_4

    .line 212
    :catch_12
    move-exception v0

    .line 213
    :try_start_13
    monitor-exit v1

    return-void

    .line 216
    :cond_15
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lradiant/KaraokeAudioProcessor$Hop;

    .line 217
    iput-object v2, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 218
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 219
    monitor-exit v1
    :try_end_26
    .catchall {:try_start_13 .. :try_end_26} :catchall_cc

    .line 220
    iget v0, v2, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iget v1, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    const/4 v3, 0x0

    if-eq v0, v1, :cond_3f

    .line 221
    invoke-direct {p0, v2}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 222
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v1

    .line 223
    :try_start_33
    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 224
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 225
    monitor-exit v1

    .line 226
    goto :goto_1

    .line 225
    :catchall_3c
    move-exception v0

    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_33 .. :try_end_3e} :catchall_3c

    throw v0

    .line 231
    :cond_3f
    const/4 v1, 0x0

    :try_start_40
    iget-boolean v0, v2, Lradiant/KaraokeAudioProcessor$Hop;->needInst:Z

    if-nez v0, :cond_4d

    invoke-static {}, Lradiant/KaraokeBridge;->needsInstPass()Z

    move-result v0

    if-eqz v0, :cond_4b

    goto :goto_4d

    :cond_4b
    move v8, v1

    goto :goto_4f

    :cond_4d
    :goto_4d
    const/4 v0, 0x1

    move v8, v0

    .line 232
    :goto_4f
    if-eqz v8, :cond_6b

    iget-object v0, v2, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    if-nez v0, :cond_6b

    .line 233
    iget v0, v2, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    const v4, 0x16200

    if-gt v0, v4, :cond_63

    .line 234
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v0

    goto :goto_69

    .line 235
    :cond_63
    iget v0, v2, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    mul-int/lit8 v0, v0, 0x4

    new-array v0, v0, [B

    :goto_69
    iput-object v0, v2, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 237
    :cond_6b
    iget-object v4, v2, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    iget v6, v2, Lradiant/KaraokeAudioProcessor$Hop;->outStartInWindow:I

    iget v7, v2, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    iget-object v9, v2, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    iget-object v10, v2, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    const v5, 0xff000

    invoke-static/range {v4 .. v10}, Lradiant/KaraokeBridge;->separateStems([BIIIZ[B[B)I

    move-result v1
    :try_end_7c
    .catchall {:try_start_40 .. :try_end_7c} :catchall_7d

    .line 243
    goto :goto_9b

    .line 239
    :catchall_7d
    move-exception v0

    .line 241
    const-string v4, "RLKaraokeAudio"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "separateStems threw: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    nop

    .line 244
    :goto_9b
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v4, v2, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    invoke-virtual {v0, v4}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 245
    iput-object v3, v2, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    .line 246
    invoke-direct {p0, v2, v1}, Lradiant/KaraokeAudioProcessor;->finishSeparatedHop(Lradiant/KaraokeAudioProcessor$Hop;I)V

    .line 248
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v4

    .line 249
    :try_start_aa
    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 250
    iget v0, v2, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iget v1, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v0, v1, :cond_be

    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_be

    .line 251
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    goto :goto_c1

    .line 253
    :cond_be
    invoke-direct {p0, v2}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 255
    :goto_c1
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 256
    monitor-exit v4

    .line 257
    goto/16 :goto_1

    .line 256
    :catchall_c9
    move-exception v0

    monitor-exit v4
    :try_end_cb
    .catchall {:try_start_aa .. :try_end_cb} :catchall_c9

    throw v0

    .line 219
    :catchall_cc
    move-exception v0

    :try_start_cd
    monitor-exit v1
    :try_end_ce
    .catchall {:try_start_cd .. :try_end_ce} :catchall_cc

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

    .line 344
    if-eqz p1, :cond_4d

    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_8

    goto :goto_4d

    .line 347
    :cond_8
    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    invoke-static {v0}, Lradiant/KaraokeAudioProcessor;->isSupportedEncoding(I)Z

    move-result v0

    if-nez v0, :cond_13

    .line 348
    sget-object p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->NOT_SET:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    return-object p1

    .line 350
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

    .line 353
    new-instance v0, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget p1, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-direct {v0, p1, v1, v1}, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;-><init>(III)V

    return-object v0

    .line 345
    :cond_4d
    :goto_4d
    sget-object p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->NOT_SET:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    return-object p1
.end method

.method public onFlush()V
    .registers 3

    .line 876
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->clearQueuesLocked()V

    .line 877
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 878
    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 879
    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 880
    return-void
.end method

.method public onQueueEndOfStream()V
    .registers 10

    .line 848
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    if-eqz v0, :cond_11

    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_11

    .line 849
    const/4 v0, 0x0

    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 850
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->drainWetToDryOnDisable(I)V

    .line 851
    return-void

    .line 853
    :cond_11
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    sub-long/2addr v0, v2

    .line 854
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_1d

    .line 855
    return-void

    .line 857
    :cond_1d
    const-wide/16 v2, 0x4

    mul-long/2addr v2, v0

    long-to-int v2, v2

    .line 858
    invoke-virtual {p0, v2}, Lradiant/KaraokeAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 859
    iget-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    if-eqz v2, :cond_3f

    .line 863
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v5, 0x5dc

    add-long v6, v2, v5

    .line 864
    const-wide/high16 v2, -0x8000000000000000L

    iput-wide v2, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    .line 865
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->dispatchTail()V

    .line 866
    long-to-int v5, v0

    const/4 v8, 0x1

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lradiant/KaraokeAudioProcessor;->emitFrames(Ljava/nio/ByteBuffer;IJZ)V

    .line 867
    goto :goto_4a

    .line 868
    :cond_3f
    move-object v3, p0

    iget-wide v5, v3, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    long-to-int v0, v0

    invoke-direct {p0, v4, v5, v6, v0}, Lradiant/KaraokeAudioProcessor;->emitPureDry(Ljava/nio/ByteBuffer;JI)V

    .line 869
    iget-wide v0, v3, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iput-wide v0, v3, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 871
    :goto_4a
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 872
    return-void
.end method

.method public onReset()V
    .registers 3

    .line 884
    invoke-virtual {p0}, Lradiant/KaraokeAudioProcessor;->onFlush()V

    .line 885
    const/4 v0, 0x0

    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 886
    const/4 v1, 0x0

    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    .line 887
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    .line 888
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    .line 889
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->clear()V

    .line 890
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->clear()V

    .line 891
    return-void
.end method

.method public queueInput(Ljava/nio/ByteBuffer;)V
    .registers 11

    .line 367
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 368
    const/4 v1, 0x0

    if-lez v0, :cond_c

    invoke-direct {p0, p1}, Lradiant/KaraokeAudioProcessor;->convertInputToPcm16(Ljava/nio/ByteBuffer;)I

    move-result p1

    goto :goto_d

    :cond_c
    move p1, v1

    .line 369
    :goto_d
    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v0

    .line 371
    if-nez v0, :cond_40

    .line 372
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    if-eqz v0, :cond_1d

    .line 373
    iput-boolean v1, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 374
    invoke-direct {p0, p1}, Lradiant/KaraokeAudioProcessor;->drainWetToDryOnDisable(I)V

    .line 375
    return-void

    .line 377
    :cond_1d
    if-lez p1, :cond_3f

    .line 378
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-direct {p0, v0, v1, p1}, Lradiant/KaraokeAudioProcessor;->appendToHistory([BII)V

    .line 379
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    div-int/lit8 v0, p1, 0x4

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 380
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iput-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 381
    invoke-virtual {p0, p1}, Lradiant/KaraokeAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 382
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-virtual {v0, v2, v1, p1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 383
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 385
    :cond_3f
    return-void

    .line 388
    :cond_40
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->ensureWorkerStarted()V

    .line 389
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    const/4 v2, 0x1

    if-nez v0, :cond_53

    .line 390
    iput-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 391
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->clearQueuesLocked()V

    .line 392
    iget-wide v3, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    iput-wide v3, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 393
    iput-boolean v1, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    .line 396
    :cond_53
    if-lez p1, :cond_8b

    .line 397
    nop

    .line 398
    :goto_56
    if-ge v1, p1, :cond_8b

    .line 399
    iget-wide v3, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    const-wide/32 v5, 0x1a200

    add-long/2addr v3, v5

    .line 400
    iget-wide v5, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    sub-long v5, v3, v5

    .line 401
    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-lez v0, :cond_81

    .line 402
    const-wide/16 v7, 0x4

    mul-long/2addr v5, v7

    sub-int v0, p1, v1

    int-to-long v7, v0

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v0, v5

    .line 403
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-direct {p0, v5, v1, v0}, Lradiant/KaraokeAudioProcessor;->appendToHistory([BII)V

    .line 404
    iget-wide v5, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    div-int/lit8 v7, v0, 0x4

    int-to-long v7, v7

    add-long/2addr v5, v7

    iput-wide v5, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 405
    add-int/2addr v1, v0

    .line 407
    :cond_81
    iget-wide v5, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    cmp-long v0, v5, v3

    if-ltz v0, :cond_8a

    .line 408
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->dispatchHop()V

    .line 410
    :cond_8a
    goto :goto_56

    .line 413
    :cond_8b
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->primed:Z

    if-nez v0, :cond_9e

    .line 417
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    iget-wide v3, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    sub-long/2addr v0, v3

    const-wide/32 v3, 0x2c000

    cmp-long v0, v0, v3

    if-gez v0, :cond_9c

    .line 418
    return-void

    .line 420
    :cond_9c
    iput-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->primed:Z

    .line 423
    :cond_9e
    if-lez p1, :cond_b3

    .line 424
    div-int/lit8 v5, p1, 0x4

    .line 425
    invoke-virtual {p0, p1}, Lradiant/KaraokeAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 426
    const-wide/16 v6, 0x0

    const/4 v8, 0x1

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lradiant/KaraokeAudioProcessor;->emitFrames(Ljava/nio/ByteBuffer;IJZ)V

    .line 427
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 429
    :cond_b3
    return-void
.end method
