.class final Lradiant/DiscordRpc$Callback;
.super Landroid/os/Binder;
.source "DiscordRpc.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lradiant/DiscordRpc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Callback"
.end annotation


# instance fields
.field private final owner:I

.field final synthetic this$0:Lradiant/DiscordRpc;


# direct methods
.method static bridge synthetic -$$Nest$fgetowner(Lradiant/DiscordRpc$Callback;)I
    .registers 1

    iget p0, p0, Lradiant/DiscordRpc$Callback;->owner:I

    return p0
.end method

.method constructor <init>(Lradiant/DiscordRpc;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 271
    iput-object p1, p0, Lradiant/DiscordRpc$Callback;->this$0:Lradiant/DiscordRpc;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 272
    iput p2, p0, Lradiant/DiscordRpc$Callback;->owner:I

    .line 273
    const/4 p1, 0x0

    const-string p2, "com.discord.socialsdk.rpc.IDiscordRpcCallback"

    invoke-virtual {p0, p1, p2}, Lradiant/DiscordRpc$Callback;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 274
    return-void
.end method


# virtual methods
.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 278
    const/4 v0, 0x1

    if-eq p1, v0, :cond_b

    const/4 v1, 0x2

    if-eq p1, v1, :cond_b

    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 279
    :cond_b
    const-string p4, "com.discord.socialsdk.rpc.IDiscordRpcCallback"

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 280
    const/4 p4, 0x0

    if-ne p1, v0, :cond_15

    move p1, v0

    goto :goto_16

    :cond_15
    move p1, p4

    .line 281
    :goto_16
    if-eqz p1, :cond_19

    goto :goto_1d

    :cond_19
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 282
    :goto_1d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 283
    iget-object v1, p0, Lradiant/DiscordRpc$Callback;->this$0:Lradiant/DiscordRpc;

    invoke-static {v1}, Lradiant/DiscordRpc;->-$$Nest$fgetworker(Lradiant/DiscordRpc;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lradiant/DiscordRpc$Callback$1;

    invoke-direct {v2, p0, p1, p2, p4}, Lradiant/DiscordRpc$Callback$1;-><init>(Lradiant/DiscordRpc$Callback;ZLjava/lang/String;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 290
    if-eqz p3, :cond_34

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 291
    :cond_34
    return v0
.end method
