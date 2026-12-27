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

.field private hopFrames:I

.field private instAvail:F

.field private instStep:F

.field private leadFrames:I

.field private lookaheadFrames:I

.field private mixSliceScratch:[B

.field private modelI:[B

.field private modelK:[B

.field private modelWindow:[B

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

.field private rate:I

.field private final readyQueue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lradiant/KaraokeAudioProcessor$Hop;",
            ">;"
        }
    .end annotation
.end field

.field private resampler:Lradiant/KaraokeResampler;

.field private ringBytes:I

.field private ringFrames:I

.field private scratchPcm16:[B

.field private sliceFramesAtRate:I

.field private smBacking:F

.field private smInst:F

.field private smLead:F

.field private volatile stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

.field private tgtBacking:F

.field private tgtInst:F

.field private tgtLead:F

.field private totalFramesIn:J

.field private totalFramesOut:J

.field private wasEnabled:Z

.field private wetMix:F

.field private wetStep:F

.field private windowFrames:I

.field private volatile windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

.field private workerPrevEnd:J

.field private workerPrevGen:I

.field private workerPrevHasI:Z

.field private workerPrevIsB:Z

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
    .registers 7

    .line 200
    invoke-direct {p0}, Landroidx/media3/common/audio/BaseAudioProcessor;-><init>()V

    .line 134
    const v0, 0xac44

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->rate:I

    .line 135
    const v0, 0x3fc00

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->windowFrames:I

    .line 136
    const v0, 0x16000

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->hopFrames:I

    .line 137
    const/16 v0, 0x4000

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->lookaheadFrames:I

    .line 138
    const/high16 v1, 0x60000

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->ringFrames:I

    .line 139
    const/high16 v1, 0x180000

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->ringBytes:I

    .line 141
    const v1, 0x16200

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->sliceFramesAtRate:I

    .line 143
    const v1, 0x1a200

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->leadFrames:I

    .line 144
    new-instance v1, Lradiant/KaraokeAudioProcessor$BufferPool;

    const v2, 0xff000

    const/4 v3, 0x4

    invoke-direct {v1, v2, v3}, Lradiant/KaraokeAudioProcessor$BufferPool;-><init>(II)V

    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    .line 145
    new-instance v1, Lradiant/KaraokeAudioProcessor$BufferPool;

    const v2, 0x58800

    const/16 v3, 0x8

    invoke-direct {v1, v2, v3}, Lradiant/KaraokeAudioProcessor$BufferPool;-><init>(II)V

    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    .line 148
    const/4 v1, 0x0

    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->resampler:Lradiant/KaraokeResampler;

    .line 149
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->modelWindow:[B

    .line 150
    const/4 v2, 0x0

    new-array v3, v2, [B

    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->modelK:[B

    .line 151
    new-array v3, v2, [B

    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->modelI:[B

    .line 153
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    .line 154
    new-instance v3, Ljava/util/LinkedList;

    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    .line 155
    new-instance v3, Ljava/util/LinkedList;

    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    .line 156
    iput v2, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    .line 158
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 160
    iput-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->workerStarted:Z

    .line 162
    const/16 v3, 0x800

    new-array v4, v3, [B

    iput-object v4, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailK:[B

    .line 163
    new-array v3, v3, [B

    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailI:[B

    .line 164
    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevEnd:J

    .line 165
    const/4 v3, -0x1

    iput v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevGen:I

    .line 166
    iput-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->workerPrevHasI:Z

    .line 167
    iput-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->workerPrevIsB:Z

    .line 169
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    .line 170
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 171
    iput-wide v4, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 172
    iput-wide v4, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 174
    const-wide/high16 v4, -0x8000000000000000L

    iput-wide v4, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    .line 176
    new-array v0, v0, [B

    iput-object v0, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    .line 177
    const v0, 0x8000

    new-array v0, v0, [B

    iput-object v0, p0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    .line 178
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    .line 180
    iput-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->primed:Z

    .line 181
    iput-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 182
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 184
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 187
    iput-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    .line 188
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smLead:F

    .line 189
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    .line 190
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 192
    const/4 v1, 0x0

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    .line 194
    iput v1, p0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 195
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->gainCoef:F

    .line 196
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->instStep:F

    .line 197
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->wetStep:F

    .line 198
    iput v3, p0, Lradiant/KaraokeAudioProcessor;->coefRate:I

    .line 613
    const-wide v2, 0x7fffffffffffffffL

    iput-wide v2, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 752
    iput v1, p0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    .line 753
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    .line 754
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    .line 202
    return-void
.end method

.method private acquireStem(I)[B
    .registers 4

    .line 304
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v0

    .line 305
    array-length v1, v0

    mul-int/lit8 p1, p1, 0x4

    if-lt v1, p1, :cond_c

    goto :goto_e

    :cond_c
    new-array v0, p1, [B

    :goto_e
    return-object v0
.end method

.method private appendToHistory([BII)V
    .registers 9

    .line 1015
    if-gtz p3, :cond_3

    return-void

    .line 1016
    :cond_3
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    if-nez v0, :cond_d

    .line 1017
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->ringBytes:I

    new-array v0, v0, [B

    iput-object v0, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    .line 1019
    :cond_d
    nop

    .line 1020
    nop

    .line 1021
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->ringBytes:I

    if-lt p3, v0, :cond_1a

    .line 1022
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->ringBytes:I

    sub-int/2addr p3, v0

    add-int/2addr p3, p2

    .line 1023
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->ringBytes:I

    goto :goto_1c

    .line 1021
    :cond_1a
    move v0, p3

    move p3, p2

    .line 1025
    :goto_1c
    iget-wide v1, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    const-wide/16 v3, 0x4

    mul-long/2addr v1, v3

    sub-int p2, p3, p2

    int-to-long v3, p2

    add-long/2addr v1, v3

    .line 1026
    iget p2, p0, Lradiant/KaraokeAudioProcessor;->ringBytes:I

    int-to-long v3, p2

    rem-long/2addr v1, v3

    long-to-int p2, v1

    .line 1027
    iget v1, p0, Lradiant/KaraokeAudioProcessor;->ringBytes:I

    sub-int/2addr v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1028
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    invoke-static {p1, p3, v2, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1029
    if-ge v1, v0, :cond_40

    .line 1030
    add-int/2addr p3, v1

    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    const/4 v2, 0x0

    sub-int/2addr v0, v1

    invoke-static {p1, p3, p2, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1032
    :cond_40
    return-void
.end method

.method private applyRate(I)V
    .registers 6

    .line 310
    if-lez p1, :cond_68

    iget v0, p0, Lradiant/KaraokeAudioProcessor;->rate:I

    if-ne p1, v0, :cond_7

    goto :goto_68

    .line 311
    :cond_7
    iput p1, p0, Lradiant/KaraokeAudioProcessor;->rate:I

    .line 312
    int-to-double v0, p1

    const-wide v2, 0x40e5888000000000L    # 44100.0

    div-double/2addr v0, v2

    .line 313
    const-wide v2, 0x410fe00000000000L    # 261120.0

    mul-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int p1, v2

    iput p1, p0, Lradiant/KaraokeAudioProcessor;->windowFrames:I

    .line 314
    const-wide/high16 v2, 0x40f6000000000000L    # 90112.0

    mul-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int p1, v2

    iput p1, p0, Lradiant/KaraokeAudioProcessor;->hopFrames:I

    .line 315
    const-wide/high16 v2, 0x40d0000000000000L    # 16384.0

    mul-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int p1, v2

    iput p1, p0, Lradiant/KaraokeAudioProcessor;->lookaheadFrames:I

    .line 316
    const-wide/high16 v2, 0x4118000000000000L    # 393216.0

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    iput p1, p0, Lradiant/KaraokeAudioProcessor;->ringFrames:I

    .line 317
    iget p1, p0, Lradiant/KaraokeAudioProcessor;->ringFrames:I

    const/4 v0, 0x4

    mul-int/2addr p1, v0

    iput p1, p0, Lradiant/KaraokeAudioProcessor;->ringBytes:I

    .line 318
    iget p1, p0, Lradiant/KaraokeAudioProcessor;->hopFrames:I

    add-int/lit16 p1, p1, 0x200

    iput p1, p0, Lradiant/KaraokeAudioProcessor;->sliceFramesAtRate:I

    .line 319
    iget p1, p0, Lradiant/KaraokeAudioProcessor;->sliceFramesAtRate:I

    iget v1, p0, Lradiant/KaraokeAudioProcessor;->lookaheadFrames:I

    add-int/2addr p1, v1

    iput p1, p0, Lradiant/KaraokeAudioProcessor;->leadFrames:I

    .line 320
    new-instance p1, Lradiant/KaraokeAudioProcessor$BufferPool;

    iget v1, p0, Lradiant/KaraokeAudioProcessor;->windowFrames:I

    mul-int/2addr v1, v0

    invoke-direct {p1, v1, v0}, Lradiant/KaraokeAudioProcessor$BufferPool;-><init>(II)V

    iput-object p1, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    .line 321
    new-instance p1, Lradiant/KaraokeAudioProcessor$BufferPool;

    iget v1, p0, Lradiant/KaraokeAudioProcessor;->sliceFramesAtRate:I

    mul-int/2addr v1, v0

    const/16 v0, 0x8

    invoke-direct {p1, v1, v0}, Lradiant/KaraokeAudioProcessor$BufferPool;-><init>(II)V

    iput-object p1, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    .line 322
    const/4 p1, 0x0

    iput-object p1, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    .line 323
    return-void

    .line 310
    :cond_68
    :goto_68
    return-void
.end method

.method private static blendStereoSample([BI[BIFF[BI)V
    .registers 11

    .line 392
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    .line 393
    aget-byte v1, p2, p3

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, p3, 0x1

    aget-byte v2, p2, v2

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    .line 394
    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v2

    .line 395
    add-int/lit8 p1, p3, 0x2

    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    add-int/lit8 p3, p3, 0x3

    aget-byte p2, p2, p3

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    .line 396
    int-to-float p2, v0

    mul-float/2addr p2, p4

    int-to-float p3, v1

    mul-float/2addr p3, p5

    add-float/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 397
    int-to-float p0, p0

    mul-float/2addr p0, p4

    int-to-float p1, p1

    mul-float/2addr p1, p5

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 398
    invoke-static {p6, p7, p2}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 399
    add-int/lit8 p7, p7, 0x2

    invoke-static {p6, p7, p0}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 400
    return-void
.end method

.method private chunkCovering(JJ)Lradiant/KaraokeAudioProcessor$Hop;
    .registers 15

    .line 616
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 617
    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    .line 618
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

    .line 619
    return-object v0

    .line 621
    :cond_1a
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 622
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 624
    :cond_1f
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    .line 625
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v2

    .line 627
    :goto_24
    :try_start_24
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_49

    .line 628
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lradiant/KaraokeAudioProcessor$Hop;

    .line 629
    iget v4, v3, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    if-ne v4, v0, :cond_40

    invoke-virtual {v3}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v4

    cmp-long v4, v4, p1

    if-gtz v4, :cond_49

    .line 630
    :cond_40
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v4}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    .line 631
    invoke-direct {p0, v3}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 632
    goto :goto_24

    .line 636
    :cond_49
    iget-object v3, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lradiant/KaraokeAudioProcessor$Hop;

    .line 637
    if-eqz v3, :cond_67

    iget-wide v4, v3, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v4, v4, p1

    if-gtz v4, :cond_67

    .line 638
    iget-object p1, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    .line 639
    iget-object p1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 640
    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 641
    monitor-exit v2

    return-object v3

    .line 643
    :cond_67
    if-eqz v3, :cond_6c

    iget-wide v3, v3, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    goto :goto_71

    :cond_6c
    const-wide v3, 0x7fffffffffffffffL

    .line 644
    :goto_71
    nop

    .line 645
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    if-eqz v5, :cond_a3

    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    iget v5, v5, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    if-ne v5, v0, :cond_a3

    .line 646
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

    .line 647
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

    .line 649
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

    .line 650
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lradiant/KaraokeAudioProcessor$Hop;

    .line 651
    iget v8, v7, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    if-eq v8, v0, :cond_bb

    goto :goto_aa

    .line 652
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

    .line 653
    :cond_cb
    iget-wide v8, v7, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v8, v8, p1

    if-lez v8, :cond_d7

    iget-wide v7, v7, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    .line 654
    :cond_d7
    :goto_d7
    goto :goto_aa

    .line 655
    :cond_d8
    if-nez v5, :cond_de

    .line 656
    iput-wide v3, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 657
    monitor-exit v2

    return-object v1

    .line 659
    :cond_de
    const-wide/16 v6, 0x0

    cmp-long v6, p3, v6

    if-gtz v6, :cond_f0

    .line 661
    invoke-virtual {v5}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide p1

    invoke-static {p1, p2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 662
    monitor-exit v2

    return-object v1

    .line 664
    :cond_f0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 665
    iget-wide v8, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    cmp-long v8, p1, v8

    if-ltz v8, :cond_122

    cmp-long v8, v6, p3

    if-gez v8, :cond_122

    iget v8, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v8, v0, :cond_122

    .line 666
    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v8
    :try_end_106
    .catchall {:try_start_24 .. :try_end_106} :catchall_158

    if-nez v8, :cond_109

    goto :goto_122

    .line 675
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

    .line 679
    nop

    .line 680
    goto/16 :goto_24

    .line 676
    :catch_119
    move-exception p1

    .line 677
    :try_start_11a
    invoke-virtual {v5}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide p1

    iput-wide p1, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 678
    monitor-exit v2

    return-object v1

    .line 667
    :cond_122
    :goto_122
    cmp-long p1, v6, p3

    if-ltz p1, :cond_14c

    .line 668
    invoke-virtual {v5}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide p1

    iput-wide p1, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    .line 669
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

    .line 671
    :cond_14c
    invoke-virtual {v5}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide p1

    invoke-static {p1, p2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 672
    monitor-exit v2

    return-object v1

    .line 681
    :catchall_158
    move-exception p1

    monitor-exit v2
    :try_end_15a
    .catchall {:try_start_11a .. :try_end_15a} :catchall_158

    throw p1
.end method

.method private static clamp01(F)F
    .registers 3

    .line 757
    cmpl-float v0, p0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 758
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

    .line 992
    const/4 v0, 0x0

    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->primed:Z

    .line 993
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    .line 994
    const/4 v0, 0x0

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    .line 995
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 996
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 997
    const/4 v1, 0x0

    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 998
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 999
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 1000
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 1001
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 1002
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1003
    :try_start_1e
    iget v1, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    .line 1004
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

    .line 1005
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

    .line 1006
    :cond_50
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 1007
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 1008
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1009
    monitor-exit v0

    .line 1010
    return-void

    .line 1009
    :catchall_61
    move-exception v1

    monitor-exit v0
    :try_end_63
    .catchall {:try_start_1e .. :try_end_63} :catchall_61

    throw v1
.end method

.method private convertInputToPcm16(Ljava/nio/ByteBuffer;)I
    .registers 12

    .line 1065
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 1066
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->inputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget v1, v1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    .line 1067
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v1, v2, :cond_17

    .line 1068
    and-int/lit8 v0, v0, -0x4

    .line 1069
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->ensureScratchCapacity(I)V

    .line 1070
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-virtual {p1, v1, v3, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 1071
    return v0

    .line 1074
    :cond_17
    const/16 v2, 0x15

    if-eq v1, v2, :cond_127

    const/high16 v2, 0x20000000

    if-ne v1, v2, :cond_21

    goto/16 :goto_127

    .line 1101
    :cond_21
    const/16 v2, 0x16

    const/4 v4, 0x4

    if-eq v1, v2, :cond_98

    const/high16 v2, 0x30000000

    if-ne v1, v2, :cond_2c

    goto/16 :goto_98

    .line 1128
    :cond_2c
    if-ne v1, v4, :cond_8d

    .line 1129
    div-int/lit8 v0, v0, 0x8

    .line 1130
    mul-int/lit8 v1, v0, 0x4

    .line 1131
    invoke-direct {p0, v1}, Lradiant/KaraokeAudioProcessor;->ensureScratchCapacity(I)V

    .line 1132
    nop

    .line 1133
    move v2, v3

    :goto_37
    if-ge v3, v0, :cond_8c

    .line 1134
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v4

    .line 1135
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v5

    .line 1136
    const v6, 0x46fffe00    # 32767.0f

    mul-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 1137
    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 1138
    const/16 v6, 0x7fff

    const/16 v7, -0x8000

    if-ge v4, v7, :cond_56

    move v4, v7

    goto :goto_59

    :cond_56
    if-le v4, v6, :cond_59

    move v4, v6

    .line 1139
    :cond_59
    :goto_59
    if-ge v5, v7, :cond_5d

    move v5, v7

    goto :goto_60

    :cond_5d
    if-le v5, v6, :cond_60

    move v5, v6

    .line 1140
    :cond_60
    :goto_60
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v2, 0x1

    and-int/lit16 v8, v4, 0xff

    int-to-byte v8, v8

    aput-byte v8, v6, v2

    .line 1141
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    shr-int/lit8 v4, v4, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v2, v7

    .line 1142
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v4, v6, 0x1

    and-int/lit16 v7, v5, 0xff

    int-to-byte v7, v7

    aput-byte v7, v2, v6

    .line 1143
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v4, 0x1

    shr-int/lit8 v5, v5, 0x8

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    .line 1133
    add-int/lit8 v3, v3, 0x1

    move v2, v6

    goto :goto_37

    .line 1145
    :cond_8c
    return v1

    .line 1148
    :cond_8d
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 1149
    return v3

    .line 1102
    :cond_98
    :goto_98
    div-int/lit8 v0, v0, 0x8

    .line 1103
    mul-int/lit8 v1, v0, 0x4

    .line 1104
    invoke-direct {p0, v1}, Lradiant/KaraokeAudioProcessor;->ensureScratchCapacity(I)V

    .line 1105
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    .line 1106
    nop

    .line 1107
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v5

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v5, v6, :cond_e6

    .line 1108
    move v4, v3

    :goto_ad
    if-ge v3, v0, :cond_11d

    .line 1109
    mul-int/lit8 v5, v3, 0x8

    add-int/2addr v5, v2

    .line 1110
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v4, 0x1

    add-int/lit8 v8, v5, 0x2

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v6, v4

    .line 1111
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v8, v5, 0x3

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v7

    .line 1112
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v6, 0x1

    add-int/lit8 v8, v5, 0x6

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v6

    .line 1113
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v5, v5, 0x7

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    aput-byte v5, v4, v7

    .line 1108
    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_ad

    .line 1116
    :cond_e6
    move v5, v3

    :goto_e7
    if-ge v3, v0, :cond_11d

    .line 1117
    mul-int/lit8 v6, v3, 0x8

    add-int/2addr v6, v2

    .line 1118
    iget-object v7, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v8, v5, 0x1

    add-int/lit8 v9, v6, 0x1

    invoke-virtual {p1, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    aput-byte v9, v7, v5

    .line 1119
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v8, 0x1

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    aput-byte v9, v5, v8

    .line 1120
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v8, v7, 0x1

    add-int/lit8 v9, v6, 0x5

    invoke-virtual {p1, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    aput-byte v9, v5, v7

    .line 1121
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v8, 0x1

    add-int/2addr v6, v4

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v6

    aput-byte v6, v5, v8

    .line 1116
    add-int/lit8 v3, v3, 0x1

    move v5, v7

    goto :goto_e7

    .line 1124
    :cond_11d
    mul-int/lit8 v0, v0, 0x8

    add-int/2addr v2, v0

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 1125
    return v1

    .line 1075
    :cond_127
    :goto_127
    div-int/lit8 v0, v0, 0x6

    .line 1076
    mul-int/lit8 v1, v0, 0x4

    .line 1077
    invoke-direct {p0, v1}, Lradiant/KaraokeAudioProcessor;->ensureScratchCapacity(I)V

    .line 1078
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    .line 1079
    nop

    .line 1080
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v4

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v4, v5, :cond_175

    .line 1081
    move v4, v3

    :goto_13c
    if-ge v3, v0, :cond_1ad

    .line 1082
    mul-int/lit8 v5, v3, 0x6

    add-int/2addr v5, v2

    .line 1083
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v4, 0x1

    add-int/lit8 v8, v5, 0x1

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v6, v4

    .line 1084
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v8, v5, 0x2

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v7

    .line 1085
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v6, 0x1

    add-int/lit8 v8, v5, 0x4

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v6

    .line 1086
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v5, v5, 0x5

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    aput-byte v5, v4, v7

    .line 1081
    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_13c

    .line 1089
    :cond_175
    move v4, v3

    :goto_176
    if-ge v3, v0, :cond_1ad

    .line 1090
    mul-int/lit8 v5, v3, 0x6

    add-int/2addr v5, v2

    .line 1091
    iget-object v6, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v4, 0x1

    add-int/lit8 v8, v5, 0x1

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v6, v4

    .line 1092
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v7

    .line 1093
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v7, v6, 0x1

    add-int/lit8 v8, v5, 0x4

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    aput-byte v8, v4, v6

    .line 1094
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    add-int/lit8 v6, v7, 0x1

    add-int/lit8 v5, v5, 0x3

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    aput-byte v5, v4, v7

    .line 1089
    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_176

    .line 1097
    :cond_1ad
    mul-int/lit8 v0, v0, 0x6

    add-int/2addr v2, v0

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 1098
    return v1
.end method

.method private static crossfadeInPlace([B[BI)V
    .registers 14

    .line 379
    const/4 v0, 0x0

    :goto_1
    if-ge v0, p2, :cond_1b

    .line 380
    int-to-float v1, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    int-to-float v2, p2

    div-float v8, v1, v2

    .line 381
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v7, v1, v8

    .line 382
    mul-int/lit8 v4, v0, 0x4

    .line 383
    move v6, v4

    move-object v9, p1

    move v10, v4

    move-object v3, p0

    move-object v5, p1

    invoke-static/range {v3 .. v10}, Lradiant/KaraokeAudioProcessor;->blendStereoSample([BI[BIFF[BI)V

    .line 379
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 385
    :cond_1b
    return-void
.end method

.method private dispatchHop()V
    .registers 14

    .line 505
    iget-wide v3, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 506
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    iget v2, p0, Lradiant/KaraokeAudioProcessor;->hopFrames:I

    int-to-long v5, v2

    add-long/2addr v0, v5

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 507
    invoke-direct {p0, v3, v4}, Lradiant/KaraokeAudioProcessor;->hasDispatchSlot(J)Z

    move-result v0

    if-nez v0, :cond_11

    .line 508
    return-void

    .line 510
    :cond_11
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v9

    .line 511
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iget v2, p0, Lradiant/KaraokeAudioProcessor;->windowFrames:I

    int-to-long v5, v2

    sub-long v6, v0, v5

    iget v8, p0, Lradiant/KaraokeAudioProcessor;->windowFrames:I

    const/4 v10, 0x0

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 512
    move-object v12, v5

    invoke-static {}, Lradiant/KaraokeBridge;->needsInstPass()Z

    move-result v8

    .line 513
    new-instance v0, Lradiant/KaraokeAudioProcessor$Hop;

    iget v1, v12, Lradiant/KaraokeAudioProcessor;->generation:I

    iget v2, v12, Lradiant/KaraokeAudioProcessor;->rate:I

    iget v5, v12, Lradiant/KaraokeAudioProcessor;->hopFrames:I

    iget v6, v12, Lradiant/KaraokeAudioProcessor;->sliceFramesAtRate:I

    iget v7, v12, Lradiant/KaraokeAudioProcessor;->windowFrames:I

    iget v10, v12, Lradiant/KaraokeAudioProcessor;->lookaheadFrames:I

    sub-int/2addr v7, v10

    iget v10, v12, Lradiant/KaraokeAudioProcessor;->sliceFramesAtRate:I

    sub-int/2addr v7, v10

    iget-object v10, v12, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    .line 514
    invoke-virtual {v10}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v10

    if-eqz v8, :cond_4b

    iget-object v11, v12, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v11}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v11

    goto :goto_4c

    :cond_4b
    const/4 v11, 0x0

    :goto_4c
    invoke-direct/range {v0 .. v11}, Lradiant/KaraokeAudioProcessor$Hop;-><init>(IIJIIIZ[B[B[B)V

    .line 515
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->enqueueHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 516
    return-void
.end method

.method private dispatchTail()V
    .registers 14

    .line 520
    iget-wide v3, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 521
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    sub-long/2addr v0, v3

    .line 522
    const-wide/16 v5, 0x0

    cmp-long v2, v0, v5

    if-gtz v2, :cond_c

    .line 523
    return-void

    .line 525
    :cond_c
    iget v2, p0, Lradiant/KaraokeAudioProcessor;->leadFrames:I

    int-to-long v5, v2

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v5, v0

    .line 526
    int-to-long v0, v5

    add-long/2addr v0, v3

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 527
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->acquire()[B

    move-result-object v9

    .line 528
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->windowFrames:I

    iget v1, p0, Lradiant/KaraokeAudioProcessor;->lookaheadFrames:I

    sub-int/2addr v0, v1

    .line 529
    iget-wide v1, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    int-to-long v6, v0

    sub-long v7, v1, v6

    const/4 v11, 0x0

    move-object v6, p0

    move-object v10, v9

    move v9, v0

    invoke-direct/range {v6 .. v11}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 530
    move-object v12, v6

    move-object v9, v10

    mul-int/lit8 v1, v0, 0x4

    array-length v2, v9

    const/4 v6, 0x0

    invoke-static {v9, v1, v2, v6}, Ljava/util/Arrays;->fill([BIIB)V

    .line 531
    sub-int v7, v0, v5

    .line 532
    invoke-static {}, Lradiant/KaraokeBridge;->needsInstPass()Z

    move-result v8

    .line 533
    invoke-direct {p0, v5}, Lradiant/KaraokeAudioProcessor;->acquireStem(I)[B

    move-result-object v10

    .line 534
    if-eqz v8, :cond_49

    invoke-direct {p0, v5}, Lradiant/KaraokeAudioProcessor;->acquireStem(I)[B

    move-result-object v0

    goto :goto_4a

    :cond_49
    const/4 v0, 0x0

    :goto_4a
    move-object v11, v0

    .line 535
    new-instance v0, Lradiant/KaraokeAudioProcessor$Hop;

    iget v1, v12, Lradiant/KaraokeAudioProcessor;->generation:I

    iget v2, v12, Lradiant/KaraokeAudioProcessor;->rate:I

    move v6, v5

    invoke-direct/range {v0 .. v11}, Lradiant/KaraokeAudioProcessor$Hop;-><init>(IIJIIIZ[B[B[B)V

    .line 537
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->enqueueHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 538
    return-void
.end method

.method private drainWetToDryOnDisable(I)V
    .registers 21

    .line 881
    move-object/from16 v1, p0

    iget-wide v7, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 882
    iget v0, v1, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 883
    nop

    .line 884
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

    .line 885
    iget-object v2, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 886
    iput-object v3, v1, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    move-object v9, v2

    goto :goto_60

    .line 888
    :cond_2a
    iget-object v2, v1, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v2

    .line 889
    :try_start_2d
    iget-object v4, v1, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v4}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_33
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5e

    .line 890
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lradiant/KaraokeAudioProcessor$Hop;

    .line 891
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

    .line 892
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    .line 893
    nop

    .line 894
    move-object v3, v5

    goto :goto_5e

    .line 896
    :cond_5d
    goto :goto_33

    .line 897
    :cond_5e
    :goto_5e
    monitor-exit v2
    :try_end_5f
    .catchall {:try_start_2d .. :try_end_5f} :catchall_13a

    move-object v9, v3

    .line 899
    :goto_60
    invoke-direct {v1}, Lradiant/KaraokeAudioProcessor;->clearQueuesLocked()V

    .line 901
    iget-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iget-wide v4, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    sub-long/2addr v2, v4

    .line 902
    div-int/lit8 v10, p1, 0x4

    .line 903
    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    int-to-long v13, v10

    add-long/2addr v11, v13

    .line 904
    cmp-long v6, v11, v4

    if-gtz v6, :cond_7e

    .line 905
    iget-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iput-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 906
    invoke-direct {v1, v9}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 907
    return-void

    .line 909
    :cond_7e
    const-wide/16 v15, 0x4

    mul-long v4, v11, v15

    long-to-int v4, v4

    .line 910
    iget-object v5, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    if-eqz v5, :cond_8c

    iget-object v5, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    array-length v5, v5

    if-ge v5, v4, :cond_90

    .line 911
    :cond_8c
    new-array v5, v4, [B

    iput-object v5, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    .line 914
    :cond_90
    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    mul-long/2addr v2, v15

    long-to-int v15, v2

    .line 915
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

    .line 916
    const/4 v2, 0x0

    const/4 v3, 0x4

    if-lez p1, :cond_c0

    .line 917
    iget-object v4, v1, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    iget-object v5, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    mul-int/2addr v10, v3

    invoke-static {v4, v2, v5, v15, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 918
    iget-object v4, v1, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-direct {v1, v4, v2, v10}, Lradiant/KaraokeAudioProcessor;->appendToHistory([BII)V

    .line 919
    iget-wide v4, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    add-long/2addr v4, v13

    iput-wide v4, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 922
    :cond_c0
    if-eqz v9, :cond_11e

    const/4 v4, 0x0

    cmpl-float v4, v17, v4

    if-lez v4, :cond_11e

    .line 923
    iget-wide v4, v9, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    sub-long/2addr v7, v4

    long-to-int v7, v7

    .line 924
    iget v4, v9, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    sub-int/2addr v4, v7

    int-to-long v4, v4

    .line 925
    invoke-static {v4, v5, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    .line 924
    const-wide/16 v10, 0x52b

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v8, v4

    .line 926
    move v10, v2

    :goto_db
    if-ge v10, v8, :cond_118

    .line 927
    int-to-float v4, v10

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    int-to-float v5, v8

    div-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v4

    mul-float v6, v17, v5

    .line 928
    mul-int/lit8 v11, v10, 0x4

    .line 929
    move v4, v2

    :goto_eb
    if-ge v4, v3, :cond_10d

    .line 930
    iget-object v5, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    add-int v12, v11, v4

    invoke-static {v5, v12}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v5

    .line 931
    iget-object v13, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    move v14, v3

    add-int v3, v7, v10

    move-object/from16 v18, v9

    move v9, v2

    move-object/from16 v2, v18

    invoke-direct/range {v1 .. v6}, Lradiant/KaraokeAudioProcessor;->wetSampleAt(Lradiant/KaraokeAudioProcessor$Hop;IIIF)I

    move-result v3

    invoke-static {v13, v12, v3}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 929
    add-int/lit8 v4, v4, 0x2

    move v3, v9

    move-object v9, v2

    move v2, v3

    move v3, v14

    goto :goto_eb

    .line 926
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

    .line 922
    :cond_11e
    move-object/from16 v18, v9

    move v9, v2

    move-object/from16 v2, v18

    .line 935
    :goto_123
    invoke-direct {v1, v2}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 937
    iget-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iput-wide v2, v1, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 938
    invoke-virtual {v1, v0}, Lradiant/KaraokeAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 939
    iget-object v3, v1, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    invoke-virtual {v2, v3, v9, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 940
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 941
    return-void

    .line 897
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

    .line 692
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

    .line 693
    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    invoke-virtual {v1}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v1

    .line 694
    iget-object v3, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    iget-wide v3, v3, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    iget-object v5, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    iget v5, v5, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    int-to-long v9, v5

    add-long/2addr v9, v3

    .line 695
    cmp-long v3, p2, v1

    if-ltz v3, :cond_f6

    cmp-long v3, p2, v9

    if-gez v3, :cond_f6

    .line 696
    int-to-long v3, v7

    sub-long v12, v9, p2

    invoke-static {v3, v4, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    .line 697
    iget-object v4, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    iget-wide v4, v4, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    sub-long v4, p2, v4

    long-to-int v12, v4

    .line 698
    sub-long v1, v9, v1

    long-to-int v1, v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    div-float v13, v2, v1

    .line 699
    mul-int/lit8 v14, v3, 0x4

    .line 700
    invoke-direct {v0, v14}, Lradiant/KaraokeAudioProcessor;->ensureMixScratchCapacity(I)V

    .line 701
    iget-object v4, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 v5, 0x0

    move-wide/from16 v1, p2

    invoke-direct/range {v0 .. v5}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 702
    move v15, v3

    iget v1, v0, Lradiant/KaraokeAudioProcessor;->gainCoef:F

    .line 703
    const/4 v2, 0x0

    move v3, v2

    :goto_5d
    if-ge v3, v15, :cond_cb

    .line 704
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    .line 705
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    .line 706
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 707
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    sub-float/2addr v4, v13

    invoke-static {v8, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 708
    mul-int/lit8 v16, v3, 0x4

    .line 709
    move v4, v3

    move v3, v2

    :goto_8a
    const/4 v5, 0x4

    if-ge v3, v5, :cond_bd

    .line 710
    iget-object v5, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    add-int v11, v16, v3

    invoke-static {v5, v11}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v5

    .line 711
    move/from16 v17, v8

    iget-object v8, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    move/from16 v18, v1

    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    move/from16 v19, v2

    add-int v2, v12, v4

    move/from16 v20, v4

    move v4, v5

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 712
    move-wide/from16 v21, v9

    move/from16 v9, v19

    invoke-direct/range {v0 .. v5}, Lradiant/KaraokeAudioProcessor;->wetSampleAt(Lradiant/KaraokeAudioProcessor$Hop;IIIF)I

    move-result v1

    .line 711
    invoke-static {v8, v11, v1}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 709
    add-int/lit8 v3, v3, 0x2

    move v2, v9

    move/from16 v8, v17

    move/from16 v1, v18

    move/from16 v4, v20

    move-wide/from16 v9, v21

    goto :goto_8a

    .line 703
    :cond_bd
    move/from16 v18, v1

    move/from16 v20, v4

    move/from16 v17, v8

    move-wide/from16 v21, v9

    move v9, v2

    add-int/lit8 v3, v20, 0x1

    move-wide/from16 v9, v21

    goto :goto_5d

    .line 715
    :cond_cb
    move/from16 v17, v8

    move-wide/from16 v21, v9

    move v9, v2

    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    invoke-virtual {v6, v1, v9, v14}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 716
    int-to-long v1, v15

    add-long v1, p2, v1

    cmp-long v3, v1, v21

    if-gez v3, :cond_e2

    iget v3, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    cmpg-float v3, v3, v17

    if-gtz v3, :cond_ee

    .line 717
    :cond_e2
    move/from16 v3, v17

    iput v3, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 718
    iget-object v3, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    invoke-direct {v0, v3}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 719
    const/4 v3, 0x0

    iput-object v3, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 721
    :cond_ee
    if-ge v15, v7, :cond_f5

    .line 722
    sub-int v3, v7, v15

    invoke-direct {v0, v6, v1, v2, v3}, Lradiant/KaraokeAudioProcessor;->emitPureDry(Ljava/nio/ByteBuffer;JI)V

    .line 724
    :cond_f5
    return-void

    .line 726
    :cond_f6
    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    invoke-direct {v0, v1}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 727
    const/4 v3, 0x0

    iput-object v3, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 729
    :cond_fe
    const/4 v3, 0x0

    iput v3, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 730
    invoke-direct/range {p0 .. p4}, Lradiant/KaraokeAudioProcessor;->emitPureDry(Ljava/nio/ByteBuffer;JI)V

    .line 731
    return-void
.end method

.method private emitFrames(Ljava/nio/ByteBuffer;IJZ)V
    .registers 14

    .line 569
    if-eqz p5, :cond_5

    .line 570
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->refreshGainTargets()V

    .line 572
    :cond_5
    nop

    .line 573
    :goto_6
    if-lez p2, :cond_81

    .line 574
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 575
    invoke-direct {p0, v2, v3, p3, p4}, Lradiant/KaraokeAudioProcessor;->chunkCovering(JJ)Lradiant/KaraokeAudioProcessor$Hop;

    move-result-object v4

    .line 577
    if-nez v4, :cond_25

    .line 578
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->dryUntil:J

    .line 579
    int-to-long v4, p2

    const-wide/16 v6, 0x1

    sub-long/2addr v0, v2

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p5, v0

    .line 580
    invoke-direct {p0, p1, v2, v3, p5}, Lradiant/KaraokeAudioProcessor;->emitDry(Ljava/nio/ByteBuffer;JI)V

    .line 581
    move-object v0, p0

    move-object v1, p1

    goto :goto_78

    .line 582
    :cond_25
    iget-wide v0, v4, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    sub-long v0, v2, v0

    long-to-int v5, v0

    .line 583
    iget p5, v4, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    sub-int/2addr p5, v5

    invoke-static {p5, p2}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 584
    iget-object p5, v4, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    const/4 v7, 0x0

    if-nez p5, :cond_3c

    .line 585
    invoke-direct {p0, p1, v2, v3, v6}, Lradiant/KaraokeAudioProcessor;->emitDry(Ljava/nio/ByteBuffer;JI)V

    move-object v0, p0

    move-object v1, p1

    goto :goto_4c

    .line 587
    :cond_3c
    iget-object p5, p0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    if-eqz p5, :cond_47

    .line 588
    iget-object p5, p0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    invoke-direct {p0, p5}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 589
    iput-object v7, p0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 591
    :cond_47
    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lradiant/KaraokeAudioProcessor;->emitMixed(Ljava/nio/ByteBuffer;JLradiant/KaraokeAudioProcessor$Hop;II)V

    .line 593
    :goto_4c
    add-int/2addr v5, v6

    iget p1, v4, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    if-lt v5, p1, :cond_77

    .line 594
    iget-object p1, v0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    if-ne p1, v4, :cond_57

    .line 595
    iput-object v7, v0, Lradiant/KaraokeAudioProcessor;->activeOut:Lradiant/KaraokeAudioProcessor$Hop;

    .line 597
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

    .line 598
    iget-object p1, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    if-eqz p1, :cond_71

    .line 599
    iget-object p1, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    invoke-direct {p0, p1}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 601
    :cond_71
    iput-object v4, v0, Lradiant/KaraokeAudioProcessor;->fadeOutHop:Lradiant/KaraokeAudioProcessor$Hop;

    goto :goto_77

    .line 603
    :cond_74
    invoke-direct {p0, v4}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 607
    :cond_77
    :goto_77
    move p5, v6

    :goto_78
    iget-wide v2, v0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    int-to-long v4, p5

    add-long/2addr v2, v4

    iput-wide v2, v0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 608
    sub-int/2addr p2, p5

    .line 609
    move-object p1, v1

    goto :goto_6

    .line 610
    :cond_81
    move-object v0, p0

    return-void
.end method

.method private emitMixed(Ljava/nio/ByteBuffer;JLradiant/KaraokeAudioProcessor$Hop;II)V
    .registers 28

    .line 772
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-object/from16 v1, p4

    move/from16 v3, p6

    mul-int/lit8 v7, v3, 0x4

    .line 773
    invoke-direct {v0, v7}, Lradiant/KaraokeAudioProcessor;->ensureMixScratchCapacity(I)V

    .line 774
    iget-object v8, v1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    .line 775
    iget-object v9, v1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 776
    const/4 v10, 0x4

    mul-int/lit8 v11, p5, 0x4

    .line 777
    const/4 v2, 0x1

    if-eqz v9, :cond_19

    move v13, v2

    goto :goto_1a

    :cond_19
    const/4 v13, 0x0

    .line 778
    :goto_1a
    iget-boolean v1, v1, Lradiant/KaraokeAudioProcessor$Hop;->isCascadeB:Z

    if-eqz v1, :cond_22

    if-eqz v13, :cond_22

    move v14, v2

    goto :goto_23

    :cond_22
    const/4 v14, 0x0

    .line 780
    :goto_23
    iget v1, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    const/high16 v15, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v15

    const/4 v2, 0x0

    if-ltz v1, :cond_a2

    invoke-direct {v0}, Lradiant/KaraokeAudioProcessor;->gainsSettled()Z

    move-result v1

    if-eqz v1, :cond_a2

    if-eqz v13, :cond_46

    iget v1, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    cmpl-float v1, v1, v15

    if-gez v1, :cond_46

    iget v1, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    cmpl-float v1, v1, v4

    if-nez v1, :cond_43

    goto :goto_46

    :cond_43
    move/from16 p4, v2

    goto :goto_a4

    .line 782
    :cond_46
    :goto_46
    if-nez v13, :cond_4a

    iput v2, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    .line 783
    :cond_4a
    iget v1, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 784
    cmpl-float v16, v1, v15

    if-nez v16, :cond_62

    cmpl-float v16, v4, v15

    if-nez v16, :cond_62

    cmpl-float v16, v5, v15

    if-nez v16, :cond_62

    .line 785
    move-wide/from16 v1, p2

    invoke-direct {v0, v6, v1, v2, v3}, Lradiant/KaraokeAudioProcessor;->emitPureDry(Ljava/nio/ByteBuffer;JI)V

    .line 786
    return-void

    .line 788
    :cond_62
    if-nez v14, :cond_74

    cmpl-float v16, v1, v2

    if-nez v16, :cond_74

    cmpl-float v16, v4, v15

    if-nez v16, :cond_74

    cmpl-float v16, v5, v15

    if-nez v16, :cond_74

    .line 789
    invoke-virtual {v6, v8, v11, v7}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 790
    return-void

    .line 792
    :cond_74
    if-eqz v14, :cond_8e

    move/from16 p4, v2

    iget v2, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    cmpl-float v2, v2, v15

    if-ltz v2, :cond_90

    cmpl-float v2, v1, p4

    if-nez v2, :cond_90

    cmpl-float v2, v4, v15

    if-nez v2, :cond_90

    cmpl-float v2, v5, p4

    if-nez v2, :cond_90

    .line 793
    invoke-virtual {v6, v8, v11, v7}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 794
    return-void

    .line 792
    :cond_8e
    move/from16 p4, v2

    .line 796
    :cond_90
    if-eqz v13, :cond_a4

    cmpl-float v1, v1, p4

    if-nez v1, :cond_a4

    cmpl-float v1, v4, p4

    if-nez v1, :cond_a4

    cmpl-float v1, v5, v15

    if-nez v1, :cond_a4

    .line 797
    invoke-virtual {v6, v9, v11, v7}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 798
    return-void

    .line 780
    :cond_a2
    move/from16 p4, v2

    .line 802
    :cond_a4
    :goto_a4
    iget-object v4, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 v5, 0x0

    move-wide/from16 v1, p2

    move/from16 v12, p4

    invoke-direct/range {v0 .. v5}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 803
    iget v1, v0, Lradiant/KaraokeAudioProcessor;->gainCoef:F

    .line 804
    const/4 v2, 0x0

    :goto_b1
    if-ge v2, v3, :cond_1b1

    .line 805
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    .line 806
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    .line 807
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    invoke-static {v4, v5, v1}, Lradiant/KaraokeAudioProcessor;->smooth(FFF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 808
    if-eqz v13, :cond_e5

    .line 809
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    cmpg-float v4, v4, v15

    if-gez v4, :cond_e7

    .line 810
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->instStep:F

    add-float/2addr v4, v5

    invoke-static {v15, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    goto :goto_e7

    .line 813
    :cond_e5
    iput v12, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    .line 815
    :cond_e7
    :goto_e7
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    cmpg-float v4, v4, v15

    if-gez v4, :cond_f8

    .line 816
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->wetStep:F

    add-float/2addr v4, v5

    invoke-static {v15, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    .line 818
    :cond_f8
    iget v4, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    iget v5, v0, Lradiant/KaraokeAudioProcessor;->smLead:F

    sub-float/2addr v5, v15

    mul-float/2addr v4, v5

    add-float/2addr v4, v15

    .line 819
    iget v5, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    iget v12, v0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    sub-float/2addr v12, v15

    mul-float/2addr v5, v12

    add-float/2addr v5, v15

    .line 820
    iget v12, v0, Lradiant/KaraokeAudioProcessor;->wetMix:F

    move/from16 v16, v15

    iget v15, v0, Lradiant/KaraokeAudioProcessor;->smInst:F

    sub-float v15, v15, v16

    mul-float/2addr v12, v15

    add-float v12, v12, v16

    .line 821
    mul-int/lit8 v15, v2, 0x4

    .line 822
    add-int v17, v11, v15

    .line 823
    if-eqz v14, :cond_15f

    .line 824
    sub-float v18, v12, v4

    .line 825
    sub-float v19, v5, v4

    iget v10, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    sub-float v10, v16, v10

    sub-float/2addr v12, v5

    mul-float/2addr v10, v12

    add-float v19, v19, v10

    .line 826
    const/4 v5, 0x0

    :goto_124
    const/4 v10, 0x4

    if-ge v5, v10, :cond_15a

    .line 827
    iget-object v10, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    add-int v12, v15, v5

    invoke-static {v10, v12}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v10

    int-to-float v10, v10

    .line 828
    move/from16 p2, v1

    add-int v1, v17, v5

    move/from16 p3, v2

    invoke-static {v8, v1}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v2

    int-to-float v2, v2

    .line 829
    invoke-static {v9, v1}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v1

    int-to-float v1, v1

    .line 830
    move/from16 v20, v1

    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    mul-float/2addr v10, v4

    mul-float v20, v20, v18

    add-float v10, v10, v20

    mul-float v2, v2, v19

    add-float/2addr v10, v2

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v12, v2}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 826
    add-int/lit8 v5, v5, 0x2

    move/from16 v1, p2

    move/from16 v2, p3

    goto :goto_124

    .line 832
    :cond_15a
    move/from16 p2, v1

    move/from16 p3, v2

    goto :goto_1a7

    .line 833
    :cond_15f
    move/from16 p2, v1

    move/from16 p3, v2

    .line 834
    sub-float v1, v5, v4

    .line 835
    sub-float/2addr v12, v5

    .line 836
    const/4 v2, 0x0

    :goto_167
    const/4 v10, 0x4

    if-ge v2, v10, :cond_1a7

    .line 837
    iget-object v5, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    add-int v10, v15, v2

    invoke-static {v5, v10}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v5

    int-to-float v5, v5

    .line 838
    move/from16 v18, v1

    add-int v1, v17, v2

    move/from16 v19, v2

    invoke-static {v8, v1}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v2

    int-to-float v2, v2

    .line 839
    nop

    .line 840
    if-eqz v13, :cond_190

    .line 841
    move/from16 v20, v2

    iget v2, v0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    invoke-static {v9, v1}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v1, v20

    mul-float/2addr v2, v1

    add-float v2, v20, v2

    goto :goto_192

    .line 840
    :cond_190
    move/from16 v20, v2

    .line 843
    :goto_192
    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    mul-float/2addr v5, v4

    mul-float v20, v20, v18

    add-float v5, v5, v20

    mul-float/2addr v2, v12

    add-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v10, v2}, Lradiant/KaraokeAudioProcessor;->putSample([BII)V

    .line 836
    add-int/lit8 v2, v19, 0x2

    move/from16 v1, v18

    goto :goto_167

    .line 804
    :cond_1a7
    :goto_1a7
    add-int/lit8 v2, p3, 0x1

    move/from16 v1, p2

    move/from16 v15, v16

    const/4 v10, 0x4

    const/4 v12, 0x0

    goto/16 :goto_b1

    .line 847
    :cond_1b1
    iget-object v1, v0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 v2, 0x0

    invoke-virtual {v6, v1, v2, v7}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 848
    return-void
.end method

.method private emitPureDry(Ljava/nio/ByteBuffer;JI)V
    .registers 12

    .line 685
    mul-int/lit8 v0, p4, 0x4

    .line 686
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->ensureMixScratchCapacity(I)V

    .line 687
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 v6, 0x0

    move-object v1, p0

    move-wide v2, p2

    move v4, p4

    invoke-direct/range {v1 .. v6}, Lradiant/KaraokeAudioProcessor;->readHistoryWindow(JI[BI)V

    .line 688
    iget-object p2, v1, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 689
    return-void
.end method

.method private enqueueHop(Lradiant/KaraokeAudioProcessor$Hop;)V
    .registers 5

    .line 551
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v0

    .line 552
    :try_start_3
    iget v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iget v2, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v1, v2, :cond_1b

    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 553
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 554
    iget-object p1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 555
    monitor-exit v0

    return-void

    .line 557
    :cond_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_20

    .line 558
    invoke-direct {p0, p1}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 559
    return-void

    .line 557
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

    .line 1159
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    array-length v0, v0

    if-ge v0, p1, :cond_9

    .line 1160
    new-array p1, p1, [B

    iput-object p1, p0, Lradiant/KaraokeAudioProcessor;->mixSliceScratch:[B

    .line 1162
    :cond_9
    return-void
.end method

.method private ensureScratchCapacity(I)V
    .registers 3

    .line 1153
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    array-length v0, v0

    if-ge v0, p1, :cond_9

    .line 1154
    new-array p1, p1, [B

    iput-object p1, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    .line 1156
    :cond_9
    return-void
.end method

.method private declared-synchronized ensureWorkerStarted()V
    .registers 5

    monitor-enter p0

    .line 207
    :try_start_1
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->workerStarted:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_1e

    if-eqz v0, :cond_7

    .line 208
    monitor-exit p0

    return-void

    .line 210
    :cond_7
    const/4 v0, 0x1

    :try_start_8
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->workerStarted:Z

    .line 211
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lradiant/KaraokeAudioProcessor$1;

    invoke-direct {v2, p0}, Lradiant/KaraokeAudioProcessor$1;-><init>(Lradiant/KaraokeAudioProcessor;)V

    const-string v3, "Karaoke-HTP-Worker"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 217
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 218
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_1e

    .line 219
    monitor-exit p0

    return-void

    .line 206
    :catchall_1e
    move-exception v0

    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw v0
.end method

.method private finishSeparatedHop(Lradiant/KaraokeAudioProcessor$Hop;I)V
    .registers 12

    .line 327
    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_8

    move v0, v2

    goto :goto_9

    :cond_8
    move v0, v1

    .line 328
    :goto_9
    and-int/lit8 v3, p2, 0x2

    if-eqz v3, :cond_13

    iget-object v3, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    if-eqz v3, :cond_13

    move v3, v2

    goto :goto_14

    :cond_13
    move v3, v1

    .line 329
    :goto_14
    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_1c

    if-eqz v3, :cond_1c

    move p2, v2

    goto :goto_1d

    :cond_1c
    move p2, v1

    .line 330
    :goto_1d
    const/4 v4, -0x1

    const/4 v5, 0x0

    if-nez v0, :cond_3a

    if-nez p2, :cond_3a

    .line 331
    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    invoke-virtual {p2, v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 332
    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-virtual {p2, v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 333
    iput-object v5, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    .line 334
    iput-object v5, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 335
    iput-boolean v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->isCascadeB:Z

    .line 336
    iput v4, p0, Lradiant/KaraokeAudioProcessor;->workerPrevGen:I

    .line 337
    return-void

    .line 339
    :cond_3a
    iput-boolean p2, p1, Lradiant/KaraokeAudioProcessor$Hop;->isCascadeB:Z

    .line 340
    if-nez v3, :cond_4b

    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    if-eqz v0, :cond_4b

    .line 341
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v6, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-virtual {v0, v6}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 342
    iput-object v5, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 344
    :cond_4b
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->workerPrevGen:I

    iget v5, p1, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    if-ne v0, v5, :cond_5a

    iget-wide v5, p0, Lradiant/KaraokeAudioProcessor;->workerPrevEnd:J

    iget-wide v7, p1, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    cmp-long v0, v5, v7

    if-nez v0, :cond_5a

    goto :goto_5b

    :cond_5a
    move v2, v1

    .line 345
    :goto_5b
    iget v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    const/16 v5, 0x200

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 346
    if-eqz v2, :cond_7d

    .line 347
    iget-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->workerPrevIsB:Z

    if-ne v2, p2, :cond_70

    .line 348
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailK:[B

    iget-object v6, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    invoke-static {v2, v6, v0}, Lradiant/KaraokeAudioProcessor;->crossfadeInPlace([B[BI)V

    .line 350
    :cond_70
    if-eqz v3, :cond_7d

    iget-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->workerPrevHasI:Z

    if-eqz v2, :cond_7d

    .line 351
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailI:[B

    iget-object v6, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-static {v2, v6, v0}, Lradiant/KaraokeAudioProcessor;->crossfadeInPlace([B[BI)V

    .line 354
    :cond_7d
    iget v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    iget v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    add-int/2addr v2, v5

    if-lt v0, v2, :cond_ad

    .line 355
    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    iget v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    mul-int/lit8 v2, v2, 0x4

    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailK:[B

    const/16 v5, 0x800

    invoke-static {v0, v2, v4, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 356
    if-eqz v3, :cond_9e

    .line 357
    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    iget v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    mul-int/lit8 v2, v2, 0x4

    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->workerPrevTailI:[B

    invoke-static {v0, v2, v4, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 359
    :cond_9e
    iget v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->workerPrevGen:I

    .line 360
    invoke-virtual {p1}, Lradiant/KaraokeAudioProcessor$Hop;->endFrame()J

    move-result-wide v0

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->workerPrevEnd:J

    .line 361
    iput-boolean v3, p0, Lradiant/KaraokeAudioProcessor;->workerPrevHasI:Z

    .line 362
    iput-boolean p2, p0, Lradiant/KaraokeAudioProcessor;->workerPrevIsB:Z

    goto :goto_af

    .line 364
    :cond_ad
    iput v4, p0, Lradiant/KaraokeAudioProcessor;->workerPrevGen:I

    .line 366
    :goto_af
    return-void
.end method

.method private gainsSettled()Z
    .registers 3

    .line 762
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

    .line 541
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v0

    .line 542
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

    .line 543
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

    .line 544
    monitor-exit v0

    return v3

    .line 546
    :cond_35
    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result p1

    monitor-exit v0

    return p1

    .line 547
    :catchall_3b
    move-exception p1

    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_3b

    throw p1
.end method

.method private static isSupportedEncoding(I)Z
    .registers 2

    .line 429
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

    .line 407
    const/16 v0, -0x8000

    if-ge p2, v0, :cond_6

    :goto_4
    move p2, v0

    goto :goto_b

    :cond_6
    const/16 v0, 0x7fff

    if-le p2, v0, :cond_b

    goto :goto_4

    .line 408
    :cond_b
    :goto_b
    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 409
    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 410
    return-void
.end method

.method private readHistoryWindow(JI[BI)V
    .registers 11

    .line 1036
    mul-int/lit8 v0, p3, 0x4

    .line 1037
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    const/4 v2, 0x0

    if-eqz v1, :cond_58

    if-gtz p3, :cond_a

    goto :goto_58

    .line 1041
    :cond_a
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iget v3, p0, Lradiant/KaraokeAudioProcessor;->ringFrames:I

    int-to-long v3, v3

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 1042
    nop

    .line 1043
    cmp-long v3, p1, v0

    if-gez v3, :cond_33

    .line 1044
    int-to-long v3, p3

    sub-long/2addr v0, p1

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 1045
    mul-int/lit8 v1, v0, 0x4

    .line 1046
    move v3, v2

    :goto_25
    if-ge v3, v1, :cond_2e

    add-int v4, p5, v3

    aput-byte v2, p4, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    .line 1047
    :cond_2e
    add-int/2addr v1, v2

    .line 1048
    int-to-long v3, v0

    add-long/2addr p1, v3

    .line 1049
    sub-int/2addr p3, v0

    goto :goto_34

    .line 1043
    :cond_33
    move v1, v2

    .line 1051
    :goto_34
    if-gtz p3, :cond_37

    return-void

    .line 1053
    :cond_37
    mul-int/lit8 p3, p3, 0x4

    .line 1054
    const-wide/16 v3, 0x4

    mul-long/2addr p1, v3

    iget v0, p0, Lradiant/KaraokeAudioProcessor;->ringBytes:I

    int-to-long v3, v0

    rem-long/2addr p1, v3

    long-to-int p1, p1

    .line 1055
    iget p2, p0, Lradiant/KaraokeAudioProcessor;->ringBytes:I

    sub-int/2addr p2, p1

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 1056
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    add-int/2addr p5, v1

    invoke-static {v0, p1, p4, p5, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1057
    if-ge p2, p3, :cond_57

    .line 1058
    iget-object p1, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    add-int/2addr p5, p2

    sub-int/2addr p3, p2

    invoke-static {p1, v2, p4, p5, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1060
    :cond_57
    return-void

    .line 1038
    :cond_58
    :goto_58
    move p1, v2

    :goto_59
    if-ge p1, v0, :cond_62

    add-int p2, p5, p1

    aput-byte v2, p4, p2

    add-int/lit8 p1, p1, 0x1

    goto :goto_59

    .line 1039
    :cond_62
    return-void
.end method

.method private refreshGainTargets()V
    .registers 6

    .line 734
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

    .line 735
    :goto_12
    iget v1, p0, Lradiant/KaraokeAudioProcessor;->coefRate:I

    if-eq v0, v1, :cond_40

    .line 736
    iput v0, p0, Lradiant/KaraokeAudioProcessor;->coefRate:I

    .line 737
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

    .line 738
    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float v2, v1, v2

    iput v2, p0, Lradiant/KaraokeAudioProcessor;->instStep:F

    .line 739
    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr v1, v0

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->wetStep:F

    .line 741
    :cond_40
    const/4 v0, 0x0

    invoke-static {v0}, Lradiant/KaraokeBridge;->getEffectiveGain(I)F

    move-result v0

    invoke-static {v0}, Lradiant/KaraokeAudioProcessor;->clamp01(F)F

    move-result v0

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    .line 742
    const/4 v0, 0x1

    invoke-static {v0}, Lradiant/KaraokeBridge;->getEffectiveGain(I)F

    move-result v1

    invoke-static {v1}, Lradiant/KaraokeAudioProcessor;->clamp01(F)F

    move-result v1

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    .line 743
    const/4 v1, 0x2

    invoke-static {v1}, Lradiant/KaraokeBridge;->getEffectiveGain(I)F

    move-result v1

    invoke-static {v1}, Lradiant/KaraokeAudioProcessor;->clamp01(F)F

    move-result v1

    iput v1, p0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    .line 744
    iget-boolean v1, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    if-nez v1, :cond_73

    .line 745
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    .line 746
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->tgtLead:F

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smLead:F

    .line 747
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->tgtBacking:F

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    .line 748
    iget v0, p0, Lradiant/KaraokeAudioProcessor;->tgtInst:F

    iput v0, p0, Lradiant/KaraokeAudioProcessor;->smInst:F

    .line 750
    :cond_73
    return-void
.end method

.method private releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V
    .registers 4

    .line 369
    if-nez p1, :cond_3

    return-void

    .line 370
    :cond_3
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    invoke-virtual {v0, v1}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 371
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    invoke-virtual {v0, v1}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 372
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-virtual {v0, v1}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 373
    const/4 v0, 0x0

    iput-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    .line 374
    iput-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    .line 375
    iput-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 376
    return-void
.end method

.method private static sampleAt([BI)I
    .registers 3

    .line 403
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private separate(Lradiant/KaraokeAudioProcessor$Hop;Z)I
    .registers 14

    .line 275
    iget v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->rate:I

    const v1, 0xac44

    if-ne v0, v1, :cond_1a

    .line 276
    iget-object v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    iget v4, p1, Lradiant/KaraokeAudioProcessor$Hop;->outStartInWindow:I

    iget v5, p1, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    iget-object v7, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    iget-object v8, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    const v3, 0xff000

    move v6, p2

    invoke-static/range {v2 .. v8}, Lradiant/KaraokeBridge;->separateStems([BIIIZ[B[B)I

    move-result p1

    return p1

    .line 279
    :cond_1a
    move v4, p2

    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->resampler:Lradiant/KaraokeResampler;

    if-eqz p2, :cond_27

    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->resampler:Lradiant/KaraokeResampler;

    iget p2, p2, Lradiant/KaraokeResampler;->rate:I

    iget v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->rate:I

    if-eq p2, v0, :cond_55

    .line 280
    :cond_27
    iget p2, p1, Lradiant/KaraokeAudioProcessor$Hop;->rate:I

    invoke-static {p2}, Lradiant/KaraokeResampler;->create(I)Lradiant/KaraokeResampler;

    move-result-object p2

    iput-object p2, p0, Lradiant/KaraokeAudioProcessor;->resampler:Lradiant/KaraokeResampler;

    .line 281
    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->resampler:Lradiant/KaraokeResampler;

    if-nez p2, :cond_55

    .line 282
    iget p1, p1, Lradiant/KaraokeAudioProcessor$Hop;->rate:I

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unsupported sample rate "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "; playing dry"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RLKaraokeAudio"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    const/4 p1, 0x0

    return p1

    .line 286
    :cond_55
    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->modelWindow:[B

    if-nez p2, :cond_60

    const p2, 0xff000

    new-array p2, p2, [B

    iput-object p2, p0, Lradiant/KaraokeAudioProcessor;->modelWindow:[B

    .line 287
    :cond_60
    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->resampler:Lradiant/KaraokeResampler;

    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    iget-object v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    array-length v1, v1

    div-int/lit8 v1, v1, 0x4

    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->modelWindow:[B

    const v3, 0x3fc00

    invoke-virtual {p2, v0, v1, v2, v3}, Lradiant/KaraokeResampler;->toModel([BI[BI)V

    .line 288
    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->resampler:Lradiant/KaraokeResampler;

    iget v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->outStartInWindow:I

    invoke-virtual {p2, v0}, Lradiant/KaraokeResampler;->modelStart(I)I

    move-result v7

    .line 289
    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->resampler:Lradiant/KaraokeResampler;

    iget v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->outStartInWindow:I

    iget v1, p1, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    add-int/2addr v0, v1

    invoke-virtual {p2, v0, v3}, Lradiant/KaraokeResampler;->modelEnd(II)I

    move-result p2

    sub-int v6, p2, v7

    .line 290
    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->modelK:[B

    array-length p2, p2

    mul-int/lit8 v0, v6, 0x4

    if-ge p2, v0, :cond_91

    new-array p2, v0, [B

    iput-object p2, p0, Lradiant/KaraokeAudioProcessor;->modelK:[B

    .line 291
    :cond_91
    if-eqz v4, :cond_9c

    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->modelI:[B

    array-length p2, p2

    if-ge p2, v0, :cond_9c

    new-array p2, v0, [B

    iput-object p2, p0, Lradiant/KaraokeAudioProcessor;->modelI:[B

    .line 292
    :cond_9c
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->modelWindow:[B

    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->modelK:[B

    .line 293
    if-eqz v4, :cond_a5

    iget-object p2, p0, Lradiant/KaraokeAudioProcessor;->modelI:[B

    goto :goto_a6

    :cond_a5
    const/4 p2, 0x0

    .line 292
    :goto_a6
    const v1, 0xff000

    move v3, v6

    move v2, v7

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Lradiant/KaraokeBridge;->separateStems([BIIIZ[B[B)I

    move-result p2

    .line 294
    move v6, v3

    and-int/lit8 v0, p2, 0x5

    if-eqz v0, :cond_c2

    .line 295
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->resampler:Lradiant/KaraokeResampler;

    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->modelK:[B

    iget-object v8, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    iget v9, p1, Lradiant/KaraokeAudioProcessor$Hop;->outStartInWindow:I

    iget v10, p1, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    invoke-virtual/range {v4 .. v10}, Lradiant/KaraokeResampler;->toStream([BII[BII)V

    .line 297
    :cond_c2
    and-int/lit8 v0, p2, 0x2

    if-eqz v0, :cond_d7

    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    if-eqz v0, :cond_d7

    .line 298
    iget-object v4, p0, Lradiant/KaraokeAudioProcessor;->resampler:Lradiant/KaraokeResampler;

    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->modelI:[B

    iget-object v8, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    iget v9, p1, Lradiant/KaraokeAudioProcessor$Hop;->outStartInWindow:I

    iget v10, p1, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    invoke-virtual/range {v4 .. v10}, Lradiant/KaraokeResampler;->toStream([BII[BII)V

    .line 300
    :cond_d7
    return p2
.end method

.method private static smooth(FFF)F
    .registers 4

    .line 851
    cmpl-float v0, p0, p1

    if-nez v0, :cond_5

    return p0

    .line 852
    :cond_5
    sub-float v0, p1, p0

    mul-float/2addr v0, p2

    add-float/2addr p0, v0

    .line 853
    sub-float p2, p1, p0

    .line 854
    const v0, 0x38d1b717    # 1.0E-4f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_1a

    const v0, -0x472e48e9    # -1.0E-4f

    cmpl-float p2, p2, v0

    if-lez p2, :cond_1a

    return p1

    .line 855
    :cond_1a
    return p0
.end method

.method private wetSampleAt(Lradiant/KaraokeAudioProcessor$Hop;IIIF)I
    .registers 11

    .line 860
    mul-int/lit8 p2, p2, 0x4

    add-int/2addr p2, p3

    .line 861
    iget p3, p0, Lradiant/KaraokeAudioProcessor;->smLead:F

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p3, v0

    mul-float/2addr p3, p5

    add-float/2addr p3, v0

    .line 862
    iget v1, p0, Lradiant/KaraokeAudioProcessor;->smBacking:F

    sub-float/2addr v1, v0

    mul-float/2addr v1, p5

    add-float/2addr v1, v0

    .line 863
    iget v2, p0, Lradiant/KaraokeAudioProcessor;->smInst:F

    sub-float/2addr v2, v0

    mul-float/2addr p5, v2

    add-float/2addr p5, v0

    .line 864
    iget-boolean v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->isCascadeB:Z

    if-eqz v2, :cond_3f

    iget-object v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    if-eqz v2, :cond_3f

    .line 865
    iget-object v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    invoke-static {v2, p2}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v2

    int-to-float v2, v2

    .line 866
    iget-object p1, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-static {p1, p2}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result p1

    int-to-float p1, p1

    .line 867
    sub-float p2, p5, p3

    .line 868
    sub-float v3, v1, p3

    iget v4, p0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    sub-float/2addr v0, v4

    sub-float/2addr p5, v1

    mul-float/2addr v0, p5

    add-float/2addr v3, v0

    .line 869
    int-to-float p4, p4

    mul-float/2addr p3, p4

    mul-float/2addr p2, p1

    add-float/2addr p3, p2

    mul-float/2addr v3, v2

    add-float/2addr p3, v3

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1

    .line 871
    :cond_3f
    iget-object v0, p1, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    invoke-static {v0, p2}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result v0

    int-to-float v0, v0

    .line 872
    nop

    .line 873
    iget-object v2, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    if-eqz v2, :cond_58

    .line 874
    iget v2, p0, Lradiant/KaraokeAudioProcessor;->instAvail:F

    iget-object p1, p1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    invoke-static {p1, p2}, Lradiant/KaraokeAudioProcessor;->sampleAt([BI)I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr p1, v0

    mul-float/2addr v2, p1

    add-float/2addr v2, v0

    goto :goto_59

    .line 873
    :cond_58
    move v2, v0

    .line 876
    :goto_59
    int-to-float p1, p4

    mul-float/2addr p1, p3

    sub-float p2, v1, p3

    mul-float/2addr p2, v0

    add-float/2addr p1, p2

    sub-float/2addr p5, v1

    mul-float/2addr p5, v2

    add-float/2addr p1, p5

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private workerLoop()V
    .registers 8

    .line 224
    nop

    :goto_1
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v0

    .line 225
    :goto_4
    :try_start_4
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_af

    if-eqz v1, :cond_15

    .line 227
    :try_start_c
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_11} :catch_12
    .catchall {:try_start_c .. :try_end_11} :catchall_af

    .line 230
    goto :goto_4

    .line 228
    :catch_12
    move-exception v1

    .line 229
    :try_start_13
    monitor-exit v0

    return-void

    .line 232
    :cond_15
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->pendingQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lradiant/KaraokeAudioProcessor$Hop;

    .line 233
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 234
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 235
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_13 .. :try_end_25} :catchall_af

    .line 236
    iget v0, v1, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iget v2, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    const/4 v3, 0x0

    if-eq v0, v2, :cond_3e

    .line 237
    invoke-direct {p0, v1}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 238
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v0

    .line 239
    :try_start_32
    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 240
    iget-object v1, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 241
    monitor-exit v0

    .line 242
    goto :goto_1

    .line 241
    :catchall_3b
    move-exception v1

    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_32 .. :try_end_3d} :catchall_3b

    throw v1

    .line 247
    :cond_3e
    const/4 v0, 0x0

    :try_start_3f
    iget-boolean v2, v1, Lradiant/KaraokeAudioProcessor$Hop;->needInst:Z

    if-nez v2, :cond_4c

    invoke-static {}, Lradiant/KaraokeBridge;->needsInstPass()Z

    move-result v2

    if-eqz v2, :cond_4a

    goto :goto_4c

    :cond_4a
    move v2, v0

    goto :goto_4d

    :cond_4c
    :goto_4c
    const/4 v2, 0x1

    .line 248
    :goto_4d
    if-eqz v2, :cond_5b

    iget-object v4, v1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    if-nez v4, :cond_5b

    .line 249
    iget v4, v1, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    invoke-direct {p0, v4}, Lradiant/KaraokeAudioProcessor;->acquireStem(I)[B

    move-result-object v4

    iput-object v4, v1, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 251
    :cond_5b
    invoke-direct {p0, v1, v2}, Lradiant/KaraokeAudioProcessor;->separate(Lradiant/KaraokeAudioProcessor$Hop;Z)I

    move-result v0
    :try_end_5f
    .catchall {:try_start_3f .. :try_end_5f} :catchall_60

    .line 256
    goto :goto_7e

    .line 252
    :catchall_60
    move-exception v2

    .line 254
    const-string v4, "RLKaraokeAudio"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "separateStems threw: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    nop

    .line 257
    :goto_7e
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    iget-object v4, v1, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    invoke-virtual {v2, v4}, Lradiant/KaraokeAudioProcessor$BufferPool;->release([B)V

    .line 258
    iput-object v3, v1, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    .line 259
    invoke-direct {p0, v1, v0}, Lradiant/KaraokeAudioProcessor;->finishSeparatedHop(Lradiant/KaraokeAudioProcessor$Hop;I)V

    .line 261
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    monitor-enter v2

    .line 262
    :try_start_8d
    iput-object v3, p0, Lradiant/KaraokeAudioProcessor;->busyHop:Lradiant/KaraokeAudioProcessor$Hop;

    .line 263
    iget v0, v1, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    iget v3, p0, Lradiant/KaraokeAudioProcessor;->generation:I

    if-ne v0, v3, :cond_a1

    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_a1

    .line 264
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->readyQueue:Ljava/util/LinkedList;

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    goto :goto_a4

    .line 266
    :cond_a1
    invoke-direct {p0, v1}, Lradiant/KaraokeAudioProcessor;->releaseHop(Lradiant/KaraokeAudioProcessor$Hop;)V

    .line 268
    :goto_a4
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->queueLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 269
    monitor-exit v2

    .line 270
    goto/16 :goto_1

    .line 269
    :catchall_ac
    move-exception v0

    monitor-exit v2
    :try_end_ae
    .catchall {:try_start_8d .. :try_end_ae} :catchall_ac

    throw v0

    .line 235
    :catchall_af
    move-exception v1

    :try_start_b0
    monitor-exit v0
    :try_end_b1
    .catchall {:try_start_b0 .. :try_end_b1} :catchall_af

    throw v1
.end method


# virtual methods
.method public onConfigure(Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)Landroidx/media3/common/audio/AudioProcessor$AudioFormat;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/audio/AudioProcessor$UnhandledAudioFormatException;
        }
    .end annotation

    .line 416
    if-eqz p1, :cond_4d

    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_8

    goto :goto_4d

    .line 419
    :cond_8
    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    invoke-static {v0}, Lradiant/KaraokeAudioProcessor;->isSupportedEncoding(I)Z

    move-result v0

    if-nez v0, :cond_13

    .line 420
    sget-object p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->NOT_SET:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    return-object p1

    .line 422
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

    .line 425
    new-instance v0, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget p1, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-direct {v0, p1, v1, v1}, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;-><init>(III)V

    return-object v0

    .line 417
    :cond_4d
    :goto_4d
    sget-object p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->NOT_SET:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    return-object p1
.end method

.method public onFlush()V
    .registers 3

    .line 973
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->clearQueuesLocked()V

    .line 974
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->inputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->inputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget v0, v0, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->applyRate(I)V

    .line 975
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 976
    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 977
    iput-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 978
    return-void
.end method

.method public onQueueEndOfStream()V
    .registers 10

    .line 945
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    if-eqz v0, :cond_11

    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_11

    .line 946
    const/4 v0, 0x0

    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 947
    invoke-direct {p0, v0}, Lradiant/KaraokeAudioProcessor;->drainWetToDryOnDisable(I)V

    .line 948
    return-void

    .line 950
    :cond_11
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    sub-long/2addr v0, v2

    .line 951
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_1d

    .line 952
    return-void

    .line 954
    :cond_1d
    const-wide/16 v2, 0x4

    mul-long/2addr v2, v0

    long-to-int v2, v2

    .line 955
    invoke-virtual {p0, v2}, Lradiant/KaraokeAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 956
    iget-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    if-eqz v2, :cond_3f

    .line 960
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v5, 0x5dc

    add-long v6, v2, v5

    .line 961
    const-wide/high16 v2, -0x8000000000000000L

    iput-wide v2, p0, Lradiant/KaraokeAudioProcessor;->noWaitBeforeFrame:J

    .line 962
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->dispatchTail()V

    .line 963
    long-to-int v5, v0

    const/4 v8, 0x1

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lradiant/KaraokeAudioProcessor;->emitFrames(Ljava/nio/ByteBuffer;IJZ)V

    .line 964
    goto :goto_4a

    .line 965
    :cond_3f
    move-object v3, p0

    iget-wide v5, v3, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    long-to-int v0, v0

    invoke-direct {p0, v4, v5, v6, v0}, Lradiant/KaraokeAudioProcessor;->emitPureDry(Ljava/nio/ByteBuffer;JI)V

    .line 966
    iget-wide v0, v3, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iput-wide v0, v3, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 968
    :goto_4a
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 969
    return-void
.end method

.method public onReset()V
    .registers 3

    .line 982
    invoke-virtual {p0}, Lradiant/KaraokeAudioProcessor;->onFlush()V

    .line 983
    const/4 v0, 0x0

    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 984
    const/4 v1, 0x0

    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->dryHistory:[B

    .line 985
    iput-object v1, p0, Lradiant/KaraokeAudioProcessor;->drainScratch:[B

    .line 986
    iput-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    .line 987
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->windowPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->clear()V

    .line 988
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->stemPool:Lradiant/KaraokeAudioProcessor$BufferPool;

    invoke-virtual {v0}, Lradiant/KaraokeAudioProcessor$BufferPool;->clear()V

    .line 989
    return-void
.end method

.method public queueInput(Ljava/nio/ByteBuffer;)V
    .registers 11

    .line 439
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 440
    const/4 v1, 0x0

    if-lez v0, :cond_c

    invoke-direct {p0, p1}, Lradiant/KaraokeAudioProcessor;->convertInputToPcm16(Ljava/nio/ByteBuffer;)I

    move-result p1

    goto :goto_d

    :cond_c
    move p1, v1

    .line 441
    :goto_d
    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v0

    .line 443
    if-nez v0, :cond_40

    .line 444
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    if-eqz v0, :cond_1d

    .line 445
    iput-boolean v1, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 446
    invoke-direct {p0, p1}, Lradiant/KaraokeAudioProcessor;->drainWetToDryOnDisable(I)V

    .line 447
    return-void

    .line 449
    :cond_1d
    if-lez p1, :cond_3f

    .line 450
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-direct {p0, v0, v1, p1}, Lradiant/KaraokeAudioProcessor;->appendToHistory([BII)V

    .line 451
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    div-int/lit8 v0, p1, 0x4

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 452
    iget-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    iput-wide v2, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    .line 453
    invoke-virtual {p0, p1}, Lradiant/KaraokeAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 454
    iget-object v2, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-virtual {v0, v2, v1, p1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 455
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 457
    :cond_3f
    return-void

    .line 460
    :cond_40
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->ensureWorkerStarted()V

    .line 461
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    const/4 v2, 0x1

    if-nez v0, :cond_53

    .line 462
    iput-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->wasEnabled:Z

    .line 463
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->clearQueuesLocked()V

    .line 464
    iget-wide v3, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    iput-wide v3, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    .line 465
    iput-boolean v1, p0, Lradiant/KaraokeAudioProcessor;->gainsInit:Z

    .line 468
    :cond_53
    if-lez p1, :cond_8b

    .line 469
    nop

    .line 470
    :goto_56
    if-ge v1, p1, :cond_8b

    .line 471
    iget-wide v3, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    iget v0, p0, Lradiant/KaraokeAudioProcessor;->leadFrames:I

    int-to-long v5, v0

    add-long/2addr v3, v5

    .line 472
    iget-wide v5, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    sub-long v5, v3, v5

    .line 473
    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-lez v0, :cond_81

    .line 474
    const-wide/16 v7, 0x4

    mul-long/2addr v5, v7

    sub-int v0, p1, v1

    int-to-long v7, v0

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v0, v5

    .line 475
    iget-object v5, p0, Lradiant/KaraokeAudioProcessor;->scratchPcm16:[B

    invoke-direct {p0, v5, v1, v0}, Lradiant/KaraokeAudioProcessor;->appendToHistory([BII)V

    .line 476
    iget-wide v5, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    div-int/lit8 v7, v0, 0x4

    int-to-long v7, v7

    add-long/2addr v5, v7

    iput-wide v5, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    .line 477
    add-int/2addr v1, v0

    .line 479
    :cond_81
    iget-wide v5, p0, Lradiant/KaraokeAudioProcessor;->totalFramesIn:J

    cmp-long v0, v5, v3

    if-ltz v0, :cond_8a

    .line 480
    invoke-direct {p0}, Lradiant/KaraokeAudioProcessor;->dispatchHop()V

    .line 482
    :cond_8a
    goto :goto_56

    .line 485
    :cond_8b
    iget-boolean v0, p0, Lradiant/KaraokeAudioProcessor;->primed:Z

    if-nez v0, :cond_a1

    .line 489
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor;->nextDispatchStartFrame:J

    iget-wide v3, p0, Lradiant/KaraokeAudioProcessor;->totalFramesOut:J

    sub-long/2addr v0, v3

    iget v3, p0, Lradiant/KaraokeAudioProcessor;->hopFrames:I

    int-to-long v3, v3

    const-wide/16 v5, 0x2

    mul-long/2addr v3, v5

    cmp-long v0, v0, v3

    if-gez v0, :cond_9f

    .line 490
    return-void

    .line 492
    :cond_9f
    iput-boolean v2, p0, Lradiant/KaraokeAudioProcessor;->primed:Z

    .line 495
    :cond_a1
    if-lez p1, :cond_b6

    .line 496
    div-int/lit8 v5, p1, 0x4

    .line 497
    invoke-virtual {p0, p1}, Lradiant/KaraokeAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 498
    const-wide/16 v6, 0x0

    const/4 v8, 0x1

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lradiant/KaraokeAudioProcessor;->emitFrames(Ljava/nio/ByteBuffer;IJZ)V

    .line 499
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 501
    :cond_b6
    return-void
.end method
