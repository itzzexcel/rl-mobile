.class final Lradiant/KaraokeMenu$StemSliderListener;
.super Ljava/lang/Object;
.source "KaraokeMenu.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lradiant/KaraokeMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StemSliderListener"
.end annotation


# instance fields
.field private final stem:I

.field private final valTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(ILandroid/widget/TextView;)V
    .registers 3

    .line 646
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 647
    iput p1, p0, Lradiant/KaraokeMenu$StemSliderListener;->stem:I

    .line 648
    iput-object p2, p0, Lradiant/KaraokeMenu$StemSliderListener;->valTv:Landroid/widget/TextView;

    .line 649
    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 7

    .line 653
    iget-object v0, p0, Lradiant/KaraokeMenu$StemSliderListener;->valTv:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 654
    if-eqz p3, :cond_27

    .line 655
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object p1

    iget p3, p0, Lradiant/KaraokeMenu$StemSliderListener;->stem:I

    int-to-float p2, p2

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p2, v0

    invoke-static {p1, p3, p2}, Lradiant/KaraokeBridge;->setStemLevel(Landroid/content/Context;IF)V

    .line 657
    :cond_27
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 4

    .line 661
    const/4 v0, 0x1

    invoke-static {v0}, Lradiant/KaraokeMenu;->-$$Nest$sfputsliderDragging(Z)V

    .line 662
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 663
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 665
    :cond_11
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 4

    .line 669
    const/4 v0, 0x0

    invoke-static {v0}, Lradiant/KaraokeMenu;->-$$Nest$sfputsliderDragging(Z)V

    .line 670
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 671
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 673
    :cond_11
    return-void
.end method
