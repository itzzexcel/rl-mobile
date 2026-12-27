.class public final Lradiant/BeatPulse;
.super Ljava/lang/Object;
.source "BeatPulse.java"

# interfaces
.implements Lyl0/l;
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lradiant/BeatPulse$Plan;
    }
.end annotation


# static fields
.field private static final DISPLAY_SEC:D = 0.02

.field private static final IDLE_STOP_NS:J = 0x1dcd6500L

.field private static final MAX_LIGHT:F = 0.13f

.field private static final MAX_ZOOM:F = 0.1f

.field private static final PLAN_EVERY_NS:J = 0xbebc200L

.field private static final SELF:Lradiant/BeatPulse;

.field private static accent:Z

.field private static broken:Z

.field private static dots:Z

.field private static frameNs:J

.field private static final frameState:Landroidx/compose/runtime/MutableIntState;

.field private static lastDrawNs:J

.field private static lastPlanNs:J

.field private static final light:Landroid/graphics/Paint;

.field private static liquid:Ljava/lang/Object;

.field private static motion:Lradiant/BeatMotion;

.field private static noLiquid:Z

.field private static offsetSec:D

.field private static planner:Ljava/util/concurrent/ExecutorService;

.field private static volatile planning:Z

.field private static scheduled:Z

.field private static strength:F

.field private static tap:Lradiant/BeatTap;

.field private static tick:I

.field private static tint:Z


# direct methods
.method static bridge synthetic -$$Nest$sfputbroken(Z)V
    .registers 1

    sput-boolean p0, Lradiant/BeatPulse;->broken:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputplanning(Z)V
    .registers 1

    sput-boolean p0, Lradiant/BeatPulse;->planning:Z

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 32
    const/4 v0, 0x0

    invoke-static {v0}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;

    move-result-object v0

    sput-object v0, Lradiant/BeatPulse;->frameState:Landroidx/compose/runtime/MutableIntState;

    .line 33
    new-instance v0, Lradiant/BeatPulse;

    invoke-direct {v0}, Lradiant/BeatPulse;-><init>()V

    sput-object v0, Lradiant/BeatPulse;->SELF:Lradiant/BeatPulse;

    .line 36
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lradiant/BeatPulse;->strength:F

    .line 53
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lradiant/BeatPulse;->light:Landroid/graphics/Paint;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static advance()Z
    .registers 14

    .line 145
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 146
    sget-wide v2, Lradiant/BeatPulse;->lastDrawNs:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const v3, 0x3089705f    # 1.0E-9f

    mul-float/2addr v2, v3

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3d4ccccd    # 0.05f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 147
    sput-wide v0, Lradiant/BeatPulse;->lastDrawNs:J

    .line 148
    invoke-static {}, Lradiant/BeatTap;->current()Lradiant/BeatTap;

    move-result-object v3

    .line 149
    sget-object v4, Lradiant/BeatPulse;->tap:Lradiant/BeatTap;

    if-eq v3, v4, :cond_54

    .line 150
    sget-object v4, Lradiant/BeatPulse;->tap:Lradiant/BeatTap;

    if-eqz v4, :cond_2c

    sget-object v4, Lradiant/BeatPulse;->tap:Lradiant/BeatTap;

    invoke-virtual {v4}, Lradiant/BeatTap;->loseClock()V

    .line 151
    :cond_2c
    sput-object v3, Lradiant/BeatPulse;->tap:Lradiant/BeatTap;

    .line 152
    if-eqz v3, :cond_50

    sget-object v4, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    if-eqz v4, :cond_3e

    sget-object v4, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    iget-object v5, v3, Lradiant/BeatTap;->features:Lradiant/BeatFeatures;

    invoke-virtual {v4, v5}, Lradiant/BeatMotion;->reads(Lradiant/BeatFeatures;)Z

    move-result v4

    if-nez v4, :cond_50

    .line 153
    :cond_3e
    new-instance v4, Lradiant/BeatMotion;

    iget-object v5, v3, Lradiant/BeatTap;->features:Lradiant/BeatFeatures;

    invoke-direct {v4, v5}, Lradiant/BeatMotion;-><init>(Lradiant/BeatFeatures;)V

    .line 155
    sget-object v5, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    if-eqz v5, :cond_4e

    sget-object v5, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    invoke-virtual {v4, v5}, Lradiant/BeatMotion;->continueFrom(Lradiant/BeatMotion;)V

    .line 156
    :cond_4e
    sput-object v4, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    .line 158
    :cond_50
    const-wide/16 v4, 0x0

    sput-wide v4, Lradiant/BeatPulse;->lastPlanNs:J

    .line 160
    :cond_54
    sget-object v4, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    if-nez v4, :cond_67

    .line 162
    new-instance v4, Lradiant/BeatMotion;

    new-instance v5, Lradiant/BeatFeatures;

    const v6, 0x472c4400    # 44100.0f

    invoke-direct {v5, v6}, Lradiant/BeatFeatures;-><init>(F)V

    invoke-direct {v4, v5}, Lradiant/BeatMotion;-><init>(Lradiant/BeatFeatures;)V

    sput-object v4, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    .line 164
    :cond_67
    if-eqz v3, :cond_6e

    invoke-virtual {v3, v0, v1}, Lradiant/BeatTap;->heardSec(J)D

    move-result-wide v4

    goto :goto_70

    :cond_6e
    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    .line 165
    :goto_70
    const-wide/16 v6, 0x0

    cmpg-double v8, v4, v6

    const/4 v9, 0x1

    if-gez v8, :cond_7d

    .line 166
    sget-object v0, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    invoke-virtual {v0, v2}, Lradiant/BeatMotion;->rest(F)V

    .line 167
    return v9

    .line 170
    :cond_7d
    sget-wide v10, Lradiant/BeatPulse;->frameNs:J

    sub-long/2addr v10, v0

    long-to-double v10, v10

    const-wide v12, 0x3e112e0be826d695L    # 1.0E-9

    mul-double/2addr v10, v12

    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    const-wide v10, -0x406147ae147ae148L    # -0.03

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    add-double/2addr v4, v6

    .line 171
    iget-object v3, v3, Lradiant/BeatTap;->features:Lradiant/BeatFeatures;

    const-wide v6, 0x3f947ae147ae147bL    # 0.02

    add-double/2addr v4, v6

    sget-wide v6, Lradiant/BeatPulse;->offsetSec:D

    add-double/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Lradiant/BeatFeatures;->frameAt(D)D

    move-result-wide v3

    .line 172
    sget-wide v5, Lradiant/BeatPulse;->lastPlanNs:J

    sub-long v5, v0, v5

    const-wide/32 v7, 0xbebc200

    cmp-long v5, v5, v7

    if-lez v5, :cond_cd

    sget-boolean v5, Lradiant/BeatPulse;->planning:Z

    if-nez v5, :cond_cd

    .line 173
    sput-wide v0, Lradiant/BeatPulse;->lastPlanNs:J

    .line 174
    sput-boolean v9, Lradiant/BeatPulse;->planning:Z

    .line 175
    sget-object v0, Lradiant/BeatPulse;->planner:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_c1

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lradiant/BeatPulse;->planner:Ljava/util/concurrent/ExecutorService;

    .line 176
    :cond_c1
    sget-object v0, Lradiant/BeatPulse;->planner:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lradiant/BeatPulse$Plan;

    sget-object v5, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    invoke-direct {v1, v5, v3, v4}, Lradiant/BeatPulse$Plan;-><init>(Lradiant/BeatMotion;D)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 178
    :cond_cd
    sget-object v0, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    invoke-virtual {v0, v3, v4, v2}, Lradiant/BeatMotion;->step(DF)V

    .line 179
    return v9
