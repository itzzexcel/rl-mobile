.class Lradiant/DiscordRpc$5;
.super Ljava/lang/Object;
.source "DiscordRpc.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lradiant/DiscordRpc;->onServiceDisconnected(Landroid/content/ComponentName;)V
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

    .line 236
    iput-object p1, p0, Lradiant/DiscordRpc$5;->this$0:Lradiant/DiscordRpc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 239
    iget-object v0, p0, Lradiant/DiscordRpc$5;->this$0:Lradiant/DiscordRpc;

    invoke-static {v0}, Lradiant/DiscordRpc;->-$$Nest$mforget(Lradiant/DiscordRpc;)V

    .line 240
    return-void
.end method
