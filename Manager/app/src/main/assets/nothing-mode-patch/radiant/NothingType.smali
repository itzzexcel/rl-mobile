.class public final Lradiant/NothingType;
.super Ljava/lang/Object;
.source "NothingType.java"


# static fields
.field private static final DIGITS:I = 0x2

.field private static final FIRST:I = 0x7e00d077

.field private static final TEXT:I = 0x1

.field private static final TITLE:I

.field private static final families:[Landroidx/compose/ui/text/font/FontFamily;

.field private static loaded:Z

.field private static final styles:[Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/HashMap<",
            "Ljava/lang/Object;",
            "Lw10/c2;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 24
    const/4 v0, 0x3

    new-array v0, v0, [Landroidx/compose/ui/text/font/FontFamily;

    sput-object v0, Lradiant/NothingType;->families:[Landroidx/compose/ui/text/font/FontFamily;

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    filled-new-array {v0, v1, v2}, [Ljava/util/HashMap;

    move-result-object v0

    sput-object v0, Lradiant/NothingType;->styles:[Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static digits(Lw10/c2;)Lw10/c2;
    .registers 2

    .line 40
    const/4 v0, 0x2

    invoke-static {p0, v0}, Lradiant/NothingType;->with(Lw10/c2;I)Lw10/c2;

    move-result-object p0

    return-object p0
.end method

.method public static family(I)Landroidx/compose/ui/text/font/FontFamily;
    .registers 2

    .line 45
    const v0, 0x7e00d077

    sub-int/2addr p0, v0

    .line 46
    if-ltz p0, :cond_10

    sget-object v0, Lradiant/NothingType;->families:[Landroidx/compose/ui/text/font/FontFamily;

    array-length v0, v0

    if-ge p0, v0, :cond_10

    sget-object v0, Lradiant/NothingType;->families:[Landroidx/compose/ui/text/font/FontFamily;

    aget-object p0, v0, p0

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return-object p0
.end method

.method private static load()V
    .registers 5

    .line 72
    sget-boolean v0, Lradiant/NothingType;->loaded:Z

    if-eqz v0, :cond_5

    return-void

    .line 73
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lradiant/NothingType;->loaded:Z

    .line 74
    const-string v1, "Nothing"

    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3c

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-ge v1, v2, :cond_19

    goto :goto_3c

    .line 75
    :cond_19
    sget-object v1, Lradiant/NothingType;->families:[Landroidx/compose/ui/text/font/FontFamily;

    const/16 v2, 0x258

    const-string v3, "Geist-Regular.ttf"

    invoke-static {v3, v2}, Lradiant/NothingType;->read(Ljava/lang/String;I)Landroidx/compose/ui/text/font/FontFamily;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v1, v4

    .line 76
    sget-object v1, Lradiant/NothingType;->families:[Landroidx/compose/ui/text/font/FontFamily;

    const/16 v2, 0x190

    invoke-static {v3, v2}, Lradiant/NothingType;->read(Ljava/lang/String;I)Landroidx/compose/ui/text/font/FontFamily;

    move-result-object v2

    aput-object v2, v1, v0

    .line 77
    sget-object v0, Lradiant/NothingType;->families:[Landroidx/compose/ui/text/font/FontFamily;

    const-string v1, "Ndot-57-Aligned.otf"

    invoke-static {v1, v4}, Lradiant/NothingType;->read(Ljava/lang/String;I)Landroidx/compose/ui/text/font/FontFamily;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 78
    return-void

    .line 74
    :cond_3c
    :goto_3c
    return-void
.end method

.method private static read(Ljava/lang/String;I)Landroidx/compose/ui/text/font/FontFamily;
    .registers 6

    .line 82
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/system/fonts/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 83
    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_20

    return-object v0

    .line 85
    :cond_20
    new-instance v2, Landroid/graphics/Typeface$Builder;

    invoke-direct {v2, v1}, Landroid/graphics/Typeface$Builder;-><init>(Ljava/io/File;)V

    const-string v1, "sans-serif"

    invoke-virtual {v2, v1}, Landroid/graphics/Typeface$Builder;->setFallback(Ljava/lang/String;)Landroid/graphics/Typeface$Builder;

    move-result-object v1

    .line 86
    if-lez p1, :cond_47

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\'wght\' "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Typeface$Builder;->setFontVariationSettings(Ljava/lang/String;)Landroid/graphics/Typeface$Builder;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/graphics/Typeface$Builder;->setWeight(I)Landroid/graphics/Typeface$Builder;

    .line 87
    :cond_47
    invoke-virtual {v1}, Landroid/graphics/Typeface$Builder;->build()Landroid/graphics/Typeface;

    move-result-object p1

    .line 88
    if-nez p1, :cond_4e

    goto :goto_52

    :cond_4e
    invoke-static {p1}, Landroidx/compose/ui/text/font/AndroidTypeface_androidKt;->FontFamily(Landroid/graphics/Typeface;)Landroidx/compose/ui/text/font/FontFamily;

    move-result-object v0
    :try_end_52
    .catchall {:try_start_1 .. :try_end_52} :catchall_53

    :goto_52
    return-object v0

    .line 89
    :catchall_53
    move-exception p1

    .line 90
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not read "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "NothingMode"

    invoke-static {v1, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 91
    return-object v0
.end method

.method public static text(Lw10/c2;)Lw10/c2;
    .registers 2

    .line 36
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lradiant/NothingType;->with(Lw10/c2;I)Lw10/c2;

    move-result-object p0

    return-object p0
.end method

.method public static title(Lw10/c2;)Lw10/c2;
    .registers 2

    .line 32
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lradiant/NothingType;->with(Lw10/c2;I)Lw10/c2;

    move-result-object p0

    return-object p0
.end method

.method private static with(Lw10/c2;I)Lw10/c2;
    .registers 15

    .line 50
    invoke-static {}, Lradiant/NothingType;->load()V

    .line 51
    sget-object v0, Lradiant/NothingType;->families:[Landroidx/compose/ui/text/font/FontFamily;

    aget-object v0, v0, p1

    if-nez v0, :cond_a

    return-object p0

    .line 53
    :cond_a
    :try_start_a
    invoke-virtual {p0}, Lw10/c2;->a()Lw10/s4;

    move-result-object v0

    .line 54
    invoke-virtual {v0}, Lw10/s4;->a()Lq10/a;

    move-result-object v1

    invoke-virtual {v1}, Lq10/a;->d()I

    move-result v1

    const v2, 0x7e00d077

    add-int/2addr v2, p1

    if-ne v1, v2, :cond_1d

    return-object p0

    .line 56
    :cond_1d
    sget-object v1, Lradiant/NothingType;->styles:[Ljava/util/HashMap;

    aget-object p1, v1, p1

    .line 57
    invoke-virtual {p1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lw10/c2;

    .line 58
    if-eqz v1, :cond_2a

    return-object v1

    .line 59
    :cond_2a
    new-instance v3, Lw10/s4;

    new-instance v4, Lq10/a;

    invoke-direct {v4, v2}, Lq10/a;-><init>(I)V

    invoke-virtual {v0}, Lw10/s4;->b()Lq10/d;

    move-result-object v5

    invoke-virtual {v0}, Lw10/s4;->c()Lq10/e;

    move-result-object v6

    invoke-virtual {v0}, Lw10/s4;->d()Lcom/squareup/ui/market/core/text/font/MarketFontStyle;

    move-result-object v7

    invoke-virtual {v0}, Lw10/s4;->e()Lcom/squareup/ui/market/core/text/MarketLineBreak;

    move-result-object v8

    invoke-virtual {v0}, Lw10/s4;->f()Lp10/a;

    move-result-object v9

    .line 60
    invoke-virtual {v0}, Lw10/s4;->g()Lcom/squareup/ui/market/core/text/MarketTextAlignment;

    move-result-object v10

    invoke-virtual {v0}, Lw10/s4;->h()Lq10/c;

    move-result-object v11

    invoke-virtual {v0}, Lw10/s4;->i()Z

    move-result v12

    invoke-direct/range {v3 .. v12}, Lw10/s4;-><init>(Lq10/a;Lq10/d;Lq10/e;Lcom/squareup/ui/market/core/text/font/MarketFontStyle;Lcom/squareup/ui/market/core/text/MarketLineBreak;Lp10/a;Lcom/squareup/ui/market/core/text/MarketTextAlignment;Lq10/c;Z)V

    .line 61
    move-object v4, v3

    new-instance v3, Lw10/c2;

    invoke-virtual {p0}, Lw10/c2;->b()Ll10/d;

    move-result-object v5

    invoke-virtual {p0}, Lw10/c2;->c()Lcom/squareup/ui/market/core/text/MarketTextAlignment;

    move-result-object v6

    invoke-virtual {p0}, Lw10/c2;->d()Lcom/squareup/ui/market/core/text/MarketTextTransform;

    move-result-object v7

    invoke-virtual {p0}, Lw10/c2;->e()Lw10/r4;

    move-result-object v8

    invoke-direct/range {v3 .. v8}, Lw10/c2;-><init>(Lw10/s4;Ll10/d;Lcom/squareup/ui/market/core/text/MarketTextAlignment;Lcom/squareup/ui/market/core/text/MarketTextTransform;Lw10/r4;)V

    .line 62
    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result v0

    const/16 v1, 0x20

    if-le v0, v1, :cond_75

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 63
    :cond_75
    invoke-virtual {p1, p0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_78
    .catchall {:try_start_a .. :try_end_78} :catchall_79

    .line 64
    return-object v3

    .line 65
    :catchall_79
    move-exception v0

    move-object p1, v0

    .line 66
    const-string v0, "NothingMode"

    const-string v1, "Keeping TIDAL\'s typeface"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 67
    return-object p0
.end method
