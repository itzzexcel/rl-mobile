.class public final Lradiant/NothingRefresh;
.super Ljava/lang/Object;
.source "NothingRefresh.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/app/Activity;)V
    .registers 1

    .line 18
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-static {p0}, Lradiant/NothingRefresh;->apply(Landroid/view/Window;)V

    .line 19
    return-void
.end method

.method public static apply(Landroid/app/Dialog;)V
    .registers 1

    .line 23
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-static {p0}, Lradiant/NothingRefresh;->apply(Landroid/view/Window;)V

    .line 24
    return-void
.end method

.method private static apply(Landroid/view/Window;)V
    .registers 11

    .line 27
    const-string v0, "NothingMode"

    const-string v1, "Nothing"

    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8f

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_8f

    if-nez p0, :cond_16

    goto/16 :goto_8f

    .line 29
    :cond_16
    :try_start_16
    invoke-virtual {p0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 30
    invoke-virtual {v1}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v2

    .line 31
    invoke-virtual {v2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v3

    .line 32
    invoke-virtual {v1}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v1

    array-length v4, v1

    const/4 v5, 0x0

    move v6, v5

    :goto_2d
    if-ge v6, v4, :cond_50

    aget-object v7, v1, v6

    .line 33
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v8

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v9

    if-ne v8, v9, :cond_4d

    .line 34
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v8

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v9

    if-ne v8, v9, :cond_4d

    .line 35
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v7

    invoke-static {v3, v7}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 32
    :cond_4d
    add-int/lit8 v6, v6, 0x1

    goto :goto_2d

    .line 38
    :cond_50
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 39
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    .line 40
    invoke-virtual {p0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 41
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x23

    if-lt v1, v2, :cond_6b

    .line 43
    invoke-virtual {p0, v5}, Landroid/view/Window;->setFrameRatePowerSavingsBalanced(Z)V

    .line 44
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/high16 v1, -0x3f800000    # -4.0f

    invoke-virtual {p0, v1}, Landroid/view/View;->setRequestedFrameRate(F)V

    .line 46
    :cond_6b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Asked for "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " Hz"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_87
    .catchall {:try_start_16 .. :try_end_87} :catchall_88

    .line 49
    goto :goto_8e

    .line 47
    :catchall_88
    move-exception p0

    .line 48
    const-string v1, "Refresh rate left as it was"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 50
    :goto_8e
    return-void

    .line 27
    :cond_8f
    :goto_8f
    return-void
.end method
