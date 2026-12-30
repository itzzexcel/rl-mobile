.class Lradiant/DiscordRpc$2;
.super Ljava/lang/Object;
.source "DiscordRpc.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lradiant/DiscordRpc;->disconnect()V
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

    .line 72
    iput-object p1, p0, Lradiant/DiscordRpc$2;->this$0:Lradiant/DiscordRpc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 75
    iget-object v0, p0, Lradiant/DiscordRpc$2;->this$0:Lradiant/DiscordRpc;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lradiant/DiscordRpc;->-$$Nest$fputwanted(Lradiant/DiscordRpc;Lorg/json/JSONObject;)V

    .line 76
    iget-object v0, p0, Lradiant/DiscordRpc$2;->this$0:Lradiant/DiscordRpc;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lradiant/DiscordRpc;->-$$Nest$fputpending(Lradiant/DiscordRpc;Z)V

    .line 77
    iget-object v0, p0, Lradiant/DiscordRpc$2;->this$0:Lradiant/DiscordRpc;

    invoke-static {v0}, Lradiant/DiscordRpc;->-$$Nest$fgetready(Lradiant/DiscordRpc;)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lradiant/DiscordRpc$2;->this$0:Lradiant/DiscordRpc;

    invoke-static {v0}, Lradiant/DiscordRpc;->-$$Nest$mflush(Lradiant/DiscordRpc;)V

    .line 78
    :cond_19
    iget-object v0, p0, Lradiant/DiscordRpc$2;->this$0:Lradiant/DiscordRpc;

    invoke-static {v0}, Lradiant/DiscordRpc;->-$$Nest$munbind(Lradiant/DiscordRpc;)V

    .line 79
    return-void
.end method
