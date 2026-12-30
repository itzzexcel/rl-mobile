.class Lradiant/DiscordRpc$1;
.super Ljava/lang/Object;
.source "DiscordRpc.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lradiant/DiscordRpc;->show(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lradiant/DiscordRpc;

.field final synthetic val$activity:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lradiant/DiscordRpc;Lorg/json/JSONObject;)V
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

    .line 59
    iput-object p2, p0, Lradiant/DiscordRpc$1;->val$activity:Lorg/json/JSONObject;

    iput-object p1, p0, Lradiant/DiscordRpc$1;->this$0:Lradiant/DiscordRpc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 62
    iget-object v0, p0, Lradiant/DiscordRpc$1;->this$0:Lradiant/DiscordRpc;

    iget-object v1, p0, Lradiant/DiscordRpc$1;->val$activity:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lradiant/DiscordRpc;->-$$Nest$fputwanted(Lradiant/DiscordRpc;Lorg/json/JSONObject;)V

    .line 63
    iget-object v0, p0, Lradiant/DiscordRpc$1;->this$0:Lradiant/DiscordRpc;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lradiant/DiscordRpc;->-$$Nest$fputpending(Lradiant/DiscordRpc;Z)V

    .line 64
    iget-object v0, p0, Lradiant/DiscordRpc$1;->this$0:Lradiant/DiscordRpc;

    invoke-static {v0}, Lradiant/DiscordRpc;->-$$Nest$fgetready(Lradiant/DiscordRpc;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lradiant/DiscordRpc$1;->this$0:Lradiant/DiscordRpc;

    invoke-static {v0}, Lradiant/DiscordRpc;->-$$Nest$mflush(Lradiant/DiscordRpc;)V

    goto :goto_24

    .line 65
    :cond_1b
    iget-object v0, p0, Lradiant/DiscordRpc$1;->val$activity:Lorg/json/JSONObject;

    if-eqz v0, :cond_24

    iget-object v0, p0, Lradiant/DiscordRpc$1;->this$0:Lradiant/DiscordRpc;

    invoke-static {v0}, Lradiant/DiscordRpc;->-$$Nest$mbind(Lradiant/DiscordRpc;)V

    .line 66
    :cond_24
    :goto_24
    return-void
.end method
