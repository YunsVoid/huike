.class Lcom/ache/replay/ReplayService$12;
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


# direct methods
.method constructor <init>(Lcom/ache/replay/ReplayService;)V
    .locals 0

    .line 1759
    iput-object p1, p0, Lcom/ache/replay/ReplayService$12;->this$0:Lcom/ache/replay/ReplayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0
    return-void
.end method

.method private legacyRun()V
    .locals 3

    .line 1762
    iget-object v0, p0, Lcom/ache/replay/ReplayService$12;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v0}, Lcom/ache/replay/ReplayService;->access$1900(Lcom/ache/replay/ReplayService;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1765
    iget-object v0, p0, Lcom/ache/replay/ReplayService$12;->this$0:Lcom/ache/replay/ReplayService;

    invoke-static {v0}, Lcom/ache/replay/ReplayService;->access$1900(Lcom/ache/replay/ReplayService;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/ache/replay/ReplayService$12;->this$0:Lcom/ache/replay/ReplayService;

    .line 1766
    invoke-static {v1}, Lcom/ache/replay/Settings;->getBallAlpha(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1767
    const-wide/16 v1, 0x258

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1769
    :cond_0
    return-void
.end method
