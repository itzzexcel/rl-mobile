.class final Lradiant/KaraokeAudioProcessor$BufferPool;
.super Ljava/lang/Object;
.source "KaraokeAudioProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lradiant/KaraokeAudioProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BufferPool"
.end annotation


# instance fields
.field private final free:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "[B>;"
        }
    .end annotation
.end field

.field private final max:I

.field private final size:I


# direct methods
.method constructor <init>(II)V
    .registers 4

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lradiant/KaraokeAudioProcessor$BufferPool;->free:Ljava/util/ArrayDeque;

    .line 115
    iput p1, p0, Lradiant/KaraokeAudioProcessor$BufferPool;->size:I

    .line 116
    iput p2, p0, Lradiant/KaraokeAudioProcessor$BufferPool;->max:I

    .line 117
    return-void
.end method


# virtual methods
.method declared-synchronized acquire()[B
    .registers 2

    monitor-enter p0

    .line 120
    :try_start_1
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor$BufferPool;->free:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 121
    if-eqz v0, :cond_c

    :goto_b
    goto :goto_11

    :cond_c
    iget v0, p0, Lradiant/KaraokeAudioProcessor$BufferPool;->size:I

    new-array v0, v0, [B
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_13

    goto :goto_b

    :goto_11
    monitor-exit p0

    return-object v0

    .line 119
    :catchall_13
    move-exception v0

    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw v0
.end method

.method declared-synchronized clear()V
    .registers 2

    monitor-enter p0

    .line 131
    :try_start_1
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor$BufferPool;->free:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 132
    monitor-exit p0

    return-void

    .line 130
    :catchall_8
    move-exception v0

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw v0
.end method

.method declared-synchronized release([B)V
    .registers 4

    monitor-enter p0

    .line 125
    if-eqz p1, :cond_1b

    :try_start_3
    array-length v0, p1

    iget v1, p0, Lradiant/KaraokeAudioProcessor$BufferPool;->size:I

    if-ne v0, v1, :cond_1b

    iget-object v0, p0, Lradiant/KaraokeAudioProcessor$BufferPool;->free:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    iget v1, p0, Lradiant/KaraokeAudioProcessor$BufferPool;->max:I

    if-ge v0, v1, :cond_1b

    .line 126
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor$BufferPool;->free:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    goto :goto_1b

    .line 124
    :catchall_18
    move-exception p1

    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_18

    throw p1

    .line 128
    :cond_1b
    :goto_1b
    monitor-exit p0

    return-void
.end method
