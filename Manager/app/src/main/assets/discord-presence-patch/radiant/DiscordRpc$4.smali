.class Lradiant/DiscordRpc$4;
.super Ljava/lang/Object;
.source "DiscordRpc.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lradiant/DiscordRpc;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lradiant/DiscordRpc;

.field final synthetic val$service:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Lradiant/DiscordRpc;Landroid/os/IBinder;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 225
    iput-object p2, p0, Lradiant/DiscordRpc$4;->val$service:Landroid/os/IBinder;

    iput-object p1, p0, Lradiant/DiscordRpc$4;->this$0:Lradiant/DiscordRpc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 228
    iget-object v0, p0, Lradiant/DiscordRpc$4;->this$0:Lradiant/DiscordRpc;

    iget-object v1, p0, Lradiant/DiscordRpc$4;->val$service:Landroid/os/IBinder;

    invoke-static {v0, v1}, Lradiant/DiscordRpc;->-$$Nest$mconnect(Lradiant/DiscordRpc;Landroid/os/IBinder;)V

    .line 229
    return-void
.end method
