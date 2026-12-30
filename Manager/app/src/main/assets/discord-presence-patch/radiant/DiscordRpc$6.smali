.class Lradiant/DiscordRpc$6;
.super Ljava/lang/Object;
.source "DiscordRpc.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lradiant/DiscordRpc;->onBindingDied(Landroid/content/ComponentName;)V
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

    .line 247
    iput-object p1, p0, Lradiant/DiscordRpc$6;->this$0:Lradiant/DiscordRpc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 250
    iget-object v0, p0, Lradiant/DiscordRpc$6;->this$0:Lradiant/DiscordRpc;

    invoke-static {v0}, Lradiant/DiscordRpc;->-$$Nest$munbind(Lradiant/DiscordRpc;)V

    .line 251
    iget-object v0, p0, Lradiant/DiscordRpc$6;->this$0:Lradiant/DiscordRpc;

    invoke-static {v0}, Lradiant/DiscordRpc;->-$$Nest$fgetwanted(Lradiant/DiscordRpc;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lradiant/DiscordRpc$6;->this$0:Lradiant/DiscordRpc;

    invoke-static {v0}, Lradiant/DiscordRpc;->-$$Nest$mbind(Lradiant/DiscordRpc;)V

    .line 252
    :cond_12
    return-void
.end method
