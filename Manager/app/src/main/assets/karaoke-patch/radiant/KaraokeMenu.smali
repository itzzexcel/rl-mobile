.class public final Lradiant/KaraokeMenu;
.super Ljava/lang/Object;
.source "KaraokeMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnApplyWindowInsetsListener;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lradiant/KaraokeMenu$ToggleDrawable;,
        Lradiant/KaraokeMenu$StemSliderListener;
    }
.end annotation


# static fields
.field private static final ACT_NOOP:I = 0x0

.field private static final ACT_TICK:I = 0x4

.field private static final ACT_TOGGLE_ENABLED:I = 0x1

.field private static final ACT_TOGGLE_MUTE:I = 0x2

.field private static final ACT_TOGGLE_SOLO:I = 0x3

.field private static final COLOR_MUTE:I = -0x10bbbc

.field private static final COLOR_SOLO:I = -0x154cf8

.field private static final COLOR_SOLO_ROW:I = 0x1aeab308

.field private static final DIM_ALPHA:F = 0.45f

.field private static final INSETS:Lradiant/KaraokeMenu;

.field private static final MAIN:Landroid/os/Handler;

.field private static final STEMS:[I

.field private static final STEM_ICONS:[Ljava/lang/String;

.field private static final STEM_LABELS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "RLKaraokeMenu"

.field private static final TICK:Lradiant/KaraokeMenu;

.field private static final TICK_MS:J = 0x3e8L

.field private static dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

.field private static lastOpenMs:J

.field private static list:Landroid/widget/LinearLayout;

.field private static shownStemsSupported:Z

.field private static sliderDragging:Z

.field private static statusTv:Landroid/widget/TextView;


# instance fields
.field private final action:I

.field private final arg:I


# direct methods
.method static bridge synthetic -$$Nest$sfputsliderDragging(Z)V
    .registers 1

    sput-boolean p0, Lradiant/KaraokeMenu;->sliderDragging:Z

    return-void
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 55
    const/4 v0, 0x1

    const/4 v1, 0x2

    const/4 v2, 0x0

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lradiant/KaraokeMenu;->STEMS:[I

    .line 57
    const-string v0, "Backing vocals"

    const-string v1, "Instrumental"

    const-string v3, "Lead vocals"

    filled-new-array {v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lradiant/KaraokeMenu;->STEM_LABELS:[Ljava/lang/String;

    .line 58
    const-string v0, "ic_human_person_2_large"

    const-string v1, "ic_media_music_note_large"

    const-string v3, "ic_objects_mic_large"

    filled-new-array {v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lradiant/KaraokeMenu;->STEM_ICONS:[Ljava/lang/String;

    .line 69
    new-instance v0, Lradiant/KaraokeMenu;

    invoke-direct {v0, v2, v2}, Lradiant/KaraokeMenu;-><init>(II)V

    sput-object v0, Lradiant/KaraokeMenu;->INSETS:Lradiant/KaraokeMenu;

    .line 70
    new-instance v0, Lradiant/KaraokeMenu;

    const/4 v1, 0x4

    invoke-direct {v0, v1, v2}, Lradiant/KaraokeMenu;-><init>(II)V

    sput-object v0, Lradiant/KaraokeMenu;->TICK:Lradiant/KaraokeMenu;

    .line 71
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lradiant/KaraokeMenu;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>(II)V
    .registers 3

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    iput p1, p0, Lradiant/KaraokeMenu;->action:I

    .line 85
    iput p2, p0, Lradiant/KaraokeMenu;->arg:I

    .line 86
    return-void
.end method

.method private static buildFallbackHeader(Landroid/content/Context;I)Landroid/view/View;
    .registers 9

    .line 197
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 198
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 199
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 200
    invoke-virtual {v2, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 201
    const/16 p1, 0x10

    invoke-static {p0, p1}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    .line 202
    const/16 v4, 0x8

    new-array v4, v4, [F

    const/4 v5, 0x0

    aput v3, v4, v5

    aput v3, v4, v1

    const/4 v5, 0x2

    aput v3, v4, v5

    const/4 v6, 0x3

    aput v3, v4, v6

    const/4 v3, 0x4

    const/4 v6, 0x0

    aput v6, v4, v3

    const/4 v3, 0x5

    aput v6, v4, v3

    const/4 v3, 0x6

    aput v6, v4, v3

    const/4 v3, 0x7

    aput v6, v4, v3

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 203
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 205
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 206
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 207
    const/16 v3, 0x14

    invoke-static {p0, v3}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 208
    invoke-static {p0, p1}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result p1

    const/16 v4, 0xe

    invoke-static {p0, v4}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v2, v3, p1, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 210
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 211
    const-string v3, "Karaoke"

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    const/4 v3, -0x1

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 213
    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 214
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 215
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 217
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 218
    const-string v4, "Accelerated by Qualcomm\u00ae Hexagon\u2122 NPU"

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    const v4, -0x7f000001

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 220
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 221
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 223
    invoke-static {p0, v5}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 224
    invoke-virtual {v2, p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 228
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 229
    const v2, 0x14ffffff

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 230
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 231
    invoke-static {p0, v1}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-direct {v2, v3, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 230
    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    return-object v0
.end method

.method private static chip(Landroid/content/Context;Ljava/lang/String;ZIIILjava/lang/String;)Landroid/view/View;
    .registers 11

    .line 437
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 438
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 439
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 440
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 441
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 442
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 443
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 444
    const/16 v2, 0x8

    invoke-static {p0, v2}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 445
    const/4 v2, 0x1

    if-eqz p2, :cond_37

    .line 446
    invoke-virtual {v1, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 447
    const p3, -0xf5f5f6

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_51

    .line 449
    :cond_37
    const p3, 0x14ffffff

    invoke-virtual {v1, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 450
    invoke-static {p0, v2}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-static {v2, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    const v3, 0x29ffffff

    invoke-virtual {v1, p3, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 451
    const p3, -0x66000001

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 453
    :goto_51
    new-instance p3, Landroid/graphics/drawable/InsetDrawable;

    const/4 v3, 0x5

    invoke-static {p0, v3}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-direct {p3, v1, p0}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;I)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 454
    invoke-virtual {v0, p1, p1, p1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 455
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setSelected(Z)V

    .line 456
    invoke-virtual {v0, p6}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 457
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 458
    new-instance p0, Lradiant/KaraokeMenu;

    invoke-direct {p0, p4, p5}, Lradiant/KaraokeMenu;-><init>(II)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 459
    return-object v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 2

    .line 580
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 569
    const-string v0, "drawable"

    invoke-static {p0, p1, v0}, Lradiant/KaraokeMenu;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 570
    if-nez p1, :cond_e

    .line 571
    const-string p1, "ic_music_note"

    invoke-static {p0, p1, v0}, Lradiant/KaraokeMenu;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 573
    :cond_e
    const/4 v0, 0x0

    if-nez p1, :cond_12

    goto :goto_16

    :cond_12
    :try_start_12
    invoke-virtual {p0, p1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_17

    :goto_16
    return-object v0

    .line 574
    :catchall_17
    move-exception p0

    .line 575
    return-object v0
.end method

.method private static findActivity(Landroid/view/View;)Landroid/app/Activity;
    .registers 3

    .line 107
    const/4 v0, 0x0

    if-nez p0, :cond_5

    move-object p0, v0

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 108
    :goto_9
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_1b

    .line 109
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_14

    .line 110
    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 111
    :cond_14
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_9

    .line 113
    :cond_1b
    return-object v0
.end method

.method private static hintRow(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 463
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 464
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 465
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 466
    const p1, -0x7f000001

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 467
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 468
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 470
    const/16 v1, 0x48

    invoke-static {p0, v1}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 471
    const/16 v1, 0x10

    invoke-static {p0, v1}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 472
    const/16 v1, 0x8

    invoke-static {p0, v1}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 473
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 474
    return-object v0
.end method

.method public static open(Landroid/view/View;)V
    .registers 7

    .line 89
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 90
    sget-wide v2, Lradiant/KaraokeMenu;->lastOpenMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    .line 91
    return-void

    .line 92
    :cond_f
    sput-wide v0, Lradiant/KaraokeMenu;->lastOpenMs:J

    .line 93
    sget-object v0, Lradiant/KaraokeMenu;->dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    if-eqz v0, :cond_1e

    sget-object v0, Lradiant/KaraokeMenu;->dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    invoke-virtual {v0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 94
    return-void

    .line 96
    :cond_1e
    invoke-static {p0}, Lradiant/KaraokeMenu;->findActivity(Landroid/view/View;)Landroid/app/Activity;

    move-result-object p0

    .line 97
    if-eqz p0, :cond_38

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_2b

    goto :goto_38

    .line 100
    :cond_2b
    :try_start_2b
    invoke-static {p0}, Lradiant/KaraokeMenu;->show(Landroid/app/Activity;)V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_2f

    .line 103
    goto :goto_37

    .line 101
    :catchall_2f
    move-exception p0

    .line 102
    const-string v0, "RLKaraokeMenu"

    const-string v1, "Failed opening KaraokeMenu"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 104
    :goto_37
    return-void

    .line 98
    :cond_38
    :goto_38
    return-void
.end method

.method private static refresh()V
    .registers 8

    .line 236
    sget-object v0, Lradiant/KaraokeMenu;->list:Landroid/widget/LinearLayout;

    .line 237
    if-nez v0, :cond_5

    .line 238
    return-void

    .line 239
    :cond_5
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 240
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 242
    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v2

    .line 243
    invoke-static {}, Lradiant/KaraokeBridge;->isStemsSupported()Z

    move-result v3

    .line 244
    sput-boolean v3, Lradiant/KaraokeMenu;->shownStemsSupported:Z

    .line 246
    const-string v4, "ic_objects_mic_large"

    const-string v5, "Karaoke"

    const/4 v6, 0x1

    invoke-static {v0, v4, v5, v2, v6}, Lradiant/KaraokeMenu;->toggleRow(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;ZI)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 248
    nop

    .line 249
    const/4 v2, 0x0

    if-eqz v3, :cond_3b

    .line 250
    move v4, v2

    move v5, v4

    :goto_28
    sget-object v7, Lradiant/KaraokeMenu;->STEMS:[I

    array-length v7, v7

    if-ge v4, v7, :cond_3c

    .line 251
    sget-object v7, Lradiant/KaraokeMenu;->STEMS:[I

    aget v7, v7, v4

    invoke-static {v7}, Lradiant/KaraokeBridge;->isStemSolo(I)Z

    move-result v7

    if-eqz v7, :cond_38

    .line 252
    move v5, v6

    .line 250
    :cond_38
    add-int/lit8 v4, v4, 0x1

    goto :goto_28

    .line 249
    :cond_3b
    move v5, v2

    .line 256
    :cond_3c
    if-eqz v3, :cond_42

    sget-object v4, Lradiant/KaraokeMenu;->STEMS:[I

    array-length v4, v4

    goto :goto_43

    :cond_42
    move v4, v6

    .line 257
    :goto_43
    nop

    :goto_44
    if-ge v2, v4, :cond_52

    .line 258
    xor-int/lit8 v7, v3, 0x1

    invoke-static {v0, v2, v7, v5}, Lradiant/KaraokeMenu;->stemRow(Landroid/view/ViewGroup;IZZ)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    add-int/lit8 v2, v2, 0x1

    goto :goto_44

    .line 260
    :cond_52
    if-nez v3, :cond_5d

    .line 261
    const-string v2, "Update Afterglow Manager for backing/instrumental control"

    invoke-static {v0, v2}, Lradiant/KaraokeMenu;->hintRow(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 264
    :cond_5d
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 265
    const v3, 0x14ffffff

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 266
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 267
    invoke-static {v1, v6}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 268
    const/16 v4, 0x10

    invoke-static {v1, v4}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, 0x4

    invoke-static {v1, v6}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v1, v4}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v1, v6}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v3, v5, v7, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 269
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    invoke-static {}, Lradiant/KaraokeBridge;->getLastProvider()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NNAPI"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9e

    const-string v1, "NNAPI NPU"

    goto :goto_a0

    :cond_9e
    const-string v1, "Hexagon NPU"

    .line 272
    :goto_a0
    const-string v2, "ic_music_note"

    invoke-static {}, Lradiant/KaraokeMenu;->statusText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v1, v3}, Lradiant/KaraokeMenu;->statusRow(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 273
    return-void
.end method

.method private static res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 5

    .line 558
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 561
    :try_start_4
    sget v1, Lcom/aspiro/wamp/R$drawable;->ic_music_note:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    move-result-object p0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_b

    .line 564
    goto :goto_10

    .line 562
    :catchall_b
    move-exception v1

    .line 563
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 565
    :goto_10
    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static row(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/CharSequence;III)Landroid/view/View;
    .registers 11

    .line 288
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 289
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const-string v2, "context_menu_item"

    const-string v3, "layout"

    invoke-static {v0, v2, v3}, Lradiant/KaraokeMenu;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p0, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    .line 290
    const-string v1, "icon"

    const-string v2, "id"

    invoke-static {v0, v1, v2}, Lradiant/KaraokeMenu;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 291
    const-string v4, "title"

    invoke-static {v0, v4, v2}, Lradiant/KaraokeMenu;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 292
    if-eqz v1, :cond_54

    .line 293
    invoke-static {v0, p1}, Lradiant/KaraokeMenu;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 294
    if-eqz p1, :cond_54

    .line 295
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 296
    invoke-virtual {p1, p4}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 297
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 298
    const/16 p1, 0x18

    invoke-static {v0, p1}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result p1

    .line 299
    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    .line 300
    if-eqz p4, :cond_54

    .line 301
    iput p1, p4, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 302
    iput p1, p4, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 303
    invoke-virtual {v1, p4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 307
    :cond_54
    if-eqz v2, :cond_5c

    .line 308
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 309
    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 311
    :cond_5c
    const/4 p1, 0x1

    if-eqz p5, :cond_61

    move p2, p1

    goto :goto_62

    :cond_61
    move p2, v3

    :goto_62
    invoke-virtual {p0, p2}, Landroid/view/View;->setEnabled(Z)V

    .line 312
    if-eqz p5, :cond_68

    goto :goto_69

    :cond_68
    move p1, v3

    :goto_69
    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    .line 313
    if-eqz p5, :cond_74

    new-instance p1, Lradiant/KaraokeMenu;

    invoke-direct {p1, p5, v3}, Lradiant/KaraokeMenu;-><init>(II)V

    goto :goto_75

    :cond_74
    const/4 p1, 0x0

    :goto_75
    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 314
    return-object p0
.end method

.method private static show(Landroid/app/Activity;)V
    .registers 14

    .line 117
    new-instance v0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    const-string v1, "BottomSheetDialogTheme"

    const-string v2, "style"

    invoke-static {p0, v1, v2}, Lradiant/KaraokeMenu;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, p0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;-><init>(Landroid/content/Context;I)V

    .line 118
    invoke-virtual {v0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 119
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 120
    const-string v2, "bottom_sheet_context_menu_dialog"

    const-string v3, "layout"

    invoke-static {p0, v2, v3}, Lradiant/KaraokeMenu;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 121
    const-string v2, "headerContainer"

    const-string v4, "id"

    invoke-static {p0, v2, v4}, Lradiant/KaraokeMenu;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 122
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 123
    const-string v6, "recyclerView"

    invoke-static {p0, v6, v4}, Lradiant/KaraokeMenu;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 124
    if-nez v4, :cond_3e

    move-object v6, v3

    goto :goto_42

    :cond_3e
    invoke-virtual {v4}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    .line 126
    :goto_42
    instance-of v7, v5, Landroid/widget/FrameLayout;

    const v8, -0xebebec    # -1.9683E38f

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v7, :cond_a9

    .line 127
    check-cast v5, Landroid/widget/FrameLayout;

    .line 128
    nop

    .line 130
    :try_start_4e
    const-string v7, "radiant.RLLyrics"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    .line 131
    const-string v11, "track"

    invoke-virtual {v7, v11}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    .line 132
    invoke-virtual {v7, v10}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 133
    invoke-virtual {v7, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 134
    if-eqz v3, :cond_88

    .line 135
    const-string v7, "com.aspiro.wamp.model.Track"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    .line 136
    const-string v11, "com.aspiro.wamp.contextmenu.presentation.header.track.BottomSheetTrackHeader"

    invoke-static {v11}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v11

    .line 138
    const-class v12, Landroid/content/Context;

    filled-new-array {v12, v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v11, v7}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7

    filled-new-array {p0, v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 139
    invoke-virtual {v7, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 140
    invoke-virtual {v5, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    :try_end_86
    .catchall {:try_start_4e .. :try_end_86} :catchall_8a

    .line 141
    move v3, v10

    goto :goto_89

    .line 134
    :cond_88
    move v3, v9

    .line 145
    :goto_89
    goto :goto_93

    .line 143
    :catchall_8a
    move-exception v3

    .line 144
    const-string v7, "RLKaraokeMenu"

    const-string v11, "Using fallback Karaoke header"

    invoke-static {v7, v11, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v3, v9

    .line 146
    :goto_93
    if-nez v3, :cond_a9

    .line 147
    instance-of v3, v6, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v3, :cond_a1

    .line 148
    move-object v3, v6

    check-cast v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v3

    goto :goto_a2

    .line 149
    :cond_a1
    move v3, v8

    .line 150
    :goto_a2
    invoke-static {p0, v3}, Lradiant/KaraokeMenu;->buildFallbackHeader(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 154
    :cond_a9
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 155
    invoke-virtual {v3, v10}, Landroid/widget/ScrollView;->setNestedScrollingEnabled(Z)V

    .line 156
    invoke-virtual {v3, v9}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 157
    if-eqz v6, :cond_c8

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v5

    if-eqz v5, :cond_c8

    .line 158
    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_cb

    .line 160
    :cond_c8
    invoke-virtual {v3, v8}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 162
    :goto_cb
    if-eqz v4, :cond_d2

    .line 163
    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 165
    :cond_d2
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 166
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 167
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {p0, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, p0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    new-instance p0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {p0, v5, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 172
    const/4 v5, 0x3

    invoke-virtual {p0, v5, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 173
    invoke-virtual {v1, v3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    sget-object p0, Lradiant/KaraokeMenu;->INSETS:Lradiant/KaraokeMenu;

    invoke-virtual {v3, p0}, Landroid/widget/ScrollView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 176
    invoke-virtual {v0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->setContentView(Landroid/view/View;)V

    .line 177
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/View;

    if-eqz p0, :cond_109

    .line 178
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, v9}, Landroid/view/View;->setBackgroundColor(I)V

    .line 181
    :cond_109
    :try_start_109
    invoke-virtual {v0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getBehavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object p0

    .line 182
    invoke-virtual {p0, v10}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setSkipCollapsed(Z)V

    .line 183
    invoke-virtual {p0, v5}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V
    :try_end_113
    .catchall {:try_start_109 .. :try_end_113} :catchall_114

    .line 185
    goto :goto_115

    .line 184
    :catchall_114
    move-exception p0

    .line 187
    :goto_115
    sput-object v0, Lradiant/KaraokeMenu;->dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    .line 188
    sput-object v4, Lradiant/KaraokeMenu;->list:Landroid/widget/LinearLayout;

    .line 189
    invoke-static {}, Lradiant/KaraokeMenu;->refresh()V

    .line 190
    invoke-virtual {v0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->show()V

    .line 191
    invoke-virtual {v3}, Landroid/widget/ScrollView;->requestApplyInsets()V

    .line 192
    sget-object p0, Lradiant/KaraokeMenu;->MAIN:Landroid/os/Handler;

    sget-object v0, Lradiant/KaraokeMenu;->TICK:Lradiant/KaraokeMenu;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 193
    sget-object p0, Lradiant/KaraokeMenu;->MAIN:Landroid/os/Handler;

    sget-object v0, Lradiant/KaraokeMenu;->TICK:Lradiant/KaraokeMenu;

    const-wide/16 v1, 0x3e8

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 194
    return-void
.end method

.method private static statusRow(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .registers 11

    .line 478
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 479
    const v5, -0x66000001

    const/4 v6, 0x0

    const v4, -0x4c000001

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v1 .. v6}, Lradiant/KaraokeMenu;->row(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/CharSequence;III)Landroid/view/View;

    move-result-object p0

    .line 480
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 481
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 482
    const p2, -0x66000001

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 483
    const/high16 p2, 0x41500000    # 13.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 484
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 485
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 486
    const/16 p2, 0xa8

    invoke-static {v0, p2}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 487
    sput-object p1, Lradiant/KaraokeMenu;->statusTv:Landroid/widget/TextView;

    .line 488
    invoke-static {v1, p0, p1}, Lradiant/KaraokeMenu;->wrapEnd(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static statusText()Ljava/lang/String;
    .registers 4

    .line 276
    invoke-static {}, Lradiant/KaraokeBridge;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_9

    .line 277
    const-string v0, "Idle \u00b7 0 MB"

    return-object v0

    .line 278
    :cond_9
    invoke-static {}, Lradiant/KaraokeBridge;->isStemsSupported()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-static {}, Lradiant/KaraokeBridge;->needsInstPass()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 279
    invoke-static {}, Lradiant/KaraokeBridge;->isInstPassActive()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 280
    const-string v0, "Inst \u00b7 computing"

    return-object v0

    .line 281
    :cond_1e
    invoke-static {}, Lradiant/KaraokeBridge;->getLastMs()D

    move-result-wide v0

    .line 282
    const-wide/16 v2, 0x0

    cmpl-double v2, v0, v2

    if-lez v2, :cond_46

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_48

    :cond_46
    const-string v0, ""

    .line 283
    :goto_48
    invoke-static {}, Lradiant/KaraokeBridge;->getLastProvider()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static stemRow(Landroid/view/ViewGroup;IZZ)Landroid/view/View;
    .registers 27

    .line 331
    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 332
    sget-object v1, Lradiant/KaraokeMenu;->STEMS:[I

    aget v5, v1, p1

    .line 333
    invoke-static {v5}, Lradiant/KaraokeBridge;->isStemMuted(I)Z

    move-result v2

    .line 334
    if-nez p2, :cond_16

    invoke-static {v5}, Lradiant/KaraokeBridge;->isStemSolo(I)Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v9, 0x1

    goto :goto_17

    :cond_16
    const/4 v9, 0x0

    .line 335
    :goto_17
    if-nez v2, :cond_1f

    if-eqz p3, :cond_1d

    if-eqz v9, :cond_1f

    :cond_1d
    const/4 v10, 0x1

    goto :goto_20

    :cond_1f
    const/4 v10, 0x0

    .line 336
    :goto_20
    if-eqz p2, :cond_25

    const-string v1, "Vocals"

    goto :goto_29

    :cond_25
    sget-object v1, Lradiant/KaraokeMenu;->STEM_LABELS:[Ljava/lang/String;

    aget-object v1, v1, p1

    :goto_29
    move-object v11, v1

    .line 338
    const/16 v1, 0x5c

    invoke-static {v0, v1}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v12

    .line 339
    const/16 v1, 0x28

    invoke-static {v0, v1}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v13

    .line 340
    sget-object v1, Lradiant/KaraokeMenu;->STEM_ICONS:[Ljava/lang/String;

    aget-object v15, v1, p1

    const/4 v1, -0x1

    if-eqz v9, :cond_43

    const v3, -0x154cf8

    move/from16 v18, v3

    goto :goto_45

    :cond_43
    move/from16 v18, v1

    :goto_45
    const/16 v19, 0x0

    const-string v16, ""

    const/16 v17, -0x1

    move-object/from16 v14, p0

    invoke-static/range {v14 .. v19}, Lradiant/KaraokeMenu;->row(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/CharSequence;III)Landroid/view/View;

    move-result-object v3

    .line 341
    const v14, 0x3ee66666    # 0.45f

    if-nez v10, :cond_59

    .line 342
    invoke-virtual {v3, v14}, Landroid/view/View;->setAlpha(F)V

    .line 343
    :cond_59
    new-instance v15, Landroid/widget/FrameLayout;

    invoke-direct {v15, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 344
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v1, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 346
    const/16 v3, 0xc

    const/16 v4, 0x8

    if-eqz v9, :cond_a3

    .line 347
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 348
    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v14}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 349
    invoke-static {v0, v3}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v14, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 350
    const v8, 0x1aeab308

    invoke-virtual {v14, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 351
    invoke-virtual {v6, v14}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 352
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 354
    invoke-static {v0, v4}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v14

    const/4 v3, 0x2

    invoke-static {v0, v3}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v0, v4}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v0, v3}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v8, v14, v1, v7, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 355
    invoke-virtual {v15, v6, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 358
    :cond_a3
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 359
    const/4 v1, 0x1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 361
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 362
    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 363
    const/16 v14, 0x10

    invoke-virtual {v8, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 365
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 366
    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 367
    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 368
    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 369
    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 370
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 371
    if-eqz v9, :cond_db

    .line 372
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 373
    :cond_db
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    const/4 v4, 0x0

    invoke-direct {v6, v4, v14, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 376
    invoke-static {v5}, Lradiant/KaraokeBridge;->getStemLevel(I)F

    move-result v3

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/16 v6, 0x64

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 377
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 378
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v14, "%"

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 379
    const v6, -0x4c000001

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 380
    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 381
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 382
    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 383
    const v6, 0x800015

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 384
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 385
    const/16 v14, 0x2c

    invoke-static {v0, v14}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v14

    move-object/from16 v21, v0

    const/4 v0, -0x2

    invoke-direct {v6, v14, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 384
    invoke-virtual {v8, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 387
    nop

    .line 388
    if-eqz v2, :cond_148

    const-string v0, "Unmute "

    goto :goto_14a

    :cond_148
    const-string v0, "Mute "

    :goto_14a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 387
    move-object v0, v1

    const-string v1, "M"

    move v14, v3

    const v3, -0x10bbbc

    move-object/from16 v22, v4

    const/4 v4, 0x2

    move/from16 v19, v9

    move/from16 p3, v10

    move/from16 v20, v12

    move v9, v14

    move-object/from16 v10, v22

    const/4 v12, -0x1

    move-object v14, v0

    move-object/from16 v0, v21

    invoke-static/range {v0 .. v6}, Lradiant/KaraokeMenu;->chip(Landroid/content/Context;Ljava/lang/String;ZIIILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 389
    if-nez p2, :cond_1ad

    .line 390
    nop

    .line 391
    if-eqz v19, :cond_186

    const-string v1, "Unsolo "

    goto :goto_188

    :cond_186
    const-string v1, "Solo "

    :goto_188
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 390
    const-string v1, "S"

    const v3, -0x154cf8

    const/4 v4, 0x3

    move/from16 v2, v19

    invoke-static/range {v0 .. v6}, Lradiant/KaraokeMenu;->chip(Landroid/content/Context;Ljava/lang/String;ZIIILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 394
    :cond_1ad
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 397
    new-instance v1, Landroid/widget/SeekBar;

    invoke-direct {v1, v0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 398
    const/16 v2, 0x64

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 399
    invoke-virtual {v1, v9}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 400
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/SeekBar;->setSplitTrack(Z)V

    .line 401
    invoke-static {v12}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 402
    const v2, 0x33ffffff

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 404
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 405
    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 406
    invoke-virtual {v2, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 407
    const/16 v3, 0x10

    invoke-static {v0, v3}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v4

    .line 408
    invoke-virtual {v2, v4, v4}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    .line 409
    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 410
    const/16 v2, 0x8

    invoke-static {v0, v2}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setThumbOffset(I)V

    .line 411
    invoke-static {v0, v2}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 412
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v2, v4}, Landroid/widget/SeekBar;->setPadding(IIII)V

    .line 413
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " level"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 414
    new-instance v2, Lradiant/KaraokeMenu$StemSliderListener;

    invoke-direct {v2, v5, v10}, Lradiant/KaraokeMenu$StemSliderListener;-><init>(ILandroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 416
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 418
    if-nez p3, :cond_234

    .line 419
    const v2, 0x3ee66666    # 0.45f

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 420
    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 421
    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setAlpha(F)V

    .line 424
    :cond_234
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const/16 v3, 0x10

    invoke-direct {v1, v12, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 427
    const/16 v2, 0x48

    invoke-static {v0, v2}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 428
    const/16 v2, 0xc

    invoke-static {v0, v2}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 429
    invoke-virtual {v15, v7, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v1, v20

    invoke-direct {v0, v12, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 431
    return-object v15
.end method

.method private static toggleRow(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;ZI)Landroid/view/View;
    .registers 12

    .line 318
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 319
    const/4 v4, -0x1

    const/4 v5, -0x1

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v6, p4

    invoke-static/range {v1 .. v6}, Lradiant/KaraokeMenu;->row(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/CharSequence;III)Landroid/view/View;

    move-result-object p0

    .line 320
    new-instance p1, Landroid/widget/ImageView;

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 321
    new-instance p2, Lradiant/KaraokeMenu$ToggleDrawable;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p4

    iget p4, p4, Landroid/util/DisplayMetrics;->density:F

    invoke-direct {p2, p3, p4}, Lradiant/KaraokeMenu$ToggleDrawable;-><init>(ZF)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 322
    invoke-static {v1, p0, p1}, Lradiant/KaraokeMenu;->wrapEnd(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static wrapEnd(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)Landroid/view/View;
    .registers 8

    .line 492
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 493
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 494
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 495
    if-eqz v1, :cond_16

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v2, :cond_16

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_1c

    :cond_16
    const/16 v1, 0x38

    invoke-static {p0, v1}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result v1

    .line 496
    :goto_1c
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const v2, 0x800015

    const/4 v4, -0x2

    invoke-direct {p1, v4, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 500
    const/16 v2, 0x10

    invoke-static {p0, v2}, Lradiant/KaraokeMenu;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 501
    const/4 p0, 0x0

    invoke-virtual {p2, p0}, Landroid/view/View;->setClickable(Z)V

    .line 502
    const/4 p0, 0x2

    invoke-virtual {p2, p0}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 503
    invoke-virtual {v0, p2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 504
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 505
    return-object v0
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 7

    .line 550
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_11

    .line 551
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    goto :goto_15

    .line 552
    :cond_11
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    .line 553
    :goto_15
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 554
    return-object p2
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 510
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 511
    iget v0, p0, Lradiant/KaraokeMenu;->action:I

    packed-switch v0, :pswitch_data_1e

    .line 522
    return-void

    .line 519
    :pswitch_a
    iget v0, p0, Lradiant/KaraokeMenu;->arg:I

    invoke-static {p1, v0}, Lradiant/KaraokeBridge;->toggleStemSolo(Landroid/content/Context;I)V

    .line 520
    goto :goto_1a

    .line 516
    :pswitch_10
    iget v0, p0, Lradiant/KaraokeMenu;->arg:I

    invoke-static {p1, v0}, Lradiant/KaraokeBridge;->toggleStemMute(Landroid/content/Context;I)V

    .line 517
    goto :goto_1a

    .line 513
    :pswitch_16
    invoke-static {p1}, Lradiant/KaraokeBridge;->toggle(Landroid/content/Context;)V

    .line 514
    nop

    .line 524
    :goto_1a
    invoke-static {}, Lradiant/KaraokeMenu;->refresh()V

    .line 525
    return-void

    :pswitch_data_1e
    .packed-switch 0x1
        :pswitch_16
        :pswitch_10
        :pswitch_a
    .end packed-switch
.end method

.method public run()V
    .registers 4

    .line 530
    iget v0, p0, Lradiant/KaraokeMenu;->action:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_6

    .line 531
    return-void

    .line 532
    :cond_6
    sget-object v0, Lradiant/KaraokeMenu;->dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    .line 533
    if-eqz v0, :cond_34

    invoke-virtual {v0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_34

    .line 537
    :cond_11
    invoke-static {}, Lradiant/KaraokeBridge;->isStemsSupported()Z

    move-result v0

    sget-boolean v1, Lradiant/KaraokeMenu;->shownStemsSupported:Z

    if-eq v0, v1, :cond_21

    sget-boolean v0, Lradiant/KaraokeMenu;->sliderDragging:Z

    if-nez v0, :cond_21

    .line 539
    invoke-static {}, Lradiant/KaraokeMenu;->refresh()V

    goto :goto_2c

    .line 541
    :cond_21
    sget-object v0, Lradiant/KaraokeMenu;->statusTv:Landroid/widget/TextView;

    .line 542
    if-eqz v0, :cond_2c

    .line 543
    invoke-static {}, Lradiant/KaraokeMenu;->statusText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 545
    :cond_2c
    :goto_2c
    sget-object v0, Lradiant/KaraokeMenu;->MAIN:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 546
    return-void

    .line 534
    :cond_34
    :goto_34
    const/4 v0, 0x0

    sput-object v0, Lradiant/KaraokeMenu;->statusTv:Landroid/widget/TextView;

    .line 535
    return-void
.end method
