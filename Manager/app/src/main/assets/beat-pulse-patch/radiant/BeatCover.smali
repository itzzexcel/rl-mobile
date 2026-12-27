.class public final Lradiant/BeatCover;
.super Ljava/lang/Object;
.source "BeatCover.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Lc0/c;


# static fields
.field private static final LOADER:Ljava/util/concurrent/ExecutorService;

.field static final SIZE:I = 0x80

.field static volatile current:Landroid/graphics/Bitmap;

.field private static volatile newest:I

.field private static volatile requested:Ljava/lang/String;


# instance fields
.field private final albumId:I

.field private volatile loaded:Landroid/graphics/drawable/Drawable;

.field private final token:I

.field private final uuid:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 26
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lradiant/BeatCover;->LOADER:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>(ILjava/lang/String;I)V
    .registers 4

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput p1, p0, Lradiant/BeatCover;->albumId:I

    .line 37
    iput-object p2, p0, Lradiant/BeatCover;->uuid:Ljava/lang/String;

    .line 38
    iput p3, p0, Lradiant/BeatCover;->token:I

    .line 39
    return-void
.end method

.method private failed()V
    .registers 3

    .line 91
    iget v0, p0, Lradiant/BeatCover;->token:I

    sget v1, Lradiant/BeatCover;->newest:I

    if-ne v0, v1, :cond_9

    const/4 v0, 0x0

    sput-object v0, Lradiant/BeatCover;->requested:Ljava/lang/String;

    .line 92
    :cond_9
    return-void
.end method

