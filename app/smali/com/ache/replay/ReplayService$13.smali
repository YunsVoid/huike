.class Lcom/ache/replay/ReplayService$13;
.super Ljava/lang/Object;
.source "ReplayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/ReplayService;->showFloatButton()V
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

    .line 1781
    iput-object p1, p0, Lcom/ache/replay/ReplayService$13;->this$0:Lcom/ache/replay/ReplayService;

    iput-object p2, p0, Lcom/ache/replay/ReplayService$13;->val$floatBallView:Lcom/ache/replay/FloatBallView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1784
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 1785
    const-wide/16 v1, 0x104

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1786
    sget-object v1, Lcom/ache/replay/Hos4;->SPRING_MOVE:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1787
    new-instance v1, Lcom/ache/replay/ReplayService$13$1;

    invoke-direct {v1, p0}, Lcom/ache/replay/ReplayService$13$1;-><init>(Lcom/ache/replay/ReplayService$13;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1794
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1795
    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method
