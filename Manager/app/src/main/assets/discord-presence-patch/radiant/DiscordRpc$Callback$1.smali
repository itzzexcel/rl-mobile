.class Lradiant/DiscordRpc$Callback$1;
.super Ljava/lang/Object;
.source "DiscordRpc.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lradiant/DiscordRpc$Callback;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lradiant/DiscordRpc$Callback;

.field final synthetic val$frame:Z

.field final synthetic val$status:I

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lradiant/DiscordRpc$Callback;ZLjava/lang/String;I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 283
    iput-boolean p2, p0, Lradiant/DiscordRpc$Callback$1;->val$frame:Z

    iput-object p3, p0, Lradiant/DiscordRpc$Callback$1;->val$text:Ljava/lang/String;

    iput p4, p0, Lradiant/DiscordRpc$Callback$1;->val$status:I

    iput-object p1, p0, Lradiant/DiscordRpc$Callback$1;->this$1:Lradiant/DiscordRpc$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 286
    iget-boolean v0, p0, Lradiant/DiscordRpc$Callback$1;->val$frame:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lradiant/DiscordRpc$Callback$1;->this$1:Lradiant/DiscordRpc$Callback;

    iget-object v0, v0, Lradiant/DiscordRpc$Callback;->this$0:Lradiant/DiscordRpc;

    iget-object v1, p0, Lradiant/DiscordRpc$Callback$1;->this$1:Lradiant/DiscordRpc$Callback;

    invoke-static {v1}, Lradiant/DiscordRpc$Callback;->-$$Nest$fgetowner(Lradiant/DiscordRpc$Callback;)I

    move-result v1

    iget-object v2, p0, Lradiant/DiscordRpc$Callback$1;->val$text:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lradiant/DiscordRpc;->-$$Nest$monFrame(Lradiant/DiscordRpc;ILjava/lang/String;)V

    goto :goto_25

    .line 287
    :cond_14
    iget-object v0, p0, Lradiant/DiscordRpc$Callback$1;->this$1:Lradiant/DiscordRpc$Callback;

    iget-object v0, v0, Lradiant/DiscordRpc$Callback;->this$0:Lradiant/DiscordRpc;

    iget-object v1, p0, Lradiant/DiscordRpc$Callback$1;->this$1:Lradiant/DiscordRpc$Callback;

    invoke-static {v1}, Lradiant/DiscordRpc$Callback;->-$$Nest$fgetowner(Lradiant/DiscordRpc$Callback;)I

    move-result v1

    iget v2, p0, Lradiant/DiscordRpc$Callback$1;->val$status:I

    iget-object v3, p0, Lradiant/DiscordRpc$Callback$1;->val$text:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lradiant/DiscordRpc;->-$$Nest$monClose(Lradiant/DiscordRpc;IILjava/lang/String;)V

    .line 288
    :goto_25
    return-void
.end method
