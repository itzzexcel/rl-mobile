.class public final Lradiant/KaraokeBridge;
.super Ljava/lang/Object;
.source "KaraokeBridge.java"


# static fields
.field private static final CONN:Landroid/content/ServiceConnection;

.field private static final DESCRIPTOR:Ljava/lang/String; = "radiant.karaoke.IRelay"

.field private static final FLAG_CASCADE_B:I = 0x2

.field private static final FLAG_NEED_INST:I = 0x1

.field private static final INST_PASS_EPS:F = 0.01f

.field private static final KEY_LEVEL:Ljava/lang/String; = "stem_level_"

.field private static final KEY_MUTE:Ljava/lang/String; = "stem_mute_"

.field private static final KEY_RELAY_API:Ljava/lang/String; = "relay_api"

.field private static final KEY_SOLO:Ljava/lang/String; = "stem_solo_"

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final MANAGER_NNAPI_PKG:Ljava/lang/String; = "com.meowarex.rlmobile.nnapi"

.field private static final MANAGER_QNN_PKG:Ljava/lang/String; = "com.meowarex.rlmobile.qnn"

.field private static final MANAGER_STD_PKG:Ljava/lang/String; = "com.meowarex.rlmobile"

.field private static final MAX_CONSECUTIVE_FAILURES:I = 0x2

.field private static final PREFS:Ljava/lang/String; = "radiant_karaoke"

.field private static final RELAY_CLS:Ljava/lang/String; = "com.meowarex.rlmobile.karaoke.KaraokeRelayService"

.field private static final SEP:Ljava/util/concurrent/locks/ReentrantLock;

.field public static final STEMS_B:I = 0x4

.field public static final STEMS_I:I = 0x2

.field public static final STEMS_K:I = 0x1

.field public static final STEM_BACKING:I = 0x1

.field private static final STEM_COUNT:I = 0x3

.field public static final STEM_INST:I = 0x2

.field public static final STEM_LEAD:I = 0x0

.field private static final STEM_LOCK:Ljava/lang/Object;

.field private static final TAG:Ljava/lang/String; = "RLKaraokeBridge"

.field private static final TX_GET_STATUS:I = 0x1

.field private static final TX_SEPARATE_HOP:I = 0x4

.field private static final TX_SEPARATE_PCM:I = 0x2

.field private static final TX_SEPARATE_STEMS:I = 0x5

.field private static final TX_UNLOAD:I = 0x3

.field private static bound:Z

.field private static boundContext:Landroid/content/Context;

.field private static volatile chunkFrames:I

.field private static volatile consecutiveFailures:I

.field private static volatile effBacking:F

.field private static volatile effInst:F

.field private static volatile effLead:F

.field private static volatile enabled:Z

.field private static volatile instInstalled:Z

.field private static volatile intentionalUnbind:Z

.field private static volatile karaInstalled:Z

.field private static volatile lastInstReturned:Z

.field private static volatile lastMs:D

.field private static volatile lastProvider:Ljava/lang/String;

.field private static volatile mode:Ljava/lang/String;

.field private static volatile relayApiVersion:I

.field private static serviceBinder:Landroid/os/IBinder;

.field private static shm:Landroid/os/SharedMemory;

.field private static shmBinder:Landroid/os/IBinder;

.field private static shmMap:Ljava/nio/ByteBuffer;

.field private static volatile shmStale:Z

.field private static volatile statusFresh:Z

