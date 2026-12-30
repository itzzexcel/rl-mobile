.class Lradiant/DiscordRpc$3;
.super Ljava/lang/Object;
.source "DiscordRpc.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lradiant/DiscordRpc;->stop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lradiant/DiscordRpc;


# direct methods
.method constructor <init>(Lradiant/DiscordRpc;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lradiant/DiscordRpc$3;->this$0:Lradiant/DiscordRpc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 89
    iget-object v0, p0, Lradiant/DiscordRpc$3;->this$0:Lradiant/DiscordRpc;

    invoke-static {v0}, Lradiant/DiscordRpc;->-$$Nest$fgetworker(Lradiant/DiscordRpc;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quitSafely()V

    .line 90
    return-void
.end method
