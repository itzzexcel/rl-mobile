.class Lradiant/KaraokeBridge$3;
.super Ljava/lang/Object;
.source "KaraokeBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lradiant/KaraokeBridge;->queryStatusAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 507
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 511
    invoke-static {}, Lradiant/KaraokeBridge;->-$$Nest$sfgetLOCK()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 512
    :try_start_5
    invoke-static {}, Lradiant/KaraokeBridge;->-$$Nest$sfgetserviceBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 513
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_10

    .line 514
    if-eqz v1, :cond_f

    invoke-static {v1}, Lradiant/KaraokeBridge;->-$$Nest$smqueryStatus(Landroid/os/IBinder;)V

    .line 515
    :cond_f
    return-void

    .line 513
    :catchall_10
    move-exception v1

    :try_start_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_10

    throw v1
.end method
