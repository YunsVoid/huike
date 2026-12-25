.class Lcom/ache/replay/FloatBallView$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FloatBallView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/FloatBallView;->animateDockAfterDrag()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/FloatBallView;


# direct methods
.method constructor <init>(Lcom/ache/replay/FloatBallView;)V
    .locals 0

    .line 216
    iput-object p1, p0, Lcom/ache/replay/FloatBallView$3;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/ache/replay/FloatBallView$3;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v0}, Lcom/ache/replay/FloatBallView;->access$1300(Lcom/ache/replay/FloatBallView;)Landroid/animation/ValueAnimator;

    move-result-object v0

    if-eq v0, p1, :cond_0

    return-void

    .line 219
    :cond_0
    iget-object p1, p0, Lcom/ache/replay/FloatBallView$3;->this$0:Lcom/ache/replay/FloatBallView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/ache/replay/FloatBallView;->access$1302(Lcom/ache/replay/FloatBallView;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 220
    iget-object p1, p0, Lcom/ache/replay/FloatBallView$3;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-virtual {p1}, Lcom/ache/replay/FloatBallView;->snapNearEdge()V

    .line 221
    return-void
.end method
