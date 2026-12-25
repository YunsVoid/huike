.class Lcom/ache/replay/ReplayService$14;
.super Ljava/lang/Object;
.source "ReplayService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/ReplayService;->showFloatButton()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private lastX:F

.field private lastY:F

.field private moved:Z

.field final synthetic this$0:Lcom/ache/replay/ReplayService;

.field final synthetic val$floatBallView:Lcom/ache/replay/FloatBallView;

.field final synthetic val$iArr:[I

.field final synthetic val$iDp:I

.field final synthetic val$layoutParams:Landroid/view/WindowManager$LayoutParams;

.field final synthetic val$runnable:Ljava/lang/Runnable;

.field final synthetic val$runnable2:Ljava/lang/Runnable;

.field private x0:F

.field private y0:F


# direct methods
.method constructor <init>(Lcom/ache/replay/ReplayService;[ILandroid/view/WindowManager$LayoutParams;Lcom/ache/replay/FloatBallView;Ljava/lang/Runnable;ILjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1797
    iput-object p1, p0, Lcom/ache/replay/ReplayService$14;->this$0:Lcom/ache/replay/ReplayService;

    iput-object p2, p0, Lcom/ache/replay/ReplayService$14;->val$iArr:[I

    iput-object p3, p0, Lcom/ache/replay/ReplayService$14;->val$layoutParams:Landroid/view/WindowManager$LayoutParams;

    iput-object p4, p0, Lcom/ache/replay/ReplayService$14;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    iput-object p5, p0, Lcom/ache/replay/ReplayService$14;->val$runnable:Ljava/lang/Runnable;

    iput p6, p0, Lcom/ache/replay/ReplayService$14;->val$iDp:I

    iput-object p7, p0, Lcom/ache/replay/ReplayService$14;->val$runnable2:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1798
    const/4 p1, 0x1

    iput p1, p0, Lcom/ache/replay/ReplayService$14;->lastX:F

    .line 1799
    iput p1, p0, Lcom/ache/replay/ReplayService$14;->lastY:F

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1806
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_0

    .line 1857
    return v1

    .line 1853
    :pswitch_0
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    invoke-virtual {p1, v1}, Lcom/ache/replay/FloatBallView;->setDragging(Z)V

    .line 1854
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->this$0:Lcom/ache/replay/ReplayService;

    iget-object p2, p0, Lcom/ache/replay/ReplayService$14;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    invoke-virtual {p1, p2}, Lcom/ache/replay/ReplayService;->ballSpringBack(Lcom/ache/replay/FloatBallView;)V

    .line 1855
    return v2

    .line 1833
    :pswitch_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v3, p0, Lcom/ache/replay/ReplayService$14;->x0:F

    sub-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v3, 0x41400000    # 12.0f

    cmpl-float p1, p1, v3

    if-gtz p1, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v4, p0, Lcom/ache/replay/ReplayService$14;->y0:F

    sub-float/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v3

    if-lez p1, :cond_1

    .line 1834
    :cond_0
    iput-boolean v2, p0, Lcom/ache/replay/ReplayService$14;->moved:Z

    .line 1835
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    invoke-virtual {p1, v2}, Lcom/ache/replay/FloatBallView;->setDragging(Z)V

    .line 1837
    :cond_1
    iget p1, p0, Lcom/ache/replay/ReplayService$14;->lastX:F

    const/4 v3, 0x1

    cmpl-float p1, p1, v3

    if-eqz p1, :cond_2

    .line 1838
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v3, p0, Lcom/ache/replay/ReplayService$14;->lastX:F

    sub-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iget v4, p0, Lcom/ache/replay/ReplayService$14;->lastY:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr p1, v3

    const/high16 v3, 0x42080000    # 34.0f

    div-float/2addr p1, v3

    const v3, 0x3e75c28f    # 0.24f

    mul-float/2addr p1, v3

    invoke-static {v3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 1839
    iget-object v3, p0, Lcom/ache/replay/ReplayService$14;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    add-float v4, p1, v0

    const v5, 0x3f19999a    # 0.6f

    mul-float/2addr p1, v5

    sub-float/2addr v0, p1

    invoke-virtual {v3, v4, v0}, Lcom/ache/replay/FloatBallView;->setSquash(FF)V

    .line 1841
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/ache/replay/ReplayService$14;->lastX:F

    .line 1842
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/ache/replay/ReplayService$14;->lastY:F

    .line 1843
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {p1}, Lcom/ache/replay/ReplayService;->access$2000(Lcom/ache/replay/ReplayService;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/ache/replay/ReplayService$14;->val$runnable2:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1844
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {p1}, Lcom/ache/replay/ReplayService;->access$2000(Lcom/ache/replay/ReplayService;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/ache/replay/ReplayService$14;->val$runnable2:Ljava/lang/Runnable;

    const-wide/16 v3, 0x50

    invoke-virtual {p1, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1845
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->val$layoutParams:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/ache/replay/ReplayService$14;->val$iArr:[I

    aget v0, v0, v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v3, p0, Lcom/ache/replay/ReplayService$14;->x0:F

    sub-float/2addr v1, v3

    float-to-int v1, v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1846
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->val$layoutParams:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/ache/replay/ReplayService$14;->val$iArr:[I

    aget v0, v0, v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v1, p0, Lcom/ache/replay/ReplayService$14;->y0:F

    sub-float/2addr p2, v1

    float-to-int p2, p2

    add-int/2addr v0, p2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1848
    :try_start_0
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {p1}, Lcom/ache/replay/ReplayService;->access$1800(Lcom/ache/replay/ReplayService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/ache/replay/ReplayService$14;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    iget-object v0, p0, Lcom/ache/replay/ReplayService$14;->val$layoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1850
    goto :goto_0

    .line 1849
    :catch_0
    move-exception p1

    .line 1851
    :goto_0
    return v2

    .line 1818
    :pswitch_2
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    invoke-virtual {p1, v1}, Lcom/ache/replay/FloatBallView;->setDragging(Z)V

    .line 1819
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->this$0:Lcom/ache/replay/ReplayService;

    iget-object p2, p0, Lcom/ache/replay/ReplayService$14;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    invoke-virtual {p1, p2}, Lcom/ache/replay/ReplayService;->ballSpringBack(Lcom/ache/replay/FloatBallView;)V

    .line 1820
    iget-boolean p1, p0, Lcom/ache/replay/ReplayService$14;->moved:Z

    if-eqz p1, :cond_3

    .line 1821
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->this$0:Lcom/ache/replay/ReplayService;

    iget-object p2, p0, Lcom/ache/replay/ReplayService$14;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    iget-object v0, p0, Lcom/ache/replay/ReplayService$14;->val$layoutParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/ache/replay/ReplayService$14;->val$iDp:I

    invoke-virtual {p1, p2, v0, v1}, Lcom/ache/replay/ReplayService;->snapToEdge(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;I)V

    goto :goto_1

    .line 1823
    :cond_3
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/ache/replay/ReplayService$14$1;

    invoke-direct {p2, p0}, Lcom/ache/replay/ReplayService$14$1;-><init>(Lcom/ache/replay/ReplayService$14;)V

    const-string v0, "replay-save"

    invoke-direct {p1, p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1828
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 1830
    :goto_1
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {p1}, Lcom/ache/replay/ReplayService;->access$2000(Lcom/ache/replay/ReplayService;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/ache/replay/ReplayService$14;->val$runnable:Ljava/lang/Runnable;

    const-wide/16 v0, 0xc80

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1831
    return v2

    .line 1808
    :pswitch_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/ache/replay/ReplayService$14;->x0:F

    .line 1809
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/ache/replay/ReplayService$14;->y0:F

    .line 1810
    iput-boolean v1, p0, Lcom/ache/replay/ReplayService$14;->moved:Z

    .line 1811
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->val$iArr:[I

    iget-object p2, p0, Lcom/ache/replay/ReplayService$14;->val$layoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    aput p2, p1, v1

    .line 1812
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->val$iArr:[I

    iget-object p2, p0, Lcom/ache/replay/ReplayService$14;->val$layoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    aput p2, p1, v2

    .line 1813
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    const p2, 0x3f5c28f6    # 0.86f

    invoke-virtual {p1, p2}, Lcom/ache/replay/FloatBallView;->setBallScale(F)V

    .line 1814
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {p1}, Lcom/ache/replay/ReplayService;->access$2000(Lcom/ache/replay/ReplayService;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/ache/replay/ReplayService$14;->val$runnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1815
    iget-object p1, p0, Lcom/ache/replay/ReplayService$14;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    const/4 v0, 0x1
    invoke-virtual {p1, v0}, Lcom/ache/replay/FloatBallView;->setDragging(Z)V

    .line 1816
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
