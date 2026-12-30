.class Lradiant/DiscordPresence$1;
.super Ljava/lang/Object;
.source "DiscordPresence.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lradiant/DiscordPresence;->setEnabled(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 134
    invoke-static {}, Lradiant/DiscordPresence;->-$$Nest$sfgetinstance()Lradiant/DiscordPresence;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-static {}, Lradiant/DiscordPresence;->-$$Nest$sfgetinstance()Lradiant/DiscordPresence;

    move-result-object v0

    invoke-static {v0}, Lradiant/DiscordPresence;->-$$Nest$mschedule(Lradiant/DiscordPresence;)V

    .line 135
    :cond_d
    return-void
.end method
