.class Lcom/ache/replay/Hos4$4;
.super Ljava/lang/Object;
.source "Hos4.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/Hos4;->pop(Landroid/view/View;FZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$f:F

.field final synthetic val$view:Landroid/view/View;

.field final synthetic val$z:Z


# direct methods
.method constructor <init>(Landroid/view/View;FZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1125
    iput-object p1, p0, Lcom/ache/replay/Hos4$4;->val$view:Landroid/view/View;

    iput p2, p0, Lcom/ache/replay/Hos4$4;->val$f:F

    iput-boolean p3, p0, Lcom/ache/replay/Hos4$4;->val$z:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 1128
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 1129
    iget-object v0, p0, Lcom/ache/replay/Hos4$4;->val$view:Landroid/view/View;

    iget v1, p0, Lcom/ache/replay/Hos4$4;->val$f:F

    mul-float/2addr v1, p1

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 1130
    iget-boolean v0, p0, Lcom/ache/replay/Hos4$4;->val$z:Z

    if-eqz v0, :cond_0

    .line 1131
    iget-object v0, p0, Lcom/ache/replay/Hos4$4;->val$view:Landroid/view/View;

    iget v1, p0, Lcom/ache/replay/Hos4$4;->val$f:F

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v3

    mul-float/2addr v1, p1

    sub-float/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/view/View;->setScaleX(F)V

    .line 1133
    :cond_0
    return-void
.end method