.field private static final stemLevel:[F

.field private static final stemMuted:[Z

.field private static final stemSolo:[Z

.field private static volatile stemsLoaded:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetLOCK()Ljava/lang/Object;
    .registers 1

    sget-object v0, Lradiant/KaraokeBridge;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetboundContext()Landroid/content/Context;
    .registers 1

    sget-object v0, Lradiant/KaraokeBridge;->boundContext:Landroid/content/Context;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetenabled()Z
    .registers 1

    sget-boolean v0, Lradiant/KaraokeBridge;->enabled:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetintentionalUnbind()Z
    .registers 1

    sget-boolean v0, Lradiant/KaraokeBridge;->intentionalUnbind:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetserviceBinder()Landroid/os/IBinder;
    .registers 1

    sget-object v0, Lradiant/KaraokeBridge;->serviceBinder:Landroid/os/IBinder;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputlastProvider(Ljava/lang/String;)V
    .registers 1

    sput-object p0, Lradiant/KaraokeBridge;->lastProvider:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputserviceBinder(Landroid/os/IBinder;)V
    .registers 1

    sput-object p0, Lradiant/KaraokeBridge;->serviceBinder:Landroid/os/IBinder;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputshmStale(Z)V
    .registers 1

    sput-boolean p0, Lradiant/KaraokeBridge;->shmStale:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputstatusFresh(Z)V
    .registers 1

    sput-boolean p0, Lradiant/KaraokeBridge;->statusFresh:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smappContext()Landroid/content/Context;
    .registers 1

    invoke-static {}, Lradiant/KaraokeBridge;->appContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smqueryStatus(Landroid/os/IBinder;)V
    .registers 1

    invoke-static {p0}, Lradiant/KaraokeBridge;->queryStatus(Landroid/os/IBinder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smqueryStatusAsync()V
    .registers 0

    invoke-static {}, Lradiant/KaraokeBridge;->queryStatusAsync()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smtripCircuitBreaker(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lradiant/KaraokeBridge;->tripCircuitBreaker(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 68
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lradiant/KaraokeBridge;->LOCK:Ljava/lang/Object;

    .line 69
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lradiant/KaraokeBridge;->MAIN:Landroid/os/Handler;

    .line 71
    const/4 v0, 0x0

    sput-boolean v0, Lradiant/KaraokeBridge;->enabled:Z

    .line 72
    const-string v1, "karaoke"

    sput-object v1, Lradiant/KaraokeBridge;->mode:Ljava/lang/String;

    .line 73
    const-string v1, "Idle"

    sput-object v1, Lradiant/KaraokeBridge;->lastProvider:Ljava/lang/String;

    .line 74
    const-wide/16 v1, 0x0

    sput-wide v1, Lradiant/KaraokeBridge;->lastMs:D

    .line 75
    const v1, 0x3fc00

    sput v1, Lradiant/KaraokeBridge;->chunkFrames:I

    .line 76
    const/4 v1, 0x1

    sput-boolean v1, Lradiant/KaraokeBridge;->karaInstalled:Z

    .line 77
    sput-boolean v1, Lradiant/KaraokeBridge;->instInstalled:Z

    .line 78
    sput v0, Lradiant/KaraokeBridge;->consecutiveFailures:I

    .line 79
    sput-boolean v0, Lradiant/KaraokeBridge;->intentionalUnbind:Z

    .line 85
    sput v0, Lradiant/KaraokeBridge;->relayApiVersion:I

    .line 86
    sput-boolean v0, Lradiant/KaraokeBridge;->statusFresh:Z

    .line 87
    sput-boolean v0, Lradiant/KaraokeBridge;->lastInstReturned:Z

    .line 90
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lradiant/KaraokeBridge;->STEM_LOCK:Ljava/lang/Object;

    .line 91
    sput-boolean v0, Lradiant/KaraokeBridge;->stemsLoaded:Z

    .line 92
    const/4 v1, 0x3

    new-array v2, v1, [F

    fill-array-data v2, :array_68

    sput-object v2, Lradiant/KaraokeBridge;->stemLevel:[F

    .line 93
    new-array v2, v1, [Z

    sput-object v2, Lradiant/KaraokeBridge;->stemMuted:[Z

    .line 94
    new-array v1, v1, [Z

    sput-object v1, Lradiant/KaraokeBridge;->stemSolo:[Z

    .line 95
    const/4 v1, 0x0

    sput v1, Lradiant/KaraokeBridge;->effLead:F

    .line 96
    const/high16 v1, 0x3f800000    # 1.0f

    sput v1, Lradiant/KaraokeBridge;->effBacking:F

    .line 97
    sput v1, Lradiant/KaraokeBridge;->effInst:F

    .line 104
    new-instance v1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v1, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    .line 108
    sput-boolean v0, Lradiant/KaraokeBridge;->shmStale:Z

    .line 110
    new-instance v0, Lradiant/KaraokeBridge$1;

    invoke-direct {v0}, Lradiant/KaraokeBridge$1;-><init>()V

    sput-object v0, Lradiant/KaraokeBridge;->CONN:Landroid/content/ServiceConnection;

    return-void

    :array_68
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appContext()Landroid/content/Context;
    .registers 5

    .line 419
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    .line 420
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_19

    .line 419
    return-object v1

    .line 421
    :catchall_19
    move-exception v1

    .line 422
    return-object v0
.end method

.method private static awaitBinder(J)Landroid/os/IBinder;
    .registers 8

    .line 801
    invoke-static {}, Lradiant/KaraokeBridge;->appContext()Landroid/content/Context;

    move-result-object v0

    .line 802
    invoke-static {v0}, Lradiant/KaraokeBridge;->ensureBound(Landroid/content/Context;)V

    .line 803
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p0

    .line 804
    sget-object p0, Lradiant/KaraokeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 805
    :goto_f
    :try_start_f
    sget-object p1, Lradiant/KaraokeBridge;->serviceBinder:Landroid/os/IBinder;

    if-eqz p1, :cond_1b

    sget-object p1, Lradiant/KaraokeBridge;->serviceBinder:Landroid/os/IBinder;

    invoke-interface {p1}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result p1

    if-nez p1, :cond_35

    :cond_1b
    sget-boolean p1, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz p1, :cond_35

    .line 806
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2
    :try_end_23
    .catchall {:try_start_f .. :try_end_23} :catchall_39

    sub-long v2, v0, v2

    .line 807
    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-gtz p1, :cond_2c

    goto :goto_35

    .line 809
    :cond_2c
    :try_start_2c
    sget-object p1, Lradiant/KaraokeBridge;->LOCK:Ljava/lang/Object;

    invoke-virtual {p1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_31
    .catch Ljava/lang/InterruptedException; {:try_start_2c .. :try_end_31} :catch_33
    .catchall {:try_start_2c .. :try_end_31} :catchall_39

    .line 812
    nop

    .line 813
    goto :goto_f

    .line 810
    :catch_33
    move-exception p1

    .line 811
    nop

    .line 814
    :cond_35
    :goto_35
    :try_start_35
    sget-object p1, Lradiant/KaraokeBridge;->serviceBinder:Landroid/os/IBinder;

    monitor-exit p0

    return-object p1

    .line 815
    :catchall_39
    move-exception p1

    monitor-exit p0
    :try_end_3b
    .catchall {:try_start_35 .. :try_end_3b} :catchall_39

    throw p1
.end method

.method private static closeShmLocked()V
    .registers 2

    .line 771
    sget-object v0, Lradiant/KaraokeBridge;->shmMap:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    .line 772
    :try_start_5
    sget-object v0, Lradiant/KaraokeBridge;->shmMap:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Landroid/os/SharedMemory;->unmap(Ljava/nio/ByteBuffer;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_b

    goto :goto_c

    :catchall_b
    move-exception v0

    .line 773
    :goto_c
    sput-object v1, Lradiant/KaraokeBridge;->shmMap:Ljava/nio/ByteBuffer;

    .line 775
    :cond_e
    sget-object v0, Lradiant/KaraokeBridge;->shm:Landroid/os/SharedMemory;

    if-eqz v0, :cond_1b

    .line 776
    :try_start_12
    sget-object v0, Lradiant/KaraokeBridge;->shm:Landroid/os/SharedMemory;

    invoke-virtual {v0}, Landroid/os/SharedMemory;->close()V
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_18

    goto :goto_19

    :catchall_18
    move-exception v0

    .line 777
    :goto_19
    sput-object v1, Lradiant/KaraokeBridge;->shm:Landroid/os/SharedMemory;

    .line 779
    :cond_1b
    sput-object v1, Lradiant/KaraokeBridge;->shmBinder:Landroid/os/IBinder;

    .line 780
    return-void
.end method

.method public static cycleVocalGain(Landroid/content/Context;)V
    .registers 4

    .line 342
    const/4 v0, 0x0

    invoke-static {v0}, Lradiant/KaraokeBridge;->getStemLevel(I)F

    move-result v1

    .line 344
    const v2, 0x3dcccccd    # 0.1f

    cmpg-float v2, v1, v2

    if-gez v2, :cond_10

    .line 345
    const v1, 0x3e4ccccd    # 0.2f

    goto :goto_1c

    .line 346
    :cond_10
    const v2, 0x3eb33333    # 0.35f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1b

    .line 347
    const v1, 0x3ee66666    # 0.45f

    goto :goto_1c

    .line 349
    :cond_1b
    const/4 v1, 0x0

    .line 351
    :goto_1c
    invoke-static {p0, v0, v1}, Lradiant/KaraokeBridge;->setStemLevel(Landroid/content/Context;IF)V

    .line 352
    return-void
.end method

.method private static ensureBound(Landroid/content/Context;)V
    .registers 9

    .line 427
    if-nez p0, :cond_3

    return-void

    .line 428
    :cond_3
    sget-object v0, Lradiant/KaraokeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 429
    :try_start_6
    sget-boolean v1, Lradiant/KaraokeBridge;->bound:Z

    if-eqz v1, :cond_18

    sget-object v1, Lradiant/KaraokeBridge;->serviceBinder:Landroid/os/IBinder;

    if-eqz v1, :cond_18

    sget-object v1, Lradiant/KaraokeBridge;->serviceBinder:Landroid/os/IBinder;

    invoke-interface {v1}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v1

    if-eqz v1, :cond_18

    .line 430
    monitor-exit v0

    return-void

    .line 432
    :cond_18
    sput-object p0, Lradiant/KaraokeBridge;->boundContext:Landroid/content/Context;
    :try_end_1a
    .catchall {:try_start_6 .. :try_end_1a} :catchall_db

    .line 433
    nop

    .line 435
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_1d
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    new-instance v4, Landroid/content/ComponentName;

    const-string v5, "com.meowarex.rlmobile.qnn"

    const-string v6, "com.meowarex.rlmobile.karaoke.KaraokeRelayService"

    invoke-direct {v4, v5, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v3

    .line 436
    sget-object v4, Lradiant/KaraokeBridge;->CONN:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v3, v4, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v3
    :try_end_35
    .catchall {:try_start_1d .. :try_end_35} :catchall_36

    .line 439
    goto :goto_54

    .line 437
    :catchall_36
    move-exception v3

    .line 438
    :try_start_37
    const-string v4, "RLKaraokeBridge"

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Bind qnn failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_53
    .catchall {:try_start_37 .. :try_end_53} :catchall_db

    move v3, v2

    .line 440
    :goto_54
    if-nez v3, :cond_8c

    .line 442
    :try_start_56
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    new-instance v5, Landroid/content/ComponentName;

    const-string v6, "com.meowarex.rlmobile.nnapi"

    const-string v7, "com.meowarex.rlmobile.karaoke.KaraokeRelayService"

    invoke-direct {v5, v6, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v4

    .line 443
    sget-object v5, Lradiant/KaraokeBridge;->CONN:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v4, v5, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v3
    :try_end_6e
    .catchall {:try_start_56 .. :try_end_6e} :catchall_6f

    .line 446
    goto :goto_8c

    .line 444
    :catchall_6f
    move-exception v4

    .line 445
    :try_start_70
    const-string v5, "RLKaraokeBridge"

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Bind nnapi failed: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8c
    .catchall {:try_start_70 .. :try_end_8c} :catchall_db

    .line 448
    :cond_8c
    :goto_8c
    if-nez v3, :cond_c4

    .line 450
    :try_start_8e
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    new-instance v5, Landroid/content/ComponentName;

    const-string v6, "com.meowarex.rlmobile"

    const-string v7, "com.meowarex.rlmobile.karaoke.KaraokeRelayService"

    invoke-direct {v5, v6, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v4

    .line 451
    sget-object v5, Lradiant/KaraokeBridge;->CONN:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v4, v5, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v3
    :try_end_a6
    .catchall {:try_start_8e .. :try_end_a6} :catchall_a7

    .line 454
    goto :goto_c4

    .line 452
    :catchall_a7
    move-exception v1

    .line 453
    :try_start_a8
    const-string v4, "RLKaraokeBridge"

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Bind std failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    :cond_c4
    :goto_c4
    sput-boolean v3, Lradiant/KaraokeBridge;->bound:Z

    .line 457
    if-nez v3, :cond_d9

    .line 458
    const-string v1, "RLKaraokeBridge"

    const-string v3, "KaraokeRelayService not reachable; disabling"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    sput-boolean v2, Lradiant/KaraokeBridge;->enabled:Z

    .line 460
    invoke-static {v2}, Lradiant/KaraokeButton;->syncState(Z)V

    .line 461
    const-string v1, "Install Radiant Manager first"

    invoke-static {p0, v1}, Lradiant/KaraokeBridge;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 463
    :cond_d9
    monitor-exit v0

    .line 464
    return-void

    .line 463
    :catchall_db
    move-exception p0

    monitor-exit v0
    :try_end_dd
    .catchall {:try_start_a8 .. :try_end_dd} :catchall_db

    throw p0
.end method

.method private static ensureShmLocked(Landroid/os/IBinder;I)Ljava/nio/ByteBuffer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 758
    sget-object v0, Lradiant/KaraokeBridge;->shm:Landroid/os/SharedMemory;

    if-eqz v0, :cond_1b

    sget-boolean v0, Lradiant/KaraokeBridge;->shmStale:Z

    if-nez v0, :cond_18

    sget-object v0, Lradiant/KaraokeBridge;->shmBinder:Landroid/os/IBinder;

    if-ne v0, p0, :cond_18

    sget-object v0, Lradiant/KaraokeBridge;->shm:Landroid/os/SharedMemory;

    invoke-virtual {v0}, Landroid/os/SharedMemory;->getSize()I

    move-result v0

    if-lt v0, p1, :cond_18

    sget-object v0, Lradiant/KaraokeBridge;->shmMap:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_1b

    .line 759
    :cond_18
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 761
    :cond_1b
    sget-object v0, Lradiant/KaraokeBridge;->shm:Landroid/os/SharedMemory;

    if-nez v0, :cond_34

    .line 762
    const/4 v0, 0x0

    sput-boolean v0, Lradiant/KaraokeBridge;->shmStale:Z

    .line 763
    const-string v0, "rl_kara"

    invoke-static {v0, p1}, Landroid/os/SharedMemory;->create(Ljava/lang/String;I)Landroid/os/SharedMemory;

    move-result-object p1

    sput-object p1, Lradiant/KaraokeBridge;->shm:Landroid/os/SharedMemory;

    .line 764
    sget-object p1, Lradiant/KaraokeBridge;->shm:Landroid/os/SharedMemory;

    invoke-virtual {p1}, Landroid/os/SharedMemory;->mapReadWrite()Ljava/nio/ByteBuffer;

    move-result-object p1

    sput-object p1, Lradiant/KaraokeBridge;->shmMap:Ljava/nio/ByteBuffer;

    .line 765
    sput-object p0, Lradiant/KaraokeBridge;->shmBinder:Landroid/os/IBinder;

    .line 767
    :cond_34
    sget-object p0, Lradiant/KaraokeBridge;->shmMap:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method private static ensureStemsLoaded()V
    .registers 8

    .line 279
    sget-boolean v0, Lradiant/KaraokeBridge;->stemsLoaded:Z

    if-eqz v0, :cond_5

    return-void

    .line 280
    :cond_5
    invoke-static {}, Lradiant/KaraokeBridge;->appContext()Landroid/content/Context;

    move-result-object v0

    .line 281
    sget-object v1, Lradiant/KaraokeBridge;->STEM_LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 282
    :try_start_c
    sget-boolean v2, Lradiant/KaraokeBridge;->stemsLoaded:Z

    if-eqz v2, :cond_12

    monitor-exit v1
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_be

    return-void

    .line 283
    :cond_12
    const/4 v2, 0x0

    if-eqz v0, :cond_b4

    .line 285
    :try_start_15
    const-string v3, "radiant_karaoke"

    invoke-virtual {v0, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 286
    move v4, v2

    :goto_1c
    const/4 v5, 0x3

    if-ge v4, v5, :cond_8a

    .line 287
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "stem_level_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lradiant/KaraokeBridge;->stemLevel:[F

    aget v6, v6, v4

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    .line 288
    cmpl-float v6, v5, v5

    if-eqz v6, :cond_42

    sget-object v5, Lradiant/KaraokeBridge;->stemLevel:[F

    aget v5, v5, v4

    .line 289
    :cond_42
    sget-object v6, Lradiant/KaraokeBridge;->stemLevel:[F

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/4 v7, 0x0

    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    aput v5, v6, v4

    .line 290
    sget-object v5, Lradiant/KaraokeBridge;->stemMuted:[Z

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "stem_mute_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    aput-boolean v6, v5, v4

    .line 291
    sget-object v5, Lradiant/KaraokeBridge;->stemSolo:[Z

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "stem_solo_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    aput-boolean v6, v5, v4

    .line 286
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    .line 293
    :cond_8a
    sget v4, Lradiant/KaraokeBridge;->relayApiVersion:I

    if-nez v4, :cond_96

    const-string v4, "relay_api"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lradiant/KaraokeBridge;->relayApiVersion:I
    :try_end_96
    .catchall {:try_start_15 .. :try_end_96} :catchall_97

    .line 296
    :cond_96
    goto :goto_b4

    .line 294
    :catchall_97
    move-exception v3

    .line 295
    :try_start_98
    const-string v4, "RLKaraokeBridge"

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Loading stem prefs failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    :cond_b4
    :goto_b4
    invoke-static {}, Lradiant/KaraokeBridge;->recomputeEffectiveLocked()V

    .line 300
    if-eqz v0, :cond_ba

    const/4 v2, 0x1

    :cond_ba
    sput-boolean v2, Lradiant/KaraokeBridge;->stemsLoaded:Z

    .line 301
    monitor-exit v1

    .line 302
    return-void

    .line 301
    :catchall_be
    move-exception v0

    monitor-exit v1
    :try_end_c0
    .catchall {:try_start_98 .. :try_end_c0} :catchall_be

    throw v0
.end method

.method public static getChunkFrames()I
    .registers 1

    .line 163
    sget v0, Lradiant/KaraokeBridge;->chunkFrames:I

    return v0
.end method

.method public static getEffectiveGain(I)F
    .registers 1

    .line 247
    invoke-static {}, Lradiant/KaraokeBridge;->ensureStemsLoaded()V

    .line 248
    packed-switch p0, :pswitch_data_12

    .line 252
    const/4 p0, 0x0

    return p0

    .line 251
    :pswitch_8
    sget p0, Lradiant/KaraokeBridge;->effInst:F

    return p0

    .line 250
    :pswitch_b
    sget p0, Lradiant/KaraokeBridge;->effBacking:F

    return p0

    .line 249
    :pswitch_e
    sget p0, Lradiant/KaraokeBridge;->effLead:F

    return p0

    nop

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method

.method public static getLastMs()D
    .registers 2

    .line 159
    sget-wide v0, Lradiant/KaraokeBridge;->lastMs:D

    return-wide v0
.end method

.method public static getLastProvider()Ljava/lang/String;
    .registers 1

    .line 155
    sget-object v0, Lradiant/KaraokeBridge;->lastProvider:Ljava/lang/String;

    return-object v0
.end method

.method public static getMode()Ljava/lang/String;
    .registers 1

    .line 151
    sget-object v0, Lradiant/KaraokeBridge;->mode:Ljava/lang/String;

    return-object v0
.end method

.method public static getStemLevel(I)F
    .registers 3

    .line 189
    invoke-static {p0}, Lradiant/KaraokeBridge;->validStem(I)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 190
    :cond_8
    invoke-static {}, Lradiant/KaraokeBridge;->ensureStemsLoaded()V

    .line 191
    sget-object v0, Lradiant/KaraokeBridge;->STEM_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 192
    :try_start_e
    sget-object v1, Lradiant/KaraokeBridge;->stemLevel:[F

    aget p0, v1, p0

    monitor-exit v0

    return p0

    .line 193
    :catchall_14
    move-exception p0

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_14

    throw p0
.end method

.method public static getVocalGain()F
    .registers 1

    .line 334
    const/4 v0, 0x0

    invoke-static {v0}, Lradiant/KaraokeBridge;->getStemLevel(I)F

    move-result v0

    return v0
.end method

.method private static handleRelayError(Ljava/lang/String;)V
    .registers 3

    .line 748
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Relay returned failure: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RLKaraokeBridge"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 749
    if-eqz p0, :cond_21

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_23

    :cond_21
    const-string v0, ""

    .line 750
    :goto_23
    const-string v1, "outdated fp32"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3e

    .line 751
    const-string v1, "not installed"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3e

    .line 752
    const-string v1, "unsupported"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3c

    goto :goto_3e

    :cond_3c
    const/4 v0, 0x0

    goto :goto_3f

    :cond_3e
    :goto_3e
    const/4 v0, 0x1

    .line 753
    :goto_3f
    if-eqz p0, :cond_42

    goto :goto_44

    :cond_42
    const-string p0, "QNN separation failed"

    :goto_44
    invoke-static {p0, v0}, Lradiant/KaraokeBridge;->onSeparateFailure(Ljava/lang/String;Z)V

    .line 754
    return-void
.end method

.method public static isEnabled()Z
    .registers 1

    .line 147
    sget-boolean v0, Lradiant/KaraokeBridge;->enabled:Z

    return v0
.end method

.method public static isInstPassActive()Z
    .registers 1

    .line 185
    sget-boolean v0, Lradiant/KaraokeBridge;->lastInstReturned:Z

    return v0
.end method

.method public static isStemMuted(I)Z
    .registers 3

    .line 210
    invoke-static {p0}, Lradiant/KaraokeBridge;->validStem(I)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 211
    :cond_8
    invoke-static {}, Lradiant/KaraokeBridge;->ensureStemsLoaded()V

    .line 212
    sget-object v0, Lradiant/KaraokeBridge;->STEM_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 213
    :try_start_e
    sget-object v1, Lradiant/KaraokeBridge;->stemMuted:[Z

    aget-boolean p0, v1, p0

    monitor-exit v0

    return p0

    .line 214
    :catchall_14
    move-exception p0

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_14

    throw p0
.end method

.method public static isStemSolo(I)Z
    .registers 3

    .line 228
    invoke-static {p0}, Lradiant/KaraokeBridge;->validStem(I)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 229
    :cond_8
    invoke-static {}, Lradiant/KaraokeBridge;->ensureStemsLoaded()V

    .line 230
    sget-object v0, Lradiant/KaraokeBridge;->STEM_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 231
    :try_start_e
    sget-object v1, Lradiant/KaraokeBridge;->stemSolo:[Z

    aget-boolean p0, v1, p0

    monitor-exit v0

    return p0

    .line 232
    :catchall_14
    move-exception p0

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_14

    throw p0
.end method

.method public static isStemsSupported()Z
    .registers 2

    .line 173
    invoke-static {}, Lradiant/KaraokeBridge;->ensureStemsLoaded()V

    .line 174
    sget v0, Lradiant/KaraokeBridge;->relayApiVersion:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_9

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    :goto_a
    return v1
.end method

.method public static needsInstPass()Z
    .registers 2

    .line 179
    invoke-static {}, Lradiant/KaraokeBridge;->ensureStemsLoaded()V

    .line 180
    sget v0, Lradiant/KaraokeBridge;->effBacking:F

    sget v1, Lradiant/KaraokeBridge;->effInst:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    return v0
.end method

.method private static onSeparateFailure(Ljava/lang/String;Z)V
    .registers 4

    .line 783
    sget-boolean v0, Lradiant/KaraokeBridge;->enabled:Z

    if-nez v0, :cond_5

    return-void

    .line 784
    :cond_5
    const/4 v0, 0x2

    if-eqz p1, :cond_a

    move p1, v0

    goto :goto_10

    :cond_a
    sget p1, Lradiant/KaraokeBridge;->consecutiveFailures:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lradiant/KaraokeBridge;->consecutiveFailures:I

    .line 785
    :goto_10
    if-lt p1, v0, :cond_2c

    .line 786
    invoke-static {}, Lradiant/KaraokeBridge;->appContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Karaoke disabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lradiant/KaraokeBridge;->tripCircuitBreaker(Landroid/content/Context;Ljava/lang/String;)V

    .line 788
    :cond_2c
    return-void
.end method

.method private static queryStatus(Landroid/os/IBinder;)V
    .registers 8

    .line 526
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 527
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 529
    :try_start_8
    const-string v2, "radiant.karaoke.IRelay"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 530
    sget-object v2, Lradiant/KaraokeBridge;->mode:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 531
    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {p0, v3, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v4

    if-eqz v4, :cond_81

    .line 532
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 533
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-eqz v4, :cond_25

    move v4, v3

    goto :goto_26

    :cond_25
    move v4, v2

    :goto_26
    sput-boolean v4, Lradiant/KaraokeBridge;->karaInstalled:Z

    .line 534
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-eqz v4, :cond_30

    move v4, v3

    goto :goto_31

    :cond_30
    move v4, v2

    :goto_31
    sput-boolean v4, Lradiant/KaraokeBridge;->instInstalled:Z

    .line 535
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 536
    if-eqz v4, :cond_3b

    sput-object v4, Lradiant/KaraokeBridge;->lastProvider:Ljava/lang/String;

    .line 537
    :cond_3b
    invoke-virtual {v1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v4

    sput-wide v4, Lradiant/KaraokeBridge;->lastMs:D

    .line 538
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 539
    const/16 v5, 0x1000

    if-lt v4, v5, :cond_4f

    const/high16 v5, 0x80000

    if-gt v4, v5, :cond_4f

    sput v4, Lradiant/KaraokeBridge;->chunkFrames:I

    .line 540
    :cond_4f
    invoke-virtual {v1}, Landroid/os/Parcel;->dataAvail()I

    move-result v4

    const/4 v5, 0x4

    if-lt v4, v5, :cond_5b

    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    goto :goto_5c

    :cond_5b
    move v4, v3

    .line 541
    :goto_5c
    if-ge v4, v3, :cond_5f

    move v4, v3

    .line 543
    :cond_5f
    sget-object v5, Lradiant/KaraokeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v5
    :try_end_62
    .catchall {:try_start_8 .. :try_end_62} :catchall_88

    .line 544
    :try_start_62
    sget-object v6, Lradiant/KaraokeBridge;->serviceBinder:Landroid/os/IBinder;

    if-eq v6, p0, :cond_6e

    monitor-exit v5
    :try_end_67
    .catchall {:try_start_62 .. :try_end_67} :catchall_7e

    .line 554
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 555
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 544
    return-void

    .line 545
    :cond_6e
    :try_start_6e
    sget p0, Lradiant/KaraokeBridge;->relayApiVersion:I

    if-eq p0, v4, :cond_73

    move v2, v3

    .line 546
    :cond_73
    sput v4, Lradiant/KaraokeBridge;->relayApiVersion:I

    .line 547
    sput-boolean v3, Lradiant/KaraokeBridge;->statusFresh:Z

    .line 548
    monitor-exit v5
    :try_end_78
    .catchall {:try_start_6e .. :try_end_78} :catchall_7e

    .line 549
    if-eqz v2, :cond_81

    :try_start_7a
    invoke-static {v4}, Lradiant/KaraokeBridge;->saveRelayApi(I)V
    :try_end_7d
    .catchall {:try_start_7a .. :try_end_7d} :catchall_88

    goto :goto_81

    .line 548
    :catchall_7e
    move-exception p0

    :try_start_7f
    monitor-exit v5
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_7e

    :try_start_80
    throw p0
    :try_end_81
    .catchall {:try_start_80 .. :try_end_81} :catchall_88

    .line 554
    :cond_81
    :goto_81
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 555
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 556
    goto :goto_a6

    .line 551
    :catchall_88
    move-exception p0

    .line 552
    :try_start_89
    const-string v2, "RLKaraokeBridge"

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Status check error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a5
    .catchall {:try_start_89 .. :try_end_a5} :catchall_a7

    goto :goto_81

    .line 557
    :goto_a6
    return-void

    .line 554
    :catchall_a7
    move-exception p0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 555
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 556
    throw p0
.end method

.method private static queryStatusAsync()V
    .registers 3

    .line 510
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lradiant/KaraokeBridge$3;

    invoke-direct {v1}, Lradiant/KaraokeBridge$3;-><init>()V

    const-string v2, "Karaoke-Status"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 520
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 521
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 522
    return-void
.end method

.method private static recomputeEffectiveLocked()V
    .registers 8

    .line 261
    nop

    .line 262
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_4
    const/4 v3, 0x3

    const/4 v4, 0x1

    if-ge v1, v3, :cond_12

    .line 263
    sget-object v3, Lradiant/KaraokeBridge;->stemSolo:[Z

    aget-boolean v3, v3, v1

    if-eqz v3, :cond_f

    move v2, v4

    .line 262
    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 265
    :cond_12
    new-array v1, v3, [F

    .line 266
    move v5, v0

    :goto_15
    if-ge v5, v3, :cond_37

    .line 267
    const/4 v6, 0x0

    if-eqz v2, :cond_27

    .line 268
    sget-object v7, Lradiant/KaraokeBridge;->stemSolo:[Z

    aget-boolean v7, v7, v5

    if-eqz v7, :cond_24

    sget-object v6, Lradiant/KaraokeBridge;->stemLevel:[F

    aget v6, v6, v5

    :cond_24
    aput v6, v1, v5

    goto :goto_34

    .line 270
    :cond_27
    sget-object v7, Lradiant/KaraokeBridge;->stemMuted:[Z

    aget-boolean v7, v7, v5

    if-eqz v7, :cond_2e

    goto :goto_32

    :cond_2e
    sget-object v6, Lradiant/KaraokeBridge;->stemLevel:[F

    aget v6, v6, v5

    :goto_32
    aput v6, v1, v5

    .line 266
    :goto_34
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    .line 273
    :cond_37
    aget v0, v1, v0

    sput v0, Lradiant/KaraokeBridge;->effLead:F

    .line 274
    aget v0, v1, v4

    sput v0, Lradiant/KaraokeBridge;->effBacking:F

    .line 275
    const/4 v0, 0x2

    aget v0, v1, v0

    sput v0, Lradiant/KaraokeBridge;->effInst:F

    .line 276
    return-void
.end method

.method private static saveRelayApi(I)V
    .registers 4

    .line 323
    invoke-static {}, Lradiant/KaraokeBridge;->appContext()Landroid/content/Context;

    move-result-object v0

    .line 324
    if-nez v0, :cond_7

    return-void

    .line 326
    :cond_7
    :try_start_7
    const-string v1, "radiant_karaoke"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "relay_api"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_1c

    goto :goto_1d

    .line 327
    :catchall_1c
    move-exception p0

    :goto_1d
    nop

    .line 328
    return-void
.end method

.method private static saveStems(Landroid/content/Context;)V
    .registers 5

    .line 305
    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_b

    :cond_7
    invoke-static {}, Lradiant/KaraokeBridge;->appContext()Landroid/content/Context;

    move-result-object p0

    .line 306
    :goto_b
    if-nez p0, :cond_e

    return-void

    .line 308
    :cond_e
    :try_start_e
    const-string v0, "radiant_karaoke"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 309
    sget-object v0, Lradiant/KaraokeBridge;->STEM_LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_1c
    .catchall {:try_start_e .. :try_end_1c} :catchall_79

    .line 310
    nop

    :goto_1d
    const/4 v2, 0x3

    if-ge v1, v2, :cond_71

    .line 311
    :try_start_20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stem_level_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lradiant/KaraokeBridge;->stemLevel:[F

    aget v3, v3, v1

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 312
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stem_mute_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lradiant/KaraokeBridge;->stemMuted:[Z

    aget-boolean v3, v3, v1

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 313
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stem_solo_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lradiant/KaraokeBridge;->stemSolo:[Z

    aget-boolean v3, v3, v1

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 310
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 315
    :cond_71
    monitor-exit v0
    :try_end_72
    .catchall {:try_start_20 .. :try_end_72} :catchall_76

    .line 316
    :try_start_72
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_75
    .catchall {:try_start_72 .. :try_end_75} :catchall_79

    .line 319
    goto :goto_96

    .line 315
    :catchall_76
    move-exception p0

    :try_start_77
    monitor-exit v0
    :try_end_78
    .catchall {:try_start_77 .. :try_end_78} :catchall_76

    :try_start_78
    throw p0
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_79

    .line 317
    :catchall_79
    move-exception p0

    .line 318
    const-string v0, "RLKaraokeBridge"

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Saving stem prefs failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    :goto_96
    return-void
.end method

.method public static separateHop(Ljava/lang/String;[BII)[B
    .registers 5

    .line 674
    if-eqz p1, :cond_b

    if-gtz p3, :cond_5

    goto :goto_b

    .line 675
    :cond_5
    const/4 v0, 0x4

    invoke-static {v0, p0, p1, p2, p3}, Lradiant/KaraokeBridge;->separateLegacy(ILjava/lang/String;[BII)[B

    move-result-object p0

    return-object p0

    .line 674
    :cond_b
    :goto_b
    return-object p1
.end method

.method private static separateLegacy(ILjava/lang/String;[BII)[B
    .registers 15

    .line 679
    const-string v0, "RLKaraokeBridge"

    mul-int/lit8 v1, p4, 0x4

    .line 680
    sget-boolean v2, Lradiant/KaraokeBridge;->enabled:Z

    const/4 v3, 0x4

    if-eqz v2, :cond_183

    if-eqz p2, :cond_183

    array-length v2, p2

    if-ge v2, v3, :cond_10

    goto/16 :goto_183

    .line 683
    :cond_10
    const-wide/16 v4, 0xdac

    invoke-static {v4, v5}, Lradiant/KaraokeBridge;->awaitBinder(J)Landroid/os/IBinder;

    move-result-object v2

    .line 684
    const/4 v4, 0x0

    if-nez v2, :cond_24

    .line 685
    const-string p0, "Karaoke NPU service unavailable"

    invoke-static {p0, v4}, Lradiant/KaraokeBridge;->onSeparateFailure(Ljava/lang/String;Z)V

    .line 686
    mul-int/2addr p3, v3

    invoke-static {p2, p3, v1}, Lradiant/KaraokeBridge;->sliceDryFallback([BII)[B

    move-result-object p0

    return-object p0

    .line 689
    :cond_24
    sget-object v5, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v5}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 690
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5

    .line 691
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v6

    .line 693
    :try_start_31
    array-length v7, p2

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v2, v7}, Lradiant/KaraokeBridge;->ensureShmLocked(Landroid/os/IBinder;I)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 694
    invoke-virtual {v7, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v8

    check-cast v8, Ljava/nio/ByteBuffer;

    .line 695
    array-length v8, p2

    invoke-virtual {v7, p2, v4, v8}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 697
    const-string v8, "radiant.karaoke.IRelay"

    invoke-virtual {v5, v8}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 698
    invoke-virtual {v5, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 699
    array-length p1, p2

    invoke-virtual {v5, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 700
    if-ne p0, v3, :cond_58

    .line 701
    invoke-virtual {v5, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 702
    invoke-virtual {v5, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 704
    :cond_58
    sget-object p1, Lradiant/KaraokeBridge;->shm:Landroid/os/SharedMemory;

    invoke-virtual {p1, v5, v4}, Landroid/os/SharedMemory;->writeToParcel(Landroid/os/Parcel;I)V

    .line 706
    invoke-interface {v2, p0, v5, v6, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-nez p0, :cond_88

    .line 707
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 708
    const-string p0, "Karaoke Binder call failed"

    invoke-static {p0, v4}, Lradiant/KaraokeBridge;->onSeparateFailure(Ljava/lang/String;Z)V

    .line 709
    mul-int/lit8 p0, p3, 0x4

    invoke-static {p2, p0, v1}, Lradiant/KaraokeBridge;->sliceDryFallback([BII)[B

    move-result-object p0
    :try_end_71
    .catch Landroid/os/DeadObjectException; {:try_start_31 .. :try_end_71} :catch_128
    .catchall {:try_start_31 .. :try_end_71} :catchall_e9

    .line 738
    sget-boolean p1, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz p1, :cond_79

    sget-boolean p1, Lradiant/KaraokeBridge;->shmStale:Z

    if-eqz p1, :cond_7c

    .line 739
    :cond_79
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 741
    :cond_7c
    sget-object p1, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 742
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 743
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 709
    return-object p0

    .line 711
    :cond_88
    :try_start_88
    invoke-virtual {v6}, Landroid/os/Parcel;->readException()V

    .line 712
    invoke-virtual {v6}, Landroid/os/Parcel;->readInt()I

    move-result p0

    .line 713
    const/4 p1, 0x1

    if-eq p0, p1, :cond_b6

    .line 714
    invoke-virtual {v6}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lradiant/KaraokeBridge;->handleRelayError(Ljava/lang/String;)V

    .line 715
    mul-int/lit8 p0, p3, 0x4

    invoke-static {p2, p0, v1}, Lradiant/KaraokeBridge;->sliceDryFallback([BII)[B

    move-result-object p0
    :try_end_9f
    .catch Landroid/os/DeadObjectException; {:try_start_88 .. :try_end_9f} :catch_128
    .catchall {:try_start_88 .. :try_end_9f} :catchall_e9

    .line 738
    sget-boolean p1, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz p1, :cond_a7

    sget-boolean p1, Lradiant/KaraokeBridge;->shmStale:Z

    if-eqz p1, :cond_aa

    .line 739
    :cond_a7
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 741
    :cond_aa
    sget-object p1, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 742
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 743
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 715
    return-object p0

    .line 717
    :cond_b6
    :try_start_b6
    sput v4, Lradiant/KaraokeBridge;->consecutiveFailures:I

    .line 718
    invoke-virtual {v6}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    .line 719
    invoke-virtual {v6}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v8

    .line 720
    if-eqz p0, :cond_c4

    sput-object p0, Lradiant/KaraokeBridge;->lastProvider:Ljava/lang/String;

    .line 721
    :cond_c4
    sput-wide v8, Lradiant/KaraokeBridge;->lastMs:D

    .line 723
    new-array p0, v1, [B

    .line 724
    invoke-virtual {v7, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 725
    invoke-virtual {v7, p0, v4, v1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
    :try_end_d1
    .catch Landroid/os/DeadObjectException; {:try_start_b6 .. :try_end_d1} :catch_128
    .catchall {:try_start_b6 .. :try_end_d1} :catchall_e9

    .line 726
    nop

    .line 738
    sget-boolean p1, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz p1, :cond_da

    sget-boolean p1, Lradiant/KaraokeBridge;->shmStale:Z

    if-eqz p1, :cond_dd

    .line 739
    :cond_da
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 741
    :cond_dd
    sget-object p1, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 742
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 743
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 726
    return-object p0

    .line 732
    :catchall_e9
    move-exception p0

    .line 733
    :try_start_ea
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "separate Binder error: "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 734
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 735
    const-string p0, "Karaoke NPU error \u2014 auto-disabled"

    invoke-static {p0, v4}, Lradiant/KaraokeBridge;->onSeparateFailure(Ljava/lang/String;Z)V

    .line 736
    mul-int/2addr p3, v3

    invoke-static {p2, p3, v1}, Lradiant/KaraokeBridge;->sliceDryFallback([BII)[B

    move-result-object p0
    :try_end_111
    .catchall {:try_start_ea .. :try_end_111} :catchall_16b

    .line 738
    sget-boolean p1, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz p1, :cond_119

    sget-boolean p1, Lradiant/KaraokeBridge;->shmStale:Z

    if-eqz p1, :cond_11c

    .line 739
    :cond_119
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 741
    :cond_11c
    sget-object p1, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 742
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 743
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 736
    return-object p0

    .line 727
    :catch_128
    move-exception p0

    .line 728
    :try_start_129
    invoke-virtual {p0}, Landroid/os/DeadObjectException;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "KaraokeRelayService died during separate: "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 730
    invoke-static {}, Lradiant/KaraokeBridge;->appContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "Karaoke NPU process died \u2014 auto-disabled"

    invoke-static {p0, p1}, Lradiant/KaraokeBridge;->tripCircuitBreaker(Landroid/content/Context;Ljava/lang/String;)V

    .line 731
    mul-int/2addr p3, v3

    invoke-static {p2, p3, v1}, Lradiant/KaraokeBridge;->sliceDryFallback([BII)[B

    move-result-object p0
    :try_end_154
    .catchall {:try_start_129 .. :try_end_154} :catchall_16b

    .line 738
    sget-boolean p1, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz p1, :cond_15c

    sget-boolean p1, Lradiant/KaraokeBridge;->shmStale:Z

    if-eqz p1, :cond_15f

    .line 739
    :cond_15c
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 741
    :cond_15f
    sget-object p1, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 742
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 743
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 731
    return-object p0

    .line 738
    :catchall_16b
    move-exception p0

    sget-boolean p1, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz p1, :cond_174

    sget-boolean p1, Lradiant/KaraokeBridge;->shmStale:Z

    if-eqz p1, :cond_177

    .line 739
    :cond_174
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 741
    :cond_177
    sget-object p1, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 742
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 743
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 744
    throw p0

    .line 681
    :cond_183
    :goto_183
    mul-int/2addr p3, v3

    invoke-static {p2, p3, v1}, Lradiant/KaraokeBridge;->sliceDryFallback([BII)[B

    move-result-object p0

    return-object p0
.end method

.method public static separatePcm(Ljava/lang/String;[B)[B
    .registers 5

    .line 668
    if-eqz p1, :cond_10

    array-length v0, p1

    const/4 v1, 0x4

    if-ge v0, v1, :cond_7

    goto :goto_10

    .line 669
    :cond_7
    array-length v0, p1

    div-int/2addr v0, v1

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v1, p0, p1, v2, v0}, Lradiant/KaraokeBridge;->separateLegacy(ILjava/lang/String;[BII)[B

    move-result-object p0

    return-object p0

    .line 668
    :cond_10
    :goto_10
    return-object p1
.end method

.method public static separateStems([BIIIZ[B[B)I
    .registers 24

    .line 572
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    const-string v6, "RLKaraokeBridge"

    mul-int/lit8 v7, v3, 0x4

    .line 573
    sget-boolean v8, Lradiant/KaraokeBridge;->enabled:Z

    const/4 v9, 0x0

    if-eqz v8, :cond_1f9

    if-eqz v0, :cond_1f9

    const/4 v8, 0x4

    if-lt v1, v8, :cond_1f9

    array-length v10, v0

    if-gt v1, v10, :cond_1f9

    if-lez v3, :cond_1f9

    if-eqz v4, :cond_1f9

    array-length v10, v4

    if-ge v10, v7, :cond_26

    goto/16 :goto_1f9

    .line 577
    :cond_26
    const-wide/16 v10, 0xdac

    invoke-static {v10, v11}, Lradiant/KaraokeBridge;->awaitBinder(J)Landroid/os/IBinder;

    move-result-object v10

    .line 578
    if-nez v10, :cond_34

    .line 579
    const-string v0, "Karaoke NPU service unavailable"

    invoke-static {v0, v9}, Lradiant/KaraokeBridge;->onSeparateFailure(Ljava/lang/String;Z)V

    .line 580
    return v9

    .line 582
    :cond_34
    sget-boolean v11, Lradiant/KaraokeBridge;->statusFresh:Z

    if-nez v11, :cond_3b

    .line 583
    invoke-static {v10}, Lradiant/KaraokeBridge;->queryStatus(Landroid/os/IBinder;)V

    .line 585
    :cond_3b
    sget v11, Lradiant/KaraokeBridge;->relayApiVersion:I

    .line 586
    const/4 v12, 0x2

    const/4 v13, 0x1

    if-lt v11, v12, :cond_43

    move v11, v13

    goto :goto_44

    :cond_43
    move v11, v9

    .line 587
    :goto_44
    if-eqz v11, :cond_4f

    if-eqz p4, :cond_4f

    if-eqz v5, :cond_4f

    array-length v12, v5

    if-lt v12, v7, :cond_4f

    move v12, v13

    goto :goto_50

    :cond_4f
    move v12, v9

    .line 588
    :goto_50
    if-eqz v11, :cond_59

    mul-int/lit8 v14, v7, 0x2

    invoke-static {v1, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    goto :goto_5d

    :cond_59
    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 590
    :goto_5d
    sget-object v15, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v15}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 591
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v15

    .line 592
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v8

    .line 594
    :try_start_6a
    invoke-static {v10, v14}, Lradiant/KaraokeBridge;->ensureShmLocked(Landroid/os/IBinder;I)Ljava/nio/ByteBuffer;

    move-result-object v14

    .line 595
    invoke-virtual {v14, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v16

    check-cast v16, Ljava/nio/ByteBuffer;

    .line 596
    invoke-virtual {v14, v0, v9, v1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 599
    const-string v0, "radiant.karaoke.IRelay"

    invoke-virtual {v15, v0}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 600
    if-eqz v11, :cond_92

    .line 601
    nop

    .line 602
    invoke-virtual {v15, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 603
    invoke-virtual {v15, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 604
    invoke-virtual {v15, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 605
    if-eqz v12, :cond_8c

    const/4 v0, 0x3

    goto :goto_8d

    :cond_8c
    move v0, v9

    :goto_8d
    invoke-virtual {v15, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x5

    goto :goto_a2

    .line 607
    :cond_92
    nop

    .line 608
    const-string v0, "karaoke"

    invoke-virtual {v15, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 609
    invoke-virtual {v15, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 610
    invoke-virtual {v15, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 611
    invoke-virtual {v15, v3}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x4

    .line 613
    :goto_a2
    sget-object v1, Lradiant/KaraokeBridge;->shm:Landroid/os/SharedMemory;

    invoke-virtual {v1, v15, v9}, Landroid/os/SharedMemory;->writeToParcel(Landroid/os/Parcel;I)V

    .line 615
    invoke-interface {v10, v0, v15, v8, v9}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    if-nez v0, :cond_cd

    .line 616
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 617
    const-string v0, "Karaoke Binder call failed"

    invoke-static {v0, v9}, Lradiant/KaraokeBridge;->onSeparateFailure(Ljava/lang/String;Z)V
    :try_end_b5
    .catch Landroid/os/DeadObjectException; {:try_start_6a .. :try_end_b5} :catch_1a2
    .catchall {:try_start_6a .. :try_end_b5} :catchall_167

    .line 618
    nop

    .line 657
    sget-boolean v0, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz v0, :cond_be

    sget-boolean v0, Lradiant/KaraokeBridge;->shmStale:Z

    if-eqz v0, :cond_c1

    .line 658
    :cond_be
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 660
    :cond_c1
    sget-object v0, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 661
    invoke-virtual {v15}, Landroid/os/Parcel;->recycle()V

    .line 662
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    .line 618
    return v9

    .line 620
    :cond_cd
    :try_start_cd
    invoke-virtual {v8}, Landroid/os/Parcel;->readException()V

    .line 621
    invoke-virtual {v8}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 622
    if-eq v0, v13, :cond_f5

    .line 623
    invoke-virtual {v8}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lradiant/KaraokeBridge;->handleRelayError(Ljava/lang/String;)V
    :try_end_dd
    .catch Landroid/os/DeadObjectException; {:try_start_cd .. :try_end_dd} :catch_1a2
    .catchall {:try_start_cd .. :try_end_dd} :catchall_167

    .line 624
    nop

    .line 657
    sget-boolean v0, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz v0, :cond_e6

    sget-boolean v0, Lradiant/KaraokeBridge;->shmStale:Z

    if-eqz v0, :cond_e9

    .line 658
    :cond_e6
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 660
    :cond_e9
    sget-object v0, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 661
    invoke-virtual {v15}, Landroid/os/Parcel;->recycle()V

    .line 662
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    .line 624
    return v9

    .line 626
    :cond_f5
    :try_start_f5
    sput v9, Lradiant/KaraokeBridge;->consecutiveFailures:I

    .line 627
    invoke-virtual {v8}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 628
    invoke-virtual {v8}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v1

    .line 629
    if-eqz v11, :cond_106

    invoke-virtual {v8}, Landroid/os/Parcel;->readInt()I

    move-result v3

    goto :goto_107

    :cond_106
    move v3, v13

    .line 630
    :goto_107
    if-eqz v0, :cond_10b

    sput-object v0, Lradiant/KaraokeBridge;->lastProvider:Ljava/lang/String;

    .line 631
    :cond_10b
    sput-wide v1, Lradiant/KaraokeBridge;->lastMs:D
    :try_end_10d
    .catch Landroid/os/DeadObjectException; {:try_start_f5 .. :try_end_10d} :catch_1a2
    .catchall {:try_start_f5 .. :try_end_10d} :catchall_167

    .line 633
    and-int/lit8 v0, v3, 0x5

    if-nez v0, :cond_129

    .line 634
    nop

    .line 657
    sget-boolean v0, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz v0, :cond_11a

    sget-boolean v0, Lradiant/KaraokeBridge;->shmStale:Z

    if-eqz v0, :cond_11d

    .line 658
    :cond_11a
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 660
    :cond_11d
    sget-object v0, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 661
    invoke-virtual {v15}, Landroid/os/Parcel;->recycle()V

    .line 662
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    .line 634
    return v9

    .line 636
    :cond_129
    :try_start_129
    invoke-virtual {v14, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 637
    invoke-virtual {v14, v4, v9, v7}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 638
    and-int/lit8 v0, v3, 0x2

    if-eqz v0, :cond_145

    if-eqz v5, :cond_145

    array-length v0, v5

    if-lt v0, v7, :cond_145

    .line 639
    invoke-virtual {v14, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 640
    invoke-virtual {v14, v5, v9, v7}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    goto :goto_147

    .line 642
    :cond_145
    and-int/lit8 v3, v3, -0x7

    .line 644
    :goto_147
    and-int/lit8 v0, v3, 0x2

    if-eqz v0, :cond_14c

    goto :goto_14d

    :cond_14c
    move v13, v9

    :goto_14d
    sput-boolean v13, Lradiant/KaraokeBridge;->lastInstReturned:Z
    :try_end_14f
    .catch Landroid/os/DeadObjectException; {:try_start_129 .. :try_end_14f} :catch_1a2
    .catchall {:try_start_129 .. :try_end_14f} :catchall_167

    .line 645
    nop

    .line 657
    sget-boolean v0, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz v0, :cond_158

    sget-boolean v0, Lradiant/KaraokeBridge;->shmStale:Z

    if-eqz v0, :cond_15b

    .line 658
    :cond_158
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 660
    :cond_15b
    sget-object v0, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 661
    invoke-virtual {v15}, Landroid/os/Parcel;->recycle()V

    .line 662
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    .line 645
    return v3

    .line 651
    :catchall_167
    move-exception v0

    .line 652
    :try_start_168
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "separate Binder error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 654
    const-string v0, "Karaoke NPU error \u2014 auto-disabled"

    invoke-static {v0, v9}, Lradiant/KaraokeBridge;->onSeparateFailure(Ljava/lang/String;Z)V
    :try_end_18a
    .catchall {:try_start_168 .. :try_end_18a} :catchall_1e1

    .line 655
    nop

    .line 657
    sget-boolean v0, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz v0, :cond_193

    sget-boolean v0, Lradiant/KaraokeBridge;->shmStale:Z

    if-eqz v0, :cond_196

    .line 658
    :cond_193
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 660
    :cond_196
    sget-object v0, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 661
    invoke-virtual {v15}, Landroid/os/Parcel;->recycle()V

    .line 662
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    .line 655
    return v9

    .line 646
    :catch_1a2
    move-exception v0

    .line 647
    :try_start_1a3
    invoke-virtual {v0}, Landroid/os/DeadObjectException;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "KaraokeRelayService died during separate: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 649
    invoke-static {}, Lradiant/KaraokeBridge;->appContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Karaoke NPU process died \u2014 auto-disabled"

    invoke-static {v0, v1}, Lradiant/KaraokeBridge;->tripCircuitBreaker(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1c9
    .catchall {:try_start_1a3 .. :try_end_1c9} :catchall_1e1

    .line 650
    nop

    .line 657
    sget-boolean v0, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz v0, :cond_1d2

    sget-boolean v0, Lradiant/KaraokeBridge;->shmStale:Z

    if-eqz v0, :cond_1d5

    .line 658
    :cond_1d2
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 660
    :cond_1d5
    sget-object v0, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 661
    invoke-virtual {v15}, Landroid/os/Parcel;->recycle()V

    .line 662
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    .line 650
    return v9

    .line 657
    :catchall_1e1
    move-exception v0

    sget-boolean v1, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz v1, :cond_1ea

    sget-boolean v1, Lradiant/KaraokeBridge;->shmStale:Z

    if-eqz v1, :cond_1ed

    .line 658
    :cond_1ea
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V

    .line 660
    :cond_1ed
    sget-object v1, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 661
    invoke-virtual {v15}, Landroid/os/Parcel;->recycle()V

    .line 662
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    .line 663
    throw v0

    .line 575
    :cond_1f9
    :goto_1f9
    return v9
.end method

.method public static setEnabled(Landroid/content/Context;Z)V
    .registers 3

    .line 369
    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_b

    :cond_7
    invoke-static {}, Lradiant/KaraokeBridge;->appContext()Landroid/content/Context;

    move-result-object p0

    .line 370
    :goto_b
    sput-boolean p1, Lradiant/KaraokeBridge;->enabled:Z

    .line 371
    invoke-static {p1}, Lradiant/KaraokeButton;->syncState(Z)V

    .line 373
    const/4 v0, 0x0

    if-eqz p1, :cond_25

    .line 374
    sput v0, Lradiant/KaraokeBridge;->consecutiveFailures:I

    .line 375
    sput-boolean v0, Lradiant/KaraokeBridge;->intentionalUnbind:Z

    .line 376
    sput-boolean v0, Lradiant/KaraokeBridge;->lastInstReturned:Z

    .line 377
    invoke-static {}, Lradiant/KaraokeBridge;->ensureStemsLoaded()V

    .line 378
    invoke-static {p0}, Lradiant/KaraokeBridge;->ensureBound(Landroid/content/Context;)V

    .line 379
    const-string p1, "Karaoke NPU: ON"

    invoke-static {p0, p1}, Lradiant/KaraokeBridge;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_36

    .line 381
    :cond_25
    const/4 p1, 0x1

    sput-boolean p1, Lradiant/KaraokeBridge;->intentionalUnbind:Z

    .line 382
    invoke-static {}, Lradiant/KaraokeBridge;->unbindAndUnload()V

    .line 383
    const-string p1, "Idle"

    sput-object p1, Lradiant/KaraokeBridge;->lastProvider:Ljava/lang/String;

    .line 384
    sput-boolean v0, Lradiant/KaraokeBridge;->lastInstReturned:Z

    .line 385
    const-string p1, "Karaoke NPU: OFF"

    invoke-static {p0, p1}, Lradiant/KaraokeBridge;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 387
    :goto_36
    return-void
.end method

.method public static setMode(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 356
    const-string v0, "instrumental"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_a

    move-object p1, v0

    goto :goto_c

    :cond_a
    const-string p1, "karaoke"

    :goto_c
    sput-object p1, Lradiant/KaraokeBridge;->mode:Ljava/lang/String;

    .line 357
    sget-boolean p1, Lradiant/KaraokeBridge;->enabled:Z

    if-eqz p1, :cond_37

    if-eqz p0, :cond_37

    .line 358
    sget-object p1, Lradiant/KaraokeBridge;->mode:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    const-string p1, "Inst_HQ_3"

    goto :goto_21

    :cond_1f
    const-string p1, "KARA_2"

    :goto_21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Mode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lradiant/KaraokeBridge;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 360
    :cond_37
    return-void
.end method

.method public static setStemLevel(Landroid/content/Context;IF)V
    .registers 5

    .line 197
    invoke-static {p1}, Lradiant/KaraokeBridge;->validStem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 198
    :cond_7
    cmpl-float v0, p2, p2

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    move p2, v1

    .line 199
    :cond_d
    cmpg-float v0, p2, v1

    if-gez v0, :cond_12

    goto :goto_13

    :cond_12
    move v1, p2

    .line 200
    :goto_13
    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float v0, v1, p2

    if-lez v0, :cond_1a

    move v1, p2

    .line 201
    :cond_1a
    invoke-static {}, Lradiant/KaraokeBridge;->ensureStemsLoaded()V

    .line 202
    sget-object p2, Lradiant/KaraokeBridge;->STEM_LOCK:Ljava/lang/Object;

    monitor-enter p2

    .line 203
    :try_start_20
    sget-object v0, Lradiant/KaraokeBridge;->stemLevel:[F

    aput v1, v0, p1

    .line 204
    invoke-static {}, Lradiant/KaraokeBridge;->recomputeEffectiveLocked()V

    .line 205
    monitor-exit p2
    :try_end_28
    .catchall {:try_start_20 .. :try_end_28} :catchall_2c

    .line 206
    invoke-static {p0}, Lradiant/KaraokeBridge;->saveStems(Landroid/content/Context;)V

    .line 207
    return-void

    .line 205
    :catchall_2c
    move-exception p0

    :try_start_2d
    monitor-exit p2
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    throw p0
.end method

.method public static setVocalGain(Landroid/content/Context;F)V
    .registers 3

    .line 338
    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lradiant/KaraokeBridge;->setStemLevel(Landroid/content/Context;IF)V

    .line 339
    return-void
.end method

.method private static sliceDryFallback([BII)[B
    .registers 5

    .line 791
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 792
    :cond_4
    if-nez p1, :cond_a

    array-length v0, p0

    if-ne p2, v0, :cond_a

    return-object p0

    .line 793
    :cond_a
    new-array v0, p2, [B

    .line 794
    if-ltz p1, :cond_1b

    array-length v1, p0

    if-ge p1, v1, :cond_1b

    .line 795
    array-length v1, p0

    sub-int/2addr v1, p1

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 797
    :cond_1b
    return-object v0
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 406
    if-nez p0, :cond_3

    return-void

    .line 407
    :cond_3
    sget-object v0, Lradiant/KaraokeBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lradiant/KaraokeBridge$2;

    invoke-direct {v1, p0, p1}, Lradiant/KaraokeBridge$2;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 415
    return-void
.end method

.method public static toggle(Landroid/content/Context;)V
    .registers 2

    .line 365
    sget-boolean v0, Lradiant/KaraokeBridge;->enabled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p0, v0}, Lradiant/KaraokeBridge;->setEnabled(Landroid/content/Context;Z)V

    .line 366
    return-void
.end method

.method public static toggleStemMute(Landroid/content/Context;I)V
    .registers 5

    .line 218
    invoke-static {p1}, Lradiant/KaraokeBridge;->validStem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 219
    :cond_7
    invoke-static {}, Lradiant/KaraokeBridge;->ensureStemsLoaded()V

    .line 220
    sget-object v0, Lradiant/KaraokeBridge;->STEM_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 221
    :try_start_d
    sget-object v1, Lradiant/KaraokeBridge;->stemMuted:[Z

    sget-object v2, Lradiant/KaraokeBridge;->stemMuted:[Z

    aget-boolean v2, v2, p1

    if-nez v2, :cond_17

    const/4 v2, 0x1

    goto :goto_18

    :cond_17
    const/4 v2, 0x0

    :goto_18
    aput-boolean v2, v1, p1

    .line 222
    invoke-static {}, Lradiant/KaraokeBridge;->recomputeEffectiveLocked()V

    .line 223
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_d .. :try_end_1e} :catchall_22

    .line 224
    invoke-static {p0}, Lradiant/KaraokeBridge;->saveStems(Landroid/content/Context;)V

    .line 225
    return-void

    .line 223
    :catchall_22
    move-exception p0

    :try_start_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw p0
.end method

.method public static toggleStemSolo(Landroid/content/Context;I)V
    .registers 5

    .line 236
    invoke-static {p1}, Lradiant/KaraokeBridge;->validStem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 237
    :cond_7
    invoke-static {}, Lradiant/KaraokeBridge;->ensureStemsLoaded()V

    .line 238
    sget-object v0, Lradiant/KaraokeBridge;->STEM_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 239
    :try_start_d
    sget-object v1, Lradiant/KaraokeBridge;->stemSolo:[Z

    sget-object v2, Lradiant/KaraokeBridge;->stemSolo:[Z

    aget-boolean v2, v2, p1

    if-nez v2, :cond_17

    const/4 v2, 0x1

    goto :goto_18

    :cond_17
    const/4 v2, 0x0

    :goto_18
    aput-boolean v2, v1, p1

    .line 240
    invoke-static {}, Lradiant/KaraokeBridge;->recomputeEffectiveLocked()V

    .line 241
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_d .. :try_end_1e} :catchall_22

    .line 242
    invoke-static {p0}, Lradiant/KaraokeBridge;->saveStems(Landroid/content/Context;)V

    .line 243
    return-void

    .line 241
    :catchall_22
    move-exception p0

    :try_start_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw p0
.end method

.method private static tripCircuitBreaker(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .line 391
    sget-object v0, Lradiant/KaraokeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 392
    :try_start_3
    sget-boolean v1, Lradiant/KaraokeBridge;->enabled:Z

    .line 393
    const/4 v2, 0x0

    if-eqz v1, :cond_11

    .line 394
    sput-boolean v2, Lradiant/KaraokeBridge;->enabled:Z

    .line 395
    const/4 v3, 0x1

    sput-boolean v3, Lradiant/KaraokeBridge;->intentionalUnbind:Z

    .line 396
    const-string v3, "Error"

    sput-object v3, Lradiant/KaraokeBridge;->lastProvider:Ljava/lang/String;

    .line 398
    :cond_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_26

    .line 399
    if-nez v1, :cond_15

    return-void

    .line 400
    :cond_15
    invoke-static {v2}, Lradiant/KaraokeButton;->syncState(Z)V

    .line 401
    invoke-static {}, Lradiant/KaraokeBridge;->unbindAndUnload()V

    .line 402
    if-eqz p0, :cond_1e

    goto :goto_22

    :cond_1e
    invoke-static {}, Lradiant/KaraokeBridge;->appContext()Landroid/content/Context;

    move-result-object p0

    :goto_22
    invoke-static {p0, p1}, Lradiant/KaraokeBridge;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 403
    return-void

    .line 398
    :catchall_26
    move-exception p0

    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0
.end method

.method private static unbindAndUnload()V
    .registers 7

    .line 470
    sget-object v0, Lradiant/KaraokeBridge;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 471
    const/4 v1, 0x1

    :try_start_4
    sput-boolean v1, Lradiant/KaraokeBridge;->intentionalUnbind:Z

    .line 472
    sget-object v2, Lradiant/KaraokeBridge;->serviceBinder:Landroid/os/IBinder;

    .line 473
    sget-object v3, Lradiant/KaraokeBridge;->boundContext:Landroid/content/Context;

    .line 474
    sget-boolean v4, Lradiant/KaraokeBridge;->bound:Z

    .line 475
    const/4 v5, 0x0

    sput-object v5, Lradiant/KaraokeBridge;->serviceBinder:Landroid/os/IBinder;

    .line 476
    const/4 v6, 0x0

    sput-boolean v6, Lradiant/KaraokeBridge;->bound:Z

    .line 477
    sput-object v5, Lradiant/KaraokeBridge;->boundContext:Landroid/content/Context;

    .line 478
    sput-boolean v6, Lradiant/KaraokeBridge;->statusFresh:Z

    .line 479
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_4 .. :try_end_17} :catchall_5d

    .line 481
    sput-boolean v1, Lradiant/KaraokeBridge;->shmStale:Z

    .line 482
    sget-object v0, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 484
    :try_start_21
    invoke-static {}, Lradiant/KaraokeBridge;->closeShmLocked()V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_2a

    .line 486
    sget-object v0, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 487
    goto :goto_31

    .line 486
    :catchall_2a
    move-exception v0

    sget-object v1, Lradiant/KaraokeBridge;->SEP:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 487
    throw v0

    .line 489
    :cond_31
    :goto_31
    if-eqz v2, :cond_50

    .line 490
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 491
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 493
    :try_start_3b
    const-string v5, "radiant.karaoke.IRelay"

    invoke-virtual {v0, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 494
    const/4 v5, 0x3

    invoke-interface {v2, v5, v0, v1, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 495
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_47
    .catchall {:try_start_3b .. :try_end_47} :catchall_48

    goto :goto_49

    .line 496
    :catchall_48
    move-exception v2

    .line 498
    :goto_49
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 499
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 500
    nop

    .line 502
    :cond_50
    if-eqz v4, :cond_5c

    if-eqz v3, :cond_5c

    .line 504
    :try_start_54
    sget-object v0, Lradiant/KaraokeBridge;->CONN:Landroid/content/ServiceConnection;

    invoke-virtual {v3, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_59
    .catchall {:try_start_54 .. :try_end_59} :catchall_5a

    goto :goto_5b

    .line 505
    :catchall_5a
    move-exception v0

    :goto_5b
    nop

    .line 507
    :cond_5c
    return-void

    .line 479
    :catchall_5d
    move-exception v1

    :try_start_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_5d

    throw v1
.end method

.method private static validStem(I)Z
    .registers 2

    .line 257
    if-ltz p0, :cond_7

    const/4 v0, 0x3

    if-ge p0, v0, :cond_7

    const/4 p0, 0x1

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :goto_8
    return p0
.end method