.end method

.method private static drawSimple(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroid/graphics/Canvas;FF)V
    .registers 11

    .line 127
    sget-object v0, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    iget v0, v0, Lradiant/BeatMotion;->low:F

    sget v1, Lradiant/BeatPulse;->strength:F

    mul-float/2addr v0, v1

    const v1, 0x3fcccccd    # 1.6f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 128
    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, v0

    const v3, 0x3f8f5c29    # 1.12f

    add-float/2addr v2, v3

    .line 129
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 130
    sget-object v3, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    iget v3, v3, Lradiant/BeatMotion;->flow:F

    float-to-double v3, v3

    const-wide v5, 0x3fdccccccccccccdL    # 0.45

    mul-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    mul-float/2addr v3, p2

    const v5, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, p3

    invoke-virtual {p1, v2, v2, v3, v5}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 131
    sget-object v2, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    iget v2, v2, Lradiant/BeatMotion;->sway:F

    mul-float/2addr v2, v1

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v0, v3

    const v3, 0x3e99999a    # 0.3f

    add-float/2addr v0, v3

    mul-float/2addr v2, v0

    mul-float v0, p2, v4

    mul-float/2addr v4, p3

    invoke-virtual {p1, v2, v0, v4}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 132
    invoke-interface {p0}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    .line 133
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 134
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-lt p0, v0, :cond_8b

    .line 136
    sget-object p0, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    iget p0, p0, Lradiant/BeatMotion;->light:F

    sget v0, Lradiant/BeatPulse;->strength:F

    mul-float/2addr p0, v0

    invoke-static {v1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const v0, 0x42049999    # 33.149998f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/16 v0, 0xff

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 137
    sget-object v0, Lradiant/BeatPulse;->light:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/BlendMode;->COLOR_DODGE:Landroid/graphics/BlendMode;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 138
    sget-object v0, Lradiant/BeatPulse;->light:Landroid/graphics/Paint;

    invoke-static {p0, p0, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 139
    const/4 v3, 0x0

    sget-object v6, Lradiant/BeatPulse;->light:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object v1, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 141
    :cond_8b
    return-void
.end method

.method private static schedule()V
    .registers 2

    .line 183
    sget-boolean v0, Lradiant/BeatPulse;->scheduled:Z

    if-eqz v0, :cond_5

    return-void

    .line 184
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lradiant/BeatPulse;->scheduled:Z

    .line 185
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    sget-object v1, Lradiant/BeatPulse;->SELF:Lradiant/BeatPulse;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 186
    return-void
.end method

.method public static style(I)V
    .registers 5

    .line 63
    and-int/lit8 v0, p0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_8

    move v0, v2

    goto :goto_9

    :cond_8
    move v0, v1

    :goto_9
    sput-boolean v0, Lradiant/BeatPulse;->tint:Z

    .line 64
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v0, v3, :cond_1d

    const-string v0, "Nothing"

    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    move v0, v2

    goto :goto_1e

    :cond_1d
    move v0, v1

    .line 65
    :goto_1e
    if-eqz v0, :cond_26

    and-int/lit8 v3, p0, 0x1

    if-eqz v3, :cond_26

    move v3, v2

    goto :goto_27

    :cond_26
    move v3, v1

    :goto_27
    sput-boolean v3, Lradiant/BeatPulse;->dots:Z

    .line 66
    if-eqz v0, :cond_30

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_30

    move v1, v2

    :cond_30
    sput-boolean v1, Lradiant/BeatPulse;->accent:Z

    .line 67
    return-void
.end method

.method public static wrap(Landroidx/compose/ui/Modifier;II)Landroidx/compose/ui/Modifier;
    .registers 5

    .line 71
    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    sput p1, Lradiant/BeatPulse;->strength:F

    .line 72
    int-to-double p1, p2

    const-wide v0, 0x408f400000000000L    # 1000.0

    div-double/2addr p1, v0

    sput-wide p1, Lradiant/BeatPulse;->offsetSec:D

    .line 73
    sget-boolean p1, Lradiant/BeatPulse;->broken:Z

    if-nez p1, :cond_2c

    sget p1, Lradiant/BeatPulse;->strength:F

    const/4 p2, 0x0

    cmpl-float p1, p1, p2

    if-nez p1, :cond_20

    goto :goto_2c

    .line 75
    :cond_20
    :try_start_20
    sget-object p1, Lradiant/BeatPulse;->SELF:Lradiant/BeatPulse;

    invoke-static {p0, p1}, Landroidx/compose/ui/draw/DrawModifierKt;->drawWithContent(Landroidx/compose/ui/Modifier;Lyl0/l;)Landroidx/compose/ui/Modifier;

    move-result-object p0
    :try_end_26
    .catchall {:try_start_20 .. :try_end_26} :catchall_27

    return-object p0

    .line 76
    :catchall_27
    move-exception p1

    .line 77
    const/4 p1, 0x1

    sput-boolean p1, Lradiant/BeatPulse;->broken:Z

    .line 78
    return-object p0

    .line 73
    :cond_2c
    :goto_2c
    return-object p0
.end method


# virtual methods
.method public doFrame(J)V
    .registers 5

    .line 189
    const/4 v0, 0x0

    sput-boolean v0, Lradiant/BeatPulse;->scheduled:Z

    .line 190
    sput-wide p1, Lradiant/BeatPulse;->frameNs:J

    .line 192
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    sget-wide v0, Lradiant/BeatPulse;->lastDrawNs:J

    sub-long/2addr p1, v0

    const-wide/32 v0, 0x1dcd6500

    cmp-long p1, p1, v0

    if-lez p1, :cond_14

    return-void

    .line 193
    :cond_14
    sget-object p1, Lradiant/BeatPulse;->frameState:Landroidx/compose/runtime/MutableIntState;

    sget p2, Lradiant/BeatPulse;->tick:I

    add-int/lit8 p2, p2, 0x1

    sput p2, Lradiant/BeatPulse;->tick:I

    invoke-interface {p1, p2}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V

    .line 194
    invoke-static {}, Lradiant/BeatPulse;->schedule()V

    .line 195
    return-void
.end method

.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    .line 83
    move-object v1, p1

    check-cast v1, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    .line 84
    sget-object p1, Lradiant/BeatPulse;->frameState:Landroidx/compose/runtime/MutableIntState;

    invoke-interface {p1}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I

    .line 85
    nop

    .line 86
    sget-boolean p1, Lradiant/BeatPulse;->broken:Z

    const-string v11, "BeatPulse"

    const/4 v12, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_22

    .line 88
    :try_start_11
    invoke-static {}, Lradiant/BeatPulse;->advance()Z

    move-result v2

    .line 89
    invoke-static {}, Lradiant/BeatPulse;->schedule()V
    :try_end_18
    .catchall {:try_start_11 .. :try_end_18} :catchall_19

    .line 93
    goto :goto_22

    .line 90
    :catchall_19
    move-exception v0

    move-object p1, v0

    .line 91
    sput-boolean v12, Lradiant/BeatPulse;->broken:Z

    .line 92
    const-string v0, "Stopped"

    invoke-static {v11, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 95
    :cond_22
    :goto_22
    if-nez v2, :cond_2a

    .line 96
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    .line 97
    sget-object p1, Lkotlin/u;->a:Lkotlin/u;

    return-object p1

    .line 100
    :cond_2a
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    .line 101
    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/Size;->getWidth-impl(J)F

    move-result v4

    .line 102
    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/Size;->getHeight-impl(J)F

    move-result v5

    .line 103
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Landroidx/compose/ui/graphics/AndroidCanvas;

    .line 104
    invoke-virtual {v2}, Landroidx/compose/ui/graphics/AndroidCanvas;->getInternalCanvas()Landroid/graphics/Canvas;

    move-result-object v3

    .line 105
    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    move-result p1

    .line 107
    const/4 v0, 0x0

    :try_start_4a
    invoke-virtual {v3, v0, v0, v4, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 108
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x21

    if-lt v0, v6, :cond_87

    sget-boolean v0, Lradiant/BeatPulse;->noLiquid:Z

    if-nez v0, :cond_87

    invoke-virtual {v3}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0
    :try_end_5b
    .catchall {:try_start_4a .. :try_end_5b} :catchall_91

    if-eqz v0, :cond_87

    .line 110
    :try_start_5d
    sget-object v0, Lradiant/BeatPulse;->liquid:Ljava/lang/Object;

    if-nez v0, :cond_68

    new-instance v0, Lradiant/BeatLiquid;

    invoke-direct {v0}, Lradiant/BeatLiquid;-><init>()V

    sput-object v0, Lradiant/BeatPulse;->liquid:Ljava/lang/Object;

    .line 111
    :cond_68
    sget-object v0, Lradiant/BeatPulse;->liquid:Ljava/lang/Object;

    check-cast v0, Lradiant/BeatLiquid;

    sget-object v6, Lradiant/BeatPulse;->motion:Lradiant/BeatMotion;

    sget v7, Lradiant/BeatPulse;->strength:F

    sget-boolean v8, Lradiant/BeatPulse;->dots:Z

    sget-boolean v9, Lradiant/BeatPulse;->tint:Z

    sget-boolean v10, Lradiant/BeatPulse;->accent:Z

    invoke-virtual/range {v0 .. v10}, Lradiant/BeatLiquid;->draw(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/ui/graphics/AndroidCanvas;Landroid/graphics/Canvas;FFLradiant/BeatMotion;FZZZ)V

    .line 112
    sget-object v0, Lkotlin/u;->a:Lkotlin/u;
    :try_end_7b
    .catchall {:try_start_5d .. :try_end_7b} :catchall_7f

    .line 120
    invoke-virtual {v3, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 112
    return-object v0

    .line 113
    :catchall_7f
    move-exception v0

    .line 114
    :try_start_80
    sput-boolean v12, Lradiant/BeatPulse;->noLiquid:Z

    .line 115
    const-string v2, "Liquid effect unavailable, using the simple one"

    invoke-static {v11, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 118
    :cond_87
    invoke-static {v1, v3, v4, v5}, Lradiant/BeatPulse;->drawSimple(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroid/graphics/Canvas;FF)V
    :try_end_8a
    .catchall {:try_start_80 .. :try_end_8a} :catchall_91

    .line 120
    invoke-virtual {v3, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 121
    nop

    .line 122
    sget-object p1, Lkotlin/u;->a:Lkotlin/u;

    return-object p1

    .line 120
    :catchall_91
    move-exception v0

    invoke-virtual {v3, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 121
    throw v0
.end method
