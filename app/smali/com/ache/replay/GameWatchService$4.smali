.class Lcom/ache/replay/GameWatchService$4;
.super Ljava/lang/Object;
.source "GameWatchService.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ache/replay/GameWatchService;->snapToEdge(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ache/replay/GameWatchService;


# direct methods
.method constructor <init>(Lcom/ache/replay/GameWatchService;)V
    .locals 0

    .line 330
    iput-object p1, p0, Lcom/ache/replay/GameWatchService$4;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 333
    iget-object v0, p0, Lcom/ache/replay/GameWatchService$4;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {v0}, Lcom/ache/replay/GameWatchService;->access$200(Lcom/ache/replay/GameWatchService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 335
    :try_start_0
    iget-object p1, p0, Lcom/ache/replay/GameWatchService$4;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {p1}, Lcom/ache/replay/GameWatchService;->access$400(Lcom/ache/replay/GameWatchService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v0, p0, Lcom/ache/replay/GameWatchService$4;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {v0}, Lcom/ache/replay/GameWatchService;->access$300(Lcom/ache/replay/GameWatchService;)Lcom/ache/replay/FloatBallView;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/GameWatchService$4;->this$0:Lcom/ache/replay/GameWatchService;

    invoke-static {v1}, Lcom/ache/replay/GameWatchService;->access$200(Lcom/ache/replay/GameWatchService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 337
    goto :goto_0

    .line 336
    :catchall_0
    move-exception p1

    .line 338
    :goto_0
    return-void
.end method
