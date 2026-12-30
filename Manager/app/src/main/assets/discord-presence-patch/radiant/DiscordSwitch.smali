.class public final Lradiant/DiscordSwitch;
.super Ljava/lang/Object;
.source "DiscordSwitch.java"

# interfaces
.implements Lcom/aspiro/wamp/settings/l;
.implements Lyl0/a;


# static fields
.field private static instance:Lradiant/DiscordSwitch;


# instance fields
.field private shown:Ljm/g$a;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    invoke-virtual {p0}, Lradiant/DiscordSwitch;->b()V

    .line 18
    return-void
.end method

.method public static add(Ljava/util/ArrayList;)V
    .registers 3

    .line 23
    :try_start_0
    sget-object v0, Lradiant/DiscordSwitch;->instance:Lradiant/DiscordSwitch;

    if-nez v0, :cond_b

    new-instance v0, Lradiant/DiscordSwitch;

    invoke-direct {v0}, Lradiant/DiscordSwitch;-><init>()V

    sput-object v0, Lradiant/DiscordSwitch;->instance:Lradiant/DiscordSwitch;

    .line 24
    :cond_b
    sget-object v0, Lradiant/DiscordSwitch;->instance:Lradiant/DiscordSwitch;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    .line 27
    goto :goto_19

    .line 25
    :catchall_11
    move-exception p0

    .line 26
    const-string v0, "RLDiscord"

    const-string v1, "no switch"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 28
    :goto_19
    return-void
.end method


# virtual methods
.method public a()Lcom/aspiro/wamp/settings/l$a;
    .registers 2

    .line 32
    iget-object v0, p0, Lradiant/DiscordSwitch;->shown:Ljm/g$a;

    return-object v0
.end method

.method public b()V
    .registers 7

    .line 37
    new-instance v0, Ljm/g$a;

    .line 38
    invoke-static {}, Lradiant/DiscordPresence;->isEnabled()Z

    move-result v4

    const-string v1, "Discord Rich Presence"

    const-string v2, "Show what you listen to on your Discord profile"

    const/4 v3, 0x0

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Ljm/g$a;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Integer;ZLyl0/a;)V

    iput-object v0, v5, Lradiant/DiscordSwitch;->shown:Ljm/g$a;

    .line 39
    return-void
.end method

.method public invoke()Ljava/lang/Object;
    .registers 2

    .line 44
    invoke-static {}, Lradiant/DiscordPresence;->isEnabled()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lradiant/DiscordPresence;->setEnabled(Z)V

    .line 45
    new-instance v0, Lcom/aspiro/wamp/settings/u$a;

    invoke-direct {v0, p0}, Lcom/aspiro/wamp/settings/u$a;-><init>(Lcom/aspiro/wamp/settings/l;)V

    invoke-static {v0}, Lio/reactivex/Maybe;->just(Ljava/lang/Object;)Lio/reactivex/Maybe;

    move-result-object v0

    return-object v0
.end method
