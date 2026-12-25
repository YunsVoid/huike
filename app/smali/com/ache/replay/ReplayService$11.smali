.class Lcom/ache/replay/ReplayService$11;
.super Ljava/lang/Object;
.source "ReplayService.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/ReplayService;->snapToEdge(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/ReplayService;

.field final synthetic val$i10:I

.field final synthetic val$i11:I

.field final synthetic val$i2:I

.field final synthetic val$i3:I

.field final synthetic val$layoutParams:Landroid/view/WindowManager$LayoutParams;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/ache/replay/ReplayService;Landroid/view/WindowManager$LayoutParams;IIIILandroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1738
    iput-object p1, p0, Lcom/ache/replay/ReplayService$11;->this$0:Lcom/ache/replay/ReplayService;

    iput-object p2, p0, Lcom/ache/replay/ReplayService$11;->val$layoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p3, p0, Lcom/ache/replay/ReplayService$11;->val$i10:I

    iput p4, p0, Lcom/ache/replay/ReplayService$11;->val$i3:I

    iput p5, p0, Lcom/ache/replay/ReplayService$11;->val$i11:I

    iput p6, p0, Lcom/ache/replay/ReplayService$11;->val$i2:I

    iput-object p7, p0, Lcom/ache/replay/ReplayService$11;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 1741
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 1742
    iget-object v0, p0, Lcom/ache/replay/ReplayService$11;->val$layoutParams:Landroid/view/WindowManager$LayoutParams;

    .line 1743
    iget v1, p0, Lcom/ache/replay/ReplayService$11;->val$i10:I

    .line 1744
    int-to-float v2, v1

    iget v3, p0, Lcom/ache/replay/ReplayService$11;->val$i3:I

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float/2addr v1, p1

    add-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1745
    iget-object v0, p0, Lcom/ache/replay/ReplayService$11;->val$layoutParams:Landroid/view/WindowManager$LayoutParams;

    .line 1746
    iget v1, p0, Lcom/ache/replay/ReplayService$11;->val$i11:I

    .line 1747
    int-to-float v2, v1

    iget v3, p0, Lcom/ache/replay/ReplayService$11;->val$i2:I

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float/2addr v1, p1

    add-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1749
    :try_start_0
    iget-object p1, p0, Lcom/ache/replay/ReplayService$11;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {p1}, Lcom/ache/replay/ReplayService;->access$1800(Lcom/ache/replay/ReplayService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v0, p0, Lcom/ache/replay/ReplayService$11;->val$view:Landroid/view/View;

    iget-object v1, p0, Lcom/ache/replay/ReplayService$11;->val$layoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1751
    goto :goto_0

    .line 1750
    :catchall_0
    move-exception p1

    .line 1752
    :goto_0
    return-void
.end method
