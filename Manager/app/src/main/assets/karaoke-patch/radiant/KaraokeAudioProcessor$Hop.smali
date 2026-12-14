.class final Lradiant/KaraokeAudioProcessor$Hop;
.super Ljava/lang/Object;
.source "KaraokeAudioProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lradiant/KaraokeAudioProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Hop"
.end annotation


# instance fields
.field final frames:I

.field final generation:I

.field inst:[B

.field k:[B

.field final needInst:Z

.field final outStartInWindow:I

.field final sliceFrames:I

.field final startFrame:J

.field window:[B


# direct methods
.method constructor <init>(IJIIIZ[B[B[B)V
    .registers 11

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    iput p1, p0, Lradiant/KaraokeAudioProcessor$Hop;->generation:I

    .line 93
    iput-wide p2, p0, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    .line 94
    iput p4, p0, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    .line 95
    iput p5, p0, Lradiant/KaraokeAudioProcessor$Hop;->sliceFrames:I

    .line 96
    iput p6, p0, Lradiant/KaraokeAudioProcessor$Hop;->outStartInWindow:I

    .line 97
    iput-boolean p7, p0, Lradiant/KaraokeAudioProcessor$Hop;->needInst:Z

    .line 98
    iput-object p8, p0, Lradiant/KaraokeAudioProcessor$Hop;->window:[B

    .line 99
    iput-object p9, p0, Lradiant/KaraokeAudioProcessor$Hop;->k:[B

    .line 100
    iput-object p10, p0, Lradiant/KaraokeAudioProcessor$Hop;->inst:[B

    .line 101
    return-void
.end method


# virtual methods
.method endFrame()J
    .registers 5

    .line 104
    iget-wide v0, p0, Lradiant/KaraokeAudioProcessor$Hop;->startFrame:J

    iget v2, p0, Lradiant/KaraokeAudioProcessor$Hop;->frames:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method
