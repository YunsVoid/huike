.class Lcom/ache/replay/Hos4$Segmented$6;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4$Segmented;->setSelected(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/Hos4$Segmented;

.field final synthetic val$i:I

.field final synthetic val$z:Z


# direct methods
.method constructor <init>(Lcom/ache/replay/Hos4$Segmented;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1550
    iput-object p1, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    iput p2, p0, Lcom/ache/replay/Hos4$Segmented$6;->val$i:I

    iput-boolean p3, p0, Lcom/ache/replay/Hos4$Segmented$6;->val$z:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 1553
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0}, Lcom/ache/replay/Hos4$Segmented;->access$500(Lcom/ache/replay/Hos4$Segmented;)Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/ache/replay/Hos4$Segmented$6;->val$i:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1554
    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    .line 1555
    return-void

    .line 1557
    :cond_0
    invoke-virtual {v0}, Landroid/widget/TextView;->getWidth()I

    move-result v1

    if-gtz v1, :cond_1

    .line 1558
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    iget-object v0, v0, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 1559
    return-void

    .line 1561
    :cond_1
    invoke-virtual {v0}, Landroid/widget/TextView;->getLeft()I

    move-result v1

    int-to-float v1, v1

    .line 1562
    invoke-virtual {v0}, Landroid/widget/TextView;->getWidth()I

    move-result v0

    .line 1563
    iget-boolean v2, p0, Lcom/ache/replay/Hos4$Segmented$6;->val$z:Z

    const/4 v11, 0x1

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v2}, Lcom/ache/replay/Hos4$Segmented;->access$800(Lcom/ache/replay/Hos4$Segmented;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v2}, Lcom/ache/replay/Hos4$Segmented;->access$700(Lcom/ache/replay/Hos4$Segmented;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    if-gtz v2, :cond_2

    goto/16 :goto_3

    .line 1570
    :cond_2
    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v2}, Lcom/ache/replay/Hos4$Segmented;->access$700(Lcom/ache/replay/Hos4$Segmented;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getX()F

    move-result v4

    .line 1571
    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v2}, Lcom/ache/replay/Hos4$Segmented;->access$700(Lcom/ache/replay/Hos4$Segmented;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_3

    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v2}, Lcom/ache/replay/Hos4$Segmented;->access$700(Lcom/ache/replay/Hos4$Segmented;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    move v9, v2

    goto :goto_0

    :cond_3
    move v9, v0

    .line 1572
    :goto_0
    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v2}, Lcom/ache/replay/Hos4$Segmented;->cancelAnim()V

    .line 1573
    sub-float v2, v1, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 1574
    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    iget-object v2, v2, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v3}, Lcom/ache/replay/Hos4$Segmented;->access$600(Lcom/ache/replay/Hos4$Segmented;)Z

    move-result v3

    const/high16 v6, 0x41400000    # 12.0f

    if-eqz v3, :cond_4

    move v3, v6

    goto :goto_1

    :cond_4
    const/high16 v3, 0x41d00000    # 26.0f

    :goto_1
    invoke-static {v2, v3}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v7, v2

    .line 1575
    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    iget-object v2, v2, Lcom/ache/replay/Hos4$Segmented;->view:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v3}, Lcom/ache/replay/Hos4$Segmented;->access$600(Lcom/ache/replay/Hos4$Segmented;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/high16 v6, 0x40a00000    # 5.0f

    :cond_5
    invoke-static {v2, v6}, Lcom/ache/replay/Hos4;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v8, v2

    .line 1576
    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v12

    .line 1577
    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v2}, Lcom/ache/replay/Hos4$Segmented;->access$600(Lcom/ache/replay/Hos4$Segmented;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-wide/16 v2, 0x17c

    goto :goto_2

    :cond_6
    const-wide/16 v2, 0x230

    :goto_2
    invoke-virtual {v12, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1578
    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v12, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1579
    new-instance v13, Lcom/ache/replay/Hos4$Segmented$6$1;

    move-object v2, v13

    move-object v3, p0

    move v6, v7

    move v7, v8

    move v8, v1

    move v10, v0

    invoke-direct/range {v2 .. v10}, Lcom/ache/replay/Hos4$Segmented$6$1;-><init>(Lcom/ache/replay/Hos4$Segmented$6;FFFFFII)V

    invoke-virtual {v12, v13}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1620
    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v2}, Lcom/ache/replay/Hos4$Segmented;->access$600(Lcom/ache/replay/Hos4$Segmented;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 1621
    new-instance v2, Lcom/ache/replay/Hos4$Segmented$6$2;

    invoke-direct {v2, p0, v1, v0}, Lcom/ache/replay/Hos4$Segmented$6$2;-><init>(Lcom/ache/replay/Hos4$Segmented$6;FI)V

    invoke-virtual {v12, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1637
    :cond_7
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0, v12}, Lcom/ache/replay/Hos4$Segmented;->access$1002(Lcom/ache/replay/Hos4$Segmented;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 1638
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4$Segmented;->access$802(Lcom/ache/replay/Hos4$Segmented;Z)Z

    .line 1639
    invoke-virtual {v12}, Landroid/animation/ValueAnimator;->start()V

    .line 1640
    return-void

    .line 1564
    :cond_8
    :goto_3
    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v2}, Lcom/ache/replay/Hos4$Segmented;->cancelAnim()V

    .line 1565
    iget-object v2, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-virtual {v2, v0}, Lcom/ache/replay/Hos4$Segmented;->setIndicatorWidth(I)V

    .line 1566
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0}, Lcom/ache/replay/Hos4$Segmented;->access$700(Lcom/ache/replay/Hos4$Segmented;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    .line 1567
    iget-object v0, p0, Lcom/ache/replay/Hos4$Segmented$6;->this$0:Lcom/ache/replay/Hos4$Segmented;

    invoke-static {v0, v11}, Lcom/ache/replay/Hos4$Segmented;->access$802(Lcom/ache/replay/Hos4$Segmented;Z)Z

    .line 1568
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