.method private keep(Landroid/graphics/drawable/Drawable;)V
    .registers 6

    .line 95
    const/4 v0, 0x0

    iput-object v0, p0, Lradiant/BeatCover;->loaded:Landroid/graphics/drawable/Drawable;

    .line 96
    iget v1, p0, Lradiant/BeatCover;->token:I

    sget v2, Lradiant/BeatCover;->newest:I

    if-eq v1, v2, :cond_a

    return-void

    .line 97
    :cond_a
    instance-of v1, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v1, :cond_15

    move-object v0, p1

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 98
    :cond_15
    const/4 v1, 0x0

    const/16 v2, 0x80

    if-nez v0, :cond_2c

    .line 99
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 100
    invoke-virtual {p1, v1, v1, v2, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 101
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_3a

    .line 102
    :cond_2c
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p1

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-eq p1, v3, :cond_3a

    .line 103
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v0, p1, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 106
    :cond_3a
    :goto_3a
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v1, 0x200

    const/4 v3, 0x1

    if-lt p1, v1, :cond_5c

    .line 107
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    invoke-static {v0, p1, v1, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_3a

    .line 109
    :cond_5c
    invoke-static {v0, v2, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    sput-object p1, Lradiant/BeatCover;->current:Landroid/graphics/Bitmap;

    .line 110
    return-void
.end method

.method private request()V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "currentApplication"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/content/Context;

    .line 60
    move-object v0, v4

    check-cast v0, Lud0/b$a;

    invoke-interface {v0}, Lud0/b$a;->a()Lud0/b;

    move-result-object v0

    invoke-interface {v0}, Lud0/b;->a()Lpd0/e;

    move-result-object v0

    check-cast v0, Lcom/tidal/android/image/coil/base/CoilImageLoader;

    iget-object v0, v0, Lcom/tidal/android/image/coil/base/CoilImageLoader;->a:Lcoil/e;

    .line 61
    new-instance v3, Lpd0/g;

    new-instance v5, Lcom/tidal/android/image/core/b$a;

    iget v1, p0, Lradiant/BeatCover;->albumId:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget-object v6, p0, Lradiant/BeatCover;->uuid:Ljava/lang/String;

    invoke-direct {v5, v1, v6}, Lcom/tidal/android/image/core/b$a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v11}, Lpd0/g;-><init>(Landroid/content/Context;Lcom/tidal/android/image/core/b;Lcom/tidal/android/image/core/b$h$a;Lcom/tidal/android/image/core/b$h$a;ZLjava/util/List;Lpd0/f;Z)V

    .line 63
    invoke-static {v3, v2}, Lcom/tidal/android/image/coil/c;->a(Lpd0/g;Landroidx/compose/ui/layout/ContentScale;)Lcoil/request/h;

    move-result-object v1

    invoke-static {v1}, Lcoil/request/h;->a(Lcoil/request/h;)Lcoil/request/h$a;

    move-result-object v1

    .line 64
    iget-object v2, v1, Lcoil/request/h$a;->b:Lcoil/request/b;

    .line 65
    new-instance v3, Lcoil/request/b;

    iget-object v4, v2, Lcoil/request/b;->a:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v5, v2, Lcoil/request/b;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v6, v2, Lcoil/request/b;->c:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v7, v2, Lcoil/request/b;->d:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v8, v2, Lcoil/request/b;->e:Le0/c$a;

    iget-object v9, v2, Lcoil/request/b;->f:Lcoil/size/Precision;

    iget-object v10, v2, Lcoil/request/b;->g:Landroid/graphics/Bitmap$Config;

    iget-boolean v11, v2, Lcoil/request/b;->h:Z

    iget-object v12, v2, Lcoil/request/b;->i:Lcoil/request/CachePolicy;

    iget-object v13, v2, Lcoil/request/b;->j:Lcoil/request/CachePolicy;

    sget-object v14, Lcoil/request/CachePolicy;->DISABLED:Lcoil/request/CachePolicy;

    invoke-direct/range {v3 .. v14}, Lcoil/request/b;-><init>(Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Le0/c$a;Lcoil/size/Precision;Landroid/graphics/Bitmap$Config;ZLcoil/request/CachePolicy;Lcoil/request/CachePolicy;Lcoil/request/CachePolicy;)V

    iput-object v3, v1, Lcoil/request/h$a;->b:Lcoil/request/b;

    .line 67
    iput-object p0, v1, Lcoil/request/h$a;->d:Lc0/c;

    .line 68
    invoke-virtual {v1}, Lcoil/request/h$a;->a()Lcoil/request/h;

    move-result-object v1

    invoke-interface {v0, v1}, Lcoil/e;->b(Lcoil/request/h;)Lcoil/request/d;

    .line 69
    return-void
.end method

.method public static show(ILjava/lang/String;)V
    .registers 5

    .line 43
    if-eqz p1, :cond_24

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_24

    sget-object v0, Lradiant/BeatCover;->requested:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_24

    .line 44
    :cond_11
    sput-object p1, Lradiant/BeatCover;->requested:Ljava/lang/String;

    .line 45
    sget-object v0, Lradiant/BeatCover;->LOADER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lradiant/BeatCover;

    sget v2, Lradiant/BeatCover;->newest:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lradiant/BeatCover;->newest:I

    invoke-direct {v1, p0, p1, v2}, Lradiant/BeatCover;-><init>(ILjava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 46
    return-void

    .line 43
    :cond_24
    :goto_24
    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    .line 73
    if-nez p1, :cond_6

    .line 74
    invoke-direct {p0}, Lradiant/BeatCover;->failed()V

    .line 75
    return-void

    .line 77
    :cond_6
    iput-object p1, p0, Lradiant/BeatCover;->loaded:Landroid/graphics/drawable/Drawable;

    .line 78
    sget-object p1, Lradiant/BeatCover;->LOADER:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, p0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 79
    return-void
.end method

.method public b(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    .line 82
    return-void
.end method

.method public c(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    .line 86
    invoke-direct {p0}, Lradiant/BeatCover;->failed()V

    .line 87
    return-void
.end method

.method public run()V
    .registers 4

    .line 50
    :try_start_0
    iget-object v0, p0, Lradiant/BeatCover;->loaded:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_8

    invoke-direct {p0}, Lradiant/BeatCover;->request()V

    goto :goto_d

    .line 51
    :cond_8
    iget-object v0, p0, Lradiant/BeatCover;->loaded:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, v0}, Lradiant/BeatCover;->keep(Landroid/graphics/drawable/Drawable;)V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    .line 55
    :goto_d
    goto :goto_19

    .line 52
    :catchall_e
    move-exception v0

    .line 53
    const-string v1, "BeatPulse"

    const-string v2, "No cover"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 54
    invoke-direct {p0}, Lradiant/BeatCover;->failed()V

    .line 56
    :goto_19
    return-void
.end method
