.class Lradiant/DiscordRpc$7;
.super Ljava/lang/Object;
.source "DiscordRpc.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lradiant/DiscordRpc;->onNullBinding(Landroid/content/ComponentName;)V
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

    .line 258
    iput-object p1, p0, Lradiant/DiscordRpc$7;->this$0:Lradiant/DiscordRpc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 261
    iget-object v0, p0, Lradiant/DiscordRpc$7;->this$0:Lradiant/DiscordRpc;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/32 v3, 0xea60

    add-long/2addr v1, v3

    invoke-static {v0, v1, v2}, Lradiant/DiscordRpc;->-$$Nest$fputretryAt(Lradiant/DiscordRpc;J)V

    .line 262
    iget-object v0, p0, Lradiant/DiscordRpc$7;->this$0:Lradiant/DiscordRpc;

    invoke-static {v0}, Lradiant/DiscordRpc;->-$$Nest$munbind(Lradiant/DiscordRpc;)V

    .line 263
    return-void
.end method
