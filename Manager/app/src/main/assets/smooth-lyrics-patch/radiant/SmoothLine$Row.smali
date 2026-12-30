.class final Lradiant/SmoothLine$Row;
.super Ljava/lang/Object;
.source "SmoothLine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lradiant/SmoothLine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Row"
.end annotation


# instance fields
.field base:F

.field bottom:F

.field em:F

.field left:F

.field final line:I

.field n:I

.field over:F

.field final pieces:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lradiant/SmoothLine$Piece;",
            ">;"
        }
    .end annotation
.end field

.field right:F

.field slope:[D

.field t:[D

.field top:F

.field under:F

.field x:[D


# direct methods
.method constructor <init>(I)V
    .registers 4

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    const/16 v0, 0x8

    new-array v1, v0, [D

    iput-object v1, p0, Lradiant/SmoothLine$Row;->t:[D

    .line 71
    new-array v0, v0, [D

    iput-object v0, p0, Lradiant/SmoothLine$Row;->x:[D

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lradiant/SmoothLine$Row;->pieces:Ljava/util/ArrayList;

    .line 77
    iput p1, p0, Lradiant/SmoothLine$Row;->line:I

    .line 78
    return-void
.end method


# virtual methods
.method key(DD)V
    .registers 9

    .line 81
    iget v0, p0, Lradiant/SmoothLine$Row;->n:I

    if-lez v0, :cond_35

    .line 82
    iget-object v0, p0, Lradiant/SmoothLine$Row;->t:[D

    iget v1, p0, Lradiant/SmoothLine$Row;->n:I

    add-int/lit8 v1, v1, -0x1

    aget-wide v1, v0, v1

    invoke-static {p1, p2, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    .line 83
    iget-object v0, p0, Lradiant/SmoothLine$Row;->x:[D

    iget v1, p0, Lradiant/SmoothLine$Row;->n:I

    add-int/lit8 v1, v1, -0x1

    aget-wide v1, v0, v1

    invoke-static {p3, p4, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p3

    .line 84
    iget-object v0, p0, Lradiant/SmoothLine$Row;->t:[D

    iget v1, p0, Lradiant/SmoothLine$Row;->n:I

    add-int/lit8 v1, v1, -0x1

    aget-wide v1, v0, v1

    sub-double v0, p1, v1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpg-double v0, v0, v2

    if-gez v0, :cond_35

    .line 85
    iget-object p1, p0, Lradiant/SmoothLine$Row;->x:[D

    iget p2, p0, Lradiant/SmoothLine$Row;->n:I

    add-int/lit8 p2, p2, -0x1

    aput-wide p3, p1, p2

    .line 86
    return-void

    .line 89
    :cond_35
    iget v0, p0, Lradiant/SmoothLine$Row;->n:I

    iget-object v1, p0, Lradiant/SmoothLine$Row;->t:[D

    array-length v1, v1

    if-ne v0, v1, :cond_54

    .line 90
    iget-object v0, p0, Lradiant/SmoothLine$Row;->t:[D

    iget v1, p0, Lradiant/SmoothLine$Row;->n:I

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([DI)[D

    move-result-object v0

    iput-object v0, p0, Lradiant/SmoothLine$Row;->t:[D

    .line 91
    iget-object v0, p0, Lradiant/SmoothLine$Row;->x:[D

    iget v1, p0, Lradiant/SmoothLine$Row;->n:I

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([DI)[D

    move-result-object v0

    iput-object v0, p0, Lradiant/SmoothLine$Row;->x:[D

    .line 93
    :cond_54
    iget-object v0, p0, Lradiant/SmoothLine$Row;->t:[D

    iget v1, p0, Lradiant/SmoothLine$Row;->n:I

    aput-wide p1, v0, v1

    .line 94
    iget-object p1, p0, Lradiant/SmoothLine$Row;->x:[D

    iget p2, p0, Lradiant/SmoothLine$Row;->n:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, Lradiant/SmoothLine$Row;->n:I

    aput-wide p3, p1, p2

    .line 95
    return-void
.end method
