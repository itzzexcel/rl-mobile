.class final Lradiant/BeatPulse$Plan;
.super Ljava/lang/Object;
.source "BeatPulse.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lradiant/BeatPulse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Plan"
.end annotation


# instance fields
.field private final frame:D

.field private final motion:Lradiant/BeatMotion;


# direct methods
.method constructor <init>(Lradiant/BeatMotion;D)V
    .registers 4

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 202
    iput-object p1, p0, Lradiant/BeatPulse$Plan;->motion:Lradiant/BeatMotion;

    .line 203
    iput-wide p2, p0, Lradiant/BeatPulse$Plan;->frame:D

    .line 204
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 208
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lradiant/BeatPulse$Plan;->motion:Lradiant/BeatMotion;

    iget-wide v2, p0, Lradiant/BeatPulse$Plan;->frame:D

    invoke-virtual {v1, v2, v3}, Lradiant/BeatMotion;->plan(D)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    goto :goto_e

    .line 209
    :catchall_9
    move-exception v1

    .line 210
    const/4 v1, 0x1

    :try_start_b
    invoke-static {v1}, Lradiant/BeatPulse;->-$$Nest$sfputbroken(Z)V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_13

    .line 212
    :goto_e
    invoke-static {v0}, Lradiant/BeatPulse;->-$$Nest$sfputplanning(Z)V

    .line 213
    nop

    .line 214
    return-void

    .line 212
    :catchall_13
    move-exception v1

    invoke-static {v0}, Lradiant/BeatPulse;->-$$Nest$sfputplanning(Z)V

    .line 213
    throw v1
.end method
