.class Lcom/ache/replay/FloatBallView$1;
.super Ljava/lang/Object;
.source "FloatBallView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ache/replay/FloatBallView;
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

    .line 48
    iput-object p1, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 50
    iget-object v0, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v0}, Lcom/ache/replay/FloatBallView;->access$000(Lcom/ache/replay/FloatBallView;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 51
    :cond_0
    iget-object v0, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v0}, Lcom/ache/replay/FloatBallView;->access$100(Lcom/ache/replay/FloatBallView;)V

    .line 52
    iget-object v0, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-virtual {v0}, Lcom/ache/replay/FloatBallView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 54
    iget-object v1, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v1}, Lcom/ache/replay/FloatBallView;->access$200(Lcom/ache/replay/FloatBallView;)Lcom/ache/replay/mascot/XilianAnimator;

    move-result-object v1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Lcom/ache/replay/mascot/XilianAnimator;->setPowerSave(Z)V

    .line 55
    iget-object v0, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v0}, Lcom/ache/replay/FloatBallView;->access$300(Lcom/ache/replay/FloatBallView;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v0}, Lcom/ache/replay/FloatBallView;->access$400(Lcom/ache/replay/FloatBallView;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v0}, Lcom/ache/replay/FloatBallView;->access$500(Lcom/ache/replay/FloatBallView;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v0}, Lcom/ache/replay/FloatBallView;->access$600(Lcom/ache/replay/FloatBallView;)Lcom/ache/replay/QuickClipButton;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v0}, Lcom/ache/replay/FloatBallView;->access$600(Lcom/ache/replay/FloatBallView;)Lcom/ache/replay/QuickClipButton;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ache/replay/QuickClipButton;->isOpen()Z

    move-result v0

    if-nez v0, :cond_4

    :cond_3
    iget-object v0, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v0}, Lcom/ache/replay/FloatBallView;->access$700(Lcom/ache/replay/FloatBallView;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v0}, Lcom/ache/replay/FloatBallView;->access$800(Lcom/ache/replay/FloatBallView;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v2}, Lcom/ache/replay/FloatBallView;->access$900(Lcom/ache/replay/FloatBallView;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_4

    iget-object v0, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v0}, Lcom/ache/replay/FloatBallView;->access$1000(Lcom/ache/replay/FloatBallView;)V

    .line 56
    :cond_4
    iget-object v0, p0, Lcom/ache/replay/FloatBallView$1;->this$0:Lcom/ache/replay/FloatBallView;

    invoke-static {v0}, Lcom/ache/replay/FloatBallView;->access$1100(Lcom/ache/replay/FloatBallView;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 57
    return-void
.end method
