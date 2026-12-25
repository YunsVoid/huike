.class public final synthetic Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lcom/ache/replay/FloatBallView;


# direct methods
.method public synthetic constructor <init>(Lcom/ache/replay/FloatBallView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda1;->f$0:Lcom/ache/replay/FloatBallView;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/ache/replay/FloatBallView$$ExternalSyntheticLambda1;->f$0:Lcom/ache/replay/FloatBallView;

    invoke-virtual {v0, p1}, Lcom/ache/replay/FloatBallView;->lambda$animatePress$2$com-ache-replay-FloatBallView(Landroid/animation/ValueAnimator;)V

    return-void
.end method
