.class Lcom/ache/replay/Hos4$SlideBar$4;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$SlideBar;->setFromX(FZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private prev:F

.field final synthetic this$0:Lcom/ache/replay/Hos4$SlideBar;

.field final val$back:F

.field final synthetic val$f:F

.field final synthetic val$fMax2:F

.field final synthetic val$fThumbX:F

.field final val$fx:F

.field final val$sp:F

.field final val$tx:F

.field final synthetic val$x:F


# direct methods
.method constructor <init>(Lcom/ache/replay/Hos4$SlideBar;FFFF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1848
    iput-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$4;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    iput p2, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$x:F

    iput p3, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$fMax2:F

    iput p4, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$f:F

    iput p5, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$fThumbX:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1856
    iput p2, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$fx:F

    .line 1857
    iput p3, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$sp:F

    .line 1858
    iput p4, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$back:F

    .line 1859
    iput p5, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$tx:F

    .line 1860
    iput p2, p0, Lcom/ache/replay/Hos4$SlideBar$4;->prev:F

    .line 1861
    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 1865
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    iget v0, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$sp:F

    iget v1, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$back:F

    const v2, 0x3f99999a    # 1.2f

    invoke-static {p1, v0, v1, v2}, Lcom/ache/replay/Hos4;->jelly(FFFF)F

    move-result p1

    iget v0, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$sp:F

    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar$4;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    iget-object v1, v1, Lcom/ache/replay/Hos4$SlideBar;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {v1, v2}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1, v0, v1}, Lcom/ache/replay/Hos4;->cappedOvershoot(FFF)F

    move-result p1

    .line 1866
    iget v0, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$fx:F

    .line 1867
    iget v1, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$tx:F

    sub-float/2addr v1, v0

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    .line 1868
    iget p1, p0, Lcom/ache/replay/Hos4$SlideBar$4;->prev:F

    sub-float p1, v0, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 1869
    iput v0, p0, Lcom/ache/replay/Hos4$SlideBar$4;->prev:F

    .line 1870
    iget-object v1, p0, Lcom/ache/replay/Hos4$SlideBar$4;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    iget v2, p0, Lcom/ache/replay/Hos4$SlideBar$4;->val$sp:F

    div-float/2addr p1, v2

    invoke-virtual {v1, p1}, Lcom/ache/replay/Hos4$SlideBar;->stretchThumb(F)V

    .line 1871
    iget-object p1, p0, Lcom/ache/replay/Hos4$SlideBar$4;->this$0:Lcom/ache/replay/Hos4$SlideBar;

    invoke-static {p1}, Lcom/ache/replay/Hos4$SlideBar;->access$1100(Lcom/ache/replay/Hos4$SlideBar;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setX(F)V

    .line 1872
    return-void
.end method
