.class Lcom/ache/replay/Hos4$Segmented$6$1;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$Segmented$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private prevX:F

.field final synthetic this$1:Lcom/ache/replay/Hos4$Segmented$6;

.field final val$back:F

.field final val$cap:F

.field final synthetic val$fDp:F

.field final synthetic val$fDp2:F

.field final synthetic val$fMax:F

.field final val$fromW:I

.field final val$fromX:F

.field final synthetic val$left:F

.field final val$span:F

.field final val$targetW:I

.field final val$targetX:F

.field final synthetic val$width:I

.field final synthetic val$width2:I

.field final synthetic val$x:F


# direct methods
.method constructor <init>(Lcom/ache/replay/Hos4$Segmented$6;FFFFFII)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1579
    iput-object p1, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->this$1:Lcom/ache/replay/Hos4$Segmented$6;

    iput p2, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$x:F

    iput p3, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$fMax:F

    iput p4, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$fDp:F

    iput p5, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$fDp2:F

    iput p6, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$left:F

    iput p7, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$width2:I

    iput p8, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$width:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1590
    iput p2, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$fromX:F

    .line 1591
    iput p3, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$span:F

    .line 1592
    iput p4, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$cap:F

    .line 1593
    iput p5, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$back:F

    .line 1594
    iput p6, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$targetX:F

    .line 1595
    iput p7, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$fromW:I

    .line 1596
    iput p8, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$targetW:I

    .line 1597
    iput p2, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->prevX:F

    .line 1598
    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 1603
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    .line 1604
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->this$1:Lcom/ache/replay/Hos4$Segmented$6;

    iget-object v0, v0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0}, Lcom/ache/replay/Hos4$Segmented;->access$600(Lcom/ache/replay/Hos4$Segmented;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1605
    iget v0, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$span:F

    const/4 v1, 0x0

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {p1, v0, v1, v2}, Lcom/ache/replay/Hos4;->jelly(FFFF)F

    move-result p1

    iget v0, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$span:F

    iget v1, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$cap:F

    invoke-static {p1, v0, v1}, Lcom/ache/replay/Hos4;->cappedOvershoot(FFF)F

    move-result p1

    goto :goto_0

    .line 1607
    :cond_0
    iget v0, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$span:F

    iget v1, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$back:F

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {p1, v0, v1, v2}, Lcom/ache/replay/Hos4;->jelly(FFFF)F

    move-result p1

    iget v0, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$span:F

    iget v1, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$cap:F

    invoke-static {p1, v0, v1}, Lcom/ache/replay/Hos4;->cappedOvershoot(FFF)F

    move-result p1

    .line 1609
    :goto_0
    iget v0, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$fromX:F

    .line 1610
    iget v1, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$targetX:F

    sub-float/2addr v1, v0

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    .line 1611
    iget v1, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$fromW:I

    .line 1612
    int-to-float v2, v1

    iget v3, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$targetW:I

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float/2addr v1, p1

    add-float/2addr v2, v1

    float-to-int p1, v2

    .line 1613
    iget v1, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->prevX:F

    sub-float v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 1614
    iput v0, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->prevX:F

    .line 1615
    int-to-float v2, p1

    iget v3, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->val$span:F

    div-float/2addr v1, v3

    const v3, 0x3fcccccd    # 1.6f

    mul-float/2addr v1, v3

    const v3, 0x3e4ccccd    # 0.2f

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v1, v3

    mul-float/2addr v2, v1

    float-to-int v1, v2

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1616
    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->this$1:Lcom/ache/replay/Hos4$Segmented$6;

    iget-object v2, v2, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v2, v1}, Lcom/ache/replay/Hos4$Segmented;->setIndicatorWidth(I)V

    .line 1617
    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6$1;->this$1:Lcom/ache/replay/Hos4$Segmented$6;

    iget-object v2, v2, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v2}, Lcom/ache/replay/Hos4$Segmented;->access$700(Lcom/ache/replay/Hos4$Segmented;)Landroid/view/View;

    move-result-object v2

    sub-int/2addr p1, v1

    int-to-float p1, p1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p1, v1

    add-float/2addr v0, p1

    invoke-virtual {v2, v0}, Landroid/view/View;->setX(F)V

    .line 1618
    return-void
.end method
