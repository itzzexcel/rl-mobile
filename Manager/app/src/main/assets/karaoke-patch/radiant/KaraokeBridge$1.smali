.class Lradiant/KaraokeBridge$1;
.super Ljava/lang/Object;
.source "KaraokeBridge.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lradiant/KaraokeBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 5

    .line 113
    invoke-static {}, Lradiant/KaraokeBridge;->-$$Nest$sfgetLOCK()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 114
    :try_start_5
    invoke-static {p2}, Lradiant/KaraokeBridge;->-$$Nest$sfputserviceBinder(Landroid/os/IBinder;)V

    .line 115
    const/4 p2, 0x0

    invoke-static {p2}, Lradiant/KaraokeBridge;->-$$Nest$sfputstatusFresh(Z)V

    .line 116
    invoke-static {}, Lradiant/KaraokeBridge;->-$$Nest$sfgetLOCK()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->notifyAll()V

    .line 117
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_38

    .line 118
    const/4 p2, 0x1

    invoke-static {p2}, Lradiant/KaraokeBridge;->-$$Nest$sfputshmStale(Z)V

    .line 119
    invoke-static {}, Lradiant/KaraokeBridge;->-$$Nest$smqueryStatusAsync()V

    .line 120
    const-string p2, "RLKaraokeBridge"

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bound to KaraokeRelayService: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    return-void

    .line 117
    :catchall_38
    move-exception p1

    :try_start_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_38

    throw p1
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 6

    .line 127
    invoke-static {}, Lradiant/KaraokeBridge;->-$$Nest$sfgetLOCK()Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 128
    const/4 v0, 0x0

    :try_start_6
    invoke-static {v0}, Lradiant/KaraokeBridge;->-$$Nest$sfputserviceBinder(Landroid/os/IBinder;)V

    .line 129
    const/4 v0, 0x0

    invoke-static {v0}, Lradiant/KaraokeBridge;->-$$Nest$sfputstatusFresh(Z)V

    .line 130
    invoke-static {}, Lradiant/KaraokeBridge;->-$$Nest$sfgetenabled()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    invoke-static {}, Lradiant/KaraokeBridge;->-$$Nest$sfgetintentionalUnbind()Z

    move-result v1

    if-nez v1, :cond_1b

    move v0, v2

    .line 131
    :cond_1b
    invoke-static {}, Lradiant/KaraokeBridge;->-$$Nest$sfgetboundContext()Landroid/content/Context;

    move-result-object v1

    .line 132
    invoke-static {}, Lradiant/KaraokeBridge;->-$$Nest$sfgetLOCK()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->notifyAll()V

    .line 133
    monitor-exit p1
    :try_end_27
    .catchall {:try_start_6 .. :try_end_27} :catchall_45

    .line 134
    invoke-static {v2}, Lradiant/KaraokeBridge;->-$$Nest$sfputshmStale(Z)V

    .line 135
    const-string p1, "Idle"

    invoke-static {p1}, Lradiant/KaraokeBridge;->-$$Nest$sfputlastProvider(Ljava/lang/String;)V

    .line 136
    if-eqz v0, :cond_44

    .line 137
    const-string p1, "RLKaraokeBridge"

    const-string v0, "KaraokeRelayService disconnected unexpectedly; tripping circuit breaker"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    if-eqz v1, :cond_3b

    goto :goto_3f

    :cond_3b
    invoke-static {}, Lradiant/KaraokeBridge;->-$$Nest$smappContext()Landroid/content/Context;

    move-result-object v1

    :goto_3f
    const-string p1, "Karaoke NPU crashed \u2014 auto-disabled"

    invoke-static {v1, p1}, Lradiant/KaraokeBridge;->-$$Nest$smtripCircuitBreaker(Landroid/content/Context;Ljava/lang/String;)V

    .line 141
    :cond_44
    return-void

    .line 133
    :catchall_45
    move-exception v0

    :try_start_46
    monitor-exit p1
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_45

    throw v0
.end method
