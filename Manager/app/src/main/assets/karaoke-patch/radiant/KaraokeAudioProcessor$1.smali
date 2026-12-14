.class Lradiant/KaraokeAudioProcessor$1;
.super Ljava/lang/Object;
.source "KaraokeAudioProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lradiant/KaraokeAudioProcessor;->ensureWorkerStarted()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lradiant/KaraokeAudioProcessor;


# direct methods
.method constructor <init>(Lradiant/KaraokeAudioProcessor;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 197
    iput-object p1, p0, Lradiant/KaraokeAudioProcessor$1;->this$0:Lradiant/KaraokeAudioProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 200
    iget-object v0, p0, Lradiant/KaraokeAudioProcessor$1;->this$0:Lradiant/KaraokeAudioProcessor;

    invoke-static {v0}, Lradiant/KaraokeAudioProcessor;->-$$Nest$mworkerLoop(Lradiant/KaraokeAudioProcessor;)V

    .line 201
    return-void
.end method
