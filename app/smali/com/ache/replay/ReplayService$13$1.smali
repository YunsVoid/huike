.class Lcom/ache/replay/ReplayService$13$1;
.super Ljava/lang/Object;
.source "ReplayService.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/ReplayService$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ache/replay/ReplayService$13;


# direct methods
.method constructor <init>(Lcom/ache/replay/ReplayService$13;)V
    .locals 0

    .line 1787
    iput-object p1, p0, Lcom/ache/replay/ReplayService$13$1;->this$1:Lcom/ache/replay/ReplayService$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 1790
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 1791
    iget-object v0, p0, Lcom/ache/replay/ReplayService$13$1;->this$1:Lcom/ache/replay/ReplayService$13;

    iget-object v0, v0, Lcom/ache/replay/ReplayService$13;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    const/high16 v1, 0x3f800000    # 1.0f

    add-float v2, p1, v1

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr p1, v3

    sub-float/2addr v1, p1

    invoke-virtual {v0, v2, v1}, Lcom/ache/replay/FloatBallView;->setSquash(FF)V

    .line 1792
    return-void
.end method
