.class Lcom/ache/replay/ReplayService$15;
.super Ljava/lang/Object;
.source "ReplayService.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/ReplayService;->ballSpringBack(Lcom/ache/replay/FloatBallView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/ReplayService;

.field final synthetic val$floatBallView:Lcom/ache/replay/FloatBallView;


# direct methods
.method constructor <init>(Lcom/ache/replay/ReplayService;Lcom/ache/replay/FloatBallView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1874
    iput-object p1, p0, Lcom/ache/replay/ReplayService$15;->this$0:Lcom/ache/replay/ReplayService;

    iput-object p2, p0, Lcom/ache/replay/ReplayService$15;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 1877
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 1878
    iget-object v0, p0, Lcom/ache/replay/ReplayService$15;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    invoke-virtual {v0, p1}, Lcom/ache/replay/FloatBallView;->setBallScale(F)V

    .line 1879
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p1, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr p1, v1

    .line 1880
    iget-object v1, p0, Lcom/ache/replay/ReplayService$15;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    add-float v2, p1, v0

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr p1, v3

    sub-float/2addr v0, p1

    invoke-virtual {v1, v2, v0}, Lcom/ache/replay/FloatBallView;->setSquash(FF)V

    .line 1881
    return-void
.end method
